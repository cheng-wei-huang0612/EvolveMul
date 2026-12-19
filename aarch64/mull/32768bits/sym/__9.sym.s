// @id: mull_32768bits__9
// @tags: ntt, neon, dif-dit, crt5
// @parent: mull_32768bits__8
// @note: Full limb digits with half-length transforms and direct five-prime recovery.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer fused-input ld2-input join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward quartic-axis quartic-scalar-point compact-points vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15
// @region-live-vectors: v23, v24, v25, v26, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// Digits: 512 unsigned radix-2^64; transform length: 1024.
// @wide-ntt-neon-pool: d8-d15
// Modulus 268369921; root 28242170; maximum spectrum 1379958858; largest point accumulator 8134116280536243728; inverse residue magnitude 594883246.
// Modulus 268361729; root 179478578; maximum spectrum 1325311445; largest point accumulator 7549588578940402012; inverse residue magnitude 581528723.
// Modulus 268271617; root 135968734; maximum spectrum 1406627777; largest point accumulator 8437186519631509024; inverse residue magnitude 740545919.
// Modulus 268238849; root 133442585; maximum spectrum 1330834435; largest point accumulator 7612296072703316912; inverse residue magnitude 737081067.
// Modulus 268189697; root 182596493; maximum spectrum 1431129122; largest point accumulator 8650948300348955760; inverse residue magnitude 590456344.

.text
.p2align 6
.global mul32768
.type mul32768, %function
mul32768:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    stp x19, x20, [sp, #-96]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    str x30, [sp, #80]
    sub sp, sp, #6, lsl #12
    add x3, sp, #0
    add x4, x3, #1, lsl #12
    mov x13, #0x40000000
    mov w15, #134217728
    add x4, sp, #5, lsl #12
    add x3, sp, #1, lsl #12
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants0
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_256
    mov x9, #128
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants0
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_256
    mov x9, #128
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f0_8
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists0
    mov x5, x3
    mov x8, x4
    mov x9, #64
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i0_8
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #6
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i0_16
    mov x9, #2
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i0_32
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i0_64
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i0_128
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i0_256
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #2, lsl #12
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants1
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_256
    mov x9, #128
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants1
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_256
    mov x9, #128
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f1_8
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists1
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i1_8
    mov x9, #32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i1_16
    mov x9, #16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i1_32
    mov x9, #8
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i1_64
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i1_128
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i1_256
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #3, lsl #12
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants2
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_256
    mov x9, #128
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants2
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_256
    mov x9, #128
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f2_8
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists2
    mov x5, x3
    mov x8, x4
    mov x9, #64
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i2_8
    mov x9, #5
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i2_16
    mov x9, #2
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i2_32
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i2_64
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i2_128
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i2_256
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #4, lsl #12
    adr x7, .Lwntt_constants3
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants3
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f3_256
    mov x9, #128
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants3
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f3_256
    mov x9, #128
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f3_128
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f3_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f3_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f3_16
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f3_8
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists3
    mov x5, x3
    mov x8, x4
    mov x9, #64
    adr x7, .Lwntt_bottom3
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2220
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #128
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i3_8
    mov x9, #5
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #5
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i3_16
    mov x9, #2
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i3_32
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i3_64
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i3_128
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i3_256
    mov x9, #1
    bl .Lwntt_inverse
    add x3, sp, #0
    adr x7, .Lwntt_constants4
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    ldr w14, [x7]
    adr x7, .Lwntt_constants4
    ldp q25, q24, [x7, #144]
    ldr q23, [x7, #176]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f4_256
    mov x9, #128
    bl .Lwntt_quartic_partition_a
    adr x7, .Lwntt_constants4
    ldp q25, q24, [x7, #96]
    ldr q23, [x7, #128]
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f4_256
    mov x9, #128
    bl .Lwntt_quartic_partition_b
    mov x5, x3
    mov x11, x4
    mov x6, #1024
    adr x7, .Lwntt_f4_128
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #512
    adr x7, .Lwntt_f4_64
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #256
    adr x7, .Lwntt_f4_32
    mov x9, #4
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #128
    adr x7, .Lwntt_f4_16
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x5, x3
    mov x11, x4
    mov x6, #64
    adr x7, .Lwntt_f4_8
    mov x9, #2
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_forward_twin
    adr x12, .Lwntt_quartic_twists4
    mov x5, x3
    mov x8, x4
    mov x9, #64
    adr x7, .Lwntt_bottom4
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #192
    bl .Lwntt_spectral_quartic_0000
    mov x9, #64
    bl .Lwntt_spectral_quartic_2200
    mov x9, #64
    bl .Lwntt_spectral_quartic_0000
    mov x5, x3
    mov x6, #64
    adr x7, .Lwntt_i4_8
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #15
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #6
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_i4_16
    mov x9, #2
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_i4_32
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse_reduced
    mov x7, x12
    mov x9, #1
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_i4_64
    mov x9, #4
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    adr x7, .Lwntt_i4_128
    mov x9, #2
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #2048
    adr x7, .Lwntt_i4_256
    mov x9, #1
    bl .Lwntt_inverse
    mov x4, x3
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    mov x3, #0
    add x8, x4, #1, lsl #12
    add x6, x4, #2, lsl #12
    add x10, x4, #3, lsl #12
    add x12, x4, #4, lsl #12
    mov x9, #4096
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_quartic_partition_a:
    add x8, x6, #2048
.Lwntt_quartic_partition_a_loop:

    // Project four adjacent limbs and fuse the first zero-padded DIF layer.
slothy_zone0_begin:
    ld2 {v<limbs_low_1>.4s, v<limbs_high_2>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    eor v<eor_3>.16b, v<limbs_low_1>.16b, v26.16b
    eor v<eor_4>.16b, v<limbs_high_2>.16b, v26.16b
    sqrdmulh v<sqrdmulh_5>.4s, v<eor_3>.4s, v31.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<eor_4>.4s, v24.4s
    add v<add_7>.4s, v<sqrdmulh_5>.4s, v<sqrdmulh_6>.4s
    mul v<mul_8>.4s, v<eor_3>.4s, v30.4s
    mla v<mul_8>.4s, v<eor_4>.4s, v25.4s
    mls v<mul_8>.4s, v<add_7>.4s, v28.4s
    add v<add_9>.4s, v<mul_8>.4s, v23.4s
    ldr d<input_10>, [x7] // @slothy:reads=[ntt_x7_0]
    str q<add_9>, [x6] // @slothy:writes=[ntt_x6_0]
    mul v<column_product_11>.4s, v<add_9>.4s, v<input_10>.s[0]
    sqrdmulh v<column_quotient_12>.4s, v<add_9>.4s, v<input_10>.s[1]
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    str q<column_product_11>, [x8] // @slothy:writes=[ntt_x8_0]
slothy_zone0_end:
    add x5, x5, #32
    add x6, x6, #16
    add x8, x8, #16
    add x7, x7, #8
    subs x9, x9, #1
    b.ne .Lwntt_quartic_partition_a_loop
    ret
.Lwntt_quartic_partition_b:
    add x8, x6, #2048
.Lwntt_quartic_partition_b_loop:

    // Project four adjacent limbs and fuse the first zero-padded DIF layer.
slothy_zone1_begin:
    ld2 {v<limbs_low_1>.4s, v<limbs_high_2>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    eor v<eor_3>.16b, v<limbs_high_2>.16b, v26.16b
    urshr v<low_quotient_4>.4s, v<limbs_low_1>.4s, #28
    sqrdmulh v<sqrdmulh_5>.4s, v<eor_3>.4s, v24.4s
    add v<add_6>.4s, v<low_quotient_4>.4s, v<sqrdmulh_5>.4s
    mla v<limbs_low_1>.4s, v<eor_3>.4s, v25.4s
    mls v<limbs_low_1>.4s, v<add_6>.4s, v28.4s
    add v<add_7>.4s, v<limbs_low_1>.4s, v23.4s
    ldr d<input_8>, [x7] // @slothy:reads=[ntt_x7_0]
    str q<add_7>, [x6] // @slothy:writes=[ntt_x6_0]
    mul v<column_product_9>.4s, v<add_7>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_10>.4s, v<add_7>.4s, v<input_8>.s[1]
    mls v<column_product_9>.4s, v<column_quotient_10>.4s, v28.4s
    str q<column_product_9>, [x8] // @slothy:writes=[ntt_x8_0]
slothy_zone1_end:
    add x5, x5, #32
    add x6, x6, #16
    add x8, x8, #16
    add x7, x7, #8
    subs x9, x9, #1
    b.ne .Lwntt_quartic_partition_b_loop
    ret
.Lwntt_forward_twin:
    mov x12, x7
.Lwntt_forward_twin_group:
    add x8, x5, x6
    mov x10, x6
    add x6, x11, x6
    mov x7, x12

    // Share the twiddles across A and B and reduce each leading unit product.
slothy_zone2_begin:
    ldp w<column_word_37>, w<column_word_38>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_39>, w<column_word_40>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_41>, w<column_word_42>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    add w<add_43>, w<column_word_39>, w<column_word_41>
    add v<add_4>.4s, v<input_2>.4s, v<input_3>.4s
    sub w<sub_44>, w<column_word_39>, w<column_word_41>
    smaddl x<rounded_product_45>, w<sub_44>, w<column_word_38>, x13
    sub v<sub_5>.4s, v<input_2>.4s, v<input_3>.4s
    mul w<mul_47>, w<sub_44>, w<column_word_37>
    srshr v<reduce_quotient_6>.4s, v<sub_5>.4s, #28
    asr x<quotient_46>, x<rounded_product_45>, #31
    mls v<sub_5>.4s, v<reduce_quotient_6>.4s, v28.4s
    msub w<msub_48>, w<quotient_46>, w14, w<mul_47>
    str q<add_4>, [x5] // @slothy:writes=[ntt_x5_0]
    add w<add_49>, w<column_word_40>, w<column_word_42>
    str q<sub_5>, [x8] // @slothy:writes=[ntt_x8_0]
    sub w<sub_50>, w<column_word_40>, w<column_word_42>
    smaddl x<rounded_product_51>, w<sub_50>, w<column_word_38>, x13
    ldr q<input_7>, [x11] // @slothy:reads=[ntt_x11_0]
    mul w<mul_53>, w<sub_50>, w<column_word_37>
    ldr q<input_8>, [x6] // @slothy:reads=[ntt_x6_0]
    asr x<quotient_52>, x<rounded_product_51>, #31
    add v<add_9>.4s, v<input_7>.4s, v<input_8>.4s
    msub w<msub_54>, w<quotient_52>, w14, w<mul_53>
    sub v<sub_10>.4s, v<input_7>.4s, v<input_8>.4s
    stp w<add_43>, w<add_49>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    srshr v<reduce_quotient_11>.4s, v<sub_10>.4s, #28
    stp w<msub_48>, w<msub_54>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    ldp w<column_word_55>, w<column_word_56>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    mls v<sub_10>.4s, v<reduce_quotient_11>.4s, v28.4s
    ldp w<column_word_57>, w<column_word_58>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    str q<add_9>, [x11] // @slothy:writes=[ntt_x11_0]
    add w<add_59>, w<column_word_55>, w<column_word_57>
    str q<sub_10>, [x6] // @slothy:writes=[ntt_x6_0]
    sub w<sub_60>, w<column_word_55>, w<column_word_57>
    ldr q<input_12>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    smaddl x<rounded_product_61>, w<sub_60>, w<column_word_38>, x13
    ldr q<input_13>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    mul w<mul_63>, w<sub_60>, w<column_word_37>
    asr x<quotient_62>, x<rounded_product_61>, #31
    add v<add_14>.4s, v<input_12>.4s, v<input_13>.4s
    msub w<msub_64>, w<quotient_62>, w14, w<mul_63>
    sub v<sub_15>.4s, v<input_12>.4s, v<input_13>.4s
    add w<add_65>, w<column_word_56>, w<column_word_58>
    mul v<column_product_16>.4s, v<sub_15>.4s, v<input_1>.s[2]
    sub w<sub_66>, w<column_word_56>, w<column_word_58>
    sqrdmulh v<column_quotient_17>.4s, v<sub_15>.4s, v<input_1>.s[3]
    smaddl x<rounded_product_67>, w<sub_66>, w<column_word_38>, x13
    mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s
    mul w<mul_69>, w<sub_66>, w<column_word_37>
    asr x<quotient_68>, x<rounded_product_67>, #31
    str q<add_14>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    msub w<msub_70>, w<quotient_68>, w14, w<mul_69>
    str q<column_product_16>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    stp w<add_59>, w<add_65>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    ldr q<input_18>, [x11, #16] // @slothy:reads=[ntt_x11_16]
    stp w<msub_64>, w<msub_70>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
    ldr q<input_19>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldp w<column_word_71>, w<column_word_72>, [x11, #48] // @slothy:reads=[ntt_x11_48,ntt_x11_52]
    add v<add_20>.4s, v<input_18>.4s, v<input_19>.4s
    ldp w<column_word_73>, w<column_word_74>, [x6, #48] // @slothy:reads=[ntt_x6_48,ntt_x6_52]
    add w<add_75>, w<column_word_71>, w<column_word_73>
    sub v<sub_21>.4s, v<input_18>.4s, v<input_19>.4s
    sub w<sub_76>, w<column_word_71>, w<column_word_73>
    mul v<column_product_22>.4s, v<sub_21>.4s, v<input_1>.s[2]
    smaddl x<rounded_product_77>, w<sub_76>, w<column_word_38>, x13
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<input_1>.s[3]
    mul w<mul_79>, w<sub_76>, w<column_word_37>
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    asr x<quotient_78>, x<rounded_product_77>, #31
    str q<add_20>, [x11, #16] // @slothy:writes=[ntt_x11_16]
    msub w<msub_80>, w<quotient_78>, w14, w<mul_79>
    add w<add_81>, w<column_word_72>, w<column_word_74>
    str q<column_product_22>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    sub w<sub_82>, w<column_word_72>, w<column_word_74>
    ldr q<input_24>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    smaddl x<rounded_product_83>, w<sub_82>, w<column_word_38>, x13
    ldr q<input_25>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    mul w<mul_85>, w<sub_82>, w<column_word_37>
    ldr q<input_26>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    asr x<quotient_84>, x<rounded_product_83>, #31
    add v<add_27>.4s, v<input_25>.4s, v<input_26>.4s
    msub w<msub_86>, w<quotient_84>, w14, w<mul_85>
    stp w<add_75>, w<add_81>, [x11, #48] // @slothy:writes=[ntt_x11_48,ntt_x11_52]
    sub v<sub_28>.4s, v<input_25>.4s, v<input_26>.4s
    stp w<msub_80>, w<msub_86>, [x6, #48] // @slothy:writes=[ntt_x6_48,ntt_x6_52]
    mul v<column_product_29>.4s, v<sub_28>.4s, v<input_24>.s[0]
    ldp w<column_word_87>, w<column_word_88>, [x11, #56] // @slothy:reads=[ntt_x11_56,ntt_x11_60]
    sqrdmulh v<column_quotient_30>.4s, v<sub_28>.4s, v<input_24>.s[1]
    ldp w<column_word_89>, w<column_word_90>, [x6, #56] // @slothy:reads=[ntt_x6_56,ntt_x6_60]
    mls v<column_product_29>.4s, v<column_quotient_30>.4s, v28.4s
    add w<add_91>, w<column_word_87>, w<column_word_89>
    str q<add_27>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    sub w<sub_92>, w<column_word_87>, w<column_word_89>
    smaddl x<rounded_product_93>, w<sub_92>, w<column_word_38>, x13
    str q<column_product_29>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    mul w<mul_95>, w<sub_92>, w<column_word_37>
    ldr q<input_31>, [x11, #32] // @slothy:reads=[ntt_x11_32]
    asr x<quotient_94>, x<rounded_product_93>, #31
    ldr q<input_32>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    msub w<msub_96>, w<quotient_94>, w14, w<mul_95>
    add v<add_33>.4s, v<input_31>.4s, v<input_32>.4s
    add w<add_97>, w<column_word_88>, w<column_word_90>
    sub v<sub_34>.4s, v<input_31>.4s, v<input_32>.4s
    sub w<sub_98>, w<column_word_88>, w<column_word_90>
    smaddl x<rounded_product_99>, w<sub_98>, w<column_word_38>, x13
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_24>.s[0]
    mul w<mul_101>, w<sub_98>, w<column_word_37>
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_24>.s[1]
    asr x<quotient_100>, x<rounded_product_99>, #31
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    msub w<msub_102>, w<quotient_100>, w14, w<mul_101>
    str q<add_33>, [x11, #32] // @slothy:writes=[ntt_x11_32]
    stp w<add_91>, w<add_97>, [x11, #56] // @slothy:writes=[ntt_x11_56,ntt_x11_60]
    str q<column_product_35>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    stp w<msub_96>, w<msub_102>, [x6, #56] // @slothy:writes=[ntt_x6_56,ntt_x6_60]
slothy_zone2_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_twin_next
.Lwntt_forward_twin_loop:

    // Advance the two mixed forward tiles through the same public group.
slothy_zone3_begin:
    ldp w<column_word_39>, w<column_word_40>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_41>, w<column_word_42>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_43>, w<column_word_44>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    add w<add_45>, w<column_word_41>, w<column_word_43>
    add v<add_4>.4s, v<input_2>.4s, v<input_3>.4s
    sub w<sub_46>, w<column_word_41>, w<column_word_43>
    sub v<sub_5>.4s, v<input_2>.4s, v<input_3>.4s
    smaddl x<rounded_product_47>, w<sub_46>, w<column_word_40>, x13
    mul v<column_product_6>.4s, v<sub_5>.4s, v<input_1>.s[0]
    mul w<mul_49>, w<sub_46>, w<column_word_39>
    asr x<quotient_48>, x<rounded_product_47>, #31
    sqrdmulh v<column_quotient_7>.4s, v<sub_5>.4s, v<input_1>.s[1]
    msub w<msub_50>, w<quotient_48>, w14, w<mul_49>
    mls v<column_product_6>.4s, v<column_quotient_7>.4s, v28.4s
    add w<add_51>, w<column_word_42>, w<column_word_44>
    str q<add_4>, [x5] // @slothy:writes=[ntt_x5_0]
    sub w<sub_52>, w<column_word_42>, w<column_word_44>
    str q<column_product_6>, [x8] // @slothy:writes=[ntt_x8_0]
    smaddl x<rounded_product_53>, w<sub_52>, w<column_word_40>, x13
    ldr q<input_8>, [x11] // @slothy:reads=[ntt_x11_0]
    mul w<mul_55>, w<sub_52>, w<column_word_39>
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    asr x<quotient_54>, x<rounded_product_53>, #31
    msub w<msub_56>, w<quotient_54>, w14, w<mul_55>
    add v<add_10>.4s, v<input_8>.4s, v<input_9>.4s
    stp w<add_45>, w<add_51>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    sub v<sub_11>.4s, v<input_8>.4s, v<input_9>.4s
    stp w<msub_50>, w<msub_56>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    mul v<column_product_12>.4s, v<sub_11>.4s, v<input_1>.s[0]
    ldp w<column_word_57>, w<column_word_58>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    sqrdmulh v<column_quotient_13>.4s, v<sub_11>.4s, v<input_1>.s[1]
    ldp w<column_word_59>, w<column_word_60>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    add w<add_61>, w<column_word_57>, w<column_word_59>
    str q<add_10>, [x11] // @slothy:writes=[ntt_x11_0]
    sub w<sub_62>, w<column_word_57>, w<column_word_59>
    smaddl x<rounded_product_63>, w<sub_62>, w<column_word_40>, x13
    str q<column_product_12>, [x6] // @slothy:writes=[ntt_x6_0]
    mul w<mul_65>, w<sub_62>, w<column_word_39>
    ldr q<input_14>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    asr x<quotient_64>, x<rounded_product_63>, #31
    ldr q<input_15>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    msub w<msub_66>, w<quotient_64>, w14, w<mul_65>
    add v<add_16>.4s, v<input_14>.4s, v<input_15>.4s
    add w<add_67>, w<column_word_58>, w<column_word_60>
    sub v<sub_17>.4s, v<input_14>.4s, v<input_15>.4s
    sub w<sub_68>, w<column_word_58>, w<column_word_60>
    mul v<column_product_18>.4s, v<sub_17>.4s, v<input_1>.s[2]
    smaddl x<rounded_product_69>, w<sub_68>, w<column_word_40>, x13
    mul w<mul_71>, w<sub_68>, w<column_word_39>
    sqrdmulh v<column_quotient_19>.4s, v<sub_17>.4s, v<input_1>.s[3]
    asr x<quotient_70>, x<rounded_product_69>, #31
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    msub w<msub_72>, w<quotient_70>, w14, w<mul_71>
    str q<add_16>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    stp w<add_61>, w<add_67>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    str q<column_product_18>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    stp w<msub_66>, w<msub_72>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
    ldr q<input_20>, [x11, #16] // @slothy:reads=[ntt_x11_16]
    ldp w<column_word_73>, w<column_word_74>, [x11, #48] // @slothy:reads=[ntt_x11_48,ntt_x11_52]
    ldr q<input_21>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldp w<column_word_75>, w<column_word_76>, [x6, #48] // @slothy:reads=[ntt_x6_48,ntt_x6_52]
    add v<add_22>.4s, v<input_20>.4s, v<input_21>.4s
    add w<add_77>, w<column_word_73>, w<column_word_75>
    sub w<sub_78>, w<column_word_73>, w<column_word_75>
    sub v<sub_23>.4s, v<input_20>.4s, v<input_21>.4s
    smaddl x<rounded_product_79>, w<sub_78>, w<column_word_40>, x13
    mul v<column_product_24>.4s, v<sub_23>.4s, v<input_1>.s[2]
    mul w<mul_81>, w<sub_78>, w<column_word_39>
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<input_1>.s[3]
    asr x<quotient_80>, x<rounded_product_79>, #31
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    msub w<msub_82>, w<quotient_80>, w14, w<mul_81>
    str q<add_22>, [x11, #16] // @slothy:writes=[ntt_x11_16]
    add w<add_83>, w<column_word_74>, w<column_word_76>
    str q<column_product_24>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    sub w<sub_84>, w<column_word_74>, w<column_word_76>
    smaddl x<rounded_product_85>, w<sub_84>, w<column_word_40>, x13
    ldr q<input_26>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    mul w<mul_87>, w<sub_84>, w<column_word_39>
    ldr q<input_27>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    asr x<quotient_86>, x<rounded_product_85>, #31
    ldr q<input_28>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    msub w<msub_88>, w<quotient_86>, w14, w<mul_87>
    add v<add_29>.4s, v<input_27>.4s, v<input_28>.4s
    stp w<add_77>, w<add_83>, [x11, #48] // @slothy:writes=[ntt_x11_48,ntt_x11_52]
    sub v<sub_30>.4s, v<input_27>.4s, v<input_28>.4s
    stp w<msub_82>, w<msub_88>, [x6, #48] // @slothy:writes=[ntt_x6_48,ntt_x6_52]
    mul v<column_product_31>.4s, v<sub_30>.4s, v<input_26>.s[0]
    ldp w<column_word_89>, w<column_word_90>, [x11, #56] // @slothy:reads=[ntt_x11_56,ntt_x11_60]
    ldp w<column_word_91>, w<column_word_92>, [x6, #56] // @slothy:reads=[ntt_x6_56,ntt_x6_60]
    sqrdmulh v<column_quotient_32>.4s, v<sub_30>.4s, v<input_26>.s[1]
    add w<add_93>, w<column_word_89>, w<column_word_91>
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    sub w<sub_94>, w<column_word_89>, w<column_word_91>
    str q<add_29>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    smaddl x<rounded_product_95>, w<sub_94>, w<column_word_40>, x13
    str q<column_product_31>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    mul w<mul_97>, w<sub_94>, w<column_word_39>
    ldr q<input_33>, [x11, #32] // @slothy:reads=[ntt_x11_32]
    asr x<quotient_96>, x<rounded_product_95>, #31
    ldr q<input_34>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    msub w<msub_98>, w<quotient_96>, w14, w<mul_97>
    add w<add_99>, w<column_word_90>, w<column_word_92>
    add v<add_35>.4s, v<input_33>.4s, v<input_34>.4s
    sub w<sub_100>, w<column_word_90>, w<column_word_92>
    sub v<sub_36>.4s, v<input_33>.4s, v<input_34>.4s
    smaddl x<rounded_product_101>, w<sub_100>, w<column_word_40>, x13
    mul v<column_product_37>.4s, v<sub_36>.4s, v<input_26>.s[0]
    mul w<mul_103>, w<sub_100>, w<column_word_39>
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v<input_26>.s[1]
    asr x<quotient_102>, x<rounded_product_101>, #31
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    msub w<msub_104>, w<quotient_102>, w14, w<mul_103>
    str q<add_35>, [x11, #32] // @slothy:writes=[ntt_x11_32]
    stp w<add_93>, w<add_99>, [x11, #56] // @slothy:writes=[ntt_x11_56,ntt_x11_60]
    str q<column_product_37>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    stp w<msub_98>, w<msub_104>, [x6, #56] // @slothy:writes=[ntt_x6_56,ntt_x6_60]
slothy_zone3_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_twin_loop
.Lwntt_forward_twin_next:
    mov x5, x8
    sub x10, x6, x11
    mov x11, x6
    mov x6, x10
    subs x9, x9, #1
    b.ne .Lwntt_forward_twin_group
    ret
.Lwntt_forward_twin_reduced:
    mov x12, x7
.Lwntt_forward_twin_reduced_group:
    add x8, x5, x6
    mov x10, x6
    add x6, x11, x6
    mov x7, x12

    // Share the twiddles across A and B and reduce each leading unit product.
slothy_zone4_begin:
    ldp w<column_word_43>, w<column_word_44>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_45>, w<column_word_46>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_47>, w<column_word_48>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    add w<add_49>, w<column_word_45>, w<column_word_47>
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    sub w<sub_50>, w<column_word_45>, w<column_word_47>
    add v<add_4>.4s, v<input_2>.4s, v<input_3>.4s
    smaddl x<rounded_product_51>, w<sub_50>, w<column_word_44>, x13
    sub v<sub_5>.4s, v<input_2>.4s, v<input_3>.4s
    mul w<mul_53>, w<sub_50>, w<column_word_43>
    asr x<quotient_52>, x<rounded_product_51>, #31
    srshr v<reduce_quotient_6>.4s, v<sub_5>.4s, #28
    msub w<msub_54>, w<quotient_52>, w14, w<mul_53>
    mls v<sub_5>.4s, v<reduce_quotient_6>.4s, v28.4s
    add w<add_55>, w<add_49>, w15
    srshr v<reduce_quotient_7>.4s, v<add_4>.4s, #28
    asr w<asr_56>, w<add_55>, #28
    msub w<msub_57>, w<asr_56>, w14, w<add_49>
    mls v<add_4>.4s, v<reduce_quotient_7>.4s, v28.4s
    add w<add_58>, w<column_word_46>, w<column_word_48>
    str q<add_4>, [x5] // @slothy:writes=[ntt_x5_0]
    sub w<sub_59>, w<column_word_46>, w<column_word_48>
    str q<sub_5>, [x8] // @slothy:writes=[ntt_x8_0]
    smaddl x<rounded_product_60>, w<sub_59>, w<column_word_44>, x13
    mul w<mul_62>, w<sub_59>, w<column_word_43>
    ldr q<input_8>, [x11] // @slothy:reads=[ntt_x11_0]
    asr x<quotient_61>, x<rounded_product_60>, #31
    ldr q<input_9>, [x6] // @slothy:reads=[ntt_x6_0]
    msub w<msub_63>, w<quotient_61>, w14, w<mul_62>
    add v<add_10>.4s, v<input_8>.4s, v<input_9>.4s
    add w<add_64>, w<add_58>, w15
    asr w<asr_65>, w<add_64>, #28
    sub v<sub_11>.4s, v<input_8>.4s, v<input_9>.4s
    msub w<msub_66>, w<asr_65>, w14, w<add_58>
    srshr v<reduce_quotient_12>.4s, v<sub_11>.4s, #28
    stp w<msub_57>, w<msub_66>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    mls v<sub_11>.4s, v<reduce_quotient_12>.4s, v28.4s
    stp w<msub_54>, w<msub_63>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    ldp w<column_word_67>, w<column_word_68>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    srshr v<reduce_quotient_13>.4s, v<add_10>.4s, #28
    ldp w<column_word_69>, w<column_word_70>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    mls v<add_10>.4s, v<reduce_quotient_13>.4s, v28.4s
    add w<add_71>, w<column_word_67>, w<column_word_69>
    str q<add_10>, [x11] // @slothy:writes=[ntt_x11_0]
    sub w<sub_72>, w<column_word_67>, w<column_word_69>
    smaddl x<rounded_product_73>, w<sub_72>, w<column_word_44>, x13
    str q<sub_11>, [x6] // @slothy:writes=[ntt_x6_0]
    mul w<mul_75>, w<sub_72>, w<column_word_43>
    ldr q<input_14>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    asr x<quotient_74>, x<rounded_product_73>, #31
    msub w<msub_76>, w<quotient_74>, w14, w<mul_75>
    ldr q<input_15>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    add w<add_77>, w<add_71>, w15
    add v<add_16>.4s, v<input_14>.4s, v<input_15>.4s
    asr w<asr_78>, w<add_77>, #28
    sub v<sub_17>.4s, v<input_14>.4s, v<input_15>.4s
    msub w<msub_79>, w<asr_78>, w14, w<add_71>
    add w<add_80>, w<column_word_68>, w<column_word_70>
    mul v<column_product_18>.4s, v<sub_17>.4s, v<input_1>.s[2]
    sub w<sub_81>, w<column_word_68>, w<column_word_70>
    sqrdmulh v<column_quotient_19>.4s, v<sub_17>.4s, v<input_1>.s[3]
    smaddl x<rounded_product_82>, w<sub_81>, w<column_word_44>, x13
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    mul w<mul_84>, w<sub_81>, w<column_word_43>
    asr x<quotient_83>, x<rounded_product_82>, #31
    srshr v<reduce_quotient_20>.4s, v<add_16>.4s, #28
    msub w<msub_85>, w<quotient_83>, w14, w<mul_84>
    mls v<add_16>.4s, v<reduce_quotient_20>.4s, v28.4s
    add w<add_86>, w<add_80>, w15
    str q<add_16>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    asr w<asr_87>, w<add_86>, #28
    msub w<msub_88>, w<asr_87>, w14, w<add_80>
    str q<column_product_18>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    stp w<msub_79>, w<msub_88>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    ldr q<input_21>, [x11, #16] // @slothy:reads=[ntt_x11_16]
    stp w<msub_76>, w<msub_85>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
    ldr q<input_22>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    ldp w<column_word_89>, w<column_word_90>, [x11, #48] // @slothy:reads=[ntt_x11_48,ntt_x11_52]
    ldp w<column_word_91>, w<column_word_92>, [x6, #48] // @slothy:reads=[ntt_x6_48,ntt_x6_52]
    add v<add_23>.4s, v<input_21>.4s, v<input_22>.4s
    add w<add_93>, w<column_word_89>, w<column_word_91>
    sub v<sub_24>.4s, v<input_21>.4s, v<input_22>.4s
    sub w<sub_94>, w<column_word_89>, w<column_word_91>
    mul v<column_product_25>.4s, v<sub_24>.4s, v<input_1>.s[2]
    smaddl x<rounded_product_95>, w<sub_94>, w<column_word_44>, x13
    mul w<mul_97>, w<sub_94>, w<column_word_43>
    sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_1>.s[3]
    asr x<quotient_96>, x<rounded_product_95>, #31
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    msub w<msub_98>, w<quotient_96>, w14, w<mul_97>
    srshr v<reduce_quotient_27>.4s, v<add_23>.4s, #28
    add w<add_99>, w<add_93>, w15
    asr w<asr_100>, w<add_99>, #28
    mls v<add_23>.4s, v<reduce_quotient_27>.4s, v28.4s
    msub w<msub_101>, w<asr_100>, w14, w<add_93>
    str q<add_23>, [x11, #16] // @slothy:writes=[ntt_x11_16]
    add w<add_102>, w<column_word_90>, w<column_word_92>
    str q<column_product_25>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    sub w<sub_103>, w<column_word_90>, w<column_word_92>
    smaddl x<rounded_product_104>, w<sub_103>, w<column_word_44>, x13
    ldr q<input_28>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    mul w<mul_106>, w<sub_103>, w<column_word_43>
    ldr q<input_29>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    asr x<quotient_105>, x<rounded_product_104>, #31
    msub w<msub_107>, w<quotient_105>, w14, w<mul_106>
    ldr q<input_30>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    add w<add_108>, w<add_102>, w15
    add v<add_31>.4s, v<input_29>.4s, v<input_30>.4s
    asr w<asr_109>, w<add_108>, #28
    sub v<sub_32>.4s, v<input_29>.4s, v<input_30>.4s
    msub w<msub_110>, w<asr_109>, w14, w<add_102>
    stp w<msub_101>, w<msub_110>, [x11, #48] // @slothy:writes=[ntt_x11_48,ntt_x11_52]
    mul v<column_product_33>.4s, v<sub_32>.4s, v<input_28>.s[0]
    stp w<msub_98>, w<msub_107>, [x6, #48] // @slothy:writes=[ntt_x6_48,ntt_x6_52]
    sqrdmulh v<column_quotient_34>.4s, v<sub_32>.4s, v<input_28>.s[1]
    ldp w<column_word_111>, w<column_word_112>, [x11, #56] // @slothy:reads=[ntt_x11_56,ntt_x11_60]
    mls v<column_product_33>.4s, v<column_quotient_34>.4s, v28.4s
    ldp w<column_word_113>, w<column_word_114>, [x6, #56] // @slothy:reads=[ntt_x6_56,ntt_x6_60]
    add w<add_115>, w<column_word_111>, w<column_word_113>
    srshr v<reduce_quotient_35>.4s, v<add_31>.4s, #28
    sub w<sub_116>, w<column_word_111>, w<column_word_113>
    mls v<add_31>.4s, v<reduce_quotient_35>.4s, v28.4s
    smaddl x<rounded_product_117>, w<sub_116>, w<column_word_44>, x13
    str q<add_31>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    mul w<mul_119>, w<sub_116>, w<column_word_43>
    asr x<quotient_118>, x<rounded_product_117>, #31
    str q<column_product_33>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    msub w<msub_120>, w<quotient_118>, w14, w<mul_119>
    ldr q<input_36>, [x11, #32] // @slothy:reads=[ntt_x11_32]
    add w<add_121>, w<add_115>, w15
    ldr q<input_37>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    asr w<asr_122>, w<add_121>, #28
    msub w<msub_123>, w<asr_122>, w14, w<add_115>
    add v<add_38>.4s, v<input_36>.4s, v<input_37>.4s
    add w<add_124>, w<column_word_112>, w<column_word_114>
    sub v<sub_39>.4s, v<input_36>.4s, v<input_37>.4s
    sub w<sub_125>, w<column_word_112>, w<column_word_114>
    mul v<column_product_40>.4s, v<sub_39>.4s, v<input_28>.s[0]
    smaddl x<rounded_product_126>, w<sub_125>, w<column_word_44>, x13
    mul w<mul_128>, w<sub_125>, w<column_word_43>
    sqrdmulh v<column_quotient_41>.4s, v<sub_39>.4s, v<input_28>.s[1]
    asr x<quotient_127>, x<rounded_product_126>, #31
    mls v<column_product_40>.4s, v<column_quotient_41>.4s, v28.4s
    msub w<msub_129>, w<quotient_127>, w14, w<mul_128>
    srshr v<reduce_quotient_42>.4s, v<add_38>.4s, #28
    add w<add_130>, w<add_124>, w15
    asr w<asr_131>, w<add_130>, #28
    mls v<add_38>.4s, v<reduce_quotient_42>.4s, v28.4s
    msub w<msub_132>, w<asr_131>, w14, w<add_124>
    str q<add_38>, [x11, #32] // @slothy:writes=[ntt_x11_32]
    stp w<msub_123>, w<msub_132>, [x11, #56] // @slothy:writes=[ntt_x11_56,ntt_x11_60]
    str q<column_product_40>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    stp w<msub_120>, w<msub_129>, [x6, #56] // @slothy:writes=[ntt_x6_56,ntt_x6_60]
slothy_zone4_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_forward_twin_reduced_next
.Lwntt_forward_twin_reduced_loop:

    // Advance the two mixed forward tiles through the same public group.
slothy_zone5_begin:
    ldp w<column_word_45>, w<column_word_46>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_47>, w<column_word_48>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_49>, w<column_word_50>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    add w<add_51>, w<column_word_47>, w<column_word_49>
    sub w<sub_52>, w<column_word_47>, w<column_word_49>
    add v<add_4>.4s, v<input_2>.4s, v<input_3>.4s
    smaddl x<rounded_product_53>, w<sub_52>, w<column_word_46>, x13
    sub v<sub_5>.4s, v<input_2>.4s, v<input_3>.4s
    mul w<mul_55>, w<sub_52>, w<column_word_45>
    mul v<column_product_6>.4s, v<sub_5>.4s, v<input_1>.s[0]
    asr x<quotient_54>, x<rounded_product_53>, #31
    msub w<msub_56>, w<quotient_54>, w14, w<mul_55>
    sqrdmulh v<column_quotient_7>.4s, v<sub_5>.4s, v<input_1>.s[1]
    add w<add_57>, w<add_51>, w15
    mls v<column_product_6>.4s, v<column_quotient_7>.4s, v28.4s
    asr w<asr_58>, w<add_57>, #28
    srshr v<reduce_quotient_8>.4s, v<add_4>.4s, #28
    msub w<msub_59>, w<asr_58>, w14, w<add_51>
    add w<add_60>, w<column_word_48>, w<column_word_50>
    mls v<add_4>.4s, v<reduce_quotient_8>.4s, v28.4s
    sub w<sub_61>, w<column_word_48>, w<column_word_50>
    str q<add_4>, [x5] // @slothy:writes=[ntt_x5_0]
    smaddl x<rounded_product_62>, w<sub_61>, w<column_word_46>, x13
    str q<column_product_6>, [x8] // @slothy:writes=[ntt_x8_0]
    mul w<mul_64>, w<sub_61>, w<column_word_45>
    asr x<quotient_63>, x<rounded_product_62>, #31
    ldr q<input_9>, [x11] // @slothy:reads=[ntt_x11_0]
    msub w<msub_65>, w<quotient_63>, w14, w<mul_64>
    ldr q<input_10>, [x6] // @slothy:reads=[ntt_x6_0]
    add w<add_66>, w<add_60>, w15
    add v<add_11>.4s, v<input_9>.4s, v<input_10>.4s
    asr w<asr_67>, w<add_66>, #28
    sub v<sub_12>.4s, v<input_9>.4s, v<input_10>.4s
    msub w<msub_68>, w<asr_67>, w14, w<add_60>
    stp w<msub_59>, w<msub_68>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    mul v<column_product_13>.4s, v<sub_12>.4s, v<input_1>.s[0]
    stp w<msub_56>, w<msub_65>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    sqrdmulh v<column_quotient_14>.4s, v<sub_12>.4s, v<input_1>.s[1]
    ldp w<column_word_69>, w<column_word_70>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    mls v<column_product_13>.4s, v<column_quotient_14>.4s, v28.4s
    ldp w<column_word_71>, w<column_word_72>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    add w<add_73>, w<column_word_69>, w<column_word_71>
    srshr v<reduce_quotient_15>.4s, v<add_11>.4s, #28
    sub w<sub_74>, w<column_word_69>, w<column_word_71>
    mls v<add_11>.4s, v<reduce_quotient_15>.4s, v28.4s
    smaddl x<rounded_product_75>, w<sub_74>, w<column_word_46>, x13
    str q<add_11>, [x11] // @slothy:writes=[ntt_x11_0]
    mul w<mul_77>, w<sub_74>, w<column_word_45>
    asr x<quotient_76>, x<rounded_product_75>, #31
    str q<column_product_13>, [x6] // @slothy:writes=[ntt_x6_0]
    msub w<msub_78>, w<quotient_76>, w14, w<mul_77>
    ldr q<input_16>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    add w<add_79>, w<add_73>, w15
    ldr q<input_17>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    asr w<asr_80>, w<add_79>, #28
    msub w<msub_81>, w<asr_80>, w14, w<add_73>
    add v<add_18>.4s, v<input_16>.4s, v<input_17>.4s
    add w<add_82>, w<column_word_70>, w<column_word_72>
    sub v<sub_19>.4s, v<input_16>.4s, v<input_17>.4s
    sub w<sub_83>, w<column_word_70>, w<column_word_72>
    mul v<column_product_20>.4s, v<sub_19>.4s, v<input_1>.s[2]
    smaddl x<rounded_product_84>, w<sub_83>, w<column_word_46>, x13
    sqrdmulh v<column_quotient_21>.4s, v<sub_19>.4s, v<input_1>.s[3]
    mul w<mul_86>, w<sub_83>, w<column_word_45>
    asr x<quotient_85>, x<rounded_product_84>, #31
    mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s
    msub w<msub_87>, w<quotient_85>, w14, w<mul_86>
    srshr v<reduce_quotient_22>.4s, v<add_18>.4s, #28
    add w<add_88>, w<add_82>, w15
    mls v<add_18>.4s, v<reduce_quotient_22>.4s, v28.4s
    asr w<asr_89>, w<add_88>, #28
    msub w<msub_90>, w<asr_89>, w14, w<add_82>
    str q<add_18>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    stp w<msub_81>, w<msub_90>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    str q<column_product_20>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    stp w<msub_78>, w<msub_87>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
    ldr q<input_23>, [x11, #16] // @slothy:reads=[ntt_x11_16]
    ldp w<column_word_91>, w<column_word_92>, [x11, #48] // @slothy:reads=[ntt_x11_48,ntt_x11_52]
    ldp w<column_word_93>, w<column_word_94>, [x6, #48] // @slothy:reads=[ntt_x6_48,ntt_x6_52]
    ldr q<input_24>, [x6, #16] // @slothy:reads=[ntt_x6_16]
    add w<add_95>, w<column_word_91>, w<column_word_93>
    add v<add_25>.4s, v<input_23>.4s, v<input_24>.4s
    sub w<sub_96>, w<column_word_91>, w<column_word_93>
    sub v<sub_26>.4s, v<input_23>.4s, v<input_24>.4s
    smaddl x<rounded_product_97>, w<sub_96>, w<column_word_46>, x13
    mul w<mul_99>, w<sub_96>, w<column_word_45>
    mul v<column_product_27>.4s, v<sub_26>.4s, v<input_1>.s[2]
    asr x<quotient_98>, x<rounded_product_97>, #31
    sqrdmulh v<column_quotient_28>.4s, v<sub_26>.4s, v<input_1>.s[3]
    msub w<msub_100>, w<quotient_98>, w14, w<mul_99>
    mls v<column_product_27>.4s, v<column_quotient_28>.4s, v28.4s
    add w<add_101>, w<add_95>, w15
    srshr v<reduce_quotient_29>.4s, v<add_25>.4s, #28
    asr w<asr_102>, w<add_101>, #28
    msub w<msub_103>, w<asr_102>, w14, w<add_95>
    mls v<add_25>.4s, v<reduce_quotient_29>.4s, v28.4s
    add w<add_104>, w<column_word_92>, w<column_word_94>
    str q<add_25>, [x11, #16] // @slothy:writes=[ntt_x11_16]
    sub w<sub_105>, w<column_word_92>, w<column_word_94>
    str q<column_product_27>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    smaddl x<rounded_product_106>, w<sub_105>, w<column_word_46>, x13
    mul w<mul_108>, w<sub_105>, w<column_word_45>
    ldr q<input_30>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    asr x<quotient_107>, x<rounded_product_106>, #31
    ldr q<input_31>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    msub w<msub_109>, w<quotient_107>, w14, w<mul_108>
    ldr q<input_32>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    add w<add_110>, w<add_104>, w15
    asr w<asr_111>, w<add_110>, #28
    add v<add_33>.4s, v<input_31>.4s, v<input_32>.4s
    msub w<msub_112>, w<asr_111>, w14, w<add_104>
    sub v<sub_34>.4s, v<input_31>.4s, v<input_32>.4s
    stp w<msub_103>, w<msub_112>, [x11, #48] // @slothy:writes=[ntt_x11_48,ntt_x11_52]
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_30>.s[0]
    stp w<msub_100>, w<msub_109>, [x6, #48] // @slothy:writes=[ntt_x6_48,ntt_x6_52]
    ldp w<column_word_113>, w<column_word_114>, [x11, #56] // @slothy:reads=[ntt_x11_56,ntt_x11_60]
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_30>.s[1]
    ldp w<column_word_115>, w<column_word_116>, [x6, #56] // @slothy:reads=[ntt_x6_56,ntt_x6_60]
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    add w<add_117>, w<column_word_113>, w<column_word_115>
    srshr v<reduce_quotient_37>.4s, v<add_33>.4s, #28
    sub w<sub_118>, w<column_word_113>, w<column_word_115>
    mls v<add_33>.4s, v<reduce_quotient_37>.4s, v28.4s
    smaddl x<rounded_product_119>, w<sub_118>, w<column_word_46>, x13
    mul w<mul_121>, w<sub_118>, w<column_word_45>
    str q<add_33>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    asr x<quotient_120>, x<rounded_product_119>, #31
    str q<column_product_35>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    msub w<msub_122>, w<quotient_120>, w14, w<mul_121>
    ldr q<input_38>, [x11, #32] // @slothy:reads=[ntt_x11_32]
    add w<add_123>, w<add_117>, w15
    asr w<asr_124>, w<add_123>, #28
    ldr q<input_39>, [x6, #32] // @slothy:reads=[ntt_x6_32]
    msub w<msub_125>, w<asr_124>, w14, w<add_117>
    add v<add_40>.4s, v<input_38>.4s, v<input_39>.4s
    add w<add_126>, w<column_word_114>, w<column_word_116>
    sub v<sub_41>.4s, v<input_38>.4s, v<input_39>.4s
    sub w<sub_127>, w<column_word_114>, w<column_word_116>
    smaddl x<rounded_product_128>, w<sub_127>, w<column_word_46>, x13
    mul v<column_product_42>.4s, v<sub_41>.4s, v<input_30>.s[0]
    mul w<mul_130>, w<sub_127>, w<column_word_45>
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<input_30>.s[1]
    asr x<quotient_129>, x<rounded_product_128>, #31
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    msub w<msub_131>, w<quotient_129>, w14, w<mul_130>
    add w<add_132>, w<add_126>, w15
    srshr v<reduce_quotient_44>.4s, v<add_40>.4s, #28
    asr w<asr_133>, w<add_132>, #28
    mls v<add_40>.4s, v<reduce_quotient_44>.4s, v28.4s
    msub w<msub_134>, w<asr_133>, w14, w<add_126>
    str q<add_40>, [x11, #32] // @slothy:writes=[ntt_x11_32]
    stp w<msub_125>, w<msub_134>, [x11, #56] // @slothy:writes=[ntt_x11_56,ntt_x11_60]
    str q<column_product_42>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    stp w<msub_122>, w<msub_131>, [x6, #56] // @slothy:writes=[ntt_x6_56,ntt_x6_60]
slothy_zone5_end:
    add x5, x5, #64
    add x8, x8, #64
    add x11, x11, #64
    add x6, x6, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_forward_twin_reduced_loop
.Lwntt_forward_twin_reduced_next:
    mov x5, x8
    sub x10, x6, x11
    mov x11, x6
    mov x6, x10
    subs x9, x9, #1
    b.ne .Lwntt_forward_twin_reduced_group
    ret
.Lwntt_inverse:
    mov x12, x7
.Lwntt_inverse_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Use the same rounded residue for the unit twiddle without a low multiply.
slothy_zone6_begin:
    ldp w<column_word_20>, w<column_word_21>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_22>, w<column_word_23>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_24>, w<column_word_25>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    smaddl x<rounded_product_26>, w<column_word_24>, w<column_word_21>, x13
    srshr v<reduce_quotient_4>.4s, v<input_3>.4s, #28
    mul w<mul_28>, w<column_word_24>, w<column_word_20>
    mls v<input_3>.4s, v<reduce_quotient_4>.4s, v28.4s
    asr x<quotient_27>, x<rounded_product_26>, #31
    msub w<msub_29>, w<quotient_27>, w14, w<mul_28>
    add v<add_5>.4s, v<input_2>.4s, v<input_3>.4s
    add w<add_30>, w<column_word_22>, w<msub_29>
    sub v<sub_6>.4s, v<input_2>.4s, v<input_3>.4s
    sub w<sub_31>, w<column_word_22>, w<msub_29>
    str q<add_5>, [x5] // @slothy:writes=[ntt_x5_0]
    smaddl x<rounded_product_32>, w<column_word_25>, w<column_word_21>, x13
    str q<sub_6>, [x8] // @slothy:writes=[ntt_x8_0]
    mul w<mul_34>, w<column_word_25>, w<column_word_20>
    ldr q<input_7>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    asr x<quotient_33>, x<rounded_product_32>, #31
    ldr q<input_8>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    msub w<msub_35>, w<quotient_33>, w14, w<mul_34>
    add w<add_36>, w<column_word_23>, w<msub_35>
    mul v<column_product_9>.4s, v<input_8>.4s, v<input_1>.s[2]
    sub w<sub_37>, w<column_word_23>, w<msub_35>
    sqrdmulh v<column_quotient_10>.4s, v<input_8>.4s, v<input_1>.s[3]
    stp w<add_30>, w<add_36>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    mls v<column_product_9>.4s, v<column_quotient_10>.4s, v28.4s
    stp w<sub_31>, w<sub_37>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    add v<add_11>.4s, v<input_7>.4s, v<column_product_9>.4s
    ldp w<column_word_38>, w<column_word_39>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    sub v<sub_12>.4s, v<input_7>.4s, v<column_product_9>.4s
    ldp w<column_word_40>, w<column_word_41>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    smaddl x<rounded_product_42>, w<column_word_40>, w<column_word_21>, x13
    str q<add_11>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    mul w<mul_44>, w<column_word_40>, w<column_word_20>
    str q<sub_12>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    asr x<quotient_43>, x<rounded_product_42>, #31
    ldr q<input_13>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    msub w<msub_45>, w<quotient_43>, w14, w<mul_44>
    ldr q<input_14>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    add w<add_46>, w<column_word_38>, w<msub_45>
    ldr q<input_15>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    sub w<sub_47>, w<column_word_38>, w<msub_45>
    mul v<column_product_16>.4s, v<input_15>.4s, v<input_13>.s[0]
    smaddl x<rounded_product_48>, w<column_word_41>, w<column_word_21>, x13
    mul w<mul_50>, w<column_word_41>, w<column_word_20>
    sqrdmulh v<column_quotient_17>.4s, v<input_15>.4s, v<input_13>.s[1]
    asr x<quotient_49>, x<rounded_product_48>, #31
    mls v<column_product_16>.4s, v<column_quotient_17>.4s, v28.4s
    msub w<msub_51>, w<quotient_49>, w14, w<mul_50>
    add v<add_18>.4s, v<input_14>.4s, v<column_product_16>.4s
    add w<add_52>, w<column_word_39>, w<msub_51>
    sub v<sub_19>.4s, v<input_14>.4s, v<column_product_16>.4s
    sub w<sub_53>, w<column_word_39>, w<msub_51>
    str q<add_18>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    stp w<add_46>, w<add_52>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    str q<sub_19>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    stp w<sub_47>, w<sub_53>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
slothy_zone6_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_inverse_next
.Lwntt_inverse_loop:

    // Reuse one twiddle across the four parallel quadrants.
slothy_zone7_begin:
    ldp w<column_word_21>, w<column_word_22>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_23>, w<column_word_24>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_25>, w<column_word_26>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    smaddl x<rounded_product_27>, w<column_word_25>, w<column_word_22>, x13
    mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]
    mul w<mul_29>, w<column_word_25>, w<column_word_21>
    sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]
    asr x<quotient_28>, x<rounded_product_27>, #31
    mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s
    msub w<msub_30>, w<quotient_28>, w14, w<mul_29>
    add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s
    add w<add_31>, w<column_word_23>, w<msub_30>
    sub w<sub_32>, w<column_word_23>, w<msub_30>
    sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s
    smaddl x<rounded_product_33>, w<column_word_26>, w<column_word_22>, x13
    str q<add_6>, [x5] // @slothy:writes=[ntt_x5_0]
    mul w<mul_35>, w<column_word_26>, w<column_word_21>
    str q<sub_7>, [x8] // @slothy:writes=[ntt_x8_0]
    asr x<quotient_34>, x<rounded_product_33>, #31
    ldr q<input_8>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    msub w<msub_36>, w<quotient_34>, w14, w<mul_35>
    ldr q<input_9>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    add w<add_37>, w<column_word_24>, w<msub_36>
    mul v<column_product_10>.4s, v<input_9>.4s, v<input_1>.s[2]
    sub w<sub_38>, w<column_word_24>, w<msub_36>
    sqrdmulh v<column_quotient_11>.4s, v<input_9>.4s, v<input_1>.s[3]
    stp w<add_31>, w<add_37>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    stp w<sub_32>, w<sub_38>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s
    ldp w<column_word_39>, w<column_word_40>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    add v<add_12>.4s, v<input_8>.4s, v<column_product_10>.4s
    ldp w<column_word_41>, w<column_word_42>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    sub v<sub_13>.4s, v<input_8>.4s, v<column_product_10>.4s
    smaddl x<rounded_product_43>, w<column_word_41>, w<column_word_22>, x13
    str q<add_12>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    mul w<mul_45>, w<column_word_41>, w<column_word_21>
    str q<sub_13>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    asr x<quotient_44>, x<rounded_product_43>, #31
    ldr q<input_14>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    msub w<msub_46>, w<quotient_44>, w14, w<mul_45>
    ldr q<input_15>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    add w<add_47>, w<column_word_39>, w<msub_46>
    sub w<sub_48>, w<column_word_39>, w<msub_46>
    ldr q<input_16>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    smaddl x<rounded_product_49>, w<column_word_42>, w<column_word_22>, x13
    mul v<column_product_17>.4s, v<input_16>.4s, v<input_14>.s[0]
    mul w<mul_51>, w<column_word_42>, w<column_word_21>
    sqrdmulh v<column_quotient_18>.4s, v<input_16>.4s, v<input_14>.s[1]
    asr x<quotient_50>, x<rounded_product_49>, #31
    mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s
    msub w<msub_52>, w<quotient_50>, w14, w<mul_51>
    add v<add_19>.4s, v<input_15>.4s, v<column_product_17>.4s
    add w<add_53>, w<column_word_40>, w<msub_52>
    sub v<sub_20>.4s, v<input_15>.4s, v<column_product_17>.4s
    sub w<sub_54>, w<column_word_40>, w<msub_52>
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    stp w<add_47>, w<add_53>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    str q<sub_20>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    stp w<sub_48>, w<sub_54>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
slothy_zone7_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_inverse_loop
.Lwntt_inverse_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_inverse_reduced:
    mov x12, x7
.Lwntt_inverse_reduced_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12

    // Use the same rounded residue for the unit twiddle without a low multiply.
slothy_zone8_begin:
    ldp w<column_word_26>, w<column_word_27>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_28>, w<column_word_29>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_30>, w<column_word_31>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    smaddl x<rounded_product_32>, w<column_word_30>, w<column_word_27>, x13
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    mul w<mul_34>, w<column_word_30>, w<column_word_26>
    srshr v<reduce_quotient_4>.4s, v<input_3>.4s, #28
    asr x<quotient_33>, x<rounded_product_32>, #31
    msub w<msub_35>, w<quotient_33>, w14, w<mul_34>
    mls v<input_3>.4s, v<reduce_quotient_4>.4s, v28.4s
    add w<add_36>, w<column_word_28>, w<msub_35>
    add v<add_5>.4s, v<input_2>.4s, v<input_3>.4s
    sub w<sub_37>, w<column_word_28>, w<msub_35>
    sub v<sub_6>.4s, v<input_2>.4s, v<input_3>.4s
    add w<add_38>, w<add_36>, w15
    asr w<asr_39>, w<add_38>, #28
    srshr v<reduce_quotient_7>.4s, v<add_5>.4s, #28
    msub w<msub_40>, w<asr_39>, w14, w<add_36>
    mls v<add_5>.4s, v<reduce_quotient_7>.4s, v28.4s
    add w<add_41>, w<sub_37>, w15
    asr w<asr_42>, w<add_41>, #28
    srshr v<reduce_quotient_8>.4s, v<sub_6>.4s, #28
    msub w<msub_43>, w<asr_42>, w14, w<sub_37>
    mls v<sub_6>.4s, v<reduce_quotient_8>.4s, v28.4s
    smaddl x<rounded_product_44>, w<column_word_31>, w<column_word_27>, x13
    mul w<mul_46>, w<column_word_31>, w<column_word_26>
    str q<add_5>, [x5] // @slothy:writes=[ntt_x5_0]
    asr x<quotient_45>, x<rounded_product_44>, #31
    str q<sub_6>, [x8] // @slothy:writes=[ntt_x8_0]
    msub w<msub_47>, w<quotient_45>, w14, w<mul_46>
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    add w<add_48>, w<column_word_29>, w<msub_47>
    sub w<sub_49>, w<column_word_29>, w<msub_47>
    ldr q<input_10>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    add w<add_50>, w<add_48>, w15
    mul v<column_product_11>.4s, v<input_10>.4s, v<input_1>.s[2]
    asr w<asr_51>, w<add_50>, #28
    msub w<msub_52>, w<asr_51>, w14, w<add_48>
    sqrdmulh v<column_quotient_12>.4s, v<input_10>.4s, v<input_1>.s[3]
    add w<add_53>, w<sub_49>, w15
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    asr w<asr_54>, w<add_53>, #28
    msub w<msub_55>, w<asr_54>, w14, w<sub_49>
    add v<add_13>.4s, v<input_9>.4s, v<column_product_11>.4s
    stp w<msub_40>, w<msub_52>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    sub v<sub_14>.4s, v<input_9>.4s, v<column_product_11>.4s
    stp w<msub_43>, w<msub_55>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    srshr v<reduce_quotient_15>.4s, v<add_13>.4s, #28
    ldp w<column_word_56>, w<column_word_57>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    ldp w<column_word_58>, w<column_word_59>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    mls v<add_13>.4s, v<reduce_quotient_15>.4s, v28.4s
    smaddl x<rounded_product_60>, w<column_word_58>, w<column_word_27>, x13
    srshr v<reduce_quotient_16>.4s, v<sub_14>.4s, #28
    mul w<mul_62>, w<column_word_58>, w<column_word_26>
    asr x<quotient_61>, x<rounded_product_60>, #31
    mls v<sub_14>.4s, v<reduce_quotient_16>.4s, v28.4s
    msub w<msub_63>, w<quotient_61>, w14, w<mul_62>
    str q<add_13>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    add w<add_64>, w<column_word_56>, w<msub_63>
    sub w<sub_65>, w<column_word_56>, w<msub_63>
    str q<sub_14>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    add w<add_66>, w<add_64>, w15
    ldr q<input_17>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    asr w<asr_67>, w<add_66>, #28
    ldr q<input_18>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    msub w<msub_68>, w<asr_67>, w14, w<add_64>
    add w<add_69>, w<sub_65>, w15
    ldr q<input_19>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    asr w<asr_70>, w<add_69>, #28
    mul v<column_product_20>.4s, v<input_19>.4s, v<input_17>.s[0]
    msub w<msub_71>, w<asr_70>, w14, w<sub_65>
    smaddl x<rounded_product_72>, w<column_word_59>, w<column_word_27>, x13
    sqrdmulh v<column_quotient_21>.4s, v<input_19>.4s, v<input_17>.s[1]
    mul w<mul_74>, w<column_word_59>, w<column_word_26>
    mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s
    asr x<quotient_73>, x<rounded_product_72>, #31
    msub w<msub_75>, w<quotient_73>, w14, w<mul_74>
    add v<add_22>.4s, v<input_18>.4s, v<column_product_20>.4s
    add w<add_76>, w<column_word_57>, w<msub_75>
    sub v<sub_23>.4s, v<input_18>.4s, v<column_product_20>.4s
    sub w<sub_77>, w<column_word_57>, w<msub_75>
    srshr v<reduce_quotient_24>.4s, v<add_22>.4s, #28
    add w<add_78>, w<add_76>, w15
    asr w<asr_79>, w<add_78>, #28
    mls v<add_22>.4s, v<reduce_quotient_24>.4s, v28.4s
    msub w<msub_80>, w<asr_79>, w14, w<add_76>
    srshr v<reduce_quotient_25>.4s, v<sub_23>.4s, #28
    add w<add_81>, w<sub_77>, w15
    asr w<asr_82>, w<add_81>, #28
    mls v<sub_23>.4s, v<reduce_quotient_25>.4s, v28.4s
    msub w<msub_83>, w<asr_82>, w14, w<sub_77>
    str q<add_22>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    stp w<msub_68>, w<msub_80>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    str q<sub_23>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    stp w<msub_71>, w<msub_83>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
slothy_zone8_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    cbz x10, .Lwntt_inverse_reduced_next
.Lwntt_inverse_reduced_loop:

    // Reuse one twiddle across the four parallel quadrants.
slothy_zone9_begin:
    ldp w<column_word_27>, w<column_word_28>, [x7, #24] // @slothy:reads=[ntt_x7_24,ntt_x7_28]
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldp w<column_word_29>, w<column_word_30>, [x5, #48] // @slothy:reads=[ntt_x5_48,ntt_x5_52]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldp w<column_word_31>, w<column_word_32>, [x8, #48] // @slothy:reads=[ntt_x8_48,ntt_x8_52]
    smaddl x<rounded_product_33>, w<column_word_31>, w<column_word_28>, x13
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    mul w<mul_35>, w<column_word_31>, w<column_word_27>
    mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]
    asr x<quotient_34>, x<rounded_product_33>, #31
    sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]
    msub w<msub_36>, w<quotient_34>, w14, w<mul_35>
    add w<add_37>, w<column_word_29>, w<msub_36>
    mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s
    sub w<sub_38>, w<column_word_29>, w<msub_36>
    add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s
    add w<add_39>, w<add_37>, w15
    asr w<asr_40>, w<add_39>, #28
    sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s
    msub w<msub_41>, w<asr_40>, w14, w<add_37>
    srshr v<reduce_quotient_8>.4s, v<add_6>.4s, #28
    add w<add_42>, w<sub_38>, w15
    mls v<add_6>.4s, v<reduce_quotient_8>.4s, v28.4s
    asr w<asr_43>, w<add_42>, #28
    msub w<msub_44>, w<asr_43>, w14, w<sub_38>
    srshr v<reduce_quotient_9>.4s, v<sub_7>.4s, #28
    smaddl x<rounded_product_45>, w<column_word_32>, w<column_word_28>, x13
    mls v<sub_7>.4s, v<reduce_quotient_9>.4s, v28.4s
    mul w<mul_47>, w<column_word_32>, w<column_word_27>
    asr x<quotient_46>, x<rounded_product_45>, #31
    str q<add_6>, [x5] // @slothy:writes=[ntt_x5_0]
    msub w<msub_48>, w<quotient_46>, w14, w<mul_47>
    str q<sub_7>, [x8] // @slothy:writes=[ntt_x8_0]
    add w<add_49>, w<column_word_30>, w<msub_48>
    ldr q<input_10>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    sub w<sub_50>, w<column_word_30>, w<msub_48>
    add w<add_51>, w<add_49>, w15
    ldr q<input_11>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    asr w<asr_52>, w<add_51>, #28
    mul v<column_product_12>.4s, v<input_11>.4s, v<input_1>.s[2]
    msub w<msub_53>, w<asr_52>, w14, w<add_49>
    add w<add_54>, w<sub_50>, w15
    sqrdmulh v<column_quotient_13>.4s, v<input_11>.4s, v<input_1>.s[3]
    asr w<asr_55>, w<add_54>, #28
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    msub w<msub_56>, w<asr_55>, w14, w<sub_50>
    add v<add_14>.4s, v<input_10>.4s, v<column_product_12>.4s
    stp w<msub_41>, w<msub_53>, [x5, #48] // @slothy:writes=[ntt_x5_48,ntt_x5_52]
    stp w<msub_44>, w<msub_56>, [x8, #48] // @slothy:writes=[ntt_x8_48,ntt_x8_52]
    sub v<sub_15>.4s, v<input_10>.4s, v<column_product_12>.4s
    ldp w<column_word_57>, w<column_word_58>, [x5, #56] // @slothy:reads=[ntt_x5_56,ntt_x5_60]
    srshr v<reduce_quotient_16>.4s, v<add_14>.4s, #28
    ldp w<column_word_59>, w<column_word_60>, [x8, #56] // @slothy:reads=[ntt_x8_56,ntt_x8_60]
    mls v<add_14>.4s, v<reduce_quotient_16>.4s, v28.4s
    smaddl x<rounded_product_61>, w<column_word_59>, w<column_word_28>, x13
    mul w<mul_63>, w<column_word_59>, w<column_word_27>
    srshr v<reduce_quotient_17>.4s, v<sub_15>.4s, #28
    asr x<quotient_62>, x<rounded_product_61>, #31
    mls v<sub_15>.4s, v<reduce_quotient_17>.4s, v28.4s
    msub w<msub_64>, w<quotient_62>, w14, w<mul_63>
    add w<add_65>, w<column_word_57>, w<msub_64>
    str q<add_14>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    sub w<sub_66>, w<column_word_57>, w<msub_64>
    str q<sub_15>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    add w<add_67>, w<add_65>, w15
    ldr q<input_18>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    asr w<asr_68>, w<add_67>, #28
    msub w<msub_69>, w<asr_68>, w14, w<add_65>
    ldr q<input_19>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    add w<add_70>, w<sub_66>, w15
    ldr q<input_20>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    asr w<asr_71>, w<add_70>, #28
    msub w<msub_72>, w<asr_71>, w14, w<sub_66>
    mul v<column_product_21>.4s, v<input_20>.4s, v<input_18>.s[0]
    smaddl x<rounded_product_73>, w<column_word_60>, w<column_word_28>, x13
    sqrdmulh v<column_quotient_22>.4s, v<input_20>.4s, v<input_18>.s[1]
    mul w<mul_75>, w<column_word_60>, w<column_word_27>
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    asr x<quotient_74>, x<rounded_product_73>, #31
    msub w<msub_76>, w<quotient_74>, w14, w<mul_75>
    add v<add_23>.4s, v<input_19>.4s, v<column_product_21>.4s
    add w<add_77>, w<column_word_58>, w<msub_76>
    sub v<sub_24>.4s, v<input_19>.4s, v<column_product_21>.4s
    sub w<sub_78>, w<column_word_58>, w<msub_76>
    add w<add_79>, w<add_77>, w15
    srshr v<reduce_quotient_25>.4s, v<add_23>.4s, #28
    asr w<asr_80>, w<add_79>, #28
    mls v<add_23>.4s, v<reduce_quotient_25>.4s, v28.4s
    msub w<msub_81>, w<asr_80>, w14, w<add_77>
    srshr v<reduce_quotient_26>.4s, v<sub_24>.4s, #28
    add w<add_82>, w<sub_78>, w15
    asr w<asr_83>, w<add_82>, #28
    mls v<sub_24>.4s, v<reduce_quotient_26>.4s, v28.4s
    msub w<msub_84>, w<asr_83>, w14, w<sub_78>
    str q<add_23>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    stp w<msub_69>, w<msub_81>, [x5, #56] // @slothy:writes=[ntt_x5_56,ntt_x5_60]
    str q<sub_24>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    stp w<msub_72>, w<msub_84>, [x8, #56] // @slothy:writes=[ntt_x8_56,ntt_x8_60]
slothy_zone9_end:
    add x5, x5, #64
    add x8, x8, #64
    add x7, x7, #32
    subs x10, x10, #64
    b.ne .Lwntt_inverse_reduced_loop
.Lwntt_inverse_reduced_next:
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_reduced_group
    ret
.Lwntt_spectral_quartic_0000:

    // Use one twist for four quartic terms before a single signed REDC.
slothy_zone10_begin:
    ldr d<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_3>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_4>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_5>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    add v<add_6>.4s, v<input_2>.4s, v<input_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<input_4>.4s
    add v<add_8>.4s, v<input_3>.4s, v<input_5>.4s
    sub v<sub_9>.4s, v<input_3>.4s, v<input_5>.4s
    mul v<column_product_10>.4s, v<sub_9>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_11>.4s, v<sub_9>.4s, v<input_1>.s[1]
    mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s
    add v<add_12>.4s, v<add_6>.4s, v<add_8>.4s
    sub v<sub_13>.4s, v<add_6>.4s, v<add_8>.4s
    add v<add_14>.4s, v<sub_7>.4s, v<column_product_10>.4s
    sub v<sub_15>.4s, v<sub_7>.4s, v<column_product_10>.4s
    ldr q<input_16>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_17>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_18>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_19>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_20>.4s, v<input_16>.4s, v<input_18>.4s
    sub v<sub_21>.4s, v<input_16>.4s, v<input_18>.4s
    add v<add_22>.4s, v<input_17>.4s, v<input_19>.4s
    sub v<sub_23>.4s, v<input_17>.4s, v<input_19>.4s
    mul v<column_product_24>.4s, v<sub_23>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<input_1>.s[1]
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    add v<add_26>.4s, v<add_20>.4s, v<add_22>.4s
    sub v<sub_27>.4s, v<add_20>.4s, v<add_22>.4s
    add v<add_28>.4s, v<sub_21>.4s, v<column_product_24>.4s
    sub v<sub_29>.4s, v<sub_21>.4s, v<column_product_24>.4s
    ldr q<input_30>, [x12] // @slothy:reads=[ntt_x12_0]
    ldr q<input_31>, [x12, #16] // @slothy:reads=[ntt_x12_16]
    mul v<column_product_32>.4s, v<add_26>.4s, v<input_30>.s[0]
    umov x<quartic_pair_62>, v<sub_15>.d[0]
    sqrdmulh v<column_quotient_33>.4s, v<add_26>.4s, v<input_30>.s[1]
    lsr x<quartic_pair_high_63>, x<quartic_pair_62>, #32
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    umov x<quartic_pair_64>, v<sub_15>.d[1]
    smull v<quartic_accumulator_34>.2d, v<add_26>.2s, v<add_12>.s[0]
    lsr x<quartic_pair_high_65>, x<quartic_pair_64>, #32
    smull2 v<quartic_accumulator_35>.2d, v<add_26>.4s, v<add_12>.s[0]
    umov x<quartic_pair_66>, v<sub_29>.d[0]
    ext v<quartic_wrapped_36>.16b, v<column_product_32>.16b, v<add_26>.16b, #12
    lsr x<quartic_pair_high_67>, x<quartic_pair_66>, #32
    smlal v<quartic_accumulator_34>.2d, v<quartic_wrapped_36>.2s, v<add_12>.s[1]
    umov x<quartic_pair_68>, v<sub_29>.d[1]
    smlal2 v<quartic_accumulator_35>.2d, v<quartic_wrapped_36>.4s, v<add_12>.s[1]
    lsr x<quartic_pair_high_69>, x<quartic_pair_68>, #32
    ext v<quartic_wrapped_37>.16b, v<column_product_32>.16b, v<add_26>.16b, #8
    umov w<quartic_lane_70>, v29.s[0]
    smlal v<quartic_accumulator_34>.2d, v<quartic_wrapped_37>.2s, v<add_12>.s[2]
    smull x<quartic_dot_72>, w<quartic_pair_62>, w<quartic_pair_high_69>
    smlal2 v<quartic_accumulator_35>.2d, v<quartic_wrapped_37>.4s, v<add_12>.s[2]
    ext v<quartic_wrapped_38>.16b, v<column_product_32>.16b, v<add_26>.16b, #4
    smaddl x<quartic_dot_acc_73>, w<quartic_pair_high_63>, w<quartic_pair_68>, x<quartic_dot_72>
    smlal v<quartic_accumulator_34>.2d, v<quartic_wrapped_38>.2s, v<add_12>.s[3]
    smaddl x<quartic_dot_acc_74>, w<quartic_pair_64>, w<quartic_pair_high_67>, x<quartic_dot_acc_73>
    smlal2 v<quartic_accumulator_35>.2d, v<quartic_wrapped_38>.4s, v<add_12>.s[3]
    smaddl x<quartic_dot_acc_75>, w<quartic_pair_high_65>, w<quartic_pair_66>, x<quartic_dot_acc_74>
    uzp1 v<uzp1_39>.4s, v<quartic_accumulator_34>.4s, v<quartic_accumulator_35>.4s
    mul w<mul_76>, w<quartic_dot_acc_75>, w<quartic_lane_70>
    mul v<mul_40>.4s, v<uzp1_39>.4s, v29.4s
    smsubl x<quartic_corrected_77>, w<mul_76>, w14, x<quartic_dot_acc_75>
    smlsl v<quartic_accumulator_34>.2d, v<mul_40>.2s, v28.2s
    ldp w<column_word_78>, w<column_word_79>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smlsl2 v<quartic_accumulator_35>.2d, v<mul_40>.4s, v28.4s
    smaddl x<twist_rounded_80>, w<quartic_pair_high_69>, w<column_word_79>, x13
    uzp2 v<uzp2_41>.4s, v<quartic_accumulator_34>.4s, v<quartic_accumulator_35>.4s
    asr x<twist_quotient_81>, x<twist_rounded_80>, #31
    mul v<column_product_42>.4s, v<sub_27>.4s, v<input_30>.s[2]
    mul w<mul_82>, w<quartic_pair_high_69>, w<column_word_78>
    sqrdmulh v<column_quotient_43>.4s, v<sub_27>.4s, v<input_30>.s[3]
    msub w<msub_83>, w<twist_quotient_81>, w14, w<mul_82>
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    smull v<quartic_accumulator_44>.2d, v<sub_27>.2s, v<sub_13>.s[0]
    smull x<quartic_dot_84>, w<quartic_pair_62>, w<quartic_pair_68>
    smull2 v<quartic_accumulator_45>.2d, v<sub_27>.4s, v<sub_13>.s[0]
    smaddl x<quartic_dot_acc_85>, w<quartic_pair_high_63>, w<quartic_pair_high_67>, x<quartic_dot_84>
    ext v<quartic_wrapped_46>.16b, v<column_product_42>.16b, v<sub_27>.16b, #12
    smaddl x<quartic_dot_acc_86>, w<quartic_pair_64>, w<quartic_pair_66>, x<quartic_dot_acc_85>
    smlal v<quartic_accumulator_44>.2d, v<quartic_wrapped_46>.2s, v<sub_13>.s[1]
    smaddl x<quartic_dot_acc_87>, w<quartic_pair_high_65>, w<msub_83>, x<quartic_dot_acc_86>
    smlal2 v<quartic_accumulator_45>.2d, v<quartic_wrapped_46>.4s, v<sub_13>.s[1]
    mul w<mul_88>, w<quartic_dot_acc_87>, w<quartic_lane_70>
    ext v<quartic_wrapped_47>.16b, v<column_product_42>.16b, v<sub_27>.16b, #8
    smsubl x<quartic_corrected_89>, w<mul_88>, w14, x<quartic_dot_acc_87>
    smlal v<quartic_accumulator_44>.2d, v<quartic_wrapped_47>.2s, v<sub_13>.s[2]
    bfxil x<quartic_corrected_77>, x<quartic_corrected_89>, #32, #32
    smlal2 v<quartic_accumulator_45>.2d, v<quartic_wrapped_47>.4s, v<sub_13>.s[2]
    dup v<scalar_quartic_71>.2d, x<quartic_corrected_77>
    ext v<quartic_wrapped_48>.16b, v<column_product_42>.16b, v<sub_27>.16b, #4
    ldp w<column_word_90>, w<column_word_91>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smlal v<quartic_accumulator_44>.2d, v<quartic_wrapped_48>.2s, v<sub_13>.s[3]
    smaddl x<twist_rounded_92>, w<quartic_pair_68>, w<column_word_91>, x13
    smlal2 v<quartic_accumulator_45>.2d, v<quartic_wrapped_48>.4s, v<sub_13>.s[3]
    asr x<twist_quotient_93>, x<twist_rounded_92>, #31
    uzp1 v<uzp1_49>.4s, v<quartic_accumulator_44>.4s, v<quartic_accumulator_45>.4s
    mul v<mul_50>.4s, v<uzp1_49>.4s, v29.4s
    mul w<mul_94>, w<quartic_pair_68>, w<column_word_90>
    smlsl v<quartic_accumulator_44>.2d, v<mul_50>.2s, v28.2s
    msub w<msub_95>, w<twist_quotient_93>, w14, w<mul_94>
    smlsl2 v<quartic_accumulator_45>.2d, v<mul_50>.4s, v28.4s
    smull x<quartic_dot_96>, w<quartic_pair_62>, w<quartic_pair_high_67>
    uzp2 v<uzp2_51>.4s, v<quartic_accumulator_44>.4s, v<quartic_accumulator_45>.4s
    smaddl x<quartic_dot_acc_97>, w<quartic_pair_high_63>, w<quartic_pair_66>, x<quartic_dot_96>
    mul v<column_product_52>.4s, v<add_28>.4s, v<input_31>.s[0]
    smaddl x<quartic_dot_acc_98>, w<quartic_pair_64>, w<msub_83>, x<quartic_dot_acc_97>
    sqrdmulh v<column_quotient_53>.4s, v<add_28>.4s, v<input_31>.s[1]
    smaddl x<quartic_dot_acc_99>, w<quartic_pair_high_65>, w<msub_95>, x<quartic_dot_acc_98>
    mls v<column_product_52>.4s, v<column_quotient_53>.4s, v28.4s
    mul w<mul_100>, w<quartic_dot_acc_99>, w<quartic_lane_70>
    smull v<quartic_accumulator_54>.2d, v<add_28>.2s, v<add_14>.s[0]
    smsubl x<quartic_corrected_101>, w<mul_100>, w14, x<quartic_dot_acc_99>
    smull2 v<quartic_accumulator_55>.2d, v<add_28>.4s, v<add_14>.s[0]
    ldp w<column_word_102>, w<column_word_103>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    ext v<quartic_wrapped_56>.16b, v<column_product_52>.16b, v<add_28>.16b, #12
    smaddl x<twist_rounded_104>, w<quartic_pair_high_67>, w<column_word_103>, x13
    smlal v<quartic_accumulator_54>.2d, v<quartic_wrapped_56>.2s, v<add_14>.s[1]
    smlal2 v<quartic_accumulator_55>.2d, v<quartic_wrapped_56>.4s, v<add_14>.s[1]
    asr x<twist_quotient_105>, x<twist_rounded_104>, #31
    ext v<quartic_wrapped_57>.16b, v<column_product_52>.16b, v<add_28>.16b, #8
    mul w<mul_106>, w<quartic_pair_high_67>, w<column_word_102>
    smlal v<quartic_accumulator_54>.2d, v<quartic_wrapped_57>.2s, v<add_14>.s[2]
    msub w<msub_107>, w<twist_quotient_105>, w14, w<mul_106>
    smlal2 v<quartic_accumulator_55>.2d, v<quartic_wrapped_57>.4s, v<add_14>.s[2]
    smull x<quartic_dot_108>, w<quartic_pair_62>, w<quartic_pair_66>
    ext v<quartic_wrapped_58>.16b, v<column_product_52>.16b, v<add_28>.16b, #4
    smaddl x<quartic_dot_acc_109>, w<quartic_pair_high_63>, w<msub_83>, x<quartic_dot_108>
    smlal v<quartic_accumulator_54>.2d, v<quartic_wrapped_58>.2s, v<add_14>.s[3]
    smaddl x<quartic_dot_acc_110>, w<quartic_pair_64>, w<msub_95>, x<quartic_dot_acc_109>
    smlal2 v<quartic_accumulator_55>.2d, v<quartic_wrapped_58>.4s, v<add_14>.s[3]
    smaddl x<quartic_dot_acc_111>, w<quartic_pair_high_65>, w<msub_107>, x<quartic_dot_acc_110>
    uzp1 v<uzp1_59>.4s, v<quartic_accumulator_54>.4s, v<quartic_accumulator_55>.4s
    mul w<mul_112>, w<quartic_dot_acc_111>, w<quartic_lane_70>
    mul v<mul_60>.4s, v<uzp1_59>.4s, v29.4s
    smsubl x<quartic_corrected_113>, w<mul_112>, w14, x<quartic_dot_acc_111>
    smlsl v<quartic_accumulator_54>.2d, v<mul_60>.2s, v28.2s
    bfxil x<quartic_corrected_101>, x<quartic_corrected_113>, #32, #32
    smlsl2 v<quartic_accumulator_55>.2d, v<mul_60>.4s, v28.4s
    uzp2 v<uzp2_61>.4s, v<quartic_accumulator_54>.4s, v<quartic_accumulator_55>.4s
    ins v<scalar_quartic_71>.d[0], x<quartic_corrected_101>
    ldr d<input_114>, [x7, #8] // @slothy:reads=[ntt_x7_8]
    add v<add_115>.4s, v<uzp2_41>.4s, v<uzp2_51>.4s
    sub v<sub_116>.4s, v<uzp2_41>.4s, v<uzp2_51>.4s
    add v<add_117>.4s, v<uzp2_61>.4s, v<scalar_quartic_71>.4s
    sub v<sub_118>.4s, v<uzp2_61>.4s, v<scalar_quartic_71>.4s
    add v<add_119>.4s, v<add_115>.4s, v<add_117>.4s
    sub v<sub_120>.4s, v<add_115>.4s, v<add_117>.4s
    mul v<column_product_121>.4s, v<sub_118>.4s, v<input_114>.s[0]
    sqrdmulh v<column_quotient_122>.4s, v<sub_118>.4s, v<input_114>.s[1]
    mls v<column_product_121>.4s, v<column_quotient_122>.4s, v28.4s
    add v<add_123>.4s, v<sub_116>.4s, v<column_product_121>.4s
    sub v<sub_124>.4s, v<sub_116>.4s, v<column_product_121>.4s
    str q<add_119>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_123>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_120>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_124>, [x5, #48] // @slothy:writes=[ntt_x5_48]
slothy_zone10_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_0000
    ret
.Lwntt_spectral_quartic_2000:

    // Use one twist for four quartic terms before a single signed REDC.
slothy_zone11_begin:
    ldr d<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_3>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_4>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_5>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    add v<add_6>.4s, v<input_2>.4s, v<input_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<input_4>.4s
    add v<add_8>.4s, v<input_3>.4s, v<input_5>.4s
    sub v<sub_9>.4s, v<input_3>.4s, v<input_5>.4s
    mul v<column_product_10>.4s, v<sub_9>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_11>.4s, v<sub_9>.4s, v<input_1>.s[1]
    mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s
    add v<add_12>.4s, v<add_6>.4s, v<add_8>.4s
    sub v<sub_13>.4s, v<add_6>.4s, v<add_8>.4s
    add v<add_14>.4s, v<sub_7>.4s, v<column_product_10>.4s
    sub v<sub_15>.4s, v<sub_7>.4s, v<column_product_10>.4s
    ldr q<input_16>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_17>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_18>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_19>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_20>.4s, v<input_16>.4s, v<input_18>.4s
    sub v<sub_21>.4s, v<input_16>.4s, v<input_18>.4s
    add v<add_22>.4s, v<input_17>.4s, v<input_19>.4s
    sub v<sub_23>.4s, v<input_17>.4s, v<input_19>.4s
    mul v<column_product_24>.4s, v<sub_23>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<input_1>.s[1]
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    add v<add_26>.4s, v<add_20>.4s, v<add_22>.4s
    sub v<sub_27>.4s, v<add_20>.4s, v<add_22>.4s
    add v<add_28>.4s, v<sub_21>.4s, v<column_product_24>.4s
    sub v<sub_29>.4s, v<sub_21>.4s, v<column_product_24>.4s
    ldr q<input_30>, [x12] // @slothy:reads=[ntt_x12_0]
    ldr q<input_31>, [x12, #16] // @slothy:reads=[ntt_x12_16]
    neg v<negative_slot_32>.4s, v<sub_27>.4s
    umov x<quartic_pair_69>, v<sub_15>.d[0]
    trn2 v<trn2_33>.2s, v<add_26>.2s, v<negative_slot_32>.2s
    lsr x<quartic_pair_high_70>, x<quartic_pair_69>, #32
    zip2 v<zip2_34>.2d, v<add_26>.2d, v<negative_slot_32>.2d
    umov x<quartic_pair_71>, v<sub_15>.d[1]
    mul v<twist_low_two_35>.2s, v<trn2_33>.2s, v<input_30>.s[0]
    lsr x<quartic_pair_high_72>, x<quartic_pair_71>, #32
    sqrdmulh v<twist_q_two_36>.2s, v<trn2_33>.2s, v<input_30>.s[1]
    umov x<quartic_pair_73>, v<sub_29>.d[0]
    mls v<twist_low_two_35>.2s, v<twist_q_two_36>.2s, v28.2s
    lsr x<quartic_pair_high_74>, x<quartic_pair_73>, #32
    mul v<column_product_37>.4s, v<zip2_34>.4s, v<input_30>.s[0]
    umov x<quartic_pair_75>, v<sub_29>.d[1]
    sqrdmulh v<column_quotient_38>.4s, v<zip2_34>.4s, v<input_30>.s[1]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    lsr x<quartic_pair_high_76>, x<quartic_pair_75>, #32
    zip1 v<zip1_39>.4s, v<twist_low_two_35>.4s, v<twist_low_two_35>.4s
    umov w<quartic_lane_77>, v29.s[0]
    zip1 v<zip1_40>.2d, v<zip1_39>.2d, v<column_product_37>.2d
    neg x<negative_modulus_78>, x14
    zip2 v<zip2_41>.2d, v<zip1_39>.2d, v<column_product_37>.2d
    smull x<quartic_dot_80>, w<quartic_pair_69>, w<quartic_pair_high_76>
    ext v<quartic_wrapped_42>.16b, v<zip1_40>.16b, v<add_26>.16b, #12
    smaddl x<quartic_dot_acc_81>, w<quartic_pair_high_70>, w<quartic_pair_75>, x<quartic_dot_80>
    ext v<quartic_wrapped_43>.16b, v<zip1_40>.16b, v<add_26>.16b, #8
    smaddl x<quartic_dot_acc_82>, w<quartic_pair_71>, w<quartic_pair_high_74>, x<quartic_dot_acc_81>
    ext v<quartic_wrapped_44>.16b, v<zip1_40>.16b, v<add_26>.16b, #4
    smaddl x<quartic_dot_acc_83>, w<quartic_pair_high_72>, w<quartic_pair_73>, x<quartic_dot_acc_82>
    smull v<quartic_partial_45>.2d, v<add_26>.2s, v<add_12>.s[0]
    smull2 v<quartic_partial_46>.2d, v<add_26>.4s, v<add_12>.s[0]
    mul w<mul_84>, w<quartic_dot_acc_83>, w<quartic_lane_77>
    smlal v<quartic_partial_45>.2d, v<quartic_wrapped_42>.2s, v<add_12>.s[1]
    smaddl x<quartic_corrected_85>, w<mul_84>, w<negative_modulus_78>, x<quartic_dot_acc_83>
    smlal2 v<quartic_partial_46>.2d, v<quartic_wrapped_42>.4s, v<add_12>.s[1]
    asr x<quartic_high_86>, x<quartic_corrected_85>, #32
    smlal v<quartic_partial_45>.2d, v<quartic_wrapped_43>.2s, v<add_12>.s[2]
    dup v<scalar_quartic_79>.4s, w<quartic_high_86>
    smlal2 v<quartic_partial_46>.2d, v<quartic_wrapped_43>.4s, v<add_12>.s[2]
    ldp w<column_word_87>, w<column_word_88>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smlal v<quartic_partial_45>.2d, v<quartic_wrapped_44>.2s, v<add_12>.s[3]
    smaddl x<twist_rounded_89>, w<quartic_pair_high_76>, w<column_word_88>, x13
    smlal2 v<quartic_partial_46>.2d, v<quartic_wrapped_44>.4s, v<add_12>.s[3]
    asr x<twist_quotient_90>, x<twist_rounded_89>, #31
    uzp1 v<uzp1_47>.4s, v<quartic_partial_45>.4s, v<quartic_partial_46>.4s
    mul v<mul_48>.4s, v<uzp1_47>.4s, v29.4s
    mul w<mul_91>, w<quartic_pair_high_76>, w<column_word_87>
    smlsl v<quartic_partial_45>.2d, v<mul_48>.2s, v28.2s
    msub w<msub_92>, w<twist_quotient_90>, w14, w<mul_91>
    smlsl2 v<quartic_partial_46>.2d, v<mul_48>.4s, v28.4s
    smull x<quartic_dot_93>, w<quartic_pair_69>, w<quartic_pair_75>
    uzp2 v<uzp2_49>.4s, v<quartic_partial_45>.4s, v<quartic_partial_46>.4s
    smaddl x<quartic_dot_acc_94>, w<quartic_pair_high_70>, w<quartic_pair_high_74>, x<quartic_dot_93>
    srshr v<reduce_quotient_50>.4s, v<uzp2_49>.4s, #28
    smaddl x<quartic_dot_acc_95>, w<quartic_pair_71>, w<quartic_pair_73>, x<quartic_dot_acc_94>
    mls v<uzp2_49>.4s, v<reduce_quotient_50>.4s, v28.4s
    smaddl x<quartic_dot_acc_96>, w<quartic_pair_high_72>, w<msub_92>, x<quartic_dot_acc_95>
    ext v<quartic_wrapped_51>.16b, v<zip2_41>.16b, v<sub_27>.16b, #12
    mul w<mul_97>, w<quartic_dot_acc_96>, w<quartic_lane_77>
    ext v<quartic_wrapped_52>.16b, v<zip2_41>.16b, v<sub_27>.16b, #8
    ext v<quartic_wrapped_53>.16b, v<zip2_41>.16b, v<sub_27>.16b, #4
    smaddl x<quartic_corrected_98>, w<mul_97>, w<negative_modulus_78>, x<quartic_dot_acc_96>
    smull v<quartic_partial_54>.2d, v<sub_27>.2s, v<sub_13>.s[0]
    asr x<quartic_high_99>, x<quartic_corrected_98>, #32
    smull2 v<quartic_partial_55>.2d, v<sub_27>.4s, v<sub_13>.s[0]
    ins v<scalar_quartic_79>.s[2], w<quartic_high_99>
    smlal v<quartic_partial_54>.2d, v<quartic_wrapped_51>.2s, v<sub_13>.s[1]
    ldp w<column_word_100>, w<column_word_101>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smlal2 v<quartic_partial_55>.2d, v<quartic_wrapped_51>.4s, v<sub_13>.s[1]
    smaddl x<twist_rounded_102>, w<quartic_pair_75>, w<column_word_101>, x13
    smlal v<quartic_partial_54>.2d, v<quartic_wrapped_52>.2s, v<sub_13>.s[2]
    asr x<twist_quotient_103>, x<twist_rounded_102>, #31
    smlal2 v<quartic_partial_55>.2d, v<quartic_wrapped_52>.4s, v<sub_13>.s[2]
    mul w<mul_104>, w<quartic_pair_75>, w<column_word_100>
    smlal v<quartic_partial_54>.2d, v<quartic_wrapped_53>.2s, v<sub_13>.s[3]
    smlal2 v<quartic_partial_55>.2d, v<quartic_wrapped_53>.4s, v<sub_13>.s[3]
    msub w<msub_105>, w<twist_quotient_103>, w14, w<mul_104>
    uzp1 v<uzp1_56>.4s, v<quartic_partial_54>.4s, v<quartic_partial_55>.4s
    smull x<quartic_dot_106>, w<quartic_pair_69>, w<quartic_pair_high_74>
    mul v<mul_57>.4s, v<uzp1_56>.4s, v29.4s
    smaddl x<quartic_dot_acc_107>, w<quartic_pair_high_70>, w<quartic_pair_73>, x<quartic_dot_106>
    smlsl v<quartic_partial_54>.2d, v<mul_57>.2s, v28.2s
    smaddl x<quartic_dot_acc_108>, w<quartic_pair_71>, w<msub_92>, x<quartic_dot_acc_107>
    smlsl2 v<quartic_partial_55>.2d, v<mul_57>.4s, v28.4s
    smaddl x<quartic_dot_acc_109>, w<quartic_pair_high_72>, w<msub_105>, x<quartic_dot_acc_108>
    uzp2 v<uzp2_58>.4s, v<quartic_partial_54>.4s, v<quartic_partial_55>.4s
    mul w<mul_110>, w<quartic_dot_acc_109>, w<quartic_lane_77>
    mul v<column_product_59>.4s, v<add_28>.4s, v<input_31>.s[0]
    smaddl x<quartic_corrected_111>, w<mul_110>, w<negative_modulus_78>, x<quartic_dot_acc_109>
    sqrdmulh v<column_quotient_60>.4s, v<add_28>.4s, v<input_31>.s[1]
    mls v<column_product_59>.4s, v<column_quotient_60>.4s, v28.4s
    asr x<quartic_high_112>, x<quartic_corrected_111>, #32
    smull v<quartic_accumulator_61>.2d, v<add_28>.2s, v<add_14>.s[0]
    ins v<scalar_quartic_79>.s[1], w<quartic_high_112>
    smull2 v<quartic_accumulator_62>.2d, v<add_28>.4s, v<add_14>.s[0]
    ldp w<column_word_113>, w<column_word_114>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    ext v<quartic_wrapped_63>.16b, v<column_product_59>.16b, v<add_28>.16b, #12
    smaddl x<twist_rounded_115>, w<quartic_pair_high_74>, w<column_word_114>, x13
    smlal v<quartic_accumulator_61>.2d, v<quartic_wrapped_63>.2s, v<add_14>.s[1]
    asr x<twist_quotient_116>, x<twist_rounded_115>, #31
    smlal2 v<quartic_accumulator_62>.2d, v<quartic_wrapped_63>.4s, v<add_14>.s[1]
    mul w<mul_117>, w<quartic_pair_high_74>, w<column_word_113>
    ext v<quartic_wrapped_64>.16b, v<column_product_59>.16b, v<add_28>.16b, #8
    msub w<msub_118>, w<twist_quotient_116>, w14, w<mul_117>
    smlal v<quartic_accumulator_61>.2d, v<quartic_wrapped_64>.2s, v<add_14>.s[2]
    smlal2 v<quartic_accumulator_62>.2d, v<quartic_wrapped_64>.4s, v<add_14>.s[2]
    smull x<quartic_dot_119>, w<quartic_pair_69>, w<quartic_pair_73>
    ext v<quartic_wrapped_65>.16b, v<column_product_59>.16b, v<add_28>.16b, #4
    smaddl x<quartic_dot_acc_120>, w<quartic_pair_high_70>, w<msub_92>, x<quartic_dot_119>
    smlal v<quartic_accumulator_61>.2d, v<quartic_wrapped_65>.2s, v<add_14>.s[3]
    smaddl x<quartic_dot_acc_121>, w<quartic_pair_71>, w<msub_105>, x<quartic_dot_acc_120>
    smlal2 v<quartic_accumulator_62>.2d, v<quartic_wrapped_65>.4s, v<add_14>.s[3]
    smaddl x<quartic_dot_acc_122>, w<quartic_pair_high_72>, w<msub_118>, x<quartic_dot_acc_121>
    uzp1 v<uzp1_66>.4s, v<quartic_accumulator_61>.4s, v<quartic_accumulator_62>.4s
    mul w<mul_123>, w<quartic_dot_acc_122>, w<quartic_lane_77>
    mul v<mul_67>.4s, v<uzp1_66>.4s, v29.4s
    smaddl x<quartic_corrected_124>, w<mul_123>, w<negative_modulus_78>, x<quartic_dot_acc_122>
    smlsl v<quartic_accumulator_61>.2d, v<mul_67>.2s, v28.2s
    asr x<quartic_high_125>, x<quartic_corrected_124>, #32
    smlsl2 v<quartic_accumulator_62>.2d, v<mul_67>.4s, v28.4s
    uzp2 v<uzp2_68>.4s, v<quartic_accumulator_61>.4s, v<quartic_accumulator_62>.4s
    ins v<scalar_quartic_79>.s[0], w<quartic_high_125>
    ldr d<input_126>, [x7, #8] // @slothy:reads=[ntt_x7_8]
    add v<add_127>.4s, v<uzp2_49>.4s, v<uzp2_58>.4s
    sub v<sub_128>.4s, v<uzp2_49>.4s, v<uzp2_58>.4s
    add v<add_129>.4s, v<uzp2_68>.4s, v<scalar_quartic_79>.4s
    sub v<sub_130>.4s, v<uzp2_68>.4s, v<scalar_quartic_79>.4s
    add v<add_131>.4s, v<add_127>.4s, v<add_129>.4s
    sub v<sub_132>.4s, v<add_127>.4s, v<add_129>.4s
    mul v<column_product_133>.4s, v<sub_130>.4s, v<input_126>.s[0]
    sqrdmulh v<column_quotient_134>.4s, v<sub_130>.4s, v<input_126>.s[1]
    mls v<column_product_133>.4s, v<column_quotient_134>.4s, v28.4s
    add v<add_135>.4s, v<sub_128>.4s, v<column_product_133>.4s
    sub v<sub_136>.4s, v<sub_128>.4s, v<column_product_133>.4s
    str q<add_131>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_135>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_132>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_136>, [x5, #48] // @slothy:writes=[ntt_x5_48]
slothy_zone11_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_2000
    ret
.Lwntt_spectral_quartic_2200:

    // Use one twist for four quartic terms before a single signed REDC.
slothy_zone12_begin:
    ldr d<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_3>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_4>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_5>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    add v<add_6>.4s, v<input_2>.4s, v<input_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<input_4>.4s
    add v<add_8>.4s, v<input_3>.4s, v<input_5>.4s
    sub v<sub_9>.4s, v<input_3>.4s, v<input_5>.4s
    mul v<column_product_10>.4s, v<sub_9>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_11>.4s, v<sub_9>.4s, v<input_1>.s[1]
    mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s
    add v<add_12>.4s, v<add_6>.4s, v<add_8>.4s
    sub v<sub_13>.4s, v<add_6>.4s, v<add_8>.4s
    add v<add_14>.4s, v<sub_7>.4s, v<column_product_10>.4s
    sub v<sub_15>.4s, v<sub_7>.4s, v<column_product_10>.4s
    ldr q<input_16>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_17>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_18>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_19>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_20>.4s, v<input_16>.4s, v<input_18>.4s
    sub v<sub_21>.4s, v<input_16>.4s, v<input_18>.4s
    add v<add_22>.4s, v<input_17>.4s, v<input_19>.4s
    sub v<sub_23>.4s, v<input_17>.4s, v<input_19>.4s
    mul v<column_product_24>.4s, v<sub_23>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<input_1>.s[1]
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    add v<add_26>.4s, v<add_20>.4s, v<add_22>.4s
    sub v<sub_27>.4s, v<add_20>.4s, v<add_22>.4s
    add v<add_28>.4s, v<sub_21>.4s, v<column_product_24>.4s
    sub v<sub_29>.4s, v<sub_21>.4s, v<column_product_24>.4s
    ldr q<input_30>, [x12] // @slothy:reads=[ntt_x12_0]
    ldr q<input_31>, [x12, #16] // @slothy:reads=[ntt_x12_16]
    neg v<negative_slot_32>.4s, v<sub_27>.4s
    umov x<quartic_pair_70>, v<sub_15>.d[0]
    trn2 v<trn2_33>.2s, v<add_26>.2s, v<negative_slot_32>.2s
    lsr x<quartic_pair_high_71>, x<quartic_pair_70>, #32
    zip2 v<zip2_34>.2d, v<add_26>.2d, v<negative_slot_32>.2d
    umov x<quartic_pair_72>, v<sub_15>.d[1]
    mul v<twist_low_two_35>.2s, v<trn2_33>.2s, v<input_30>.s[0]
    sqrdmulh v<twist_q_two_36>.2s, v<trn2_33>.2s, v<input_30>.s[1]
    lsr x<quartic_pair_high_73>, x<quartic_pair_72>, #32
    mls v<twist_low_two_35>.2s, v<twist_q_two_36>.2s, v28.2s
    umov x<quartic_pair_74>, v<sub_29>.d[0]
    mul v<column_product_37>.4s, v<zip2_34>.4s, v<input_30>.s[0]
    lsr x<quartic_pair_high_75>, x<quartic_pair_74>, #32
    sqrdmulh v<column_quotient_38>.4s, v<zip2_34>.4s, v<input_30>.s[1]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    umov x<quartic_pair_76>, v<sub_29>.d[1]
    zip1 v<zip1_39>.4s, v<twist_low_two_35>.4s, v<twist_low_two_35>.4s
    lsr x<quartic_pair_high_77>, x<quartic_pair_76>, #32
    zip1 v<zip1_40>.2d, v<zip1_39>.2d, v<column_product_37>.2d
    umov w<quartic_lane_78>, v29.s[0]
    zip2 v<zip2_41>.2d, v<zip1_39>.2d, v<column_product_37>.2d
    smull x<quartic_dot_80>, w<quartic_pair_70>, w<quartic_pair_high_77>
    ext v<quartic_wrapped_42>.16b, v<zip1_40>.16b, v<add_26>.16b, #12
    ext v<quartic_wrapped_43>.16b, v<zip1_40>.16b, v<add_26>.16b, #8
    smaddl x<quartic_dot_acc_81>, w<quartic_pair_high_71>, w<quartic_pair_76>, x<quartic_dot_80>
    ext v<quartic_wrapped_44>.16b, v<zip1_40>.16b, v<add_26>.16b, #4
    smaddl x<quartic_dot_acc_82>, w<quartic_pair_72>, w<quartic_pair_high_75>, x<quartic_dot_acc_81>
    smull v<quartic_partial_45>.2d, v<add_26>.2s, v<add_12>.s[0]
    smaddl x<quartic_dot_acc_83>, w<quartic_pair_high_73>, w<quartic_pair_74>, x<quartic_dot_acc_82>
    smull2 v<quartic_partial_46>.2d, v<add_26>.4s, v<add_12>.s[0]
    smlal v<quartic_partial_45>.2d, v<quartic_wrapped_42>.2s, v<add_12>.s[1]
    mul w<mul_84>, w<quartic_dot_acc_83>, w<quartic_lane_78>
    smlal2 v<quartic_partial_46>.2d, v<quartic_wrapped_42>.4s, v<add_12>.s[1]
    smsubl x<quartic_corrected_85>, w<mul_84>, w14, x<quartic_dot_acc_83>
    smlal v<quartic_partial_45>.2d, v<quartic_wrapped_43>.2s, v<add_12>.s[2]
    ldp w<column_word_86>, w<column_word_87>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smlal2 v<quartic_partial_46>.2d, v<quartic_wrapped_43>.4s, v<add_12>.s[2]
    smaddl x<twist_rounded_88>, w<quartic_pair_high_77>, w<column_word_87>, x13
    smlal v<quartic_partial_45>.2d, v<quartic_wrapped_44>.2s, v<add_12>.s[3]
    smlal2 v<quartic_partial_46>.2d, v<quartic_wrapped_44>.4s, v<add_12>.s[3]
    asr x<twist_quotient_89>, x<twist_rounded_88>, #31
    uzp1 v<uzp1_47>.4s, v<quartic_partial_45>.4s, v<quartic_partial_46>.4s
    mul w<mul_90>, w<quartic_pair_high_77>, w<column_word_86>
    mul v<mul_48>.4s, v<uzp1_47>.4s, v29.4s
    msub w<msub_91>, w<twist_quotient_89>, w14, w<mul_90>
    smlsl v<quartic_partial_45>.2d, v<mul_48>.2s, v28.2s
    smlsl2 v<quartic_partial_46>.2d, v<mul_48>.4s, v28.4s
    smull x<quartic_dot_92>, w<quartic_pair_70>, w<quartic_pair_76>
    uzp2 v<uzp2_49>.4s, v<quartic_partial_45>.4s, v<quartic_partial_46>.4s
    smaddl x<quartic_dot_acc_93>, w<quartic_pair_high_71>, w<quartic_pair_high_75>, x<quartic_dot_92>
    srshr v<reduce_quotient_50>.4s, v<uzp2_49>.4s, #28
    smaddl x<quartic_dot_acc_94>, w<quartic_pair_72>, w<quartic_pair_74>, x<quartic_dot_acc_93>
    mls v<uzp2_49>.4s, v<reduce_quotient_50>.4s, v28.4s
    smaddl x<quartic_dot_acc_95>, w<quartic_pair_high_73>, w<msub_91>, x<quartic_dot_acc_94>
    ext v<quartic_wrapped_51>.16b, v<zip2_41>.16b, v<sub_27>.16b, #12
    ext v<quartic_wrapped_52>.16b, v<zip2_41>.16b, v<sub_27>.16b, #8
    mul w<mul_96>, w<quartic_dot_acc_95>, w<quartic_lane_78>
    ext v<quartic_wrapped_53>.16b, v<zip2_41>.16b, v<sub_27>.16b, #4
    smsubl x<quartic_corrected_97>, w<mul_96>, w14, x<quartic_dot_acc_95>
    smull v<quartic_partial_54>.2d, v<sub_27>.2s, v<sub_13>.s[0]
    bfxil x<quartic_corrected_85>, x<quartic_corrected_97>, #32, #32
    smull2 v<quartic_partial_55>.2d, v<sub_27>.4s, v<sub_13>.s[0]
    smlal v<quartic_partial_54>.2d, v<quartic_wrapped_51>.2s, v<sub_13>.s[1]
    dup v<scalar_quartic_79>.2d, x<quartic_corrected_85>
    smlal2 v<quartic_partial_55>.2d, v<quartic_wrapped_51>.4s, v<sub_13>.s[1]
    ldp w<column_word_98>, w<column_word_99>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smlal v<quartic_partial_54>.2d, v<quartic_wrapped_52>.2s, v<sub_13>.s[2]
    smaddl x<twist_rounded_100>, w<quartic_pair_76>, w<column_word_99>, x13
    smlal2 v<quartic_partial_55>.2d, v<quartic_wrapped_52>.4s, v<sub_13>.s[2]
    asr x<twist_quotient_101>, x<twist_rounded_100>, #31
    smlal v<quartic_partial_54>.2d, v<quartic_wrapped_53>.2s, v<sub_13>.s[3]
    smlal2 v<quartic_partial_55>.2d, v<quartic_wrapped_53>.4s, v<sub_13>.s[3]
    mul w<mul_102>, w<quartic_pair_76>, w<column_word_98>
    uzp1 v<uzp1_56>.4s, v<quartic_partial_54>.4s, v<quartic_partial_55>.4s
    msub w<msub_103>, w<twist_quotient_101>, w14, w<mul_102>
    mul v<mul_57>.4s, v<uzp1_56>.4s, v29.4s
    smull x<quartic_dot_104>, w<quartic_pair_70>, w<quartic_pair_high_75>
    smlsl v<quartic_partial_54>.2d, v<mul_57>.2s, v28.2s
    smlsl2 v<quartic_partial_55>.2d, v<mul_57>.4s, v28.4s
    smaddl x<quartic_dot_acc_105>, w<quartic_pair_high_71>, w<quartic_pair_74>, x<quartic_dot_104>
    uzp2 v<uzp2_58>.4s, v<quartic_partial_54>.4s, v<quartic_partial_55>.4s
    smaddl x<quartic_dot_acc_106>, w<quartic_pair_72>, w<msub_91>, x<quartic_dot_acc_105>
    srshr v<reduce_quotient_59>.4s, v<uzp2_58>.4s, #28
    smaddl x<quartic_dot_acc_107>, w<quartic_pair_high_73>, w<msub_103>, x<quartic_dot_acc_106>
    mls v<uzp2_58>.4s, v<reduce_quotient_59>.4s, v28.4s
    mul w<mul_108>, w<quartic_dot_acc_107>, w<quartic_lane_78>
    mul v<column_product_60>.4s, v<add_28>.4s, v<input_31>.s[0]
    sqrdmulh v<column_quotient_61>.4s, v<add_28>.4s, v<input_31>.s[1]
    smsubl x<quartic_corrected_109>, w<mul_108>, w14, x<quartic_dot_acc_107>
    mls v<column_product_60>.4s, v<column_quotient_61>.4s, v28.4s
    ldp w<column_word_110>, w<column_word_111>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smull v<quartic_accumulator_62>.2d, v<add_28>.2s, v<add_14>.s[0]
    smaddl x<twist_rounded_112>, w<quartic_pair_high_75>, w<column_word_111>, x13
    smull2 v<quartic_accumulator_63>.2d, v<add_28>.4s, v<add_14>.s[0]
    ext v<quartic_wrapped_64>.16b, v<column_product_60>.16b, v<add_28>.16b, #12
    asr x<twist_quotient_113>, x<twist_rounded_112>, #31
    smlal v<quartic_accumulator_62>.2d, v<quartic_wrapped_64>.2s, v<add_14>.s[1]
    mul w<mul_114>, w<quartic_pair_high_75>, w<column_word_110>
    smlal2 v<quartic_accumulator_63>.2d, v<quartic_wrapped_64>.4s, v<add_14>.s[1]
    msub w<msub_115>, w<twist_quotient_113>, w14, w<mul_114>
    ext v<quartic_wrapped_65>.16b, v<column_product_60>.16b, v<add_28>.16b, #8
    smull x<quartic_dot_116>, w<quartic_pair_70>, w<quartic_pair_74>
    smlal v<quartic_accumulator_62>.2d, v<quartic_wrapped_65>.2s, v<add_14>.s[2]
    smlal2 v<quartic_accumulator_63>.2d, v<quartic_wrapped_65>.4s, v<add_14>.s[2]
    smaddl x<quartic_dot_acc_117>, w<quartic_pair_high_71>, w<msub_91>, x<quartic_dot_116>
    ext v<quartic_wrapped_66>.16b, v<column_product_60>.16b, v<add_28>.16b, #4
    smaddl x<quartic_dot_acc_118>, w<quartic_pair_72>, w<msub_103>, x<quartic_dot_acc_117>
    smlal v<quartic_accumulator_62>.2d, v<quartic_wrapped_66>.2s, v<add_14>.s[3]
    smaddl x<quartic_dot_acc_119>, w<quartic_pair_high_73>, w<msub_115>, x<quartic_dot_acc_118>
    smlal2 v<quartic_accumulator_63>.2d, v<quartic_wrapped_66>.4s, v<add_14>.s[3]
    uzp1 v<uzp1_67>.4s, v<quartic_accumulator_62>.4s, v<quartic_accumulator_63>.4s
    mul w<mul_120>, w<quartic_dot_acc_119>, w<quartic_lane_78>
    mul v<mul_68>.4s, v<uzp1_67>.4s, v29.4s
    smsubl x<quartic_corrected_121>, w<mul_120>, w14, x<quartic_dot_acc_119>
    smlsl v<quartic_accumulator_62>.2d, v<mul_68>.2s, v28.2s
    bfxil x<quartic_corrected_109>, x<quartic_corrected_121>, #32, #32
    smlsl2 v<quartic_accumulator_63>.2d, v<mul_68>.4s, v28.4s
    uzp2 v<uzp2_69>.4s, v<quartic_accumulator_62>.4s, v<quartic_accumulator_63>.4s
    ins v<scalar_quartic_79>.d[0], x<quartic_corrected_109>
    ldr d<input_122>, [x7, #8] // @slothy:reads=[ntt_x7_8]
    add v<add_123>.4s, v<uzp2_49>.4s, v<uzp2_58>.4s
    sub v<sub_124>.4s, v<uzp2_49>.4s, v<uzp2_58>.4s
    add v<add_125>.4s, v<uzp2_69>.4s, v<scalar_quartic_79>.4s
    sub v<sub_126>.4s, v<uzp2_69>.4s, v<scalar_quartic_79>.4s
    add v<add_127>.4s, v<add_123>.4s, v<add_125>.4s
    sub v<sub_128>.4s, v<add_123>.4s, v<add_125>.4s
    mul v<column_product_129>.4s, v<sub_126>.4s, v<input_122>.s[0]
    sqrdmulh v<column_quotient_130>.4s, v<sub_126>.4s, v<input_122>.s[1]
    mls v<column_product_129>.4s, v<column_quotient_130>.4s, v28.4s
    add v<add_131>.4s, v<sub_124>.4s, v<column_product_129>.4s
    sub v<sub_132>.4s, v<sub_124>.4s, v<column_product_129>.4s
    str q<add_127>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_131>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_128>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_132>, [x5, #48] // @slothy:writes=[ntt_x5_48]
slothy_zone12_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_2200
    ret
.Lwntt_spectral_quartic_2220:

    // Use one twist for four quartic terms before a single signed REDC.
slothy_zone13_begin:
    ldr d<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_3>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_4>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_5>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    add v<add_6>.4s, v<input_2>.4s, v<input_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<input_4>.4s
    add v<add_8>.4s, v<input_3>.4s, v<input_5>.4s
    sub v<sub_9>.4s, v<input_3>.4s, v<input_5>.4s
    mul v<column_product_10>.4s, v<sub_9>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_11>.4s, v<sub_9>.4s, v<input_1>.s[1]
    mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s
    add v<add_12>.4s, v<add_6>.4s, v<add_8>.4s
    sub v<sub_13>.4s, v<add_6>.4s, v<add_8>.4s
    add v<add_14>.4s, v<sub_7>.4s, v<column_product_10>.4s
    sub v<sub_15>.4s, v<sub_7>.4s, v<column_product_10>.4s
    ldr q<input_16>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_17>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_18>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_19>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_20>.4s, v<input_16>.4s, v<input_18>.4s
    sub v<sub_21>.4s, v<input_16>.4s, v<input_18>.4s
    add v<add_22>.4s, v<input_17>.4s, v<input_19>.4s
    sub v<sub_23>.4s, v<input_17>.4s, v<input_19>.4s
    mul v<column_product_24>.4s, v<sub_23>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<input_1>.s[1]
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    add v<add_26>.4s, v<add_20>.4s, v<add_22>.4s
    sub v<sub_27>.4s, v<add_20>.4s, v<add_22>.4s
    add v<add_28>.4s, v<sub_21>.4s, v<column_product_24>.4s
    sub v<sub_29>.4s, v<sub_21>.4s, v<column_product_24>.4s
    ldr q<input_30>, [x12] // @slothy:reads=[ntt_x12_0]
    ldr q<input_31>, [x12, #16] // @slothy:reads=[ntt_x12_16]
    mul v<column_product_32>.4s, v<add_26>.4s, v<input_30>.s[0]
    umov x<quartic_pair_65>, v<sub_15>.d[0]
    sqrdmulh v<column_quotient_33>.4s, v<add_26>.4s, v<input_30>.s[1]
    lsr x<quartic_pair_high_66>, x<quartic_pair_65>, #32
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    umov x<quartic_pair_67>, v<sub_15>.d[1]
    smull v<quartic_accumulator_34>.2d, v<add_26>.2s, v<add_12>.s[0]
    lsr x<quartic_pair_high_68>, x<quartic_pair_67>, #32
    smull2 v<quartic_accumulator_35>.2d, v<add_26>.4s, v<add_12>.s[0]
    ext v<quartic_wrapped_36>.16b, v<column_product_32>.16b, v<add_26>.16b, #12
    umov x<quartic_pair_69>, v<sub_29>.d[0]
    smlal v<quartic_accumulator_34>.2d, v<quartic_wrapped_36>.2s, v<add_12>.s[1]
    lsr x<quartic_pair_high_70>, x<quartic_pair_69>, #32
    smlal2 v<quartic_accumulator_35>.2d, v<quartic_wrapped_36>.4s, v<add_12>.s[1]
    umov x<quartic_pair_71>, v<sub_29>.d[1]
    ext v<quartic_wrapped_37>.16b, v<column_product_32>.16b, v<add_26>.16b, #8
    lsr x<quartic_pair_high_72>, x<quartic_pair_71>, #32
    smlal v<quartic_accumulator_34>.2d, v<quartic_wrapped_37>.2s, v<add_12>.s[2]
    umov w<quartic_lane_73>, v29.s[0]
    smlal2 v<quartic_accumulator_35>.2d, v<quartic_wrapped_37>.4s, v<add_12>.s[2]
    ext v<quartic_wrapped_38>.16b, v<column_product_32>.16b, v<add_26>.16b, #4
    smull x<quartic_dot_75>, w<quartic_pair_65>, w<quartic_pair_high_72>
    smlal v<quartic_accumulator_34>.2d, v<quartic_wrapped_38>.2s, v<add_12>.s[3]
    smaddl x<quartic_dot_acc_76>, w<quartic_pair_high_66>, w<quartic_pair_71>, x<quartic_dot_75>
    smlal2 v<quartic_accumulator_35>.2d, v<quartic_wrapped_38>.4s, v<add_12>.s[3]
    smaddl x<quartic_dot_acc_77>, w<quartic_pair_67>, w<quartic_pair_high_70>, x<quartic_dot_acc_76>
    uzp1 v<uzp1_39>.4s, v<quartic_accumulator_34>.4s, v<quartic_accumulator_35>.4s
    smaddl x<quartic_dot_acc_78>, w<quartic_pair_high_68>, w<quartic_pair_69>, x<quartic_dot_acc_77>
    mul v<mul_40>.4s, v<uzp1_39>.4s, v29.4s
    mul w<mul_79>, w<quartic_dot_acc_78>, w<quartic_lane_73>
    smlsl v<quartic_accumulator_34>.2d, v<mul_40>.2s, v28.2s
    smlsl2 v<quartic_accumulator_35>.2d, v<mul_40>.4s, v28.4s
    smsubl x<quartic_corrected_80>, w<mul_79>, w14, x<quartic_dot_acc_78>
    uzp2 v<uzp2_41>.4s, v<quartic_accumulator_34>.4s, v<quartic_accumulator_35>.4s
    ldp w<column_word_81>, w<column_word_82>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    srshr v<reduce_quotient_42>.4s, v<uzp2_41>.4s, #28
    smaddl x<twist_rounded_83>, w<quartic_pair_high_72>, w<column_word_82>, x13
    mls v<uzp2_41>.4s, v<reduce_quotient_42>.4s, v28.4s
    asr x<twist_quotient_84>, x<twist_rounded_83>, #31
    mul v<column_product_43>.4s, v<sub_27>.4s, v<input_30>.s[2]
    sqrdmulh v<column_quotient_44>.4s, v<sub_27>.4s, v<input_30>.s[3]
    mul w<mul_85>, w<quartic_pair_high_72>, w<column_word_81>
    mls v<column_product_43>.4s, v<column_quotient_44>.4s, v28.4s
    msub w<msub_86>, w<twist_quotient_84>, w14, w<mul_85>
    smull v<quartic_accumulator_45>.2d, v<sub_27>.2s, v<sub_13>.s[0]
    smull x<quartic_dot_87>, w<quartic_pair_65>, w<quartic_pair_71>
    smull2 v<quartic_accumulator_46>.2d, v<sub_27>.4s, v<sub_13>.s[0]
    smaddl x<quartic_dot_acc_88>, w<quartic_pair_high_66>, w<quartic_pair_high_70>, x<quartic_dot_87>
    ext v<quartic_wrapped_47>.16b, v<column_product_43>.16b, v<sub_27>.16b, #12
    smaddl x<quartic_dot_acc_89>, w<quartic_pair_67>, w<quartic_pair_69>, x<quartic_dot_acc_88>
    smlal v<quartic_accumulator_45>.2d, v<quartic_wrapped_47>.2s, v<sub_13>.s[1]
    smlal2 v<quartic_accumulator_46>.2d, v<quartic_wrapped_47>.4s, v<sub_13>.s[1]
    smaddl x<quartic_dot_acc_90>, w<quartic_pair_high_68>, w<msub_86>, x<quartic_dot_acc_89>
    ext v<quartic_wrapped_48>.16b, v<column_product_43>.16b, v<sub_27>.16b, #8
    mul w<mul_91>, w<quartic_dot_acc_90>, w<quartic_lane_73>
    smlal v<quartic_accumulator_45>.2d, v<quartic_wrapped_48>.2s, v<sub_13>.s[2]
    smsubl x<quartic_corrected_92>, w<mul_91>, w14, x<quartic_dot_acc_90>
    smlal2 v<quartic_accumulator_46>.2d, v<quartic_wrapped_48>.4s, v<sub_13>.s[2]
    bfxil x<quartic_corrected_80>, x<quartic_corrected_92>, #32, #32
    ext v<quartic_wrapped_49>.16b, v<column_product_43>.16b, v<sub_27>.16b, #4
    dup v<scalar_quartic_74>.2d, x<quartic_corrected_80>
    smlal v<quartic_accumulator_45>.2d, v<quartic_wrapped_49>.2s, v<sub_13>.s[3]
    smlal2 v<quartic_accumulator_46>.2d, v<quartic_wrapped_49>.4s, v<sub_13>.s[3]
    ldp w<column_word_93>, w<column_word_94>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    uzp1 v<uzp1_50>.4s, v<quartic_accumulator_45>.4s, v<quartic_accumulator_46>.4s
    smaddl x<twist_rounded_95>, w<quartic_pair_71>, w<column_word_94>, x13
    mul v<mul_51>.4s, v<uzp1_50>.4s, v29.4s
    asr x<twist_quotient_96>, x<twist_rounded_95>, #31
    smlsl v<quartic_accumulator_45>.2d, v<mul_51>.2s, v28.2s
    mul w<mul_97>, w<quartic_pair_71>, w<column_word_93>
    smlsl2 v<quartic_accumulator_46>.2d, v<mul_51>.4s, v28.4s
    msub w<msub_98>, w<twist_quotient_96>, w14, w<mul_97>
    uzp2 v<uzp2_52>.4s, v<quartic_accumulator_45>.4s, v<quartic_accumulator_46>.4s
    srshr v<reduce_quotient_53>.4s, v<uzp2_52>.4s, #28
    smull x<quartic_dot_99>, w<quartic_pair_65>, w<quartic_pair_high_70>
    mls v<uzp2_52>.4s, v<reduce_quotient_53>.4s, v28.4s
    smaddl x<quartic_dot_acc_100>, w<quartic_pair_high_66>, w<quartic_pair_69>, x<quartic_dot_99>
    mul v<column_product_54>.4s, v<add_28>.4s, v<input_31>.s[0]
    smaddl x<quartic_dot_acc_101>, w<quartic_pair_67>, w<msub_86>, x<quartic_dot_acc_100>
    sqrdmulh v<column_quotient_55>.4s, v<add_28>.4s, v<input_31>.s[1]
    smaddl x<quartic_dot_acc_102>, w<quartic_pair_high_68>, w<msub_98>, x<quartic_dot_acc_101>
    mls v<column_product_54>.4s, v<column_quotient_55>.4s, v28.4s
    smull v<quartic_accumulator_56>.2d, v<add_28>.2s, v<add_14>.s[0]
    mul w<mul_103>, w<quartic_dot_acc_102>, w<quartic_lane_73>
    smull2 v<quartic_accumulator_57>.2d, v<add_28>.4s, v<add_14>.s[0]
    smsubl x<quartic_corrected_104>, w<mul_103>, w14, x<quartic_dot_acc_102>
    ext v<quartic_wrapped_58>.16b, v<column_product_54>.16b, v<add_28>.16b, #12
    ldp w<column_word_105>, w<column_word_106>, [x12, #24] // @slothy:reads=[ntt_x12_24,ntt_x12_28]
    smlal v<quartic_accumulator_56>.2d, v<quartic_wrapped_58>.2s, v<add_14>.s[1]
    smaddl x<twist_rounded_107>, w<quartic_pair_high_70>, w<column_word_106>, x13
    smlal2 v<quartic_accumulator_57>.2d, v<quartic_wrapped_58>.4s, v<add_14>.s[1]
    asr x<twist_quotient_108>, x<twist_rounded_107>, #31
    ext v<quartic_wrapped_59>.16b, v<column_product_54>.16b, v<add_28>.16b, #8
    smlal v<quartic_accumulator_56>.2d, v<quartic_wrapped_59>.2s, v<add_14>.s[2]
    mul w<mul_109>, w<quartic_pair_high_70>, w<column_word_105>
    smlal2 v<quartic_accumulator_57>.2d, v<quartic_wrapped_59>.4s, v<add_14>.s[2]
    msub w<msub_110>, w<twist_quotient_108>, w14, w<mul_109>
    ext v<quartic_wrapped_60>.16b, v<column_product_54>.16b, v<add_28>.16b, #4
    smull x<quartic_dot_111>, w<quartic_pair_65>, w<quartic_pair_69>
    smlal v<quartic_accumulator_56>.2d, v<quartic_wrapped_60>.2s, v<add_14>.s[3]
    smaddl x<quartic_dot_acc_112>, w<quartic_pair_high_66>, w<msub_86>, x<quartic_dot_111>
    smlal2 v<quartic_accumulator_57>.2d, v<quartic_wrapped_60>.4s, v<add_14>.s[3]
    smaddl x<quartic_dot_acc_113>, w<quartic_pair_67>, w<msub_98>, x<quartic_dot_acc_112>
    uzp1 v<uzp1_61>.4s, v<quartic_accumulator_56>.4s, v<quartic_accumulator_57>.4s
    mul v<mul_62>.4s, v<uzp1_61>.4s, v29.4s
    smaddl x<quartic_dot_acc_114>, w<quartic_pair_high_68>, w<msub_110>, x<quartic_dot_acc_113>
    smlsl v<quartic_accumulator_56>.2d, v<mul_62>.2s, v28.2s
    mul w<mul_115>, w<quartic_dot_acc_114>, w<quartic_lane_73>
    smlsl2 v<quartic_accumulator_57>.2d, v<mul_62>.4s, v28.4s
    smsubl x<quartic_corrected_116>, w<mul_115>, w14, x<quartic_dot_acc_114>
    uzp2 v<uzp2_63>.4s, v<quartic_accumulator_56>.4s, v<quartic_accumulator_57>.4s
    bfxil x<quartic_corrected_104>, x<quartic_corrected_116>, #32, #32
    srshr v<reduce_quotient_64>.4s, v<uzp2_63>.4s, #28
    mls v<uzp2_63>.4s, v<reduce_quotient_64>.4s, v28.4s
    ins v<scalar_quartic_74>.d[0], x<quartic_corrected_104>
    ldr d<input_117>, [x7, #8] // @slothy:reads=[ntt_x7_8]
    add v<add_118>.4s, v<uzp2_41>.4s, v<uzp2_52>.4s
    sub v<sub_119>.4s, v<uzp2_41>.4s, v<uzp2_52>.4s
    add v<add_120>.4s, v<uzp2_63>.4s, v<scalar_quartic_74>.4s
    sub v<sub_121>.4s, v<uzp2_63>.4s, v<scalar_quartic_74>.4s
    add v<add_122>.4s, v<add_118>.4s, v<add_120>.4s
    sub v<sub_123>.4s, v<add_118>.4s, v<add_120>.4s
    mul v<column_product_124>.4s, v<sub_121>.4s, v<input_117>.s[0]
    sqrdmulh v<column_quotient_125>.4s, v<sub_121>.4s, v<input_117>.s[1]
    mls v<column_product_124>.4s, v<column_quotient_125>.4s, v28.4s
    add v<add_126>.4s, v<sub_119>.4s, v<column_product_124>.4s
    sub v<sub_127>.4s, v<sub_119>.4s, v<column_product_124>.4s
    str q<add_122>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_126>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_123>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_127>, [x5, #48] // @slothy:writes=[ntt_x5_48]
slothy_zone13_end:
    add x5, x5, #64
    add x8, x8, #64
    add x12, x12, #32
    subs x9, x9, #64
    b.ne .Lwntt_spectral_quartic_2220
    ret
.Lwntt_pack:
    movi v23.2d, #0
    movi v24.2d, #0
.Lwntt_pack_loop:

    // Reconstruct four exact radix-2^64 coefficients with a common CRT basis.
slothy_zone14_begin:
    ldr q<input_1>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x10] // @slothy:reads=[ntt_x10_0]
    ldr q<input_4>, [x12] // @slothy:reads=[ntt_x12_0]
    ldr q<input_5>, [x5] // @slothy:reads=[ntt_x5_0]
    add v<add_6>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_7>.4s, v<add_6>.4s, v<input_3>.4s
    add v<add_8>.4s, v<add_7>.4s, v<input_4>.4s
    add v<add_9>.4s, v<add_8>.4s, v<input_5>.4s
    ldr q<input_10>, [x7] // @slothy:reads=[ntt_x7_0]
    shadd v<shadd_11>.4s, v<input_1>.4s, v<input_2>.4s
    shadd v<shadd_12>.4s, v<input_3>.4s, v<input_4>.4s
    sshr v<half_residue_13>.4s, v<input_5>.4s, #2
    shadd v<shadd_14>.4s, v<shadd_11>.4s, v<shadd_12>.4s
    add v<add_15>.4s, v<shadd_14>.4s, v<half_residue_13>.4s
    add v<add_16>.4s, v<add_15>.4s, v<input_10>.4s
    sshr v<crt_quotient_17>.4s, v<add_16>.4s, #26
    mls v<add_9>.4s, v<crt_quotient_17>.4s, v28.4s
    sshr v<crt_sum_sign_18>.4s, v<add_9>.4s, #31
    zip1 v<zip1_19>.4s, v<add_9>.4s, v<crt_sum_sign_18>.4s
    zip2 v<zip2_20>.4s, v<add_9>.4s, v<crt_sum_sign_18>.4s
    ldr q<input_21>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    ldr q<input_22>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    smull v<crt_chunk_23>.2d, v<add_9>.2s, v<input_21>.s[0]
    smlal v<crt_chunk_23>.2d, v<input_1>.2s, v<input_21>.s[1]
    smlal v<crt_chunk_23>.2d, v<input_2>.2s, v<input_21>.s[2]
    smlal v<crt_chunk_23>.2d, v<input_3>.2s, v<input_21>.s[3]
    smlal v<crt_chunk_23>.2d, v<input_4>.2s, v<input_22>.s[0]
    smull2 v<crt_chunk_24>.2d, v<add_9>.4s, v<input_21>.s[0]
    smlal2 v<crt_chunk_24>.2d, v<input_1>.4s, v<input_21>.s[1]
    smlal2 v<crt_chunk_24>.2d, v<input_2>.4s, v<input_21>.s[2]
    smlal2 v<crt_chunk_24>.2d, v<input_3>.4s, v<input_21>.s[3]
    smlal2 v<crt_chunk_24>.2d, v<input_4>.4s, v<input_22>.s[0]
    shl v<crt_upper_25>.2d, v<zip1_19>.2d, #3
    shl v<crt_upper_26>.2d, v<zip2_20>.2d, #3
    ext v<previous_crt_upper_27>.16b, v23.16b, v<crt_chunk_23>.16b, #8
    ext v<previous_crt_upper_28>.16b, v<crt_chunk_23>.16b, v<crt_chunk_24>.16b, #8
    mov v23.16b, v<crt_chunk_24>.16b
    ldr q<input_29>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_30>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    smlal v<previous_crt_upper_27>.2d, v<add_9>.2s, v<input_29>.s[0]
    smlal v<previous_crt_upper_27>.2d, v<input_1>.2s, v<input_29>.s[1]
    smlal v<previous_crt_upper_27>.2d, v<input_2>.2s, v<input_29>.s[2]
    smlal v<previous_crt_upper_27>.2d, v<input_3>.2s, v<input_29>.s[3]
    smlal v<previous_crt_upper_27>.2d, v<input_4>.2s, v<input_30>.s[0]
    smlal2 v<previous_crt_upper_28>.2d, v<add_9>.4s, v<input_29>.s[0]
    smlal2 v<previous_crt_upper_28>.2d, v<input_1>.4s, v<input_29>.s[1]
    smlal2 v<previous_crt_upper_28>.2d, v<input_2>.4s, v<input_29>.s[2]
    smlal2 v<previous_crt_upper_28>.2d, v<input_3>.4s, v<input_29>.s[3]
    smlal2 v<previous_crt_upper_28>.2d, v<input_4>.4s, v<input_30>.s[0]
    ext v<previous_crt_upper_31>.16b, v24.16b, v<crt_upper_25>.16b, #8
    ext v<previous_crt_upper_32>.16b, v<crt_upper_25>.16b, v<crt_upper_26>.16b, #8
    mov v24.16b, v<crt_upper_26>.16b
    ldr q<input_33>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_34>, [x7, #64] // @slothy:reads=[ntt_x7_64]
    smlal v<previous_crt_upper_31>.2d, v<add_9>.2s, v<input_33>.s[0]
    smlal v<previous_crt_upper_31>.2d, v<input_1>.2s, v<input_33>.s[1]
    smlal v<previous_crt_upper_31>.2d, v<input_2>.2s, v<input_33>.s[2]
    smlal v<previous_crt_upper_31>.2d, v<input_3>.2s, v<input_33>.s[3]
    smlal v<previous_crt_upper_31>.2d, v<input_4>.2s, v<input_34>.s[0]
    smlal2 v<previous_crt_upper_32>.2d, v<add_9>.4s, v<input_33>.s[0]
    smlal2 v<previous_crt_upper_32>.2d, v<input_1>.4s, v<input_33>.s[1]
    smlal2 v<previous_crt_upper_32>.2d, v<input_2>.4s, v<input_33>.s[2]
    smlal2 v<previous_crt_upper_32>.2d, v<input_3>.4s, v<input_33>.s[3]
    smlal2 v<previous_crt_upper_32>.2d, v<input_4>.4s, v<input_34>.s[0]
    umov x<umov_35>, v<previous_crt_upper_27>.d[0]
    umov x<umov_36>, v<previous_crt_upper_31>.d[0]
    umov x<umov_37>, v<zip1_19>.d[0]
    add x<add_38>, x11, x<umov_37>
    add x<umov_35>, x<umov_35>, x<add_38>, asr #13
    add x<umov_36>, x<umov_36>, x<umov_35>, asr #32
    asr x11, x<umov_36>, #19
    bfi x<umov_35>, x<umov_36>, #32, #32
    and x<and_39>, x<add_38>, #8191
    orr x<orr_40>, x<and_39>, x<umov_35>, lsl #13
    str x<orr_40>, [x0, #0] // @slothy:writes=[ntt_x0_0]
    umov x<umov_41>, v<previous_crt_upper_27>.d[1]
    umov x<umov_42>, v<previous_crt_upper_31>.d[1]
    umov x<umov_43>, v<zip1_19>.d[1]
    add x<add_44>, x11, x<umov_43>
    add x<umov_41>, x<umov_41>, x<add_44>, asr #13
    add x<umov_42>, x<umov_42>, x<umov_41>, asr #32
    asr x11, x<umov_42>, #19
    bfi x<umov_41>, x<umov_42>, #32, #32
    and x<and_45>, x<add_44>, #8191
    orr x<orr_46>, x<and_45>, x<umov_41>, lsl #13
    str x<orr_46>, [x0, #8] // @slothy:writes=[ntt_x0_8]
    umov x<umov_47>, v<previous_crt_upper_28>.d[0]
    umov x<umov_48>, v<previous_crt_upper_32>.d[0]
    umov x<umov_49>, v<zip2_20>.d[0]
    add x<add_50>, x11, x<umov_49>
    add x<umov_47>, x<umov_47>, x<add_50>, asr #13
    add x<umov_48>, x<umov_48>, x<umov_47>, asr #32
    asr x11, x<umov_48>, #19
    bfi x<umov_47>, x<umov_48>, #32, #32
    and x<and_51>, x<add_50>, #8191
    orr x<orr_52>, x<and_51>, x<umov_47>, lsl #13
    str x<orr_52>, [x0, #16] // @slothy:writes=[ntt_x0_16]
    umov x<umov_53>, v<previous_crt_upper_28>.d[1]
    umov x<umov_54>, v<previous_crt_upper_32>.d[1]
    umov x<umov_55>, v<zip2_20>.d[1]
    add x<add_56>, x11, x<umov_55>
    add x<umov_53>, x<umov_53>, x<add_56>, asr #13
    add x<umov_54>, x<umov_54>, x<umov_53>, asr #32
    asr x11, x<umov_54>, #19
    bfi x<umov_53>, x<umov_54>, #32, #32
    and x<and_57>, x<add_56>, #8191
    orr x<orr_58>, x<and_57>, x<umov_53>, lsl #13
    str x<orr_58>, [x0, #24] // @slothy:writes=[ntt_x0_24]
slothy_zone14_end:
    add x5, x5, #16
    add x8, x8, #16
    add x6, x6, #16
    add x10, x10, #16
    add x12, x12, #16
    add x0, x0, #32
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.Lwntt_restore_gprs:
    add sp, sp, #6, lsl #12
    ldr x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #96
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    ldp d8, d9, [sp], #64
    ret
.size mul32768, .-mul32768

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word 15311810, 15311810, 15311810, 15311810
    .word 122524393, 122524393, 122524393, 122524393
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1048560, 1048560, 1048560, 1048560
    .word 8390528, 8390528, 8390528, 8390528
    .word 117438592, 117438592, 117438592, 117438592
    .word 120969775, 120969775, 120969775, 120969775
    .word 967994523, 967994523, 967994523, 967994523
    .word -24903556, -24903556, -24903556, -24903556
.Lwntt_f0_256:
    .word 1, 8
    .word 39593842, 316828085
    .word -102773617, -822389712
    .word 49823188, 398682837
    .word -47600907, -380900248
    .word 122985686, 984125749
    .word -51997749, -416083573
    .word 66112528, 529029380
    .word -90670588, -725541836
    .word 111284191, 890490930
    .word -73825164, -590745535
    .word -34809444, -278543555
    .word -133035932, -1064547351
    .word 115504656, 924262895
    .word 62061822, 496615818
    .word 128164980, 1025570220
    .word -69574326, -556730526
    .word 119224607, 954029770
    .word -102579498, -820836380
    .word 120670867, 965602675
    .word -7802111, -62432130
    .word -33165861, -265391680
    .word -47713731, -381803060
    .word 4690923, 37536548
    .word 87759933, 702250909
    .word 91114882, 729097055
    .word 83571649, 668736455
    .word -95727610, -766007891
    .word -46265048, -370210766
    .word -41084242, -328754197
    .word -39264098, -314189489
    .word 6323336, 50599041
    .word -84873119, -679150758
    .word -124918999, -999596030
    .word -84893967, -679317582
    .word -71460019, -571819754
    .word -125976015, -1008054223
    .word 74680748, 597591878
    .word 94135184, 753265372
    .word 75324254, 602741183
    .word -71274504, -570335272
    .word 109254766, 874251565
    .word 99790517, 798519084
    .word 114407843, 915486248
    .word 105312654, 842706968
    .word -118939950, -951751958
    .word 35289455, 282384580
    .word -76707105, -613806693
    .word -18186460, -145527209
    .word 99093252, 792939602
    .word -72061017, -576628912
    .word -121675103, -973638525
    .word 133782759, 1070523426
    .word 100099056, 800987999
    .word -108349160, -867004948
    .word -47317233, -378630302
    .word 48587502, 388794935
    .word 111341228, 890947337
    .word -92744225, -742134983
    .word 70582130, 564794927
    .word 131414476, 1051572536
    .word -67307067, -538588025
    .word -124730815, -998090191
    .word 88552238, 708590897
    .word -75074761, -600744752
    .word 29274521, 234253358
    .word -3179002, -25438226
    .word 78852289, 630972356
    .word -33383981, -267137066
    .word -112472991, -900003652
    .word 46529833, 372329563
    .word 25574347, 204644737
    .word 105446074, 843774589
    .word -102065274, -816721584
    .word 72052889, 576563873
    .word 78462606, 627854130
    .word 42982065, 343940489
    .word -92760331, -742263862
    .word 19095174, 152798696
    .word 97617150, 781127902
    .word -93509205, -748256317
    .word 70982951, 568002278
    .word 119480423, 956076798
    .word 86517113, 692305921
    .word 112745081, 902180904
    .word -131798756, -1054647526
    .word -89995519, -720139965
    .word 115957373, 927885515
    .word -96332896, -770851361
    .word 57801361, 462523807
    .word 47877183, 383110996
    .word -52673254, -421488933
    .word -25800822, -206456980
    .word -76642651, -613290935
    .word 33727019, 269882040
    .word 103143177, 825346914
    .word -82776351, -662372518
    .word 82771912, 662336997
    .word -57538295, -460418765
    .word 40758458, 326147289
    .word -69075086, -552735631
    .word -105996489, -848178984
    .word 36955649, 295717388
    .word -17079898, -136672551
    .word -128108241, -1025116197
    .word 59966873, 479852134
    .word 18533839, 148306919
    .word 11695616, 93587776
    .word -73648196, -589329445
    .word -62045777, -496487427
    .word -76573097, -612734367
    .word -68315815, -546659980
    .word 88202115, 705789229
    .word 126821849, 1014822548
    .word 129001811, 1032266502
    .word 66003795, 528159303
    .word -57620092, -461073301
    .word 71471012, 571907720
    .word 85069259, 680720261
    .word -27685019, -221534237
    .word -130838261, -1046961690
    .word -30748955, -246051710
    .word 5258704, 42079905
    .word -92577793, -740803201
    .word -70516281, -564268007
    .word -130295133, -1042615605
    .word 11699091, 93615583
    .word 109553202, 876639636
.Lwntt_f0_128:
    .word 1, 8
    .word -102773617, -822389712
    .word -47600907, -380900248
    .word -51997749, -416083573
    .word -90670588, -725541836
    .word -73825164, -590745535
    .word -133035932, -1064547351
    .word 62061822, 496615818
    .word -69574326, -556730526
    .word -102579498, -820836380
    .word -7802111, -62432130
    .word -47713731, -381803060
    .word 87759933, 702250909
    .word 83571649, 668736455
    .word -46265048, -370210766
    .word -39264098, -314189489
    .word -84873119, -679150758
    .word -84893967, -679317582
    .word -125976015, -1008054223
    .word 94135184, 753265372
    .word -71274504, -570335272
    .word 99790517, 798519084
    .word 105312654, 842706968
    .word 35289455, 282384580
    .word -18186460, -145527209
    .word -72061017, -576628912
    .word 133782759, 1070523426
    .word -108349160, -867004948
    .word 48587502, 388794935
    .word -92744225, -742134983
    .word 131414476, 1051572536
    .word -124730815, -998090191
    .word -75074761, -600744752
    .word -3179002, -25438226
    .word -33383981, -267137066
    .word 46529833, 372329563
    .word 105446074, 843774589
    .word 72052889, 576563873
    .word 42982065, 343940489
    .word 19095174, 152798696
    .word -93509205, -748256317
    .word 119480423, 956076798
    .word 112745081, 902180904
    .word -89995519, -720139965
    .word -96332896, -770851361
    .word 47877183, 383110996
    .word -25800822, -206456980
    .word 33727019, 269882040
    .word -82776351, -662372518
    .word -57538295, -460418765
    .word -69075086, -552735631
    .word 36955649, 295717388
    .word -128108241, -1025116197
    .word 18533839, 148306919
    .word -73648196, -589329445
    .word -76573097, -612734367
    .word 88202115, 705789229
    .word 129001811, 1032266502
    .word -57620092, -461073301
    .word 85069259, 680720261
    .word -130838261, -1046961690
    .word 5258704, 42079905
    .word -70516281, -564268007
    .word 11699091, 93615583
.Lwntt_f0_64:
    .word 1, 8
    .word -47600907, -380900248
    .word -90670588, -725541836
    .word -133035932, -1064547351
    .word -69574326, -556730526
    .word -7802111, -62432130
    .word 87759933, 702250909
    .word -46265048, -370210766
    .word -84873119, -679150758
    .word -125976015, -1008054223
    .word -71274504, -570335272
    .word 105312654, 842706968
    .word -18186460, -145527209
    .word 133782759, 1070523426
    .word 48587502, 388794935
    .word 131414476, 1051572536
    .word -75074761, -600744752
    .word -33383981, -267137066
    .word 105446074, 843774589
    .word 42982065, 343940489
    .word -93509205, -748256317
    .word 112745081, 902180904
    .word -96332896, -770851361
    .word -25800822, -206456980
    .word -82776351, -662372518
    .word -69075086, -552735631
    .word -128108241, -1025116197
    .word -73648196, -589329445
    .word 88202115, 705789229
    .word -57620092, -461073301
    .word -130838261, -1046961690
    .word -70516281, -564268007
.Lwntt_f0_32:
    .word 1, 8
    .word -90670588, -725541836
    .word -69574326, -556730526
    .word 87759933, 702250909
    .word -84873119, -679150758
    .word -71274504, -570335272
    .word -18186460, -145527209
    .word 48587502, 388794935
    .word -75074761, -600744752
    .word 105446074, 843774589
    .word -93509205, -748256317
    .word -96332896, -770851361
    .word -82776351, -662372518
    .word -128108241, -1025116197
    .word 88202115, 705789229
    .word -130838261, -1046961690
.Lwntt_f0_16:
    .word 1, 8
    .word -69574326, -556730526
    .word -84873119, -679150758
    .word -18186460, -145527209
    .word -75074761, -600744752
    .word -93509205, -748256317
    .word -82776351, -662372518
    .word 88202115, 705789229
.Lwntt_f0_8:
    .word 1, 8
    .word -84873119, -679150758
    .word -75074761, -600744752
    .word -82776351, -662372518
.Lwntt_i0_256:
    .word 1, 8
    .word -109553202, -876639636
    .word -11699091, -93615583
    .word 130295133, 1042615605
    .word 70516281, 564268007
    .word 92577793, 740803201
    .word -5258704, -42079905
    .word 30748955, 246051710
    .word 130838261, 1046961690
    .word 27685019, 221534237
    .word -85069259, -680720261
    .word -71471012, -571907720
    .word 57620092, 461073301
    .word -66003795, -528159303
    .word -129001811, -1032266502
    .word -126821849, -1014822548
    .word -88202115, -705789229
    .word 68315815, 546659980
    .word 76573097, 612734367
    .word 62045777, 496487427
    .word 73648196, 589329445
    .word -11695616, -93587776
    .word -18533839, -148306919
    .word -59966873, -479852134
    .word 128108241, 1025116197
    .word 17079898, 136672551
    .word -36955649, -295717388
    .word 105996489, 848178984
    .word 69075086, 552735631
    .word -40758458, -326147289
    .word 57538295, 460418765
    .word -82771912, -662336997
    .word 82776351, 662372518
    .word -103143177, -825346914
    .word -33727019, -269882040
    .word 76642651, 613290935
    .word 25800822, 206456980
    .word 52673254, 421488933
    .word -47877183, -383110996
    .word -57801361, -462523807
    .word 96332896, 770851361
    .word -115957373, -927885515
    .word 89995519, 720139965
    .word 131798756, 1054647526
    .word -112745081, -902180904
    .word -86517113, -692305921
    .word -119480423, -956076798
    .word -70982951, -568002278
    .word 93509205, 748256317
    .word -97617150, -781127902
    .word -19095174, -152798696
    .word 92760331, 742263862
    .word -42982065, -343940489
    .word -78462606, -627854130
    .word -72052889, -576563873
    .word 102065274, 816721584
    .word -105446074, -843774589
    .word -25574347, -204644737
    .word -46529833, -372329563
    .word 112472991, 900003652
    .word 33383981, 267137066
    .word -78852289, -630972356
    .word 3179002, 25438226
    .word -29274521, -234253358
    .word 75074761, 600744752
    .word -88552238, -708590897
    .word 124730815, 998090191
    .word 67307067, 538588025
    .word -131414476, -1051572536
    .word -70582130, -564794927
    .word 92744225, 742134983
    .word -111341228, -890947337
    .word -48587502, -388794935
    .word 47317233, 378630302
    .word 108349160, 867004948
    .word -100099056, -800987999
    .word -133782759, -1070523426
    .word 121675103, 973638525
    .word 72061017, 576628912
    .word -99093252, -792939602
    .word 18186460, 145527209
    .word 76707105, 613806693
    .word -35289455, -282384580
    .word 118939950, 951751958
    .word -105312654, -842706968
    .word -114407843, -915486248
    .word -99790517, -798519084
    .word -109254766, -874251565
    .word 71274504, 570335272
    .word -75324254, -602741183
    .word -94135184, -753265372
    .word -74680748, -597591878
    .word 125976015, 1008054223
    .word 71460019, 571819754
    .word 84893967, 679317582
    .word 124918999, 999596030
    .word 84873119, 679150758
    .word -6323336, -50599041
    .word 39264098, 314189489
    .word 41084242, 328754197
    .word 46265048, 370210766
    .word 95727610, 766007891
    .word -83571649, -668736455
    .word -91114882, -729097055
    .word -87759933, -702250909
    .word -4690923, -37536548
    .word 47713731, 381803060
    .word 33165861, 265391680
    .word 7802111, 62432130
    .word -120670867, -965602675
    .word 102579498, 820836380
    .word -119224607, -954029770
    .word 69574326, 556730526
    .word -128164980, -1025570220
    .word -62061822, -496615818
    .word -115504656, -924262895
    .word 133035932, 1064547351
    .word 34809444, 278543555
    .word 73825164, 590745535
    .word -111284191, -890490930
    .word 90670588, 725541836
    .word -66112528, -529029380
    .word 51997749, 416083573
    .word -122985686, -984125749
    .word 47600907, 380900248
    .word -49823188, -398682837
    .word 102773617, 822389712
    .word -39593842, -316828085
.Lwntt_i0_128:
    .word 1, 8
    .word -11699091, -93615583
    .word 70516281, 564268007
    .word -5258704, -42079905
    .word 130838261, 1046961690
    .word -85069259, -680720261
    .word 57620092, 461073301
    .word -129001811, -1032266502
    .word -88202115, -705789229
    .word 76573097, 612734367
    .word 73648196, 589329445
    .word -18533839, -148306919
    .word 128108241, 1025116197
    .word -36955649, -295717388
    .word 69075086, 552735631
    .word 57538295, 460418765
    .word 82776351, 662372518
    .word -33727019, -269882040
    .word 25800822, 206456980
    .word -47877183, -383110996
    .word 96332896, 770851361
    .word 89995519, 720139965
    .word -112745081, -902180904
    .word -119480423, -956076798
    .word 93509205, 748256317
    .word -19095174, -152798696
    .word -42982065, -343940489
    .word -72052889, -576563873
    .word -105446074, -843774589
    .word -46529833, -372329563
    .word 33383981, 267137066
    .word 3179002, 25438226
    .word 75074761, 600744752
    .word 124730815, 998090191
    .word -131414476, -1051572536
    .word 92744225, 742134983
    .word -48587502, -388794935
    .word 108349160, 867004948
    .word -133782759, -1070523426
    .word 72061017, 576628912
    .word 18186460, 145527209
    .word -35289455, -282384580
    .word -105312654, -842706968
    .word -99790517, -798519084
    .word 71274504, 570335272
    .word -94135184, -753265372
    .word 125976015, 1008054223
    .word 84893967, 679317582
    .word 84873119, 679150758
    .word 39264098, 314189489
    .word 46265048, 370210766
    .word -83571649, -668736455
    .word -87759933, -702250909
    .word 47713731, 381803060
    .word 7802111, 62432130
    .word 102579498, 820836380
    .word 69574326, 556730526
    .word -62061822, -496615818
    .word 133035932, 1064547351
    .word 73825164, 590745535
    .word 90670588, 725541836
    .word 51997749, 416083573
    .word 47600907, 380900248
    .word 102773617, 822389712
.Lwntt_i0_64:
    .word 1, 8
    .word 70516281, 564268007
    .word 130838261, 1046961690
    .word 57620092, 461073301
    .word -88202115, -705789229
    .word 73648196, 589329445
    .word 128108241, 1025116197
    .word 69075086, 552735631
    .word 82776351, 662372518
    .word 25800822, 206456980
    .word 96332896, 770851361
    .word -112745081, -902180904
    .word 93509205, 748256317
    .word -42982065, -343940489
    .word -105446074, -843774589
    .word 33383981, 267137066
    .word 75074761, 600744752
    .word -131414476, -1051572536
    .word -48587502, -388794935
    .word -133782759, -1070523426
    .word 18186460, 145527209
    .word -105312654, -842706968
    .word 71274504, 570335272
    .word 125976015, 1008054223
    .word 84873119, 679150758
    .word 46265048, 370210766
    .word -87759933, -702250909
    .word 7802111, 62432130
    .word 69574326, 556730526
    .word 133035932, 1064547351
    .word 90670588, 725541836
    .word 47600907, 380900248
.Lwntt_i0_32:
    .word 1, 8
    .word 130838261, 1046961690
    .word -88202115, -705789229
    .word 128108241, 1025116197
    .word 82776351, 662372518
    .word 96332896, 770851361
    .word 93509205, 748256317
    .word -105446074, -843774589
    .word 75074761, 600744752
    .word -48587502, -388794935
    .word 18186460, 145527209
    .word 71274504, 570335272
    .word 84873119, 679150758
    .word -87759933, -702250909
    .word 69574326, 556730526
    .word 90670588, 725541836
.Lwntt_i0_16:
    .word 1, 8
    .word -88202115, -705789229
    .word 82776351, 662372518
    .word 93509205, 748256317
    .word 75074761, 600744752
    .word 18186460, 145527209
    .word 84873119, 679150758
    .word 69574326, 556730526
.Lwntt_i0_8:
    .word 1, 8
    .word 82776351, 662372518
    .word 75074761, 600744752
    .word 84873119, 679150758
.Lwntt_bottom0:
    .word -75074761, -600744752
    .word 75074761, 600744752
.Lwntt_quartic_twists0:
    .word 1, 8
    .word -1, -8
    .word -75074761, -600744752
    .word 75074761, 600744752
    .word -84873119, -679150758
    .word 84873119, 679150758
    .word -82776351, -662372518
    .word 82776351, 662372518
    .word -69574326, -556730526
    .word 69574326, 556730526
    .word -93509205, -748256317
    .word 93509205, 748256317
    .word -18186460, -145527209
    .word 18186460, 145527209
    .word 88202115, 705789229
    .word -88202115, -705789229
    .word -90670588, -725541836
    .word 90670588, 725541836
    .word 105446074, 843774589
    .word -105446074, -843774589
    .word -71274504, -570335272
    .word 71274504, 570335272
    .word -128108241, -1025116197
    .word 128108241, 1025116197
    .word 87759933, 702250909
    .word -87759933, -702250909
    .word -96332896, -770851361
    .word 96332896, 770851361
    .word 48587502, 388794935
    .word -48587502, -388794935
    .word -130838261, -1046961690
    .word 130838261, 1046961690
    .word -47600907, -380900248
    .word 47600907, 380900248
    .word -33383981, -267137066
    .word 33383981, 267137066
    .word -125976015, -1008054223
    .word 125976015, 1008054223
    .word -69075086, -552735631
    .word 69075086, 552735631
    .word -7802111, -62432130
    .word 7802111, 62432130
    .word 112745081, 902180904
    .word -112745081, -902180904
    .word 133782759, 1070523426
    .word -133782759, -1070523426
    .word -57620092, -461073301
    .word 57620092, 461073301
    .word -133035932, -1064547351
    .word 133035932, 1064547351
    .word 42982065, 343940489
    .word -42982065, -343940489
    .word 105312654, 842706968
    .word -105312654, -842706968
    .word -73648196, -589329445
    .word 73648196, 589329445
    .word -46265048, -370210766
    .word 46265048, 370210766
    .word -25800822, -206456980
    .word 25800822, 206456980
    .word 131414476, 1051572536
    .word -131414476, -1051572536
    .word -70516281, -564268007
    .word 70516281, 564268007
    .word -102773617, -822389712
    .word 102773617, 822389712
    .word -3179002, -25438226
    .word 3179002, 25438226
    .word -84893967, -679317582
    .word 84893967, 679317582
    .word -57538295, -460418765
    .word 57538295, 460418765
    .word -102579498, -820836380
    .word 102579498, 820836380
    .word 119480423, 956076798
    .word -119480423, -956076798
    .word -72061017, -576628912
    .word 72061017, 576628912
    .word 129001811, 1032266502
    .word -129001811, -1032266502
    .word -73825164, -590745535
    .word 73825164, 590745535
    .word 72052889, 576563873
    .word -72052889, -576563873
    .word 99790517, 798519084
    .word -99790517, -798519084
    .word 18533839, 148306919
    .word -18533839, -148306919
    .word 83571649, 668736455
    .word -83571649, -668736455
    .word 47877183, 383110996
    .word -47877183, -383110996
    .word -92744225, -742134983
    .word 92744225, 742134983
    .word 5258704, 42079905
    .word -5258704, -42079905
    .word -51997749, -416083573
    .word 51997749, 416083573
    .word 46529833, 372329563
    .word -46529833, -372329563
    .word 94135184, 753265372
    .word -94135184, -753265372
    .word 36955649, 295717388
    .word -36955649, -295717388
    .word -47713731, -381803060
    .word 47713731, 381803060
    .word -89995519, -720139965
    .word 89995519, 720139965
    .word -108349160, -867004948
    .word 108349160, 867004948
    .word 85069259, 680720261
    .word -85069259, -680720261
    .word 62061822, 496615818
    .word -62061822, -496615818
    .word 19095174, 152798696
    .word -19095174, -152798696
    .word 35289455, 282384580
    .word -35289455, -282384580
    .word -76573097, -612734367
    .word 76573097, 612734367
    .word -39264098, -314189489
    .word 39264098, 314189489
    .word 33727019, 269882040
    .word -33727019, -269882040
    .word -124730815, -998090191
    .word 124730815, 998090191
    .word 11699091, 93615583
    .word -11699091, -93615583
    .word 39593842, 316828085
    .word -39593842, -316828085
    .word 29274521, 234253358
    .word -29274521, -234253358
    .word -124918999, -999596030
    .word 124918999, 999596030
    .word 82771912, 662336997
    .word -82771912, -662336997
    .word 119224607, 954029770
    .word -119224607, -954029770
    .word 70982951, 568002278
    .word -70982951, -568002278
    .word 99093252, 792939602
    .word -99093252, -792939602
    .word 126821849, 1014822548
    .word -126821849, -1014822548
    .word 111284191, 890490930
    .word -111284191, -890490930
    .word -102065274, -816721584
    .word 102065274, 816721584
    .word 109254766, 874251565
    .word -109254766, -874251565
    .word 59966873, 479852134
    .word -59966873, -479852134
    .word 91114882, 729097055
    .word -91114882, -729097055
    .word 57801361, 462523807
    .word -57801361, -462523807
    .word 111341228, 890947337
    .word -111341228, -890947337
    .word -30748955, -246051710
    .word 30748955, 246051710
    .word 122985686, 984125749
    .word -122985686, -984125749
    .word -112472991, -900003652
    .word 112472991, 900003652
    .word 74680748, 597591878
    .word -74680748, -597591878
    .word -105996489, -848178984
    .word 105996489, 848178984
    .word -33165861, -265391680
    .word 33165861, 265391680
    .word -131798756, -1054647526
    .word 131798756, 1054647526
    .word 100099056, 800987999
    .word -100099056, -800987999
    .word 71471012, 571907720
    .word -71471012, -571907720
    .word 115504656, 924262895
    .word -115504656, -924262895
    .word -92760331, -742263862
    .word 92760331, 742263862
    .word -118939950, -951751958
    .word 118939950, 951751958
    .word -62045777, -496487427
    .word 62045777, 496487427
    .word -41084242, -328754197
    .word 41084242, 328754197
    .word -76642651, -613290935
    .word 76642651, 613290935
    .word -67307067, -538588025
    .word 67307067, 538588025
    .word -130295133, -1042615605
    .word 130295133, 1042615605
    .word 49823188, 398682837
    .word -49823188, -398682837
    .word 78852289, 630972356
    .word -78852289, -630972356
    .word -71460019, -571819754
    .word 71460019, 571819754
    .word 40758458, 326147289
    .word -40758458, -326147289
    .word 120670867, 965602675
    .word -120670867, -965602675
    .word 86517113, 692305921
    .word -86517113, -692305921
    .word -121675103, -973638525
    .word 121675103, 973638525
    .word 66003795, 528159303
    .word -66003795, -528159303
    .word -34809444, -278543555
    .word 34809444, 278543555
    .word 78462606, 627854130
    .word -78462606, -627854130
    .word 114407843, 915486248
    .word -114407843, -915486248
    .word 11695616, 93587776
    .word -11695616, -93587776
    .word -95727610, -766007891
    .word 95727610, 766007891
    .word -52673254, -421488933
    .word 52673254, 421488933
    .word 70582130, 564794927
    .word -70582130, -564794927
    .word -92577793, -740803201
    .word 92577793, 740803201
    .word 66112528, 529029380
    .word -66112528, -529029380
    .word 25574347, 204644737
    .word -25574347, -204644737
    .word 75324254, 602741183
    .word -75324254, -602741183
    .word -17079898, -136672551
    .word 17079898, 136672551
    .word 4690923, 37536548
    .word -4690923, -37536548
    .word 115957373, 927885515
    .word -115957373, -927885515
    .word -47317233, -378630302
    .word 47317233, 378630302
    .word -27685019, -221534237
    .word 27685019, 221534237
    .word 128164980, 1025570220
    .word -128164980, -1025570220
    .word 97617150, 781127902
    .word -97617150, -781127902
    .word -76707105, -613806693
    .word 76707105, 613806693
    .word -68315815, -546659980
    .word 68315815, 546659980
    .word 6323336, 50599041
    .word -6323336, -50599041
    .word 103143177, 825346914
    .word -103143177, -825346914
    .word 88552238, 708590897
    .word -88552238, -708590897
    .word 109553202, 876639636
    .word -109553202, -876639636
.Lwntt_constants1:
    .word 268361729, 268361729, 268361729, 268361729
    .word 872488961, 872488961, 872488961, 872488961
    .word -109881134, -109881134, -109881134, -109881134
    .word -879290573, -879290573, -879290573, -879290573
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 1179632, 1179632, 1179632, 1179632
    .word 9439649, 9439649, 9439649, 9439649
    .word -96135585, -96135585, -96135585, -96135585
    .word -50032230, -50032230, -50032230, -50032230
    .word -400367803, -400367803, -400367803, -400367803
    .word 26020232, 26020232, 26020232, 26020232
.Lwntt_f1_256:
    .word 1, 8
    .word 38966950, 311821243
    .word 57851291, 462937476
    .word -75049144, -600558098
    .word 7876743, 63031256
    .word 95419867, 763568654
    .word -74587161, -596861219
    .word 103195544, 825791159
    .word -4562919, -36513381
    .word 27021900, 216234590
    .word 39511673, 316180224
    .word -87560843, -700679189
    .word -59013034, -472233973
    .word -103003154, -824251616
    .word -97187925, -777717003
    .word -51494956, -412072826
    .word -78220446, -625935484
    .word 55462950, 443825499
    .word 66429461, 531581689
    .word 117471452, 940029799
    .word -49536793, -396403218
    .word 2724105, 21798827
    .word 118147258, 945437733
    .word -19030134, -152282897
    .word -26199714, -209655295
    .word -55413909, -443433063
    .word -92106720, -737056196
    .word 115853220, 927080387
    .word -122782605, -982530696
    .word 108101327, 865048205
    .word -55918284, -447469171
    .word -39566197, -316616536
    .word 73387536, 587261582
    .word 98985216, 792099282
    .word 102886818, 823320673
    .word 4418993, 35361656
    .word 107506771, 860290451
    .word 114945544, 919816984
    .word 51067937, 408655735
    .word -49156688, -393361543
    .word 114706887, 917907203
    .word 123038553, 984578843
    .word 9520717, 76186661
    .word 119749577, 958259806
    .word -111265682, -890370000
    .word 29921580, 239438403
    .word -102375674, -819230397
    .word -89254573, -714232751
    .word -9414919, -75340044
    .word -67254375, -538182814
    .word -132164132, -1057603532
    .word -60782569, -486394142
    .word -85498686, -684177400
    .word 88821917, 710770552
    .word 13596686, 108803371
    .word -79164149, -633487182
    .word -101151488, -809434219
    .word 66259732, 530223484
    .word 70826107, 566764520
    .word -4004551, -32045209
    .word -38942633, -311626654
    .word -83793240, -670530084
    .word 92708973, 741875543
    .word -118154191, -945493212
    .word 101426887, 811638016
    .word -124377663, -995294666
    .word 17736730, 141932822
    .word -39921512, -319459837
    .word 118232583, 946120520
    .word 102518035, 820369598
    .word -110438365, -883749646
    .word 23951689, 191666154
    .word 13220339, 105791768
    .word -10491136, -83952146
    .word -73891695, -591295962
    .word 51202908, 409735800
    .word 5886820, 47107498
    .word 108437464, 867738040
    .word -21515166, -172168615
    .word -107770128, -862397885
    .word 86881995, 695246913
    .word 106928693, 855664556
    .word -74767754, -598306360
    .word -73947968, -591746270
    .word 47713217, 381810602
    .word 36322876, 290662840
    .word -127973226, -1024067073
    .word 64102303, 512959311
    .word -20110258, -160926263
    .word -115610341, -925136821
    .word 63535012, 508419736
    .word -127801520, -1022693047
    .word 128591575, 1029015224
    .word -15736747, -125928563
    .word -42065154, -336613684
    .word 4454410, 35645070
    .word 15602674, 124855684
    .word 92317976, 738746708
    .word -109901095, -879450305
    .word 93613712, 749115444
    .word 120883129, 967330714
    .word -45944037, -367653274
    .word 67715314, 541871339
    .word 68608212, 549016486
    .word -54558996, -436591880
    .word -91572514, -732781374
    .word -56611881, -453019472
    .word 115627430, 925273571
    .word 37223889, 297872924
    .word 103903783, 831458628
    .word 125651229, 1005485993
    .word -96190084, -769732082
    .word 106306913, 850688950
    .word 93764011, 750318166
    .word 88127483, 705213554
    .word 25222372, 201834411
    .word 36614586, 292997161
    .word -76743979, -614120503
    .word -63128252, -505164762
    .word 75583593, 604834865
    .word -104033509, -832496721
    .word -22317756, -178591099
    .word 15365303, 122956194
    .word 92142969, 737346267
    .word 9337603, 74721347
    .word -72682071, -581616312
    .word 86686419, 693681875
    .word 43095635, 344859797
.Lwntt_f1_128:
    .word 1, 8
    .word 57851291, 462937476
    .word 7876743, 63031256
    .word -74587161, -596861219
    .word -4562919, -36513381
    .word 39511673, 316180224
    .word -59013034, -472233973
    .word -97187925, -777717003
    .word -78220446, -625935484
    .word 66429461, 531581689
    .word -49536793, -396403218
    .word 118147258, 945437733
    .word -26199714, -209655295
    .word -92106720, -737056196
    .word -122782605, -982530696
    .word -55918284, -447469171
    .word 73387536, 587261582
    .word 102886818, 823320673
    .word 107506771, 860290451
    .word 51067937, 408655735
    .word 114706887, 917907203
    .word 9520717, 76186661
    .word -111265682, -890370000
    .word -102375674, -819230397
    .word -9414919, -75340044
    .word -132164132, -1057603532
    .word -85498686, -684177400
    .word 13596686, 108803371
    .word -101151488, -809434219
    .word 70826107, 566764520
    .word -38942633, -311626654
    .word 92708973, 741875543
    .word 101426887, 811638016
    .word 17736730, 141932822
    .word 118232583, 946120520
    .word -110438365, -883749646
    .word 13220339, 105791768
    .word -73891695, -591295962
    .word 5886820, 47107498
    .word -21515166, -172168615
    .word 86881995, 695246913
    .word -74767754, -598306360
    .word 47713217, 381810602
    .word -127973226, -1024067073
    .word -20110258, -160926263
    .word 63535012, 508419736
    .word 128591575, 1029015224
    .word -42065154, -336613684
    .word 15602674, 124855684
    .word -109901095, -879450305
    .word 120883129, 967330714
    .word 67715314, 541871339
    .word -54558996, -436591880
    .word -56611881, -453019472
    .word 37223889, 297872924
    .word 125651229, 1005485993
    .word 106306913, 850688950
    .word 88127483, 705213554
    .word 36614586, 292997161
    .word -63128252, -505164762
    .word -104033509, -832496721
    .word 15365303, 122956194
    .word 9337603, 74721347
    .word 86686419, 693681875
.Lwntt_f1_64:
    .word 1, 8
    .word 7876743, 63031256
    .word -4562919, -36513381
    .word -59013034, -472233973
    .word -78220446, -625935484
    .word -49536793, -396403218
    .word -26199714, -209655295
    .word -122782605, -982530696
    .word 73387536, 587261582
    .word 107506771, 860290451
    .word 114706887, 917907203
    .word -111265682, -890370000
    .word -9414919, -75340044
    .word -85498686, -684177400
    .word -101151488, -809434219
    .word -38942633, -311626654
    .word 101426887, 811638016
    .word 118232583, 946120520
    .word 13220339, 105791768
    .word 5886820, 47107498
    .word 86881995, 695246913
    .word 47713217, 381810602
    .word -20110258, -160926263
    .word 128591575, 1029015224
    .word 15602674, 124855684
    .word 120883129, 967330714
    .word -54558996, -436591880
    .word 37223889, 297872924
    .word 106306913, 850688950
    .word 36614586, 292997161
    .word -104033509, -832496721
    .word 9337603, 74721347
.Lwntt_f1_32:
    .word 1, 8
    .word -4562919, -36513381
    .word -78220446, -625935484
    .word -26199714, -209655295
    .word 73387536, 587261582
    .word 114706887, 917907203
    .word -9414919, -75340044
    .word -101151488, -809434219
    .word 101426887, 811638016
    .word 13220339, 105791768
    .word 86881995, 695246913
    .word -20110258, -160926263
    .word 15602674, 124855684
    .word -54558996, -436591880
    .word 106306913, 850688950
    .word -104033509, -832496721
.Lwntt_f1_16:
    .word 1, 8
    .word -78220446, -625935484
    .word 73387536, 587261582
    .word -9414919, -75340044
    .word 101426887, 811638016
    .word 86881995, 695246913
    .word 15602674, 124855684
    .word 106306913, 850688950
.Lwntt_f1_8:
    .word 1, 8
    .word 73387536, 587261582
    .word 101426887, 811638016
    .word 15602674, 124855684
.Lwntt_i1_256:
    .word 1, 8
    .word -43095635, -344859797
    .word -86686419, -693681875
    .word 72682071, 581616312
    .word -9337603, -74721347
    .word -92142969, -737346267
    .word -15365303, -122956194
    .word 22317756, 178591099
    .word 104033509, 832496721
    .word -75583593, -604834865
    .word 63128252, 505164762
    .word 76743979, 614120503
    .word -36614586, -292997161
    .word -25222372, -201834411
    .word -88127483, -705213554
    .word -93764011, -750318166
    .word -106306913, -850688950
    .word 96190084, 769732082
    .word -125651229, -1005485993
    .word -103903783, -831458628
    .word -37223889, -297872924
    .word -115627430, -925273571
    .word 56611881, 453019472
    .word 91572514, 732781374
    .word 54558996, 436591880
    .word -68608212, -549016486
    .word -67715314, -541871339
    .word 45944037, 367653274
    .word -120883129, -967330714
    .word -93613712, -749115444
    .word 109901095, 879450305
    .word -92317976, -738746708
    .word -15602674, -124855684
    .word -4454410, -35645070
    .word 42065154, 336613684
    .word 15736747, 125928563
    .word -128591575, -1029015224
    .word 127801520, 1022693047
    .word -63535012, -508419736
    .word 115610341, 925136821
    .word 20110258, 160926263
    .word -64102303, -512959311
    .word 127973226, 1024067073
    .word -36322876, -290662840
    .word -47713217, -381810602
    .word 73947968, 591746270
    .word 74767754, 598306360
    .word -106928693, -855664556
    .word -86881995, -695246913
    .word 107770128, 862397885
    .word 21515166, 172168615
    .word -108437464, -867738040
    .word -5886820, -47107498
    .word -51202908, -409735800
    .word 73891695, 591295962
    .word 10491136, 83952146
    .word -13220339, -105791768
    .word -23951689, -191666154
    .word 110438365, 883749646
    .word -102518035, -820369598
    .word -118232583, -946120520
    .word 39921512, 319459837
    .word -17736730, -141932822
    .word 124377663, 995294666
    .word -101426887, -811638016
    .word 118154191, 945493212
    .word -92708973, -741875543
    .word 83793240, 670530084
    .word 38942633, 311626654
    .word 4004551, 32045209
    .word -70826107, -566764520
    .word -66259732, -530223484
    .word 101151488, 809434219
    .word 79164149, 633487182
    .word -13596686, -108803371
    .word -88821917, -710770552
    .word 85498686, 684177400
    .word 60782569, 486394142
    .word 132164132, 1057603532
    .word 67254375, 538182814
    .word 9414919, 75340044
    .word 89254573, 714232751
    .word 102375674, 819230397
    .word -29921580, -239438403
    .word 111265682, 890370000
    .word -119749577, -958259806
    .word -9520717, -76186661
    .word -123038553, -984578843
    .word -114706887, -917907203
    .word 49156688, 393361543
    .word -51067937, -408655735
    .word -114945544, -919816984
    .word -107506771, -860290451
    .word -4418993, -35361656
    .word -102886818, -823320673
    .word -98985216, -792099282
    .word -73387536, -587261582
    .word 39566197, 316616536
    .word 55918284, 447469171
    .word -108101327, -865048205
    .word 122782605, 982530696
    .word -115853220, -927080387
    .word 92106720, 737056196
    .word 55413909, 443433063
    .word 26199714, 209655295
    .word 19030134, 152282897
    .word -118147258, -945437733
    .word -2724105, -21798827
    .word 49536793, 396403218
    .word -117471452, -940029799
    .word -66429461, -531581689
    .word -55462950, -443825499
    .word 78220446, 625935484
    .word 51494956, 412072826
    .word 97187925, 777717003
    .word 103003154, 824251616
    .word 59013034, 472233973
    .word 87560843, 700679189
    .word -39511673, -316180224
    .word -27021900, -216234590
    .word 4562919, 36513381
    .word -103195544, -825791159
    .word 74587161, 596861219
    .word -95419867, -763568654
    .word -7876743, -63031256
    .word 75049144, 600558098
    .word -57851291, -462937476
    .word -38966950, -311821243
.Lwntt_i1_128:
    .word 1, 8
    .word -86686419, -693681875
    .word -9337603, -74721347
    .word -15365303, -122956194
    .word 104033509, 832496721
    .word 63128252, 505164762
    .word -36614586, -292997161
    .word -88127483, -705213554
    .word -106306913, -850688950
    .word -125651229, -1005485993
    .word -37223889, -297872924
    .word 56611881, 453019472
    .word 54558996, 436591880
    .word -67715314, -541871339
    .word -120883129, -967330714
    .word 109901095, 879450305
    .word -15602674, -124855684
    .word 42065154, 336613684
    .word -128591575, -1029015224
    .word -63535012, -508419736
    .word 20110258, 160926263
    .word 127973226, 1024067073
    .word -47713217, -381810602
    .word 74767754, 598306360
    .word -86881995, -695246913
    .word 21515166, 172168615
    .word -5886820, -47107498
    .word 73891695, 591295962
    .word -13220339, -105791768
    .word 110438365, 883749646
    .word -118232583, -946120520
    .word -17736730, -141932822
    .word -101426887, -811638016
    .word -92708973, -741875543
    .word 38942633, 311626654
    .word -70826107, -566764520
    .word 101151488, 809434219
    .word -13596686, -108803371
    .word 85498686, 684177400
    .word 132164132, 1057603532
    .word 9414919, 75340044
    .word 102375674, 819230397
    .word 111265682, 890370000
    .word -9520717, -76186661
    .word -114706887, -917907203
    .word -51067937, -408655735
    .word -107506771, -860290451
    .word -102886818, -823320673
    .word -73387536, -587261582
    .word 55918284, 447469171
    .word 122782605, 982530696
    .word 92106720, 737056196
    .word 26199714, 209655295
    .word -118147258, -945437733
    .word 49536793, 396403218
    .word -66429461, -531581689
    .word 78220446, 625935484
    .word 97187925, 777717003
    .word 59013034, 472233973
    .word -39511673, -316180224
    .word 4562919, 36513381
    .word 74587161, 596861219
    .word -7876743, -63031256
    .word -57851291, -462937476
.Lwntt_i1_64:
    .word 1, 8
    .word -9337603, -74721347
    .word 104033509, 832496721
    .word -36614586, -292997161
    .word -106306913, -850688950
    .word -37223889, -297872924
    .word 54558996, 436591880
    .word -120883129, -967330714
    .word -15602674, -124855684
    .word -128591575, -1029015224
    .word 20110258, 160926263
    .word -47713217, -381810602
    .word -86881995, -695246913
    .word -5886820, -47107498
    .word -13220339, -105791768
    .word -118232583, -946120520
    .word -101426887, -811638016
    .word 38942633, 311626654
    .word 101151488, 809434219
    .word 85498686, 684177400
    .word 9414919, 75340044
    .word 111265682, 890370000
    .word -114706887, -917907203
    .word -107506771, -860290451
    .word -73387536, -587261582
    .word 122782605, 982530696
    .word 26199714, 209655295
    .word 49536793, 396403218
    .word 78220446, 625935484
    .word 59013034, 472233973
    .word 4562919, 36513381
    .word -7876743, -63031256
.Lwntt_i1_32:
    .word 1, 8
    .word 104033509, 832496721
    .word -106306913, -850688950
    .word 54558996, 436591880
    .word -15602674, -124855684
    .word 20110258, 160926263
    .word -86881995, -695246913
    .word -13220339, -105791768
    .word -101426887, -811638016
    .word 101151488, 809434219
    .word 9414919, 75340044
    .word -114706887, -917907203
    .word -73387536, -587261582
    .word 26199714, 209655295
    .word 78220446, 625935484
    .word 4562919, 36513381
.Lwntt_i1_16:
    .word 1, 8
    .word -106306913, -850688950
    .word -15602674, -124855684
    .word -86881995, -695246913
    .word -101426887, -811638016
    .word 9414919, 75340044
    .word -73387536, -587261582
    .word 78220446, 625935484
.Lwntt_i1_8:
    .word 1, 8
    .word -15602674, -124855684
    .word -101426887, -811638016
    .word -73387536, -587261582
.Lwntt_bottom1:
    .word 101426887, 811638016
    .word -101426887, -811638016
.Lwntt_quartic_twists1:
    .word 1, 8
    .word -1, -8
    .word 101426887, 811638016
    .word -101426887, -811638016
    .word 73387536, 587261582
    .word -73387536, -587261582
    .word 15602674, 124855684
    .word -15602674, -124855684
    .word -78220446, -625935484
    .word 78220446, 625935484
    .word 86881995, 695246913
    .word -86881995, -695246913
    .word -9414919, -75340044
    .word 9414919, 75340044
    .word 106306913, 850688950
    .word -106306913, -850688950
    .word -4562919, -36513381
    .word 4562919, 36513381
    .word 13220339, 105791768
    .word -13220339, -105791768
    .word 114706887, 917907203
    .word -114706887, -917907203
    .word -54558996, -436591880
    .word 54558996, 436591880
    .word -26199714, -209655295
    .word 26199714, 209655295
    .word -20110258, -160926263
    .word 20110258, 160926263
    .word -101151488, -809434219
    .word 101151488, 809434219
    .word -104033509, -832496721
    .word 104033509, 832496721
    .word 7876743, 63031256
    .word -7876743, -63031256
    .word 118232583, 946120520
    .word -118232583, -946120520
    .word 107506771, 860290451
    .word -107506771, -860290451
    .word 120883129, 967330714
    .word -120883129, -967330714
    .word -49536793, -396403218
    .word 49536793, 396403218
    .word 47713217, 381810602
    .word -47713217, -381810602
    .word -85498686, -684177400
    .word 85498686, 684177400
    .word 36614586, 292997161
    .word -36614586, -292997161
    .word -59013034, -472233973
    .word 59013034, 472233973
    .word 5886820, 47107498
    .word -5886820, -47107498
    .word -111265682, -890370000
    .word 111265682, 890370000
    .word 37223889, 297872924
    .word -37223889, -297872924
    .word -122782605, -982530696
    .word 122782605, 982530696
    .word 128591575, 1029015224
    .word -128591575, -1029015224
    .word -38942633, -311626654
    .word 38942633, 311626654
    .word 9337603, 74721347
    .word -9337603, -74721347
    .word 57851291, 462937476
    .word -57851291, -462937476
    .word 17736730, 141932822
    .word -17736730, -141932822
    .word 102886818, 823320673
    .word -102886818, -823320673
    .word -109901095, -879450305
    .word 109901095, 879450305
    .word 66429461, 531581689
    .word -66429461, -531581689
    .word -74767754, -598306360
    .word 74767754, 598306360
    .word -132164132, -1057603532
    .word 132164132, 1057603532
    .word 88127483, 705213554
    .word -88127483, -705213554
    .word 39511673, 316180224
    .word -39511673, -316180224
    .word -73891695, -591295962
    .word 73891695, 591295962
    .word 9520717, 76186661
    .word -9520717, -76186661
    .word -56611881, -453019472
    .word 56611881, 453019472
    .word -92106720, -737056196
    .word 92106720, 737056196
    .word 63535012, 508419736
    .word -63535012, -508419736
    .word 70826107, 566764520
    .word -70826107, -566764520
    .word 15365303, 122956194
    .word -15365303, -122956194
    .word -74587161, -596861219
    .word 74587161, 596861219
    .word -110438365, -883749646
    .word 110438365, 883749646
    .word 51067937, 408655735
    .word -51067937, -408655735
    .word 67715314, 541871339
    .word -67715314, -541871339
    .word 118147258, 945437733
    .word -118147258, -945437733
    .word -127973226, -1024067073
    .word 127973226, 1024067073
    .word 13596686, 108803371
    .word -13596686, -108803371
    .word -63128252, -505164762
    .word 63128252, 505164762
    .word -97187925, -777717003
    .word 97187925, 777717003
    .word -21515166, -172168615
    .word 21515166, 172168615
    .word -102375674, -819230397
    .word 102375674, 819230397
    .word 125651229, 1005485993
    .word -125651229, -1005485993
    .word -55918284, -447469171
    .word 55918284, 447469171
    .word -42065154, -336613684
    .word 42065154, 336613684
    .word 92708973, 741875543
    .word -92708973, -741875543
    .word 86686419, 693681875
    .word -86686419, -693681875
    .word 38966950, 311821243
    .word -38966950, -311821243
    .word -124377663, -995294666
    .word 124377663, 995294666
    .word 98985216, 792099282
    .word -98985216, -792099282
    .word 92317976, 738746708
    .word -92317976, -738746708
    .word 55462950, 443825499
    .word -55462950, -443825499
    .word 106928693, 855664556
    .word -106928693, -855664556
    .word -67254375, -538182814
    .word 67254375, 538182814
    .word 93764011, 750318166
    .word -93764011, -750318166
    .word 27021900, 216234590
    .word -27021900, -216234590
    .word -10491136, -83952146
    .word 10491136, 83952146
    .word 123038553, 984578843
    .word -123038553, -984578843
    .word -91572514, -732781374
    .word 91572514, 732781374
    .word -55413909, -443433063
    .word 55413909, 443433063
    .word -115610341, -925136821
    .word 115610341, 925136821
    .word 66259732, 530223484
    .word -66259732, -530223484
    .word -22317756, -178591099
    .word 22317756, 178591099
    .word 95419867, 763568654
    .word -95419867, -763568654
    .word 102518035, 820369598
    .word -102518035, -820369598
    .word 114945544, 919816984
    .word -114945544, -919816984
    .word -45944037, -367653274
    .word 45944037, 367653274
    .word 2724105, 21798827
    .word -2724105, -21798827
    .word 36322876, 290662840
    .word -36322876, -290662840
    .word 88821917, 710770552
    .word -88821917, -710770552
    .word -76743979, -614120503
    .word 76743979, 614120503
    .word -103003154, -824251616
    .word 103003154, 824251616
    .word 108437464, 867738040
    .word -108437464, -867738040
    .word 29921580, 239438403
    .word -29921580, -239438403
    .word 103903783, 831458628
    .word -103903783, -831458628
    .word 108101327, 865048205
    .word -108101327, -865048205
    .word -15736747, -125928563
    .word 15736747, 125928563
    .word -83793240, -670530084
    .word 83793240, 670530084
    .word -72682071, -581616312
    .word 72682071, 581616312
    .word -75049144, -600558098
    .word 75049144, 600558098
    .word -39921512, -319459837
    .word 39921512, 319459837
    .word 4418993, 35361656
    .word -4418993, -35361656
    .word 93613712, 749115444
    .word -93613712, -749115444
    .word 117471452, 940029799
    .word -117471452, -940029799
    .word -73947968, -591746270
    .word 73947968, 591746270
    .word -60782569, -486394142
    .word 60782569, 486394142
    .word 25222372, 201834411
    .word -25222372, -201834411
    .word -87560843, -700679189
    .word 87560843, 700679189
    .word 51202908, 409735800
    .word -51202908, -409735800
    .word 119749577, 958259806
    .word -119749577, -958259806
    .word 115627430, 925273571
    .word -115627430, -925273571
    .word 115853220, 927080387
    .word -115853220, -927080387
    .word -127801520, -1022693047
    .word 127801520, 1022693047
    .word -4004551, -32045209
    .word 4004551, 32045209
    .word 92142969, 737346267
    .word -92142969, -737346267
    .word 103195544, 825791159
    .word -103195544, -825791159
    .word 23951689, 191666154
    .word -23951689, -191666154
    .word -49156688, -393361543
    .word 49156688, 393361543
    .word 68608212, 549016486
    .word -68608212, -549016486
    .word -19030134, -152282897
    .word 19030134, 152282897
    .word 64102303, 512959311
    .word -64102303, -512959311
    .word -79164149, -633487182
    .word 79164149, 633487182
    .word 75583593, 604834865
    .word -75583593, -604834865
    .word -51494956, -412072826
    .word 51494956, 412072826
    .word -107770128, -862397885
    .word 107770128, 862397885
    .word -89254573, -714232751
    .word 89254573, 714232751
    .word -96190084, -769732082
    .word 96190084, 769732082
    .word -39566197, -316616536
    .word 39566197, 316616536
    .word 4454410, 35645070
    .word -4454410, -35645070
    .word -118154191, -945493212
    .word 118154191, 945493212
    .word 43095635, 344859797
    .word -43095635, -344859797
.Lwntt_constants2:
    .word 268271617, 268271617, 268271617, 268271617
    .word 805470209, 805470209, 805470209, 805470209
    .word -35922007, -35922007, -35922007, -35922007
    .word -287551562, -287551562, -287551562, -287551562
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 2621424, 2621424, 2621424, 2621424
    .word 20984200, 20984200, 20984200, 20984200
    .word -90976648, -90976648, -90976648, -90976648
    .word 13820053, 13820053, 13820053, 13820053
    .word 110627946, 110627946, 110627946, 110627946
    .word 14230497, 14230497, 14230497, 14230497
.Lwntt_f2_256:
    .word 1, 8
    .word -99861677, -799381317
    .word -49928339, -399670650
    .word 131649596, 1053839977
    .word -117892436, -943715483
    .word 98216542, 786212199
    .word -60800045, -486697415
    .word 127452960, 1020246385
    .word 69885033, 559421706
    .word 31070849, 248718597
    .word 48352741, 387058168
    .word -113005484, -904595990
    .word -55190071, -441790214
    .word -128925401, -1032033107
    .word -120434027, -964060628
    .word -115044796, -920920450
    .word 52517198, 420394171
    .word 58964421, 472003454
    .word -22737910, -182014372
    .word -45052207, -360637770
    .word -116485153, -932450343
    .word 7845167, 62799666
    .word -76012895, -608474541
    .word -12839572, -102779307
    .word 69789806, 558659425
    .word -133292888, -1066994342
    .word -3577397, -28636654
    .word -108149749, -865726386
    .word 125456302, 1004263366
    .word 26084653, 208804667
    .word 115684711, 926042896
    .word 66429598, 531761343
    .word 124482626, 996469201
    .word 42890591, 343334281
    .word 104829071, 839144738
    .word -51200060, -409850631
    .word 27428934, 219565483
    .word 4725806, 37829537
    .word -116550516, -932973566
    .word -50074309, -400839123
    .word 134059974, 1073134777
    .word 55003972, 440300512
    .word 39157366, 313450242
    .word -121332824, -971255396
    .word -105970300, -848280146
    .word 90820089, 727004438
    .word 90866982, 727379811
    .word -41677844, -333626380
    .word -124877012, -999626216
    .word 121449429, 972188805
    .word 64659600, 517592712
    .word 45842950, 366967578
    .word -128193376, -1026173331
    .word -31623622, -253143482
    .word -118844425, -951336046
    .word -96674195, -773865887
    .word -123297366, -986981330
    .word -120207977, -962251124
    .word -131918181, -1055989969
    .word -61586562, -492993393
    .word 79666411, 637720519
    .word -42006164, -336254544
    .word -86484410, -692297822
    .word 124824741, 999207792
    .word -12582931, -100724925
    .word -6741907, -53968195
    .word -66627799, -533347920
    .word 16401425, 131291534
    .word 68691269, 549865761
    .word -15849979, -126877271
    .word -7933004, -63502791
    .word -50925505, -407652850
    .word 132229216, 1058479769
    .word 72697127, 581932197
    .word -101493997, -812447852
    .word 35837229, 286872924
    .word 118622795, 949561923
    .word 31745205, 254116740
    .word 73411920, 587654033
    .word 109583034, 877199669
    .word 50099529, 401041007
    .word -111613518, -893453461
    .word 19256646, 154147251
    .word 34121762, 273140807
    .word 128428115, 1028052390
    .word -92951838, -744068845
    .word -27392217, -219271568
    .word 110540941, 884867605
    .word -2313586, -18519992
    .word 110295535, 882903158
    .word 40179326, 321630915
    .word 54692928, 437810641
    .word 121987043, 976492344
    .word 81578196, 653024140
    .word 56710356, 453959921
    .word 46627160, 373245089
    .word 123434626, 988080081
    .word -91849662, -735246052
    .word -33436694, -267656916
    .word 45555636, 364667662
    .word -119765948, -958712732
    .word 59263600, 474398348
    .word 65769346, 526476102
    .word 76320289, 610935195
    .word 112275059, 898749022
    .word 77580198, 621020623
    .word -75947121, -607948028
    .word 47488058, 380136479
    .word -3915883, -31346196
    .word -15747493, -126056883
    .word 130426524, 1044049425
    .word 6146399, 49201222
    .word -79980526, -640234974
    .word -102683940, -821973210
    .word -100312042, -802986437
    .word 27273418, 218320596
    .word 117649625, 941771808
    .word -46393423, -371374051
    .word 16348744, 130869828
    .word 75287936, 602671327
    .word 124043812, 992956545
    .word -82457196, -660060434
    .word -115709756, -926243379
    .word -127014424, -1016735955
    .word -83239208, -666320351
    .word 119422136, 955960556
    .word -86186153, -689910309
    .word 361943, 2897312
.Lwntt_f2_128:
    .word 1, 8
    .word -49928339, -399670650
    .word -117892436, -943715483
    .word -60800045, -486697415
    .word 69885033, 559421706
    .word 48352741, 387058168
    .word -55190071, -441790214
    .word -120434027, -964060628
    .word 52517198, 420394171
    .word -22737910, -182014372
    .word -116485153, -932450343
    .word -76012895, -608474541
    .word 69789806, 558659425
    .word -3577397, -28636654
    .word 125456302, 1004263366
    .word 115684711, 926042896
    .word 124482626, 996469201
    .word 104829071, 839144738
    .word 27428934, 219565483
    .word -116550516, -932973566
    .word 134059974, 1073134777
    .word 39157366, 313450242
    .word -105970300, -848280146
    .word 90866982, 727379811
    .word -124877012, -999626216
    .word 64659600, 517592712
    .word -128193376, -1026173331
    .word -118844425, -951336046
    .word -123297366, -986981330
    .word -131918181, -1055989969
    .word 79666411, 637720519
    .word -86484410, -692297822
    .word -12582931, -100724925
    .word -66627799, -533347920
    .word 68691269, 549865761
    .word -7933004, -63502791
    .word 132229216, 1058479769
    .word -101493997, -812447852
    .word 118622795, 949561923
    .word 73411920, 587654033
    .word 50099529, 401041007
    .word 19256646, 154147251
    .word 128428115, 1028052390
    .word -27392217, -219271568
    .word -2313586, -18519992
    .word 40179326, 321630915
    .word 121987043, 976492344
    .word 56710356, 453959921
    .word 123434626, 988080081
    .word -33436694, -267656916
    .word -119765948, -958712732
    .word 65769346, 526476102
    .word 112275059, 898749022
    .word -75947121, -607948028
    .word -3915883, -31346196
    .word 130426524, 1044049425
    .word -79980526, -640234974
    .word -100312042, -802986437
    .word 117649625, 941771808
    .word 16348744, 130869828
    .word 124043812, 992956545
    .word -115709756, -926243379
    .word -83239208, -666320351
    .word -86186153, -689910309
.Lwntt_f2_64:
    .word 1, 8
    .word -117892436, -943715483
    .word 69885033, 559421706
    .word -55190071, -441790214
    .word 52517198, 420394171
    .word -116485153, -932450343
    .word 69789806, 558659425
    .word 125456302, 1004263366
    .word 124482626, 996469201
    .word 27428934, 219565483
    .word 134059974, 1073134777
    .word -105970300, -848280146
    .word -124877012, -999626216
    .word -128193376, -1026173331
    .word -123297366, -986981330
    .word 79666411, 637720519
    .word -12582931, -100724925
    .word 68691269, 549865761
    .word 132229216, 1058479769
    .word 118622795, 949561923
    .word 50099529, 401041007
    .word 128428115, 1028052390
    .word -2313586, -18519992
    .word 121987043, 976492344
    .word 123434626, 988080081
    .word -119765948, -958712732
    .word 112275059, 898749022
    .word -3915883, -31346196
    .word -79980526, -640234974
    .word 117649625, 941771808
    .word 124043812, 992956545
    .word -83239208, -666320351
.Lwntt_f2_32:
    .word 1, 8
    .word 69885033, 559421706
    .word 52517198, 420394171
    .word 69789806, 558659425
    .word 124482626, 996469201
    .word 134059974, 1073134777
    .word -124877012, -999626216
    .word -123297366, -986981330
    .word -12582931, -100724925
    .word 132229216, 1058479769
    .word 50099529, 401041007
    .word -2313586, -18519992
    .word 123434626, 988080081
    .word 112275059, 898749022
    .word -79980526, -640234974
    .word 124043812, 992956545
.Lwntt_f2_16:
    .word 1, 8
    .word 52517198, 420394171
    .word 124482626, 996469201
    .word -124877012, -999626216
    .word -12582931, -100724925
    .word 50099529, 401041007
    .word 123434626, 988080081
    .word -79980526, -640234974
.Lwntt_f2_8:
    .word 1, 8
    .word 124482626, 996469201
    .word -12582931, -100724925
    .word 123434626, 988080081
.Lwntt_i2_256:
    .word 1, 8
    .word -361943, -2897312
    .word 86186153, 689910309
    .word -119422136, -955960556
    .word 83239208, 666320351
    .word 127014424, 1016735955
    .word 115709756, 926243379
    .word 82457196, 660060434
    .word -124043812, -992956545
    .word -75287936, -602671327
    .word -16348744, -130869828
    .word 46393423, 371374051
    .word -117649625, -941771808
    .word -27273418, -218320596
    .word 100312042, 802986437
    .word 102683940, 821973210
    .word 79980526, 640234974
    .word -6146399, -49201222
    .word -130426524, -1044049425
    .word 15747493, 126056883
    .word 3915883, 31346196
    .word -47488058, -380136479
    .word 75947121, 607948028
    .word -77580198, -621020623
    .word -112275059, -898749022
    .word -76320289, -610935195
    .word -65769346, -526476102
    .word -59263600, -474398348
    .word 119765948, 958712732
    .word -45555636, -364667662
    .word 33436694, 267656916
    .word 91849662, 735246052
    .word -123434626, -988080081
    .word -46627160, -373245089
    .word -56710356, -453959921
    .word -81578196, -653024140
    .word -121987043, -976492344
    .word -54692928, -437810641
    .word -40179326, -321630915
    .word -110295535, -882903158
    .word 2313586, 18519992
    .word -110540941, -884867605
    .word 27392217, 219271568
    .word 92951838, 744068845
    .word -128428115, -1028052390
    .word -34121762, -273140807
    .word -19256646, -154147251
    .word 111613518, 893453461
    .word -50099529, -401041007
    .word -109583034, -877199669
    .word -73411920, -587654033
    .word -31745205, -254116740
    .word -118622795, -949561923
    .word -35837229, -286872924
    .word 101493997, 812447852
    .word -72697127, -581932197
    .word -132229216, -1058479769
    .word 50925505, 407652850
    .word 7933004, 63502791
    .word 15849979, 126877271
    .word -68691269, -549865761
    .word -16401425, -131291534
    .word 66627799, 533347920
    .word 6741907, 53968195
    .word 12582931, 100724925
    .word -124824741, -999207792
    .word 86484410, 692297822
    .word 42006164, 336254544
    .word -79666411, -637720519
    .word 61586562, 492993393
    .word 131918181, 1055989969
    .word 120207977, 962251124
    .word 123297366, 986981330
    .word 96674195, 773865887
    .word 118844425, 951336046
    .word 31623622, 253143482
    .word 128193376, 1026173331
    .word -45842950, -366967578
    .word -64659600, -517592712
    .word -121449429, -972188805
    .word 124877012, 999626216
    .word 41677844, 333626380
    .word -90866982, -727379811
    .word -90820089, -727004438
    .word 105970300, 848280146
    .word 121332824, 971255396
    .word -39157366, -313450242
    .word -55003972, -440300512
    .word -134059974, -1073134777
    .word 50074309, 400839123
    .word 116550516, 932973566
    .word -4725806, -37829537
    .word -27428934, -219565483
    .word 51200060, 409850631
    .word -104829071, -839144738
    .word -42890591, -343334281
    .word -124482626, -996469201
    .word -66429598, -531761343
    .word -115684711, -926042896
    .word -26084653, -208804667
    .word -125456302, -1004263366
    .word 108149749, 865726386
    .word 3577397, 28636654
    .word 133292888, 1066994342
    .word -69789806, -558659425
    .word 12839572, 102779307
    .word 76012895, 608474541
    .word -7845167, -62799666
    .word 116485153, 932450343
    .word 45052207, 360637770
    .word 22737910, 182014372
    .word -58964421, -472003454
    .word -52517198, -420394171
    .word 115044796, 920920450
    .word 120434027, 964060628
    .word 128925401, 1032033107
    .word 55190071, 441790214
    .word 113005484, 904595990
    .word -48352741, -387058168
    .word -31070849, -248718597
    .word -69885033, -559421706
    .word -127452960, -1020246385
    .word 60800045, 486697415
    .word -98216542, -786212199
    .word 117892436, 943715483
    .word -131649596, -1053839977
    .word 49928339, 399670650
    .word 99861677, 799381317
.Lwntt_i2_128:
    .word 1, 8
    .word 86186153, 689910309
    .word 83239208, 666320351
    .word 115709756, 926243379
    .word -124043812, -992956545
    .word -16348744, -130869828
    .word -117649625, -941771808
    .word 100312042, 802986437
    .word 79980526, 640234974
    .word -130426524, -1044049425
    .word 3915883, 31346196
    .word 75947121, 607948028
    .word -112275059, -898749022
    .word -65769346, -526476102
    .word 119765948, 958712732
    .word 33436694, 267656916
    .word -123434626, -988080081
    .word -56710356, -453959921
    .word -121987043, -976492344
    .word -40179326, -321630915
    .word 2313586, 18519992
    .word 27392217, 219271568
    .word -128428115, -1028052390
    .word -19256646, -154147251
    .word -50099529, -401041007
    .word -73411920, -587654033
    .word -118622795, -949561923
    .word 101493997, 812447852
    .word -132229216, -1058479769
    .word 7933004, 63502791
    .word -68691269, -549865761
    .word 66627799, 533347920
    .word 12582931, 100724925
    .word 86484410, 692297822
    .word -79666411, -637720519
    .word 131918181, 1055989969
    .word 123297366, 986981330
    .word 118844425, 951336046
    .word 128193376, 1026173331
    .word -64659600, -517592712
    .word 124877012, 999626216
    .word -90866982, -727379811
    .word 105970300, 848280146
    .word -39157366, -313450242
    .word -134059974, -1073134777
    .word 116550516, 932973566
    .word -27428934, -219565483
    .word -104829071, -839144738
    .word -124482626, -996469201
    .word -115684711, -926042896
    .word -125456302, -1004263366
    .word 3577397, 28636654
    .word -69789806, -558659425
    .word 76012895, 608474541
    .word 116485153, 932450343
    .word 22737910, 182014372
    .word -52517198, -420394171
    .word 120434027, 964060628
    .word 55190071, 441790214
    .word -48352741, -387058168
    .word -69885033, -559421706
    .word 60800045, 486697415
    .word 117892436, 943715483
    .word 49928339, 399670650
.Lwntt_i2_64:
    .word 1, 8
    .word 83239208, 666320351
    .word -124043812, -992956545
    .word -117649625, -941771808
    .word 79980526, 640234974
    .word 3915883, 31346196
    .word -112275059, -898749022
    .word 119765948, 958712732
    .word -123434626, -988080081
    .word -121987043, -976492344
    .word 2313586, 18519992
    .word -128428115, -1028052390
    .word -50099529, -401041007
    .word -118622795, -949561923
    .word -132229216, -1058479769
    .word -68691269, -549865761
    .word 12582931, 100724925
    .word -79666411, -637720519
    .word 123297366, 986981330
    .word 128193376, 1026173331
    .word 124877012, 999626216
    .word 105970300, 848280146
    .word -134059974, -1073134777
    .word -27428934, -219565483
    .word -124482626, -996469201
    .word -125456302, -1004263366
    .word -69789806, -558659425
    .word 116485153, 932450343
    .word -52517198, -420394171
    .word 55190071, 441790214
    .word -69885033, -559421706
    .word 117892436, 943715483
.Lwntt_i2_32:
    .word 1, 8
    .word -124043812, -992956545
    .word 79980526, 640234974
    .word -112275059, -898749022
    .word -123434626, -988080081
    .word 2313586, 18519992
    .word -50099529, -401041007
    .word -132229216, -1058479769
    .word 12582931, 100724925
    .word 123297366, 986981330
    .word 124877012, 999626216
    .word -134059974, -1073134777
    .word -124482626, -996469201
    .word -69789806, -558659425
    .word -52517198, -420394171
    .word -69885033, -559421706
.Lwntt_i2_16:
    .word 1, 8
    .word 79980526, 640234974
    .word -123434626, -988080081
    .word -50099529, -401041007
    .word 12582931, 100724925
    .word 124877012, 999626216
    .word -124482626, -996469201
    .word -52517198, -420394171
.Lwntt_i2_8:
    .word 1, 8
    .word -123434626, -988080081
    .word 12582931, 100724925
    .word -124482626, -996469201
.Lwntt_bottom2:
    .word -12582931, -100724925
    .word 12582931, 100724925
.Lwntt_quartic_twists2:
    .word 1, 8
    .word -1, -8
    .word -12582931, -100724925
    .word 12582931, 100724925
    .word 124482626, 996469201
    .word -124482626, -996469201
    .word 123434626, 988080081
    .word -123434626, -988080081
    .word 52517198, 420394171
    .word -52517198, -420394171
    .word 50099529, 401041007
    .word -50099529, -401041007
    .word -124877012, -999626216
    .word 124877012, 999626216
    .word -79980526, -640234974
    .word 79980526, 640234974
    .word 69885033, 559421706
    .word -69885033, -559421706
    .word 132229216, 1058479769
    .word -132229216, -1058479769
    .word 134059974, 1073134777
    .word -134059974, -1073134777
    .word 112275059, 898749022
    .word -112275059, -898749022
    .word 69789806, 558659425
    .word -69789806, -558659425
    .word -2313586, -18519992
    .word 2313586, 18519992
    .word -123297366, -986981330
    .word 123297366, 986981330
    .word 124043812, 992956545
    .word -124043812, -992956545
    .word -117892436, -943715483
    .word 117892436, 943715483
    .word 68691269, 549865761
    .word -68691269, -549865761
    .word 27428934, 219565483
    .word -27428934, -219565483
    .word -119765948, -958712732
    .word 119765948, 958712732
    .word -116485153, -932450343
    .word 116485153, 932450343
    .word 128428115, 1028052390
    .word -128428115, -1028052390
    .word -128193376, -1026173331
    .word 128193376, 1026173331
    .word 117649625, 941771808
    .word -117649625, -941771808
    .word -55190071, -441790214
    .word 55190071, 441790214
    .word 118622795, 949561923
    .word -118622795, -949561923
    .word -105970300, -848280146
    .word 105970300, 848280146
    .word -3915883, -31346196
    .word 3915883, 31346196
    .word 125456302, 1004263366
    .word -125456302, -1004263366
    .word 121987043, 976492344
    .word -121987043, -976492344
    .word 79666411, 637720519
    .word -79666411, -637720519
    .word -83239208, -666320351
    .word 83239208, 666320351
    .word -49928339, -399670650
    .word 49928339, 399670650
    .word -66627799, -533347920
    .word 66627799, 533347920
    .word 104829071, 839144738
    .word -104829071, -839144738
    .word -33436694, -267656916
    .word 33436694, 267656916
    .word -22737910, -182014372
    .word 22737910, 182014372
    .word 19256646, 154147251
    .word -19256646, -154147251
    .word 64659600, 517592712
    .word -64659600, -517592712
    .word -100312042, -802986437
    .word 100312042, 802986437
    .word 48352741, 387058168
    .word -48352741, -387058168
    .word -101493997, -812447852
    .word 101493997, 812447852
    .word 39157366, 313450242
    .word -39157366, -313450242
    .word -75947121, -607948028
    .word 75947121, 607948028
    .word -3577397, -28636654
    .word 3577397, 28636654
    .word 40179326, 321630915
    .word -40179326, -321630915
    .word -131918181, -1055989969
    .word 131918181, 1055989969
    .word -115709756, -926243379
    .word 115709756, 926243379
    .word -60800045, -486697415
    .word 60800045, 486697415
    .word -7933004, -63502791
    .word 7933004, 63502791
    .word -116550516, -932973566
    .word 116550516, 932973566
    .word 65769346, 526476102
    .word -65769346, -526476102
    .word -76012895, -608474541
    .word 76012895, 608474541
    .word -27392217, -219271568
    .word 27392217, 219271568
    .word -118844425, -951336046
    .word 118844425, 951336046
    .word 16348744, 130869828
    .word -16348744, -130869828
    .word -120434027, -964060628
    .word 120434027, 964060628
    .word 73411920, 587654033
    .word -73411920, -587654033
    .word 90866982, 727379811
    .word -90866982, -727379811
    .word 130426524, 1044049425
    .word -130426524, -1044049425
    .word 115684711, 926042896
    .word -115684711, -926042896
    .word 56710356, 453959921
    .word -56710356, -453959921
    .word -86484410, -692297822
    .word 86484410, 692297822
    .word -86186153, -689910309
    .word 86186153, 689910309
    .word -99861677, -799381317
    .word 99861677, 799381317
    .word -6741907, -53968195
    .word 6741907, 53968195
    .word 42890591, 343334281
    .word -42890591, -343334281
    .word -91849662, -735246052
    .word 91849662, 735246052
    .word 58964421, 472003454
    .word -58964421, -472003454
    .word -111613518, -893453461
    .word 111613518, 893453461
    .word 121449429, 972188805
    .word -121449429, -972188805
    .word -102683940, -821973210
    .word 102683940, 821973210
    .word 31070849, 248718597
    .word -31070849, -248718597
    .word 72697127, 581932197
    .word -72697127, -581932197
    .word 55003972, 440300512
    .word -55003972, -440300512
    .word 77580198, 621020623
    .word -77580198, -621020623
    .word -133292888, -1066994342
    .word 133292888, 1066994342
    .word 110295535, 882903158
    .word -110295535, -882903158
    .word -120207977, -962251124
    .word 120207977, 962251124
    .word -82457196, -660060434
    .word 82457196, 660060434
    .word 98216542, 786212199
    .word -98216542, -786212199
    .word -15849979, -126877271
    .word 15849979, 126877271
    .word 4725806, 37829537
    .word -4725806, -37829537
    .word 59263600, 474398348
    .word -59263600, -474398348
    .word 7845167, 62799666
    .word -7845167, -62799666
    .word -92951838, -744068845
    .word 92951838, 744068845
    .word -31623622, -253143482
    .word 31623622, 253143482
    .word -46393423, -371374051
    .word 46393423, 371374051
    .word -128925401, -1032033107
    .word 128925401, 1032033107
    .word 31745205, 254116740
    .word -31745205, -254116740
    .word 90820089, 727004438
    .word -90820089, -727004438
    .word -15747493, -126056883
    .word 15747493, 126056883
    .word 26084653, 208804667
    .word -26084653, -208804667
    .word 81578196, 653024140
    .word -81578196, -653024140
    .word -42006164, -336254544
    .word 42006164, 336254544
    .word 119422136, 955960556
    .word -119422136, -955960556
    .word 131649596, 1053839977
    .word -131649596, -1053839977
    .word 16401425, 131291534
    .word -16401425, -131291534
    .word -51200060, -409850631
    .word 51200060, 409850631
    .word 45555636, 364667662
    .word -45555636, -364667662
    .word -45052207, -360637770
    .word 45052207, 360637770
    .word 34121762, 273140807
    .word -34121762, -273140807
    .word 45842950, 366967578
    .word -45842950, -366967578
    .word 27273418, 218320596
    .word -27273418, -218320596
    .word -113005484, -904595990
    .word 113005484, 904595990
    .word 35837229, 286872924
    .word -35837229, -286872924
    .word -121332824, -971255396
    .word 121332824, 971255396
    .word 47488058, 380136479
    .word -47488058, -380136479
    .word -108149749, -865726386
    .word 108149749, 865726386
    .word 54692928, 437810641
    .word -54692928, -437810641
    .word -61586562, -492993393
    .word 61586562, 492993393
    .word -127014424, -1016735955
    .word 127014424, 1016735955
    .word 127452960, 1020246385
    .word -127452960, -1020246385
    .word -50925505, -407652850
    .word 50925505, 407652850
    .word -50074309, -400839123
    .word 50074309, 400839123
    .word 76320289, 610935195
    .word -76320289, -610935195
    .word -12839572, -102779307
    .word 12839572, 102779307
    .word 110540941, 884867605
    .word -110540941, -884867605
    .word -96674195, -773865887
    .word 96674195, 773865887
    .word 75287936, 602671327
    .word -75287936, -602671327
    .word -115044796, -920920450
    .word 115044796, 920920450
    .word 109583034, 877199669
    .word -109583034, -877199669
    .word -41677844, -333626380
    .word 41677844, 333626380
    .word 6146399, 49201222
    .word -6146399, -49201222
    .word 66429598, 531761343
    .word -66429598, -531761343
    .word 46627160, 373245089
    .word -46627160, -373245089
    .word 124824741, 999207792
    .word -124824741, -999207792
    .word 361943, 2897312
    .word -361943, -2897312
.Lwntt_constants3:
    .word 268238849, 268238849, 268238849, 268238849
    .word 4026728449, 4026728449, 4026728449, 4026728449
    .word 119915839, 119915839, 119915839, 119915839
    .word 960029855, 960029855, 960029855, 960029855
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3145712, 3145712, 3145712, 3145712
    .word 25184141, 25184141, 25184141, 25184141
    .word 86423667, 86423667, 86423667, 86423667
    .word -112511295, -112511295, -112511295, -112511295
    .word -900750086, -900750086, -900750086, -900750086
    .word -112888218, -112888218, -112888218, -112888218
.Lwntt_f3_256:
    .word 1, 8
    .word -81339244, -651190896
    .word 30300792, 242584009
    .word -55467790, -444067563
    .word -129606198, -1037609548
    .word -131129081, -1049801542
    .word 2711661, 21709188
    .word 34404097, 275434509
    .word -107095923, -857395356
    .word -4860571, -38913069
    .word 76918016, 615795148
    .word 71559708, 572897264
    .word -126188716, -1010249653
    .word 117587162, 941386785
    .word -120743649, -966657189
    .word -36733967, -294087131
    .word 29412250, 235470463
    .word 76555294, 612891245
    .word 13820366, 110643966
    .word -71465614, -572143961
    .word -17796552, -142476769
    .word -105590735, -845345026
    .word 57796382, 462709953
    .word 82170291, 657844145
    .word -38583562, -308894736
    .word -20670559, -165485677
    .word 98853020, 791403799
    .word -83472765, -668271574
    .word 14466423, 115816210
    .word 8764521, 70167560
    .word -50219428, -402049893
    .word -90562610, -725031907
    .word -31038762, -248492096
    .word 24210948, 193829548
    .word -18935704, -151596664
    .word -88719717, -710277956
    .word 93316167, 747076508
    .word -17186069, -137589325
    .word 44441293, 355790932
    .word -111305820, -891099217
    .word -124852217, -999549824
    .word -5867666, -46975734
    .word 33713482, 269905540
    .word -48380745, -387329647
    .word -69000614, -552409507
    .word 42922025, 343627879
    .word -29053634, -232599432
    .word 2752907, 22039398
    .word -20769484, -166277657
    .word -45426582, -363679021
    .word -20183790, -161588670
    .word 71697029, 573996638
    .word 21397169, 171302817
    .word 131619706, 1053729419
    .word -102778035, -822826933
    .word -41818375, -334792208
    .word 126813619, 1015252541
    .word 129033063, 1033021107
    .word -72022934, -576605789
    .word -127572623, -1021329024
    .word -98010531, -784658946
    .word -87872672, -703496630
    .word 46464384, 371987522
    .word -48854145, -391119623
    .word -25903813, -207382395
    .word -11321651, -90639594
    .word -14673942, -117477579
    .word -36239908, -290131762
    .word 115262638, 922776963
    .word 45387332, 363364791
    .word 6729992, 53879398
    .word -6726563, -53851946
    .word 62861847, 503263375
    .word 30119358, 241131473
    .word -47827327, -382899058
    .word 99947178, 800163478
    .word 94983846, 760427719
    .word 83180857, 665934599
    .word 131613045, 1053676091
    .word 123690118, 990246218
    .word 108459410, 868311247
    .word -35371113, -283176307
    .word -24936990, -199642142
    .word -6906737, -55294395
    .word 50295188, 402656417
    .word 80515247, 644594088
    .word 30970940, 247949122
    .word -34172914, -273583690
    .word -63557131, -508829724
    .word -24684128, -197617763
    .word -128837141, -1031452583
    .word -5320944, -42598752
    .word 57136779, 457429261
    .word -101852312, -815415721
    .word -55250148, -442325151
    .word -6031393, -48286510
    .word -58259282, -466415867
    .word -28640274, -229290128
    .word 11380972, 91114510
    .word -30203570, -241805663
    .word 40994991, 328200308
    .word -34072545, -272780149
    .word 115469997, 924437050
    .word -56561842, -452826394
    .word -78140656, -625583437
    .word 61413098, 491664888
    .word -98467925, -788320780
    .word 70657711, 565675999
    .word 10858468, 86931414
    .word 18668997, 149461444
    .word 17556350, 140553744
    .word -26605439, -212999517
    .word 24292400, 194481642
    .word -31706541, -253838244
    .word -94259382, -754627759
    .word 77818794, 623006653
    .word 106915679, 855952347
    .word 53025163, 424512224
    .word -1666775, -13343973
    .word -133598876, -1069574384
    .word -55618382, -445273182
    .word 51025514, 408503307
    .word 91301243, 730945302
    .word 50385481, 403379290
    .word 95842375, 767300985
    .word -55876804, -447342073
    .word -99785705, -798870747
    .word 128511027, 1028841758
.Lwntt_f3_128:
    .word 1, 8
    .word 30300792, 242584009
    .word -129606198, -1037609548
    .word 2711661, 21709188
    .word -107095923, -857395356
    .word 76918016, 615795148
    .word -126188716, -1010249653
    .word -120743649, -966657189
    .word 29412250, 235470463
    .word 13820366, 110643966
    .word -17796552, -142476769
    .word 57796382, 462709953
    .word -38583562, -308894736
    .word 98853020, 791403799
    .word 14466423, 115816210
    .word -50219428, -402049893
    .word -31038762, -248492096
    .word -18935704, -151596664
    .word 93316167, 747076508
    .word 44441293, 355790932
    .word -124852217, -999549824
    .word 33713482, 269905540
    .word -69000614, -552409507
    .word -29053634, -232599432
    .word -20769484, -166277657
    .word -20183790, -161588670
    .word 21397169, 171302817
    .word -102778035, -822826933
    .word 126813619, 1015252541
    .word -72022934, -576605789
    .word -98010531, -784658946
    .word 46464384, 371987522
    .word -25903813, -207382395
    .word -14673942, -117477579
    .word 115262638, 922776963
    .word 6729992, 53879398
    .word 62861847, 503263375
    .word -47827327, -382899058
    .word 94983846, 760427719
    .word 131613045, 1053676091
    .word 108459410, 868311247
    .word -24936990, -199642142
    .word 50295188, 402656417
    .word 30970940, 247949122
    .word -63557131, -508829724
    .word -128837141, -1031452583
    .word 57136779, 457429261
    .word -55250148, -442325151
    .word -58259282, -466415867
    .word 11380972, 91114510
    .word 40994991, 328200308
    .word 115469997, 924437050
    .word -78140656, -625583437
    .word -98467925, -788320780
    .word 10858468, 86931414
    .word 17556350, 140553744
    .word 24292400, 194481642
    .word -94259382, -754627759
    .word 106915679, 855952347
    .word -1666775, -13343973
    .word -55618382, -445273182
    .word 91301243, 730945302
    .word 95842375, 767300985
    .word -99785705, -798870747
.Lwntt_f3_64:
    .word 1, 8
    .word -129606198, -1037609548
    .word -107095923, -857395356
    .word -126188716, -1010249653
    .word 29412250, 235470463
    .word -17796552, -142476769
    .word -38583562, -308894736
    .word 14466423, 115816210
    .word -31038762, -248492096
    .word 93316167, 747076508
    .word -124852217, -999549824
    .word -69000614, -552409507
    .word -20769484, -166277657
    .word 21397169, 171302817
    .word 126813619, 1015252541
    .word -98010531, -784658946
    .word -25903813, -207382395
    .word 115262638, 922776963
    .word 62861847, 503263375
    .word 94983846, 760427719
    .word 108459410, 868311247
    .word 50295188, 402656417
    .word -63557131, -508829724
    .word 57136779, 457429261
    .word -58259282, -466415867
    .word 40994991, 328200308
    .word -78140656, -625583437
    .word 10858468, 86931414
    .word 24292400, 194481642
    .word 106915679, 855952347
    .word -55618382, -445273182
    .word 95842375, 767300985
.Lwntt_f3_32:
    .word 1, 8
    .word -107095923, -857395356
    .word 29412250, 235470463
    .word -38583562, -308894736
    .word -31038762, -248492096
    .word -124852217, -999549824
    .word -20769484, -166277657
    .word 126813619, 1015252541
    .word -25903813, -207382395
    .word 62861847, 503263375
    .word 108459410, 868311247
    .word -63557131, -508829724
    .word -58259282, -466415867
    .word -78140656, -625583437
    .word 24292400, 194481642
    .word -55618382, -445273182
.Lwntt_f3_16:
    .word 1, 8
    .word 29412250, 235470463
    .word -31038762, -248492096
    .word -20769484, -166277657
    .word -25903813, -207382395
    .word 108459410, 868311247
    .word -58259282, -466415867
    .word 24292400, 194481642
.Lwntt_f3_8:
    .word 1, 8
    .word -31038762, -248492096
    .word -25903813, -207382395
    .word -58259282, -466415867
.Lwntt_i3_256:
    .word 1, 8
    .word -128511027, -1028841758
    .word 99785705, 798870747
    .word 55876804, 447342073
    .word -95842375, -767300985
    .word -50385481, -403379290
    .word -91301243, -730945302
    .word -51025514, -408503307
    .word 55618382, 445273182
    .word 133598876, 1069574384
    .word 1666775, 13343973
    .word -53025163, -424512224
    .word -106915679, -855952347
    .word -77818794, -623006653
    .word 94259382, 754627759
    .word 31706541, 253838244
    .word -24292400, -194481642
    .word 26605439, 212999517
    .word -17556350, -140553744
    .word -18668997, -149461444
    .word -10858468, -86931414
    .word -70657711, -565675999
    .word 98467925, 788320780
    .word -61413098, -491664888
    .word 78140656, 625583437
    .word 56561842, 452826394
    .word -115469997, -924437050
    .word 34072545, 272780149
    .word -40994991, -328200308
    .word 30203570, 241805663
    .word -11380972, -91114510
    .word 28640274, 229290128
    .word 58259282, 466415867
    .word 6031393, 48286510
    .word 55250148, 442325151
    .word 101852312, 815415721
    .word -57136779, -457429261
    .word 5320944, 42598752
    .word 128837141, 1031452583
    .word 24684128, 197617763
    .word 63557131, 508829724
    .word 34172914, 273583690
    .word -30970940, -247949122
    .word -80515247, -644594088
    .word -50295188, -402656417
    .word 6906737, 55294395
    .word 24936990, 199642142
    .word 35371113, 283176307
    .word -108459410, -868311247
    .word -123690118, -990246218
    .word -131613045, -1053676091
    .word -83180857, -665934599
    .word -94983846, -760427719
    .word -99947178, -800163478
    .word 47827327, 382899058
    .word -30119358, -241131473
    .word -62861847, -503263375
    .word 6726563, 53851946
    .word -6729992, -53879398
    .word -45387332, -363364791
    .word -115262638, -922776963
    .word 36239908, 290131762
    .word 14673942, 117477579
    .word 11321651, 90639594
    .word 25903813, 207382395
    .word 48854145, 391119623
    .word -46464384, -371987522
    .word 87872672, 703496630
    .word 98010531, 784658946
    .word 127572623, 1021329024
    .word 72022934, 576605789
    .word -129033063, -1033021107
    .word -126813619, -1015252541
    .word 41818375, 334792208
    .word 102778035, 822826933
    .word -131619706, -1053729419
    .word -21397169, -171302817
    .word -71697029, -573996638
    .word 20183790, 161588670
    .word 45426582, 363679021
    .word 20769484, 166277657
    .word -2752907, -22039398
    .word 29053634, 232599432
    .word -42922025, -343627879
    .word 69000614, 552409507
    .word 48380745, 387329647
    .word -33713482, -269905540
    .word 5867666, 46975734
    .word 124852217, 999549824
    .word 111305820, 891099217
    .word -44441293, -355790932
    .word 17186069, 137589325
    .word -93316167, -747076508
    .word 88719717, 710277956
    .word 18935704, 151596664
    .word -24210948, -193829548
    .word 31038762, 248492096
    .word 90562610, 725031907
    .word 50219428, 402049893
    .word -8764521, -70167560
    .word -14466423, -115816210
    .word 83472765, 668271574
    .word -98853020, -791403799
    .word 20670559, 165485677
    .word 38583562, 308894736
    .word -82170291, -657844145
    .word -57796382, -462709953
    .word 105590735, 845345026
    .word 17796552, 142476769
    .word 71465614, 572143961
    .word -13820366, -110643966
    .word -76555294, -612891245
    .word -29412250, -235470463
    .word 36733967, 294087131
    .word 120743649, 966657189
    .word -117587162, -941386785
    .word 126188716, 1010249653
    .word -71559708, -572897264
    .word -76918016, -615795148
    .word 4860571, 38913069
    .word 107095923, 857395356
    .word -34404097, -275434509
    .word -2711661, -21709188
    .word 131129081, 1049801542
    .word 129606198, 1037609548
    .word 55467790, 444067563
    .word -30300792, -242584009
    .word 81339244, 651190896
.Lwntt_i3_128:
    .word 1, 8
    .word 99785705, 798870747
    .word -95842375, -767300985
    .word -91301243, -730945302
    .word 55618382, 445273182
    .word 1666775, 13343973
    .word -106915679, -855952347
    .word 94259382, 754627759
    .word -24292400, -194481642
    .word -17556350, -140553744
    .word -10858468, -86931414
    .word 98467925, 788320780
    .word 78140656, 625583437
    .word -115469997, -924437050
    .word -40994991, -328200308
    .word -11380972, -91114510
    .word 58259282, 466415867
    .word 55250148, 442325151
    .word -57136779, -457429261
    .word 128837141, 1031452583
    .word 63557131, 508829724
    .word -30970940, -247949122
    .word -50295188, -402656417
    .word 24936990, 199642142
    .word -108459410, -868311247
    .word -131613045, -1053676091
    .word -94983846, -760427719
    .word 47827327, 382899058
    .word -62861847, -503263375
    .word -6729992, -53879398
    .word -115262638, -922776963
    .word 14673942, 117477579
    .word 25903813, 207382395
    .word -46464384, -371987522
    .word 98010531, 784658946
    .word 72022934, 576605789
    .word -126813619, -1015252541
    .word 102778035, 822826933
    .word -21397169, -171302817
    .word 20183790, 161588670
    .word 20769484, 166277657
    .word 29053634, 232599432
    .word 69000614, 552409507
    .word -33713482, -269905540
    .word 124852217, 999549824
    .word -44441293, -355790932
    .word -93316167, -747076508
    .word 18935704, 151596664
    .word 31038762, 248492096
    .word 50219428, 402049893
    .word -14466423, -115816210
    .word -98853020, -791403799
    .word 38583562, 308894736
    .word -57796382, -462709953
    .word 17796552, 142476769
    .word -13820366, -110643966
    .word -29412250, -235470463
    .word 120743649, 966657189
    .word 126188716, 1010249653
    .word -76918016, -615795148
    .word 107095923, 857395356
    .word -2711661, -21709188
    .word 129606198, 1037609548
    .word -30300792, -242584009
.Lwntt_i3_64:
    .word 1, 8
    .word -95842375, -767300985
    .word 55618382, 445273182
    .word -106915679, -855952347
    .word -24292400, -194481642
    .word -10858468, -86931414
    .word 78140656, 625583437
    .word -40994991, -328200308
    .word 58259282, 466415867
    .word -57136779, -457429261
    .word 63557131, 508829724
    .word -50295188, -402656417
    .word -108459410, -868311247
    .word -94983846, -760427719
    .word -62861847, -503263375
    .word -115262638, -922776963
    .word 25903813, 207382395
    .word 98010531, 784658946
    .word -126813619, -1015252541
    .word -21397169, -171302817
    .word 20769484, 166277657
    .word 69000614, 552409507
    .word 124852217, 999549824
    .word -93316167, -747076508
    .word 31038762, 248492096
    .word -14466423, -115816210
    .word 38583562, 308894736
    .word 17796552, 142476769
    .word -29412250, -235470463
    .word 126188716, 1010249653
    .word 107095923, 857395356
    .word 129606198, 1037609548
.Lwntt_i3_32:
    .word 1, 8
    .word 55618382, 445273182
    .word -24292400, -194481642
    .word 78140656, 625583437
    .word 58259282, 466415867
    .word 63557131, 508829724
    .word -108459410, -868311247
    .word -62861847, -503263375
    .word 25903813, 207382395
    .word -126813619, -1015252541
    .word 20769484, 166277657
    .word 124852217, 999549824
    .word 31038762, 248492096
    .word 38583562, 308894736
    .word -29412250, -235470463
    .word 107095923, 857395356
.Lwntt_i3_16:
    .word 1, 8
    .word -24292400, -194481642
    .word 58259282, 466415867
    .word -108459410, -868311247
    .word 25903813, 207382395
    .word 20769484, 166277657
    .word 31038762, 248492096
    .word -29412250, -235470463
.Lwntt_i3_8:
    .word 1, 8
    .word 58259282, 466415867
    .word 25903813, 207382395
    .word 31038762, 248492096
.Lwntt_bottom3:
    .word -25903813, -207382395
    .word 25903813, 207382395
.Lwntt_quartic_twists3:
    .word 1, 8
    .word -1, -8
    .word -25903813, -207382395
    .word 25903813, 207382395
    .word -31038762, -248492096
    .word 31038762, 248492096
    .word -58259282, -466415867
    .word 58259282, 466415867
    .word 29412250, 235470463
    .word -29412250, -235470463
    .word 108459410, 868311247
    .word -108459410, -868311247
    .word -20769484, -166277657
    .word 20769484, 166277657
    .word 24292400, 194481642
    .word -24292400, -194481642
    .word -107095923, -857395356
    .word 107095923, 857395356
    .word 62861847, 503263375
    .word -62861847, -503263375
    .word -124852217, -999549824
    .word 124852217, 999549824
    .word -78140656, -625583437
    .word 78140656, 625583437
    .word -38583562, -308894736
    .word 38583562, 308894736
    .word -63557131, -508829724
    .word 63557131, 508829724
    .word 126813619, 1015252541
    .word -126813619, -1015252541
    .word -55618382, -445273182
    .word 55618382, 445273182
    .word -129606198, -1037609548
    .word 129606198, 1037609548
    .word 115262638, 922776963
    .word -115262638, -922776963
    .word 93316167, 747076508
    .word -93316167, -747076508
    .word 40994991, 328200308
    .word -40994991, -328200308
    .word -17796552, -142476769
    .word 17796552, 142476769
    .word 50295188, 402656417
    .word -50295188, -402656417
    .word 21397169, 171302817
    .word -21397169, -171302817
    .word 106915679, 855952347
    .word -106915679, -855952347
    .word -126188716, -1010249653
    .word 126188716, 1010249653
    .word 94983846, 760427719
    .word -94983846, -760427719
    .word -69000614, -552409507
    .word 69000614, 552409507
    .word 10858468, 86931414
    .word -10858468, -86931414
    .word 14466423, 115816210
    .word -14466423, -115816210
    .word 57136779, 457429261
    .word -57136779, -457429261
    .word -98010531, -784658946
    .word 98010531, 784658946
    .word 95842375, 767300985
    .word -95842375, -767300985
    .word 30300792, 242584009
    .word -30300792, -242584009
    .word -14673942, -117477579
    .word 14673942, 117477579
    .word -18935704, -151596664
    .word 18935704, 151596664
    .word 11380972, 91114510
    .word -11380972, -91114510
    .word 13820366, 110643966
    .word -13820366, -110643966
    .word -24936990, -199642142
    .word 24936990, 199642142
    .word -20183790, -161588670
    .word 20183790, 161588670
    .word -94259382, -754627759
    .word 94259382, 754627759
    .word 76918016, 615795148
    .word -76918016, -615795148
    .word -47827327, -382899058
    .word 47827327, 382899058
    .word 33713482, 269905540
    .word -33713482, -269905540
    .word -98467925, -788320780
    .word 98467925, 788320780
    .word 98853020, 791403799
    .word -98853020, -791403799
    .word -128837141, -1031452583
    .word 128837141, 1031452583
    .word -72022934, -576605789
    .word 72022934, 576605789
    .word 91301243, 730945302
    .word -91301243, -730945302
    .word 2711661, 21709188
    .word -2711661, -21709188
    .word 6729992, 53879398
    .word -6729992, -53879398
    .word 44441293, 355790932
    .word -44441293, -355790932
    .word 115469997, 924437050
    .word -115469997, -924437050
    .word 57796382, 462709953
    .word -57796382, -462709953
    .word 30970940, 247949122
    .word -30970940, -247949122
    .word -102778035, -822826933
    .word 102778035, 822826933
    .word -1666775, -13343973
    .word 1666775, 13343973
    .word -120743649, -966657189
    .word 120743649, 966657189
    .word 131613045, 1053676091
    .word -131613045, -1053676091
    .word -29053634, -232599432
    .word 29053634, 232599432
    .word 17556350, 140553744
    .word -17556350, -140553744
    .word -50219428, -402049893
    .word 50219428, 402049893
    .word -55250148, -442325151
    .word 55250148, 442325151
    .word 46464384, 371987522
    .word -46464384, -371987522
    .word -99785705, -798870747
    .word 99785705, 798870747
    .word -81339244, -651190896
    .word 81339244, 651190896
    .word -11321651, -90639594
    .word 11321651, 90639594
    .word 24210948, 193829548
    .word -24210948, -193829548
    .word -28640274, -229290128
    .word 28640274, 229290128
    .word 76555294, 612891245
    .word -76555294, -612891245
    .word -35371113, -283176307
    .word 35371113, 283176307
    .word -45426582, -363679021
    .word 45426582, 363679021
    .word -31706541, -253838244
    .word 31706541, 253838244
    .word -4860571, -38913069
    .word 4860571, 38913069
    .word 30119358, 241131473
    .word -30119358, -241131473
    .word -5867666, -46975734
    .word 5867666, 46975734
    .word 61413098, 491664888
    .word -61413098, -491664888
    .word -20670559, -165485677
    .word 20670559, 165485677
    .word -24684128, -197617763
    .word 24684128, 197617763
    .word 129033063, 1033021107
    .word -129033063, -1033021107
    .word 51025514, 408503307
    .word -51025514, -408503307
    .word -131129081, -1049801542
    .word 131129081, 1049801542
    .word 45387332, 363364791
    .word -45387332, -363364791
    .word -17186069, -137589325
    .word 17186069, 137589325
    .word -34072545, -272780149
    .word 34072545, 272780149
    .word -105590735, -845345026
    .word 105590735, 845345026
    .word 80515247, 644594088
    .word -80515247, -644594088
    .word 131619706, 1053729419
    .word -131619706, -1053729419
    .word 53025163, 424512224
    .word -53025163, -424512224
    .word 117587162, 941386785
    .word -117587162, -941386785
    .word 83180857, 665934599
    .word -83180857, -665934599
    .word 42922025, 343627879
    .word -42922025, -343627879
    .word 18668997, 149461444
    .word -18668997, -149461444
    .word 8764521, 70167560
    .word -8764521, -70167560
    .word -101852312, -815415721
    .word 101852312, 815415721
    .word -87872672, -703496630
    .word 87872672, 703496630
    .word -55876804, -447342073
    .word 55876804, 447342073
    .word -55467790, -444067563
    .word 55467790, 444067563
    .word -36239908, -290131762
    .word 36239908, 290131762
    .word -88719717, -710277956
    .word 88719717, 710277956
    .word -30203570, -241805663
    .word 30203570, 241805663
    .word -71465614, -572143961
    .word 71465614, 572143961
    .word -6906737, -55294395
    .word 6906737, 55294395
    .word 71697029, 573996638
    .word -71697029, -573996638
    .word 77818794, 623006653
    .word -77818794, -623006653
    .word 71559708, 572897264
    .word -71559708, -572897264
    .word 99947178, 800163478
    .word -99947178, -800163478
    .word -48380745, -387329647
    .word 48380745, 387329647
    .word 70657711, 565675999
    .word -70657711, -565675999
    .word -83472765, -668271574
    .word 83472765, 668271574
    .word -5320944, -42598752
    .word 5320944, 42598752
    .word -127572623, -1021329024
    .word 127572623, 1021329024
    .word 50385481, 403379290
    .word -50385481, -403379290
    .word 34404097, 275434509
    .word -34404097, -275434509
    .word -6726563, -53851946
    .word 6726563, 53851946
    .word -111305820, -891099217
    .word 111305820, 891099217
    .word -56561842, -452826394
    .word 56561842, 452826394
    .word 82170291, 657844145
    .word -82170291, -657844145
    .word -34172914, -273583690
    .word 34172914, 273583690
    .word -41818375, -334792208
    .word 41818375, 334792208
    .word -133598876, -1069574384
    .word 133598876, 1069574384
    .word -36733967, -294087131
    .word 36733967, 294087131
    .word 123690118, 990246218
    .word -123690118, -990246218
    .word 2752907, 22039398
    .word -2752907, -22039398
    .word -26605439, -212999517
    .word 26605439, 212999517
    .word -90562610, -725031907
    .word 90562610, 725031907
    .word -6031393, -48286510
    .word 6031393, 48286510
    .word -48854145, -391119623
    .word 48854145, 391119623
    .word 128511027, 1028841758
    .word -128511027, -1028841758
.Lwntt_constants4:
    .word 268189697, 268189697, 268189697, 268189697
    .word 245761, 245761, 245761, 245761
    .word 10526340, 10526340, 10526340, 10526340
    .word 84287888, 84287888, 84287888, 84287888
    .word 8, 8, 8, 8
    .word 2147483648, 2147483648, 2147483648, 2147483648
    .word 3932144, 3932144, 3932144, 3932144
    .word 31485978, 31485978, 31485978, 31485978
    .word 42012646, 42012646, 42012646, 42012646
    .word 27786465, 27786465, 27786465, 27786465
    .word 222495420, 222495420, 222495420, 222495420
    .word 97524661, 97524661, 97524661, 97524661
.Lwntt_f4_256:
    .word 1, 8
    .word 131751217, 1054975591
    .word 16565808, 132647906
    .word 63844756, 511226088
    .word 82668523, 661954219
    .word 107681526, 862241611
    .word -115993760, -928800419
    .word -101968852, -816498340
    .word 11122066, 89058063
    .word -131191855, -1050496594
    .word -43729975, -350160380
    .word -2571307, -20589306
    .word 107684629, 862266457
    .word -13065637, -104620879
    .word 77501245, 620578114
    .word -70786149, -566808118
    .word -115318, -923389
    .word -72317259, -579068223
    .word -20635213, -165232979
    .word -106010364, -848860063
    .word -97765752, -782842727
    .word 101135226, 809823220
    .word -60911892, -487741675
    .word 66809971, 534969545
    .word -91275934, -730876607
    .word -66662577, -533789313
    .word 82384359, 659678824
    .word -99824256, -799325850
    .word 11493169, 92029607
    .word 13409820, 107376866
    .word 133081615, 1065628528
    .word 27322793, 218782645
    .word -111243726, -890765325
    .word 123045147, 985263208
    .word -35688747, -285771607
    .word 12197401, 97668626
    .word -7493350, -60001733
    .word 53361571, 427283756
    .word 81207529, 650255556
    .word -106810059, -855263486
    .word 117118853, 937809411
    .word 5579678, 44678328
    .word -47684634, -381826643
    .word 27189077, 217711936
    .word 24219832, 193936209
    .word -11829858, -94725588
    .word -86647139, -693812314
    .word -117282818, -939122333
    .word 86218267, 690378194
    .word 60227130, 482258559
    .word -84163616, -673925923
    .word 75072247, 601128323
    .word 10931566, 87532666
    .word 62953087, 504086199
    .word -41989376, -336222828
    .word -25830357, -206832216
    .word 121250666, 970894205
    .word -50224501, -402164199
    .word -64923676, -519865357
    .word 15766141, 126244708
    .word -55082018, -441059945
    .word -85423795, -684016593
    .word 31234073, 250101558
    .word 13586414, 108790913
    .word 78522975, 628759444
    .word 36405869, 291513840
    .word 62925155, 503862538
    .word -17960386, -143814754
    .word -114752088, -918857940
    .word 2821427, 22592100
    .word -34117767, -273192250
    .word -77856053, -623419179
    .word -46258996, -370411088
    .word -35690094, -285782393
    .word 84887516, 679722430
    .word -61891875, -495588723
    .word -124821721, -999488824
    .word 25431303, 203636858
    .word -63199504, -506059341
    .word 6120222, 49006643
    .word 44498458, 356313878
    .word -10484504, -83952893
    .word 5607439, 44900620
    .word -73237183, -586434359
    .word -34745390, -278217835
    .word -47216325, -378076738
    .word 49799916, 398764406
    .word 17833385, 142797815
    .word -66362299, -531384887
    .word 71169730, 569879578
    .word 133560109, 1069459988
    .word -85165011, -681944424
    .word -86195106, -690192736
    .word -32662659, -261540719
    .word -14613703, -117016756
    .word 103521908, 828934173
    .word 68482754, 548364072
    .word 52878196, 423413213
    .word -33291135, -266573134
    .word 3720967, 29795014
    .word 14810840, 118595297
    .word 104937856, 840272137
    .word -80731427, -646443250
    .word -31694834, -253791024
    .word -25407813, -203448766
    .word -9816546, -78604332
    .word -18540649, -148461112
    .word -47965642, -384076767
    .word -67506203, -540544505
    .word -131783803, -1055236518
    .word -81053394, -649021346
    .word -11404183, -91317067
    .word 87781787, 702897816
    .word 21334361, 170831288
    .word -68406625, -547754482
    .word 9042694, 72407843
    .word -124456624, -996565371
    .word 31829826, 254871949
    .word 117746825, 942837790
    .word 95676496, 766113363
    .word 5739809, 45960550
    .word -4259409, -34106497
    .word 62296898, 498831876
    .word -110596469, -885582524
    .word -62017265, -496592762
    .word 75413849, 603863643
    .word -32030552, -256479229
    .word -94698894, -758285380
.Lwntt_f4_128:
    .word 1, 8
    .word 16565808, 132647906
    .word 82668523, 661954219
    .word -115993760, -928800419
    .word 11122066, 89058063
    .word -43729975, -350160380
    .word 107684629, 862266457
    .word 77501245, 620578114
    .word -115318, -923389
    .word -20635213, -165232979
    .word -97765752, -782842727
    .word -60911892, -487741675
    .word -91275934, -730876607
    .word 82384359, 659678824
    .word 11493169, 92029607
    .word 133081615, 1065628528
    .word -111243726, -890765325
    .word -35688747, -285771607
    .word -7493350, -60001733
    .word 81207529, 650255556
    .word 117118853, 937809411
    .word -47684634, -381826643
    .word 24219832, 193936209
    .word -86647139, -693812314
    .word 86218267, 690378194
    .word -84163616, -673925923
    .word 10931566, 87532666
    .word -41989376, -336222828
    .word 121250666, 970894205
    .word -64923676, -519865357
    .word -55082018, -441059945
    .word 31234073, 250101558
    .word 78522975, 628759444
    .word 62925155, 503862538
    .word -114752088, -918857940
    .word -34117767, -273192250
    .word -46258996, -370411088
    .word 84887516, 679722430
    .word -124821721, -999488824
    .word -63199504, -506059341
    .word 44498458, 356313878
    .word 5607439, 44900620
    .word -34745390, -278217835
    .word 49799916, 398764406
    .word -66362299, -531384887
    .word 133560109, 1069459988
    .word -86195106, -690192736
    .word -14613703, -117016756
    .word 68482754, 548364072
    .word -33291135, -266573134
    .word 14810840, 118595297
    .word -80731427, -646443250
    .word -25407813, -203448766
    .word -18540649, -148461112
    .word -67506203, -540544505
    .word -81053394, -649021346
    .word 87781787, 702897816
    .word -68406625, -547754482
    .word -124456624, -996565371
    .word 117746825, 942837790
    .word 5739809, 45960550
    .word 62296898, 498831876
    .word -62017265, -496592762
    .word -32030552, -256479229
.Lwntt_f4_64:
    .word 1, 8
    .word 82668523, 661954219
    .word 11122066, 89058063
    .word 107684629, 862266457
    .word -115318, -923389
    .word -97765752, -782842727
    .word -91275934, -730876607
    .word 11493169, 92029607
    .word -111243726, -890765325
    .word -7493350, -60001733
    .word 117118853, 937809411
    .word 24219832, 193936209
    .word 86218267, 690378194
    .word 10931566, 87532666
    .word 121250666, 970894205
    .word -55082018, -441059945
    .word 78522975, 628759444
    .word -114752088, -918857940
    .word -46258996, -370411088
    .word -124821721, -999488824
    .word 44498458, 356313878
    .word -34745390, -278217835
    .word -66362299, -531384887
    .word -86195106, -690192736
    .word 68482754, 548364072
    .word 14810840, 118595297
    .word -25407813, -203448766
    .word -67506203, -540544505
    .word 87781787, 702897816
    .word -124456624, -996565371
    .word 5739809, 45960550
    .word -62017265, -496592762
.Lwntt_f4_32:
    .word 1, 8
    .word 11122066, 89058063
    .word -115318, -923389
    .word -91275934, -730876607
    .word -111243726, -890765325
    .word 117118853, 937809411
    .word 86218267, 690378194
    .word 121250666, 970894205
    .word 78522975, 628759444
    .word -46258996, -370411088
    .word 44498458, 356313878
    .word -66362299, -531384887
    .word 68482754, 548364072
    .word -25407813, -203448766
    .word 87781787, 702897816
    .word 5739809, 45960550
.Lwntt_f4_16:
    .word 1, 8
    .word -115318, -923389
    .word -111243726, -890765325
    .word 86218267, 690378194
    .word 78522975, 628759444
    .word 44498458, 356313878
    .word 68482754, 548364072
    .word 87781787, 702897816
.Lwntt_f4_8:
    .word 1, 8
    .word -111243726, -890765325
    .word 78522975, 628759444
    .word 68482754, 548364072
.Lwntt_i4_256:
    .word 1, 8
    .word 94698894, 758285380
    .word 32030552, 256479229
    .word -75413849, -603863643
    .word 62017265, 496592762
    .word 110596469, 885582524
    .word -62296898, -498831876
    .word 4259409, 34106497
    .word -5739809, -45960550
    .word -95676496, -766113363
    .word -117746825, -942837790
    .word -31829826, -254871949
    .word 124456624, 996565371
    .word -9042694, -72407843
    .word 68406625, 547754482
    .word -21334361, -170831288
    .word -87781787, -702897816
    .word 11404183, 91317067
    .word 81053394, 649021346
    .word 131783803, 1055236518
    .word 67506203, 540544505
    .word 47965642, 384076767
    .word 18540649, 148461112
    .word 9816546, 78604332
    .word 25407813, 203448766
    .word 31694834, 253791024
    .word 80731427, 646443250
    .word -104937856, -840272137
    .word -14810840, -118595297
    .word -3720967, -29795014
    .word 33291135, 266573134
    .word -52878196, -423413213
    .word -68482754, -548364072
    .word -103521908, -828934173
    .word 14613703, 117016756
    .word 32662659, 261540719
    .word 86195106, 690192736
    .word 85165011, 681944424
    .word -133560109, -1069459988
    .word -71169730, -569879578
    .word 66362299, 531384887
    .word -17833385, -142797815
    .word -49799916, -398764406
    .word 47216325, 378076738
    .word 34745390, 278217835
    .word 73237183, 586434359
    .word -5607439, -44900620
    .word 10484504, 83952893
    .word -44498458, -356313878
    .word -6120222, -49006643
    .word 63199504, 506059341
    .word -25431303, -203636858
    .word 124821721, 999488824
    .word 61891875, 495588723
    .word -84887516, -679722430
    .word 35690094, 285782393
    .word 46258996, 370411088
    .word 77856053, 623419179
    .word 34117767, 273192250
    .word -2821427, -22592100
    .word 114752088, 918857940
    .word 17960386, 143814754
    .word -62925155, -503862538
    .word -36405869, -291513840
    .word -78522975, -628759444
    .word -13586414, -108790913
    .word -31234073, -250101558
    .word 85423795, 684016593
    .word 55082018, 441059945
    .word -15766141, -126244708
    .word 64923676, 519865357
    .word 50224501, 402164199
    .word -121250666, -970894205
    .word 25830357, 206832216
    .word 41989376, 336222828
    .word -62953087, -504086199
    .word -10931566, -87532666
    .word -75072247, -601128323
    .word 84163616, 673925923
    .word -60227130, -482258559
    .word -86218267, -690378194
    .word 117282818, 939122333
    .word 86647139, 693812314
    .word 11829858, 94725588
    .word -24219832, -193936209
    .word -27189077, -217711936
    .word 47684634, 381826643
    .word -5579678, -44678328
    .word -117118853, -937809411
    .word 106810059, 855263486
    .word -81207529, -650255556
    .word -53361571, -427283756
    .word 7493350, 60001733
    .word -12197401, -97668626
    .word 35688747, 285771607
    .word -123045147, -985263208
    .word 111243726, 890765325
    .word -27322793, -218782645
    .word -133081615, -1065628528
    .word -13409820, -107376866
    .word -11493169, -92029607
    .word 99824256, 799325850
    .word -82384359, -659678824
    .word 66662577, 533789313
    .word 91275934, 730876607
    .word -66809971, -534969545
    .word 60911892, 487741675
    .word -101135226, -809823220
    .word 97765752, 782842727
    .word 106010364, 848860063
    .word 20635213, 165232979
    .word 72317259, 579068223
    .word 115318, 923389
    .word 70786149, 566808118
    .word -77501245, -620578114
    .word 13065637, 104620879
    .word -107684629, -862266457
    .word 2571307, 20589306
    .word 43729975, 350160380
    .word 131191855, 1050496594
    .word -11122066, -89058063
    .word 101968852, 816498340
    .word 115993760, 928800419
    .word -107681526, -862241611
    .word -82668523, -661954219
    .word -63844756, -511226088
    .word -16565808, -132647906
    .word -131751217, -1054975591
.Lwntt_i4_128:
    .word 1, 8
    .word 32030552, 256479229
    .word 62017265, 496592762
    .word -62296898, -498831876
    .word -5739809, -45960550
    .word -117746825, -942837790
    .word 124456624, 996565371
    .word 68406625, 547754482
    .word -87781787, -702897816
    .word 81053394, 649021346
    .word 67506203, 540544505
    .word 18540649, 148461112
    .word 25407813, 203448766
    .word 80731427, 646443250
    .word -14810840, -118595297
    .word 33291135, 266573134
    .word -68482754, -548364072
    .word 14613703, 117016756
    .word 86195106, 690192736
    .word -133560109, -1069459988
    .word 66362299, 531384887
    .word -49799916, -398764406
    .word 34745390, 278217835
    .word -5607439, -44900620
    .word -44498458, -356313878
    .word 63199504, 506059341
    .word 124821721, 999488824
    .word -84887516, -679722430
    .word 46258996, 370411088
    .word 34117767, 273192250
    .word 114752088, 918857940
    .word -62925155, -503862538
    .word -78522975, -628759444
    .word -31234073, -250101558
    .word 55082018, 441059945
    .word 64923676, 519865357
    .word -121250666, -970894205
    .word 41989376, 336222828
    .word -10931566, -87532666
    .word 84163616, 673925923
    .word -86218267, -690378194
    .word 86647139, 693812314
    .word -24219832, -193936209
    .word 47684634, 381826643
    .word -117118853, -937809411
    .word -81207529, -650255556
    .word 7493350, 60001733
    .word 35688747, 285771607
    .word 111243726, 890765325
    .word -133081615, -1065628528
    .word -11493169, -92029607
    .word -82384359, -659678824
    .word 91275934, 730876607
    .word 60911892, 487741675
    .word 97765752, 782842727
    .word 20635213, 165232979
    .word 115318, 923389
    .word -77501245, -620578114
    .word -107684629, -862266457
    .word 43729975, 350160380
    .word -11122066, -89058063
    .word 115993760, 928800419
    .word -82668523, -661954219
    .word -16565808, -132647906
.Lwntt_i4_64:
    .word 1, 8
    .word 62017265, 496592762
    .word -5739809, -45960550
    .word 124456624, 996565371
    .word -87781787, -702897816
    .word 67506203, 540544505
    .word 25407813, 203448766
    .word -14810840, -118595297
    .word -68482754, -548364072
    .word 86195106, 690192736
    .word 66362299, 531384887
    .word 34745390, 278217835
    .word -44498458, -356313878
    .word 124821721, 999488824
    .word 46258996, 370411088
    .word 114752088, 918857940
    .word -78522975, -628759444
    .word 55082018, 441059945
    .word -121250666, -970894205
    .word -10931566, -87532666
    .word -86218267, -690378194
    .word -24219832, -193936209
    .word -117118853, -937809411
    .word 7493350, 60001733
    .word 111243726, 890765325
    .word -11493169, -92029607
    .word 91275934, 730876607
    .word 97765752, 782842727
    .word 115318, 923389
    .word -107684629, -862266457
    .word -11122066, -89058063
    .word -82668523, -661954219
.Lwntt_i4_32:
    .word 1, 8
    .word -5739809, -45960550
    .word -87781787, -702897816
    .word 25407813, 203448766
    .word -68482754, -548364072
    .word 66362299, 531384887
    .word -44498458, -356313878
    .word 46258996, 370411088
    .word -78522975, -628759444
    .word -121250666, -970894205
    .word -86218267, -690378194
    .word -117118853, -937809411
    .word 111243726, 890765325
    .word 91275934, 730876607
    .word 115318, 923389
    .word -11122066, -89058063
.Lwntt_i4_16:
    .word 1, 8
    .word -87781787, -702897816
    .word -68482754, -548364072
    .word -44498458, -356313878
    .word -78522975, -628759444
    .word -86218267, -690378194
    .word 111243726, 890765325
    .word 115318, 923389
.Lwntt_i4_8:
    .word 1, 8
    .word -68482754, -548364072
    .word -78522975, -628759444
    .word 111243726, 890765325
.Lwntt_bottom4:
    .word 78522975, 628759444
    .word -78522975, -628759444
.Lwntt_quartic_twists4:
    .word 1, 8
    .word -1, -8
    .word 78522975, 628759444
    .word -78522975, -628759444
    .word -111243726, -890765325
    .word 111243726, 890765325
    .word 68482754, 548364072
    .word -68482754, -548364072
    .word -115318, -923389
    .word 115318, 923389
    .word 44498458, 356313878
    .word -44498458, -356313878
    .word 86218267, 690378194
    .word -86218267, -690378194
    .word 87781787, 702897816
    .word -87781787, -702897816
    .word 11122066, 89058063
    .word -11122066, -89058063
    .word -46258996, -370411088
    .word 46258996, 370411088
    .word 117118853, 937809411
    .word -117118853, -937809411
    .word -25407813, -203448766
    .word 25407813, 203448766
    .word -91275934, -730876607
    .word 91275934, 730876607
    .word -66362299, -531384887
    .word 66362299, 531384887
    .word 121250666, 970894205
    .word -121250666, -970894205
    .word 5739809, 45960550
    .word -5739809, -45960550
    .word 82668523, 661954219
    .word -82668523, -661954219
    .word -114752088, -918857940
    .word 114752088, 918857940
    .word -7493350, -60001733
    .word 7493350, 60001733
    .word 14810840, 118595297
    .word -14810840, -118595297
    .word -97765752, -782842727
    .word 97765752, 782842727
    .word -34745390, -278217835
    .word 34745390, 278217835
    .word 10931566, 87532666
    .word -10931566, -87532666
    .word -124456624, -996565371
    .word 124456624, 996565371
    .word 107684629, 862266457
    .word -107684629, -862266457
    .word -124821721, -999488824
    .word 124821721, 999488824
    .word 24219832, 193936209
    .word -24219832, -193936209
    .word -67506203, -540544505
    .word 67506203, 540544505
    .word 11493169, 92029607
    .word -11493169, -92029607
    .word -86195106, -690192736
    .word 86195106, 690192736
    .word -55082018, -441059945
    .word 55082018, 441059945
    .word -62017265, -496592762
    .word 62017265, 496592762
    .word 16565808, 132647906
    .word -16565808, -132647906
    .word 62925155, 503862538
    .word -62925155, -503862538
    .word -35688747, -285771607
    .word 35688747, 285771607
    .word -33291135, -266573134
    .word 33291135, 266573134
    .word -20635213, -165232979
    .word 20635213, 165232979
    .word 5607439, 44900620
    .word -5607439, -44900620
    .word -84163616, -673925923
    .word 84163616, 673925923
    .word -68406625, -547754482
    .word 68406625, 547754482
    .word -43729975, -350160380
    .word 43729975, 350160380
    .word 84887516, 679722430
    .word -84887516, -679722430
    .word -47684634, -381826643
    .word 47684634, 381826643
    .word -18540649, -148461112
    .word 18540649, 148461112
    .word 82384359, 659678824
    .word -82384359, -659678824
    .word 133560109, 1069459988
    .word -133560109, -1069459988
    .word -64923676, -519865357
    .word 64923676, 519865357
    .word 62296898, 498831876
    .word -62296898, -498831876
    .word -115993760, -928800419
    .word 115993760, 928800419
    .word -34117767, -273192250
    .word 34117767, 273192250
    .word 81207529, 650255556
    .word -81207529, -650255556
    .word -80731427, -646443250
    .word 80731427, 646443250
    .word -60911892, -487741675
    .word 60911892, 487741675
    .word 49799916, 398764406
    .word -49799916, -398764406
    .word -41989376, -336222828
    .word 41989376, 336222828
    .word 117746825, 942837790
    .word -117746825, -942837790
    .word 77501245, 620578114
    .word -77501245, -620578114
    .word -63199504, -506059341
    .word 63199504, 506059341
    .word -86647139, -693812314
    .word 86647139, 693812314
    .word -81053394, -649021346
    .word 81053394, 649021346
    .word 133081615, 1065628528
    .word -133081615, -1065628528
    .word -14613703, -117016756
    .word 14613703, 117016756
    .word 31234073, 250101558
    .word -31234073, -250101558
    .word -32030552, -256479229
    .word 32030552, 256479229
    .word 131751217, 1054975591
    .word -131751217, -1054975591
    .word 36405869, 291513840
    .word -36405869, -291513840
    .word 123045147, 985263208
    .word -123045147, -985263208
    .word 52878196, 423413213
    .word -52878196, -423413213
    .word -72317259, -579068223
    .word 72317259, 579068223
    .word -10484504, -83952893
    .word 10484504, 83952893
    .word 60227130, 482258559
    .word -60227130, -482258559
    .word 21334361, 170831288
    .word -21334361, -170831288
    .word -131191855, -1050496594
    .word 131191855, 1050496594
    .word -35690094, -285782393
    .word 35690094, 285782393
    .word 5579678, 44678328
    .word -5579678, -44678328
    .word -9816546, -78604332
    .word 9816546, 78604332
    .word -66662577, -533789313
    .word 66662577, 533789313
    .word 71169730, 569879578
    .word -71169730, -569879578
    .word -50224501, -402164199
    .word 50224501, 402164199
    .word -4259409, -34106497
    .word 4259409, 34106497
    .word 107681526, 862241611
    .word -107681526, -862241611
    .word 2821427, 22592100
    .word -2821427, -22592100
    .word 53361571, 427283756
    .word -53361571, -427283756
    .word 104937856, 840272137
    .word -104937856, -840272137
    .word 101135226, 809823220
    .word -101135226, -809823220
    .word -47216325, -378076738
    .word 47216325, 378076738
    .word 62953087, 504086199
    .word -62953087, -504086199
    .word 31829826, 254871949
    .word -31829826, -254871949
    .word -13065637, -104620879
    .word 13065637, 104620879
    .word 25431303, 203636858
    .word -25431303, -203636858
    .word -11829858, -94725588
    .word 11829858, 94725588
    .word -131783803, -1055236518
    .word 131783803, 1055236518
    .word 13409820, 107376866
    .word -13409820, -107376866
    .word -32662659, -261540719
    .word 32662659, 261540719
    .word -85423795, -684016593
    .word 85423795, 684016593
    .word 75413849, 603863643
    .word -75413849, -603863643
    .word 63844756, 511226088
    .word -63844756, -511226088
    .word -17960386, -143814754
    .word 17960386, 143814754
    .word 12197401, 97668626
    .word -12197401, -97668626
    .word 3720967, 29795014
    .word -3720967, -29795014
    .word -106010364, -848860063
    .word 106010364, 848860063
    .word -73237183, -586434359
    .word 73237183, 586434359
    .word 75072247, 601128323
    .word -75072247, -601128323
    .word 9042694, 72407843
    .word -9042694, -72407843
    .word -2571307, -20589306
    .word 2571307, 20589306
    .word -61891875, -495588723
    .word 61891875, 495588723
    .word 27189077, 217711936
    .word -27189077, -217711936
    .word -47965642, -384076767
    .word 47965642, 384076767
    .word -99824256, -799325850
    .word 99824256, 799325850
    .word -85165011, -681944424
    .word 85165011, 681944424
    .word 15766141, 126244708
    .word -15766141, -126244708
    .word -110596469, -885582524
    .word 110596469, 885582524
    .word -101968852, -816498340
    .word 101968852, 816498340
    .word -77856053, -623419179
    .word 77856053, 623419179
    .word -106810059, -855263486
    .word 106810059, 855263486
    .word -31694834, -253791024
    .word 31694834, 253791024
    .word 66809971, 534969545
    .word -66809971, -534969545
    .word 17833385, 142797815
    .word -17833385, -142797815
    .word -25830357, -206832216
    .word 25830357, 206832216
    .word 95676496, 766113363
    .word -95676496, -766113363
    .word -70786149, -566808118
    .word 70786149, 566808118
    .word 6120222, 49006643
    .word -6120222, -49006643
    .word -117282818, -939122333
    .word 117282818, 939122333
    .word -11404183, -91317067
    .word 11404183, 91317067
    .word 27322793, 218782645
    .word -27322793, -218782645
    .word 103521908, 828934173
    .word -103521908, -828934173
    .word 13586414, 108790913
    .word -13586414, -108790913
    .word -94698894, -758285380
    .word 94698894, 758285380
.Lwntt_crt:
    .word 16777216, 16777216, 16777216, 16777216
    .word -1868267581, -1064189974, 277381099, 540229622
    .word 1075560442, 0, 0, 0
    .word 962068292, -322185521, -1313960213, 841492403
    .word -2079041576, 0, 0, 0
    .word -63921036, -23031379, -21985169, -10472645
    .word -6284354, 0, 0, 0
.section .note.GNU-stack,"",%progbits
