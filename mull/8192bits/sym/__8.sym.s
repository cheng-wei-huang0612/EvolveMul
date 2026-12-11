// @id: mull_8192bits__8
// @tags: ntt, fft, nussbaumer, exact-lift, neon
// @parent: mull_8192bits__2
// @note: Recover exact weighted FFT coefficients with a power-of-two NTT residue.
// @wide-recipe: wide-ntt power2-lift leaf8 pack-first three-product-pairs paired-io radix-four fuse-spectrum radix8-fp fuse-twist direct-fp-products share-fp reuse-fp-registers fast-carry scale-untwist unsigned-carry reuse-workspace vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16, x17
// @region-live-vectors: v31
// @wide-ntt-neon-pool: d8-d15
// 32 unnormalized points, ring (Z/2^32)[Y]/(Y^32+1).
// Correction modulus 134217728; lift quotient error < 105469/1000000.

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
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
    sub sp, sp, #4, lsl #12
    sub sp, sp, #1408
    add x3, sp, #0
    add x4, x3, #1024
    add x13, x3, #2048
    add x14, x3, #1, lsl #12
    add x14, x14, #2048
    mov x5, x1
    mov x6, x3
    bl .Lwntt_recenter
    neg x15, x8
    mov x5, x2
    mov x6, x4
    bl .Lwntt_recenter
    neg x16, x8
    mov x8, x3
    bl .Lwntt_fp_forward_256
    add x13, x13, #2048
    add x14, x14, #2048
    mov x8, x4
    bl .Lwntt_fp_forward_256
    sub x13, x13, #2048
    sub x14, x14, #2048
    bl .Lwntt_fp_forward_32
    bl .Lwntt_fp_forward_8
    bl .Lwntt_fp_spectral
    bl .Lwntt_fp_inverse_8
    bl .Lwntt_fp_inverse_32
    bl .Lwntt_fp_inverse_256
    movi v31.4s, #0
    mov x5, x3
    add x3, sp, #1, lsl #12
    add x3, x3, #2048
    mov x6, x3
    mov x9, #2
    bl .Lwntt_ring_pack
    mov x12, x3
    bl .Lwntt_ring_forward
    mov x5, x4
    add x4, sp, #2, lsl #12
    add x4, x4, #2048
    mov x6, x4
    mov x9, #2
    bl .Lwntt_ring_pack
    mov x12, x4
    bl .Lwntt_ring_forward
    add x10, sp, #3, lsl #12
    add x10, x10, #2048
    bl .Lwntt_ring_products
    mov x12, x3
    bl .Lwntt_ring_inverse
    mov x5, x3
    add x6, x3, #2048
    add x14, sp, #0
    mov x7, x14
    mov x9, #4
    bl .Lwntt_ring_fold
    mov x3, x14
    bl .Lwntt_lift
    b .Lwntt_return
.Lwntt_recenter:
    mov x7, #0x8000000080000000
    mov x9, #32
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
.Lwntt_fp_forward_256:
    mov x5, x13
    mov x6, x14
    mov x10, #256
    adr x7, .Lwntt_fp_input_eight
    ldp q22, q23, [x7]
    ldp q24, q25, [x7, #32]
    ldp q29, q30, [x7, #64]
    ldr q31, [x7, #96]
    adr x7, .Lwntt_fp_weighted_eight
    adr x11, .Lwntt_sqrt_half
    ldr q28, [x11]
.Lwntt_fp_forward_256_loop:
    ldr d0, [x8]
    sxtl v0.2d, v0.2s
    scvtf v0.2d, v0.2d
    movi v1.2d, #0
    ldr d2, [x8, #128]
    sxtl v2.2d, v2.2s
    scvtf v2.2d, v2.2d
    fmul v3.2d, v2.2d, v22.d[1]
    fmul v2.2d, v2.2d, v22.d[0]
    ldr d4, [x8, #256]
    sxtl v4.2d, v4.2s
    scvtf v4.2d, v4.2d
    fmul v5.2d, v4.2d, v23.d[1]
    fmul v4.2d, v4.2d, v23.d[0]
    ldr d6, [x8, #384]
    sxtl v6.2d, v6.2s
    scvtf v6.2d, v6.2d
    fmul v7.2d, v6.2d, v24.d[1]
    fmul v6.2d, v6.2d, v24.d[0]
    ldr d8, [x8, #512]
    sxtl v8.2d, v8.2s
    scvtf v8.2d, v8.2d
    fmul v9.2d, v8.2d, v25.d[1]
    fmul v8.2d, v8.2d, v25.d[0]
    ldr d10, [x8, #640]
    sxtl v10.2d, v10.2s
    scvtf v10.2d, v10.2d
    fmul v11.2d, v10.2d, v29.d[1]
    fmul v10.2d, v10.2d, v29.d[0]
    ldr d12, [x8, #768]
    sxtl v12.2d, v12.2s
    scvtf v12.2d, v12.2d
    fmul v13.2d, v12.2d, v30.d[1]
    fmul v12.2d, v12.2d, v30.d[0]
    ldr d14, [x8, #896]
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
    str q14, [x5, #256]
    str q15, [x6, #256]
    ldp q16, q17, [x7, #64]
    fmul v20.2d, v4.2d, v16.2d
    fmul v21.2d, v5.2d, v16.2d
    ldp q18, q19, [x7, #96]
    fmul v14.2d, v6.2d, v18.2d
    fmul v15.2d, v7.2d, v18.2d
    fmla v20.2d, v5.2d, v17.2d
    fmls v21.2d, v4.2d, v17.2d
    str q20, [x5, #512]
    str q21, [x6, #512]
    fmla v14.2d, v7.2d, v19.2d
    fmls v15.2d, v6.2d, v19.2d
    str q14, [x5, #768]
    str q15, [x6, #768]
    ldp q16, q17, [x7, #128]
    fmul v20.2d, v26.2d, v16.2d
    fmul v21.2d, v27.2d, v16.2d
    ldp q18, q19, [x7, #160]
    fmul v14.2d, v8.2d, v18.2d
    fmul v15.2d, v9.2d, v18.2d
    fmla v20.2d, v27.2d, v17.2d
    fmls v21.2d, v26.2d, v17.2d
    str q20, [x5, #1024]
    str q21, [x6, #1024]
    fmla v14.2d, v9.2d, v19.2d
    fmls v15.2d, v8.2d, v19.2d
    str q14, [x5, #1280]
    str q15, [x6, #1280]
    ldp q16, q17, [x7, #192]
    fmul v20.2d, v10.2d, v16.2d
    fmul v21.2d, v11.2d, v16.2d
    ldp q18, q19, [x7, #224]
    fmul v14.2d, v12.2d, v18.2d
    fmul v15.2d, v13.2d, v18.2d
    fmla v20.2d, v11.2d, v17.2d
    fmls v21.2d, v10.2d, v17.2d
    str q20, [x5, #1536]
    str q21, [x6, #1536]
    fmla v14.2d, v13.2d, v19.2d
    fmls v15.2d, v12.2d, v19.2d
    str q14, [x5, #1792]
    str q15, [x6, #1792]
    add x8, x8, #8
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #256
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_256_loop
    ret
.Lwntt_fp_forward_32:
    mov x5, x13
    mov x6, x14
    mov x9, #8
.Lwntt_fp_forward_32_group:
    adr x7, .Lwntt_fp_weights_32
    mov x10, #64
.Lwntt_fp_forward_32_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #64]
    ldr q3, [x6, #64]
    ldr q4, [x5, #128]
    ldr q5, [x6, #128]
    ldr q6, [x5, #192]
    ldr q7, [x6, #192]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #64]
    str q25, [x6, #64]
    str q26, [x5, #128]
    str q27, [x6, #128]
    str q30, [x5, #192]
    str q31, [x6, #192]
    ldr q0, [x5, #2048]
    ldr q1, [x6, #2048]
    ldr q2, [x5, #2112]
    ldr q3, [x6, #2112]
    ldr q4, [x5, #2176]
    ldr q5, [x6, #2176]
    ldr q6, [x5, #2240]
    ldr q7, [x6, #2240]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5, #2048]
    str q1, [x6, #2048]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #2112]
    str q25, [x6, #2112]
    str q26, [x5, #2176]
    str q27, [x6, #2176]
    str q30, [x5, #2240]
    str q31, [x6, #2240]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_32_loop
    add x5, x5, #192
    add x6, x6, #192
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_32_group
    ret
.Lwntt_fp_forward_8:
    mov x5, x13
    mov x6, x14
    mov x9, #32
.Lwntt_fp_forward_8_group:
    adr x7, .Lwntt_fp_weights_8
    mov x10, #16
.Lwntt_fp_forward_8_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #16]
    ldr q3, [x6, #16]
    ldr q4, [x5, #32]
    ldr q5, [x6, #32]
    ldr q6, [x5, #48]
    ldr q7, [x6, #48]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #16]
    str q25, [x6, #16]
    str q26, [x5, #32]
    str q27, [x6, #32]
    str q30, [x5, #48]
    str q31, [x6, #48]
    ldr q0, [x5, #2048]
    ldr q1, [x6, #2048]
    ldr q2, [x5, #2064]
    ldr q3, [x6, #2064]
    ldr q4, [x5, #2080]
    ldr q5, [x6, #2080]
    ldr q6, [x5, #2096]
    ldr q7, [x6, #2096]
    fadd v16.2d, v0.2d, v4.2d
    fadd v17.2d, v1.2d, v5.2d
    fadd v18.2d, v2.2d, v6.2d
    fadd v19.2d, v3.2d, v7.2d
    fsub v20.2d, v0.2d, v4.2d
    fsub v21.2d, v1.2d, v5.2d
    fsub v22.2d, v2.2d, v6.2d
    fsub v23.2d, v3.2d, v7.2d
    fadd v0.2d, v16.2d, v18.2d
    fadd v1.2d, v17.2d, v19.2d
    fsub v2.2d, v16.2d, v18.2d
    fsub v3.2d, v17.2d, v19.2d
    fadd v4.2d, v20.2d, v23.2d
    fsub v5.2d, v21.2d, v22.2d
    fsub v6.2d, v20.2d, v23.2d
    fadd v7.2d, v21.2d, v22.2d
    str q0, [x5, #2048]
    str q1, [x6, #2048]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmla v24.2d, v3.2d, v11.2d
    fmls v25.2d, v2.2d, v11.2d
    fmla v26.2d, v5.2d, v13.2d
    fmls v27.2d, v4.2d, v13.2d
    fmla v30.2d, v7.2d, v15.2d
    fmls v31.2d, v6.2d, v15.2d
    str q24, [x5, #2064]
    str q25, [x6, #2064]
    str q26, [x5, #2080]
    str q27, [x6, #2080]
    str q30, [x5, #2096]
    str q31, [x6, #2096]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_forward_8_loop
    add x5, x5, #48
    add x6, x6, #48
    subs x9, x9, #1
    b.ne .Lwntt_fp_forward_8_group
    ret
.Lwntt_fp_spectral:
    mov x5, x13
    mov x6, x14
    add x11, x13, #2048
    add x12, x14, #2048
    mov x9, #64
.Lwntt_fp_spectral_loop:
    ld2 {v0.2d, v1.2d}, [x5]
    ld2 {v2.2d, v3.2d}, [x6]
    ld2 {v8.2d, v9.2d}, [x11], #32
    ld2 {v10.2d, v11.2d}, [x12], #32
    fadd v16.2d, v0.2d, v1.2d
    fadd v17.2d, v2.2d, v3.2d
    fsub v1.2d, v0.2d, v1.2d
    fsub v3.2d, v2.2d, v3.2d
    mov v0.16b, v16.16b
    mov v2.16b, v17.16b
    fadd v16.2d, v8.2d, v9.2d
    fadd v17.2d, v10.2d, v11.2d
    fsub v9.2d, v8.2d, v9.2d
    fsub v11.2d, v10.2d, v11.2d
    mov v8.16b, v16.16b
    mov v10.16b, v17.16b
    fmul v24.2d, v0.2d, v8.2d
    fmul v28.2d, v2.2d, v8.2d
    fmul v25.2d, v1.2d, v9.2d
    fmul v29.2d, v3.2d, v9.2d
    fmls v24.2d, v2.2d, v10.2d
    fmla v28.2d, v0.2d, v10.2d
    fmls v25.2d, v3.2d, v11.2d
    fmla v29.2d, v1.2d, v11.2d
    fadd v16.2d, v24.2d, v25.2d
    fadd v17.2d, v28.2d, v29.2d
    fsub v25.2d, v24.2d, v25.2d
    fsub v29.2d, v28.2d, v29.2d
    mov v24.16b, v16.16b
    mov v28.16b, v17.16b
    st2 {v24.2d, v25.2d}, [x5], #32
    st2 {v28.2d, v29.2d}, [x6], #32
    subs x9, x9, #1
    b.ne .Lwntt_fp_spectral_loop
    ret
.Lwntt_fp_inverse_8:
    mov x5, x13
    mov x6, x14
    mov x9, #32
.Lwntt_fp_inverse_8_group:
    adr x7, .Lwntt_fp_weights_8
    mov x10, #16
.Lwntt_fp_inverse_8_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #16]
    ldr q3, [x6, #16]
    ldr q4, [x5, #32]
    ldr q5, [x6, #32]
    ldr q6, [x5, #48]
    ldr q7, [x6, #48]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmls v24.2d, v3.2d, v11.2d
    fmla v25.2d, v2.2d, v11.2d
    fmls v26.2d, v5.2d, v13.2d
    fmla v27.2d, v4.2d, v13.2d
    fmls v30.2d, v7.2d, v15.2d
    fmla v31.2d, v6.2d, v15.2d
    fadd v16.2d, v0.2d, v24.2d
    fadd v17.2d, v1.2d, v25.2d
    fsub v18.2d, v0.2d, v24.2d
    fsub v19.2d, v1.2d, v25.2d
    fadd v20.2d, v26.2d, v30.2d
    fadd v21.2d, v27.2d, v31.2d
    fsub v22.2d, v26.2d, v30.2d
    fsub v23.2d, v27.2d, v31.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v1.2d, v17.2d, v21.2d
    fsub v24.2d, v18.2d, v23.2d
    fadd v25.2d, v19.2d, v22.2d
    fsub v26.2d, v16.2d, v20.2d
    fsub v27.2d, v17.2d, v21.2d
    fadd v30.2d, v18.2d, v23.2d
    fsub v31.2d, v19.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    str q24, [x5, #16]
    str q25, [x6, #16]
    str q26, [x5, #32]
    str q27, [x6, #32]
    str q30, [x5, #48]
    str q31, [x6, #48]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_8_loop
    add x5, x5, #48
    add x6, x6, #48
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_8_group
    ret
.Lwntt_fp_inverse_32:
    mov x5, x13
    mov x6, x14
    mov x9, #8
.Lwntt_fp_inverse_32_group:
    adr x7, .Lwntt_fp_weights_32
    mov x10, #64
.Lwntt_fp_inverse_32_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #64]
    ldr q3, [x6, #64]
    ldr q4, [x5, #128]
    ldr q5, [x6, #128]
    ldr q6, [x5, #192]
    ldr q7, [x6, #192]
    ldp q10, q11, [x7, #32]
    ldp q12, q13, [x7]
    ldp q14, q15, [x7, #64]
    fmul v24.2d, v2.2d, v10.2d
    fmul v25.2d, v3.2d, v10.2d
    fmul v26.2d, v4.2d, v12.2d
    fmul v27.2d, v5.2d, v12.2d
    fmul v30.2d, v6.2d, v14.2d
    fmul v31.2d, v7.2d, v14.2d
    fmls v24.2d, v3.2d, v11.2d
    fmla v25.2d, v2.2d, v11.2d
    fmls v26.2d, v5.2d, v13.2d
    fmla v27.2d, v4.2d, v13.2d
    fmls v30.2d, v7.2d, v15.2d
    fmla v31.2d, v6.2d, v15.2d
    fadd v16.2d, v0.2d, v24.2d
    fadd v17.2d, v1.2d, v25.2d
    fsub v18.2d, v0.2d, v24.2d
    fsub v19.2d, v1.2d, v25.2d
    fadd v20.2d, v26.2d, v30.2d
    fadd v21.2d, v27.2d, v31.2d
    fsub v22.2d, v26.2d, v30.2d
    fsub v23.2d, v27.2d, v31.2d
    fadd v0.2d, v16.2d, v20.2d
    fadd v1.2d, v17.2d, v21.2d
    fsub v24.2d, v18.2d, v23.2d
    fadd v25.2d, v19.2d, v22.2d
    fsub v26.2d, v16.2d, v20.2d
    fsub v27.2d, v17.2d, v21.2d
    fadd v30.2d, v18.2d, v23.2d
    fsub v31.2d, v19.2d, v22.2d
    str q0, [x5]
    str q1, [x6]
    str q24, [x5, #64]
    str q25, [x6, #64]
    str q26, [x5, #128]
    str q27, [x6, #128]
    str q30, [x5, #192]
    str q31, [x6, #192]
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #96
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_32_loop
    add x5, x5, #192
    add x6, x6, #192
    subs x9, x9, #1
    b.ne .Lwntt_fp_inverse_32_group
    ret
.Lwntt_fp_inverse_256:
    mov x5, x13
    mov x6, x14
    mov x10, #256
    adr x7, .Lwntt_fp_weights_256
    adr x11, .Lwntt_sqrt_half
    ldr q28, [x11]
    adr x11, .Lwntt_scaled_untwist_weights
.Lwntt_fp_inverse_256_loop:
    ldr q0, [x5]
    ldr q1, [x6]
    ldr q2, [x5, #256]
    ldr q3, [x6, #256]
    ldr q4, [x5, #512]
    ldr q5, [x6, #512]
    ldr q6, [x5, #768]
    ldr q7, [x6, #768]
    ldr q8, [x5, #1024]
    ldr q9, [x6, #1024]
    ldr q10, [x5, #1280]
    ldr q11, [x6, #1280]
    ldr q12, [x5, #1536]
    ldr q13, [x6, #1536]
    ldr q14, [x5, #1792]
    ldr q15, [x6, #1792]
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
    ldr q16, [x11]
    ldr q17, [x11, #16]
    fmul v20.2d, v0.2d, v16.2d
    fmul v21.2d, v1.2d, v16.2d
    fmla v20.2d, v1.2d, v17.2d
    fmls v21.2d, v0.2d, v17.2d
    str q20, [x5]
    str q21, [x5, #2048]
    ldr q16, [x11, #512]
    ldr q17, [x11, #528]
    fmul v20.2d, v26.2d, v16.2d
    fmul v21.2d, v27.2d, v16.2d
    fmla v20.2d, v27.2d, v17.2d
    fmls v21.2d, v26.2d, v17.2d
    str q20, [x5, #256]
    str q21, [x5, #2304]
    ldr q16, [x11, #1024]
    ldr q17, [x11, #1040]
    fmul v20.2d, v2.2d, v16.2d
    fmul v21.2d, v3.2d, v16.2d
    fmla v20.2d, v3.2d, v17.2d
    fmls v21.2d, v2.2d, v17.2d
    str q20, [x5, #512]
    str q21, [x5, #2560]
    ldr q16, [x11, #1536]
    ldr q17, [x11, #1552]
    fmul v20.2d, v4.2d, v16.2d
    fmul v21.2d, v5.2d, v16.2d
    fmla v20.2d, v5.2d, v17.2d
    fmls v21.2d, v4.2d, v17.2d
    str q20, [x5, #768]
    str q21, [x5, #2816]
    ldr q16, [x11, #2048]
    ldr q17, [x11, #2064]
    fmul v20.2d, v14.2d, v16.2d
    fmul v21.2d, v15.2d, v16.2d
    fmla v20.2d, v15.2d, v17.2d
    fmls v21.2d, v14.2d, v17.2d
    str q20, [x5, #1024]
    str q21, [x5, #3072]
    ldr q16, [x11, #2560]
    ldr q17, [x11, #2576]
    fmul v20.2d, v6.2d, v16.2d
    fmul v21.2d, v7.2d, v16.2d
    fmla v20.2d, v7.2d, v17.2d
    fmls v21.2d, v6.2d, v17.2d
    str q20, [x5, #1280]
    str q21, [x5, #3328]
    ldr q16, [x11, #3072]
    ldr q17, [x11, #3088]
    fmul v20.2d, v8.2d, v16.2d
    fmul v21.2d, v9.2d, v16.2d
    fmla v20.2d, v9.2d, v17.2d
    fmls v21.2d, v8.2d, v17.2d
    str q20, [x5, #1536]
    str q21, [x5, #3584]
    ldr q16, [x11, #3584]
    ldr q17, [x11, #3600]
    fmul v20.2d, v10.2d, v16.2d
    fmul v21.2d, v11.2d, v16.2d
    fmla v20.2d, v11.2d, v17.2d
    fmls v21.2d, v10.2d, v17.2d
    str q20, [x5, #1792]
    str q21, [x5, #3840]
    add x11, x11, #32
    add x5, x5, #16
    add x6, x6, #16
    add x7, x7, #224
    subs x10, x10, #16
    b.ne .Lwntt_fp_inverse_256_loop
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
    str q<sub_26>, [x6, #1024] // @slothy:writes=[ntt_x6_1024]
    str q<zip1_9>, [x6, #2048] // @slothy:writes=[ntt_x6_2048]
    str q<zip1_9>, [x6, #3072] // @slothy:writes=[ntt_x6_3072]
    str q31, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q31, [x6, #1088] // @slothy:writes=[ntt_x6_1088]
    str q<zip1_21>, [x6, #2112] // @slothy:writes=[ntt_x6_2112]
    sub v<sub_27>.4s, v31.4s, v<zip1_21>.4s
    str q<sub_27>, [x6, #3136] // @slothy:writes=[ntt_x6_3136]
    add v<add_28>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<add_28>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    sub v<sub_29>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<sub_29>, [x6, #1152] // @slothy:writes=[ntt_x6_1152]
    str q<zip2_10>, [x6, #2176] // @slothy:writes=[ntt_x6_2176]
    str q<zip2_10>, [x6, #3200] // @slothy:writes=[ntt_x6_3200]
    str q31, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q31, [x6, #1216] // @slothy:writes=[ntt_x6_1216]
    str q<zip2_22>, [x6, #2240] // @slothy:writes=[ntt_x6_2240]
    sub v<sub_30>.4s, v31.4s, v<zip2_22>.4s
    str q<sub_30>, [x6, #3264] // @slothy:writes=[ntt_x6_3264]
    add v<add_31>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<add_31>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    sub v<sub_32>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<sub_32>, [x6, #1280] // @slothy:writes=[ntt_x6_1280]
    str q<zip1_11>, [x6, #2304] // @slothy:writes=[ntt_x6_2304]
    str q<zip1_11>, [x6, #3328] // @slothy:writes=[ntt_x6_3328]
    str q31, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q31, [x6, #1344] // @slothy:writes=[ntt_x6_1344]
    str q<zip1_23>, [x6, #2368] // @slothy:writes=[ntt_x6_2368]
    sub v<sub_33>.4s, v31.4s, v<zip1_23>.4s
    str q<sub_33>, [x6, #3392] // @slothy:writes=[ntt_x6_3392]
    add v<add_34>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<add_34>, [x6, #384] // @slothy:writes=[ntt_x6_384]
    sub v<sub_35>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<sub_35>, [x6, #1408] // @slothy:writes=[ntt_x6_1408]
    str q<zip2_12>, [x6, #2432] // @slothy:writes=[ntt_x6_2432]
    str q<zip2_12>, [x6, #3456] // @slothy:writes=[ntt_x6_3456]
    str q31, [x6, #448] // @slothy:writes=[ntt_x6_448]
    str q31, [x6, #1472] // @slothy:writes=[ntt_x6_1472]
    str q<zip2_24>, [x6, #2496] // @slothy:writes=[ntt_x6_2496]
    sub v<sub_36>.4s, v31.4s, v<zip2_24>.4s
    str q<sub_36>, [x6, #3520] // @slothy:writes=[ntt_x6_3520]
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
    str q<sub_26>, [x6, #1040] // @slothy:writes=[ntt_x6_1040]
    str q<zip1_9>, [x6, #2064] // @slothy:writes=[ntt_x6_2064]
    str q<zip1_9>, [x6, #3088] // @slothy:writes=[ntt_x6_3088]
    str q31, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q31, [x6, #1104] // @slothy:writes=[ntt_x6_1104]
    str q<zip1_21>, [x6, #2128] // @slothy:writes=[ntt_x6_2128]
    sub v<sub_27>.4s, v31.4s, v<zip1_21>.4s
    str q<sub_27>, [x6, #3152] // @slothy:writes=[ntt_x6_3152]
    add v<add_28>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<add_28>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    sub v<sub_29>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<sub_29>, [x6, #1168] // @slothy:writes=[ntt_x6_1168]
    str q<zip2_10>, [x6, #2192] // @slothy:writes=[ntt_x6_2192]
    str q<zip2_10>, [x6, #3216] // @slothy:writes=[ntt_x6_3216]
    str q31, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q31, [x6, #1232] // @slothy:writes=[ntt_x6_1232]
    str q<zip2_22>, [x6, #2256] // @slothy:writes=[ntt_x6_2256]
    sub v<sub_30>.4s, v31.4s, v<zip2_22>.4s
    str q<sub_30>, [x6, #3280] // @slothy:writes=[ntt_x6_3280]
    add v<add_31>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<add_31>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    sub v<sub_32>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<sub_32>, [x6, #1296] // @slothy:writes=[ntt_x6_1296]
    str q<zip1_11>, [x6, #2320] // @slothy:writes=[ntt_x6_2320]
    str q<zip1_11>, [x6, #3344] // @slothy:writes=[ntt_x6_3344]
    str q31, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q31, [x6, #1360] // @slothy:writes=[ntt_x6_1360]
    str q<zip1_23>, [x6, #2384] // @slothy:writes=[ntt_x6_2384]
    sub v<sub_33>.4s, v31.4s, v<zip1_23>.4s
    str q<sub_33>, [x6, #3408] // @slothy:writes=[ntt_x6_3408]
    add v<add_34>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<add_34>, [x6, #400] // @slothy:writes=[ntt_x6_400]
    sub v<sub_35>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<sub_35>, [x6, #1424] // @slothy:writes=[ntt_x6_1424]
    str q<zip2_12>, [x6, #2448] // @slothy:writes=[ntt_x6_2448]
    str q<zip2_12>, [x6, #3472] // @slothy:writes=[ntt_x6_3472]
    str q31, [x6, #464] // @slothy:writes=[ntt_x6_464]
    str q31, [x6, #1488] // @slothy:writes=[ntt_x6_1488]
    str q<zip2_24>, [x6, #2512] // @slothy:writes=[ntt_x6_2512]
    sub v<sub_36>.4s, v31.4s, v<zip2_24>.4s
    str q<sub_36>, [x6, #3536] // @slothy:writes=[ntt_x6_3536]
slothy_zone1_end:

    // Use the lower-half support to absorb the second forward layer.
slothy_zone2_begin:
    ldr q<input_1>, [x5, #512] // @slothy:reads=[ntt_x5_512]
    ldr q<input_2>, [x5, #576] // @slothy:reads=[ntt_x5_576]
    ldr q<input_3>, [x5, #640] // @slothy:reads=[ntt_x5_640]
    ldr q<input_4>, [x5, #704] // @slothy:reads=[ntt_x5_704]
    zip1 v<zip1_5>.4s, v<input_1>.4s, v<input_2>.4s
    zip2 v<zip2_6>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_7>.4s, v<input_3>.4s, v<input_4>.4s
    zip2 v<zip2_8>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_9>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip2 v<zip2_10>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip1 v<zip1_11>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    zip2 v<zip2_12>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    ldr q<input_13>, [x5, #544] // @slothy:reads=[ntt_x5_544]
    ldr q<input_14>, [x5, #608] // @slothy:reads=[ntt_x5_608]
    ldr q<input_15>, [x5, #672] // @slothy:reads=[ntt_x5_672]
    ldr q<input_16>, [x5, #736] // @slothy:reads=[ntt_x5_736]
    zip1 v<zip1_17>.4s, v<input_13>.4s, v<input_14>.4s
    zip2 v<zip2_18>.4s, v<input_13>.4s, v<input_14>.4s
    zip1 v<zip1_19>.4s, v<input_15>.4s, v<input_16>.4s
    zip2 v<zip2_20>.4s, v<input_15>.4s, v<input_16>.4s
    zip1 v<zip1_21>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip2 v<zip2_22>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip1 v<zip1_23>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    zip2 v<zip2_24>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    add v<add_25>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<add_25>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    sub v<sub_26>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<sub_26>, [x6, #1056] // @slothy:writes=[ntt_x6_1056]
    str q<zip1_9>, [x6, #2080] // @slothy:writes=[ntt_x6_2080]
    str q<zip1_9>, [x6, #3104] // @slothy:writes=[ntt_x6_3104]
    str q31, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q31, [x6, #1120] // @slothy:writes=[ntt_x6_1120]
    str q<zip1_21>, [x6, #2144] // @slothy:writes=[ntt_x6_2144]
    sub v<sub_27>.4s, v31.4s, v<zip1_21>.4s
    str q<sub_27>, [x6, #3168] // @slothy:writes=[ntt_x6_3168]
    add v<add_28>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<add_28>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    sub v<sub_29>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<sub_29>, [x6, #1184] // @slothy:writes=[ntt_x6_1184]
    str q<zip2_10>, [x6, #2208] // @slothy:writes=[ntt_x6_2208]
    str q<zip2_10>, [x6, #3232] // @slothy:writes=[ntt_x6_3232]
    str q31, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q31, [x6, #1248] // @slothy:writes=[ntt_x6_1248]
    str q<zip2_22>, [x6, #2272] // @slothy:writes=[ntt_x6_2272]
    sub v<sub_30>.4s, v31.4s, v<zip2_22>.4s
    str q<sub_30>, [x6, #3296] // @slothy:writes=[ntt_x6_3296]
    add v<add_31>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<add_31>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    sub v<sub_32>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<sub_32>, [x6, #1312] // @slothy:writes=[ntt_x6_1312]
    str q<zip1_11>, [x6, #2336] // @slothy:writes=[ntt_x6_2336]
    str q<zip1_11>, [x6, #3360] // @slothy:writes=[ntt_x6_3360]
    str q31, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q31, [x6, #1376] // @slothy:writes=[ntt_x6_1376]
    str q<zip1_23>, [x6, #2400] // @slothy:writes=[ntt_x6_2400]
    sub v<sub_33>.4s, v31.4s, v<zip1_23>.4s
    str q<sub_33>, [x6, #3424] // @slothy:writes=[ntt_x6_3424]
    add v<add_34>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<add_34>, [x6, #416] // @slothy:writes=[ntt_x6_416]
    sub v<sub_35>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<sub_35>, [x6, #1440] // @slothy:writes=[ntt_x6_1440]
    str q<zip2_12>, [x6, #2464] // @slothy:writes=[ntt_x6_2464]
    str q<zip2_12>, [x6, #3488] // @slothy:writes=[ntt_x6_3488]
    str q31, [x6, #480] // @slothy:writes=[ntt_x6_480]
    str q31, [x6, #1504] // @slothy:writes=[ntt_x6_1504]
    str q<zip2_24>, [x6, #2528] // @slothy:writes=[ntt_x6_2528]
    sub v<sub_36>.4s, v31.4s, v<zip2_24>.4s
    str q<sub_36>, [x6, #3552] // @slothy:writes=[ntt_x6_3552]
slothy_zone2_end:

    // Use the lower-half support to absorb the second forward layer.
slothy_zone3_begin:
    ldr q<input_1>, [x5, #768] // @slothy:reads=[ntt_x5_768]
    ldr q<input_2>, [x5, #832] // @slothy:reads=[ntt_x5_832]
    ldr q<input_3>, [x5, #896] // @slothy:reads=[ntt_x5_896]
    ldr q<input_4>, [x5, #960] // @slothy:reads=[ntt_x5_960]
    zip1 v<zip1_5>.4s, v<input_1>.4s, v<input_2>.4s
    zip2 v<zip2_6>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_7>.4s, v<input_3>.4s, v<input_4>.4s
    zip2 v<zip2_8>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_9>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip2 v<zip2_10>.2d, v<zip1_5>.2d, v<zip1_7>.2d
    zip1 v<zip1_11>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    zip2 v<zip2_12>.2d, v<zip2_6>.2d, v<zip2_8>.2d
    ldr q<input_13>, [x5, #800] // @slothy:reads=[ntt_x5_800]
    ldr q<input_14>, [x5, #864] // @slothy:reads=[ntt_x5_864]
    ldr q<input_15>, [x5, #928] // @slothy:reads=[ntt_x5_928]
    ldr q<input_16>, [x5, #992] // @slothy:reads=[ntt_x5_992]
    zip1 v<zip1_17>.4s, v<input_13>.4s, v<input_14>.4s
    zip2 v<zip2_18>.4s, v<input_13>.4s, v<input_14>.4s
    zip1 v<zip1_19>.4s, v<input_15>.4s, v<input_16>.4s
    zip2 v<zip2_20>.4s, v<input_15>.4s, v<input_16>.4s
    zip1 v<zip1_21>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip2 v<zip2_22>.2d, v<zip1_17>.2d, v<zip1_19>.2d
    zip1 v<zip1_23>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    zip2 v<zip2_24>.2d, v<zip2_18>.2d, v<zip2_20>.2d
    add v<add_25>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<add_25>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    sub v<sub_26>.4s, v<zip1_9>.4s, v<zip1_21>.4s
    str q<sub_26>, [x6, #1072] // @slothy:writes=[ntt_x6_1072]
    str q<zip1_9>, [x6, #2096] // @slothy:writes=[ntt_x6_2096]
    str q<zip1_9>, [x6, #3120] // @slothy:writes=[ntt_x6_3120]
    str q31, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q31, [x6, #1136] // @slothy:writes=[ntt_x6_1136]
    str q<zip1_21>, [x6, #2160] // @slothy:writes=[ntt_x6_2160]
    sub v<sub_27>.4s, v31.4s, v<zip1_21>.4s
    str q<sub_27>, [x6, #3184] // @slothy:writes=[ntt_x6_3184]
    add v<add_28>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<add_28>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    sub v<sub_29>.4s, v<zip2_10>.4s, v<zip2_22>.4s
    str q<sub_29>, [x6, #1200] // @slothy:writes=[ntt_x6_1200]
    str q<zip2_10>, [x6, #2224] // @slothy:writes=[ntt_x6_2224]
    str q<zip2_10>, [x6, #3248] // @slothy:writes=[ntt_x6_3248]
    str q31, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q31, [x6, #1264] // @slothy:writes=[ntt_x6_1264]
    str q<zip2_22>, [x6, #2288] // @slothy:writes=[ntt_x6_2288]
    sub v<sub_30>.4s, v31.4s, v<zip2_22>.4s
    str q<sub_30>, [x6, #3312] // @slothy:writes=[ntt_x6_3312]
    add v<add_31>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<add_31>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    sub v<sub_32>.4s, v<zip1_11>.4s, v<zip1_23>.4s
    str q<sub_32>, [x6, #1328] // @slothy:writes=[ntt_x6_1328]
    str q<zip1_11>, [x6, #2352] // @slothy:writes=[ntt_x6_2352]
    str q<zip1_11>, [x6, #3376] // @slothy:writes=[ntt_x6_3376]
    str q31, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q31, [x6, #1392] // @slothy:writes=[ntt_x6_1392]
    str q<zip1_23>, [x6, #2416] // @slothy:writes=[ntt_x6_2416]
    sub v<sub_33>.4s, v31.4s, v<zip1_23>.4s
    str q<sub_33>, [x6, #3440] // @slothy:writes=[ntt_x6_3440]
    add v<add_34>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<add_34>, [x6, #432] // @slothy:writes=[ntt_x6_432]
    sub v<sub_35>.4s, v<zip2_12>.4s, v<zip2_24>.4s
    str q<sub_35>, [x6, #1456] // @slothy:writes=[ntt_x6_1456]
    str q<zip2_12>, [x6, #2480] // @slothy:writes=[ntt_x6_2480]
    str q<zip2_12>, [x6, #3504] // @slothy:writes=[ntt_x6_3504]
    str q31, [x6, #496] // @slothy:writes=[ntt_x6_496]
    str q31, [x6, #1520] // @slothy:writes=[ntt_x6_1520]
    str q<zip2_24>, [x6, #2544] // @slothy:writes=[ntt_x6_2544]
    sub v<sub_36>.4s, v31.4s, v<zip2_24>.4s
    str q<sub_36>, [x6, #3568] // @slothy:writes=[ntt_x6_3568]
slothy_zone3_end:
    add x5, x5, #16
    add x6, x6, #512
    subs x9, x9, #1
    b.ne .Lwntt_ring_pack
    ret
.Lwntt_ring_forward:
    mov x17, x30
    add x5, x12, #0
    add x6, x12, #256
    add x7, x12, #512
    add x8, x12, #768
    mov x9, #2
    bl .Lwntt_ring_forward_four_0
    add x5, x12, #1024
    add x6, x12, #1280
    add x7, x12, #1536
    add x8, x12, #1792
    mov x9, #2
    bl .Lwntt_ring_forward_four_16
    add x5, x12, #2048
    add x6, x12, #2560
    mov x9, #4
    bl .Lwntt_ring_forward_8
    add x5, x12, #2048
    add x6, x12, #2304
    mov x9, #2
    bl .Lwntt_ring_forward_4
    add x5, x12, #2560
    add x6, x12, #2816
    mov x9, #2
    bl .Lwntt_ring_forward_20
    add x5, x12, #3072
    add x6, x12, #3584
    mov x9, #4
    bl .Lwntt_ring_forward_24
    add x5, x12, #3072
    add x6, x12, #3328
    mov x9, #2
    bl .Lwntt_ring_forward_12
    add x5, x12, #3584
    add x6, x12, #3840
    mov x9, #2
    bl .Lwntt_ring_forward_28
    ret x17
.Lwntt_ring_forward_4:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone4_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_17>.4s, v<input_1>.4s, v<input_16>.4s
    add v<add_18>.4s, v<input_1>.4s, v<input_16>.4s
    add v<add_19>.4s, v<input_2>.4s, v<input_9>.4s
    sub v<sub_20>.4s, v<input_2>.4s, v<input_9>.4s
    add v<add_21>.4s, v<input_3>.4s, v<input_10>.4s
    sub v<sub_22>.4s, v<input_3>.4s, v<input_10>.4s
    add v<add_23>.4s, v<input_4>.4s, v<input_11>.4s
    sub v<sub_24>.4s, v<input_4>.4s, v<input_11>.4s
    add v<add_25>.4s, v<input_5>.4s, v<input_12>.4s
    sub v<sub_26>.4s, v<input_5>.4s, v<input_12>.4s
    add v<add_27>.4s, v<input_6>.4s, v<input_13>.4s
    sub v<sub_28>.4s, v<input_6>.4s, v<input_13>.4s
    add v<add_29>.4s, v<input_7>.4s, v<input_14>.4s
    sub v<sub_30>.4s, v<input_7>.4s, v<input_14>.4s
    add v<add_31>.4s, v<input_8>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_15>.4s
    str q<sub_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_19>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_20>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_21>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_22>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_23>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_25>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_26>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_27>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_28>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_29>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_30>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_31>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_32>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone4_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_4
    ret
.Lwntt_ring_forward_8:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone5_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_17>.4s, v<input_1>.4s, v<input_15>.4s
    add v<add_18>.4s, v<input_1>.4s, v<input_15>.4s
    sub v<sub_19>.4s, v<input_2>.4s, v<input_16>.4s
    add v<add_20>.4s, v<input_2>.4s, v<input_16>.4s
    add v<add_21>.4s, v<input_3>.4s, v<input_9>.4s
    sub v<sub_22>.4s, v<input_3>.4s, v<input_9>.4s
    add v<add_23>.4s, v<input_4>.4s, v<input_10>.4s
    sub v<sub_24>.4s, v<input_4>.4s, v<input_10>.4s
    add v<add_25>.4s, v<input_5>.4s, v<input_11>.4s
    sub v<sub_26>.4s, v<input_5>.4s, v<input_11>.4s
    add v<add_27>.4s, v<input_6>.4s, v<input_12>.4s
    sub v<sub_28>.4s, v<input_6>.4s, v<input_12>.4s
    add v<add_29>.4s, v<input_7>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_7>.4s, v<input_13>.4s
    add v<add_31>.4s, v<input_8>.4s, v<input_14>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_14>.4s
    str q<sub_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_19>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_20>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_21>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_22>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_23>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_25>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_26>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_27>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_28>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_29>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_30>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_31>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_32>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone5_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_8
    ret
.Lwntt_ring_forward_12:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone6_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_17>.4s, v<input_1>.4s, v<input_14>.4s
    add v<add_18>.4s, v<input_1>.4s, v<input_14>.4s
    sub v<sub_19>.4s, v<input_2>.4s, v<input_15>.4s
    add v<add_20>.4s, v<input_2>.4s, v<input_15>.4s
    sub v<sub_21>.4s, v<input_3>.4s, v<input_16>.4s
    add v<add_22>.4s, v<input_3>.4s, v<input_16>.4s
    add v<add_23>.4s, v<input_4>.4s, v<input_9>.4s
    sub v<sub_24>.4s, v<input_4>.4s, v<input_9>.4s
    add v<add_25>.4s, v<input_5>.4s, v<input_10>.4s
    sub v<sub_26>.4s, v<input_5>.4s, v<input_10>.4s
    add v<add_27>.4s, v<input_6>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_6>.4s, v<input_11>.4s
    add v<add_29>.4s, v<input_7>.4s, v<input_12>.4s
    sub v<sub_30>.4s, v<input_7>.4s, v<input_12>.4s
    add v<add_31>.4s, v<input_8>.4s, v<input_13>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_13>.4s
    str q<sub_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_19>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_20>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_21>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_22>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_23>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_25>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_26>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_27>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_28>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_29>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_30>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_31>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_32>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone6_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_12
    ret
.Lwntt_ring_forward_20:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone7_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_17>.4s, v<input_1>.4s, v<input_12>.4s
    add v<add_18>.4s, v<input_1>.4s, v<input_12>.4s
    sub v<sub_19>.4s, v<input_2>.4s, v<input_13>.4s
    add v<add_20>.4s, v<input_2>.4s, v<input_13>.4s
    sub v<sub_21>.4s, v<input_3>.4s, v<input_14>.4s
    add v<add_22>.4s, v<input_3>.4s, v<input_14>.4s
    sub v<sub_23>.4s, v<input_4>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_4>.4s, v<input_15>.4s
    sub v<sub_25>.4s, v<input_5>.4s, v<input_16>.4s
    add v<add_26>.4s, v<input_5>.4s, v<input_16>.4s
    add v<add_27>.4s, v<input_6>.4s, v<input_9>.4s
    sub v<sub_28>.4s, v<input_6>.4s, v<input_9>.4s
    add v<add_29>.4s, v<input_7>.4s, v<input_10>.4s
    sub v<sub_30>.4s, v<input_7>.4s, v<input_10>.4s
    add v<add_31>.4s, v<input_8>.4s, v<input_11>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_11>.4s
    str q<sub_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_19>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_20>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_21>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_22>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_23>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<sub_25>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<add_26>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_27>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_28>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_29>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_30>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_31>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_32>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone7_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_20
    ret
.Lwntt_ring_forward_24:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone8_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_17>.4s, v<input_1>.4s, v<input_11>.4s
    add v<add_18>.4s, v<input_1>.4s, v<input_11>.4s
    sub v<sub_19>.4s, v<input_2>.4s, v<input_12>.4s
    add v<add_20>.4s, v<input_2>.4s, v<input_12>.4s
    sub v<sub_21>.4s, v<input_3>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_3>.4s, v<input_13>.4s
    sub v<sub_23>.4s, v<input_4>.4s, v<input_14>.4s
    add v<add_24>.4s, v<input_4>.4s, v<input_14>.4s
    sub v<sub_25>.4s, v<input_5>.4s, v<input_15>.4s
    add v<add_26>.4s, v<input_5>.4s, v<input_15>.4s
    sub v<sub_27>.4s, v<input_6>.4s, v<input_16>.4s
    add v<add_28>.4s, v<input_6>.4s, v<input_16>.4s
    add v<add_29>.4s, v<input_7>.4s, v<input_9>.4s
    sub v<sub_30>.4s, v<input_7>.4s, v<input_9>.4s
    add v<add_31>.4s, v<input_8>.4s, v<input_10>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_10>.4s
    str q<sub_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_19>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_20>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_21>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_22>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_23>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<sub_25>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<add_26>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<sub_27>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<add_28>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_29>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_30>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_31>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_32>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone8_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_24
    ret
.Lwntt_ring_forward_28:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone9_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_17>.4s, v<input_1>.4s, v<input_10>.4s
    add v<add_18>.4s, v<input_1>.4s, v<input_10>.4s
    sub v<sub_19>.4s, v<input_2>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_2>.4s, v<input_11>.4s
    sub v<sub_21>.4s, v<input_3>.4s, v<input_12>.4s
    add v<add_22>.4s, v<input_3>.4s, v<input_12>.4s
    sub v<sub_23>.4s, v<input_4>.4s, v<input_13>.4s
    add v<add_24>.4s, v<input_4>.4s, v<input_13>.4s
    sub v<sub_25>.4s, v<input_5>.4s, v<input_14>.4s
    add v<add_26>.4s, v<input_5>.4s, v<input_14>.4s
    sub v<sub_27>.4s, v<input_6>.4s, v<input_15>.4s
    add v<add_28>.4s, v<input_6>.4s, v<input_15>.4s
    sub v<sub_29>.4s, v<input_7>.4s, v<input_16>.4s
    add v<add_30>.4s, v<input_7>.4s, v<input_16>.4s
    add v<add_31>.4s, v<input_8>.4s, v<input_9>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_9>.4s
    str q<sub_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_19>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_20>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_21>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_22>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_23>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_24>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<sub_25>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<add_26>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<sub_27>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<add_28>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<sub_29>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<add_30>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_31>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_32>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone9_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_28
    ret
.Lwntt_ring_forward_four_0:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone10_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_3>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_4>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_5>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_6>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_8>, [x8, #64] // @slothy:reads=[ntt_x8_64]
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
    str q<add_22>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_23>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_20>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<add_24>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    str q<sub_21>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_25>, [x8, #64] // @slothy:writes=[ntt_x8_64]
slothy_zone10_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone11_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_3>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_4>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_5>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_6>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    ldr q<input_7>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_8>, [x8, #80] // @slothy:reads=[ntt_x8_80]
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
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_18>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_23>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_20>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<add_24>, [x7, #80] // @slothy:writes=[ntt_x7_80]
    str q<sub_21>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_25>, [x8, #80] // @slothy:writes=[ntt_x8_80]
slothy_zone11_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone12_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_3>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_4>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_5>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_6>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    ldr q<input_7>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_8>, [x8, #96] // @slothy:reads=[ntt_x8_96]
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
    str q<add_17>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_22>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_18>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_23>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_20>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<add_24>, [x7, #96] // @slothy:writes=[ntt_x7_96]
    str q<sub_21>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_25>, [x8, #96] // @slothy:writes=[ntt_x8_96]
slothy_zone12_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone13_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_3>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_4>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_5>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_6>, [x7, #112] // @slothy:reads=[ntt_x7_112]
    ldr q<input_7>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_8>, [x8, #112] // @slothy:reads=[ntt_x8_112]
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
    str q<add_17>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_22>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_18>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<sub_23>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<add_20>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<add_24>, [x7, #112] // @slothy:writes=[ntt_x7_112]
    str q<sub_21>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    str q<sub_25>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone13_end:
    add x5, x5, #128
    add x6, x6, #128
    add x7, x7, #128
    add x8, x8, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_four_0
    ret
.Lwntt_ring_forward_four_16:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone14_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_7>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_8>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_9>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_10>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_11>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    ldr q<input_12>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    ldr q<input_13>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_14>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_15>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    ldr q<input_16>, [x8, #96] // @slothy:reads=[ntt_x8_96]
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
    str q<add_44>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_49>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<add_53>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_40>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<sub_45>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<sub_50>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<sub_54>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_42>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<add_47>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<add_51>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    str q<add_55>, [x7, #96] // @slothy:writes=[ntt_x7_96]
    str q<sub_43>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_48>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_52>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    str q<sub_56>, [x8, #96] // @slothy:writes=[ntt_x8_96]
slothy_zone14_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone15_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_5>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_6>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_7>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_8>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_9>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_10>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_11>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    ldr q<input_12>, [x7, #112] // @slothy:reads=[ntt_x7_112]
    ldr q<input_13>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_14>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_15>, [x8, #80] // @slothy:reads=[ntt_x8_80]
    ldr q<input_16>, [x8, #112] // @slothy:reads=[ntt_x8_112]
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
    str q<add_39>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_44>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_49>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<add_53>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_40>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<sub_45>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<sub_50>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<sub_54>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<add_42>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<add_47>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<add_51>, [x7, #80] // @slothy:writes=[ntt_x7_80]
    str q<add_55>, [x7, #112] // @slothy:writes=[ntt_x7_112]
    str q<sub_43>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_48>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    str q<sub_52>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    str q<sub_56>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone15_end:
    add x5, x5, #128
    add x6, x6, #128
    add x7, x7, #128
    add x8, x8, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_forward_four_16
    ret
.Lwntt_ring_inverse:
    mov x17, x30
    add x5, x12, #0
    add x6, x12, #256
    mov x9, #2
    bl .Lwntt_ring_inverse_0
    add x5, x12, #512
    add x6, x12, #768
    mov x9, #2
    bl .Lwntt_ring_inverse_16
    add x5, x12, #1024
    add x6, x12, #1280
    mov x9, #2
    bl .Lwntt_ring_inverse_8
    add x5, x12, #1536
    add x6, x12, #1792
    mov x9, #2
    bl .Lwntt_ring_inverse_24
    add x5, x12, #2048
    add x6, x12, #2304
    mov x9, #2
    bl .Lwntt_ring_inverse_4
    add x5, x12, #2560
    add x6, x12, #2816
    mov x9, #2
    bl .Lwntt_ring_inverse_20
    add x5, x12, #3072
    add x6, x12, #3328
    mov x9, #2
    bl .Lwntt_ring_inverse_12
    add x5, x12, #3584
    add x6, x12, #3840
    mov x9, #2
    bl .Lwntt_ring_inverse_28
    add x5, x12, #0
    add x6, x12, #512
    add x7, x12, #1024
    add x8, x12, #1536
    mov x9, #4
    bl .Lwntt_ring_inverse_four_0
    add x5, x12, #2048
    add x6, x12, #2560
    add x7, x12, #3072
    add x8, x12, #3584
    mov x9, #4
    bl .Lwntt_ring_inverse_four_16
    ret x17
.Lwntt_ring_inverse_0:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone16_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_25>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_26>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_27>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_28>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_29>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_30>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_31>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_32>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone16_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_0
    ret
.Lwntt_ring_inverse_4:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone17_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_33>.4s, v31.4s, v<sub_25>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_26>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_27>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_28>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_29>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_30>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_31>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_32>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_33>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone17_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_4
    ret
.Lwntt_ring_inverse_8:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone18_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_33>.4s, v31.4s, v<sub_25>.4s
    sub v<sub_34>.4s, v31.4s, v<sub_26>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_27>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_28>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_29>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_30>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_31>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_32>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_33>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_34>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone18_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_8
    ret
.Lwntt_ring_inverse_12:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone19_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_33>.4s, v31.4s, v<sub_25>.4s
    sub v<sub_34>.4s, v31.4s, v<sub_26>.4s
    sub v<sub_35>.4s, v31.4s, v<sub_27>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_28>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_29>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_30>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_31>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_32>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_33>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_34>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_35>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone19_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_12
    ret
.Lwntt_ring_inverse_16:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone20_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_33>.4s, v31.4s, v<sub_25>.4s
    sub v<sub_34>.4s, v31.4s, v<sub_26>.4s
    sub v<sub_35>.4s, v31.4s, v<sub_27>.4s
    sub v<sub_36>.4s, v31.4s, v<sub_28>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_29>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_30>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_31>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_32>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_33>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_34>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_35>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_36>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone20_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_16
    ret
.Lwntt_ring_inverse_20:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone21_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_33>.4s, v31.4s, v<sub_25>.4s
    sub v<sub_34>.4s, v31.4s, v<sub_26>.4s
    sub v<sub_35>.4s, v31.4s, v<sub_27>.4s
    sub v<sub_36>.4s, v31.4s, v<sub_28>.4s
    sub v<sub_37>.4s, v31.4s, v<sub_29>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_30>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_31>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_32>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_33>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_34>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_35>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_36>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_37>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone21_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_20
    ret
.Lwntt_ring_inverse_24:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone22_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_33>.4s, v31.4s, v<sub_25>.4s
    sub v<sub_34>.4s, v31.4s, v<sub_26>.4s
    sub v<sub_35>.4s, v31.4s, v<sub_27>.4s
    sub v<sub_36>.4s, v31.4s, v<sub_28>.4s
    sub v<sub_37>.4s, v31.4s, v<sub_29>.4s
    sub v<sub_38>.4s, v31.4s, v<sub_30>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_31>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_32>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_33>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_34>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_35>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_36>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_37>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_38>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone22_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_24
    ret
.Lwntt_ring_inverse_28:

    // Combine two ring rows with a signed coefficient rotation.
slothy_zone23_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_5>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_6>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_7>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_8>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_12>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_13>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_14>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_15>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_16>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    add v<add_17>.4s, v<input_1>.4s, v<input_9>.4s
    add v<add_18>.4s, v<input_2>.4s, v<input_10>.4s
    add v<add_19>.4s, v<input_3>.4s, v<input_11>.4s
    add v<add_20>.4s, v<input_4>.4s, v<input_12>.4s
    add v<add_21>.4s, v<input_5>.4s, v<input_13>.4s
    add v<add_22>.4s, v<input_6>.4s, v<input_14>.4s
    add v<add_23>.4s, v<input_7>.4s, v<input_15>.4s
    add v<add_24>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_25>.4s, v<input_1>.4s, v<input_9>.4s
    sub v<sub_26>.4s, v<input_2>.4s, v<input_10>.4s
    sub v<sub_27>.4s, v<input_3>.4s, v<input_11>.4s
    sub v<sub_28>.4s, v<input_4>.4s, v<input_12>.4s
    sub v<sub_29>.4s, v<input_5>.4s, v<input_13>.4s
    sub v<sub_30>.4s, v<input_6>.4s, v<input_14>.4s
    sub v<sub_31>.4s, v<input_7>.4s, v<input_15>.4s
    sub v<sub_32>.4s, v<input_8>.4s, v<input_16>.4s
    sub v<sub_33>.4s, v31.4s, v<sub_25>.4s
    sub v<sub_34>.4s, v31.4s, v<sub_26>.4s
    sub v<sub_35>.4s, v31.4s, v<sub_27>.4s
    sub v<sub_36>.4s, v31.4s, v<sub_28>.4s
    sub v<sub_37>.4s, v31.4s, v<sub_29>.4s
    sub v<sub_38>.4s, v31.4s, v<sub_30>.4s
    sub v<sub_39>.4s, v31.4s, v<sub_31>.4s
    str q<add_17>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_32>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_33>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_34>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_20>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_35>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_36>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<add_22>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_37>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<add_23>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_38>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<add_24>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_39>, [x6, #112] // @slothy:writes=[ntt_x6_112]
slothy_zone23_end:
    add x5, x5, #128
    add x6, x6, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_28
    ret
.Lwntt_ring_inverse_four_0:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone24_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_3>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_4>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_5>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_6>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    ldr q<input_7>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_8>, [x8, #64] // @slothy:reads=[ntt_x8_64]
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
    str q<add_21>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<add_19>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_24>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<sub_18>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<sub_22>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    str q<sub_20>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_25>, [x8, #64] // @slothy:writes=[ntt_x8_64]
slothy_zone24_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone25_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_3>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_4>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_5>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_6>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    ldr q<input_7>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_8>, [x8, #80] // @slothy:reads=[ntt_x8_80]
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
    str q<add_21>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<add_19>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_24>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<sub_18>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<sub_22>, [x7, #80] // @slothy:writes=[ntt_x7_80]
    str q<sub_20>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_25>, [x8, #80] // @slothy:writes=[ntt_x8_80]
slothy_zone25_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone26_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_3>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_4>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_5>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_6>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    ldr q<input_7>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_8>, [x8, #96] // @slothy:reads=[ntt_x8_96]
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
    str q<add_17>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_21>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<add_19>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_24>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<sub_18>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<sub_22>, [x7, #96] // @slothy:writes=[ntt_x7_96]
    str q<sub_20>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_25>, [x8, #96] // @slothy:writes=[ntt_x8_96]
slothy_zone26_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone27_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_3>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_4>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_5>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_6>, [x7, #112] // @slothy:reads=[ntt_x7_112]
    ldr q<input_7>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_8>, [x8, #112] // @slothy:reads=[ntt_x8_112]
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
    str q<add_17>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_21>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<add_19>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_24>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<sub_18>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<sub_22>, [x7, #112] // @slothy:writes=[ntt_x7_112]
    str q<sub_20>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    str q<sub_25>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone27_end:
    add x5, x5, #128
    add x6, x6, #128
    add x7, x7, #128
    add x8, x8, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_four_0
    ret
.Lwntt_ring_inverse_four_16:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone28_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_5>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_6>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_7>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_8>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_9>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_10>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_11>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    ldr q<input_12>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    ldr q<input_13>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_14>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_15>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    ldr q<input_16>, [x8, #96] // @slothy:reads=[ntt_x8_96]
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
    str q<add_37>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_41>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<add_46>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<add_39>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<add_44>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<add_49>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<sub_51>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<sub_42>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<sub_47>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    str q<sub_52>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    str q<sub_53>, [x7, #96] // @slothy:writes=[ntt_x7_96]
    str q<sub_50>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_54>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_55>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    str q<sub_56>, [x8, #96] // @slothy:writes=[ntt_x8_96]
slothy_zone28_end:

    // Keep two outer layers in registers over a closed orbit of ring coordinates.
slothy_zone29_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_5>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_6>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_7>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_8>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_9>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_10>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_11>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    ldr q<input_12>, [x7, #112] // @slothy:reads=[ntt_x7_112]
    ldr q<input_13>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_14>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_15>, [x8, #80] // @slothy:reads=[ntt_x8_80]
    ldr q<input_16>, [x8, #112] // @slothy:reads=[ntt_x8_112]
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
    str q<add_33>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_37>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<add_41>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<add_46>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<add_39>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<add_44>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<add_49>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<sub_51>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<sub_42>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    str q<sub_47>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    str q<sub_52>, [x7, #80] // @slothy:writes=[ntt_x7_80]
    str q<sub_53>, [x7, #112] // @slothy:writes=[ntt_x7_112]
    str q<sub_50>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_54>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    str q<sub_55>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    str q<sub_56>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone29_end:
    add x5, x5, #128
    add x6, x6, #128
    add x7, x7, #128
    add x8, x8, #128
    subs x9, x9, #1
    b.ne .Lwntt_ring_inverse_four_16
    ret
.Lwntt_ring_products:
    mov x17, x30
    mov x12, x3
    mov x11, x4
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_0
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_0
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_0
    add x12, x12, #512
    add x11, x11, #512
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_8
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_8
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_8
    add x12, x12, #512
    add x11, x11, #512
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_4
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_4
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_4
    add x12, x12, #512
    add x11, x11, #512
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_12
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_12
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_12
    add x12, x12, #512
    add x11, x11, #512
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_2
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_2
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_2
    add x12, x12, #512
    add x11, x11, #512
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_10
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_10
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_10
    add x12, x12, #512
    add x11, x11, #512
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_6
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_6
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_6
    add x12, x12, #512
    add x11, x11, #512
    mov x5, x12
    mov x6, x10
    bl .Lwntt_ring_gather_14
    mov x5, x11
    add x6, x10, #512
    bl .Lwntt_ring_gather_14
    bl .Lwntt_ring_point_block
    add x5, x10, #1024
    mov x6, x12
    bl .Lwntt_ring_scatter_14
    add x12, x12, #512
    add x11, x11, #512
    ret x17
.Lwntt_ring_point_block:
    mov x9, x30
    add x5, x10, #0
    add x6, x10, #512
    add x7, x10, #3072
    bl .Lwntt_ring_leaf
    add x5, x10, #128
    add x6, x10, #640
    add x7, x10, #3200
    bl .Lwntt_ring_leaf
    add x5, x10, #0
    add x6, x10, #512
    add x7, x10, #2816
    add x8, x10, #2944
    bl .Lwntt_ring_sum_8
    add x5, x10, #2816
    add x6, x10, #2944
    add x7, x10, #3328
    bl .Lwntt_ring_leaf
    add x5, x10, #3072
    add x6, x10, #3200
    add x7, x10, #3328
    add x8, x10, #2048
    bl .Lwntt_ring_interp_8
    add x5, x10, #256
    add x6, x10, #768
    add x7, x10, #3072
    bl .Lwntt_ring_leaf
    add x5, x10, #384
    add x6, x10, #896
    add x7, x10, #3200
    bl .Lwntt_ring_leaf
    add x5, x10, #256
    add x6, x10, #768
    add x7, x10, #2816
    add x8, x10, #2944
    bl .Lwntt_ring_sum_8
    add x5, x10, #2816
    add x6, x10, #2944
    add x7, x10, #3328
    bl .Lwntt_ring_leaf
    add x5, x10, #3072
    add x6, x10, #3200
    add x7, x10, #3328
    add x8, x10, #2304
    bl .Lwntt_ring_interp_8
    add x5, x10, #0
    add x6, x10, #512
    add x7, x10, #1536
    add x8, x10, #1792
    bl .Lwntt_ring_sum_16
    add x5, x10, #1536
    add x6, x10, #1792
    add x7, x10, #3072
    bl .Lwntt_ring_leaf
    add x5, x10, #1664
    add x6, x10, #1920
    add x7, x10, #3200
    bl .Lwntt_ring_leaf
    add x5, x10, #1536
    add x6, x10, #1792
    add x7, x10, #2816
    add x8, x10, #2944
    bl .Lwntt_ring_sum_8
    add x5, x10, #2816
    add x6, x10, #2944
    add x7, x10, #3328
    bl .Lwntt_ring_leaf
    add x5, x10, #3072
    add x6, x10, #3200
    add x7, x10, #3328
    add x8, x10, #2560
    bl .Lwntt_ring_interp_8
    add x5, x10, #2048
    add x6, x10, #2304
    add x7, x10, #2560
    add x8, x10, #1024
    bl .Lwntt_ring_interp_16
    ret x9
.Lwntt_ring_gather_0:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone30_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_6>, [x5, #448] // @slothy:reads=[ntt_x5_448]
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
    str q<zip2_14>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_15>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_16>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone30_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone31_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_6>, [x5, #464] // @slothy:reads=[ntt_x5_464]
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
    str q<zip1_13>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_14>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_15>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_16>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone31_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone32_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_6>, [x5, #480] // @slothy:reads=[ntt_x5_480]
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
    str q<zip2_14>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_15>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_16>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone32_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone33_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_6>, [x5, #496] // @slothy:reads=[ntt_x5_496]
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
    str q<zip1_13>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_14>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_15>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_16>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone33_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone34_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_6>, [x5, #384] // @slothy:reads=[ntt_x5_384]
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
    str q<zip2_14>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_15>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_16>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone34_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone35_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_6>, [x5, #400] // @slothy:reads=[ntt_x5_400]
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
    str q<zip1_13>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_14>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_15>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_16>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone35_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone36_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_6>, [x5, #416] // @slothy:reads=[ntt_x5_416]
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
    str q<zip2_14>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_15>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_16>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone36_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone37_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_6>, [x5, #432] // @slothy:reads=[ntt_x5_432]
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
    str q<zip1_13>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_14>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_15>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_16>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone37_end:
    ret
.Lwntt_ring_scatter_0:

    // Start the inverse transform directly from the transposed point products.
slothy_zone38_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_14>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_15>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_16>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_17>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    zip2 v<zip2_18>.4s, v<input_14>.4s, v<input_15>.4s
    zip2 v<zip2_19>.4s, v<input_16>.4s, v<input_17>.4s
    zip1 v<zip1_20>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    zip2 v<zip2_21>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    sub v<sub_22>.4s, v<zip1_20>.4s, v<zip2_21>.4s
    str q<sub_22>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone38_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone39_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_14>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_15>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_16>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_17>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    zip2 v<zip2_18>.4s, v<input_14>.4s, v<input_15>.4s
    zip2 v<zip2_19>.4s, v<input_16>.4s, v<input_17>.4s
    zip1 v<zip1_20>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    zip2 v<zip2_21>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    sub v<sub_22>.4s, v<zip1_20>.4s, v<zip2_21>.4s
    str q<sub_22>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone39_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone40_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_14>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_15>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_16>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_17>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    zip2 v<zip2_18>.4s, v<input_14>.4s, v<input_15>.4s
    zip2 v<zip2_19>.4s, v<input_16>.4s, v<input_17>.4s
    zip1 v<zip1_20>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    zip2 v<zip2_21>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    sub v<sub_22>.4s, v<zip1_20>.4s, v<zip2_21>.4s
    str q<sub_22>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone40_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone41_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_14>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_15>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_16>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_17>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    zip2 v<zip2_18>.4s, v<input_14>.4s, v<input_15>.4s
    zip2 v<zip2_19>.4s, v<input_16>.4s, v<input_17>.4s
    zip1 v<zip1_20>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    zip2 v<zip2_21>.2d, v<zip2_18>.2d, v<zip2_19>.2d
    sub v<sub_22>.4s, v<zip1_20>.4s, v<zip2_21>.4s
    str q<sub_22>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone41_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone42_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_14>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_15>.4s, v31.4s, v<input_14>.4s
    ldr q<input_16>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<sub_15>.4s, v<sub_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone42_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone43_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_14>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_15>.4s, v31.4s, v<input_14>.4s
    ldr q<input_16>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<sub_15>.4s, v<sub_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone43_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone44_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_14>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_15>.4s, v31.4s, v<input_14>.4s
    ldr q<input_16>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<sub_15>.4s, v<sub_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone44_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone45_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    zip1 v<zip1_9>.4s, v<input_1>.4s, v<input_2>.4s
    zip1 v<zip1_10>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_11>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    zip2 v<zip2_12>.2d, v<zip1_9>.2d, v<zip1_10>.2d
    sub v<sub_13>.4s, v<zip1_11>.4s, v<zip2_12>.4s
    str q<sub_13>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_14>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_15>.4s, v31.4s, v<input_14>.4s
    ldr q<input_16>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<sub_15>.4s, v<sub_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone45_end:
    ret
.Lwntt_ring_gather_2:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone46_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #8
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_10>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ext v<rotated_11>.16b, v<input_9>.16b, v<input_10>.16b, #8
    sub v<sub_12>.4s, v<input_8>.4s, v<rotated_11>.4s
    add v<add_13>.4s, v<input_8>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_15>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<add_13>.4s
    zip2 v<zip2_17>.4s, v<sub_12>.4s, v<add_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_19>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_20>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_21>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone46_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone47_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_8>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ldr q<input_9>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_18>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_19>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_20>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone47_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone48_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_8>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_9>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_18>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_19>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_20>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone48_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone49_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_8>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_9>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_18>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_19>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_20>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone49_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone50_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_8>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_9>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_10>.4s, v31.4s, v<input_8>.4s
    ext v<rotated_11>.16b, v<sub_10>.16b, v<input_9>.16b, #8
    add v<add_12>.4s, v<input_7>.4s, v<rotated_11>.4s
    sub v<sub_13>.4s, v<input_7>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_15>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_16>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_17>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_19>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_20>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_21>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone50_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone51_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_8>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    ldr q<input_9>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    add v<add_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    sub v<sub_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<add_11>.4s, v<sub_12>.4s
    zip2 v<zip2_16>.4s, v<add_11>.4s, v<sub_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_18>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_19>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_20>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone51_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone52_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_8>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_9>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    add v<add_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    sub v<sub_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<add_11>.4s, v<sub_12>.4s
    zip2 v<zip2_16>.4s, v<add_11>.4s, v<sub_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_18>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_19>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_20>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone52_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone53_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_8>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    add v<add_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    sub v<sub_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<add_11>.4s, v<sub_12>.4s
    zip2 v<zip2_16>.4s, v<add_11>.4s, v<sub_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_18>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_19>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_20>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone53_end:
    ret
.Lwntt_ring_scatter_2:

    // Start the inverse transform directly from the transposed point products.
slothy_zone54_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    ldr q<input_9>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_10>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_16>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_17>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_18>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_19>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    zip2 v<zip2_20>.4s, v<input_16>.4s, v<input_17>.4s
    zip2 v<zip2_21>.4s, v<input_18>.4s, v<input_19>.4s
    zip1 v<zip1_22>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    zip2 v<zip2_23>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    sub v<sub_24>.4s, v<zip1_22>.4s, v<zip2_23>.4s
    str q<sub_24>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone54_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone55_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_10>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_16>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_17>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_18>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_19>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    zip2 v<zip2_20>.4s, v<input_16>.4s, v<input_17>.4s
    zip2 v<zip2_21>.4s, v<input_18>.4s, v<input_19>.4s
    zip1 v<zip1_22>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    zip2 v<zip2_23>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    sub v<sub_24>.4s, v<zip1_22>.4s, v<zip2_23>.4s
    str q<sub_24>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone55_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone56_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    ldr q<input_9>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_10>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_16>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_17>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_18>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_19>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    zip2 v<zip2_20>.4s, v<input_16>.4s, v<input_17>.4s
    zip2 v<zip2_21>.4s, v<input_18>.4s, v<input_19>.4s
    zip1 v<zip1_22>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    zip2 v<zip2_23>.2d, v<zip2_20>.2d, v<zip2_21>.2d
    sub v<sub_24>.4s, v<zip1_22>.4s, v<zip2_23>.4s
    str q<sub_24>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone56_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone57_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_16>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_17>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    zip2 v<zip2_22>.4s, v<input_16>.4s, v<input_17>.4s
    zip2 v<zip2_23>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone57_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone58_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    ldr q<input_9>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_10>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_16>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<sub_17>.4s, v<sub_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone58_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone59_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_10>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_16>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<sub_17>.4s, v<sub_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone59_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone60_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    ldr q<input_9>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_10>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    zip1 v<zip1_11>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_12>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_13>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    zip2 v<zip2_14>.2d, v<zip1_11>.2d, v<zip1_12>.2d
    sub v<sub_15>.4s, v<zip1_13>.4s, v<zip2_14>.4s
    str q<sub_15>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_16>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_17>.4s, v31.4s, v<input_16>.4s
    ldr q<input_18>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<sub_17>.4s, v<sub_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone60_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone61_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    zip1 v<zip1_13>.4s, v<input_3>.4s, v<input_4>.4s
    zip1 v<zip1_14>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_18>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone61_end:
    ret
.Lwntt_ring_gather_4:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone62_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    sub v<sub_3>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_6>, [x5, #432] // @slothy:reads=[ntt_x5_432]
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
    str q<zip2_14>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_15>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_16>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone62_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone63_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_6>, [x5, #448] // @slothy:reads=[ntt_x5_448]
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
    str q<zip1_13>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_14>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_15>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_16>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone63_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone64_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_6>, [x5, #464] // @slothy:reads=[ntt_x5_464]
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
    str q<zip2_14>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_15>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_16>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone64_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone65_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_6>, [x5, #480] // @slothy:reads=[ntt_x5_480]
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
    str q<zip1_13>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_14>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_15>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_16>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone65_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone66_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_6>, [x5, #496] // @slothy:reads=[ntt_x5_496]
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
    str q<zip2_14>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_15>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_16>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone66_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone67_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_6>, [x5, #384] // @slothy:reads=[ntt_x5_384]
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
    str q<zip1_13>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_14>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_15>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_16>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone67_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone68_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_6>, [x5, #400] // @slothy:reads=[ntt_x5_400]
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
    str q<zip2_14>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_15>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_16>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone68_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone69_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_6>, [x5, #416] // @slothy:reads=[ntt_x5_416]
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
    str q<zip1_13>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_14>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_15>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_16>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone69_end:
    ret
.Lwntt_ring_scatter_4:

    // Start the inverse transform directly from the transposed point products.
slothy_zone70_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    ldr q<input_9>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_10>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_11>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_12>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_18>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_19>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_20>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_21>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone70_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone71_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_10>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_11>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_12>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_18>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_19>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_20>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_21>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone71_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone72_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    ldr q<input_9>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_10>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_11>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_12>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_18>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_19>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_20>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_21>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone72_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone73_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_11>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_12>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone73_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone74_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    ldr q<input_9>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_10>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_11>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_12>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_18>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone74_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone75_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_10>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_11>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_12>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_18>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone75_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone76_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    ldr q<input_9>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_10>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_11>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_12>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_18>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone76_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone77_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone77_end:
    ret
.Lwntt_ring_gather_6:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone78_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    sub v<sub_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    add v<add_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_8>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<sub_5>.4s, v<add_6>.4s
    zip2 v<zip2_14>.4s, v<sub_5>.4s, v<add_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_18>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_19>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_20>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone78_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone79_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #8
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_10>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ext v<rotated_11>.16b, v<input_9>.16b, v<input_10>.16b, #8
    sub v<sub_12>.4s, v<input_8>.4s, v<rotated_11>.4s
    add v<add_13>.4s, v<input_8>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_15>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<add_13>.4s
    zip2 v<zip2_17>.4s, v<sub_12>.4s, v<add_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_19>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_20>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_21>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone79_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone80_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_8>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ldr q<input_9>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_18>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_19>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_20>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone80_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone81_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_8>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_9>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_18>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_19>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_20>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone81_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone82_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_8>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_9>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_18>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_19>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_20>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone82_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone83_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_8>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_9>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_10>.4s, v31.4s, v<input_8>.4s
    ext v<rotated_11>.16b, v<sub_10>.16b, v<input_9>.16b, #8
    add v<add_12>.4s, v<input_7>.4s, v<rotated_11>.4s
    sub v<sub_13>.4s, v<input_7>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_15>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_16>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_17>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_19>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_20>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_21>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone83_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone84_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_8>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    ldr q<input_9>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    add v<add_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    sub v<sub_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<add_11>.4s, v<sub_12>.4s
    zip2 v<zip2_16>.4s, v<add_11>.4s, v<sub_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_18>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_19>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_20>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone84_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone85_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_8>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_9>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    add v<add_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    sub v<sub_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<add_11>.4s, v<sub_12>.4s
    zip2 v<zip2_16>.4s, v<add_11>.4s, v<sub_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_18>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_19>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_20>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone85_end:
    ret
.Lwntt_ring_scatter_6:

    // Start the inverse transform directly from the transposed point products.
slothy_zone86_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    ldr q<input_9>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_10>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ldr q<input_11>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_12>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_18>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_19>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_20>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_21>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone86_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone87_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    ldr q<input_9>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_10>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_11>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_12>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_18>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_19>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_20>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_21>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone87_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone88_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    ldr q<input_9>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_10>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_11>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_12>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_18>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_19>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_20>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone88_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone89_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    ldr q<input_9>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_10>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_11>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_12>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_18>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone89_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone90_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    ldr q<input_9>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_10>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_11>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_12>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_18>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone90_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone91_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    ldr q<input_9>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_10>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_11>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_12>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_18>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone91_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone92_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    ldr q<input_9>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_10>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_11>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    zip1 v<zip1_15>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<sub_14>.4s
    zip1 v<zip1_17>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    zip2 v<zip2_18>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    sub v<sub_19>.4s, v<zip1_17>.4s, v<zip2_18>.4s
    str q<sub_19>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_20>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    zip2 v<zip2_28>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip2 v<zip2_29>.4s, v<sub_25>.4s, v<sub_27>.4s
    zip1 v<zip1_30>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    zip2 v<zip2_31>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    sub v<sub_32>.4s, v<zip1_30>.4s, v<zip2_31>.4s
    str q<sub_32>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone92_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone93_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    ldr q<input_9>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_22>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone93_end:
    ret
.Lwntt_ring_gather_8:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone94_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_3>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_6>, [x5, #416] // @slothy:reads=[ntt_x5_416]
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
    str q<zip2_14>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_15>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_16>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone94_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone95_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    sub v<sub_3>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_6>, [x5, #432] // @slothy:reads=[ntt_x5_432]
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
    str q<zip1_13>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_14>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_15>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_16>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone95_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone96_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_6>, [x5, #448] // @slothy:reads=[ntt_x5_448]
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
    str q<zip2_14>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_15>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_16>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone96_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone97_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_6>, [x5, #464] // @slothy:reads=[ntt_x5_464]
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
    str q<zip1_13>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_14>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_15>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_16>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone97_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone98_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_6>, [x5, #480] // @slothy:reads=[ntt_x5_480]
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
    str q<zip2_14>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_15>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_16>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone98_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone99_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_6>, [x5, #496] // @slothy:reads=[ntt_x5_496]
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
    str q<zip1_13>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_14>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_15>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_16>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone99_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone100_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_6>, [x5, #384] // @slothy:reads=[ntt_x5_384]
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
    str q<zip2_14>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_15>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_16>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone100_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone101_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_6>, [x5, #400] // @slothy:reads=[ntt_x5_400]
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
    str q<zip1_13>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_14>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_15>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_16>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone101_end:
    ret
.Lwntt_ring_scatter_8:

    // Start the inverse transform directly from the transposed point products.
slothy_zone102_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_10>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_11>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_12>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_18>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_19>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_20>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_21>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone102_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone103_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    ldr q<input_9>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_10>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_11>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_12>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_18>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_19>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_20>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_21>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone103_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone104_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_11>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_12>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone104_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone105_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    ldr q<input_9>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_10>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_11>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_12>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_18>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone105_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone106_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_10>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_11>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_12>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_18>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone106_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone107_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    ldr q<input_9>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_10>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_11>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_12>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_18>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone107_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone108_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone108_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone109_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    ldr q<input_9>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_22>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone109_end:
    ret
.Lwntt_ring_gather_10:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone110_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    sub v<sub_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    add v<add_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_8>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_9>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<sub_5>.4s, v<add_6>.4s
    zip2 v<zip2_14>.4s, v<sub_5>.4s, v<add_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_18>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_19>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_20>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone110_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone111_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    sub v<sub_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    add v<add_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_8>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<sub_5>.4s, v<add_6>.4s
    zip2 v<zip2_14>.4s, v<sub_5>.4s, v<add_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_18>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_19>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_20>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone111_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone112_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #8
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_10>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ext v<rotated_11>.16b, v<input_9>.16b, v<input_10>.16b, #8
    sub v<sub_12>.4s, v<input_8>.4s, v<rotated_11>.4s
    add v<add_13>.4s, v<input_8>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_15>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<add_13>.4s
    zip2 v<zip2_17>.4s, v<sub_12>.4s, v<add_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_19>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_20>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_21>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone112_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone113_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_8>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ldr q<input_9>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_18>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_19>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_20>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone113_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone114_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_8>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_9>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_18>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_19>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_20>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone114_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone115_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_8>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_9>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_18>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_19>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_20>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone115_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone116_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_8>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_9>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_10>.4s, v31.4s, v<input_8>.4s
    ext v<rotated_11>.16b, v<sub_10>.16b, v<input_9>.16b, #8
    add v<add_12>.4s, v<input_7>.4s, v<rotated_11>.4s
    sub v<sub_13>.4s, v<input_7>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_15>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_16>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_17>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_19>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_20>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_21>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone116_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone117_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_8>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    ldr q<input_9>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    add v<add_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    sub v<sub_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<add_11>.4s, v<sub_12>.4s
    zip2 v<zip2_16>.4s, v<add_11>.4s, v<sub_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_18>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_19>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_20>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone117_end:
    ret
.Lwntt_ring_scatter_10:

    // Start the inverse transform directly from the transposed point products.
slothy_zone118_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    ldr q<input_9>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_10>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_11>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_12>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_18>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_19>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_20>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_21>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone118_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone119_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    ldr q<input_9>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_10>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_11>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_12>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_18>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_19>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_20>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    zip2 v<zip2_24>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_25>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone119_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone120_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    ldr q<input_9>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_10>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_11>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_12>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_18>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone120_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone121_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    ldr q<input_9>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_10>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_11>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_12>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_18>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone121_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone122_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    ldr q<input_9>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_10>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_11>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_12>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_18>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone122_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone123_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    ldr q<input_9>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_10>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_11>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    zip1 v<zip1_15>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<sub_14>.4s
    zip1 v<zip1_17>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    zip2 v<zip2_18>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    sub v<sub_19>.4s, v<zip1_17>.4s, v<zip2_18>.4s
    str q<sub_19>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_20>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    zip2 v<zip2_28>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip2 v<zip2_29>.4s, v<sub_25>.4s, v<sub_27>.4s
    zip1 v<zip1_30>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    zip2 v<zip2_31>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    sub v<sub_32>.4s, v<zip1_30>.4s, v<zip2_31>.4s
    str q<sub_32>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone123_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone124_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    ldr q<input_9>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_22>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone124_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone125_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    ldr q<input_9>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_22>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone125_end:
    ret
.Lwntt_ring_gather_12:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone126_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_3>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_6>, [x5, #400] // @slothy:reads=[ntt_x5_400]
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
    str q<zip2_14>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_15>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_16>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone126_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone127_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_3>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_6>, [x5, #416] // @slothy:reads=[ntt_x5_416]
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
    str q<zip1_13>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_14>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_15>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_16>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone127_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone128_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    sub v<sub_3>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_6>, [x5, #432] // @slothy:reads=[ntt_x5_432]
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
    str q<zip1_13>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_14>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_15>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_16>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone128_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone129_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_6>, [x5, #448] // @slothy:reads=[ntt_x5_448]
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
    str q<zip1_13>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_14>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_15>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_16>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone129_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone130_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_6>, [x5, #464] // @slothy:reads=[ntt_x5_464]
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
    str q<zip2_14>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_15>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_16>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone130_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone131_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_6>, [x5, #480] // @slothy:reads=[ntt_x5_480]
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
    str q<zip1_13>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_14>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_15>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_16>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone131_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone132_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_6>, [x5, #496] // @slothy:reads=[ntt_x5_496]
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
    str q<zip1_13>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_14>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_15>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_16>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone132_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone133_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    add v<add_3>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_4>.4s, v<input_1>.4s, v<input_2>.4s
    ldr q<input_5>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_6>, [x5, #384] // @slothy:reads=[ntt_x5_384]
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
    str q<zip1_13>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_14>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_15>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_16>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone133_end:
    ret
.Lwntt_ring_scatter_12:

    // Start the inverse transform directly from the transposed point products.
slothy_zone134_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    ldr q<input_9>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_10>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_11>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_12>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_18>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_19>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_20>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_21>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<input_20>.4s, v<input_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone134_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone135_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_11>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_12>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_18>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone135_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone136_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    ldr q<input_9>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_10>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_11>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_12>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_18>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone136_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone137_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    ldr q<input_9>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_10>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_11>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_12>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_18>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone137_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone138_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    ldr q<input_9>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_10>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_11>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_12>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_18>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    zip2 v<zip2_26>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_27>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone138_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone139_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_22>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone139_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone140_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    ldr q<input_9>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_22>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone140_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone141_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    ldr q<input_9>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_22>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    ldr q<input_26>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    sub v<sub_27>.4s, v31.4s, v<input_26>.4s
    ldr q<input_28>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    sub v<sub_29>.4s, v31.4s, v<input_28>.4s
    zip2 v<zip2_30>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_31>.4s, v<sub_27>.4s, v<sub_29>.4s
    zip1 v<zip1_32>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    zip2 v<zip2_33>.2d, v<zip2_30>.2d, v<zip2_31>.2d
    sub v<sub_34>.4s, v<zip1_32>.4s, v<zip2_33>.4s
    str q<sub_34>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone141_end:
    ret
.Lwntt_ring_gather_14:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone142_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    sub v<sub_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    add v<add_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_8>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    ldr q<input_9>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<sub_5>.4s, v<add_6>.4s
    zip2 v<zip2_14>.4s, v<sub_5>.4s, v<add_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_18>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    str q<zip1_19>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    str q<zip2_20>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone142_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone143_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    sub v<sub_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    add v<add_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_8>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_9>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<sub_5>.4s, v<add_6>.4s
    zip2 v<zip2_14>.4s, v<sub_5>.4s, v<add_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    str q<zip2_18>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    str q<zip1_19>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    str q<zip2_20>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone143_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone144_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    sub v<sub_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    add v<add_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_8>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<sub_5>.4s, v<add_6>.4s
    zip2 v<zip2_14>.4s, v<sub_5>.4s, v<add_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_18>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    str q<zip1_19>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    str q<zip2_20>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone144_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone145_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_4>.4s, v31.4s, v<input_2>.4s
    ext v<rotated_5>.16b, v<sub_4>.16b, v<input_3>.16b, #8
    add v<add_6>.4s, v<input_1>.4s, v<rotated_5>.4s
    sub v<sub_7>.4s, v<input_1>.4s, v<rotated_5>.4s
    ldr q<input_8>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_9>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_10>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ext v<rotated_11>.16b, v<input_9>.16b, v<input_10>.16b, #8
    sub v<sub_12>.4s, v<input_8>.4s, v<rotated_11>.4s
    add v<add_13>.4s, v<input_8>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_6>.4s, v<sub_7>.4s
    zip2 v<zip2_15>.4s, v<add_6>.4s, v<sub_7>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<add_13>.4s
    zip2 v<zip2_17>.4s, v<sub_12>.4s, v<add_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    str q<zip2_19>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    str q<zip1_20>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    str q<zip2_21>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone145_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone146_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_8>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ldr q<input_9>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip2_18>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    str q<zip1_19>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    str q<zip2_20>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone146_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone147_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_8>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_9>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    str q<zip2_18>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    str q<zip1_19>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    str q<zip2_20>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone147_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone148_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_8>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_9>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ext v<rotated_10>.16b, v<input_8>.16b, v<input_9>.16b, #8
    sub v<sub_11>.4s, v<input_7>.4s, v<rotated_10>.4s
    add v<add_12>.4s, v<input_7>.4s, v<rotated_10>.4s
    zip1 v<zip1_13>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_15>.4s, v<sub_11>.4s, v<add_12>.4s
    zip2 v<zip2_16>.4s, v<sub_11>.4s, v<add_12>.4s
    zip1 v<zip1_17>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip2 v<zip2_18>.2d, v<zip1_13>.2d, v<zip1_15>.2d
    zip1 v<zip1_19>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    zip2 v<zip2_20>.2d, v<zip2_14>.2d, v<zip2_16>.2d
    str q<zip1_17>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    str q<zip2_18>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    str q<zip1_19>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    str q<zip2_20>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone148_end:

    // Finish the forward butterflies while transposing four point polynomials.
slothy_zone149_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ext v<rotated_4>.16b, v<input_2>.16b, v<input_3>.16b, #8
    add v<add_5>.4s, v<input_1>.4s, v<rotated_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<rotated_4>.4s
    ldr q<input_7>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_8>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_9>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_10>.4s, v31.4s, v<input_8>.4s
    ext v<rotated_11>.16b, v<sub_10>.16b, v<input_9>.16b, #8
    add v<add_12>.4s, v<input_7>.4s, v<rotated_11>.4s
    sub v<sub_13>.4s, v<input_7>.4s, v<rotated_11>.4s
    zip1 v<zip1_14>.4s, v<add_5>.4s, v<sub_6>.4s
    zip2 v<zip2_15>.4s, v<add_5>.4s, v<sub_6>.4s
    zip1 v<zip1_16>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_17>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_18>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip2 v<zip2_19>.2d, v<zip1_14>.2d, v<zip1_16>.2d
    zip1 v<zip1_20>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    zip2 v<zip2_21>.2d, v<zip2_15>.2d, v<zip2_17>.2d
    str q<zip1_18>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    str q<zip2_19>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    str q<zip1_20>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    str q<zip2_21>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone149_end:
    ret
.Lwntt_ring_scatter_14:

    // Start the inverse transform directly from the transposed point products.
slothy_zone150_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_4>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6] // @slothy:writes=[ntt_x6_0]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #256] // @slothy:writes=[ntt_x6_256]
    ldr q<input_9>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_10>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_11>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_12>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #128] // @slothy:writes=[ntt_x6_128]
    ldr q<input_18>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_19>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    sub v<sub_20>.4s, v31.4s, v<input_1>.4s
    sub v<sub_21>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_22>.4s, v<input_18>.4s, v<input_19>.4s
    zip2 v<zip2_23>.4s, v<sub_20>.4s, v<sub_21>.4s
    zip1 v<zip1_24>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    zip2 v<zip2_25>.2d, v<zip2_22>.2d, v<zip2_23>.2d
    sub v<sub_26>.4s, v<zip1_24>.4s, v<zip2_25>.4s
    str q<sub_26>, [x6, #384] // @slothy:writes=[ntt_x6_384]
slothy_zone150_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone151_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_4>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #272] // @slothy:writes=[ntt_x6_272]
    ldr q<input_9>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_10>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_11>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_12>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #144] // @slothy:writes=[ntt_x6_144]
    ldr q<input_18>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    sub v<sub_22>.4s, v31.4s, v<input_1>.4s
    sub v<sub_23>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_24>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_25>.4s, v<sub_22>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #400] // @slothy:writes=[ntt_x6_400]
slothy_zone151_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone152_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_3>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_4>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #288] // @slothy:writes=[ntt_x6_288]
    ldr q<input_9>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_10>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_11>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_12>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #160] // @slothy:writes=[ntt_x6_160]
    ldr q<input_18>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    sub v<sub_22>.4s, v31.4s, v<input_1>.4s
    sub v<sub_23>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_24>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_25>.4s, v<sub_22>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #416] // @slothy:writes=[ntt_x6_416]
slothy_zone152_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone153_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_3>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_4>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #48] // @slothy:writes=[ntt_x6_48]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #304] // @slothy:writes=[ntt_x6_304]
    ldr q<input_9>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_10>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_11>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_12>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    zip1 v<zip1_13>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_14>.4s, v<input_11>.4s, v<input_12>.4s
    zip1 v<zip1_15>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    zip2 v<zip2_16>.2d, v<zip1_13>.2d, v<zip1_14>.2d
    sub v<sub_17>.4s, v<zip1_15>.4s, v<zip2_16>.4s
    str q<sub_17>, [x6, #176] // @slothy:writes=[ntt_x6_176]
    ldr q<input_18>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_19>.4s, v31.4s, v<input_18>.4s
    ldr q<input_20>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    sub v<sub_22>.4s, v31.4s, v<input_1>.4s
    sub v<sub_23>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_24>.4s, v<sub_19>.4s, v<sub_21>.4s
    zip2 v<zip2_25>.4s, v<sub_22>.4s, v<sub_23>.4s
    zip1 v<zip1_26>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    zip2 v<zip2_27>.2d, v<zip2_24>.2d, v<zip2_25>.2d
    sub v<sub_28>.4s, v<zip1_26>.4s, v<zip2_27>.4s
    str q<sub_28>, [x6, #432] // @slothy:writes=[ntt_x6_432]
slothy_zone153_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone154_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_3>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_4>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #64] // @slothy:writes=[ntt_x6_64]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #320] // @slothy:writes=[ntt_x6_320]
    ldr q<input_9>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_10>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_11>, [x5] // @slothy:reads=[ntt_x5_0]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    zip1 v<zip1_15>.4s, v<input_9>.4s, v<input_10>.4s
    zip1 v<zip1_16>.4s, v<sub_12>.4s, v<sub_14>.4s
    zip1 v<zip1_17>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    zip2 v<zip2_18>.2d, v<zip1_15>.2d, v<zip1_16>.2d
    sub v<sub_19>.4s, v<zip1_17>.4s, v<zip2_18>.4s
    str q<sub_19>, [x6, #192] // @slothy:writes=[ntt_x6_192]
    ldr q<input_20>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    sub v<sub_21>.4s, v31.4s, v<input_20>.4s
    ldr q<input_22>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    sub v<sub_24>.4s, v31.4s, v<input_1>.4s
    sub v<sub_25>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_26>.4s, v<sub_21>.4s, v<sub_23>.4s
    zip2 v<zip2_27>.4s, v<sub_24>.4s, v<sub_25>.4s
    zip1 v<zip1_28>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    zip2 v<zip2_29>.2d, v<zip2_26>.2d, v<zip2_27>.2d
    sub v<sub_30>.4s, v<zip1_28>.4s, v<zip2_29>.4s
    str q<sub_30>, [x6, #448] // @slothy:writes=[ntt_x6_448]
slothy_zone154_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone155_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_3>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_4>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #80] // @slothy:writes=[ntt_x6_80]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #336] // @slothy:writes=[ntt_x6_336]
    ldr q<input_9>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #208] // @slothy:writes=[ntt_x6_208]
    ldr q<input_22>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    sub v<sub_26>.4s, v31.4s, v<input_1>.4s
    sub v<sub_27>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_28>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_29>.4s, v<sub_26>.4s, v<sub_27>.4s
    zip1 v<zip1_30>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    zip2 v<zip2_31>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    sub v<sub_32>.4s, v<zip1_30>.4s, v<zip2_31>.4s
    str q<sub_32>, [x6, #464] // @slothy:writes=[ntt_x6_464]
slothy_zone155_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone156_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_3>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_4>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #96] // @slothy:writes=[ntt_x6_96]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #352] // @slothy:writes=[ntt_x6_352]
    ldr q<input_9>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #224] // @slothy:writes=[ntt_x6_224]
    ldr q<input_22>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    sub v<sub_26>.4s, v31.4s, v<input_1>.4s
    sub v<sub_27>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_28>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_29>.4s, v<sub_26>.4s, v<sub_27>.4s
    zip1 v<zip1_30>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    zip2 v<zip2_31>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    sub v<sub_32>.4s, v<zip1_30>.4s, v<zip2_31>.4s
    str q<sub_32>, [x6, #480] // @slothy:writes=[ntt_x6_480]
slothy_zone156_end:

    // Start the inverse transform directly from the transposed point products.
slothy_zone157_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_3>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_4>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    addp v<addp_5>.4s, v<input_1>.4s, v<input_2>.4s
    addp v<addp_6>.4s, v<input_3>.4s, v<input_4>.4s
    uzp1 v<uzp1_7>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp1_7>, [x6, #112] // @slothy:writes=[ntt_x6_112]
    uzp2 v<uzp2_8>.4s, v<addp_5>.4s, v<addp_6>.4s
    str q<uzp2_8>, [x6, #368] // @slothy:writes=[ntt_x6_368]
    ldr q<input_9>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    sub v<sub_10>.4s, v31.4s, v<input_9>.4s
    ldr q<input_11>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    sub v<sub_12>.4s, v31.4s, v<input_11>.4s
    ldr q<input_13>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    sub v<sub_14>.4s, v31.4s, v<input_13>.4s
    ldr q<input_15>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    sub v<sub_16>.4s, v31.4s, v<input_15>.4s
    zip1 v<zip1_17>.4s, v<sub_10>.4s, v<sub_12>.4s
    zip1 v<zip1_18>.4s, v<sub_14>.4s, v<sub_16>.4s
    zip1 v<zip1_19>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    zip2 v<zip2_20>.2d, v<zip1_17>.2d, v<zip1_18>.2d
    sub v<sub_21>.4s, v<zip1_19>.4s, v<zip2_20>.4s
    str q<sub_21>, [x6, #240] // @slothy:writes=[ntt_x6_240]
    ldr q<input_22>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    sub v<sub_23>.4s, v31.4s, v<input_22>.4s
    ldr q<input_24>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    sub v<sub_25>.4s, v31.4s, v<input_24>.4s
    sub v<sub_26>.4s, v31.4s, v<input_1>.4s
    sub v<sub_27>.4s, v31.4s, v<input_2>.4s
    zip2 v<zip2_28>.4s, v<sub_23>.4s, v<sub_25>.4s
    zip2 v<zip2_29>.4s, v<sub_26>.4s, v<sub_27>.4s
    zip1 v<zip1_30>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    zip2 v<zip2_31>.2d, v<zip2_28>.2d, v<zip2_29>.2d
    sub v<sub_32>.4s, v<zip1_30>.4s, v<zip2_31>.4s
    str q<sub_32>, [x6, #496] // @slothy:writes=[ntt_x6_496]
slothy_zone157_end:
    ret
.Lwntt_ring_leaf:

    // Compute four negacyclic products of the leaf size in parallel.
slothy_zone158_begin:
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
slothy_zone158_end:
    ret
.Lwntt_ring_sum_16:

    // Evaluate four coefficients at one
slothy_zone159_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    add v<add_4>.4s, v<input_1>.4s, v<input_3>.4s
    str q<add_4>, [x7] // @slothy:writes=[ntt_x7_0]
    ldr q<input_5>, [x6, #256] // @slothy:reads=[ntt_x6_256]
    add v<add_6>.4s, v<input_2>.4s, v<input_5>.4s
    str q<add_6>, [x8] // @slothy:writes=[ntt_x8_0]
    ldr q<input_7>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_8>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_9>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    add v<add_10>.4s, v<input_7>.4s, v<input_9>.4s
    str q<add_10>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    ldr q<input_11>, [x6, #272] // @slothy:reads=[ntt_x6_272]
    add v<add_12>.4s, v<input_8>.4s, v<input_11>.4s
    str q<add_12>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    ldr q<input_13>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_14>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_15>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    add v<add_16>.4s, v<input_13>.4s, v<input_15>.4s
    str q<add_16>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    ldr q<input_17>, [x6, #288] // @slothy:reads=[ntt_x6_288]
    add v<add_18>.4s, v<input_14>.4s, v<input_17>.4s
    str q<add_18>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    ldr q<input_19>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_20>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_21>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    add v<add_22>.4s, v<input_19>.4s, v<input_21>.4s
    str q<add_22>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    ldr q<input_23>, [x6, #304] // @slothy:reads=[ntt_x6_304]
    add v<add_24>.4s, v<input_20>.4s, v<input_23>.4s
    str q<add_24>, [x8, #48] // @slothy:writes=[ntt_x8_48]
slothy_zone159_end:

    // Evaluate four coefficients at one
slothy_zone160_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_3>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    add v<add_4>.4s, v<input_1>.4s, v<input_3>.4s
    str q<add_4>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    ldr q<input_5>, [x6, #320] // @slothy:reads=[ntt_x6_320]
    add v<add_6>.4s, v<input_2>.4s, v<input_5>.4s
    str q<add_6>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    ldr q<input_7>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_8>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_9>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    add v<add_10>.4s, v<input_7>.4s, v<input_9>.4s
    str q<add_10>, [x7, #80] // @slothy:writes=[ntt_x7_80]
    ldr q<input_11>, [x6, #336] // @slothy:reads=[ntt_x6_336]
    add v<add_12>.4s, v<input_8>.4s, v<input_11>.4s
    str q<add_12>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    ldr q<input_13>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_14>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_15>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    add v<add_16>.4s, v<input_13>.4s, v<input_15>.4s
    str q<add_16>, [x7, #96] // @slothy:writes=[ntt_x7_96]
    ldr q<input_17>, [x6, #352] // @slothy:reads=[ntt_x6_352]
    add v<add_18>.4s, v<input_14>.4s, v<input_17>.4s
    str q<add_18>, [x8, #96] // @slothy:writes=[ntt_x8_96]
    ldr q<input_19>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_20>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_21>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    add v<add_22>.4s, v<input_19>.4s, v<input_21>.4s
    str q<add_22>, [x7, #112] // @slothy:writes=[ntt_x7_112]
    ldr q<input_23>, [x6, #368] // @slothy:reads=[ntt_x6_368]
    add v<add_24>.4s, v<input_20>.4s, v<input_23>.4s
    str q<add_24>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone160_end:

    // Evaluate four coefficients at one
slothy_zone161_begin:
    ldr q<input_1>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_2>, [x6, #128] // @slothy:reads=[ntt_x6_128]
    ldr q<input_3>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    add v<add_4>.4s, v<input_1>.4s, v<input_3>.4s
    str q<add_4>, [x7, #128] // @slothy:writes=[ntt_x7_128]
    ldr q<input_5>, [x6, #384] // @slothy:reads=[ntt_x6_384]
    add v<add_6>.4s, v<input_2>.4s, v<input_5>.4s
    str q<add_6>, [x8, #128] // @slothy:writes=[ntt_x8_128]
    ldr q<input_7>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_8>, [x6, #144] // @slothy:reads=[ntt_x6_144]
    ldr q<input_9>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    add v<add_10>.4s, v<input_7>.4s, v<input_9>.4s
    str q<add_10>, [x7, #144] // @slothy:writes=[ntt_x7_144]
    ldr q<input_11>, [x6, #400] // @slothy:reads=[ntt_x6_400]
    add v<add_12>.4s, v<input_8>.4s, v<input_11>.4s
    str q<add_12>, [x8, #144] // @slothy:writes=[ntt_x8_144]
    ldr q<input_13>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_14>, [x6, #160] // @slothy:reads=[ntt_x6_160]
    ldr q<input_15>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    add v<add_16>.4s, v<input_13>.4s, v<input_15>.4s
    str q<add_16>, [x7, #160] // @slothy:writes=[ntt_x7_160]
    ldr q<input_17>, [x6, #416] // @slothy:reads=[ntt_x6_416]
    add v<add_18>.4s, v<input_14>.4s, v<input_17>.4s
    str q<add_18>, [x8, #160] // @slothy:writes=[ntt_x8_160]
    ldr q<input_19>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_20>, [x6, #176] // @slothy:reads=[ntt_x6_176]
    ldr q<input_21>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    add v<add_22>.4s, v<input_19>.4s, v<input_21>.4s
    str q<add_22>, [x7, #176] // @slothy:writes=[ntt_x7_176]
    ldr q<input_23>, [x6, #432] // @slothy:reads=[ntt_x6_432]
    add v<add_24>.4s, v<input_20>.4s, v<input_23>.4s
    str q<add_24>, [x8, #176] // @slothy:writes=[ntt_x8_176]
slothy_zone161_end:

    // Evaluate four coefficients at one
slothy_zone162_begin:
    ldr q<input_1>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_2>, [x6, #192] // @slothy:reads=[ntt_x6_192]
    ldr q<input_3>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    add v<add_4>.4s, v<input_1>.4s, v<input_3>.4s
    str q<add_4>, [x7, #192] // @slothy:writes=[ntt_x7_192]
    ldr q<input_5>, [x6, #448] // @slothy:reads=[ntt_x6_448]
    add v<add_6>.4s, v<input_2>.4s, v<input_5>.4s
    str q<add_6>, [x8, #192] // @slothy:writes=[ntt_x8_192]
    ldr q<input_7>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_8>, [x6, #208] // @slothy:reads=[ntt_x6_208]
    ldr q<input_9>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    add v<add_10>.4s, v<input_7>.4s, v<input_9>.4s
    str q<add_10>, [x7, #208] // @slothy:writes=[ntt_x7_208]
    ldr q<input_11>, [x6, #464] // @slothy:reads=[ntt_x6_464]
    add v<add_12>.4s, v<input_8>.4s, v<input_11>.4s
    str q<add_12>, [x8, #208] // @slothy:writes=[ntt_x8_208]
    ldr q<input_13>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_14>, [x6, #224] // @slothy:reads=[ntt_x6_224]
    ldr q<input_15>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    add v<add_16>.4s, v<input_13>.4s, v<input_15>.4s
    str q<add_16>, [x7, #224] // @slothy:writes=[ntt_x7_224]
    ldr q<input_17>, [x6, #480] // @slothy:reads=[ntt_x6_480]
    add v<add_18>.4s, v<input_14>.4s, v<input_17>.4s
    str q<add_18>, [x8, #224] // @slothy:writes=[ntt_x8_224]
    ldr q<input_19>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_20>, [x6, #240] // @slothy:reads=[ntt_x6_240]
    ldr q<input_21>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    add v<add_22>.4s, v<input_19>.4s, v<input_21>.4s
    str q<add_22>, [x7, #240] // @slothy:writes=[ntt_x7_240]
    ldr q<input_23>, [x6, #496] // @slothy:reads=[ntt_x6_496]
    add v<add_24>.4s, v<input_20>.4s, v<input_23>.4s
    str q<add_24>, [x8, #240] // @slothy:writes=[ntt_x8_240]
slothy_zone162_end:
    ret
.Lwntt_ring_interp_16:

    // Interpolate four coefficients
slothy_zone163_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x6, #240] // @slothy:reads=[ntt_x6_240]
    ldr q<input_4>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_5>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_6>.4s, v<input_4>.4s, v<input_1>.4s
    sub v<sub_7>.4s, v<sub_6>.4s, v<input_2>.4s
    str q<sub_5>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_7>, [x8, #256] // @slothy:writes=[ntt_x8_256]
    ldr q<input_8>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_9>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_10>, [x6, #224] // @slothy:reads=[ntt_x6_224]
    ldr q<input_11>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    add v<add_12>.4s, v<input_8>.4s, v<input_10>.4s
    sub v<sub_13>.4s, v<input_11>.4s, v<input_8>.4s
    sub v<sub_14>.4s, v<sub_13>.4s, v<input_9>.4s
    str q<add_12>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_14>, [x8, #272] // @slothy:writes=[ntt_x8_272]
    ldr q<input_15>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_16>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_17>, [x6, #192] // @slothy:reads=[ntt_x6_192]
    ldr q<input_18>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_19>.4s, v<input_15>.4s, v<input_17>.4s
    sub v<sub_20>.4s, v<input_18>.4s, v<input_15>.4s
    sub v<sub_21>.4s, v<sub_20>.4s, v<input_16>.4s
    str q<add_19>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_21>, [x8, #288] // @slothy:writes=[ntt_x8_288]
    ldr q<input_22>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_23>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_24>, [x6, #208] // @slothy:reads=[ntt_x6_208]
    ldr q<input_25>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    add v<add_26>.4s, v<input_22>.4s, v<input_24>.4s
    sub v<sub_27>.4s, v<input_25>.4s, v<input_22>.4s
    sub v<sub_28>.4s, v<sub_27>.4s, v<input_23>.4s
    str q<add_26>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    str q<sub_28>, [x8, #304] // @slothy:writes=[ntt_x8_304]
slothy_zone163_end:

    // Interpolate four coefficients
slothy_zone164_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_3>, [x6, #128] // @slothy:reads=[ntt_x6_128]
    ldr q<input_4>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    add v<add_5>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_6>.4s, v<input_4>.4s, v<input_1>.4s
    sub v<sub_7>.4s, v<sub_6>.4s, v<input_2>.4s
    str q<add_5>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    str q<sub_7>, [x8, #320] // @slothy:writes=[ntt_x8_320]
    ldr q<input_8>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_9>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_10>, [x6, #144] // @slothy:reads=[ntt_x6_144]
    ldr q<input_11>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    add v<add_12>.4s, v<input_8>.4s, v<input_10>.4s
    sub v<sub_13>.4s, v<input_11>.4s, v<input_8>.4s
    sub v<sub_14>.4s, v<sub_13>.4s, v<input_9>.4s
    str q<add_12>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    str q<sub_14>, [x8, #336] // @slothy:writes=[ntt_x8_336]
    ldr q<input_15>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_16>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_17>, [x6, #160] // @slothy:reads=[ntt_x6_160]
    ldr q<input_18>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    add v<add_19>.4s, v<input_15>.4s, v<input_17>.4s
    sub v<sub_20>.4s, v<input_18>.4s, v<input_15>.4s
    sub v<sub_21>.4s, v<sub_20>.4s, v<input_16>.4s
    str q<add_19>, [x8, #96] // @slothy:writes=[ntt_x8_96]
    str q<sub_21>, [x8, #352] // @slothy:writes=[ntt_x8_352]
    ldr q<input_22>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_23>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_24>, [x6, #176] // @slothy:reads=[ntt_x6_176]
    ldr q<input_25>, [x7, #112] // @slothy:reads=[ntt_x7_112]
    add v<add_26>.4s, v<input_22>.4s, v<input_24>.4s
    sub v<sub_27>.4s, v<input_25>.4s, v<input_22>.4s
    sub v<sub_28>.4s, v<sub_27>.4s, v<input_23>.4s
    str q<add_26>, [x8, #112] // @slothy:writes=[ntt_x8_112]
    str q<sub_28>, [x8, #368] // @slothy:writes=[ntt_x8_368]
slothy_zone164_end:

    // Interpolate four coefficients
slothy_zone165_begin:
    ldr q<input_1>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_2>, [x6, #128] // @slothy:reads=[ntt_x6_128]
    ldr q<input_3>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_4>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    add v<add_5>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_6>.4s, v<input_4>.4s, v<input_1>.4s
    sub v<sub_7>.4s, v<sub_6>.4s, v<input_2>.4s
    str q<add_5>, [x8, #128] // @slothy:writes=[ntt_x8_128]
    str q<sub_7>, [x8, #384] // @slothy:writes=[ntt_x8_384]
    ldr q<input_8>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_9>, [x6, #144] // @slothy:reads=[ntt_x6_144]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x7, #144] // @slothy:reads=[ntt_x7_144]
    add v<add_12>.4s, v<input_8>.4s, v<input_10>.4s
    sub v<sub_13>.4s, v<input_11>.4s, v<input_8>.4s
    sub v<sub_14>.4s, v<sub_13>.4s, v<input_9>.4s
    str q<add_12>, [x8, #144] // @slothy:writes=[ntt_x8_144]
    str q<sub_14>, [x8, #400] // @slothy:writes=[ntt_x8_400]
    ldr q<input_15>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_16>, [x6, #160] // @slothy:reads=[ntt_x6_160]
    ldr q<input_17>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_18>, [x7, #160] // @slothy:reads=[ntt_x7_160]
    add v<add_19>.4s, v<input_15>.4s, v<input_17>.4s
    sub v<sub_20>.4s, v<input_18>.4s, v<input_15>.4s
    sub v<sub_21>.4s, v<sub_20>.4s, v<input_16>.4s
    str q<add_19>, [x8, #160] // @slothy:writes=[ntt_x8_160]
    str q<sub_21>, [x8, #416] // @slothy:writes=[ntt_x8_416]
    ldr q<input_22>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_23>, [x6, #176] // @slothy:reads=[ntt_x6_176]
    ldr q<input_24>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_25>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    add v<add_26>.4s, v<input_22>.4s, v<input_24>.4s
    sub v<sub_27>.4s, v<input_25>.4s, v<input_22>.4s
    sub v<sub_28>.4s, v<sub_27>.4s, v<input_23>.4s
    str q<add_26>, [x8, #176] // @slothy:writes=[ntt_x8_176]
    str q<sub_28>, [x8, #432] // @slothy:writes=[ntt_x8_432]
slothy_zone165_end:

    // Interpolate four coefficients
slothy_zone166_begin:
    ldr q<input_1>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_2>, [x6, #192] // @slothy:reads=[ntt_x6_192]
    ldr q<input_3>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_4>, [x7, #192] // @slothy:reads=[ntt_x7_192]
    add v<add_5>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_6>.4s, v<input_4>.4s, v<input_1>.4s
    sub v<sub_7>.4s, v<sub_6>.4s, v<input_2>.4s
    str q<add_5>, [x8, #192] // @slothy:writes=[ntt_x8_192]
    str q<sub_7>, [x8, #448] // @slothy:writes=[ntt_x8_448]
    ldr q<input_8>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_9>, [x6, #208] // @slothy:reads=[ntt_x6_208]
    ldr q<input_10>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_11>, [x7, #208] // @slothy:reads=[ntt_x7_208]
    add v<add_12>.4s, v<input_8>.4s, v<input_10>.4s
    sub v<sub_13>.4s, v<input_11>.4s, v<input_8>.4s
    sub v<sub_14>.4s, v<sub_13>.4s, v<input_9>.4s
    str q<add_12>, [x8, #208] // @slothy:writes=[ntt_x8_208]
    str q<sub_14>, [x8, #464] // @slothy:writes=[ntt_x8_464]
    ldr q<input_15>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_16>, [x6, #224] // @slothy:reads=[ntt_x6_224]
    ldr q<input_17>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_18>, [x7, #224] // @slothy:reads=[ntt_x7_224]
    add v<add_19>.4s, v<input_15>.4s, v<input_17>.4s
    sub v<sub_20>.4s, v<input_18>.4s, v<input_15>.4s
    sub v<sub_21>.4s, v<sub_20>.4s, v<input_16>.4s
    str q<add_19>, [x8, #224] // @slothy:writes=[ntt_x8_224]
    str q<sub_21>, [x8, #480] // @slothy:writes=[ntt_x8_480]
    ldr q<input_22>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_23>, [x6, #240] // @slothy:reads=[ntt_x6_240]
    ldr q<input_24>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_25>, [x7, #240] // @slothy:reads=[ntt_x7_240]
    add v<add_26>.4s, v<input_22>.4s, v<input_24>.4s
    sub v<sub_27>.4s, v<input_25>.4s, v<input_22>.4s
    sub v<sub_28>.4s, v<sub_27>.4s, v<input_23>.4s
    str q<add_26>, [x8, #240] // @slothy:writes=[ntt_x8_240]
    str q<sub_28>, [x8, #496] // @slothy:writes=[ntt_x8_496]
slothy_zone166_end:
    ret
.Lwntt_ring_sum_8:

    // Evaluate four coefficients at one
slothy_zone167_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    add v<add_4>.4s, v<input_1>.4s, v<input_3>.4s
    str q<add_4>, [x7] // @slothy:writes=[ntt_x7_0]
    ldr q<input_5>, [x6, #128] // @slothy:reads=[ntt_x6_128]
    add v<add_6>.4s, v<input_2>.4s, v<input_5>.4s
    str q<add_6>, [x8] // @slothy:writes=[ntt_x8_0]
    ldr q<input_7>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_8>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_9>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    add v<add_10>.4s, v<input_7>.4s, v<input_9>.4s
    str q<add_10>, [x7, #16] // @slothy:writes=[ntt_x7_16]
    ldr q<input_11>, [x6, #144] // @slothy:reads=[ntt_x6_144]
    add v<add_12>.4s, v<input_8>.4s, v<input_11>.4s
    str q<add_12>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    ldr q<input_13>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_14>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_15>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    add v<add_16>.4s, v<input_13>.4s, v<input_15>.4s
    str q<add_16>, [x7, #32] // @slothy:writes=[ntt_x7_32]
    ldr q<input_17>, [x6, #160] // @slothy:reads=[ntt_x6_160]
    add v<add_18>.4s, v<input_14>.4s, v<input_17>.4s
    str q<add_18>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    ldr q<input_19>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_20>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_21>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    add v<add_22>.4s, v<input_19>.4s, v<input_21>.4s
    str q<add_22>, [x7, #48] // @slothy:writes=[ntt_x7_48]
    ldr q<input_23>, [x6, #176] // @slothy:reads=[ntt_x6_176]
    add v<add_24>.4s, v<input_20>.4s, v<input_23>.4s
    str q<add_24>, [x8, #48] // @slothy:writes=[ntt_x8_48]
slothy_zone167_end:

    // Evaluate four coefficients at one
slothy_zone168_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_3>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    add v<add_4>.4s, v<input_1>.4s, v<input_3>.4s
    str q<add_4>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    ldr q<input_5>, [x6, #192] // @slothy:reads=[ntt_x6_192]
    add v<add_6>.4s, v<input_2>.4s, v<input_5>.4s
    str q<add_6>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    ldr q<input_7>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_8>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_9>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    add v<add_10>.4s, v<input_7>.4s, v<input_9>.4s
    str q<add_10>, [x7, #80] // @slothy:writes=[ntt_x7_80]
    ldr q<input_11>, [x6, #208] // @slothy:reads=[ntt_x6_208]
    add v<add_12>.4s, v<input_8>.4s, v<input_11>.4s
    str q<add_12>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    ldr q<input_13>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_14>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_15>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    add v<add_16>.4s, v<input_13>.4s, v<input_15>.4s
    str q<add_16>, [x7, #96] // @slothy:writes=[ntt_x7_96]
    ldr q<input_17>, [x6, #224] // @slothy:reads=[ntt_x6_224]
    add v<add_18>.4s, v<input_14>.4s, v<input_17>.4s
    str q<add_18>, [x8, #96] // @slothy:writes=[ntt_x8_96]
    ldr q<input_19>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_20>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_21>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    add v<add_22>.4s, v<input_19>.4s, v<input_21>.4s
    str q<add_22>, [x7, #112] // @slothy:writes=[ntt_x7_112]
    ldr q<input_23>, [x6, #240] // @slothy:reads=[ntt_x6_240]
    add v<add_24>.4s, v<input_20>.4s, v<input_23>.4s
    str q<add_24>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone168_end:
    ret
.Lwntt_ring_interp_8:

    // Interpolate four coefficients
slothy_zone169_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_4>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_5>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_6>.4s, v<input_4>.4s, v<input_1>.4s
    sub v<sub_7>.4s, v<sub_6>.4s, v<input_2>.4s
    str q<sub_5>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<sub_7>, [x8, #128] // @slothy:writes=[ntt_x8_128]
    ldr q<input_8>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_9>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_10>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_11>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    add v<add_12>.4s, v<input_8>.4s, v<input_10>.4s
    sub v<sub_13>.4s, v<input_11>.4s, v<input_8>.4s
    sub v<sub_14>.4s, v<sub_13>.4s, v<input_9>.4s
    str q<add_12>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    str q<sub_14>, [x8, #144] // @slothy:writes=[ntt_x8_144]
    ldr q<input_15>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_16>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_17>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_18>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_19>.4s, v<input_15>.4s, v<input_17>.4s
    sub v<sub_20>.4s, v<input_18>.4s, v<input_15>.4s
    sub v<sub_21>.4s, v<sub_20>.4s, v<input_16>.4s
    str q<add_19>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    str q<sub_21>, [x8, #160] // @slothy:writes=[ntt_x8_160]
    ldr q<input_22>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_23>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_24>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_25>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    add v<add_26>.4s, v<input_22>.4s, v<input_24>.4s
    sub v<sub_27>.4s, v<input_25>.4s, v<input_22>.4s
    sub v<sub_28>.4s, v<sub_27>.4s, v<input_23>.4s
    str q<add_26>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    str q<sub_28>, [x8, #176] // @slothy:writes=[ntt_x8_176]
slothy_zone169_end:

    // Interpolate four coefficients
slothy_zone170_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_3>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_4>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    add v<add_5>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_6>.4s, v<input_4>.4s, v<input_1>.4s
    sub v<sub_7>.4s, v<sub_6>.4s, v<input_2>.4s
    str q<add_5>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    str q<sub_7>, [x8, #192] // @slothy:writes=[ntt_x8_192]
    ldr q<input_8>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_9>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_10>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_11>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    add v<add_12>.4s, v<input_8>.4s, v<input_10>.4s
    sub v<sub_13>.4s, v<input_11>.4s, v<input_8>.4s
    sub v<sub_14>.4s, v<sub_13>.4s, v<input_9>.4s
    str q<add_12>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    str q<sub_14>, [x8, #208] // @slothy:writes=[ntt_x8_208]
    ldr q<input_15>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_16>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_17>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_18>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    add v<add_19>.4s, v<input_15>.4s, v<input_17>.4s
    sub v<sub_20>.4s, v<input_18>.4s, v<input_15>.4s
    sub v<sub_21>.4s, v<sub_20>.4s, v<input_16>.4s
    str q<add_19>, [x8, #96] // @slothy:writes=[ntt_x8_96]
    str q<sub_21>, [x8, #224] // @slothy:writes=[ntt_x8_224]
    ldr q<input_22>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_23>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_24>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_25>, [x7, #112] // @slothy:reads=[ntt_x7_112]
    add v<add_26>.4s, v<input_22>.4s, v<input_24>.4s
    sub v<sub_27>.4s, v<input_25>.4s, v<input_22>.4s
    sub v<sub_28>.4s, v<sub_27>.4s, v<input_23>.4s
    str q<add_26>, [x8, #112] // @slothy:writes=[ntt_x8_112]
    str q<sub_28>, [x8, #240] // @slothy:writes=[ntt_x8_240]
slothy_zone170_end:
    ret
.Lwntt_ring_fold:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone171_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_4>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    sub v<sub_5>.4s, v<input_4>.4s, v<input_3>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_12>, [x6, #128] // @slothy:reads=[ntt_x6_128]
    ldr q<input_13>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_14>, [x6, #240] // @slothy:reads=[ntt_x6_240]
    sub v<sub_15>.4s, v<input_14>.4s, v<input_13>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_22>, [x6, #256] // @slothy:reads=[ntt_x6_256]
    ldr q<input_23>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_24>, [x6, #368] // @slothy:reads=[ntt_x6_368]
    sub v<sub_25>.4s, v<input_24>.4s, v<input_23>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    ldr q<input_32>, [x6, #384] // @slothy:reads=[ntt_x6_384]
    ldr q<input_33>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_34>, [x6, #496] // @slothy:reads=[ntt_x6_496]
    sub v<sub_35>.4s, v<input_34>.4s, v<input_33>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7] // @slothy:writes=[ntt_x7_0]
    str q<zip2_46>, [x7, #64] // @slothy:writes=[ntt_x7_64]
    str q<zip1_47>, [x7, #128] // @slothy:writes=[ntt_x7_128]
    str q<zip2_48>, [x7, #192] // @slothy:writes=[ntt_x7_192]
slothy_zone171_end:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone172_begin:
    ldr q<input_1>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_2>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldr q<input_3>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_4>, [x6] // @slothy:reads=[ntt_x6_0]
    sub v<sub_5>.4s, v<input_3>.4s, v<input_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_12>, [x6, #144] // @slothy:reads=[ntt_x6_144]
    ldr q<input_13>, [x5, #128] // @slothy:reads=[ntt_x5_128]
    ldr q<input_14>, [x6, #128] // @slothy:reads=[ntt_x6_128]
    sub v<sub_15>.4s, v<input_13>.4s, v<input_14>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_22>, [x6, #272] // @slothy:reads=[ntt_x6_272]
    ldr q<input_23>, [x5, #256] // @slothy:reads=[ntt_x5_256]
    ldr q<input_24>, [x6, #256] // @slothy:reads=[ntt_x6_256]
    sub v<sub_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_32>, [x6, #400] // @slothy:reads=[ntt_x6_400]
    ldr q<input_33>, [x5, #384] // @slothy:reads=[ntt_x5_384]
    ldr q<input_34>, [x6, #384] // @slothy:reads=[ntt_x6_384]
    sub v<sub_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7, #256] // @slothy:writes=[ntt_x7_256]
    str q<zip2_46>, [x7, #320] // @slothy:writes=[ntt_x7_320]
    str q<zip1_47>, [x7, #384] // @slothy:writes=[ntt_x7_384]
    str q<zip2_48>, [x7, #448] // @slothy:writes=[ntt_x7_448]
slothy_zone172_end:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone173_begin:
    ldr q<input_1>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_2>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    ldr q<input_3>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_4>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    sub v<sub_5>.4s, v<input_3>.4s, v<input_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_12>, [x6, #160] // @slothy:reads=[ntt_x6_160]
    ldr q<input_13>, [x5, #144] // @slothy:reads=[ntt_x5_144]
    ldr q<input_14>, [x6, #144] // @slothy:reads=[ntt_x6_144]
    sub v<sub_15>.4s, v<input_13>.4s, v<input_14>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_22>, [x6, #288] // @slothy:reads=[ntt_x6_288]
    ldr q<input_23>, [x5, #272] // @slothy:reads=[ntt_x5_272]
    ldr q<input_24>, [x6, #272] // @slothy:reads=[ntt_x6_272]
    sub v<sub_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_32>, [x6, #416] // @slothy:reads=[ntt_x6_416]
    ldr q<input_33>, [x5, #400] // @slothy:reads=[ntt_x5_400]
    ldr q<input_34>, [x6, #400] // @slothy:reads=[ntt_x6_400]
    sub v<sub_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7, #512] // @slothy:writes=[ntt_x7_512]
    str q<zip2_46>, [x7, #576] // @slothy:writes=[ntt_x7_576]
    str q<zip1_47>, [x7, #640] // @slothy:writes=[ntt_x7_640]
    str q<zip2_48>, [x7, #704] // @slothy:writes=[ntt_x7_704]
slothy_zone173_end:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone174_begin:
    ldr q<input_1>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_2>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    sub v<sub_5>.4s, v<input_3>.4s, v<input_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_12>, [x6, #176] // @slothy:reads=[ntt_x6_176]
    ldr q<input_13>, [x5, #160] // @slothy:reads=[ntt_x5_160]
    ldr q<input_14>, [x6, #160] // @slothy:reads=[ntt_x6_160]
    sub v<sub_15>.4s, v<input_13>.4s, v<input_14>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_22>, [x6, #304] // @slothy:reads=[ntt_x6_304]
    ldr q<input_23>, [x5, #288] // @slothy:reads=[ntt_x5_288]
    ldr q<input_24>, [x6, #288] // @slothy:reads=[ntt_x6_288]
    sub v<sub_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_32>, [x6, #432] // @slothy:reads=[ntt_x6_432]
    ldr q<input_33>, [x5, #416] // @slothy:reads=[ntt_x5_416]
    ldr q<input_34>, [x6, #416] // @slothy:reads=[ntt_x6_416]
    sub v<sub_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7, #768] // @slothy:writes=[ntt_x7_768]
    str q<zip2_46>, [x7, #832] // @slothy:writes=[ntt_x7_832]
    str q<zip1_47>, [x7, #896] // @slothy:writes=[ntt_x7_896]
    str q<zip2_48>, [x7, #960] // @slothy:writes=[ntt_x7_960]
slothy_zone174_end:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone175_begin:
    ldr q<input_1>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_2>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    ldr q<input_3>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_4>, [x6, #48] // @slothy:reads=[ntt_x6_48]
    sub v<sub_5>.4s, v<input_3>.4s, v<input_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_12>, [x6, #192] // @slothy:reads=[ntt_x6_192]
    ldr q<input_13>, [x5, #176] // @slothy:reads=[ntt_x5_176]
    ldr q<input_14>, [x6, #176] // @slothy:reads=[ntt_x6_176]
    sub v<sub_15>.4s, v<input_13>.4s, v<input_14>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_22>, [x6, #320] // @slothy:reads=[ntt_x6_320]
    ldr q<input_23>, [x5, #304] // @slothy:reads=[ntt_x5_304]
    ldr q<input_24>, [x6, #304] // @slothy:reads=[ntt_x6_304]
    sub v<sub_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ldr q<input_32>, [x6, #448] // @slothy:reads=[ntt_x6_448]
    ldr q<input_33>, [x5, #432] // @slothy:reads=[ntt_x5_432]
    ldr q<input_34>, [x6, #432] // @slothy:reads=[ntt_x6_432]
    sub v<sub_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7, #1024] // @slothy:writes=[ntt_x7_1024]
    str q<zip2_46>, [x7, #1088] // @slothy:writes=[ntt_x7_1088]
    str q<zip1_47>, [x7, #1152] // @slothy:writes=[ntt_x7_1152]
    str q<zip2_48>, [x7, #1216] // @slothy:writes=[ntt_x7_1216]
slothy_zone175_end:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone176_begin:
    ldr q<input_1>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_2>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    ldr q<input_3>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_4>, [x6, #64] // @slothy:reads=[ntt_x6_64]
    sub v<sub_5>.4s, v<input_3>.4s, v<input_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_12>, [x6, #208] // @slothy:reads=[ntt_x6_208]
    ldr q<input_13>, [x5, #192] // @slothy:reads=[ntt_x5_192]
    ldr q<input_14>, [x6, #192] // @slothy:reads=[ntt_x6_192]
    sub v<sub_15>.4s, v<input_13>.4s, v<input_14>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_22>, [x6, #336] // @slothy:reads=[ntt_x6_336]
    ldr q<input_23>, [x5, #320] // @slothy:reads=[ntt_x5_320]
    ldr q<input_24>, [x6, #320] // @slothy:reads=[ntt_x6_320]
    sub v<sub_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_32>, [x6, #464] // @slothy:reads=[ntt_x6_464]
    ldr q<input_33>, [x5, #448] // @slothy:reads=[ntt_x5_448]
    ldr q<input_34>, [x6, #448] // @slothy:reads=[ntt_x6_448]
    sub v<sub_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7, #1280] // @slothy:writes=[ntt_x7_1280]
    str q<zip2_46>, [x7, #1344] // @slothy:writes=[ntt_x7_1344]
    str q<zip1_47>, [x7, #1408] // @slothy:writes=[ntt_x7_1408]
    str q<zip2_48>, [x7, #1472] // @slothy:writes=[ntt_x7_1472]
slothy_zone176_end:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone177_begin:
    ldr q<input_1>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_2>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    ldr q<input_3>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_4>, [x6, #80] // @slothy:reads=[ntt_x6_80]
    sub v<sub_5>.4s, v<input_3>.4s, v<input_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_12>, [x6, #224] // @slothy:reads=[ntt_x6_224]
    ldr q<input_13>, [x5, #208] // @slothy:reads=[ntt_x5_208]
    ldr q<input_14>, [x6, #208] // @slothy:reads=[ntt_x6_208]
    sub v<sub_15>.4s, v<input_13>.4s, v<input_14>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_22>, [x6, #352] // @slothy:reads=[ntt_x6_352]
    ldr q<input_23>, [x5, #336] // @slothy:reads=[ntt_x5_336]
    ldr q<input_24>, [x6, #336] // @slothy:reads=[ntt_x6_336]
    sub v<sub_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_32>, [x6, #480] // @slothy:reads=[ntt_x6_480]
    ldr q<input_33>, [x5, #464] // @slothy:reads=[ntt_x5_464]
    ldr q<input_34>, [x6, #464] // @slothy:reads=[ntt_x6_464]
    sub v<sub_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7, #1536] // @slothy:writes=[ntt_x7_1536]
    str q<zip2_46>, [x7, #1600] // @slothy:writes=[ntt_x7_1600]
    str q<zip1_47>, [x7, #1664] // @slothy:writes=[ntt_x7_1664]
    str q<zip2_48>, [x7, #1728] // @slothy:writes=[ntt_x7_1728]
slothy_zone177_end:

    // Fold the last inverse layer by X^half = Y and divide out its public scale.
slothy_zone178_begin:
    ldr q<input_1>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_2>, [x6, #112] // @slothy:reads=[ntt_x6_112]
    ldr q<input_3>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_4>, [x6, #96] // @slothy:reads=[ntt_x6_96]
    sub v<sub_5>.4s, v<input_3>.4s, v<input_4>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<input_1>.4s, v<input_2>.4s
    ext v<rotated_8>.16b, v<sub_5>.16b, v<sub_6>.16b, #12
    add v<add_9>.4s, v<add_7>.4s, v<rotated_8>.4s
    ushr v<power_of_two_residue_10>.4s, v<add_9>.4s, #5
    ldr q<input_11>, [x5, #240] // @slothy:reads=[ntt_x5_240]
    ldr q<input_12>, [x6, #240] // @slothy:reads=[ntt_x6_240]
    ldr q<input_13>, [x5, #224] // @slothy:reads=[ntt_x5_224]
    ldr q<input_14>, [x6, #224] // @slothy:reads=[ntt_x6_224]
    sub v<sub_15>.4s, v<input_13>.4s, v<input_14>.4s
    sub v<sub_16>.4s, v<input_11>.4s, v<input_12>.4s
    add v<add_17>.4s, v<input_11>.4s, v<input_12>.4s
    ext v<rotated_18>.16b, v<sub_15>.16b, v<sub_16>.16b, #12
    add v<add_19>.4s, v<add_17>.4s, v<rotated_18>.4s
    ushr v<power_of_two_residue_20>.4s, v<add_19>.4s, #5
    ldr q<input_21>, [x5, #368] // @slothy:reads=[ntt_x5_368]
    ldr q<input_22>, [x6, #368] // @slothy:reads=[ntt_x6_368]
    ldr q<input_23>, [x5, #352] // @slothy:reads=[ntt_x5_352]
    ldr q<input_24>, [x6, #352] // @slothy:reads=[ntt_x6_352]
    sub v<sub_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<input_22>.4s
    add v<add_27>.4s, v<input_21>.4s, v<input_22>.4s
    ext v<rotated_28>.16b, v<sub_25>.16b, v<sub_26>.16b, #12
    add v<add_29>.4s, v<add_27>.4s, v<rotated_28>.4s
    ushr v<power_of_two_residue_30>.4s, v<add_29>.4s, #5
    ldr q<input_31>, [x5, #496] // @slothy:reads=[ntt_x5_496]
    ldr q<input_32>, [x6, #496] // @slothy:reads=[ntt_x6_496]
    ldr q<input_33>, [x5, #480] // @slothy:reads=[ntt_x5_480]
    ldr q<input_34>, [x6, #480] // @slothy:reads=[ntt_x6_480]
    sub v<sub_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub v<sub_36>.4s, v<input_31>.4s, v<input_32>.4s
    add v<add_37>.4s, v<input_31>.4s, v<input_32>.4s
    ext v<rotated_38>.16b, v<sub_35>.16b, v<sub_36>.16b, #12
    add v<add_39>.4s, v<add_37>.4s, v<rotated_38>.4s
    ushr v<power_of_two_residue_40>.4s, v<add_39>.4s, #5
    zip1 v<zip1_41>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip2 v<zip2_42>.4s, v<power_of_two_residue_10>.4s, v<power_of_two_residue_20>.4s
    zip1 v<zip1_43>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip2 v<zip2_44>.4s, v<power_of_two_residue_30>.4s, v<power_of_two_residue_40>.4s
    zip1 v<zip1_45>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip2 v<zip2_46>.2d, v<zip1_41>.2d, v<zip1_43>.2d
    zip1 v<zip1_47>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    zip2 v<zip2_48>.2d, v<zip2_42>.2d, v<zip2_44>.2d
    str q<zip1_45>, [x7, #1792] // @slothy:writes=[ntt_x7_1792]
    str q<zip2_46>, [x7, #1856] // @slothy:writes=[ntt_x7_1856]
    str q<zip1_47>, [x7, #1920] // @slothy:writes=[ntt_x7_1920]
    str q<zip2_48>, [x7, #1984] // @slothy:writes=[ntt_x7_1984]
slothy_zone178_end:
    add x5, x5, #512
    add x6, x6, #512
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_ring_fold
    ret
.Lwntt_lift:
    mov x5, x3
    mov x6, x13
    mov x7, x0
    mov x9, #64
    // Add K*(2^32-1) to each coefficient and start the carry at K.
    mov x10, #1099511627776
    mov x8, #1099511627520
    dup v29.2d, x8
    cmn xzr, xzr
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
    add v21.2d, v21.2d, v29.2d
    add v22.2d, v22.2d, v29.2d
    add v20.2d, v20.2d, v21.2d
    ssra v22.2d, v20.2d, #32
    sli v0.2d, v20.2d, #32
    mov x11, v0.d[0]
    mov x8, v0.d[1]
    mov x12, v22.d[0]
    adcs x11, x11, x10
    adcs x8, x8, x12
    mov x10, v22.d[1]
    stp x11, x8, [x7], #16
    sub x9, x9, #1
    cbnz x9, .Lwntt_lift_loop
    mov x13, x1
    mov x14, x2
    dup v30.4s, w16
    dup v31.4s, w15
    mov x9, #64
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
    add v21.2d, v21.2d, v29.2d
    add v22.2d, v22.2d, v29.2d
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
    mov x8, v0.d[1]
    mov x12, v22.d[0]
    adcs x11, x11, x10
    adcs x8, x8, x12
    mov x10, v22.d[1]
    stp x11, x8, [x7], #16
    sub x9, x9, #1
    cbnz x9, .Lwntt_lift_high_loop
    ret
.Lwntt_return:
    add sp, sp, #4, lsl #12
    add sp, sp, #1408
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
.size mul8192, .-mul8192

.section .rodata
.p2align 4
.Lwntt_sqrt_half:
    .quad 0x3fe6a09e667f3bcd, 0x3fe6a09e667f3bcd
.Lwntt_scaled_untwist_weights:
    .quad 0x3dc0000000000000, 0x3dbfffd8858e8a92, 0x0000000000000000, 0x3d4921f0fe670071
    .quad 0x3dbfff62169b92db, 0x3dbffe9cb44b51a1, 0x3d5921d1fcdec784, 0x3d62d936bbe30efd
    .quad 0x3dbffd886084cd0d, 0x3dbffc251df1d3f8, 0x3d692155f7a3667e, 0x3d6f693731d1cf01
    .quad 0x3dbffa72effef75d, 0x3dbff871dadb81df, 0x3d72d865759455cd, 0x3d75fc00d290cd43
    .quad 0x3dbff621e3796d7e, 0x3dbff3830f8d575c, 0x3d791f65f10dd814, 0x3d7c428d12c0d7e3
    .quad 0x3dbff095658e71ad, 0x3dbfed58ecb673c4, 0x3d7f656e79f820e0, 0x3d81440134d709b3
    .quad 0x3dbfe9cdad01883a, 0x3dbfe5f3af2e3940, 0x3d82d52092ce19f6, 0x3d84661179272096
    .quad 0x3dbfe1cafcbd5b09, 0x3dbfdd539ff1f456, 0x3d85f6d00a9aa419, 0x3d8787586a5d5b21
    .quad 0x3dbfd88da3d12526, 0x3dbfd37914220b84, 0x3d8917a6bc29b42c, 0x3d8aa7b724495c03
    .quad 0x3dbfce15fd6da67b, 0x3dbfc8646cfeb721, 0x3d8c3785c79ec2d5, 0x3d8dc70ecbae9fc9
    .quad 0x3dbfc26470e19fd3, 0x3dbfbc1617e44186, 0x3d8f564e56a9730e, 0x3d9072a047ba831d
    .quad 0x3dbfb5797195d741, 0x3dbfae8e8e46cfbb, 0x3d9139f0cedaf577, 0x3d920116d4ec7bcf
    .quad 0x3dbfa7557f08a517, 0x3dbf9fce55adb2c8, 0x3d92c8106e8e613a, 0x3d938edbb0cd8d14
    .quad 0x3dbf97f924c9099b, 0x3dbf8fd5ffae41db, 0x3d945576b1293e5a, 0x3d951bdf8597c5f2
    .quad 0x3dbf8764fa714ba9, 0x3dbf7ea629e63d6e, 0x3d95e214448b3fc6, 0x3d96a81304f64ab2
    .quad 0x3dbf7599a3a12077, 0x3dbf6c3f7df5bbb7, 0x3d976dd9de50bf31, 0x3d983366e89c64c6
    .quad 0x3dbf6297cff75cb0, 0x3dbf58a2b1789e84, 0x3d98f8b83c69a60b, 0x3d99bdcbf2dc4366
    .quad 0x3dbf4e603b0b2f2d, 0x3dbf43d085ff92dd, 0x3d9a82a025b00451, 0x3d9b4732ef3d6722
    .quad 0x3dbf38f3ac64e589, 0x3dbf2dc9c9089a9d, 0x3d9c0b826a7e4f63, 0x3d9ccf8cb312b286
    .quad 0x3dbf2252f7763ada, 0x3dbf168f53f7205d, 0x3d9d934fe5454311, 0x3d9e56ca1e101a1b
    .quad 0x3dbf0a7efb9230d7, 0x3dbefe220c0b95ec, 0x3d9f19f97b215f1b, 0x3d9fdcdc1adfedf9
    .quad 0x3dbef178a3e473c2, 0x3dbee482e25a9dbc, 0x3da04fb80e37fdae, 0x3da0b0d9cfdbdb90
    .quad 0x3dbed740e7684963, 0x3dbec9b2d3c3bf84, 0x3da111d262b1f677, 0x3da172a0d7765177
    .quad 0x3dbebbd8c8df0b74, 0x3dbeadb2e8e7a88e, 0x3da1d3443f4cdb3e, 0x3da233bbabc3bb71
    .quad 0x3dbe9f4156c62dda, 0x3dbe9084361df7f2, 0x3da294062ed59f06, 0x3da2f422daec0387
    .quad 0x3dbe817bab4cd10d, 0x3dbe7227db6a9744, 0x3da35410c2e18152, 0x3da3b3cefa0414b7
    .quad 0x3dbe6288ec48e112, 0x3dbe529f04729ffc, 0x3da4135c94176601, 0x3da472b8a5571054
    .quad 0x3dbe426a4b2bc17e, 0x3dbe31eae870ce25, 0x3da4d1e24278e76a, 0x3da530d880af3c24
    .quad 0x3dbe212104f686e5, 0x3dbe100cca2980ac, 0x3da58f9a75ab1fdd, 0x3da5ee27379ea693
    .quad 0x3dbdfeae622dbe2b, 0x3dbded05f7de47da, 0x3da64c7ddd3f27c6, 0x3da6aa9d7dc77e17
    .quad 0x3dbddb13b6ccc23c, 0x3dbdc8d7cb410260, 0x3da7088530fa459f, 0x3da766340f2418f6
    .quad 0x3dbdb6526238a09b, 0x3dbda383a9668988, 0x3da7c3a9311dcce7, 0x3da820e3b04eaac4
    .quad 0x3dbd906bcf328d46, 0x3dbd7d0b02b8ecf9, 0x3da87de2a6aea963, 0x3da8daa52ec8a4b0
    .quad 0x3dbd696173c9e68b, 0x3dbd556f52e93eb1, 0x3da9372a63bc93d7, 0x3da993716141bdff
    .quad 0x3dbd4134d14dc93a, 0x3dbd2cb220e0ef9f, 0x3da9ef7943a8ed8a, 0x3daa4b4127dea1e5
    .quad 0x3dbd17e7743e35dc, 0x3dbd02d4feb2bd92, 0x3daaa6c82b6d3fca, 0x3dab020d6c7f4009
    .quad 0x3dbced7af43cc773, 0x3dbcd7d9898b32f6, 0x3dab5d1009e15cc0, 0x3dabb7cf2304bd01
    .quad 0x3dbcc1f0f3fcfc5c, 0x3dbcabc169a0b900, 0x3dac1249d8011ee7, 0x3dac6c7f4997000b
    .quad 0x3dbc954b213411f5, 0x3dbc7e8e52233cf3, 0x3dacc66e9931c45e, 0x3dad2016e8e9db5b
    .quad 0x3dbc678b3488739b, 0x3dbc5042012b6907, 0x3dad79775b86e389, 0x3dadd28f1481cc58
    .quad 0x3dbc38b2f180bdb1, 0x3dbc20de3fa971b0, 0x3dae2b5d3806f63b, 0x3dae83e0eaf85114
    .quad 0x3dbc08c426725549, 0x3dbbf064e15377dd, 0x3daedc1952ef78d6, 0x3daf3405963fd067
    .quad 0x3dbbd7c0ac6f952a, 0x3dbbbed7c49380ea, 0x3daf8ba4dbf89aba, 0x3dafe2f64be71210
    .quad 0x3dbba5aa673590d2, 0x3dbb8c38d27504e9, 0x3db01cfc874c3eb7, 0x3db0485626ae221a
    .quad 0x3dbb728345196e3e, 0x3dbb5889fe921405, 0x3db073879922ffee, 0x3db09e907417c5e1
    .quad 0x3dbb3e4d3ef55712, 0x3dbb23cd470013b4, 0x3db0c9704d5d898f, 0x3db0f426bb2a8e7e
    .quad 0x3dbb090a58150200, 0x3dbaee04b43c1474, 0x3db11eb3541b4b23, 0x3db14915af336ceb
    .quad 0x3dbad2bc9e21d511, 0x3dbab7325916c0d4, 0x3db1734d63dedb49, 0x3db19d5a09f2b9b8
    .quad 0x3dba9b66290ea1a3, 0x3dba7f58529fe69d, 0x3db1c73b39ae68c8, 0x3db1f0f08bbc861b
    .quad 0x3dba63091b02fae2, 0x3dba4678c8119ac8, 0x3db21a799933eb59, 0x3db243d5fb98ac1f
    .quad 0x3dba29a7a0462782, 0x3dba0c95eabaf937, 0x3db26d054cdd12df, 0x3db2960727629ca8
    .quad 0x3db9ef43ef29af94, 0x3db9d1b1f5ea80d5, 0x3db2bedb25faf3ea, 0x3db2e780e3e8ea17
    .quad 0x3db9b3e047f38741, 0x3db995cf2ed80d22, 0x3db30ff7fce17035, 0x3db338400d0c8e57
    .quad 0x3db9777ef4c7d742, 0x3db958efe48e6dd7, 0x3db36058b10659f3, 0x3db3884185dfeb22
    .quad 0x3db93a22499263fb, 0x3db91b166fd49da2, 0x3db3affa292050b9, 0x3db3d78238c58344
    .quad 0x3db8fbcca3ef940d, 0x3db8dc45331698cc, 0x3db3fed9534556d4, 0x3db425ff178e6bb1
    .quad 0x3db8bc806b151741, 0x3db89c7e9a4dd4aa, 0x3db44cf325091dd6, 0x3db473b51b987347
    .quad 0x3db87c400fba2ebf, 0x3db85bc51ae958cc, 0x3db49a449b9b0939, 0x3db4c0a145ec0004
    .quad 0x3db83b0e0bff976e, 0x3db81a1b33b57acc, 0x3db4e6cabbe3e5e9, 0x3db50cc09f59a09b
    .quad 0x3db7f8ece3571771, 0x3db7d7836cc33db2, 0x3db5328292a35596, 0x3db5581038975137
    .quad 0x3db7b5df226aafaf, 0x3db79400574f55e5, 0x3db57d69348ceca0, 0x3db5a28d2a5d7250
    .quad 0x3db771e75f037261, 0x3db74f948da8d28d, 0x3db5c77bbe65018c, 0x3db5ec3495837074
    .quad 0x3db72d0837efff96, 0x3db70a42b3176d7a, 0x3db610b7551d2cdf, 0x3db63503a31c1be9
    .quad 0x3db6e74454eaa8af, 0x3db6c40d73c18275, 0x3db6591925f0783d, 0x3db67cf78491af10
    .quad 0x3db6a09e667f3bcd, 0x3db67cf78491af10, 0x3db6a09e667f3bcd, 0x3db6c40d73c18275
    .quad 0x3db6591925f0783d, 0x3db63503a31c1be9, 0x3db6e74454eaa8af, 0x3db70a42b3176d7a
    .quad 0x3db610b7551d2cdf, 0x3db5ec3495837074, 0x3db72d0837efff96, 0x3db74f948da8d28d
    .quad 0x3db5c77bbe65018c, 0x3db5a28d2a5d7250, 0x3db771e75f037261, 0x3db79400574f55e5
    .quad 0x3db57d69348ceca0, 0x3db5581038975137, 0x3db7b5df226aafaf, 0x3db7d7836cc33db2
    .quad 0x3db5328292a35596, 0x3db50cc09f59a09b, 0x3db7f8ece3571771, 0x3db81a1b33b57acc
    .quad 0x3db4e6cabbe3e5e9, 0x3db4c0a145ec0004, 0x3db83b0e0bff976e, 0x3db85bc51ae958cc
    .quad 0x3db49a449b9b0939, 0x3db473b51b987347, 0x3db87c400fba2ebf, 0x3db89c7e9a4dd4aa
    .quad 0x3db44cf325091dd6, 0x3db425ff178e6bb1, 0x3db8bc806b151741, 0x3db8dc45331698cc
    .quad 0x3db3fed9534556d4, 0x3db3d78238c58344, 0x3db8fbcca3ef940d, 0x3db91b166fd49da2
    .quad 0x3db3affa292050b9, 0x3db3884185dfeb22, 0x3db93a22499263fb, 0x3db958efe48e6dd7
    .quad 0x3db36058b10659f3, 0x3db338400d0c8e57, 0x3db9777ef4c7d742, 0x3db995cf2ed80d22
    .quad 0x3db30ff7fce17035, 0x3db2e780e3e8ea17, 0x3db9b3e047f38741, 0x3db9d1b1f5ea80d5
    .quad 0x3db2bedb25faf3ea, 0x3db2960727629ca8, 0x3db9ef43ef29af94, 0x3dba0c95eabaf937
    .quad 0x3db26d054cdd12df, 0x3db243d5fb98ac1f, 0x3dba29a7a0462782, 0x3dba4678c8119ac8
    .quad 0x3db21a799933eb59, 0x3db1f0f08bbc861b, 0x3dba63091b02fae2, 0x3dba7f58529fe69d
    .quad 0x3db1c73b39ae68c8, 0x3db19d5a09f2b9b8, 0x3dba9b66290ea1a3, 0x3dbab7325916c0d4
    .quad 0x3db1734d63dedb49, 0x3db14915af336ceb, 0x3dbad2bc9e21d511, 0x3dbaee04b43c1474
    .quad 0x3db11eb3541b4b23, 0x3db0f426bb2a8e7e, 0x3dbb090a58150200, 0x3dbb23cd470013b4
    .quad 0x3db0c9704d5d898f, 0x3db09e907417c5e1, 0x3dbb3e4d3ef55712, 0x3dbb5889fe921405
    .quad 0x3db073879922ffee, 0x3db0485626ae221a, 0x3dbb728345196e3e, 0x3dbb8c38d27504e9
    .quad 0x3db01cfc874c3eb7, 0x3dafe2f64be71210, 0x3dbba5aa673590d2, 0x3dbbbed7c49380ea
    .quad 0x3daf8ba4dbf89aba, 0x3daf3405963fd067, 0x3dbbd7c0ac6f952a, 0x3dbbf064e15377dd
    .quad 0x3daedc1952ef78d6, 0x3dae83e0eaf85114, 0x3dbc08c426725549, 0x3dbc20de3fa971b0
    .quad 0x3dae2b5d3806f63b, 0x3dadd28f1481cc58, 0x3dbc38b2f180bdb1, 0x3dbc5042012b6907
    .quad 0x3dad79775b86e389, 0x3dad2016e8e9db5b, 0x3dbc678b3488739b, 0x3dbc7e8e52233cf3
    .quad 0x3dacc66e9931c45e, 0x3dac6c7f4997000b, 0x3dbc954b213411f5, 0x3dbcabc169a0b900
    .quad 0x3dac1249d8011ee7, 0x3dabb7cf2304bd01, 0x3dbcc1f0f3fcfc5c, 0x3dbcd7d9898b32f6
    .quad 0x3dab5d1009e15cc0, 0x3dab020d6c7f4009, 0x3dbced7af43cc773, 0x3dbd02d4feb2bd92
    .quad 0x3daaa6c82b6d3fca, 0x3daa4b4127dea1e5, 0x3dbd17e7743e35dc, 0x3dbd2cb220e0ef9f
    .quad 0x3da9ef7943a8ed8a, 0x3da993716141bdff, 0x3dbd4134d14dc93a, 0x3dbd556f52e93eb1
    .quad 0x3da9372a63bc93d7, 0x3da8daa52ec8a4b0, 0x3dbd696173c9e68b, 0x3dbd7d0b02b8ecf9
    .quad 0x3da87de2a6aea963, 0x3da820e3b04eaac4, 0x3dbd906bcf328d46, 0x3dbda383a9668988
    .quad 0x3da7c3a9311dcce7, 0x3da766340f2418f6, 0x3dbdb6526238a09b, 0x3dbdc8d7cb410260
    .quad 0x3da7088530fa459f, 0x3da6aa9d7dc77e17, 0x3dbddb13b6ccc23c, 0x3dbded05f7de47da
    .quad 0x3da64c7ddd3f27c6, 0x3da5ee27379ea693, 0x3dbdfeae622dbe2b, 0x3dbe100cca2980ac
    .quad 0x3da58f9a75ab1fdd, 0x3da530d880af3c24, 0x3dbe212104f686e5, 0x3dbe31eae870ce25
    .quad 0x3da4d1e24278e76a, 0x3da472b8a5571054, 0x3dbe426a4b2bc17e, 0x3dbe529f04729ffc
    .quad 0x3da4135c94176601, 0x3da3b3cefa0414b7, 0x3dbe6288ec48e112, 0x3dbe7227db6a9744
    .quad 0x3da35410c2e18152, 0x3da2f422daec0387, 0x3dbe817bab4cd10d, 0x3dbe9084361df7f2
    .quad 0x3da294062ed59f06, 0x3da233bbabc3bb71, 0x3dbe9f4156c62dda, 0x3dbeadb2e8e7a88e
    .quad 0x3da1d3443f4cdb3e, 0x3da172a0d7765177, 0x3dbebbd8c8df0b74, 0x3dbec9b2d3c3bf84
    .quad 0x3da111d262b1f677, 0x3da0b0d9cfdbdb90, 0x3dbed740e7684963, 0x3dbee482e25a9dbc
    .quad 0x3da04fb80e37fdae, 0x3d9fdcdc1adfedf9, 0x3dbef178a3e473c2, 0x3dbefe220c0b95ec
    .quad 0x3d9f19f97b215f1b, 0x3d9e56ca1e101a1b, 0x3dbf0a7efb9230d7, 0x3dbf168f53f7205d
    .quad 0x3d9d934fe5454311, 0x3d9ccf8cb312b286, 0x3dbf2252f7763ada, 0x3dbf2dc9c9089a9d
    .quad 0x3d9c0b826a7e4f63, 0x3d9b4732ef3d6722, 0x3dbf38f3ac64e589, 0x3dbf43d085ff92dd
    .quad 0x3d9a82a025b00451, 0x3d99bdcbf2dc4366, 0x3dbf4e603b0b2f2d, 0x3dbf58a2b1789e84
    .quad 0x3d98f8b83c69a60b, 0x3d983366e89c64c6, 0x3dbf6297cff75cb0, 0x3dbf6c3f7df5bbb7
    .quad 0x3d976dd9de50bf31, 0x3d96a81304f64ab2, 0x3dbf7599a3a12077, 0x3dbf7ea629e63d6e
    .quad 0x3d95e214448b3fc6, 0x3d951bdf8597c5f2, 0x3dbf8764fa714ba9, 0x3dbf8fd5ffae41db
    .quad 0x3d945576b1293e5a, 0x3d938edbb0cd8d14, 0x3dbf97f924c9099b, 0x3dbf9fce55adb2c8
    .quad 0x3d92c8106e8e613a, 0x3d920116d4ec7bcf, 0x3dbfa7557f08a517, 0x3dbfae8e8e46cfbb
    .quad 0x3d9139f0cedaf577, 0x3d9072a047ba831d, 0x3dbfb5797195d741, 0x3dbfbc1617e44186
    .quad 0x3d8f564e56a9730e, 0x3d8dc70ecbae9fc9, 0x3dbfc26470e19fd3, 0x3dbfc8646cfeb721
    .quad 0x3d8c3785c79ec2d5, 0x3d8aa7b724495c03, 0x3dbfce15fd6da67b, 0x3dbfd37914220b84
    .quad 0x3d8917a6bc29b42c, 0x3d8787586a5d5b21, 0x3dbfd88da3d12526, 0x3dbfdd539ff1f456
    .quad 0x3d85f6d00a9aa419, 0x3d84661179272096, 0x3dbfe1cafcbd5b09, 0x3dbfe5f3af2e3940
    .quad 0x3d82d52092ce19f6, 0x3d81440134d709b3, 0x3dbfe9cdad01883a, 0x3dbfed58ecb673c4
    .quad 0x3d7f656e79f820e0, 0x3d7c428d12c0d7e3, 0x3dbff095658e71ad, 0x3dbff3830f8d575c
    .quad 0x3d791f65f10dd814, 0x3d75fc00d290cd43, 0x3dbff621e3796d7e, 0x3dbff871dadb81df
    .quad 0x3d72d865759455cd, 0x3d6f693731d1cf01, 0x3dbffa72effef75d, 0x3dbffc251df1d3f8
    .quad 0x3d692155f7a3667e, 0x3d62d936bbe30efd, 0x3dbffd886084cd0d, 0x3dbffe9cb44b51a1
    .quad 0x3d5921d1fcdec784, 0x3d4921f0fe670071, 0x3dbfff62169b92db, 0x3dbfffd8858e8a92
.Lwntt_fp_input_eight:
    .quad 0x3fef6297cff75cb0, 0x3fc8f8b83c69a60b
    .quad 0x3fed906bcf328d46, 0x3fd87de2a6aea963
    .quad 0x3fea9b66290ea1a3, 0x3fe1c73b39ae68c8
    .quad 0x3fe6a09e667f3bcd, 0x3fe6a09e667f3bcd
    .quad 0x3fe1c73b39ae68c8, 0x3fea9b66290ea1a3
    .quad 0x3fd87de2a6aea963, 0x3fed906bcf328d46
    .quad 0x3fc8f8b83c69a60b, 0x3fef6297cff75cb0
.Lwntt_fp_weighted_eight:
    .quad 0x3ff0000000000000, 0x3fefffd8858e8a92, 0x0000000000000000, 0xbf7921f0fe670071
    .quad 0x3ff0000000000000, 0x3fefdd539ff1f456, 0x0000000000000000, 0x3fb787586a5d5b21
    .quad 0x3ff0000000000000, 0x3feff871dadb81df, 0x0000000000000000, 0x3fa5fc00d290cd43
    .quad 0x3ff0000000000000, 0x3fefae8e8e46cfbb, 0x0000000000000000, 0x3fc20116d4ec7bcf
    .quad 0x3ff0000000000000, 0x3feffe9cb44b51a1, 0x0000000000000000, 0x3f92d936bbe30efd
    .quad 0x3ff0000000000000, 0x3fefc8646cfeb721, 0x0000000000000000, 0x3fbdc70ecbae9fc9
    .quad 0x3ff0000000000000, 0x3fefed58ecb673c4, 0x0000000000000000, 0x3fb1440134d709b3
    .quad 0x3ff0000000000000, 0x3fef8fd5ffae41db, 0x0000000000000000, 0x3fc51bdf8597c5f2
    .quad 0x3fefff62169b92db, 0x3feffe9cb44b51a1, 0xbf8921d1fcdec784, 0xbf92d936bbe30efd
    .quad 0x3fef7599a3a12077, 0x3feec9b2d3c3bf84, 0x3fc76dd9de50bf31, 0x3fd172a0d7765177
    .quad 0x3fefe1cafcbd5b09, 0x3fefbc1617e44186, 0x3fb5f6d00a9aa419, 0x3fc072a047ba831d
    .quad 0x3feebbd8c8df0b74, 0x3fed2cb220e0ef9f, 0x3fd1d3443f4cdb3e, 0x3fda4b4127dea1e5
    .quad 0x3feffa72effef75d, 0x3feff3830f8d575c, 0x3fa2d865759455cd, 0x3fac428d12c0d7e3
    .quad 0x3fef2252f7763ada, 0x3fee100cca2980ac, 0x3fcd934fe5454311, 0x3fd5ee27379ea693
    .quad 0x3fefb5797195d741, 0x3fef58a2b1789e84, 0x3fc139f0cedaf577, 0x3fc9bdcbf2dc4366
    .quad 0x3fee426a4b2bc17e, 0x3fec20de3fa971b0, 0x3fd4d1e24278e76a, 0x3fde83e0eaf85114
    .quad 0x3feffd886084cd0d, 0x3feffc251df1d3f8, 0xbf992155f7a3667e, 0xbf9f693731d1cf01
    .quad 0x3feddb13b6ccc23c, 0x3fecabc169a0b900, 0x3fd7088530fa459f, 0x3fdc6c7f4997000b
    .quad 0x3fef8764fa714ba9, 0x3fef43d085ff92dd, 0x3fc5e214448b3fc6, 0x3fcb4732ef3d6722
    .quad 0x3feb090a58150200, 0x3fe85bc51ae958cc, 0x3fe11eb3541b4b23, 0x3fe4c0a145ec0004
    .quad 0x3fefe9cdad01883a, 0x3fefdd539ff1f456, 0x3fb2d52092ce19f6, 0x3fb787586a5d5b21
    .quad 0x3fec954b213411f5, 0x3feab7325916c0d4, 0x3fdcc66e9931c45e, 0x3fe19d5a09f2b9b8
    .quad 0x3feed740e7684963, 0x3fee31eae870ce25, 0x3fd111d262b1f677, 0x3fd530d880af3c24
    .quad 0x3fe93a22499263fb, 0x3fe5a28d2a5d7250, 0x3fe3affa292050b9, 0x3fe79400574f55e5
    .quad 0x3feffa72effef75d, 0x3feff871dadb81df, 0xbfa2d865759455cd, 0xbfa5fc00d290cd43
    .quad 0x3feb3e4d3ef55712, 0x3fe995cf2ed80d22, 0x3fe0c9704d5d898f, 0x3fe338400d0c8e57
    .quad 0x3feef178a3e473c2, 0x3fee9084361df7f2, 0x3fd04fb80e37fdae, 0x3fd2f422daec0387
    .quad 0x3fe5328292a35596, 0x3fe19d5a09f2b9b8, 0x3fe7f8ece3571771, 0x3feab7325916c0d4
    .quad 0x3fefce15fd6da67b, 0x3fefbc1617e44186, 0x3fbc3785c79ec2d5, 0x3fc072a047ba831d
    .quad 0x3fe87c400fba2ebf, 0x3fe5ec3495837074, 0x3fe49a449b9b0939, 0x3fe74f948da8d28d
    .quad 0x3fed696173c9e68b, 0x3fec7e8e52233cf3, 0x3fd9372a63bc93d7, 0x3fdd2016e8e9db5b
    .quad 0x3fe1734d63dedb49, 0x3fd993716141bdff, 0x3fead2bc9e21d511, 0x3fed556f52e93eb1
    .quad 0x3feff621e3796d7e, 0x3feff3830f8d575c, 0xbfa91f65f10dd814, 0xbfac428d12c0d7e3
    .quad 0x3fe7b5df226aafaf, 0x3fe5a28d2a5d7250, 0x3fe57d69348ceca0, 0x3fe79400574f55e5
    .quad 0x3fee212104f686e5, 0x3feda383a9668988, 0x3fd58f9a75ab1fdd, 0x3fd820e3b04eaac4
    .quad 0x3fdb5d1009e15cc0, 0x3fd2f422daec0387, 0x3feced7af43cc773, 0x3fee9084361df7f2
    .quad 0x3fefa7557f08a517, 0x3fef8fd5ffae41db, 0x3fc2c8106e8e613a, 0x3fc51bdf8597c5f2
    .quad 0x3fe30ff7fce17035, 0x3fdfe2f64be71210, 0x3fe9b3e047f38741, 0x3febbed7c49380ea
    .quad 0x3feb728345196e3e, 0x3fea4678c8119ac8, 0x3fe073879922ffee, 0x3fe243d5fb98ac1f
    .quad 0x3fcf19f97b215f1b, 0x3fb4661179272096, 0x3fef0a7efb9230d7, 0x3fefe5f3af2e3940
    .quad 0x3feff095658e71ad, 0x3fefed58ecb673c4, 0xbfaf656e79f820e0, 0xbfb1440134d709b3
    .quad 0x3fe36058b10659f3, 0x3fe0f426bb2a8e7e, 0x3fe9777ef4c7d742, 0x3feb23cd470013b4
    .quad 0x3fed17e7743e35dc, 0x3fec7e8e52233cf3, 0x3fdaa6c82b6d3fca, 0x3fdd2016e8e9db5b
    .quad 0x3fc45576b1293e5a, 0x3f92d936bbe30efd, 0x3fef97f924c9099b, 0x3feffe9cb44b51a1
    .quad 0x3fef7599a3a12077, 0x3fef58a2b1789e84, 0x3fc76dd9de50bf31, 0x3fc9bdcbf2dc4366
    .quad 0x3fd9372a63bc93d7, 0x3fd233bbabc3bb71, 0x3fed696173c9e68b, 0x3feeadb2e8e7a88e
    .quad 0x3fe8fbcca3ef940d, 0x3fe79400574f55e5, 0x3fe3fed9534556d4, 0x3fe5a28d2a5d7250
    .quad 0xbfb5f6d00a9aa419, 0xbfcfdcdc1adfedf9, 0x3fefe1cafcbd5b09, 0x3feefe220c0b95ec
    .quad 0x3fefe9cdad01883a, 0x3fefe5f3af2e3940, 0xbfb2d52092ce19f6, 0xbfb4661179272096
    .quad 0x3fdcc66e9931c45e, 0x3fd766340f2418f6, 0x3fec954b213411f5, 0x3fedc8d7cb410260
    .quad 0x3febd7c0ac6f952a, 0x3feb23cd470013b4, 0x3fdf8ba4dbf89aba, 0x3fe0f426bb2a8e7e
    .quad 0xbfbf564e56a9730e, 0xbfd0b0d9cfdbdb90, 0x3fefc26470e19fd3, 0x3feee482e25a9dbc
    .quad 0x3fef38f3ac64e589, 0x3fef168f53f7205d, 0x3fcc0b826a7e4f63, 0x3fce56ca1e101a1b
    .quad 0x3fc5e214448b3fc6, 0x3fac428d12c0d7e3, 0x3fef8764fa714ba9, 0x3feff3830f8d575c
    .quad 0x3fe610b7551d2cdf, 0x3fe473b51b987347, 0x3fe72d0837efff96, 0x3fe89c7e9a4dd4aa
    .quad 0xbfd9ef7943a8ed8a, 0xbfe19d5a09f2b9b8, 0x3fed4134d14dc93a, 0x3feab7325916c0d4
    .quad 0x3fefe1cafcbd5b09, 0x3fefdd539ff1f456, 0xbfb5f6d00a9aa419, 0xbfb787586a5d5b21
    .quad 0x3fd1d3443f4cdb3e, 0x3fc83366e89c64c6, 0x3feebbd8c8df0b74, 0x3fef6c3f7df5bbb7
    .quad 0x3fea63091b02fae2, 0x3fe995cf2ed80d22, 0x3fe21a799933eb59, 0x3fe338400d0c8e57
    .quad 0xbfd9372a63bc93d7, 0xbfe09e907417c5e1, 0x3fed696173c9e68b, 0x3feb5889fe921405
    .quad 0x3feef178a3e473c2, 0x3feec9b2d3c3bf84, 0x3fd04fb80e37fdae, 0x3fd172a0d7765177
    .quad 0xbfaf656e79f820e0, 0xbfc6a81304f64ab2, 0x3feff095658e71ad, 0x3fef7ea629e63d6e
    .quad 0x3fe2bedb25faf3ea, 0x3fe0f426bb2a8e7e, 0x3fe9ef43ef29af94, 0x3feb23cd470013b4
    .quad 0xbfe5c77bbe65018c, 0xbfe958efe48e6dd7, 0x3fe771e75f037261, 0x3fe3884185dfeb22
    .quad 0x3fefd88da3d12526, 0x3fefd37914220b84, 0xbfb917a6bc29b42c, 0xbfbaa7b724495c03
    .quad 0x3fb917a6bc29b42c, 0x3f7921f0fe670071, 0x3fefd88da3d12526, 0x3fefffd8858e8a92
    .quad 0x3fe8bc806b151741, 0x3fe7d7836cc33db2, 0x3fe44cf325091dd6, 0x3fe5581038975137
    .quad 0xbfe44cf325091dd6, 0xbfe79400574f55e5, 0x3fe8bc806b151741, 0x3fe5a28d2a5d7250
    .quad 0x3fee9f4156c62dda, 0x3fee7227db6a9744, 0x3fd294062ed59f06, 0x3fd3b3cefa0414b7
    .quad 0xbfd294062ed59f06, 0xbfd993716141bdff, 0x3fee9f4156c62dda, 0x3fed556f52e93eb1
    .quad 0x3fde2b5d3806f63b, 0x3fda4b4127dea1e5, 0x3fec38b2f180bdb1, 0x3fed2cb220e0ef9f
    .quad 0xbfec38b2f180bdb1, 0xbfee529f04729ffc, 0x3fde2b5d3806f63b, 0x3fd472b8a5571054
    .quad 0x3fefce15fd6da67b, 0x3fefc8646cfeb721, 0xbfbc3785c79ec2d5, 0xbfbdc70ecbae9fc9
    .quad 0xbfb5f6d00a9aa419, 0xbfc6a81304f64ab2, 0x3fefe1cafcbd5b09, 0x3fef7ea629e63d6e
    .quad 0x3fe6e74454eaa8af, 0x3fe5ec3495837074, 0x3fe6591925f0783d, 0x3fe74f948da8d28d
    .quad 0xbfea63091b02fae2, 0xbfecabc169a0b900, 0x3fe21a799933eb59, 0x3fdc6c7f4997000b
    .quad 0x3fee426a4b2bc17e, 0x3fee100cca2980ac, 0x3fd4d1e24278e76a, 0x3fd5ee27379ea693
    .quad 0xbfe01cfc874c3eb7, 0xbfe338400d0c8e57, 0x3feba5aa673590d2, 0x3fe995cf2ed80d22
    .quad 0x3fd64c7ddd3f27c6, 0x3fd233bbabc3bb71, 0x3fedfeae622dbe2b, 0x3feeadb2e8e7a88e
    .quad 0xbfef97f924c9099b, 0xbfefffd8858e8a92, 0x3fc45576b1293e5a, 0xbf7921f0fe670071
    .quad 0x3fefc26470e19fd3, 0x3fefbc1617e44186, 0xbfbf564e56a9730e, 0xbfc072a047ba831d
    .quad 0xbfd111d262b1f677, 0xbfd6aa9d7dc77e17, 0x3feed740e7684963, 0x3feded05f7de47da
    .quad 0x3fe4e6cabbe3e5e9, 0x3fe3d78238c58344, 0x3fe83b0e0bff976e, 0x3fe91b166fd49da2
    .quad 0xbfee6288ec48e112, 0xbfef7ea629e63d6e, 0x3fd4135c94176601, 0x3fc6a81304f64ab2
    .quad 0x3feddb13b6ccc23c, 0x3feda383a9668988, 0x3fd7088530fa459f, 0x3fd820e3b04eaac4
    .quad 0xbfe610b7551d2cdf, 0xbfe89c7e9a4dd4aa, 0x3fe72d0837efff96, 0x3fe473b51b987347
    .quad 0x3fcc0b826a7e4f63, 0x3fc38edbb0cd8d14, 0x3fef38f3ac64e589, 0x3fef9fce55adb2c8
    .quad 0xbfef8764fa714ba9, 0xbfee31eae870ce25, 0xbfc5e214448b3fc6, 0xbfd530d880af3c24
    .quad 0x3fefb5797195d741, 0x3fefae8e8e46cfbb, 0xbfc139f0cedaf577, 0xbfc20116d4ec7bcf
    .quad 0xbfdc1249d8011ee7, 0xbfe09e907417c5e1, 0x3fecc1f0f3fcfc5c, 0x3feb5889fe921405
    .quad 0x3fe2bedb25faf3ea, 0x3fe19d5a09f2b9b8, 0x3fe9ef43ef29af94, 0x3feab7325916c0d4
    .quad 0xbfeffa72effef75d, 0xbfefd37914220b84, 0x3fa2d865759455cd, 0xbfbaa7b724495c03
    .quad 0x3fed696173c9e68b, 0x3fed2cb220e0ef9f, 0x3fd9372a63bc93d7, 0x3fda4b4127dea1e5
    .quad 0xbfead2bc9e21d511, 0xbfecabc169a0b900, 0x3fe1734d63dedb49, 0x3fdc6c7f4997000b
    .quad 0x3fb5f6d00a9aa419, 0x3f92d936bbe30efd, 0x3fefe1cafcbd5b09, 0x3feffe9cb44b51a1
    .quad 0xbfec08c426725549, 0xbfe91b166fd49da2, 0xbfdedc1952ef78d6, 0xbfe3d78238c58344
    .quad 0x3fefa7557f08a517, 0x3fef9fce55adb2c8, 0xbfc2c8106e8e613a, 0xbfc38edbb0cd8d14
    .quad 0xbfe30ff7fce17035, 0xbfe5581038975137, 0x3fe9b3e047f38741, 0x3fe7d7836cc33db2
    .quad 0x3fe073879922ffee, 0x3fde83e0eaf85114, 0x3feb728345196e3e, 0x3fec20de3fa971b0
    .quad 0xbfef0a7efb9230d7, 0xbfeda383a9668988, 0xbfcf19f97b215f1b, 0xbfd820e3b04eaac4
    .quad 0x3feced7af43cc773, 0x3fecabc169a0b900, 0x3fdb5d1009e15cc0, 0x3fdc6c7f4997000b
    .quad 0xbfee212104f686e5, 0xbfef2dc9c9089a9d, 0x3fd58f9a75ab1fdd, 0x3fcccf8cb312b286
    .quad 0xbfa91f65f10dd814, 0xbfbdc70ecbae9fc9, 0x3feff621e3796d7e, 0x3fefc8646cfeb721
    .quad 0xbfe57d69348ceca0, 0xbfe14915af336ceb, 0xbfe7b5df226aafaf, 0xbfeaee04b43c1474
    .quad 0x3fef97f924c9099b, 0x3fef8fd5ffae41db, 0xbfc45576b1293e5a, 0xbfc51bdf8597c5f2
    .quad 0xbfe771e75f037261, 0xbfe958efe48e6dd7, 0x3fe5c77bbe65018c, 0x3fe3884185dfeb22
    .quad 0x3fdc1249d8011ee7, 0x3fd993716141bdff, 0x3fecc1f0f3fcfc5c, 0x3fed556f52e93eb1
    .quad 0xbfeba5aa673590d2, 0xbfe91b166fd49da2, 0xbfe01cfc874c3eb7, 0xbfe3d78238c58344
    .quad 0x3fec678b3488739b, 0x3fec20de3fa971b0, 0x3fdd79775b86e389, 0x3fde83e0eaf85114
    .quad 0xbfefce15fd6da67b, 0xbfefffd8858e8a92, 0x3fbc3785c79ec2d5, 0xbf7921f0fe670071
    .quad 0xbfc76dd9de50bf31, 0xbfcfdcdc1adfedf9, 0x3fef7599a3a12077, 0x3feefe220c0b95ec
    .quad 0xbfd9372a63bc93d7, 0xbfce56ca1e101a1b, 0xbfed696173c9e68b, 0xbfef168f53f7205d
    .quad 0x3fef8764fa714ba9, 0x3fef7ea629e63d6e, 0xbfc5e214448b3fc6, 0xbfc6a81304f64ab2
    .quad 0xbfeb090a58150200, 0xbfec7e8e52233cf3, 0x3fe11eb3541b4b23, 0x3fdd2016e8e9db5b
    .quad 0x3fd7088530fa459f, 0x3fd472b8a5571054, 0x3feddb13b6ccc23c, 0x3fee529f04729ffc
    .quad 0xbfe610b7551d2cdf, 0xbfe2960727629ca8, 0xbfe72d0837efff96, 0xbfea0c95eabaf937
    .quad 0x3febd7c0ac6f952a, 0x3feb8c38d27504e9, 0x3fdf8ba4dbf89aba, 0x3fe0485626ae221a
    .quad 0xbfefc26470e19fd3, 0xbfef168f53f7205d, 0xbfbf564e56a9730e, 0xbfce56ca1e101a1b
    .quad 0xbfd4135c94176601, 0xbfd820e3b04eaac4, 0x3fee6288ec48e112, 0x3feda383a9668988
    .quad 0xbfb2d52092ce19f6, 0x3fb787586a5d5b21, 0xbfefe9cdad01883a, 0xbfefdd539ff1f456
    .quad 0x3fef7599a3a12077, 0x3fef6c3f7df5bbb7, 0xbfc76dd9de50bf31, 0xbfc83366e89c64c6
    .quad 0xbfedb6526238a09b, 0xbfeeadb2e8e7a88e, 0x3fd7c3a9311dcce7, 0x3fd233bbabc3bb71
    .quad 0x3fd1d3443f4cdb3e, 0x3fce56ca1e101a1b, 0x3feebbd8c8df0b74, 0x3fef168f53f7205d
    .quad 0xbfdd79775b86e389, 0xbfd530d880af3c24, 0xbfec678b3488739b, 0xbfee31eae870ce25
    .quad 0x3feb3e4d3ef55712, 0x3feaee04b43c1474, 0x3fe0c9704d5d898f, 0x3fe14915af336ceb
    .quad 0xbfedfeae622dbe2b, 0xbfec7e8e52233cf3, 0xbfd64c7ddd3f27c6, 0xbfdd2016e8e9db5b
    .quad 0xbfdc1249d8011ee7, 0xbfdfe2f64be71210, 0x3fecc1f0f3fcfc5c, 0x3febbed7c49380ea
    .quad 0x3fd04fb80e37fdae, 0x3fda4b4127dea1e5, 0xbfeef178a3e473c2, 0xbfed2cb220e0ef9f
.Lwntt_fp_weights_256:
    .quad 0x3ff0000000000000, 0x3fefd88da3d12526, 0x0000000000000000, 0x3fb917a6bc29b42c
    .quad 0x3ff0000000000000, 0x3feff621e3796d7e, 0x0000000000000000, 0x3fa91f65f10dd814
    .quad 0x3ff0000000000000, 0x3fefa7557f08a517, 0x0000000000000000, 0x3fc2c8106e8e613a
    .quad 0x3ff0000000000000, 0x3feffd886084cd0d, 0x0000000000000000, 0x3f992155f7a3667e
    .quad 0x3ff0000000000000, 0x3fefc26470e19fd3, 0x0000000000000000, 0x3fbf564e56a9730e
    .quad 0x3ff0000000000000, 0x3fefe9cdad01883a, 0x0000000000000000, 0x3fb2d52092ce19f6
    .quad 0x3ff0000000000000, 0x3fef8764fa714ba9, 0x0000000000000000, 0x3fc5e214448b3fc6
    .quad 0x3fef6297cff75cb0, 0x3fee9f4156c62dda, 0x3fc8f8b83c69a60b, 0x3fd294062ed59f06
    .quad 0x3fefd88da3d12526, 0x3fefa7557f08a517, 0x3fb917a6bc29b42c, 0x3fc2c8106e8e613a
    .quad 0x3fee9f4156c62dda, 0x3feced7af43cc773, 0x3fd294062ed59f06, 0x3fdb5d1009e15cc0
    .quad 0x3feff621e3796d7e, 0x3fefe9cdad01883a, 0x3fa91f65f10dd814, 0x3fb2d52092ce19f6
    .quad 0x3fef0a7efb9230d7, 0x3feddb13b6ccc23c, 0x3fcf19f97b215f1b, 0x3fd7088530fa459f
    .quad 0x3fefa7557f08a517, 0x3fef38f3ac64e589, 0x3fc2c8106e8e613a, 0x3fcc0b826a7e4f63
    .quad 0x3fee212104f686e5, 0x3febd7c0ac6f952a, 0x3fd58f9a75ab1fdd, 0x3fdf8ba4dbf89aba
    .quad 0x3fed906bcf328d46, 0x3fec38b2f180bdb1, 0x3fd87de2a6aea963, 0x3fde2b5d3806f63b
    .quad 0x3fef6297cff75cb0, 0x3fef0a7efb9230d7, 0x3fc8f8b83c69a60b, 0x3fcf19f97b215f1b
    .quad 0x3fea9b66290ea1a3, 0x3fe7b5df226aafaf, 0x3fe1c73b39ae68c8, 0x3fe57d69348ceca0
    .quad 0x3fefd88da3d12526, 0x3fefc26470e19fd3, 0x3fb917a6bc29b42c, 0x3fbf564e56a9730e
    .quad 0x3fec38b2f180bdb1, 0x3fea29a7a0462782, 0x3fde2b5d3806f63b, 0x3fe26d054cdd12df
    .quad 0x3fee9f4156c62dda, 0x3feddb13b6ccc23c, 0x3fd294062ed59f06, 0x3fd7088530fa459f
    .quad 0x3fe8bc806b151741, 0x3fe4e6cabbe3e5e9, 0x3fe44cf325091dd6, 0x3fe83b0e0bff976e
    .quad 0x3fea9b66290ea1a3, 0x3fe8bc806b151741, 0x3fe1c73b39ae68c8, 0x3fe44cf325091dd6
    .quad 0x3fee9f4156c62dda, 0x3fee212104f686e5, 0x3fd294062ed59f06, 0x3fd58f9a75ab1fdd
    .quad 0x3fe44cf325091dd6, 0x3fe073879922ffee, 0x3fe8bc806b151741, 0x3feb728345196e3e
    .quad 0x3fefa7557f08a517, 0x3fef8764fa714ba9, 0x3fc2c8106e8e613a, 0x3fc5e214448b3fc6
    .quad 0x3fe7b5df226aafaf, 0x3fe4e6cabbe3e5e9, 0x3fe57d69348ceca0, 0x3fe83b0e0bff976e
    .quad 0x3feced7af43cc773, 0x3febd7c0ac6f952a, 0x3fdb5d1009e15cc0, 0x3fdf8ba4dbf89aba
    .quad 0x3fe073879922ffee, 0x3fd7088530fa459f, 0x3feb728345196e3e, 0x3feddb13b6ccc23c
    .quad 0x3fe6a09e667f3bcd, 0x3fe44cf325091dd6, 0x3fe6a09e667f3bcd, 0x3fe8bc806b151741
    .quad 0x3fed906bcf328d46, 0x3feced7af43cc773, 0x3fd87de2a6aea963, 0x3fdb5d1009e15cc0
    .quad 0x3fd87de2a6aea963, 0x3fcf19f97b215f1b, 0x3fed906bcf328d46, 0x3fef0a7efb9230d7
    .quad 0x3fef6297cff75cb0, 0x3fef38f3ac64e589, 0x3fc8f8b83c69a60b, 0x3fcc0b826a7e4f63
    .quad 0x3fe1c73b39ae68c8, 0x3fdcc66e9931c45e, 0x3fea9b66290ea1a3, 0x3fec954b213411f5
    .quad 0x3fea9b66290ea1a3, 0x3fe93a22499263fb, 0x3fe1c73b39ae68c8, 0x3fe3affa292050b9
    .quad 0x3fc8f8b83c69a60b, 0x3f992155f7a3667e, 0x3fef6297cff75cb0, 0x3feffd886084cd0d
    .quad 0x3fe1c73b39ae68c8, 0x3fde2b5d3806f63b, 0x3fea9b66290ea1a3, 0x3fec38b2f180bdb1
    .quad 0x3fec38b2f180bdb1, 0x3feb728345196e3e, 0x3fde2b5d3806f63b, 0x3fe073879922ffee
    .quad 0x3fb917a6bc29b42c, 0xbfa91f65f10dd814, 0x3fefd88da3d12526, 0x3feff621e3796d7e
    .quad 0x3fef0a7efb9230d7, 0x3feed740e7684963, 0x3fcf19f97b215f1b, 0x3fd111d262b1f677
    .quad 0x3fd58f9a75ab1fdd, 0x3fcc0b826a7e4f63, 0x3fee212104f686e5, 0x3fef38f3ac64e589
    .quad 0x3fe7b5df226aafaf, 0x3fe610b7551d2cdf, 0x3fe57d69348ceca0, 0x3fe72d0837efff96
    .quad 0xbfc2c8106e8e613a, 0xbfd4135c94176601, 0x3fefa7557f08a517, 0x3fee6288ec48e112
    .quad 0x3fd87de2a6aea963, 0x3fd294062ed59f06, 0x3fed906bcf328d46, 0x3fee9f4156c62dda
    .quad 0x3fea9b66290ea1a3, 0x3fe9b3e047f38741, 0x3fe1c73b39ae68c8, 0x3fe30ff7fce17035
    .quad 0xbfc8f8b83c69a60b, 0xbfd58f9a75ab1fdd, 0x3fef6297cff75cb0, 0x3fee212104f686e5
    .quad 0x3fee9f4156c62dda, 0x3fee6288ec48e112, 0x3fd294062ed59f06, 0x3fd4135c94176601
    .quad 0x3fb917a6bc29b42c, 0xbf992155f7a3667e, 0x3fefd88da3d12526, 0x3feffd886084cd0d
    .quad 0x3fe44cf325091dd6, 0x3fe26d054cdd12df, 0x3fe8bc806b151741, 0x3fea29a7a0462782
    .quad 0xbfde2b5d3806f63b, 0xbfe3affa292050b9, 0x3fec38b2f180bdb1, 0x3fe93a22499263fb
    .quad 0x3fc8f8b83c69a60b, 0x3fb917a6bc29b42c, 0x3fef6297cff75cb0, 0x3fefd88da3d12526
    .quad 0x3fe8bc806b151741, 0x3fe7b5df226aafaf, 0x3fe44cf325091dd6, 0x3fe57d69348ceca0
    .quad 0xbfde2b5d3806f63b, 0xbfe30ff7fce17035, 0x3fec38b2f180bdb1, 0x3fe9b3e047f38741
    .quad 0x3fee212104f686e5, 0x3feddb13b6ccc23c, 0x3fd58f9a75ab1fdd, 0x3fd7088530fa459f
    .quad 0xbfc2c8106e8e613a, 0xbfd111d262b1f677, 0x3fefa7557f08a517, 0x3feed740e7684963
    .quad 0x3fe073879922ffee, 0x3fdcc66e9931c45e, 0x3feb728345196e3e, 0x3fec954b213411f5
    .quad 0xbfe7b5df226aafaf, 0xbfeb090a58150200, 0x3fe57d69348ceca0, 0x3fe11eb3541b4b23
    .quad 0x8000000000000000, 0xbfb917a6bc29b42c, 0x3ff0000000000000, 0x3fefd88da3d12526
    .quad 0x3fe6a09e667f3bcd, 0x3fe57d69348ceca0, 0x3fe6a09e667f3bcd, 0x3fe7b5df226aafaf
    .quad 0xbfe6a09e667f3bcd, 0xbfe9b3e047f38741, 0x3fe6a09e667f3bcd, 0x3fe30ff7fce17035
    .quad 0x3fed906bcf328d46, 0x3fed4134d14dc93a, 0x3fd87de2a6aea963, 0x3fd9ef7943a8ed8a
    .quad 0xbfd87de2a6aea963, 0xbfdf8ba4dbf89aba, 0x3fed906bcf328d46, 0x3febd7c0ac6f952a
    .quad 0x3fd87de2a6aea963, 0x3fd4135c94176601, 0x3fed906bcf328d46, 0x3fee6288ec48e112
    .quad 0xbfed906bcf328d46, 0xbfef38f3ac64e589, 0x3fd87de2a6aea963, 0x3fcc0b826a7e4f63
    .quad 0xbfc8f8b83c69a60b, 0xbfd294062ed59f06, 0x3fef6297cff75cb0, 0x3fee9f4156c62dda
    .quad 0x3fe44cf325091dd6, 0x3fe30ff7fce17035, 0x3fe8bc806b151741, 0x3fe9b3e047f38741
    .quad 0xbfec38b2f180bdb1, 0xbfee212104f686e5, 0x3fde2b5d3806f63b, 0x3fd58f9a75ab1fdd
    .quad 0x3feced7af43cc773, 0x3fec954b213411f5, 0x3fdb5d1009e15cc0, 0x3fdcc66e9931c45e
    .quad 0xbfe30ff7fce17035, 0xbfe610b7551d2cdf, 0x3fe9b3e047f38741, 0x3fe72d0837efff96
    .quad 0x3fcf19f97b215f1b, 0x3fc5e214448b3fc6, 0x3fef0a7efb9230d7, 0x3fef8764fa714ba9
    .quad 0xbfeff621e3796d7e, 0xbfefc26470e19fd3, 0x3fa91f65f10dd814, 0xbfbf564e56a9730e
    .quad 0xbfd87de2a6aea963, 0xbfde2b5d3806f63b, 0x3fed906bcf328d46, 0x3fec38b2f180bdb1
    .quad 0x3fe1c73b39ae68c8, 0x3fe073879922ffee, 0x3fea9b66290ea1a3, 0x3feb728345196e3e
    .quad 0xbfef6297cff75cb0, 0xbfeff621e3796d7e, 0x3fc8f8b83c69a60b, 0x3fa91f65f10dd814
    .quad 0x3fec38b2f180bdb1, 0x3febd7c0ac6f952a, 0x3fde2b5d3806f63b, 0x3fdf8ba4dbf89aba
    .quad 0xbfe8bc806b151741, 0xbfeb090a58150200, 0x3fe44cf325091dd6, 0x3fe11eb3541b4b23
    .quad 0x3fb917a6bc29b42c, 0x3f992155f7a3667e, 0x3fefd88da3d12526, 0x3feffd886084cd0d
    .quad 0xbfee9f4156c62dda, 0xbfec954b213411f5, 0xbfd294062ed59f06, 0xbfdcc66e9931c45e
    .quad 0xbfe1c73b39ae68c8, 0xbfe44cf325091dd6, 0x3fea9b66290ea1a3, 0x3fe8bc806b151741
    .quad 0x3fde2b5d3806f63b, 0x3fdb5d1009e15cc0, 0x3fec38b2f180bdb1, 0x3feced7af43cc773
    .quad 0xbfefd88da3d12526, 0xbfef0a7efb9230d7, 0xbfb917a6bc29b42c, 0xbfcf19f97b215f1b
    .quad 0x3feb728345196e3e, 0x3feb090a58150200, 0x3fe073879922ffee, 0x3fe11eb3541b4b23
    .quad 0xbfeced7af43cc773, 0xbfee6288ec48e112, 0x3fdb5d1009e15cc0, 0x3fd4135c94176601
    .quad 0xbfa91f65f10dd814, 0xbfbf564e56a9730e, 0x3feff621e3796d7e, 0x3fefc26470e19fd3
    .quad 0xbfe9b3e047f38741, 0xbfe610b7551d2cdf, 0xbfe30ff7fce17035, 0xbfe72d0837efff96
    .quad 0xbfe6a09e667f3bcd, 0xbfe8bc806b151741, 0x3fe6a09e667f3bcd, 0x3fe44cf325091dd6
    .quad 0x3fd87de2a6aea963, 0x3fd58f9a75ab1fdd, 0x3fed906bcf328d46, 0x3fee212104f686e5
    .quad 0xbfed906bcf328d46, 0xbfeb728345196e3e, 0xbfd87de2a6aea963, 0xbfe073879922ffee
    .quad 0x3fea9b66290ea1a3, 0x3fea29a7a0462782, 0x3fe1c73b39ae68c8, 0x3fe26d054cdd12df
    .quad 0xbfef6297cff75cb0, 0xbfefe9cdad01883a, 0x3fc8f8b83c69a60b, 0x3fb2d52092ce19f6
    .quad 0xbfc8f8b83c69a60b, 0xbfd111d262b1f677, 0x3fef6297cff75cb0, 0x3feed740e7684963
    .quad 0xbfe1c73b39ae68c8, 0xbfd9ef7943a8ed8a, 0xbfea9b66290ea1a3, 0xbfed4134d14dc93a
    .quad 0xbfea9b66290ea1a3, 0xbfec38b2f180bdb1, 0x3fe1c73b39ae68c8, 0x3fde2b5d3806f63b
    .quad 0x3fd294062ed59f06, 0x3fcf19f97b215f1b, 0x3fee9f4156c62dda, 0x3fef0a7efb9230d7
    .quad 0xbfe8bc806b151741, 0xbfe57d69348ceca0, 0xbfe44cf325091dd6, 0xbfe7b5df226aafaf
    .quad 0x3fe9b3e047f38741, 0x3fe93a22499263fb, 0x3fe30ff7fce17035, 0x3fe3affa292050b9
    .quad 0xbfeff621e3796d7e, 0xbfef8764fa714ba9, 0xbfa91f65f10dd814, 0xbfc5e214448b3fc6
    .quad 0xbfd58f9a75ab1fdd, 0xbfd9ef7943a8ed8a, 0x3fee212104f686e5, 0x3fed4134d14dc93a
    .quad 0xbfcf19f97b215f1b, 0xbfb2d52092ce19f6, 0xbfef0a7efb9230d7, 0xbfefe9cdad01883a
    .quad 0xbfed906bcf328d46, 0xbfee9f4156c62dda, 0x3fd87de2a6aea963, 0x3fd294062ed59f06
    .quad 0x3fc8f8b83c69a60b, 0x3fc2c8106e8e613a, 0x3fef6297cff75cb0, 0x3fefa7557f08a517
    .quad 0xbfe1c73b39ae68c8, 0xbfdb5d1009e15cc0, 0xbfea9b66290ea1a3, 0xbfeced7af43cc773
    .quad 0x3fe8bc806b151741, 0x3fe83b0e0bff976e, 0x3fe44cf325091dd6, 0x3fe4e6cabbe3e5e9
    .quad 0xbfee9f4156c62dda, 0xbfed4134d14dc93a, 0xbfd294062ed59f06, 0xbfd9ef7943a8ed8a
    .quad 0xbfde2b5d3806f63b, 0xbfe11eb3541b4b23, 0x3fec38b2f180bdb1, 0x3feb090a58150200
    .quad 0x3fb917a6bc29b42c, 0x3fd111d262b1f677, 0xbfefd88da3d12526, 0xbfeed740e7684963
    .quad 0xbfef6297cff75cb0, 0xbfefd88da3d12526, 0x3fc8f8b83c69a60b, 0x3fb917a6bc29b42c
    .quad 0x3fb917a6bc29b42c, 0x3fa91f65f10dd814, 0x3fefd88da3d12526, 0x3feff621e3796d7e
    .quad 0xbfd294062ed59f06, 0xbfc2c8106e8e613a, 0xbfee9f4156c62dda, 0xbfefa7557f08a517
    .quad 0x3fe7b5df226aafaf, 0x3fe72d0837efff96, 0x3fe57d69348ceca0, 0x3fe610b7551d2cdf
    .quad 0xbfeb728345196e3e, 0xbfe93a22499263fb, 0xbfe073879922ffee, 0xbfe3affa292050b9
    .quad 0xbfe30ff7fce17035, 0xbfe4e6cabbe3e5e9, 0x3fe9b3e047f38741, 0x3fe83b0e0bff976e
    .quad 0x3fdb5d1009e15cc0, 0x3fe26d054cdd12df, 0xbfeced7af43cc773, 0xbfea29a7a0462782
.Lwntt_fp_weights_32:
    .quad 0x3ff0000000000000, 0x3fef6297cff75cb0, 0x0000000000000000, 0x3fc8f8b83c69a60b
    .quad 0x3ff0000000000000, 0x3fed906bcf328d46, 0x0000000000000000, 0x3fd87de2a6aea963
    .quad 0x3ff0000000000000, 0x3fea9b66290ea1a3, 0x0000000000000000, 0x3fe1c73b39ae68c8
    .quad 0x3fed906bcf328d46, 0x3fea9b66290ea1a3, 0x3fd87de2a6aea963, 0x3fe1c73b39ae68c8
    .quad 0x3fe6a09e667f3bcd, 0x3fd87de2a6aea963, 0x3fe6a09e667f3bcd, 0x3fed906bcf328d46
    .quad 0x3fd87de2a6aea963, 0xbfc8f8b83c69a60b, 0x3fed906bcf328d46, 0x3fef6297cff75cb0
    .quad 0x3fe6a09e667f3bcd, 0x3fe1c73b39ae68c8, 0x3fe6a09e667f3bcd, 0x3fea9b66290ea1a3
    .quad 0x8000000000000000, 0xbfd87de2a6aea963, 0x3ff0000000000000, 0x3fed906bcf328d46
    .quad 0xbfe6a09e667f3bcd, 0xbfef6297cff75cb0, 0x3fe6a09e667f3bcd, 0x3fc8f8b83c69a60b
    .quad 0x3fd87de2a6aea963, 0x3fc8f8b83c69a60b, 0x3fed906bcf328d46, 0x3fef6297cff75cb0
    .quad 0xbfe6a09e667f3bcd, 0xbfed906bcf328d46, 0x3fe6a09e667f3bcd, 0x3fd87de2a6aea963
    .quad 0xbfed906bcf328d46, 0xbfe1c73b39ae68c8, 0xbfd87de2a6aea963, 0xbfea9b66290ea1a3
.Lwntt_fp_weights_8:
    .quad 0x3ff0000000000000, 0x3fe6a09e667f3bcd, 0x0000000000000000, 0x3fe6a09e667f3bcd
    .quad 0x3ff0000000000000, 0x8000000000000000, 0x0000000000000000, 0x3ff0000000000000
    .quad 0x3ff0000000000000, 0xbfe6a09e667f3bcd, 0x0000000000000000, 0x3fe6a09e667f3bcd
.section .note.GNU-stack,"",%progbits
