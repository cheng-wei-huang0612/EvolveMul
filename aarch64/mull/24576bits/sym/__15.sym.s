// @id: mull_24576bits__15
// @tags: ntt, neon, dif-dit, mixed-radix, crt5
// @parent: mull_24576bits__4
// @note: Split 192 quartic columns into a ternary axis and 64 binary frequencies.
// @wide-recipe: wide-ntt crt5 b4 u4 l29 columns select-outer fused-input ld2-input join-scale scale-tail shift peel-units wide-points mixed-stage vec-crt signed-crt stream-crt factor-crt shifted-carry twin-forward quartic-axis vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16
// @region-live-vectors: v22, v23, v24, v25, v26, v27, v28, v29, v30, v31
// @wide-ntt-gpr-pool: x19-x28
// @wide-ntt-neon-pool: d8-d15
// @m4-ntt: orbit01 good-thomas quartic-64 paired-32-16 vector-crt
// Use the prime basis of __4.sym.s, SHA-256 6c9176083d82b834889d6aff6e87ea8142cc7773dda88b668a0f5ab07ed01dcc.
// Load 384 unsigned radix-2^64 limbs and pad to 768 coefficients implicitly.
// Three length-64 transforms act on y=x^4. The constant W assigned to A
// includes the inverse CRT cofactor, inverse length 192 and Montgomery 2^32.
// Let w have order 192 and t=w^64. For column j mod 3, project into
// t^(j*k)*(U+t^k*V) at row k. V vanishes in the second half of each row.
// The quotient for row k and dyadic frequency i is x^4-w^(3i+64k).
// The inverse stores row r at phase j+r modulo 3, undoing the permutation.
// Open sum folds (), last left folds (1, 2), final ternary repairs ().
// CRT raw sum bound 6583427519, quotient error <= 7790399/2^28.
// Signed carry and dot bound 5194330402391050598. Frame including ABI saves 18592 bytes.
// Recover S + 2^13*(L+2^32*H+2^64*N+2^96*8*S) by the two-add carry.
// Modulus 268369921; root 200660023; fused span-8 magnitude 1673532121; inverse residue magnitude 1333523443.
// Modulus 268271617; root 59642828; fused span-8 magnitude 1795583210; inverse residue magnitude 1331530160.
// Modulus 268148737; root 126319214; fused span-8 magnitude 1878191141; inverse residue magnitude 1365821975.
// Modulus 268001281; root 36154299; fused span-8 magnitude 1729797574; inverse residue magnitude 1280617135.
// Modulus 267804673; root 50013978; fused span-8 magnitude 1830120744; inverse residue magnitude 1351864624.

.text
.p2align 6
.global mul24576
.type mul24576, %function
mul24576:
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
    sub sp, sp, #4, lsl #12
    sub sp, sp, #2048
    add x3, sp, #0
    add x4, x3, #3072
    add x4, sp, #3, lsl #12
    add x4, x4, #3072
    add x3, sp, #0
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q25, q24, [x7, #64]
    ldr q23, [x7, #96]
    ldr x13, [x7, #112]
    ldr w14, [x7]
    mov x5, x1
    add x6, x1, #1024
    add x8, x1, #2048
    mov x11, x2
    add x12, x2, #1024
    add x15, x2, #2048
    mov x10, x3
    mov x16, x4
    adr x7, .Lwntt_open0
    bl .Lwntt_open
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f0_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_0
    adr x12, .Lwntt_quartic_twists0
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i0_layers_16
    mov x9, #6
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    adr x7, .Lwntt_close0
    ldr q23, [x7], #16
    bl .Lwntt_close
    add x3, sp, #3072
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q25, q24, [x7, #64]
    ldr q23, [x7, #96]
    ldr x13, [x7, #112]
    ldr w14, [x7]
    mov x5, x1
    add x6, x1, #1024
    add x8, x1, #2048
    mov x11, x2
    add x12, x2, #1024
    add x15, x2, #2048
    mov x10, x3
    mov x16, x4
    adr x7, .Lwntt_open1
    bl .Lwntt_open
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f1_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_1
    adr x12, .Lwntt_quartic_twists1
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i1_layers_16
    mov x9, #6
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    adr x7, .Lwntt_close1
    ldr q23, [x7], #16
    bl .Lwntt_close
    add x3, sp, #1, lsl #12
    add x3, x3, #2048
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q25, q24, [x7, #64]
    ldr q23, [x7, #96]
    ldr x13, [x7, #112]
    ldr w14, [x7]
    mov x5, x1
    add x6, x1, #1024
    add x8, x1, #2048
    mov x11, x2
    add x12, x2, #1024
    add x15, x2, #2048
    mov x10, x3
    mov x16, x4
    adr x7, .Lwntt_open2
    bl .Lwntt_open
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f2_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_2
    adr x12, .Lwntt_quartic_twists2
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i2_layers_16
    mov x9, #6
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    adr x7, .Lwntt_close2
    ldr q23, [x7], #16
    bl .Lwntt_close
    add x3, sp, #2, lsl #12
    add x3, x3, #1024
    adr x7, .Lwntt_constants3
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q25, q24, [x7, #64]
    ldr q23, [x7, #96]
    ldr x13, [x7, #112]
    ldr w14, [x7]
    mov x5, x1
    add x6, x1, #1024
    add x8, x1, #2048
    mov x11, x2
    add x12, x2, #1024
    add x15, x2, #2048
    mov x10, x3
    mov x16, x4
    adr x7, .Lwntt_open3
    bl .Lwntt_open
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f3_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_3
    adr x12, .Lwntt_quartic_twists3
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i3_layers_16
    mov x9, #6
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    adr x7, .Lwntt_close3
    ldr q23, [x7], #16
    bl .Lwntt_close
    add x3, sp, #3, lsl #12
    adr x7, .Lwntt_constants4
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q25, q24, [x7, #64]
    ldr q23, [x7, #96]
    ldr x13, [x7, #112]
    ldr w14, [x7]
    mov x5, x1
    add x6, x1, #1024
    add x8, x1, #2048
    mov x11, x2
    add x12, x2, #1024
    add x15, x2, #2048
    mov x10, x3
    mov x16, x4
    adr x7, .Lwntt_open4
    bl .Lwntt_open
    mov x5, x3
    mov x12, x4
    adr x7, .Lwntt_f4_layers_16
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x9, #1
    bl .Lwntt_pair_dif_100_short
    mov x9, #1
    bl .Lwntt_pair_dif_000_short
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_radix8_4
    adr x12, .Lwntt_quartic_twists4
    ldp q23, q24, [x7, #16]
    ldp q25, q26, [x7, #48]
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x9, #1
    bl .Lwntt_spectral_radix8_1
    mov x9, #1
    bl .Lwntt_spectral_radix8_0
    mov x5, x3
    adr x7, .Lwntt_i4_layers_16
    mov x9, #6
    bl .Lwntt_pair_dit_010_short
    mov x5, x3
    adr x7, .Lwntt_close4
    ldr q23, [x7], #16
    bl .Lwntt_close
    add x8, sp, #0
    add x6, sp, #3072
    add x10, sp, #1, lsl #12
    add x10, x10, #2048
    add x12, sp, #2, lsl #12
    add x12, x12, #1024
    mov x5, x3
    adr x7, .Lwntt_crt
    mov x9, #3072
    bl .Lwntt_pack
    b .Lwntt_restore_gprs
.Lwntt_open:
    mov x9, #11
.Lwntt_open_0:

    // Fuse the ternary projection for input phase 0 with the first binary layer.
slothy_zone0_begin:
// CFGpreprocessor v1 input=b5cf9a1c61bcc0c0ed4e6ff93f61fc0125f9371a6ad213b27ca9b6a6397f45bb preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ld2 {v<limbs_low_14>.4s, v<limbs_high_15>.4s}, [x8] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ld2 {v<limbs_low_8>.4s, v<limbs_high_9>.4s}, [x6] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    umull2 v<projection_sum_17>.2d, v<limbs_low_14>.4s, v31.4s
    umull v<projection_sum_16>.2d, v<limbs_low_14>.2s, v31.2s
    umull2 v<projection_sum_11>.2d, v<limbs_low_8>.4s, v31.4s
    umull v<projection_sum_10>.2d, v<limbs_low_8>.2s, v31.2s
    umlal v<projection_sum_10>.2d, v<limbs_high_9>.2s, v24.2s
    mul v<mul_13>.4s, v<limbs_low_8>.4s, v30.4s
    mul v<mul_19>.4s, v<limbs_low_14>.4s, v30.4s
    umlal v<projection_sum_16>.2d, v<limbs_high_15>.2s, v24.2s
    umlal2 v<projection_sum_17>.2d, v<limbs_high_15>.4s, v24.4s
    umlal2 v<projection_sum_11>.2d, v<limbs_high_9>.4s, v24.4s
    uzp2 v<uzp2_12>.4s, v<projection_sum_10>.4s, v<projection_sum_11>.4s
    mla v<mul_13>.4s, v<limbs_high_9>.4s, v25.4s
    ld2 {v<limbs_low_2>.4s, v<limbs_high_3>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    mla v<mul_19>.4s, v<limbs_high_15>.4s, v25.4s
    umull v<projection_sum_4>.2d, v<limbs_low_2>.2s, v31.2s
    umlal v<projection_sum_4>.2d, v<limbs_high_3>.2s, v24.2s
    uzp2 v<uzp2_18>.4s, v<projection_sum_16>.4s, v<projection_sum_17>.4s
    umull2 v<projection_sum_5>.2d, v<limbs_low_2>.4s, v31.4s
    mul v<mul_7>.4s, v<limbs_low_2>.4s, v30.4s
    umlal2 v<projection_sum_5>.2d, v<limbs_high_3>.4s, v24.4s
    mla v<mul_7>.4s, v<limbs_high_3>.4s, v25.4s
    mls v<mul_19>.4s, v<uzp2_18>.4s, v28.4s
    uzp2 v<uzp2_6>.4s, v<projection_sum_4>.4s, v<projection_sum_5>.4s
    mls v<mul_13>.4s, v<uzp2_12>.4s, v28.4s
    mls v<mul_7>.4s, v<uzp2_6>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<mul_13>.4s, v23.s[1]
    mul v<column_product_20>.4s, v<mul_19>.4s, v23.s[0]
    mul v<column_product_22>.4s, v<mul_13>.4s, v23.s[0]
    sqrdmulh v<column_quotient_21>.4s, v<mul_19>.4s, v23.s[1]
    mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s
    sub v<sub_25>.4s, v<mul_7>.4s, v<mul_19>.4s
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    sub v<sub_26>.4s, v<sub_25>.4s, v<column_product_20>.4s
    add v<add_28>.4s, v<mul_7>.4s, v<mul_19>.4s
    add v<add_24>.4s, v<mul_7>.4s, v<column_product_20>.4s
    add v<add_27>.4s, v<mul_13>.4s, v<column_product_22>.4s
    add v<add_34>.4s, v<add_24>.4s, v<add_27>.4s
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_33>.4s, v<add_24>.4s, v<add_27>.4s
    sub v<sub_30>.4s, v<add_28>.4s, v<mul_13>.4s
    add v<add_29>.4s, v<add_28>.4s, v<mul_13>.4s
    sub v<sub_38>.4s, v<sub_26>.4s, v<column_product_22>.4s
    add v<add_37>.4s, v<sub_26>.4s, v<column_product_22>.4s
    mul v<column_product_35>.4s, v<add_34>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_36>.4s, v<add_34>.4s, v<input_1>.s[1]
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    sqrdmulh v<column_quotient_32>.4s, v<sub_30>.4s, v<input_1>.s[1]
    mul v<column_product_31>.4s, v<sub_30>.4s, v<input_1>.s[0]
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    mul v<column_product_39>.4s, v<sub_38>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_40>.4s, v<sub_38>.4s, v<input_1>.s[1]
    mls v<column_product_39>.4s, v<column_quotient_40>.4s, v28.4s
    str q<column_product_31>, [x10, #512] // @slothy:writes=[ntt_x10_512]
    str q<add_37>, [x10, #2048] // @slothy:writes=[ntt_x10_2048]
    str q<sub_33>, [x10, #1024] // @slothy:writes=[ntt_x10_1024]
    str q<column_product_39>, [x10, #2560] // @slothy:writes=[ntt_x10_2560]
    str q<add_29>, [x10] // @slothy:writes=[ntt_x10_0]
    str q<column_product_35>, [x10, #1536] // @slothy:writes=[ntt_x10_1536]
    ldp x<right_limb_57>, x<right_limb_58>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_8]
    umulh x<umulh_61>, x<right_limb_58>, x13
    msub w<msub_62>, w<umulh_61>, w14, w<right_limb_58>
    umulh x<umulh_59>, x<right_limb_57>, x13
    msub w<msub_60>, w<umulh_59>, w14, w<right_limb_57>
    orr x<orr_63>, x<msub_60>, x<msub_62>, lsl #32
    ldp x<right_limb_72>, x<right_limb_73>, [x15, #0] // @slothy:reads=[ntt_x15_0,ntt_x15_8]
    dup v<scalar_digits_56>.2d, x<orr_63>
    umulh x<umulh_74>, x<right_limb_72>, x13
    msub w<msub_75>, w<umulh_74>, w14, w<right_limb_72>
    umulh x<umulh_76>, x<right_limb_73>, x13
    msub w<msub_77>, w<umulh_76>, w14, w<right_limb_73>
    orr x<orr_78>, x<msub_75>, x<msub_77>, lsl #32
    ldp x<right_limb_64>, x<right_limb_65>, [x12, #16] // @slothy:reads=[ntt_x12_16,ntt_x12_24]
    dup v<scalar_digits_71>.2d, x<orr_78>
    umulh x<umulh_68>, x<right_limb_65>, x13
    msub w<msub_69>, w<umulh_68>, w14, w<right_limb_65>
    umulh x<umulh_66>, x<right_limb_64>, x13
    msub w<msub_67>, w<umulh_66>, w14, w<right_limb_64>
    orr x<orr_70>, x<msub_67>, x<msub_69>, lsl #32
    ldp x<right_limb_79>, x<right_limb_80>, [x15, #16] // @slothy:reads=[ntt_x15_16,ntt_x15_24]
    ins v<scalar_digits_56>.d[1], x<orr_70>
    umulh x<umulh_83>, x<right_limb_80>, x13
    msub w<msub_84>, w<umulh_83>, w14, w<right_limb_80>
    umulh x<umulh_81>, x<right_limb_79>, x13
    msub w<msub_82>, w<umulh_81>, w14, w<right_limb_79>
    orr x<orr_85>, x<msub_82>, x<msub_84>, lsl #32
    ldp x<right_limb_42>, x<right_limb_43>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_8]
    ins v<scalar_digits_71>.d[1], x<orr_85>
    umulh x<umulh_46>, x<right_limb_43>, x13
    msub w<msub_47>, w<umulh_46>, w14, w<right_limb_43>
    umulh x<umulh_44>, x<right_limb_42>, x13
    msub w<msub_45>, w<umulh_44>, w14, w<right_limb_42>
    orr x<orr_48>, x<msub_45>, x<msub_47>, lsl #32
    ldp x<right_limb_49>, x<right_limb_50>, [x11, #16] // @slothy:reads=[ntt_x11_16,ntt_x11_24]
    dup v<scalar_digits_41>.2d, x<orr_48>
    umulh x<umulh_51>, x<right_limb_49>, x13
    msub w<msub_52>, w<umulh_51>, w14, w<right_limb_49>
    umulh x<umulh_53>, x<right_limb_50>, x13
    msub w<msub_54>, w<umulh_53>, w14, w<right_limb_50>
    orr x<orr_55>, x<msub_52>, x<msub_54>, lsl #32
    ins v<scalar_digits_41>.d[1], x<orr_55>
    mul v<column_product_86>.4s, v<scalar_digits_71>.4s, v23.s[0]
    sqrdmulh v<column_quotient_89>.4s, v<scalar_digits_56>.4s, v23.s[1]
    sqrdmulh v<column_quotient_87>.4s, v<scalar_digits_71>.4s, v23.s[1]
    mul v<column_product_88>.4s, v<scalar_digits_56>.4s, v23.s[0]
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    sub v<sub_91>.4s, v<scalar_digits_41>.4s, v<scalar_digits_71>.4s
    mls v<column_product_88>.4s, v<column_quotient_89>.4s, v28.4s
    add v<add_94>.4s, v<scalar_digits_41>.4s, v<scalar_digits_71>.4s
    sub v<sub_92>.4s, v<sub_91>.4s, v<column_product_86>.4s
    add v<add_93>.4s, v<scalar_digits_56>.4s, v<column_product_88>.4s
    add v<add_90>.4s, v<scalar_digits_41>.4s, v<column_product_86>.4s
    sub v<sub_96>.4s, v<add_94>.4s, v<scalar_digits_56>.4s
    add v<add_95>.4s, v<add_94>.4s, v<scalar_digits_56>.4s
    sqrdmulh v<column_quotient_98>.4s, v<sub_96>.4s, v<input_1>.s[1]
    str q<add_95>, [x16] // @slothy:writes=[ntt_x16_0]
    sub v<sub_104>.4s, v<sub_92>.4s, v<column_product_88>.4s
    add v<add_103>.4s, v<sub_92>.4s, v<column_product_88>.4s
    add v<add_100>.4s, v<add_90>.4s, v<add_93>.4s
    sub v<sub_99>.4s, v<add_90>.4s, v<add_93>.4s
    mul v<column_product_97>.4s, v<sub_96>.4s, v<input_1>.s[0]
    str q<add_103>, [x16, #2048] // @slothy:writes=[ntt_x16_2048]
    str q<sub_99>, [x16, #1024] // @slothy:writes=[ntt_x16_1024]
    sqrdmulh v<column_quotient_102>.4s, v<add_100>.4s, v<input_1>.s[1]
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<input_1>.s[1]
    mul v<column_product_101>.4s, v<add_100>.4s, v<input_1>.s[0]
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    mul v<column_product_105>.4s, v<sub_104>.4s, v<input_1>.s[0]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    str q<column_product_97>, [x16, #512] // @slothy:writes=[ntt_x16_512]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    str q<column_product_105>, [x16, #2560] // @slothy:writes=[ntt_x16_2560]
    str q<column_product_101>, [x16, #1536] // @slothy:writes=[ntt_x16_1536]
slothy_zone0_end:
    add x5, x5, #96
    add x6, x6, #96
    add x8, x8, #96
    add x11, x11, #96
    add x12, x12, #96
    add x15, x15, #96
    add x10, x10, #48
    add x16, x16, #48
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_open_0
    sub x5, x5, #1024
    sub x6, x6, #1024
    sub x8, x8, #1024
    sub x11, x11, #1024
    sub x12, x12, #1024
    sub x15, x15, #1024
    sub x10, x10, #512
    sub x16, x16, #512
    mov x9, #11
.Lwntt_open_1:

    // Fuse the ternary projection for input phase 1 with the first binary layer.
slothy_zone1_begin:
    ld2 {v<limbs_low_14>.4s, v<limbs_high_15>.4s}, [x8] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ld2 {v<limbs_low_2>.4s, v<limbs_high_3>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    umull v<projection_sum_4>.2d, v<limbs_low_2>.2s, v31.2s
    umull2 v<projection_sum_17>.2d, v<limbs_low_14>.4s, v31.4s
    umull v<projection_sum_16>.2d, v<limbs_low_14>.2s, v31.2s
    umlal v<projection_sum_4>.2d, v<limbs_high_3>.2s, v24.2s
    mul v<mul_19>.4s, v<limbs_low_14>.4s, v30.4s
    umlal v<projection_sum_16>.2d, v<limbs_high_15>.2s, v24.2s
    umlal2 v<projection_sum_17>.2d, v<limbs_high_15>.4s, v24.4s
    mla v<mul_19>.4s, v<limbs_high_15>.4s, v25.4s
    umull2 v<projection_sum_5>.2d, v<limbs_low_2>.4s, v31.4s
    mul v<mul_7>.4s, v<limbs_low_2>.4s, v30.4s
    umlal2 v<projection_sum_5>.2d, v<limbs_high_3>.4s, v24.4s
    mla v<mul_7>.4s, v<limbs_high_3>.4s, v25.4s
    uzp2 v<uzp2_6>.4s, v<projection_sum_4>.4s, v<projection_sum_5>.4s
    uzp2 v<uzp2_18>.4s, v<projection_sum_16>.4s, v<projection_sum_17>.4s
    mls v<mul_7>.4s, v<uzp2_6>.4s, v28.4s
    mls v<mul_19>.4s, v<uzp2_18>.4s, v28.4s
    ld2 {v<limbs_low_8>.4s, v<limbs_high_9>.4s}, [x6] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    sub v<sub_20>.4s, v<mul_7>.4s, v<mul_19>.4s
    umull2 v<projection_sum_11>.2d, v<limbs_low_8>.4s, v31.4s
    umull v<projection_sum_10>.2d, v<limbs_low_8>.2s, v31.2s
    umlal v<projection_sum_10>.2d, v<limbs_high_9>.2s, v24.2s
    mul v<mul_13>.4s, v<limbs_low_8>.4s, v30.4s
    umlal2 v<projection_sum_11>.2d, v<limbs_high_9>.4s, v24.4s
    uzp2 v<uzp2_12>.4s, v<projection_sum_10>.4s, v<projection_sum_11>.4s
    sqrdmulh v<column_quotient_22>.4s, v<sub_20>.4s, v23.s[1]
    mul v<column_product_21>.4s, v<sub_20>.4s, v23.s[0]
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    mla v<mul_13>.4s, v<limbs_high_9>.4s, v25.4s
    add v<add_24>.4s, v<column_product_21>.4s, v<mul_7>.4s
    mls v<mul_13>.4s, v<uzp2_12>.4s, v28.4s
    add v<add_25>.4s, v<mul_7>.4s, v<mul_19>.4s
    sub v<sub_23>.4s, v<column_product_21>.4s, v<mul_19>.4s
    add v<add_35>.4s, v<add_24>.4s, v<mul_13>.4s
    sub v<sub_27>.4s, v<add_25>.4s, v<mul_13>.4s
    neg v<negated_sum_36>.4s, v<add_35>.4s
    sub v<sub_31>.4s, v<sub_23>.4s, v<mul_13>.4s
    add v<add_30>.4s, v<sub_23>.4s, v<mul_13>.4s
    add v<add_26>.4s, v<add_25>.4s, v<mul_13>.4s
    sub v<sub_34>.4s, v<mul_13>.4s, v<add_24>.4s
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    str q<add_30>, [x10, #1024] // @slothy:writes=[ntt_x10_1024]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v<input_1>.s[1]
    mul v<column_product_32>.4s, v<sub_31>.4s, v<input_1>.s[0]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    sqrdmulh v<column_quotient_29>.4s, v<sub_27>.4s, v<input_1>.s[1]
    mul v<column_product_28>.4s, v<sub_27>.4s, v<input_1>.s[0]
    mls v<column_product_28>.4s, v<column_quotient_29>.4s, v28.4s
    sqrdmulh v<column_quotient_38>.4s, v<negated_sum_36>.4s, v<input_1>.s[1]
    mul v<column_product_37>.4s, v<negated_sum_36>.4s, v<input_1>.s[0]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    str q<column_product_32>, [x10, #1536] // @slothy:writes=[ntt_x10_1536]
    str q<sub_34>, [x10, #2048] // @slothy:writes=[ntt_x10_2048]
    str q<add_26>, [x10] // @slothy:writes=[ntt_x10_0]
    str q<column_product_28>, [x10, #512] // @slothy:writes=[ntt_x10_512]
    str q<column_product_37>, [x10, #2560] // @slothy:writes=[ntt_x10_2560]
    ldp x<right_limb_70>, x<right_limb_71>, [x15, #0] // @slothy:reads=[ntt_x15_0,ntt_x15_8]
    umulh x<umulh_72>, x<right_limb_70>, x13
    msub w<msub_73>, w<umulh_72>, w14, w<right_limb_70>
    umulh x<umulh_74>, x<right_limb_71>, x13
    msub w<msub_75>, w<umulh_74>, w14, w<right_limb_71>
    orr x<orr_76>, x<msub_73>, x<msub_75>, lsl #32
    ldp x<right_limb_40>, x<right_limb_41>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_8]
    dup v<scalar_digits_69>.2d, x<orr_76>
    umulh x<umulh_42>, x<right_limb_40>, x13
    msub w<msub_43>, w<umulh_42>, w14, w<right_limb_40>
    umulh x<umulh_44>, x<right_limb_41>, x13
    msub w<msub_45>, w<umulh_44>, w14, w<right_limb_41>
    orr x<orr_46>, x<msub_43>, x<msub_45>, lsl #32
    ldp x<right_limb_77>, x<right_limb_78>, [x15, #16] // @slothy:reads=[ntt_x15_16,ntt_x15_24]
    dup v<scalar_digits_39>.2d, x<orr_46>
    umulh x<umulh_81>, x<right_limb_78>, x13
    msub w<msub_82>, w<umulh_81>, w14, w<right_limb_78>
    umulh x<umulh_79>, x<right_limb_77>, x13
    msub w<msub_80>, w<umulh_79>, w14, w<right_limb_77>
    orr x<orr_83>, x<msub_80>, x<msub_82>, lsl #32
    ldp x<right_limb_47>, x<right_limb_48>, [x11, #16] // @slothy:reads=[ntt_x11_16,ntt_x11_24]
    ins v<scalar_digits_69>.d[1], x<orr_83>
    umulh x<umulh_49>, x<right_limb_47>, x13
    msub w<msub_50>, w<umulh_49>, w14, w<right_limb_47>
    umulh x<umulh_51>, x<right_limb_48>, x13
    msub w<msub_52>, w<umulh_51>, w14, w<right_limb_48>
    orr x<orr_53>, x<msub_50>, x<msub_52>, lsl #32
    ldp x<right_limb_55>, x<right_limb_56>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_8]
    ins v<scalar_digits_39>.d[1], x<orr_53>
    umulh x<umulh_57>, x<right_limb_55>, x13
    msub w<msub_58>, w<umulh_57>, w14, w<right_limb_55>
    umulh x<umulh_59>, x<right_limb_56>, x13
    sub v<sub_84>.4s, v<scalar_digits_39>.4s, v<scalar_digits_69>.4s
    msub w<msub_60>, w<umulh_59>, w14, w<right_limb_56>
    add v<add_89>.4s, v<scalar_digits_39>.4s, v<scalar_digits_69>.4s
    mul v<column_product_85>.4s, v<sub_84>.4s, v23.s[0]
    orr x<orr_61>, x<msub_58>, x<msub_60>, lsl #32
    ldp x<right_limb_62>, x<right_limb_63>, [x12, #16] // @slothy:reads=[ntt_x12_16,ntt_x12_24]
    sqrdmulh v<column_quotient_86>.4s, v<sub_84>.4s, v23.s[1]
    mls v<column_product_85>.4s, v<column_quotient_86>.4s, v28.4s
    dup v<scalar_digits_54>.2d, x<orr_61>
    umulh x<umulh_66>, x<right_limb_63>, x13
    msub w<msub_67>, w<umulh_66>, w14, w<right_limb_63>
    umulh x<umulh_64>, x<right_limb_62>, x13
    msub w<msub_65>, w<umulh_64>, w14, w<right_limb_62>
    orr x<orr_68>, x<msub_65>, x<msub_67>, lsl #32
    ins v<scalar_digits_54>.d[1], x<orr_68>
    add v<add_88>.4s, v<column_product_85>.4s, v<scalar_digits_39>.4s
    sub v<sub_87>.4s, v<column_product_85>.4s, v<scalar_digits_69>.4s
    add v<add_99>.4s, v<add_88>.4s, v<scalar_digits_54>.4s
    sub v<sub_95>.4s, v<sub_87>.4s, v<scalar_digits_54>.4s
    sub v<sub_98>.4s, v<scalar_digits_54>.4s, v<add_88>.4s
    add v<add_94>.4s, v<sub_87>.4s, v<scalar_digits_54>.4s
    str q<add_94>, [x16, #1024] // @slothy:writes=[ntt_x16_1024]
    add v<add_90>.4s, v<add_89>.4s, v<scalar_digits_54>.4s
    sub v<sub_91>.4s, v<add_89>.4s, v<scalar_digits_54>.4s
    sqrdmulh v<column_quotient_97>.4s, v<sub_95>.4s, v<input_1>.s[1]
    str q<add_90>, [x16] // @slothy:writes=[ntt_x16_0]
    sqrdmulh v<column_quotient_93>.4s, v<sub_91>.4s, v<input_1>.s[1]
    mul v<column_product_92>.4s, v<sub_91>.4s, v<input_1>.s[0]
    neg v<negated_sum_100>.4s, v<add_99>.4s
    str q<sub_98>, [x16, #2048] // @slothy:writes=[ntt_x16_2048]
    mul v<column_product_96>.4s, v<sub_95>.4s, v<input_1>.s[0]
    mul v<column_product_101>.4s, v<negated_sum_100>.4s, v<input_1>.s[0]
    mls v<column_product_92>.4s, v<column_quotient_93>.4s, v28.4s
    mls v<column_product_96>.4s, v<column_quotient_97>.4s, v28.4s
    sqrdmulh v<column_quotient_102>.4s, v<negated_sum_100>.4s, v<input_1>.s[1]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    str q<column_product_96>, [x16, #1536] // @slothy:writes=[ntt_x16_1536]
    str q<column_product_92>, [x16, #512] // @slothy:writes=[ntt_x16_512]
    str q<column_product_101>, [x16, #2560] // @slothy:writes=[ntt_x16_2560]
slothy_zone1_end:
    add x5, x5, #96
    add x6, x6, #96
    add x8, x8, #96
    add x11, x11, #96
    add x12, x12, #96
    add x15, x15, #96
    add x10, x10, #48
    add x16, x16, #48
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_open_1
    sub x5, x5, #1024
    sub x6, x6, #1024
    sub x8, x8, #1024
    sub x11, x11, #1024
    sub x12, x12, #1024
    sub x15, x15, #1024
    sub x10, x10, #512
    sub x16, x16, #512
    mov x9, #10
.Lwntt_open_2:

    // Fuse the ternary projection for input phase 2 with the first binary layer.
slothy_zone2_begin:
    ld2 {v<limbs_low_2>.4s, v<limbs_high_3>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ld2 {v<limbs_low_8>.4s, v<limbs_high_9>.4s}, [x6] // @slothy:reads=[ntt_x6_0,ntt_x6_16]
    umull v<projection_sum_10>.2d, v<limbs_low_8>.2s, v31.2s
    umull v<projection_sum_4>.2d, v<limbs_low_2>.2s, v31.2s
    umull2 v<projection_sum_5>.2d, v<limbs_low_2>.4s, v31.4s
    mul v<mul_7>.4s, v<limbs_low_2>.4s, v30.4s
    umlal v<projection_sum_4>.2d, v<limbs_high_3>.2s, v24.2s
    umlal2 v<projection_sum_5>.2d, v<limbs_high_3>.4s, v24.4s
    mla v<mul_7>.4s, v<limbs_high_3>.4s, v25.4s
    uzp2 v<uzp2_6>.4s, v<projection_sum_4>.4s, v<projection_sum_5>.4s
    mls v<mul_7>.4s, v<uzp2_6>.4s, v28.4s
    umull2 v<projection_sum_11>.2d, v<limbs_low_8>.4s, v31.4s
    umlal v<projection_sum_10>.2d, v<limbs_high_9>.2s, v24.2s
    mul v<mul_13>.4s, v<limbs_low_8>.4s, v30.4s
    umlal2 v<projection_sum_11>.2d, v<limbs_high_9>.4s, v24.4s
    uzp2 v<uzp2_12>.4s, v<projection_sum_10>.4s, v<projection_sum_11>.4s
    mla v<mul_13>.4s, v<limbs_high_9>.4s, v25.4s
    ld2 {v<limbs_low_14>.4s, v<limbs_high_15>.4s}, [x8] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    umull v<projection_sum_16>.2d, v<limbs_low_14>.2s, v31.2s
    umlal v<projection_sum_16>.2d, v<limbs_high_15>.2s, v24.2s
    mls v<mul_13>.4s, v<uzp2_12>.4s, v28.4s
    umull2 v<projection_sum_17>.2d, v<limbs_low_14>.4s, v31.4s
    mul v<mul_19>.4s, v<limbs_low_14>.4s, v30.4s
    umlal2 v<projection_sum_17>.2d, v<limbs_high_15>.4s, v24.4s
    mla v<mul_19>.4s, v<limbs_high_15>.4s, v25.4s
    mul v<column_product_20>.4s, v<mul_7>.4s, v23.s[0]
    sqrdmulh v<column_quotient_21>.4s, v<mul_7>.4s, v23.s[1]
    mls v<column_product_20>.4s, v<column_quotient_21>.4s, v28.4s
    uzp2 v<uzp2_18>.4s, v<projection_sum_16>.4s, v<projection_sum_17>.4s
    mls v<mul_19>.4s, v<uzp2_18>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<mul_13>.4s, v23.s[1]
    mul v<column_product_22>.4s, v<mul_13>.4s, v23.s[0]
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    sub v<sub_24>.4s, v<mul_19>.4s, v<mul_7>.4s
    sub v<sub_25>.4s, v<sub_24>.4s, v<column_product_20>.4s
    add v<add_26>.4s, v<mul_19>.4s, v<column_product_20>.4s
    add v<add_28>.4s, v<mul_7>.4s, v<mul_19>.4s
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    sub v<sub_30>.4s, v<add_28>.4s, v<mul_13>.4s
    mul v<column_product_31>.4s, v<sub_30>.4s, v<input_1>.s[0]
    add v<add_29>.4s, v<add_28>.4s, v<mul_13>.4s
    add v<add_27>.4s, v<mul_13>.4s, v<column_product_22>.4s
    sqrdmulh v<column_quotient_32>.4s, v<sub_30>.4s, v<input_1>.s[1]
    mls v<column_product_31>.4s, v<column_quotient_32>.4s, v28.4s
    str q<column_product_31>, [x10, #512] // @slothy:writes=[ntt_x10_512]
    add v<add_33>.4s, v<sub_25>.4s, v<column_product_22>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<column_product_22>.4s
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_1>.s[1]
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    str q<column_product_35>, [x10, #1536] // @slothy:writes=[ntt_x10_1536]
    sub v<sub_37>.4s, v<add_26>.4s, v<add_27>.4s
    add v<add_38>.4s, v<add_26>.4s, v<add_27>.4s
    mul v<column_product_39>.4s, v<add_38>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_40>.4s, v<add_38>.4s, v<input_1>.s[1]
    mls v<column_product_39>.4s, v<column_quotient_40>.4s, v28.4s
    str q<sub_37>, [x10, #2048] // @slothy:writes=[ntt_x10_2048]
    str q<column_product_39>, [x10, #2560] // @slothy:writes=[ntt_x10_2560]
    str q<add_29>, [x10] // @slothy:writes=[ntt_x10_0]
    str q<add_33>, [x10, #1024] // @slothy:writes=[ntt_x10_1024]
    ldp x<right_limb_42>, x<right_limb_43>, [x11, #0] // @slothy:reads=[ntt_x11_0,ntt_x11_8]
    umulh x<umulh_44>, x<right_limb_42>, x13
    msub w<msub_45>, w<umulh_44>, w14, w<right_limb_42>
    umulh x<umulh_46>, x<right_limb_43>, x13
    msub w<msub_47>, w<umulh_46>, w14, w<right_limb_43>
    orr x<orr_48>, x<msub_45>, x<msub_47>, lsl #32
    dup v<scalar_digits_41>.2d, x<orr_48>
    ldp x<right_limb_49>, x<right_limb_50>, [x11, #16] // @slothy:reads=[ntt_x11_16,ntt_x11_24]
    umulh x<umulh_51>, x<right_limb_49>, x13
    msub w<msub_52>, w<umulh_51>, w14, w<right_limb_49>
    umulh x<umulh_53>, x<right_limb_50>, x13
    msub w<msub_54>, w<umulh_53>, w14, w<right_limb_50>
    orr x<orr_55>, x<msub_52>, x<msub_54>, lsl #32
    ins v<scalar_digits_41>.d[1], x<orr_55>
    ldp x<right_limb_57>, x<right_limb_58>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_8]
    umulh x<umulh_59>, x<right_limb_57>, x13
    msub w<msub_60>, w<umulh_59>, w14, w<right_limb_57>
    umulh x<umulh_61>, x<right_limb_58>, x13
    msub w<msub_62>, w<umulh_61>, w14, w<right_limb_58>
    orr x<orr_63>, x<msub_60>, x<msub_62>, lsl #32
    dup v<scalar_digits_56>.2d, x<orr_63>
    ldp x<right_limb_64>, x<right_limb_65>, [x12, #16] // @slothy:reads=[ntt_x12_16,ntt_x12_24]
    umulh x<umulh_66>, x<right_limb_64>, x13
    msub w<msub_67>, w<umulh_66>, w14, w<right_limb_64>
    umulh x<umulh_68>, x<right_limb_65>, x13
    msub w<msub_69>, w<umulh_68>, w14, w<right_limb_65>
    orr x<orr_70>, x<msub_67>, x<msub_69>, lsl #32
    ins v<scalar_digits_56>.d[1], x<orr_70>
    ldp x<right_limb_72>, x<right_limb_73>, [x15, #0] // @slothy:reads=[ntt_x15_0,ntt_x15_8]
    umulh x<umulh_74>, x<right_limb_72>, x13
    msub w<msub_75>, w<umulh_74>, w14, w<right_limb_72>
    umulh x<umulh_76>, x<right_limb_73>, x13
    msub w<msub_77>, w<umulh_76>, w14, w<right_limb_73>
    orr x<orr_78>, x<msub_75>, x<msub_77>, lsl #32
    dup v<scalar_digits_71>.2d, x<orr_78>
    ldp x<right_limb_79>, x<right_limb_80>, [x15, #16] // @slothy:reads=[ntt_x15_16,ntt_x15_24]
    umulh x<umulh_81>, x<right_limb_79>, x13
    msub w<msub_82>, w<umulh_81>, w14, w<right_limb_79>
    umulh x<umulh_83>, x<right_limb_80>, x13
    mul v<column_product_86>.4s, v<scalar_digits_41>.4s, v23.s[0]
    sqrdmulh v<column_quotient_87>.4s, v<scalar_digits_41>.4s, v23.s[1]
    msub w<msub_84>, w<umulh_83>, w14, w<right_limb_80>
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    orr x<orr_85>, x<msub_82>, x<msub_84>, lsl #32
    sqrdmulh v<column_quotient_89>.4s, v<scalar_digits_56>.4s, v23.s[1]
    mul v<column_product_88>.4s, v<scalar_digits_56>.4s, v23.s[0]
    mls v<column_product_88>.4s, v<column_quotient_89>.4s, v28.4s
    ins v<scalar_digits_71>.d[1], x<orr_85>
    sub v<sub_90>.4s, v<scalar_digits_71>.4s, v<scalar_digits_41>.4s
    sub v<sub_91>.4s, v<sub_90>.4s, v<column_product_86>.4s
    add v<add_92>.4s, v<scalar_digits_71>.4s, v<column_product_86>.4s
    add v<add_94>.4s, v<scalar_digits_41>.4s, v<scalar_digits_71>.4s
    add v<add_95>.4s, v<add_94>.4s, v<scalar_digits_56>.4s
    add v<add_93>.4s, v<scalar_digits_56>.4s, v<column_product_88>.4s
    sub v<sub_96>.4s, v<add_94>.4s, v<scalar_digits_56>.4s
    str q<add_95>, [x16] // @slothy:writes=[ntt_x16_0]
    mul v<column_product_97>.4s, v<sub_96>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_98>.4s, v<sub_96>.4s, v<input_1>.s[1]
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    str q<column_product_97>, [x16, #512] // @slothy:writes=[ntt_x16_512]
    sub v<sub_100>.4s, v<sub_91>.4s, v<column_product_88>.4s
    mul v<column_product_101>.4s, v<sub_100>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_102>.4s, v<sub_100>.4s, v<input_1>.s[1]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    str q<column_product_101>, [x16, #1536] // @slothy:writes=[ntt_x16_1536]
    sub v<sub_103>.4s, v<add_92>.4s, v<add_93>.4s
    str q<sub_103>, [x16, #2048] // @slothy:writes=[ntt_x16_2048]
    add v<add_104>.4s, v<add_92>.4s, v<add_93>.4s
    add v<add_99>.4s, v<sub_91>.4s, v<column_product_88>.4s
    mul v<column_product_105>.4s, v<add_104>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_106>.4s, v<add_104>.4s, v<input_1>.s[1]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    str q<column_product_105>, [x16, #2560] // @slothy:writes=[ntt_x16_2560]
    str q<add_99>, [x16, #1024] // @slothy:writes=[ntt_x16_1024]
slothy_zone2_end:
    add x5, x5, #96
    add x6, x6, #96
    add x8, x8, #96
    add x11, x11, #96
    add x12, x12, #96
    add x15, x15, #96
    add x10, x10, #48
    add x16, x16, #48
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_open_2
    ret
.Lwntt_close:
    mov x9, #11
.Lwntt_close_0:

    // Fold inverse phase 0 and permute into natural coefficients by store position.
slothy_zone3_begin:
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_3>, [x5, #512] // @slothy:reads=[ntt_x5_512]
    mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]
    mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s
    ldr q<input_8>, [x5, #1024] // @slothy:reads=[ntt_x5_1024]
    srshr v<reduce_quotient_10>.4s, v<input_8>.4s, #28
    ldr q<input_9>, [x5, #1536] // @slothy:reads=[ntt_x5_1536]
    mls v<input_8>.4s, v<reduce_quotient_10>.4s, v28.4s
    mul v<column_product_11>.4s, v<input_9>.4s, v<input_1>.s[0]
    add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s
    sqrdmulh v<column_quotient_12>.4s, v<input_9>.4s, v<input_1>.s[1]
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    add v<add_13>.4s, v<input_8>.4s, v<column_product_11>.4s
    sub v<sub_14>.4s, v<input_8>.4s, v<column_product_11>.4s
    ldr q<input_15>, [x5, #2048] // @slothy:reads=[ntt_x5_2048]
    srshr v<reduce_quotient_17>.4s, v<input_15>.4s, #28
    mls v<input_15>.4s, v<reduce_quotient_17>.4s, v28.4s
    ldr q<input_16>, [x5, #2560] // @slothy:reads=[ntt_x5_2560]
    mul v<column_product_18>.4s, v<input_16>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<input_16>.4s, v<input_1>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    sub v<sub_21>.4s, v<input_15>.4s, v<column_product_18>.4s
    add v<add_20>.4s, v<input_15>.4s, v<column_product_18>.4s
    sub v<sub_22>.4s, v<add_13>.4s, v<add_20>.4s
    mul v<column_product_23>.4s, v<sub_22>.4s, v23.s[2]
    sqrdmulh v<column_quotient_24>.4s, v<sub_22>.4s, v23.s[3]
    mls v<column_product_23>.4s, v<column_quotient_24>.4s, v28.4s
    add v<add_25>.4s, v<add_13>.4s, v<add_20>.4s
    sub v<sub_29>.4s, v<add_6>.4s, v<add_13>.4s
    add v<add_26>.4s, v<add_6>.4s, v<add_25>.4s
    str q<add_26>, [x5] // @slothy:writes=[ntt_x5_0]
    sub v<sub_30>.4s, v<sub_29>.4s, v<column_product_23>.4s
    sub v<sub_27>.4s, v<add_6>.4s, v<add_20>.4s
    str q<sub_30>, [x5, #2048] // @slothy:writes=[ntt_x5_2048]
    add v<add_28>.4s, v<sub_27>.4s, v<column_product_23>.4s
    sub v<sub_31>.4s, v<sub_14>.4s, v<sub_21>.4s
    str q<add_28>, [x5, #1024] // @slothy:writes=[ntt_x5_1024]
    mul v<column_product_32>.4s, v<sub_31>.4s, v23.s[2]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v23.s[3]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    add v<add_34>.4s, v<sub_14>.4s, v<sub_21>.4s
    sub v<sub_36>.4s, v<sub_7>.4s, v<sub_21>.4s
    sub v<sub_38>.4s, v<sub_7>.4s, v<sub_14>.4s
    add v<add_35>.4s, v<sub_7>.4s, v<add_34>.4s
    sub v<sub_39>.4s, v<sub_38>.4s, v<column_product_32>.4s
    add v<add_37>.4s, v<sub_36>.4s, v<column_product_32>.4s
    str q<add_35>, [x5, #1536] // @slothy:writes=[ntt_x5_1536]
    str q<sub_39>, [x5, #512] // @slothy:writes=[ntt_x5_512]
    str q<add_37>, [x5, #2560] // @slothy:writes=[ntt_x5_2560]
slothy_zone3_end:
    add x5, x5, #48
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_close_0
    sub x5, x5, #512
    mov x9, #11
.Lwntt_close_1:

    // Fold inverse phase 1 and permute into natural coefficients by store position.
slothy_zone4_begin:
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_3>, [x5, #512] // @slothy:reads=[ntt_x5_512]
    mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]
    mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s
    ldr q<input_8>, [x5, #1024] // @slothy:reads=[ntt_x5_1024]
    srshr v<reduce_quotient_10>.4s, v<input_8>.4s, #28
    ldr q<input_9>, [x5, #1536] // @slothy:reads=[ntt_x5_1536]
    mls v<input_8>.4s, v<reduce_quotient_10>.4s, v28.4s
    mul v<column_product_11>.4s, v<input_9>.4s, v<input_1>.s[0]
    add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s
    sqrdmulh v<column_quotient_12>.4s, v<input_9>.4s, v<input_1>.s[1]
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    add v<add_13>.4s, v<input_8>.4s, v<column_product_11>.4s
    sub v<sub_14>.4s, v<input_8>.4s, v<column_product_11>.4s
    ldr q<input_15>, [x5, #2048] // @slothy:reads=[ntt_x5_2048]
    srshr v<reduce_quotient_17>.4s, v<input_15>.4s, #28
    mls v<input_15>.4s, v<reduce_quotient_17>.4s, v28.4s
    ldr q<input_16>, [x5, #2560] // @slothy:reads=[ntt_x5_2560]
    mul v<column_product_18>.4s, v<input_16>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<input_16>.4s, v<input_1>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    sub v<sub_21>.4s, v<input_15>.4s, v<column_product_18>.4s
    add v<add_20>.4s, v<input_15>.4s, v<column_product_18>.4s
    sub v<sub_22>.4s, v<add_13>.4s, v<add_20>.4s
    mul v<column_product_23>.4s, v<sub_22>.4s, v23.s[2]
    sqrdmulh v<column_quotient_24>.4s, v<sub_22>.4s, v23.s[3]
    mls v<column_product_23>.4s, v<column_quotient_24>.4s, v28.4s
    add v<add_25>.4s, v<add_13>.4s, v<add_20>.4s
    sub v<sub_29>.4s, v<add_6>.4s, v<add_13>.4s
    add v<add_26>.4s, v<add_6>.4s, v<add_25>.4s
    str q<add_26>, [x5, #2048] // @slothy:writes=[ntt_x5_2048]
    sub v<sub_30>.4s, v<sub_29>.4s, v<column_product_23>.4s
    sub v<sub_27>.4s, v<add_6>.4s, v<add_20>.4s
    str q<sub_30>, [x5, #1024] // @slothy:writes=[ntt_x5_1024]
    add v<add_28>.4s, v<sub_27>.4s, v<column_product_23>.4s
    sub v<sub_31>.4s, v<sub_14>.4s, v<sub_21>.4s
    str q<add_28>, [x5] // @slothy:writes=[ntt_x5_0]
    mul v<column_product_32>.4s, v<sub_31>.4s, v23.s[2]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v23.s[3]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    add v<add_34>.4s, v<sub_14>.4s, v<sub_21>.4s
    sub v<sub_36>.4s, v<sub_7>.4s, v<sub_21>.4s
    sub v<sub_38>.4s, v<sub_7>.4s, v<sub_14>.4s
    add v<add_35>.4s, v<sub_7>.4s, v<add_34>.4s
    sub v<sub_39>.4s, v<sub_38>.4s, v<column_product_32>.4s
    add v<add_37>.4s, v<sub_36>.4s, v<column_product_32>.4s
    str q<add_35>, [x5, #512] // @slothy:writes=[ntt_x5_512]
    str q<sub_39>, [x5, #2560] // @slothy:writes=[ntt_x5_2560]
    str q<add_37>, [x5, #1536] // @slothy:writes=[ntt_x5_1536]
slothy_zone4_end:
    add x5, x5, #48
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_close_1
    sub x5, x5, #512
    mov x9, #10
.Lwntt_close_2:

    // Fold inverse phase 2 and permute into natural coefficients by store position.
slothy_zone5_begin:
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_3>, [x5, #512] // @slothy:reads=[ntt_x5_512]
    mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]
    mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s
    ldr q<input_8>, [x5, #1024] // @slothy:reads=[ntt_x5_1024]
    srshr v<reduce_quotient_10>.4s, v<input_8>.4s, #28
    ldr q<input_9>, [x5, #1536] // @slothy:reads=[ntt_x5_1536]
    mls v<input_8>.4s, v<reduce_quotient_10>.4s, v28.4s
    mul v<column_product_11>.4s, v<input_9>.4s, v<input_1>.s[0]
    add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s
    sqrdmulh v<column_quotient_12>.4s, v<input_9>.4s, v<input_1>.s[1]
    mls v<column_product_11>.4s, v<column_quotient_12>.4s, v28.4s
    add v<add_13>.4s, v<input_8>.4s, v<column_product_11>.4s
    sub v<sub_14>.4s, v<input_8>.4s, v<column_product_11>.4s
    ldr q<input_15>, [x5, #2048] // @slothy:reads=[ntt_x5_2048]
    srshr v<reduce_quotient_17>.4s, v<input_15>.4s, #28
    mls v<input_15>.4s, v<reduce_quotient_17>.4s, v28.4s
    ldr q<input_16>, [x5, #2560] // @slothy:reads=[ntt_x5_2560]
    mul v<column_product_18>.4s, v<input_16>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<input_16>.4s, v<input_1>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    sub v<sub_21>.4s, v<input_15>.4s, v<column_product_18>.4s
    add v<add_20>.4s, v<input_15>.4s, v<column_product_18>.4s
    sub v<sub_22>.4s, v<add_13>.4s, v<add_20>.4s
    mul v<column_product_23>.4s, v<sub_22>.4s, v23.s[2]
    sqrdmulh v<column_quotient_24>.4s, v<sub_22>.4s, v23.s[3]
    mls v<column_product_23>.4s, v<column_quotient_24>.4s, v28.4s
    add v<add_25>.4s, v<add_13>.4s, v<add_20>.4s
    sub v<sub_29>.4s, v<add_6>.4s, v<add_13>.4s
    add v<add_26>.4s, v<add_6>.4s, v<add_25>.4s
    str q<add_26>, [x5, #1024] // @slothy:writes=[ntt_x5_1024]
    sub v<sub_30>.4s, v<sub_29>.4s, v<column_product_23>.4s
    sub v<sub_27>.4s, v<add_6>.4s, v<add_20>.4s
    str q<sub_30>, [x5] // @slothy:writes=[ntt_x5_0]
    add v<add_28>.4s, v<sub_27>.4s, v<column_product_23>.4s
    sub v<sub_31>.4s, v<sub_14>.4s, v<sub_21>.4s
    str q<add_28>, [x5, #2048] // @slothy:writes=[ntt_x5_2048]
    mul v<column_product_32>.4s, v<sub_31>.4s, v23.s[2]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v23.s[3]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    add v<add_34>.4s, v<sub_14>.4s, v<sub_21>.4s
    sub v<sub_36>.4s, v<sub_7>.4s, v<sub_21>.4s
    sub v<sub_38>.4s, v<sub_7>.4s, v<sub_14>.4s
    add v<add_35>.4s, v<sub_7>.4s, v<add_34>.4s
    sub v<sub_39>.4s, v<sub_38>.4s, v<column_product_32>.4s
    add v<add_37>.4s, v<sub_36>.4s, v<column_product_32>.4s
    str q<add_35>, [x5, #2560] // @slothy:writes=[ntt_x5_2560]
    str q<sub_39>, [x5, #1536] // @slothy:writes=[ntt_x5_1536]
    str q<add_37>, [x5, #512] // @slothy:writes=[ntt_x5_512]
slothy_zone5_end:
    add x5, x5, #48
    add x7, x7, #16
    subs x9, x9, #1
    b.ne .Lwntt_close_2
    ret
.Lwntt_pair_dif_000_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone6_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    sub v<sub_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    sub v<sub_29>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    sub v<sub_33>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    add v<add_32>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    sqrdmulh v<column_quotient_35>.4s, v<sub_33>.4s, v<input_3>.s[3]
    mul v<column_product_34>.4s, v<sub_33>.4s, v<input_3>.s[2]
    mls v<column_product_34>.4s, v<column_quotient_35>.4s, v28.4s
    mul v<column_product_18>.4s, v<sub_17>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_19>.4s, v<sub_17>.4s, v<input_3>.s[1]
    mls v<column_product_18>.4s, v<column_quotient_19>.4s, v28.4s
    add v<add_28>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_16>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    mul v<column_product_30>.4s, v<sub_29>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_31>.4s, v<sub_29>.4s, v<load_hi_2>.s[3]
    mls v<column_product_30>.4s, v<column_quotient_31>.4s, v28.4s
    sub v<sub_41>.4s, v<column_product_30>.4s, v<column_product_34>.4s
    add v<add_40>.4s, v<column_product_30>.4s, v<column_product_34>.4s
    sub v<sub_37>.4s, v<add_28>.4s, v<add_32>.4s
    add v<add_36>.4s, v<add_28>.4s, v<add_32>.4s
    sub v<sub_25>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    add v<add_24>.4s, v<column_product_14>.4s, v<column_product_18>.4s
    sub v<sub_21>.4s, v<add_12>.4s, v<add_16>.4s
    add v<add_20>.4s, v<add_12>.4s, v<add_16>.4s
    mul v<column_product_38>.4s, v<sub_37>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_39>.4s, v<sub_37>.4s, v<load_lo_1>.s[3]
    mls v<column_product_38>.4s, v<column_quotient_39>.4s, v28.4s
    sqrdmulh v<column_quotient_23>.4s, v<sub_21>.4s, v<load_lo_1>.s[1]
    mul v<column_product_22>.4s, v<sub_21>.4s, v<load_lo_1>.s[0]
    mls v<column_product_22>.4s, v<column_quotient_23>.4s, v28.4s
    mul v<column_product_42>.4s, v<sub_41>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<load_lo_1>.s[3]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_26>.4s, v<sub_25>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_27>.4s, v<sub_25>.4s, v<load_lo_1>.s[1]
    mls v<column_product_26>.4s, v<column_quotient_27>.4s, v28.4s
    stp q<add_24>, q<add_40>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    stp q<column_product_22>, q<column_product_38>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<add_20>, q<add_36>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    stp q<column_product_26>, q<column_product_42>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_50>, q<load_hi_51>, [x12, #384] // @slothy:reads=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_46>, q<load_hi_47>, [x12, #128] // @slothy:reads=[ntt_x12_128,ntt_x12_144]
    ldp q<load_lo_44>, q<load_hi_45>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_48>, q<load_hi_49>, [x12, #256] // @slothy:reads=[ntt_x12_256,ntt_x12_272]
    sub v<sub_53>.4s, v<load_lo_44>.4s, v<load_lo_48>.4s
    add v<add_52>.4s, v<load_lo_44>.4s, v<load_lo_48>.4s
    sub v<sub_73>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    add v<add_72>.4s, v<load_hi_47>.4s, v<load_hi_51>.4s
    sub v<sub_57>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    add v<add_56>.4s, v<load_lo_46>.4s, v<load_lo_50>.4s
    sub v<sub_69>.4s, v<load_hi_45>.4s, v<load_hi_49>.4s
    add v<add_68>.4s, v<load_hi_45>.4s, v<load_hi_49>.4s
    mul v<column_product_74>.4s, v<sub_73>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_75>.4s, v<sub_73>.4s, v<input_3>.s[3]
    mls v<column_product_74>.4s, v<column_quotient_75>.4s, v28.4s
    mul v<column_product_58>.4s, v<sub_57>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<input_3>.s[1]
    sqrdmulh v<column_quotient_55>.4s, v<sub_53>.4s, v<load_hi_2>.s[1]
    mul v<column_product_54>.4s, v<sub_53>.4s, v<load_hi_2>.s[0]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    sqrdmulh v<column_quotient_71>.4s, v<sub_69>.4s, v<load_hi_2>.s[3]
    mul v<column_product_70>.4s, v<sub_69>.4s, v<load_hi_2>.s[2]
    mls v<column_product_54>.4s, v<column_quotient_55>.4s, v28.4s
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    sub v<sub_77>.4s, v<add_68>.4s, v<add_72>.4s
    sub v<sub_61>.4s, v<add_52>.4s, v<add_56>.4s
    sub v<sub_81>.4s, v<column_product_70>.4s, v<column_product_74>.4s
    add v<add_80>.4s, v<column_product_70>.4s, v<column_product_74>.4s
    sub v<sub_65>.4s, v<column_product_54>.4s, v<column_product_58>.4s
    add v<add_76>.4s, v<add_68>.4s, v<add_72>.4s
    sqrdmulh v<column_quotient_83>.4s, v<sub_81>.4s, v<load_lo_1>.s[3]
    mul v<column_product_82>.4s, v<sub_81>.4s, v<load_lo_1>.s[2]
    add v<add_60>.4s, v<add_52>.4s, v<add_56>.4s
    mul v<column_product_78>.4s, v<sub_77>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_79>.4s, v<sub_77>.4s, v<load_lo_1>.s[3]
    add v<add_64>.4s, v<column_product_54>.4s, v<column_product_58>.4s
    mul v<column_product_66>.4s, v<sub_65>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_67>.4s, v<sub_65>.4s, v<load_lo_1>.s[1]
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    mul v<column_product_62>.4s, v<sub_61>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_63>.4s, v<sub_61>.4s, v<load_lo_1>.s[1]
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    mls v<column_product_78>.4s, v<column_quotient_79>.4s, v28.4s
    mls v<column_product_82>.4s, v<column_quotient_83>.4s, v28.4s
    stp q<column_product_62>, q<column_product_78>, [x12, #128] // @slothy:writes=[ntt_x12_128,ntt_x12_144]
    stp q<add_64>, q<add_80>, [x12, #256] // @slothy:writes=[ntt_x12_256,ntt_x12_272]
    stp q<add_60>, q<add_76>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    stp q<column_product_66>, q<column_product_82>, [x12, #384] // @slothy:writes=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_91>, q<load_hi_92>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_93>, q<load_hi_94>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_89>, q<load_hi_90>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    sub v<sub_112>.4s, v<load_hi_88>.4s, v<load_hi_92>.4s
    ldp q<load_lo_84>, q<load_hi_85>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    sub v<sub_116>.4s, v<load_hi_90>.4s, v<load_hi_94>.4s
    add v<add_115>.4s, v<load_hi_90>.4s, v<load_hi_94>.4s
    sub v<sub_100>.4s, v<load_lo_89>.4s, v<load_lo_93>.4s
    add v<add_99>.4s, v<load_lo_89>.4s, v<load_lo_93>.4s
    ldr q<input_86>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    add v<add_111>.4s, v<load_hi_88>.4s, v<load_hi_92>.4s
    sub v<sub_96>.4s, v<load_lo_87>.4s, v<load_lo_91>.4s
    add v<add_95>.4s, v<load_lo_87>.4s, v<load_lo_91>.4s
    sqrdmulh v<column_quotient_118>.4s, v<sub_116>.4s, v<input_86>.s[3]
    mul v<column_product_117>.4s, v<sub_116>.4s, v<input_86>.s[2]
    mls v<column_product_117>.4s, v<column_quotient_118>.4s, v28.4s
    mul v<column_product_101>.4s, v<sub_100>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_102>.4s, v<sub_100>.4s, v<input_86>.s[1]
    mls v<column_product_101>.4s, v<column_quotient_102>.4s, v28.4s
    sqrdmulh v<column_quotient_114>.4s, v<sub_112>.4s, v<load_hi_85>.s[3]
    mul v<column_product_113>.4s, v<sub_112>.4s, v<load_hi_85>.s[2]
    mls v<column_product_113>.4s, v<column_quotient_114>.4s, v28.4s
    mul v<column_product_97>.4s, v<sub_96>.4s, v<load_hi_85>.s[0]
    sqrdmulh v<column_quotient_98>.4s, v<sub_96>.4s, v<load_hi_85>.s[1]
    mls v<column_product_97>.4s, v<column_quotient_98>.4s, v28.4s
    sub v<sub_120>.4s, v<add_111>.4s, v<add_115>.4s
    add v<add_119>.4s, v<add_111>.4s, v<add_115>.4s
    sub v<sub_108>.4s, v<column_product_97>.4s, v<column_product_101>.4s
    add v<add_107>.4s, v<column_product_97>.4s, v<column_product_101>.4s
    sub v<sub_124>.4s, v<column_product_113>.4s, v<column_product_117>.4s
    add v<add_123>.4s, v<column_product_113>.4s, v<column_product_117>.4s
    sub v<sub_104>.4s, v<add_95>.4s, v<add_99>.4s
    add v<add_103>.4s, v<add_95>.4s, v<add_99>.4s
    sqrdmulh v<column_quotient_122>.4s, v<sub_120>.4s, v<load_lo_84>.s[3]
    mul v<column_product_121>.4s, v<sub_120>.4s, v<load_lo_84>.s[2]
    mls v<column_product_121>.4s, v<column_quotient_122>.4s, v28.4s
    mul v<column_product_105>.4s, v<sub_104>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<load_lo_84>.s[1]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    mul v<column_product_109>.4s, v<sub_108>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_110>.4s, v<sub_108>.4s, v<load_lo_84>.s[1]
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    mul v<column_product_125>.4s, v<sub_124>.4s, v<load_lo_84>.s[2]
    stp q<add_103>, q<add_119>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<add_107>, q<add_123>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    sqrdmulh v<column_quotient_126>.4s, v<sub_124>.4s, v<load_lo_84>.s[3]
    stp q<column_product_105>, q<column_product_121>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    mls v<column_product_125>.4s, v<column_quotient_126>.4s, v28.4s
    stp q<column_product_109>, q<column_product_125>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_133>, q<load_hi_134>, [x12, #416] // @slothy:reads=[ntt_x12_416,ntt_x12_432]
    ldp q<load_lo_127>, q<load_hi_128>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    ldp q<load_lo_129>, q<load_hi_130>, [x12, #160] // @slothy:reads=[ntt_x12_160,ntt_x12_176]
    ldp q<load_lo_131>, q<load_hi_132>, [x12, #288] // @slothy:reads=[ntt_x12_288,ntt_x12_304]
    sub v<sub_136>.4s, v<load_lo_127>.4s, v<load_lo_131>.4s
    add v<add_135>.4s, v<load_lo_127>.4s, v<load_lo_131>.4s
    sub v<sub_140>.4s, v<load_lo_129>.4s, v<load_lo_133>.4s
    add v<add_139>.4s, v<load_lo_129>.4s, v<load_lo_133>.4s
    sub v<sub_152>.4s, v<load_hi_128>.4s, v<load_hi_132>.4s
    add v<add_151>.4s, v<load_hi_128>.4s, v<load_hi_132>.4s
    sub v<sub_156>.4s, v<load_hi_130>.4s, v<load_hi_134>.4s
    add v<add_155>.4s, v<load_hi_130>.4s, v<load_hi_134>.4s
    sqrdmulh v<column_quotient_158>.4s, v<sub_156>.4s, v<input_86>.s[3]
    mul v<column_product_157>.4s, v<sub_156>.4s, v<input_86>.s[2]
    mls v<column_product_157>.4s, v<column_quotient_158>.4s, v28.4s
    mul v<column_product_137>.4s, v<sub_136>.4s, v<load_hi_85>.s[0]
    sqrdmulh v<column_quotient_138>.4s, v<sub_136>.4s, v<load_hi_85>.s[1]
    mls v<column_product_137>.4s, v<column_quotient_138>.4s, v28.4s
    sqrdmulh v<column_quotient_154>.4s, v<sub_152>.4s, v<load_hi_85>.s[3]
    mul v<column_product_153>.4s, v<sub_152>.4s, v<load_hi_85>.s[2]
    mul v<column_product_141>.4s, v<sub_140>.4s, v<input_86>.s[0]
    sqrdmulh v<column_quotient_142>.4s, v<sub_140>.4s, v<input_86>.s[1]
    mls v<column_product_153>.4s, v<column_quotient_154>.4s, v28.4s
    mls v<column_product_141>.4s, v<column_quotient_142>.4s, v28.4s
    sub v<sub_148>.4s, v<column_product_137>.4s, v<column_product_141>.4s
    sub v<sub_164>.4s, v<column_product_153>.4s, v<column_product_157>.4s
    sub v<sub_160>.4s, v<add_151>.4s, v<add_155>.4s
    add v<add_163>.4s, v<column_product_153>.4s, v<column_product_157>.4s
    sub v<sub_144>.4s, v<add_135>.4s, v<add_139>.4s
    add v<add_159>.4s, v<add_151>.4s, v<add_155>.4s
    add v<add_143>.4s, v<add_135>.4s, v<add_139>.4s
    mul v<column_product_161>.4s, v<sub_160>.4s, v<load_lo_84>.s[2]
    sqrdmulh v<column_quotient_162>.4s, v<sub_160>.4s, v<load_lo_84>.s[3]
    mul v<column_product_165>.4s, v<sub_164>.4s, v<load_lo_84>.s[2]
    sqrdmulh v<column_quotient_166>.4s, v<sub_164>.4s, v<load_lo_84>.s[3]
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    mul v<column_product_149>.4s, v<sub_148>.4s, v<load_lo_84>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<sub_148>.4s, v<load_lo_84>.s[1]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    sqrdmulh v<column_quotient_146>.4s, v<sub_144>.4s, v<load_lo_84>.s[1]
    mul v<column_product_145>.4s, v<sub_144>.4s, v<load_lo_84>.s[0]
    mls v<column_product_145>.4s, v<column_quotient_146>.4s, v28.4s
    add v<add_147>.4s, v<column_product_137>.4s, v<column_product_141>.4s
    stp q<column_product_149>, q<column_product_165>, [x12, #416] // @slothy:writes=[ntt_x12_416,ntt_x12_432]
    stp q<add_143>, q<add_159>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    stp q<add_147>, q<add_163>, [x12, #288] // @slothy:writes=[ntt_x12_288,ntt_x12_304]
    mls v<column_product_161>.4s, v<column_quotient_162>.4s, v28.4s
    stp q<column_product_145>, q<column_product_161>, [x12, #160] // @slothy:writes=[ntt_x12_160,ntt_x12_176]
    ldp q<load_lo_172>, q<load_hi_173>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_176>, q<load_hi_177>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    ldp q<load_lo_174>, q<load_hi_175>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    ldr q<input_169>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sub v<sub_199>.4s, v<load_hi_173>.4s, v<load_hi_177>.4s
    sub v<sub_183>.4s, v<load_lo_172>.4s, v<load_lo_176>.4s
    sub v<sub_195>.4s, v<load_hi_171>.4s, v<load_hi_175>.4s
    add v<add_194>.4s, v<load_hi_171>.4s, v<load_hi_175>.4s
    sub v<sub_179>.4s, v<load_lo_170>.4s, v<load_lo_174>.4s
    add v<add_198>.4s, v<load_hi_173>.4s, v<load_hi_177>.4s
    sqrdmulh v<column_quotient_185>.4s, v<sub_183>.4s, v<input_169>.s[1]
    mul v<column_product_184>.4s, v<sub_183>.4s, v<input_169>.s[0]
    add v<add_182>.4s, v<load_lo_172>.4s, v<load_lo_176>.4s
    sqrdmulh v<column_quotient_201>.4s, v<sub_199>.4s, v<input_169>.s[3]
    mul v<column_product_200>.4s, v<sub_199>.4s, v<input_169>.s[2]
    mls v<column_product_200>.4s, v<column_quotient_201>.4s, v28.4s
    mls v<column_product_184>.4s, v<column_quotient_185>.4s, v28.4s
    ldp q<load_lo_167>, q<load_hi_168>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    add v<add_178>.4s, v<load_lo_170>.4s, v<load_lo_174>.4s
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_hi_168>.s[3]
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_hi_168>.s[2]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    mul v<column_product_180>.4s, v<sub_179>.4s, v<load_hi_168>.s[0]
    sqrdmulh v<column_quotient_181>.4s, v<sub_179>.4s, v<load_hi_168>.s[1]
    mls v<column_product_180>.4s, v<column_quotient_181>.4s, v28.4s
    sub v<sub_203>.4s, v<add_194>.4s, v<add_198>.4s
    add v<add_202>.4s, v<add_194>.4s, v<add_198>.4s
    sub v<sub_191>.4s, v<column_product_180>.4s, v<column_product_184>.4s
    add v<add_190>.4s, v<column_product_180>.4s, v<column_product_184>.4s
    sub v<sub_207>.4s, v<column_product_196>.4s, v<column_product_200>.4s
    add v<add_206>.4s, v<column_product_196>.4s, v<column_product_200>.4s
    sub v<sub_187>.4s, v<add_178>.4s, v<add_182>.4s
    add v<add_186>.4s, v<add_178>.4s, v<add_182>.4s
    sqrdmulh v<column_quotient_205>.4s, v<sub_203>.4s, v<load_lo_167>.s[3]
    mul v<column_product_204>.4s, v<sub_203>.4s, v<load_lo_167>.s[2]
    mls v<column_product_204>.4s, v<column_quotient_205>.4s, v28.4s
    mul v<column_product_192>.4s, v<sub_191>.4s, v<load_lo_167>.s[0]
    sqrdmulh v<column_quotient_193>.4s, v<sub_191>.4s, v<load_lo_167>.s[1]
    mls v<column_product_192>.4s, v<column_quotient_193>.4s, v28.4s
    sqrdmulh v<column_quotient_189>.4s, v<sub_187>.4s, v<load_lo_167>.s[1]
    mul v<column_product_188>.4s, v<sub_187>.4s, v<load_lo_167>.s[0]
    mls v<column_product_188>.4s, v<column_quotient_189>.4s, v28.4s
    mul v<column_product_208>.4s, v<sub_207>.4s, v<load_lo_167>.s[2]
    sqrdmulh v<column_quotient_209>.4s, v<sub_207>.4s, v<load_lo_167>.s[3]
    mls v<column_product_208>.4s, v<column_quotient_209>.4s, v28.4s
    stp q<column_product_192>, q<column_product_208>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<add_186>, q<add_202>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<add_190>, q<add_206>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    stp q<column_product_188>, q<column_product_204>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_216>, q<load_hi_217>, [x12, #448] // @slothy:reads=[ntt_x12_448,ntt_x12_464]
    ldp q<load_lo_214>, q<load_hi_215>, [x12, #320] // @slothy:reads=[ntt_x12_320,ntt_x12_336]
    ldp q<load_lo_212>, q<load_hi_213>, [x12, #192] // @slothy:reads=[ntt_x12_192,ntt_x12_208]
    ldp q<load_lo_210>, q<load_hi_211>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    sub v<sub_219>.4s, v<load_lo_210>.4s, v<load_lo_214>.4s
    add v<add_218>.4s, v<load_lo_210>.4s, v<load_lo_214>.4s
    sub v<sub_223>.4s, v<load_lo_212>.4s, v<load_lo_216>.4s
    add v<add_222>.4s, v<load_lo_212>.4s, v<load_lo_216>.4s
    sub v<sub_235>.4s, v<load_hi_211>.4s, v<load_hi_215>.4s
    add v<add_234>.4s, v<load_hi_211>.4s, v<load_hi_215>.4s
    sub v<sub_239>.4s, v<load_hi_213>.4s, v<load_hi_217>.4s
    add v<add_238>.4s, v<load_hi_213>.4s, v<load_hi_217>.4s
    sqrdmulh v<column_quotient_221>.4s, v<sub_219>.4s, v<load_hi_168>.s[1]
    mul v<column_product_220>.4s, v<sub_219>.4s, v<load_hi_168>.s[0]
    mls v<column_product_220>.4s, v<column_quotient_221>.4s, v28.4s
    mul v<column_product_236>.4s, v<sub_235>.4s, v<load_hi_168>.s[2]
    sqrdmulh v<column_quotient_237>.4s, v<sub_235>.4s, v<load_hi_168>.s[3]
    sqrdmulh v<column_quotient_241>.4s, v<sub_239>.4s, v<input_169>.s[3]
    mul v<column_product_240>.4s, v<sub_239>.4s, v<input_169>.s[2]
    mls v<column_product_236>.4s, v<column_quotient_237>.4s, v28.4s
    mul v<column_product_224>.4s, v<sub_223>.4s, v<input_169>.s[0]
    sqrdmulh v<column_quotient_225>.4s, v<sub_223>.4s, v<input_169>.s[1]
    mls v<column_product_224>.4s, v<column_quotient_225>.4s, v28.4s
    mls v<column_product_240>.4s, v<column_quotient_241>.4s, v28.4s
    sub v<sub_227>.4s, v<add_218>.4s, v<add_222>.4s
    sub v<sub_243>.4s, v<add_234>.4s, v<add_238>.4s
    sub v<sub_231>.4s, v<column_product_220>.4s, v<column_product_224>.4s
    add v<add_230>.4s, v<column_product_220>.4s, v<column_product_224>.4s
    sub v<sub_247>.4s, v<column_product_236>.4s, v<column_product_240>.4s
    add v<add_242>.4s, v<add_234>.4s, v<add_238>.4s
    mul v<column_product_244>.4s, v<sub_243>.4s, v<load_lo_167>.s[2]
    sqrdmulh v<column_quotient_245>.4s, v<sub_243>.4s, v<load_lo_167>.s[3]
    add v<add_246>.4s, v<column_product_236>.4s, v<column_product_240>.4s
    sqrdmulh v<column_quotient_229>.4s, v<sub_227>.4s, v<load_lo_167>.s[1]
    mul v<column_product_228>.4s, v<sub_227>.4s, v<load_lo_167>.s[0]
    mls v<column_product_228>.4s, v<column_quotient_229>.4s, v28.4s
    sqrdmulh v<column_quotient_249>.4s, v<sub_247>.4s, v<load_lo_167>.s[3]
    mul v<column_product_248>.4s, v<sub_247>.4s, v<load_lo_167>.s[2]
    mls v<column_product_248>.4s, v<column_quotient_249>.4s, v28.4s
    sqrdmulh v<column_quotient_233>.4s, v<sub_231>.4s, v<load_lo_167>.s[1]
    mul v<column_product_232>.4s, v<sub_231>.4s, v<load_lo_167>.s[0]
    add v<add_226>.4s, v<add_218>.4s, v<add_222>.4s
    mls v<column_product_244>.4s, v<column_quotient_245>.4s, v28.4s
    mls v<column_product_232>.4s, v<column_quotient_233>.4s, v28.4s
    stp q<add_230>, q<add_246>, [x12, #320] // @slothy:writes=[ntt_x12_320,ntt_x12_336]
    stp q<column_product_228>, q<column_product_244>, [x12, #192] // @slothy:writes=[ntt_x12_192,ntt_x12_208]
    stp q<column_product_232>, q<column_product_248>, [x12, #448] // @slothy:writes=[ntt_x12_448,ntt_x12_464]
    stp q<add_226>, q<add_242>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_259>, q<load_hi_260>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_253>, q<load_hi_254>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    ldp q<load_lo_257>, q<load_hi_258>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_255>, q<load_hi_256>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    sub v<sub_262>.4s, v<load_lo_253>.4s, v<load_lo_257>.4s
    sub v<sub_278>.4s, v<load_hi_254>.4s, v<load_hi_258>.4s
    ldr q<input_252>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    sub v<sub_266>.4s, v<load_lo_255>.4s, v<load_lo_259>.4s
    add v<add_261>.4s, v<load_lo_253>.4s, v<load_lo_257>.4s
    sub v<sub_282>.4s, v<load_hi_256>.4s, v<load_hi_260>.4s
    add v<add_281>.4s, v<load_hi_256>.4s, v<load_hi_260>.4s
    sqrdmulh v<column_quotient_284>.4s, v<sub_282>.4s, v<input_252>.s[3]
    mul v<column_product_283>.4s, v<sub_282>.4s, v<input_252>.s[2]
    mls v<column_product_283>.4s, v<column_quotient_284>.4s, v28.4s
    sqrdmulh v<column_quotient_268>.4s, v<sub_266>.4s, v<input_252>.s[1]
    mul v<column_product_267>.4s, v<sub_266>.4s, v<input_252>.s[0]
    mls v<column_product_267>.4s, v<column_quotient_268>.4s, v28.4s
    add v<add_265>.4s, v<load_lo_255>.4s, v<load_lo_259>.4s
    ldp q<load_lo_250>, q<load_hi_251>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    add v<add_277>.4s, v<load_hi_254>.4s, v<load_hi_258>.4s
    mul v<column_product_279>.4s, v<sub_278>.4s, v<load_hi_251>.s[2]
    sqrdmulh v<column_quotient_280>.4s, v<sub_278>.4s, v<load_hi_251>.s[3]
    mls v<column_product_279>.4s, v<column_quotient_280>.4s, v28.4s
    mul v<column_product_263>.4s, v<sub_262>.4s, v<load_hi_251>.s[0]
    sqrdmulh v<column_quotient_264>.4s, v<sub_262>.4s, v<load_hi_251>.s[1]
    mls v<column_product_263>.4s, v<column_quotient_264>.4s, v28.4s
    sub v<sub_286>.4s, v<add_277>.4s, v<add_281>.4s
    add v<add_285>.4s, v<add_277>.4s, v<add_281>.4s
    sub v<sub_274>.4s, v<column_product_263>.4s, v<column_product_267>.4s
    add v<add_273>.4s, v<column_product_263>.4s, v<column_product_267>.4s
    sub v<sub_270>.4s, v<add_261>.4s, v<add_265>.4s
    add v<add_269>.4s, v<add_261>.4s, v<add_265>.4s
    sub v<sub_290>.4s, v<column_product_279>.4s, v<column_product_283>.4s
    add v<add_289>.4s, v<column_product_279>.4s, v<column_product_283>.4s
    mul v<column_product_291>.4s, v<sub_290>.4s, v<load_lo_250>.s[2]
    sqrdmulh v<column_quotient_292>.4s, v<sub_290>.4s, v<load_lo_250>.s[3]
    mls v<column_product_291>.4s, v<column_quotient_292>.4s, v28.4s
    mul v<column_product_271>.4s, v<sub_270>.4s, v<load_lo_250>.s[0]
    sqrdmulh v<column_quotient_272>.4s, v<sub_270>.4s, v<load_lo_250>.s[1]
    mls v<column_product_271>.4s, v<column_quotient_272>.4s, v28.4s
    mul v<column_product_287>.4s, v<sub_286>.4s, v<load_lo_250>.s[2]
    sqrdmulh v<column_quotient_288>.4s, v<sub_286>.4s, v<load_lo_250>.s[3]
    mls v<column_product_287>.4s, v<column_quotient_288>.4s, v28.4s
    sqrdmulh v<column_quotient_276>.4s, v<sub_274>.4s, v<load_lo_250>.s[1]
    mul v<column_product_275>.4s, v<sub_274>.4s, v<load_lo_250>.s[0]
    stp q<column_product_271>, q<column_product_287>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
    stp q<add_273>, q<add_289>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<add_269>, q<add_285>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    mls v<column_product_275>.4s, v<column_quotient_276>.4s, v28.4s
    stp q<column_product_275>, q<column_product_291>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_295>, q<load_hi_296>, [x12, #224] // @slothy:reads=[ntt_x12_224,ntt_x12_240]
    ldp q<load_lo_297>, q<load_hi_298>, [x12, #352] // @slothy:reads=[ntt_x12_352,ntt_x12_368]
    ldp q<load_lo_299>, q<load_hi_300>, [x12, #480] // @slothy:reads=[ntt_x12_480,ntt_x12_496]
    ldp q<load_lo_293>, q<load_hi_294>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    sub v<sub_318>.4s, v<load_hi_294>.4s, v<load_hi_298>.4s
    add v<add_317>.4s, v<load_hi_294>.4s, v<load_hi_298>.4s
    sub v<sub_322>.4s, v<load_hi_296>.4s, v<load_hi_300>.4s
    add v<add_321>.4s, v<load_hi_296>.4s, v<load_hi_300>.4s
    add v<add_305>.4s, v<load_lo_295>.4s, v<load_lo_299>.4s
    sub v<sub_306>.4s, v<load_lo_295>.4s, v<load_lo_299>.4s
    add v<add_301>.4s, v<load_lo_293>.4s, v<load_lo_297>.4s
    sub v<sub_302>.4s, v<load_lo_293>.4s, v<load_lo_297>.4s
    sqrdmulh v<column_quotient_320>.4s, v<sub_318>.4s, v<load_hi_251>.s[3]
    mul v<column_product_319>.4s, v<sub_318>.4s, v<load_hi_251>.s[2]
    mls v<column_product_319>.4s, v<column_quotient_320>.4s, v28.4s
    sqrdmulh v<column_quotient_308>.4s, v<sub_306>.4s, v<input_252>.s[1]
    mul v<column_product_307>.4s, v<sub_306>.4s, v<input_252>.s[0]
    mls v<column_product_307>.4s, v<column_quotient_308>.4s, v28.4s
    sqrdmulh v<column_quotient_324>.4s, v<sub_322>.4s, v<input_252>.s[3]
    mul v<column_product_323>.4s, v<sub_322>.4s, v<input_252>.s[2]
    sub v<sub_310>.4s, v<add_301>.4s, v<add_305>.4s
    add v<add_309>.4s, v<add_301>.4s, v<add_305>.4s
    mul v<column_product_303>.4s, v<sub_302>.4s, v<load_hi_251>.s[0]
    sqrdmulh v<column_quotient_304>.4s, v<sub_302>.4s, v<load_hi_251>.s[1]
    add v<add_325>.4s, v<add_317>.4s, v<add_321>.4s
    sub v<sub_326>.4s, v<add_317>.4s, v<add_321>.4s
    mul v<column_product_311>.4s, v<sub_310>.4s, v<load_lo_250>.s[0]
    mls v<column_product_323>.4s, v<column_quotient_324>.4s, v28.4s
    sqrdmulh v<column_quotient_328>.4s, v<sub_326>.4s, v<load_lo_250>.s[3]
    sqrdmulh v<column_quotient_312>.4s, v<sub_310>.4s, v<load_lo_250>.s[1]
    stp q<add_309>, q<add_325>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    mul v<column_product_327>.4s, v<sub_326>.4s, v<load_lo_250>.s[2]
    mls v<column_product_303>.4s, v<column_quotient_304>.4s, v28.4s
    mls v<column_product_311>.4s, v<column_quotient_312>.4s, v28.4s
    mls v<column_product_327>.4s, v<column_quotient_328>.4s, v28.4s
    add v<add_313>.4s, v<column_product_303>.4s, v<column_product_307>.4s
    sub v<sub_314>.4s, v<column_product_303>.4s, v<column_product_307>.4s
    add v<add_329>.4s, v<column_product_319>.4s, v<column_product_323>.4s
    sub v<sub_330>.4s, v<column_product_319>.4s, v<column_product_323>.4s
    mul v<column_product_315>.4s, v<sub_314>.4s, v<load_lo_250>.s[0]
    stp q<add_313>, q<add_329>, [x12, #352] // @slothy:writes=[ntt_x12_352,ntt_x12_368]
    stp q<column_product_311>, q<column_product_327>, [x12, #224] // @slothy:writes=[ntt_x12_224,ntt_x12_240]
    sqrdmulh v<column_quotient_332>.4s, v<sub_330>.4s, v<load_lo_250>.s[3]
    sqrdmulh v<column_quotient_316>.4s, v<sub_314>.4s, v<load_lo_250>.s[1]
    mul v<column_product_331>.4s, v<sub_330>.4s, v<load_lo_250>.s[2]
    mls v<column_product_315>.4s, v<column_quotient_316>.4s, v28.4s
    mls v<column_product_331>.4s, v<column_quotient_332>.4s, v28.4s
    stp q<column_product_315>, q<column_product_331>, [x12, #480] // @slothy:writes=[ntt_x12_480,ntt_x12_496]
slothy_zone6_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_000_short
    ret
.Lwntt_pair_dit_010_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone7_begin:
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    sqrdmulh v<column_quotient_35>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[3]
    mul v<column_product_34>.4s, v<load_hi_11>.4s, v<load_lo_1>.s[2]
    mul v<column_product_17>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_18>.4s, v<load_lo_10>.4s, v<load_lo_1>.s[1]
    mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s
    mls v<column_product_34>.4s, v<column_quotient_35>.4s, v28.4s
    mul v<column_product_30>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[2]
    add v<add_36>.4s, v<load_hi_9>.4s, v<column_product_34>.4s
    sub v<sub_37>.4s, v<load_hi_9>.4s, v<column_product_34>.4s
    mul v<column_product_13>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_14>.4s, v<load_lo_6>.4s, v<load_lo_1>.s[1]
    sqrdmulh v<column_quotient_31>.4s, v<load_hi_7>.4s, v<load_lo_1>.s[3]
    add v<add_19>.4s, v<load_lo_8>.4s, v<column_product_17>.4s
    sub v<sub_20>.4s, v<load_lo_8>.4s, v<column_product_17>.4s
    srshr v<reduce_quotient_12>.4s, v<load_lo_4>.4s, #28
    mls v<load_lo_4>.4s, v<reduce_quotient_12>.4s, v28.4s
    srshr v<reduce_quotient_29>.4s, v<load_hi_5>.4s, #28
    mls v<column_product_30>.4s, v<column_quotient_31>.4s, v28.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    mls v<column_product_13>.4s, v<column_quotient_14>.4s, v28.4s
    mul v<column_product_42>.4s, v<sub_37>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_43>.4s, v<sub_37>.4s, v<input_3>.s[3]
    mls v<load_hi_5>.4s, v<reduce_quotient_29>.4s, v28.4s
    sqrdmulh v<column_quotient_22>.4s, v<add_19>.4s, v<load_hi_2>.s[1]
    mul v<column_product_21>.4s, v<add_19>.4s, v<load_hi_2>.s[0]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_38>.4s, v<add_36>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_39>.4s, v<add_36>.4s, v<load_hi_2>.s[3]
    mul v<column_product_25>.4s, v<sub_20>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_26>.4s, v<sub_20>.4s, v<input_3>.s[1]
    sub v<sub_16>.4s, v<load_lo_4>.4s, v<column_product_13>.4s
    mls v<column_product_38>.4s, v<column_quotient_39>.4s, v28.4s
    sub v<sub_33>.4s, v<load_hi_5>.4s, v<column_product_30>.4s
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    add v<add_32>.4s, v<load_hi_5>.4s, v<column_product_30>.4s
    add v<add_15>.4s, v<load_lo_4>.4s, v<column_product_13>.4s
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    add v<add_44>.4s, v<sub_33>.4s, v<column_product_42>.4s
    sub v<sub_28>.4s, v<sub_16>.4s, v<column_product_25>.4s
    add v<add_40>.4s, v<add_32>.4s, v<column_product_38>.4s
    sub v<sub_24>.4s, v<add_15>.4s, v<column_product_21>.4s
    add v<add_23>.4s, v<add_15>.4s, v<column_product_21>.4s
    add v<add_27>.4s, v<sub_16>.4s, v<column_product_25>.4s
    sub v<sub_41>.4s, v<add_32>.4s, v<column_product_38>.4s
    sub v<sub_45>.4s, v<sub_33>.4s, v<column_product_42>.4s
    stp q<sub_28>, q<sub_45>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    stp q<add_27>, q<add_44>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<add_23>, q<add_40>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    stp q<sub_24>, q<sub_41>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    ldp q<load_lo_46>, q<load_hi_47>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    ldp q<load_lo_55>, q<load_hi_56>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    mul v<column_product_79>.4s, v<load_hi_56>.4s, v<load_lo_46>.s[2]
    sqrdmulh v<column_quotient_80>.4s, v<load_hi_56>.4s, v<load_lo_46>.s[3]
    sqrdmulh v<column_quotient_63>.4s, v<load_lo_55>.4s, v<load_lo_46>.s[1]
    mul v<column_product_62>.4s, v<load_lo_55>.4s, v<load_lo_46>.s[0]
    ldp q<load_lo_53>, q<load_hi_54>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_51>, q<load_hi_52>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    mls v<column_product_62>.4s, v<column_quotient_63>.4s, v28.4s
    mls v<column_product_79>.4s, v<column_quotient_80>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    sqrdmulh v<column_quotient_59>.4s, v<load_lo_51>.4s, v<load_lo_46>.s[1]
    sqrdmulh v<column_quotient_76>.4s, v<load_hi_52>.4s, v<load_lo_46>.s[3]
    mul v<column_product_75>.4s, v<load_hi_52>.4s, v<load_lo_46>.s[2]
    mul v<column_product_58>.4s, v<load_lo_51>.4s, v<load_lo_46>.s[0]
    add v<add_81>.4s, v<load_hi_54>.4s, v<column_product_79>.4s
    sub v<sub_82>.4s, v<load_hi_54>.4s, v<column_product_79>.4s
    ldr q<input_48>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    mls v<column_product_75>.4s, v<column_quotient_76>.4s, v28.4s
    sub v<sub_65>.4s, v<load_lo_53>.4s, v<column_product_62>.4s
    add v<add_64>.4s, v<load_lo_53>.4s, v<column_product_62>.4s
    srshr v<reduce_quotient_74>.4s, v<load_hi_50>.4s, #28
    mls v<load_hi_50>.4s, v<reduce_quotient_74>.4s, v28.4s
    srshr v<reduce_quotient_57>.4s, v<load_lo_49>.4s, #28
    mls v<load_lo_49>.4s, v<reduce_quotient_57>.4s, v28.4s
    sqrdmulh v<column_quotient_67>.4s, v<add_64>.4s, v<load_hi_47>.s[1]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    sqrdmulh v<column_quotient_84>.4s, v<add_81>.4s, v<load_hi_47>.s[3]
    mul v<column_product_83>.4s, v<add_81>.4s, v<load_hi_47>.s[2]
    mul v<column_product_66>.4s, v<add_64>.4s, v<load_hi_47>.s[0]
    sqrdmulh v<column_quotient_88>.4s, v<sub_82>.4s, v<input_48>.s[3]
    mul v<column_product_87>.4s, v<sub_82>.4s, v<input_48>.s[2]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    sqrdmulh v<column_quotient_71>.4s, v<sub_65>.4s, v<input_48>.s[1]
    mul v<column_product_70>.4s, v<sub_65>.4s, v<input_48>.s[0]
    add v<add_60>.4s, v<load_lo_49>.4s, v<column_product_58>.4s
    sub v<sub_61>.4s, v<load_lo_49>.4s, v<column_product_58>.4s
    add v<add_77>.4s, v<load_hi_50>.4s, v<column_product_75>.4s
    mls v<column_product_87>.4s, v<column_quotient_88>.4s, v28.4s
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    mls v<column_product_70>.4s, v<column_quotient_71>.4s, v28.4s
    sub v<sub_78>.4s, v<load_hi_50>.4s, v<column_product_75>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<column_product_70>.4s
    add v<add_89>.4s, v<sub_78>.4s, v<column_product_87>.4s
    add v<add_85>.4s, v<add_77>.4s, v<column_product_83>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<column_product_66>.4s
    add v<add_72>.4s, v<sub_61>.4s, v<column_product_70>.4s
    sub v<sub_86>.4s, v<add_77>.4s, v<column_product_83>.4s
    sub v<sub_90>.4s, v<sub_78>.4s, v<column_product_87>.4s
    add v<add_68>.4s, v<add_60>.4s, v<column_product_66>.4s
    stp q<add_68>, q<add_85>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<sub_69>, q<sub_86>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    stp q<sub_73>, q<sub_90>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    stp q<add_72>, q<add_89>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    ldp q<load_lo_91>, q<load_hi_92>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    ldp q<load_lo_100>, q<load_hi_101>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    mul v<column_product_107>.4s, v<load_lo_100>.4s, v<load_lo_91>.s[0]
    mul v<column_product_124>.4s, v<load_hi_101>.4s, v<load_lo_91>.s[2]
    sqrdmulh v<column_quotient_125>.4s, v<load_hi_101>.4s, v<load_lo_91>.s[3]
    sqrdmulh v<column_quotient_108>.4s, v<load_lo_100>.4s, v<load_lo_91>.s[1]
    mls v<column_product_107>.4s, v<column_quotient_108>.4s, v28.4s
    ldp q<load_lo_94>, q<load_hi_95>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_96>, q<load_hi_97>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    ldp q<load_lo_98>, q<load_hi_99>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    mls v<column_product_124>.4s, v<column_quotient_125>.4s, v28.4s
    sub v<sub_110>.4s, v<load_lo_98>.4s, v<column_product_107>.4s
    mul v<column_product_103>.4s, v<load_lo_96>.4s, v<load_lo_91>.s[0]
    sqrdmulh v<column_quotient_104>.4s, v<load_lo_96>.4s, v<load_lo_91>.s[1]
    add v<add_109>.4s, v<load_lo_98>.4s, v<column_product_107>.4s
    ldr q<input_93>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    mls v<column_product_103>.4s, v<column_quotient_104>.4s, v28.4s
    srshr v<reduce_quotient_102>.4s, v<load_lo_94>.4s, #28
    mls v<load_lo_94>.4s, v<reduce_quotient_102>.4s, v28.4s
    sqrdmulh v<column_quotient_121>.4s, v<load_hi_97>.4s, v<load_lo_91>.s[3]
    mul v<column_product_120>.4s, v<load_hi_97>.4s, v<load_lo_91>.s[2]
    add v<add_126>.4s, v<load_hi_99>.4s, v<column_product_124>.4s
    sub v<sub_127>.4s, v<load_hi_99>.4s, v<column_product_124>.4s
    srshr v<reduce_quotient_119>.4s, v<load_hi_95>.4s, #28
    mls v<load_hi_95>.4s, v<reduce_quotient_119>.4s, v28.4s
    mul v<column_product_132>.4s, v<sub_127>.4s, v<input_93>.s[2]
    sqrdmulh v<column_quotient_133>.4s, v<sub_127>.4s, v<input_93>.s[3]
    mls v<column_product_120>.4s, v<column_quotient_121>.4s, v28.4s
    sqrdmulh v<column_quotient_116>.4s, v<sub_110>.4s, v<input_93>.s[1]
    mul v<column_product_115>.4s, v<sub_110>.4s, v<input_93>.s[0]
    sqrdmulh v<column_quotient_112>.4s, v<add_109>.4s, v<load_hi_92>.s[1]
    mul v<column_product_111>.4s, v<add_109>.4s, v<load_hi_92>.s[0]
    mls v<column_product_115>.4s, v<column_quotient_116>.4s, v28.4s
    mul v<column_product_128>.4s, v<add_126>.4s, v<load_hi_92>.s[2]
    sqrdmulh v<column_quotient_129>.4s, v<add_126>.4s, v<load_hi_92>.s[3]
    mls v<column_product_111>.4s, v<column_quotient_112>.4s, v28.4s
    sub v<sub_106>.4s, v<load_lo_94>.4s, v<column_product_103>.4s
    mls v<column_product_132>.4s, v<column_quotient_133>.4s, v28.4s
    add v<add_105>.4s, v<load_lo_94>.4s, v<column_product_103>.4s
    sub v<sub_123>.4s, v<load_hi_95>.4s, v<column_product_120>.4s
    add v<add_122>.4s, v<load_hi_95>.4s, v<column_product_120>.4s
    mls v<column_product_128>.4s, v<column_quotient_129>.4s, v28.4s
    add v<add_130>.4s, v<add_122>.4s, v<column_product_128>.4s
    sub v<sub_131>.4s, v<add_122>.4s, v<column_product_128>.4s
    sub v<sub_118>.4s, v<sub_106>.4s, v<column_product_115>.4s
    sub v<sub_114>.4s, v<add_105>.4s, v<column_product_111>.4s
    add v<add_117>.4s, v<sub_106>.4s, v<column_product_115>.4s
    add v<add_113>.4s, v<add_105>.4s, v<column_product_111>.4s
    sub v<sub_135>.4s, v<sub_123>.4s, v<column_product_132>.4s
    add v<add_134>.4s, v<sub_123>.4s, v<column_product_132>.4s
    stp q<add_113>, q<add_130>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<add_117>, q<add_134>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    stp q<sub_118>, q<sub_135>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<sub_114>, q<sub_131>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_136>, q<load_hi_137>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    ldp q<load_lo_145>, q<load_hi_146>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    mul v<column_product_169>.4s, v<load_hi_146>.4s, v<load_lo_136>.s[2]
    sqrdmulh v<column_quotient_170>.4s, v<load_hi_146>.4s, v<load_lo_136>.s[3]
    mul v<column_product_152>.4s, v<load_lo_145>.4s, v<load_lo_136>.s[0]
    sqrdmulh v<column_quotient_153>.4s, v<load_lo_145>.4s, v<load_lo_136>.s[1]
    mls v<column_product_152>.4s, v<column_quotient_153>.4s, v28.4s
    mls v<column_product_169>.4s, v<column_quotient_170>.4s, v28.4s
    ldp q<load_lo_143>, q<load_hi_144>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_141>, q<load_hi_142>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    ldp q<load_lo_139>, q<load_hi_140>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    srshr v<reduce_quotient_147>.4s, v<load_lo_139>.4s, #28
    sub v<sub_155>.4s, v<load_lo_143>.4s, v<column_product_152>.4s
    add v<add_154>.4s, v<load_lo_143>.4s, v<column_product_152>.4s
    sqrdmulh v<column_quotient_149>.4s, v<load_lo_141>.4s, v<load_lo_136>.s[1]
    mul v<column_product_148>.4s, v<load_lo_141>.4s, v<load_lo_136>.s[0]
    mls v<load_lo_139>.4s, v<reduce_quotient_147>.4s, v28.4s
    mul v<column_product_165>.4s, v<load_hi_142>.4s, v<load_lo_136>.s[2]
    sqrdmulh v<column_quotient_166>.4s, v<load_hi_142>.4s, v<load_lo_136>.s[3]
    sub v<sub_172>.4s, v<load_hi_144>.4s, v<column_product_169>.4s
    add v<add_171>.4s, v<load_hi_144>.4s, v<column_product_169>.4s
    ldr q<input_138>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    srshr v<reduce_quotient_164>.4s, v<load_hi_140>.4s, #28
    mls v<load_hi_140>.4s, v<reduce_quotient_164>.4s, v28.4s
    mul v<column_product_156>.4s, v<add_154>.4s, v<load_hi_137>.s[0]
    sqrdmulh v<column_quotient_157>.4s, v<add_154>.4s, v<load_hi_137>.s[1]
    mls v<column_product_148>.4s, v<column_quotient_149>.4s, v28.4s
    sqrdmulh v<column_quotient_161>.4s, v<sub_155>.4s, v<input_138>.s[1]
    mul v<column_product_160>.4s, v<sub_155>.4s, v<input_138>.s[0]
    mls v<column_product_160>.4s, v<column_quotient_161>.4s, v28.4s
    sqrdmulh v<column_quotient_178>.4s, v<sub_172>.4s, v<input_138>.s[3]
    mul v<column_product_177>.4s, v<sub_172>.4s, v<input_138>.s[2]
    sqrdmulh v<column_quotient_174>.4s, v<add_171>.4s, v<load_hi_137>.s[3]
    mul v<column_product_173>.4s, v<add_171>.4s, v<load_hi_137>.s[2]
    add v<add_167>.4s, v<load_hi_140>.4s, v<column_product_165>.4s
    mls v<column_product_173>.4s, v<column_quotient_174>.4s, v28.4s
    add v<add_150>.4s, v<load_lo_139>.4s, v<column_product_148>.4s
    mls v<column_product_156>.4s, v<column_quotient_157>.4s, v28.4s
    sub v<sub_151>.4s, v<load_lo_139>.4s, v<column_product_148>.4s
    mls v<column_product_177>.4s, v<column_quotient_178>.4s, v28.4s
    sub v<sub_168>.4s, v<load_hi_140>.4s, v<column_product_165>.4s
    add v<add_162>.4s, v<sub_151>.4s, v<column_product_160>.4s
    sub v<sub_176>.4s, v<add_167>.4s, v<column_product_173>.4s
    add v<add_179>.4s, v<sub_168>.4s, v<column_product_177>.4s
    sub v<sub_159>.4s, v<add_150>.4s, v<column_product_156>.4s
    sub v<sub_163>.4s, v<sub_151>.4s, v<column_product_160>.4s
    add v<add_158>.4s, v<add_150>.4s, v<column_product_156>.4s
    add v<add_175>.4s, v<add_167>.4s, v<column_product_173>.4s
    sub v<sub_180>.4s, v<sub_168>.4s, v<column_product_177>.4s
    stp q<sub_163>, q<sub_180>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    stp q<add_158>, q<add_175>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<sub_159>, q<sub_176>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<add_162>, q<add_179>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
slothy_zone7_end:
    add x5, x5, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dit_010_short
    ret
.Lwntt_pair_dif_100_short:

    // Cover four complete rows with immediate pair offsets.
slothy_zone8_begin:
    ldp q<load_lo_4>, q<load_hi_5>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_6>, q<load_hi_7>, [x5, #128] // @slothy:reads=[ntt_x5_128,ntt_x5_144]
    ldp q<load_lo_10>, q<load_hi_11>, [x5, #384] // @slothy:reads=[ntt_x5_384,ntt_x5_400]
    ldp q<load_lo_8>, q<load_hi_9>, [x5, #256] // @slothy:reads=[ntt_x5_256,ntt_x5_272]
    add v<add_30>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    sub v<sub_36>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    add v<add_12>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    sub v<sub_13>.4s, v<load_lo_4>.4s, v<load_lo_8>.4s
    add v<add_35>.4s, v<load_hi_7>.4s, v<load_hi_11>.4s
    sub v<sub_31>.4s, v<load_hi_5>.4s, v<load_hi_9>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    add v<add_17>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    ldr q<input_3>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    sub v<sub_18>.4s, v<load_lo_6>.4s, v<load_lo_10>.4s
    mul v<column_product_14>.4s, v<sub_13>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_15>.4s, v<sub_13>.4s, v<load_hi_2>.s[1]
    mls v<column_product_14>.4s, v<column_quotient_15>.4s, v28.4s
    mul v<column_product_19>.4s, v<sub_18>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_20>.4s, v<sub_18>.4s, v<input_3>.s[1]
    mls v<column_product_19>.4s, v<column_quotient_20>.4s, v28.4s
    srshr v<reduce_quotient_39>.4s, v<add_35>.4s, #28
    mls v<add_35>.4s, v<reduce_quotient_39>.4s, v28.4s
    srshr v<reduce_quotient_34>.4s, v<add_30>.4s, #28
    mls v<add_30>.4s, v<reduce_quotient_34>.4s, v28.4s
    mul v<column_product_37>.4s, v<sub_36>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v<input_3>.s[3]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    mul v<column_product_32>.4s, v<sub_31>.4s, v<load_hi_2>.s[2]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v<load_hi_2>.s[3]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    srshr v<reduce_quotient_21>.4s, v<add_17>.4s, #28
    mls v<add_17>.4s, v<reduce_quotient_21>.4s, v28.4s
    srshr v<reduce_quotient_16>.4s, v<add_12>.4s, #28
    mls v<add_12>.4s, v<reduce_quotient_16>.4s, v28.4s
    sub v<sub_41>.4s, v<add_30>.4s, v<add_35>.4s
    add v<add_40>.4s, v<add_30>.4s, v<add_35>.4s
    sub v<sub_45>.4s, v<column_product_32>.4s, v<column_product_37>.4s
    add v<add_44>.4s, v<column_product_32>.4s, v<column_product_37>.4s
    sub v<sub_23>.4s, v<add_12>.4s, v<add_17>.4s
    add v<add_22>.4s, v<add_12>.4s, v<add_17>.4s
    sub v<sub_27>.4s, v<column_product_14>.4s, v<column_product_19>.4s
    add v<add_26>.4s, v<column_product_14>.4s, v<column_product_19>.4s
    mul v<column_product_28>.4s, v<sub_27>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_29>.4s, v<sub_27>.4s, v<load_lo_1>.s[1]
    mls v<column_product_28>.4s, v<column_quotient_29>.4s, v28.4s
    sqrdmulh v<column_quotient_43>.4s, v<sub_41>.4s, v<load_lo_1>.s[3]
    mul v<column_product_42>.4s, v<sub_41>.4s, v<load_lo_1>.s[2]
    mls v<column_product_42>.4s, v<column_quotient_43>.4s, v28.4s
    mul v<column_product_46>.4s, v<sub_45>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_47>.4s, v<sub_45>.4s, v<load_lo_1>.s[3]
    mls v<column_product_46>.4s, v<column_quotient_47>.4s, v28.4s
    mul v<column_product_24>.4s, v<sub_23>.4s, v<load_lo_1>.s[0]
    stp q<add_26>, q<add_44>, [x5, #256] // @slothy:writes=[ntt_x5_256,ntt_x5_272]
    sqrdmulh v<column_quotient_25>.4s, v<sub_23>.4s, v<load_lo_1>.s[1]
    mls v<column_product_24>.4s, v<column_quotient_25>.4s, v28.4s
    stp q<column_product_24>, q<column_product_42>, [x5, #128] // @slothy:writes=[ntt_x5_128,ntt_x5_144]
    stp q<column_product_28>, q<column_product_46>, [x5, #384] // @slothy:writes=[ntt_x5_384,ntt_x5_400]
    stp q<add_22>, q<add_40>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_48>, q<load_hi_49>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    ldp q<load_lo_54>, q<load_hi_55>, [x12, #384] // @slothy:reads=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_50>, q<load_hi_51>, [x12, #128] // @slothy:reads=[ntt_x12_128,ntt_x12_144]
    ldp q<load_lo_52>, q<load_hi_53>, [x12, #256] // @slothy:reads=[ntt_x12_256,ntt_x12_272]
    sub v<sub_57>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    add v<add_56>.4s, v<load_lo_48>.4s, v<load_lo_52>.4s
    add v<add_74>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    sub v<sub_75>.4s, v<load_hi_49>.4s, v<load_hi_53>.4s
    sub v<sub_80>.4s, v<load_hi_51>.4s, v<load_hi_55>.4s
    add v<add_79>.4s, v<load_hi_51>.4s, v<load_hi_55>.4s
    add v<add_61>.4s, v<load_lo_50>.4s, v<load_lo_54>.4s
    sub v<sub_62>.4s, v<load_lo_50>.4s, v<load_lo_54>.4s
    sqrdmulh v<column_quotient_77>.4s, v<sub_75>.4s, v<load_hi_2>.s[3]
    mul v<column_product_76>.4s, v<sub_75>.4s, v<load_hi_2>.s[2]
    mls v<column_product_76>.4s, v<column_quotient_77>.4s, v28.4s
    srshr v<reduce_quotient_83>.4s, v<add_79>.4s, #28
    mls v<add_79>.4s, v<reduce_quotient_83>.4s, v28.4s
    mul v<column_product_81>.4s, v<sub_80>.4s, v<input_3>.s[2]
    sqrdmulh v<column_quotient_82>.4s, v<sub_80>.4s, v<input_3>.s[3]
    mls v<column_product_81>.4s, v<column_quotient_82>.4s, v28.4s
    mul v<column_product_63>.4s, v<sub_62>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_64>.4s, v<sub_62>.4s, v<input_3>.s[1]
    mul v<column_product_58>.4s, v<sub_57>.4s, v<load_hi_2>.s[0]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<load_hi_2>.s[1]
    srshr v<reduce_quotient_78>.4s, v<add_74>.4s, #28
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    srshr v<reduce_quotient_65>.4s, v<add_61>.4s, #28
    mls v<add_74>.4s, v<reduce_quotient_78>.4s, v28.4s
    srshr v<reduce_quotient_60>.4s, v<add_56>.4s, #28
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    mls v<add_56>.4s, v<reduce_quotient_60>.4s, v28.4s
    mls v<add_61>.4s, v<reduce_quotient_65>.4s, v28.4s
    sub v<sub_67>.4s, v<add_56>.4s, v<add_61>.4s
    sub v<sub_89>.4s, v<column_product_76>.4s, v<column_product_81>.4s
    sub v<sub_71>.4s, v<column_product_58>.4s, v<column_product_63>.4s
    add v<add_70>.4s, v<column_product_58>.4s, v<column_product_63>.4s
    sub v<sub_85>.4s, v<add_74>.4s, v<add_79>.4s
    add v<add_84>.4s, v<add_74>.4s, v<add_79>.4s
    mul v<column_product_86>.4s, v<sub_85>.4s, v<load_lo_1>.s[2]
    sqrdmulh v<column_quotient_87>.4s, v<sub_85>.4s, v<load_lo_1>.s[3]
    add v<add_66>.4s, v<add_56>.4s, v<add_61>.4s
    mul v<column_product_72>.4s, v<sub_71>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_73>.4s, v<sub_71>.4s, v<load_lo_1>.s[1]
    mls v<column_product_72>.4s, v<column_quotient_73>.4s, v28.4s
    mul v<column_product_68>.4s, v<sub_67>.4s, v<load_lo_1>.s[0]
    sqrdmulh v<column_quotient_69>.4s, v<sub_67>.4s, v<load_lo_1>.s[1]
    mls v<column_product_68>.4s, v<column_quotient_69>.4s, v28.4s
    sqrdmulh v<column_quotient_91>.4s, v<sub_89>.4s, v<load_lo_1>.s[3]
    mul v<column_product_90>.4s, v<sub_89>.4s, v<load_lo_1>.s[2]
    mls v<column_product_90>.4s, v<column_quotient_91>.4s, v28.4s
    mls v<column_product_86>.4s, v<column_quotient_87>.4s, v28.4s
    add v<add_88>.4s, v<column_product_76>.4s, v<column_product_81>.4s
    stp q<add_66>, q<add_84>, [x12, #0] // @slothy:writes=[ntt_x12_0,ntt_x12_16]
    stp q<column_product_68>, q<column_product_86>, [x12, #128] // @slothy:writes=[ntt_x12_128,ntt_x12_144]
    stp q<add_70>, q<add_88>, [x12, #256] // @slothy:writes=[ntt_x12_256,ntt_x12_272]
    stp q<column_product_72>, q<column_product_90>, [x12, #384] // @slothy:writes=[ntt_x12_384,ntt_x12_400]
    ldp q<load_lo_95>, q<load_hi_96>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_101>, q<load_hi_102>, [x5, #416] // @slothy:reads=[ntt_x5_416,ntt_x5_432]
    ldp q<load_lo_99>, q<load_hi_100>, [x5, #288] // @slothy:reads=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #160] // @slothy:reads=[ntt_x5_160,ntt_x5_176]
    add v<add_126>.4s, v<load_hi_98>.4s, v<load_hi_102>.4s
    sub v<sub_127>.4s, v<load_hi_98>.4s, v<load_hi_102>.4s
    sub v<sub_109>.4s, v<load_lo_97>.4s, v<load_lo_101>.4s
    add v<add_108>.4s, v<load_lo_97>.4s, v<load_lo_101>.4s
    sub v<sub_104>.4s, v<load_lo_95>.4s, v<load_lo_99>.4s
    ldp q<load_lo_92>, q<load_hi_93>, [x7, #48] // @slothy:reads=[ntt_x7_48,ntt_x7_64]
    add v<add_103>.4s, v<load_lo_95>.4s, v<load_lo_99>.4s
    add v<add_121>.4s, v<load_hi_96>.4s, v<load_hi_100>.4s
    ldr q<input_94>, [x7, #80] // @slothy:reads=[ntt_x7_80]
    sub v<sub_122>.4s, v<load_hi_96>.4s, v<load_hi_100>.4s
    mul v<column_product_128>.4s, v<sub_127>.4s, v<input_94>.s[2]
    sqrdmulh v<column_quotient_129>.4s, v<sub_127>.4s, v<input_94>.s[3]
    mls v<column_product_128>.4s, v<column_quotient_129>.4s, v28.4s
    srshr v<reduce_quotient_112>.4s, v<add_108>.4s, #28
    mls v<add_108>.4s, v<reduce_quotient_112>.4s, v28.4s
    srshr v<reduce_quotient_107>.4s, v<add_103>.4s, #28
    mls v<add_103>.4s, v<reduce_quotient_107>.4s, v28.4s
    sqrdmulh v<column_quotient_106>.4s, v<sub_104>.4s, v<load_hi_93>.s[1]
    mul v<column_product_105>.4s, v<sub_104>.4s, v<load_hi_93>.s[0]
    mls v<column_product_105>.4s, v<column_quotient_106>.4s, v28.4s
    sqrdmulh v<column_quotient_111>.4s, v<sub_109>.4s, v<input_94>.s[1]
    mul v<column_product_110>.4s, v<sub_109>.4s, v<input_94>.s[0]
    mls v<column_product_110>.4s, v<column_quotient_111>.4s, v28.4s
    srshr v<reduce_quotient_125>.4s, v<add_121>.4s, #28
    mls v<add_121>.4s, v<reduce_quotient_125>.4s, v28.4s
    mul v<column_product_123>.4s, v<sub_122>.4s, v<load_hi_93>.s[2]
    sqrdmulh v<column_quotient_124>.4s, v<sub_122>.4s, v<load_hi_93>.s[3]
    mls v<column_product_123>.4s, v<column_quotient_124>.4s, v28.4s
    srshr v<reduce_quotient_130>.4s, v<add_126>.4s, #28
    mls v<add_126>.4s, v<reduce_quotient_130>.4s, v28.4s
    sub v<sub_114>.4s, v<add_103>.4s, v<add_108>.4s
    add v<add_113>.4s, v<add_103>.4s, v<add_108>.4s
    sub v<sub_132>.4s, v<add_121>.4s, v<add_126>.4s
    add v<add_131>.4s, v<add_121>.4s, v<add_126>.4s
    sub v<sub_118>.4s, v<column_product_105>.4s, v<column_product_110>.4s
    add v<add_117>.4s, v<column_product_105>.4s, v<column_product_110>.4s
    sub v<sub_136>.4s, v<column_product_123>.4s, v<column_product_128>.4s
    add v<add_135>.4s, v<column_product_123>.4s, v<column_product_128>.4s
    sqrdmulh v<column_quotient_116>.4s, v<sub_114>.4s, v<load_lo_92>.s[1]
    mul v<column_product_115>.4s, v<sub_114>.4s, v<load_lo_92>.s[0]
    mls v<column_product_115>.4s, v<column_quotient_116>.4s, v28.4s
    sqrdmulh v<column_quotient_138>.4s, v<sub_136>.4s, v<load_lo_92>.s[3]
    mul v<column_product_137>.4s, v<sub_136>.4s, v<load_lo_92>.s[2]
    mls v<column_product_137>.4s, v<column_quotient_138>.4s, v28.4s
    sqrdmulh v<column_quotient_134>.4s, v<sub_132>.4s, v<load_lo_92>.s[3]
    mul v<column_product_133>.4s, v<sub_132>.4s, v<load_lo_92>.s[2]
    mls v<column_product_133>.4s, v<column_quotient_134>.4s, v28.4s
    sqrdmulh v<column_quotient_120>.4s, v<sub_118>.4s, v<load_lo_92>.s[1]
    mul v<column_product_119>.4s, v<sub_118>.4s, v<load_lo_92>.s[0]
    mls v<column_product_119>.4s, v<column_quotient_120>.4s, v28.4s
    stp q<add_113>, q<add_131>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<column_product_119>, q<column_product_137>, [x5, #416] // @slothy:writes=[ntt_x5_416,ntt_x5_432]
    stp q<column_product_115>, q<column_product_133>, [x5, #160] // @slothy:writes=[ntt_x5_160,ntt_x5_176]
    stp q<add_117>, q<add_135>, [x5, #288] // @slothy:writes=[ntt_x5_288,ntt_x5_304]
    ldp q<load_lo_145>, q<load_hi_146>, [x12, #416] // @slothy:reads=[ntt_x12_416,ntt_x12_432]
    ldp q<load_lo_141>, q<load_hi_142>, [x12, #160] // @slothy:reads=[ntt_x12_160,ntt_x12_176]
    ldp q<load_lo_143>, q<load_hi_144>, [x12, #288] // @slothy:reads=[ntt_x12_288,ntt_x12_304]
    ldp q<load_lo_139>, q<load_hi_140>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    sub v<sub_148>.4s, v<load_lo_139>.4s, v<load_lo_143>.4s
    add v<add_147>.4s, v<load_lo_139>.4s, v<load_lo_143>.4s
    sub v<sub_153>.4s, v<load_lo_141>.4s, v<load_lo_145>.4s
    add v<add_152>.4s, v<load_lo_141>.4s, v<load_lo_145>.4s
    sub v<sub_166>.4s, v<load_hi_140>.4s, v<load_hi_144>.4s
    add v<add_165>.4s, v<load_hi_140>.4s, v<load_hi_144>.4s
    sub v<sub_171>.4s, v<load_hi_142>.4s, v<load_hi_146>.4s
    add v<add_170>.4s, v<load_hi_142>.4s, v<load_hi_146>.4s
    srshr v<reduce_quotient_156>.4s, v<add_152>.4s, #28
    mls v<add_152>.4s, v<reduce_quotient_156>.4s, v28.4s
    sqrdmulh v<column_quotient_150>.4s, v<sub_148>.4s, v<load_hi_93>.s[1]
    mul v<column_product_149>.4s, v<sub_148>.4s, v<load_hi_93>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    sqrdmulh v<column_quotient_173>.4s, v<sub_171>.4s, v<input_94>.s[3]
    mul v<column_product_172>.4s, v<sub_171>.4s, v<input_94>.s[2]
    mls v<column_product_172>.4s, v<column_quotient_173>.4s, v28.4s
    srshr v<reduce_quotient_174>.4s, v<add_170>.4s, #28
    mls v<add_170>.4s, v<reduce_quotient_174>.4s, v28.4s
    sqrdmulh v<column_quotient_155>.4s, v<sub_153>.4s, v<input_94>.s[1]
    mul v<column_product_154>.4s, v<sub_153>.4s, v<input_94>.s[0]
    srshr v<reduce_quotient_151>.4s, v<add_147>.4s, #28
    mls v<column_product_154>.4s, v<column_quotient_155>.4s, v28.4s
    srshr v<reduce_quotient_169>.4s, v<add_165>.4s, #28
    mls v<add_165>.4s, v<reduce_quotient_169>.4s, v28.4s
    sqrdmulh v<column_quotient_168>.4s, v<sub_166>.4s, v<load_hi_93>.s[3]
    mul v<column_product_167>.4s, v<sub_166>.4s, v<load_hi_93>.s[2]
    mls v<column_product_167>.4s, v<column_quotient_168>.4s, v28.4s
    mls v<add_147>.4s, v<reduce_quotient_151>.4s, v28.4s
    sub v<sub_176>.4s, v<add_165>.4s, v<add_170>.4s
    sub v<sub_158>.4s, v<add_147>.4s, v<add_152>.4s
    sub v<sub_180>.4s, v<column_product_167>.4s, v<column_product_172>.4s
    add v<add_179>.4s, v<column_product_167>.4s, v<column_product_172>.4s
    sub v<sub_162>.4s, v<column_product_149>.4s, v<column_product_154>.4s
    add v<add_161>.4s, v<column_product_149>.4s, v<column_product_154>.4s
    sqrdmulh v<column_quotient_178>.4s, v<sub_176>.4s, v<load_lo_92>.s[3]
    mul v<column_product_177>.4s, v<sub_176>.4s, v<load_lo_92>.s[2]
    mls v<column_product_177>.4s, v<column_quotient_178>.4s, v28.4s
    sqrdmulh v<column_quotient_182>.4s, v<sub_180>.4s, v<load_lo_92>.s[3]
    mul v<column_product_181>.4s, v<sub_180>.4s, v<load_lo_92>.s[2]
    add v<add_175>.4s, v<add_165>.4s, v<add_170>.4s
    mul v<column_product_163>.4s, v<sub_162>.4s, v<load_lo_92>.s[0]
    sqrdmulh v<column_quotient_164>.4s, v<sub_162>.4s, v<load_lo_92>.s[1]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    mul v<column_product_159>.4s, v<sub_158>.4s, v<load_lo_92>.s[0]
    sqrdmulh v<column_quotient_160>.4s, v<sub_158>.4s, v<load_lo_92>.s[1]
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    mls v<column_product_181>.4s, v<column_quotient_182>.4s, v28.4s
    add v<add_157>.4s, v<add_147>.4s, v<add_152>.4s
    stp q<column_product_159>, q<column_product_177>, [x12, #160] // @slothy:writes=[ntt_x12_160,ntt_x12_176]
    stp q<column_product_163>, q<column_product_181>, [x12, #416] // @slothy:writes=[ntt_x12_416,ntt_x12_432]
    stp q<add_161>, q<add_179>, [x12, #288] // @slothy:writes=[ntt_x12_288,ntt_x12_304]
    stp q<add_157>, q<add_175>, [x12, #32] // @slothy:writes=[ntt_x12_32,ntt_x12_48]
    ldp q<load_lo_192>, q<load_hi_193>, [x5, #448] // @slothy:reads=[ntt_x5_448,ntt_x5_464]
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_190>, q<load_hi_191>, [x5, #320] // @slothy:reads=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_188>, q<load_hi_189>, [x5, #192] // @slothy:reads=[ntt_x5_192,ntt_x5_208]
    sub v<sub_195>.4s, v<load_lo_186>.4s, v<load_lo_190>.4s
    ldp q<load_lo_183>, q<load_hi_184>, [x7, #96] // @slothy:reads=[ntt_x7_96,ntt_x7_112]
    add v<add_194>.4s, v<load_lo_186>.4s, v<load_lo_190>.4s
    sub v<sub_218>.4s, v<load_hi_189>.4s, v<load_hi_193>.4s
    add v<add_217>.4s, v<load_hi_189>.4s, v<load_hi_193>.4s
    sub v<sub_200>.4s, v<load_lo_188>.4s, v<load_lo_192>.4s
    sub v<sub_213>.4s, v<load_hi_187>.4s, v<load_hi_191>.4s
    add v<add_212>.4s, v<load_hi_187>.4s, v<load_hi_191>.4s
    add v<add_199>.4s, v<load_lo_188>.4s, v<load_lo_192>.4s
    ldr q<input_185>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    sqrdmulh v<column_quotient_215>.4s, v<sub_213>.4s, v<load_hi_184>.s[3]
    mul v<column_product_214>.4s, v<sub_213>.4s, v<load_hi_184>.s[2]
    mls v<column_product_214>.4s, v<column_quotient_215>.4s, v28.4s
    mul v<column_product_201>.4s, v<sub_200>.4s, v<input_185>.s[0]
    sqrdmulh v<column_quotient_202>.4s, v<sub_200>.4s, v<input_185>.s[1]
    mls v<column_product_201>.4s, v<column_quotient_202>.4s, v28.4s
    srshr v<reduce_quotient_221>.4s, v<add_217>.4s, #28
    mls v<add_217>.4s, v<reduce_quotient_221>.4s, v28.4s
    mul v<column_product_196>.4s, v<sub_195>.4s, v<load_hi_184>.s[0]
    sqrdmulh v<column_quotient_197>.4s, v<sub_195>.4s, v<load_hi_184>.s[1]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    srshr v<reduce_quotient_203>.4s, v<add_199>.4s, #28
    mls v<add_199>.4s, v<reduce_quotient_203>.4s, v28.4s
    srshr v<reduce_quotient_198>.4s, v<add_194>.4s, #28
    mls v<add_194>.4s, v<reduce_quotient_198>.4s, v28.4s
    sqrdmulh v<column_quotient_220>.4s, v<sub_218>.4s, v<input_185>.s[3]
    mul v<column_product_219>.4s, v<sub_218>.4s, v<input_185>.s[2]
    mls v<column_product_219>.4s, v<column_quotient_220>.4s, v28.4s
    srshr v<reduce_quotient_216>.4s, v<add_212>.4s, #28
    mls v<add_212>.4s, v<reduce_quotient_216>.4s, v28.4s
    sub v<sub_205>.4s, v<add_194>.4s, v<add_199>.4s
    add v<add_204>.4s, v<add_194>.4s, v<add_199>.4s
    sub v<sub_227>.4s, v<column_product_214>.4s, v<column_product_219>.4s
    add v<add_226>.4s, v<column_product_214>.4s, v<column_product_219>.4s
    sub v<sub_209>.4s, v<column_product_196>.4s, v<column_product_201>.4s
    add v<add_208>.4s, v<column_product_196>.4s, v<column_product_201>.4s
    sub v<sub_223>.4s, v<add_212>.4s, v<add_217>.4s
    add v<add_222>.4s, v<add_212>.4s, v<add_217>.4s
    mul v<column_product_224>.4s, v<sub_223>.4s, v<load_lo_183>.s[2]
    sqrdmulh v<column_quotient_225>.4s, v<sub_223>.4s, v<load_lo_183>.s[3]
    mls v<column_product_224>.4s, v<column_quotient_225>.4s, v28.4s
    mul v<column_product_210>.4s, v<sub_209>.4s, v<load_lo_183>.s[0]
    sqrdmulh v<column_quotient_211>.4s, v<sub_209>.4s, v<load_lo_183>.s[1]
    mls v<column_product_210>.4s, v<column_quotient_211>.4s, v28.4s
    sqrdmulh v<column_quotient_207>.4s, v<sub_205>.4s, v<load_lo_183>.s[1]
    mul v<column_product_206>.4s, v<sub_205>.4s, v<load_lo_183>.s[0]
    mls v<column_product_206>.4s, v<column_quotient_207>.4s, v28.4s
    sqrdmulh v<column_quotient_229>.4s, v<sub_227>.4s, v<load_lo_183>.s[3]
    mul v<column_product_228>.4s, v<sub_227>.4s, v<load_lo_183>.s[2]
    mls v<column_product_228>.4s, v<column_quotient_229>.4s, v28.4s
    stp q<add_204>, q<add_222>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    stp q<column_product_206>, q<column_product_224>, [x5, #192] // @slothy:writes=[ntt_x5_192,ntt_x5_208]
    stp q<column_product_210>, q<column_product_228>, [x5, #448] // @slothy:writes=[ntt_x5_448,ntt_x5_464]
    stp q<add_208>, q<add_226>, [x5, #320] // @slothy:writes=[ntt_x5_320,ntt_x5_336]
    ldp q<load_lo_236>, q<load_hi_237>, [x12, #448] // @slothy:reads=[ntt_x12_448,ntt_x12_464]
    ldp q<load_lo_234>, q<load_hi_235>, [x12, #320] // @slothy:reads=[ntt_x12_320,ntt_x12_336]
    ldp q<load_lo_230>, q<load_hi_231>, [x12, #64] // @slothy:reads=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_232>, q<load_hi_233>, [x12, #192] // @slothy:reads=[ntt_x12_192,ntt_x12_208]
    sub v<sub_257>.4s, v<load_hi_231>.4s, v<load_hi_235>.4s
    add v<add_256>.4s, v<load_hi_231>.4s, v<load_hi_235>.4s
    sub v<sub_239>.4s, v<load_lo_230>.4s, v<load_lo_234>.4s
    add v<add_238>.4s, v<load_lo_230>.4s, v<load_lo_234>.4s
    add v<add_261>.4s, v<load_hi_233>.4s, v<load_hi_237>.4s
    sub v<sub_262>.4s, v<load_hi_233>.4s, v<load_hi_237>.4s
    sub v<sub_244>.4s, v<load_lo_232>.4s, v<load_lo_236>.4s
    add v<add_243>.4s, v<load_lo_232>.4s, v<load_lo_236>.4s
    sqrdmulh v<column_quotient_264>.4s, v<sub_262>.4s, v<input_185>.s[3]
    mul v<column_product_263>.4s, v<sub_262>.4s, v<input_185>.s[2]
    mls v<column_product_263>.4s, v<column_quotient_264>.4s, v28.4s
    mul v<column_product_258>.4s, v<sub_257>.4s, v<load_hi_184>.s[2]
    sqrdmulh v<column_quotient_259>.4s, v<sub_257>.4s, v<load_hi_184>.s[3]
    mls v<column_product_258>.4s, v<column_quotient_259>.4s, v28.4s
    mul v<column_product_240>.4s, v<sub_239>.4s, v<load_hi_184>.s[0]
    sqrdmulh v<column_quotient_241>.4s, v<sub_239>.4s, v<load_hi_184>.s[1]
    sqrdmulh v<column_quotient_246>.4s, v<sub_244>.4s, v<input_185>.s[1]
    mul v<column_product_245>.4s, v<sub_244>.4s, v<input_185>.s[0]
    srshr v<reduce_quotient_242>.4s, v<add_238>.4s, #28
    mls v<column_product_245>.4s, v<column_quotient_246>.4s, v28.4s
    srshr v<reduce_quotient_247>.4s, v<add_243>.4s, #28
    mls v<add_238>.4s, v<reduce_quotient_242>.4s, v28.4s
    srshr v<reduce_quotient_260>.4s, v<add_256>.4s, #28
    mls v<column_product_240>.4s, v<column_quotient_241>.4s, v28.4s
    srshr v<reduce_quotient_265>.4s, v<add_261>.4s, #28
    mls v<add_261>.4s, v<reduce_quotient_265>.4s, v28.4s
    mls v<add_256>.4s, v<reduce_quotient_260>.4s, v28.4s
    mls v<add_243>.4s, v<reduce_quotient_247>.4s, v28.4s
    sub v<sub_253>.4s, v<column_product_240>.4s, v<column_product_245>.4s
    sub v<sub_267>.4s, v<add_256>.4s, v<add_261>.4s
    sub v<sub_271>.4s, v<column_product_258>.4s, v<column_product_263>.4s
    add v<add_266>.4s, v<add_256>.4s, v<add_261>.4s
    sub v<sub_249>.4s, v<add_238>.4s, v<add_243>.4s
    add v<add_248>.4s, v<add_238>.4s, v<add_243>.4s
    sqrdmulh v<column_quotient_269>.4s, v<sub_267>.4s, v<load_lo_183>.s[3]
    mul v<column_product_268>.4s, v<sub_267>.4s, v<load_lo_183>.s[2]
    mls v<column_product_268>.4s, v<column_quotient_269>.4s, v28.4s
    sqrdmulh v<column_quotient_255>.4s, v<sub_253>.4s, v<load_lo_183>.s[1]
    mul v<column_product_254>.4s, v<sub_253>.4s, v<load_lo_183>.s[0]
    add v<add_252>.4s, v<column_product_240>.4s, v<column_product_245>.4s
    mul v<column_product_272>.4s, v<sub_271>.4s, v<load_lo_183>.s[2]
    sqrdmulh v<column_quotient_273>.4s, v<sub_271>.4s, v<load_lo_183>.s[3]
    mls v<column_product_272>.4s, v<column_quotient_273>.4s, v28.4s
    mul v<column_product_250>.4s, v<sub_249>.4s, v<load_lo_183>.s[0]
    sqrdmulh v<column_quotient_251>.4s, v<sub_249>.4s, v<load_lo_183>.s[1]
    add v<add_270>.4s, v<column_product_258>.4s, v<column_product_263>.4s
    mls v<column_product_250>.4s, v<column_quotient_251>.4s, v28.4s
    mls v<column_product_254>.4s, v<column_quotient_255>.4s, v28.4s
    stp q<column_product_254>, q<column_product_272>, [x12, #448] // @slothy:writes=[ntt_x12_448,ntt_x12_464]
    stp q<column_product_250>, q<column_product_268>, [x12, #192] // @slothy:writes=[ntt_x12_192,ntt_x12_208]
    stp q<add_252>, q<add_270>, [x12, #320] // @slothy:writes=[ntt_x12_320,ntt_x12_336]
    stp q<add_248>, q<add_266>, [x12, #64] // @slothy:writes=[ntt_x12_64,ntt_x12_80]
    ldp q<load_lo_281>, q<load_hi_282>, [x5, #352] // @slothy:reads=[ntt_x5_352,ntt_x5_368]
    ldp q<load_lo_279>, q<load_hi_280>, [x5, #224] // @slothy:reads=[ntt_x5_224,ntt_x5_240]
    ldp q<load_lo_283>, q<load_hi_284>, [x5, #480] // @slothy:reads=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_277>, q<load_hi_278>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    sub v<sub_291>.4s, v<load_lo_279>.4s, v<load_lo_283>.4s
    add v<add_290>.4s, v<load_lo_279>.4s, v<load_lo_283>.4s
    ldp q<load_lo_274>, q<load_hi_275>, [x7, #144] // @slothy:reads=[ntt_x7_144,ntt_x7_160]
    add v<add_285>.4s, v<load_lo_277>.4s, v<load_lo_281>.4s
    sub v<sub_304>.4s, v<load_hi_278>.4s, v<load_hi_282>.4s
    sub v<sub_286>.4s, v<load_lo_277>.4s, v<load_lo_281>.4s
    ldr q<input_276>, [x7, #176] // @slothy:reads=[ntt_x7_176]
    add v<add_303>.4s, v<load_hi_278>.4s, v<load_hi_282>.4s
    sub v<sub_309>.4s, v<load_hi_280>.4s, v<load_hi_284>.4s
    add v<add_308>.4s, v<load_hi_280>.4s, v<load_hi_284>.4s
    srshr v<reduce_quotient_294>.4s, v<add_290>.4s, #28
    mls v<add_290>.4s, v<reduce_quotient_294>.4s, v28.4s
    srshr v<reduce_quotient_307>.4s, v<add_303>.4s, #28
    mls v<add_303>.4s, v<reduce_quotient_307>.4s, v28.4s
    mul v<column_product_310>.4s, v<sub_309>.4s, v<input_276>.s[2]
    sqrdmulh v<column_quotient_311>.4s, v<sub_309>.4s, v<input_276>.s[3]
    mls v<column_product_310>.4s, v<column_quotient_311>.4s, v28.4s
    mul v<column_product_305>.4s, v<sub_304>.4s, v<load_hi_275>.s[2]
    sqrdmulh v<column_quotient_306>.4s, v<sub_304>.4s, v<load_hi_275>.s[3]
    mls v<column_product_305>.4s, v<column_quotient_306>.4s, v28.4s
    mul v<column_product_287>.4s, v<sub_286>.4s, v<load_hi_275>.s[0]
    sqrdmulh v<column_quotient_288>.4s, v<sub_286>.4s, v<load_hi_275>.s[1]
    mls v<column_product_287>.4s, v<column_quotient_288>.4s, v28.4s
    srshr v<reduce_quotient_289>.4s, v<add_285>.4s, #28
    mls v<add_285>.4s, v<reduce_quotient_289>.4s, v28.4s
    sqrdmulh v<column_quotient_293>.4s, v<sub_291>.4s, v<input_276>.s[1]
    mul v<column_product_292>.4s, v<sub_291>.4s, v<input_276>.s[0]
    mls v<column_product_292>.4s, v<column_quotient_293>.4s, v28.4s
    srshr v<reduce_quotient_312>.4s, v<add_308>.4s, #28
    mls v<add_308>.4s, v<reduce_quotient_312>.4s, v28.4s
    sub v<sub_296>.4s, v<add_285>.4s, v<add_290>.4s
    add v<add_295>.4s, v<add_285>.4s, v<add_290>.4s
    sub v<sub_314>.4s, v<add_303>.4s, v<add_308>.4s
    add v<add_313>.4s, v<add_303>.4s, v<add_308>.4s
    sub v<sub_300>.4s, v<column_product_287>.4s, v<column_product_292>.4s
    add v<add_299>.4s, v<column_product_287>.4s, v<column_product_292>.4s
    sub v<sub_318>.4s, v<column_product_305>.4s, v<column_product_310>.4s
    add v<add_317>.4s, v<column_product_305>.4s, v<column_product_310>.4s
    mul v<column_product_301>.4s, v<sub_300>.4s, v<load_lo_274>.s[0]
    sqrdmulh v<column_quotient_302>.4s, v<sub_300>.4s, v<load_lo_274>.s[1]
    mls v<column_product_301>.4s, v<column_quotient_302>.4s, v28.4s
    sqrdmulh v<column_quotient_298>.4s, v<sub_296>.4s, v<load_lo_274>.s[1]
    mul v<column_product_297>.4s, v<sub_296>.4s, v<load_lo_274>.s[0]
    mls v<column_product_297>.4s, v<column_quotient_298>.4s, v28.4s
    sqrdmulh v<column_quotient_320>.4s, v<sub_318>.4s, v<load_lo_274>.s[3]
    mul v<column_product_319>.4s, v<sub_318>.4s, v<load_lo_274>.s[2]
    mls v<column_product_319>.4s, v<column_quotient_320>.4s, v28.4s
    mul v<column_product_315>.4s, v<sub_314>.4s, v<load_lo_274>.s[2]
    sqrdmulh v<column_quotient_316>.4s, v<sub_314>.4s, v<load_lo_274>.s[3]
    mls v<column_product_315>.4s, v<column_quotient_316>.4s, v28.4s
    stp q<add_295>, q<add_313>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
    stp q<add_299>, q<add_317>, [x5, #352] // @slothy:writes=[ntt_x5_352,ntt_x5_368]
    stp q<column_product_297>, q<column_product_315>, [x5, #224] // @slothy:writes=[ntt_x5_224,ntt_x5_240]
    stp q<column_product_301>, q<column_product_319>, [x5, #480] // @slothy:writes=[ntt_x5_480,ntt_x5_496]
    ldp q<load_lo_325>, q<load_hi_326>, [x12, #352] // @slothy:reads=[ntt_x12_352,ntt_x12_368]
    ldp q<load_lo_321>, q<load_hi_322>, [x12, #96] // @slothy:reads=[ntt_x12_96,ntt_x12_112]
    ldp q<load_lo_327>, q<load_hi_328>, [x12, #480] // @slothy:reads=[ntt_x12_480,ntt_x12_496]
    ldp q<load_lo_323>, q<load_hi_324>, [x12, #224] // @slothy:reads=[ntt_x12_224,ntt_x12_240]
    add v<add_334>.4s, v<load_lo_323>.4s, v<load_lo_327>.4s
    sub v<sub_335>.4s, v<load_lo_323>.4s, v<load_lo_327>.4s
    add v<add_347>.4s, v<load_hi_322>.4s, v<load_hi_326>.4s
    sub v<sub_348>.4s, v<load_hi_322>.4s, v<load_hi_326>.4s
    add v<add_329>.4s, v<load_lo_321>.4s, v<load_lo_325>.4s
    sub v<sub_330>.4s, v<load_lo_321>.4s, v<load_lo_325>.4s
    sub v<sub_353>.4s, v<load_hi_324>.4s, v<load_hi_328>.4s
    add v<add_352>.4s, v<load_hi_324>.4s, v<load_hi_328>.4s
    srshr v<reduce_quotient_356>.4s, v<add_352>.4s, #28
    mls v<add_352>.4s, v<reduce_quotient_356>.4s, v28.4s
    mul v<column_product_331>.4s, v<sub_330>.4s, v<load_hi_275>.s[0]
    sqrdmulh v<column_quotient_332>.4s, v<sub_330>.4s, v<load_hi_275>.s[1]
    mls v<column_product_331>.4s, v<column_quotient_332>.4s, v28.4s
    srshr v<reduce_quotient_338>.4s, v<add_334>.4s, #28
    mls v<add_334>.4s, v<reduce_quotient_338>.4s, v28.4s
    mul v<column_product_354>.4s, v<sub_353>.4s, v<input_276>.s[2]
    sqrdmulh v<column_quotient_355>.4s, v<sub_353>.4s, v<input_276>.s[3]
    mls v<column_product_354>.4s, v<column_quotient_355>.4s, v28.4s
    sqrdmulh v<column_quotient_350>.4s, v<sub_348>.4s, v<load_hi_275>.s[3]
    mul v<column_product_349>.4s, v<sub_348>.4s, v<load_hi_275>.s[2]
    mul v<column_product_336>.4s, v<sub_335>.4s, v<input_276>.s[0]
    sqrdmulh v<column_quotient_337>.4s, v<sub_335>.4s, v<input_276>.s[1]
    srshr v<reduce_quotient_333>.4s, v<add_329>.4s, #28
    mls v<add_329>.4s, v<reduce_quotient_333>.4s, v28.4s
    srshr v<reduce_quotient_351>.4s, v<add_347>.4s, #28
    mls v<add_347>.4s, v<reduce_quotient_351>.4s, v28.4s
    mls v<column_product_336>.4s, v<column_quotient_337>.4s, v28.4s
    mls v<column_product_349>.4s, v<column_quotient_350>.4s, v28.4s
    add v<add_343>.4s, v<column_product_331>.4s, v<column_product_336>.4s
    add v<add_339>.4s, v<add_329>.4s, v<add_334>.4s
    sub v<sub_362>.4s, v<column_product_349>.4s, v<column_product_354>.4s
    sub v<sub_340>.4s, v<add_329>.4s, v<add_334>.4s
    sub v<sub_344>.4s, v<column_product_331>.4s, v<column_product_336>.4s
    add v<add_357>.4s, v<add_347>.4s, v<add_352>.4s
    add v<add_361>.4s, v<column_product_349>.4s, v<column_product_354>.4s
    sub v<sub_358>.4s, v<add_347>.4s, v<add_352>.4s
    sqrdmulh v<column_quotient_346>.4s, v<sub_344>.4s, v<load_lo_274>.s[1]
    sqrdmulh v<column_quotient_360>.4s, v<sub_358>.4s, v<load_lo_274>.s[3]
    stp q<add_343>, q<add_361>, [x12, #352] // @slothy:writes=[ntt_x12_352,ntt_x12_368]
    sqrdmulh v<column_quotient_342>.4s, v<sub_340>.4s, v<load_lo_274>.s[1]
    mul v<column_product_341>.4s, v<sub_340>.4s, v<load_lo_274>.s[0]
    mul v<column_product_359>.4s, v<sub_358>.4s, v<load_lo_274>.s[2]
    mul v<column_product_345>.4s, v<sub_344>.4s, v<load_lo_274>.s[0]
    mul v<column_product_363>.4s, v<sub_362>.4s, v<load_lo_274>.s[2]
    sqrdmulh v<column_quotient_364>.4s, v<sub_362>.4s, v<load_lo_274>.s[3]
    stp q<add_339>, q<add_357>, [x12, #96] // @slothy:writes=[ntt_x12_96,ntt_x12_112]
    mls v<column_product_359>.4s, v<column_quotient_360>.4s, v28.4s
    mls v<column_product_341>.4s, v<column_quotient_342>.4s, v28.4s
    mls v<column_product_363>.4s, v<column_quotient_364>.4s, v28.4s
    mls v<column_product_345>.4s, v<column_quotient_346>.4s, v28.4s
    stp q<column_product_341>, q<column_product_359>, [x12, #224] // @slothy:writes=[ntt_x12_224,ntt_x12_240]
    stp q<column_product_345>, q<column_product_363>, [x12, #480] // @slothy:writes=[ntt_x12_480,ntt_x12_496]
slothy_zone8_end:
    add x5, x5, #512
    add x12, x12, #512
    subs x9, x9, #1
    b.ne .Lwntt_pair_dif_100_short
    ret
.Lwntt_spectral_radix8_0:

    // Fuse eight columns with both quartic product groups.
slothy_zone9_begin:
    ldp q<load_lo_27>, q<load_hi_28>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    ldp q<load_lo_25>, q<load_hi_26>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    add v<add_31>.4s, v<load_hi_26>.4s, v<load_hi_28>.4s
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    ldp q<load_lo_9>, q<load_hi_10>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_11>, q<load_hi_12>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    add v<add_13>.4s, v<load_lo_9>.4s, v<load_lo_11>.4s
    sub v<sub_14>.4s, v<load_lo_9>.4s, v<load_lo_11>.4s
    add v<add_15>.4s, v<load_hi_10>.4s, v<load_hi_12>.4s
    sub v<sub_16>.4s, v<load_hi_10>.4s, v<load_hi_12>.4s
    ldp q<load_lo_17>, q<load_hi_18>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_19>, q<load_hi_20>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    add v<add_21>.4s, v<load_lo_17>.4s, v<load_lo_19>.4s
    add v<add_23>.4s, v<load_hi_18>.4s, v<load_hi_20>.4s
    sub v<sub_24>.4s, v<load_hi_18>.4s, v<load_hi_20>.4s
    add v<add_29>.4s, v<load_lo_25>.4s, v<load_lo_27>.4s
    sub v<sub_30>.4s, v<load_lo_25>.4s, v<load_lo_27>.4s
    sub v<sub_32>.4s, v<load_hi_26>.4s, v<load_hi_28>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    add v<add_5>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_6>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_7>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_8>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    add v<add_33>.4s, v<add_5>.4s, v<add_21>.4s
    sub v<sub_34>.4s, v<add_5>.4s, v<add_21>.4s
    add v<add_35>.4s, v<add_7>.4s, v<add_23>.4s
    sub v<sub_36>.4s, v<add_7>.4s, v<add_23>.4s
    sub v<sub_22>.4s, v<load_lo_17>.4s, v<load_lo_19>.4s
    mul v<column_product_37>.4s, v<sub_36>.4s, v23.s[0]
    sqrdmulh v<column_quotient_38>.4s, v<sub_36>.4s, v23.s[1]
    mls v<column_product_37>.4s, v<column_quotient_38>.4s, v28.4s
    add v<add_39>.4s, v<add_33>.4s, v<add_35>.4s
    sub v<sub_40>.4s, v<add_33>.4s, v<add_35>.4s
    add v<add_41>.4s, v<sub_34>.4s, v<column_product_37>.4s
    sub v<sub_42>.4s, v<sub_34>.4s, v<column_product_37>.4s
    add v<add_43>.4s, v<add_13>.4s, v<add_29>.4s
    sub v<sub_44>.4s, v<add_13>.4s, v<add_29>.4s
    add v<add_45>.4s, v<add_15>.4s, v<add_31>.4s
    add v<add_49>.4s, v<add_43>.4s, v<add_45>.4s
    ldp q<load_lo_53>, q<load_hi_54>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    sqrdmulh v<column_quotient_56>.4s, v<add_49>.4s, v<load_lo_53>.s[1]
    mul v<column_product_55>.4s, v<add_49>.4s, v<load_lo_53>.s[0]
    mls v<column_product_55>.4s, v<column_quotient_56>.4s, v28.4s
    sub v<sub_46>.4s, v<add_15>.4s, v<add_31>.4s
    mul v<column_product_47>.4s, v<sub_46>.4s, v23.s[0]
    sqrdmulh v<column_quotient_48>.4s, v<sub_46>.4s, v23.s[1]
    mls v<column_product_47>.4s, v<column_quotient_48>.4s, v28.4s
    add v<add_51>.4s, v<sub_44>.4s, v<column_product_47>.4s
    sub v<sub_50>.4s, v<add_43>.4s, v<add_45>.4s
    sub v<sub_52>.4s, v<sub_44>.4s, v<column_product_47>.4s
    ext v<quartic_wrapped_59>.16b, v<column_product_55>.16b, v<add_49>.16b, #12
    smull2 v<quartic_accumulator_58>.2d, v<add_49>.4s, v<add_39>.s[0]
    smull v<quartic_accumulator_57>.2d, v<add_49>.2s, v<add_39>.s[0]
    smlal v<quartic_accumulator_57>.2d, v<quartic_wrapped_59>.2s, v<add_39>.s[1]
    smlal2 v<quartic_accumulator_58>.2d, v<quartic_wrapped_59>.4s, v<add_39>.s[1]
    ext v<quartic_wrapped_60>.16b, v<column_product_55>.16b, v<add_49>.16b, #8
    ext v<quartic_wrapped_61>.16b, v<column_product_55>.16b, v<add_49>.16b, #4
    smlal2 v<quartic_accumulator_58>.2d, v<quartic_wrapped_60>.4s, v<add_39>.s[2]
    smlal v<quartic_accumulator_57>.2d, v<quartic_wrapped_60>.2s, v<add_39>.s[2]
    smlal v<quartic_accumulator_57>.2d, v<quartic_wrapped_61>.2s, v<add_39>.s[3]
    smlal2 v<quartic_accumulator_58>.2d, v<quartic_wrapped_61>.4s, v<add_39>.s[3]
    uzp1 v<uzp1_62>.4s, v<quartic_accumulator_57>.4s, v<quartic_accumulator_58>.4s
    sqrdmulh v<column_quotient_67>.4s, v<sub_50>.4s, v<load_lo_53>.s[3]
    mul v<mul_63>.4s, v<uzp1_62>.4s, v29.4s
    smlsl v<quartic_accumulator_57>.2d, v<mul_63>.2s, v28.2s
    smlsl2 v<quartic_accumulator_58>.2d, v<mul_63>.4s, v28.4s
    uzp2 v<uzp2_64>.4s, v<quartic_accumulator_57>.4s, v<quartic_accumulator_58>.4s
    srshr v<reduce_quotient_65>.4s, v<uzp2_64>.4s, #28
    mls v<uzp2_64>.4s, v<reduce_quotient_65>.4s, v28.4s
    mul v<column_product_66>.4s, v<sub_50>.4s, v<load_lo_53>.s[2]
    mls v<column_product_66>.4s, v<column_quotient_67>.4s, v28.4s
    ext v<quartic_wrapped_70>.16b, v<column_product_66>.16b, v<sub_50>.16b, #12
    smull v<quartic_accumulator_68>.2d, v<sub_50>.2s, v<sub_40>.s[0]
    smull2 v<quartic_accumulator_69>.2d, v<sub_50>.4s, v<sub_40>.s[0]
    mul v<column_product_129>.4s, v<sub_16>.4s, v25.s[2]
    sqrdmulh v<column_quotient_130>.4s, v<sub_16>.4s, v25.s[3]
    mls v<column_product_129>.4s, v<column_quotient_130>.4s, v28.4s
    smlal2 v<quartic_accumulator_69>.2d, v<quartic_wrapped_70>.4s, v<sub_40>.s[1]
    smlal v<quartic_accumulator_68>.2d, v<quartic_wrapped_70>.2s, v<sub_40>.s[1]
    ext v<quartic_wrapped_71>.16b, v<column_product_66>.16b, v<sub_50>.16b, #8
    smlal2 v<quartic_accumulator_69>.2d, v<quartic_wrapped_71>.4s, v<sub_40>.s[2]
    ext v<quartic_wrapped_72>.16b, v<column_product_66>.16b, v<sub_50>.16b, #4
    smlal v<quartic_accumulator_68>.2d, v<quartic_wrapped_71>.2s, v<sub_40>.s[2]
    smlal2 v<quartic_accumulator_69>.2d, v<quartic_wrapped_72>.4s, v<sub_40>.s[3]
    smlal v<quartic_accumulator_68>.2d, v<quartic_wrapped_72>.2s, v<sub_40>.s[3]
    uzp1 v<uzp1_73>.4s, v<quartic_accumulator_68>.4s, v<quartic_accumulator_69>.4s
    mul v<mul_74>.4s, v<uzp1_73>.4s, v29.4s
    smlsl2 v<quartic_accumulator_69>.2d, v<mul_74>.4s, v28.4s
    smlsl v<quartic_accumulator_68>.2d, v<mul_74>.2s, v28.2s
    uzp2 v<uzp2_75>.4s, v<quartic_accumulator_68>.4s, v<quartic_accumulator_69>.4s
    srshr v<reduce_quotient_76>.4s, v<uzp2_75>.4s, #28
    mls v<uzp2_75>.4s, v<reduce_quotient_76>.4s, v28.4s
    mul v<column_product_77>.4s, v<add_51>.4s, v<load_hi_54>.s[0]
    sqrdmulh v<column_quotient_78>.4s, v<add_51>.4s, v<load_hi_54>.s[1]
    mls v<column_product_77>.4s, v<column_quotient_78>.4s, v28.4s
    smull v<quartic_accumulator_79>.2d, v<add_51>.2s, v<add_41>.s[0]
    ext v<quartic_wrapped_81>.16b, v<column_product_77>.16b, v<add_51>.16b, #12
    smull2 v<quartic_accumulator_80>.2d, v<add_51>.4s, v<add_41>.s[0]
    smlal v<quartic_accumulator_79>.2d, v<quartic_wrapped_81>.2s, v<add_41>.s[1]
    smlal2 v<quartic_accumulator_80>.2d, v<quartic_wrapped_81>.4s, v<add_41>.s[1]
    ext v<quartic_wrapped_82>.16b, v<column_product_77>.16b, v<add_51>.16b, #8
    smlal v<quartic_accumulator_79>.2d, v<quartic_wrapped_82>.2s, v<add_41>.s[2]
    ext v<quartic_wrapped_83>.16b, v<column_product_77>.16b, v<add_51>.16b, #4
    smlal v<quartic_accumulator_79>.2d, v<quartic_wrapped_83>.2s, v<add_41>.s[3]
    mul v<column_product_87>.4s, v<sub_52>.4s, v<load_hi_54>.s[2]
    sqrdmulh v<column_quotient_88>.4s, v<sub_52>.4s, v<load_hi_54>.s[3]
    mls v<column_product_87>.4s, v<column_quotient_88>.4s, v28.4s
    smull v<quartic_accumulator_89>.2d, v<sub_52>.2s, v<sub_42>.s[0]
    smull2 v<quartic_accumulator_90>.2d, v<sub_52>.4s, v<sub_42>.s[0]
    ext v<quartic_wrapped_91>.16b, v<column_product_87>.16b, v<sub_52>.16b, #12
    smlal v<quartic_accumulator_89>.2d, v<quartic_wrapped_91>.2s, v<sub_42>.s[1]
    smlal2 v<quartic_accumulator_90>.2d, v<quartic_wrapped_91>.4s, v<sub_42>.s[1]
    ext v<quartic_wrapped_92>.16b, v<column_product_87>.16b, v<sub_52>.16b, #8
    ext v<quartic_wrapped_93>.16b, v<column_product_87>.16b, v<sub_52>.16b, #4
    smlal2 v<quartic_accumulator_90>.2d, v<quartic_wrapped_92>.4s, v<sub_42>.s[2]
    smlal v<quartic_accumulator_89>.2d, v<quartic_wrapped_92>.2s, v<sub_42>.s[2]
    sub v<sub_98>.4s, v<uzp2_64>.4s, v<uzp2_75>.4s
    mul v<column_product_127>.4s, v<sub_32>.4s, v23.s[2]
    sqrdmulh v<column_quotient_128>.4s, v<sub_32>.4s, v23.s[3]
    mls v<column_product_127>.4s, v<column_quotient_128>.4s, v28.4s
    add v<add_132>.4s, v<column_product_129>.4s, v<column_product_127>.4s
    sqrdmulh v<column_quotient_134>.4s, v<add_132>.4s, v25.s[1]
    smlal v<quartic_accumulator_89>.2d, v<quartic_wrapped_93>.2s, v<sub_42>.s[3]
    add v<add_97>.4s, v<uzp2_64>.4s, v<uzp2_75>.4s
    srshr v<reduce_quotient_107>.4s, v<sub_6>.4s, #28
    mls v<sub_6>.4s, v<reduce_quotient_107>.4s, v28.4s
    mul v<column_product_108>.4s, v<sub_22>.4s, v23.s[0]
    sqrdmulh v<column_quotient_109>.4s, v<sub_22>.4s, v23.s[1]
    smlal2 v<quartic_accumulator_80>.2d, v<quartic_wrapped_82>.4s, v<add_41>.s[2]
    mul v<column_product_110>.4s, v<sub_24>.4s, v23.s[2]
    mls v<column_product_108>.4s, v<column_quotient_109>.4s, v28.4s
    sqrdmulh v<column_quotient_111>.4s, v<sub_24>.4s, v23.s[3]
    mls v<column_product_110>.4s, v<column_quotient_111>.4s, v28.4s
    mul v<column_product_112>.4s, v<sub_8>.4s, v25.s[2]
    sqrdmulh v<column_quotient_113>.4s, v<sub_8>.4s, v25.s[3]
    mls v<column_product_112>.4s, v<column_quotient_113>.4s, v28.4s
    add v<add_115>.4s, v<column_product_112>.4s, v<column_product_110>.4s
    mul v<column_product_116>.4s, v<add_115>.4s, v25.s[0]
    smlal2 v<quartic_accumulator_80>.2d, v<quartic_wrapped_83>.4s, v<add_41>.s[3]
    uzp1 v<uzp1_84>.4s, v<quartic_accumulator_79>.4s, v<quartic_accumulator_80>.4s
    mul v<mul_85>.4s, v<uzp1_84>.4s, v29.4s
    smlsl2 v<quartic_accumulator_80>.2d, v<mul_85>.4s, v28.4s
    smlsl v<quartic_accumulator_79>.2d, v<mul_85>.2s, v28.2s
    uzp2 v<uzp2_86>.4s, v<quartic_accumulator_79>.4s, v<quartic_accumulator_80>.4s
    sqrdmulh v<column_quotient_117>.4s, v<add_115>.4s, v25.s[1]
    sub v<sub_114>.4s, v<column_product_110>.4s, v<column_product_112>.4s
    mls v<column_product_116>.4s, v<column_quotient_117>.4s, v28.4s
    mul v<column_product_133>.4s, v<add_132>.4s, v25.s[0]
    add v<add_118>.4s, v<sub_6>.4s, v<column_product_108>.4s
    sub v<sub_119>.4s, v<sub_6>.4s, v<column_product_108>.4s
    add v<add_120>.4s, v<add_118>.4s, v<sub_114>.4s
    sub v<sub_121>.4s, v<add_118>.4s, v<sub_114>.4s
    add v<add_122>.4s, v<sub_119>.4s, v<column_product_116>.4s
    sub v<sub_123>.4s, v<sub_119>.4s, v<column_product_116>.4s
    srshr v<reduce_quotient_124>.4s, v<sub_14>.4s, #28
    mls v<sub_14>.4s, v<reduce_quotient_124>.4s, v28.4s
    mul v<column_product_125>.4s, v<sub_30>.4s, v23.s[0]
    sqrdmulh v<column_quotient_126>.4s, v<sub_30>.4s, v23.s[1]
    mls v<column_product_125>.4s, v<column_quotient_126>.4s, v28.4s
    sub v<sub_131>.4s, v<column_product_127>.4s, v<column_product_129>.4s
    mls v<column_product_133>.4s, v<column_quotient_134>.4s, v28.4s
    sub v<sub_136>.4s, v<sub_14>.4s, v<column_product_125>.4s
    add v<add_135>.4s, v<sub_14>.4s, v<column_product_125>.4s
    add v<add_137>.4s, v<add_135>.4s, v<sub_131>.4s
    sub v<sub_138>.4s, v<add_135>.4s, v<sub_131>.4s
    add v<add_139>.4s, v<sub_136>.4s, v<column_product_133>.4s
    sub v<sub_140>.4s, v<sub_136>.4s, v<column_product_133>.4s
    ldp q<load_lo_141>, q<load_hi_142>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    sqrdmulh v<column_quotient_144>.4s, v<add_137>.4s, v<load_lo_141>.s[1]
    smlal2 v<quartic_accumulator_90>.2d, v<quartic_wrapped_93>.4s, v<sub_42>.s[3]
    uzp1 v<uzp1_94>.4s, v<quartic_accumulator_89>.4s, v<quartic_accumulator_90>.4s
    mul v<mul_95>.4s, v<uzp1_94>.4s, v29.4s
    smlsl2 v<quartic_accumulator_90>.2d, v<mul_95>.4s, v28.4s
    smlsl v<quartic_accumulator_89>.2d, v<mul_95>.2s, v28.2s
    uzp2 v<uzp2_96>.4s, v<quartic_accumulator_89>.4s, v<quartic_accumulator_90>.4s
    sub v<sub_100>.4s, v<uzp2_86>.4s, v<uzp2_96>.4s
    mul v<column_product_103>.4s, v<sub_100>.4s, v25.s[0]
    sqrdmulh v<column_quotient_104>.4s, v<sub_100>.4s, v25.s[1]
    mls v<column_product_103>.4s, v<column_quotient_104>.4s, v28.4s
    add v<add_105>.4s, v<sub_98>.4s, v<column_product_103>.4s
    sub v<sub_106>.4s, v<sub_98>.4s, v<column_product_103>.4s
    add v<add_99>.4s, v<uzp2_86>.4s, v<uzp2_96>.4s
    add v<add_101>.4s, v<add_97>.4s, v<add_99>.4s
    sub v<sub_102>.4s, v<add_97>.4s, v<add_99>.4s
    mul v<column_product_143>.4s, v<add_137>.4s, v<load_lo_141>.s[0]
    smull2 v<quartic_accumulator_146>.2d, v<add_137>.4s, v<add_120>.s[0]
    smull v<quartic_accumulator_145>.2d, v<add_137>.2s, v<add_120>.s[0]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    ext v<quartic_wrapped_147>.16b, v<column_product_143>.16b, v<add_137>.16b, #12
    smlal v<quartic_accumulator_145>.2d, v<quartic_wrapped_147>.2s, v<add_120>.s[1]
    smlal2 v<quartic_accumulator_146>.2d, v<quartic_wrapped_147>.4s, v<add_120>.s[1]
    ext v<quartic_wrapped_148>.16b, v<column_product_143>.16b, v<add_137>.16b, #8
    smlal v<quartic_accumulator_145>.2d, v<quartic_wrapped_148>.2s, v<add_120>.s[2]
    smlal2 v<quartic_accumulator_146>.2d, v<quartic_wrapped_148>.4s, v<add_120>.s[2]
    ext v<quartic_wrapped_149>.16b, v<column_product_143>.16b, v<add_137>.16b, #4
    smlal2 v<quartic_accumulator_146>.2d, v<quartic_wrapped_149>.4s, v<add_120>.s[3]
    smlal v<quartic_accumulator_145>.2d, v<quartic_wrapped_149>.2s, v<add_120>.s[3]
    mul v<column_product_153>.4s, v<sub_138>.4s, v<load_lo_141>.s[2]
    sqrdmulh v<column_quotient_154>.4s, v<sub_138>.4s, v<load_lo_141>.s[3]
    mls v<column_product_153>.4s, v<column_quotient_154>.4s, v28.4s
    ext v<quartic_wrapped_159>.16b, v<column_product_153>.16b, v<sub_138>.16b, #4
    uzp1 v<uzp1_150>.4s, v<quartic_accumulator_145>.4s, v<quartic_accumulator_146>.4s
    mul v<mul_151>.4s, v<uzp1_150>.4s, v29.4s
    smlsl v<quartic_accumulator_145>.2d, v<mul_151>.2s, v28.2s
    smlsl2 v<quartic_accumulator_146>.2d, v<mul_151>.4s, v28.4s
    uzp2 v<uzp2_152>.4s, v<quartic_accumulator_145>.4s, v<quartic_accumulator_146>.4s
    smull2 v<quartic_accumulator_156>.2d, v<sub_138>.4s, v<sub_121>.s[0]
    smull v<quartic_accumulator_155>.2d, v<sub_138>.2s, v<sub_121>.s[0]
    ext v<quartic_wrapped_157>.16b, v<column_product_153>.16b, v<sub_138>.16b, #12
    smlal v<quartic_accumulator_155>.2d, v<quartic_wrapped_157>.2s, v<sub_121>.s[1]
    smlal2 v<quartic_accumulator_156>.2d, v<quartic_wrapped_157>.4s, v<sub_121>.s[1]
    ext v<quartic_wrapped_158>.16b, v<column_product_153>.16b, v<sub_138>.16b, #8
    smlal2 v<quartic_accumulator_156>.2d, v<quartic_wrapped_158>.4s, v<sub_121>.s[2]
    sqrdmulh v<column_quotient_164>.4s, v<add_139>.4s, v<load_hi_142>.s[1]
    mul v<column_product_163>.4s, v<add_139>.4s, v<load_hi_142>.s[0]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    smull2 v<quartic_accumulator_166>.2d, v<add_139>.4s, v<add_122>.s[0]
    ext v<quartic_wrapped_167>.16b, v<column_product_163>.16b, v<add_139>.16b, #12
    smull v<quartic_accumulator_165>.2d, v<add_139>.2s, v<add_122>.s[0]
    smlal v<quartic_accumulator_165>.2d, v<quartic_wrapped_167>.2s, v<add_122>.s[1]
    smlal2 v<quartic_accumulator_166>.2d, v<quartic_wrapped_167>.4s, v<add_122>.s[1]
    ext v<quartic_wrapped_168>.16b, v<column_product_163>.16b, v<add_139>.16b, #8
    smlal v<quartic_accumulator_165>.2d, v<quartic_wrapped_168>.2s, v<add_122>.s[2]
    ext v<quartic_wrapped_169>.16b, v<column_product_163>.16b, v<add_139>.16b, #4
    smlal2 v<quartic_accumulator_166>.2d, v<quartic_wrapped_168>.4s, v<add_122>.s[2]
    smlal v<quartic_accumulator_165>.2d, v<quartic_wrapped_169>.2s, v<add_122>.s[3]
    smlal2 v<quartic_accumulator_166>.2d, v<quartic_wrapped_169>.4s, v<add_122>.s[3]
    uzp1 v<uzp1_170>.4s, v<quartic_accumulator_165>.4s, v<quartic_accumulator_166>.4s
    smlal2 v<quartic_accumulator_156>.2d, v<quartic_wrapped_159>.4s, v<sub_121>.s[3]
    mul v<mul_171>.4s, v<uzp1_170>.4s, v29.4s
    smlsl2 v<quartic_accumulator_166>.2d, v<mul_171>.4s, v28.4s
    smlsl v<quartic_accumulator_165>.2d, v<mul_171>.2s, v28.2s
    smlal v<quartic_accumulator_155>.2d, v<quartic_wrapped_158>.2s, v<sub_121>.s[2]
    smlal v<quartic_accumulator_155>.2d, v<quartic_wrapped_159>.2s, v<sub_121>.s[3]
    uzp1 v<uzp1_160>.4s, v<quartic_accumulator_155>.4s, v<quartic_accumulator_156>.4s
    mul v<mul_161>.4s, v<uzp1_160>.4s, v29.4s
    smlsl2 v<quartic_accumulator_156>.2d, v<mul_161>.4s, v28.4s
    smlsl v<quartic_accumulator_155>.2d, v<mul_161>.2s, v28.2s
    uzp2 v<uzp2_162>.4s, v<quartic_accumulator_155>.4s, v<quartic_accumulator_156>.4s
    uzp2 v<uzp2_172>.4s, v<quartic_accumulator_165>.4s, v<quartic_accumulator_166>.4s
    mul v<column_product_173>.4s, v<sub_140>.4s, v<load_hi_142>.s[2]
    smull v<quartic_accumulator_175>.2d, v<sub_140>.2s, v<sub_123>.s[0]
    sqrdmulh v<column_quotient_174>.4s, v<sub_140>.4s, v<load_hi_142>.s[3]
    smull2 v<quartic_accumulator_176>.2d, v<sub_140>.4s, v<sub_123>.s[0]
    mls v<column_product_173>.4s, v<column_quotient_174>.4s, v28.4s
    ext v<quartic_wrapped_177>.16b, v<column_product_173>.16b, v<sub_140>.16b, #12
    smlal2 v<quartic_accumulator_176>.2d, v<quartic_wrapped_177>.4s, v<sub_123>.s[1]
    smlal v<quartic_accumulator_175>.2d, v<quartic_wrapped_177>.2s, v<sub_123>.s[1]
    ext v<quartic_wrapped_178>.16b, v<column_product_173>.16b, v<sub_140>.16b, #8
    smlal v<quartic_accumulator_175>.2d, v<quartic_wrapped_178>.2s, v<sub_123>.s[2]
    ext v<quartic_wrapped_179>.16b, v<column_product_173>.16b, v<sub_140>.16b, #4
    smlal2 v<quartic_accumulator_176>.2d, v<quartic_wrapped_178>.4s, v<sub_123>.s[2]
    smlal2 v<quartic_accumulator_176>.2d, v<quartic_wrapped_179>.4s, v<sub_123>.s[3]
    smlal v<quartic_accumulator_175>.2d, v<quartic_wrapped_179>.2s, v<sub_123>.s[3]
    uzp1 v<uzp1_180>.4s, v<quartic_accumulator_175>.4s, v<quartic_accumulator_176>.4s
    add v<add_183>.4s, v<uzp2_152>.4s, v<uzp2_162>.4s
    sub v<sub_184>.4s, v<uzp2_152>.4s, v<uzp2_162>.4s
    mul v<mul_181>.4s, v<uzp1_180>.4s, v29.4s
    smlsl2 v<quartic_accumulator_176>.2d, v<mul_181>.4s, v28.4s
    smlsl v<quartic_accumulator_175>.2d, v<mul_181>.2s, v28.2s
    uzp2 v<uzp2_182>.4s, v<quartic_accumulator_175>.4s, v<quartic_accumulator_176>.4s
    add v<add_185>.4s, v<uzp2_172>.4s, v<uzp2_182>.4s
    sub v<sub_186>.4s, v<uzp2_172>.4s, v<uzp2_182>.4s
    add v<add_187>.4s, v<add_183>.4s, v<add_185>.4s
    sqrdmulh v<column_quotient_190>.4s, v<sub_186>.4s, v25.s[1]
    mul v<column_product_189>.4s, v<sub_186>.4s, v25.s[0]
    mls v<column_product_189>.4s, v<column_quotient_190>.4s, v28.4s
    sub v<sub_192>.4s, v<sub_184>.4s, v<column_product_189>.4s
    mul v<column_product_204>.4s, v<sub_192>.4s, v25.s[2]
    sqrdmulh v<column_quotient_205>.4s, v<sub_192>.4s, v25.s[3]
    sub v<sub_188>.4s, v<add_183>.4s, v<add_185>.4s
    mls v<column_product_204>.4s, v<column_quotient_205>.4s, v28.4s
    add v<add_191>.4s, v<sub_184>.4s, v<column_product_189>.4s
    srshr v<reduce_quotient_193>.4s, v<add_187>.4s, #28
    mul v<column_product_200>.4s, v<sub_188>.4s, v25.s[0]
    sqrdmulh v<column_quotient_201>.4s, v<sub_188>.4s, v25.s[1]
    mls v<column_product_200>.4s, v<column_quotient_201>.4s, v28.4s
    add v<add_202>.4s, v<sub_102>.4s, v<column_product_200>.4s
    mls v<add_187>.4s, v<reduce_quotient_193>.4s, v28.4s
    add v<add_194>.4s, v<add_101>.4s, v<add_187>.4s
    sub v<sub_195>.4s, v<add_101>.4s, v<add_187>.4s
    mul v<column_product_196>.4s, v<add_191>.4s, v24.s[2]
    sqrdmulh v<column_quotient_197>.4s, v<add_191>.4s, v24.s[3]
    mls v<column_product_196>.4s, v<column_quotient_197>.4s, v28.4s
    add v<add_198>.4s, v<add_105>.4s, v<column_product_196>.4s
    stp q<add_194>, q<add_198>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_199>.4s, v<add_105>.4s, v<column_product_196>.4s
    stp q<sub_195>, q<sub_199>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    sub v<sub_203>.4s, v<sub_102>.4s, v<column_product_200>.4s
    add v<add_206>.4s, v<sub_106>.4s, v<column_product_204>.4s
    stp q<add_202>, q<add_206>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    sub v<sub_207>.4s, v<sub_106>.4s, v<column_product_204>.4s
    stp q<sub_203>, q<sub_207>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
slothy_zone9_end:
    add x5, x5, #128
    add x8, x8, #128
    add x12, x12, #64
    subs x9, x9, #1
    b.ne .Lwntt_spectral_radix8_0
    ret
.Lwntt_spectral_radix8_1:

    // Fuse eight columns with both quartic product groups.
slothy_zone10_begin:
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #32] // @slothy:reads=[ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_23>, q<load_hi_24>, [x5, #96] // @slothy:reads=[ntt_x5_96,ntt_x5_112]
    add v<add_25>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    ldp q<load_lo_1>, q<load_hi_2>, [x5, #0] // @slothy:reads=[ntt_x5_0,ntt_x5_16]
    ldp q<load_lo_3>, q<load_hi_4>, [x5, #64] // @slothy:reads=[ntt_x5_64,ntt_x5_80]
    add v<add_5>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    srshr v<reduce_quotient_6>.4s, v<add_5>.4s, #28
    sub v<sub_7>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    ldp q<load_lo_11>, q<load_hi_12>, [x8, #0] // @slothy:reads=[ntt_x8_0,ntt_x8_16]
    ldp q<load_lo_13>, q<load_hi_14>, [x8, #64] // @slothy:reads=[ntt_x8_64,ntt_x8_80]
    add v<add_18>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    srshr v<reduce_quotient_19>.4s, v<add_18>.4s, #28
    add v<add_8>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    srshr v<reduce_quotient_9>.4s, v<add_8>.4s, #28
    mls v<add_8>.4s, v<reduce_quotient_9>.4s, v28.4s
    sub v<sub_10>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    add v<add_15>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    sub v<sub_17>.4s, v<load_lo_11>.4s, v<load_lo_13>.4s
    srshr v<reduce_quotient_16>.4s, v<add_15>.4s, #28
    sub v<sub_20>.4s, v<load_hi_12>.4s, v<load_hi_14>.4s
    mls v<add_18>.4s, v<reduce_quotient_19>.4s, v28.4s
    sub v<sub_27>.4s, v<load_lo_21>.4s, v<load_lo_23>.4s
    srshr v<reduce_quotient_26>.4s, v<add_25>.4s, #28
    add v<add_28>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    mls v<add_15>.4s, v<reduce_quotient_16>.4s, v28.4s
    mls v<add_25>.4s, v<reduce_quotient_26>.4s, v28.4s
    srshr v<reduce_quotient_29>.4s, v<add_28>.4s, #28
    mls v<add_5>.4s, v<reduce_quotient_6>.4s, v28.4s
    mls v<add_28>.4s, v<reduce_quotient_29>.4s, v28.4s
    sub v<sub_30>.4s, v<load_hi_22>.4s, v<load_hi_24>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x8, #32] // @slothy:reads=[ntt_x8_32,ntt_x8_48]
    ldp q<load_lo_33>, q<load_hi_34>, [x8, #96] // @slothy:reads=[ntt_x8_96,ntt_x8_112]
    add v<add_35>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    sub v<sub_37>.4s, v<load_lo_31>.4s, v<load_lo_33>.4s
    add v<add_38>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    sub v<sub_40>.4s, v<load_hi_32>.4s, v<load_hi_34>.4s
    add v<add_41>.4s, v<add_5>.4s, v<add_25>.4s
    sub v<sub_44>.4s, v<add_8>.4s, v<add_28>.4s
    sqrdmulh v<column_quotient_46>.4s, v<sub_44>.4s, v23.s[1]
    sub v<sub_42>.4s, v<add_5>.4s, v<add_25>.4s
    add v<add_43>.4s, v<add_8>.4s, v<add_28>.4s
    sub v<sub_48>.4s, v<add_41>.4s, v<add_43>.4s
    mul v<column_product_45>.4s, v<sub_44>.4s, v23.s[0]
    add v<add_47>.4s, v<add_41>.4s, v<add_43>.4s
    srshr v<reduce_quotient_36>.4s, v<add_35>.4s, #28
    mls v<add_35>.4s, v<reduce_quotient_36>.4s, v28.4s
    add v<add_51>.4s, v<add_15>.4s, v<add_35>.4s
    srshr v<reduce_quotient_39>.4s, v<add_38>.4s, #28
    mls v<add_38>.4s, v<reduce_quotient_39>.4s, v28.4s
    sub v<sub_52>.4s, v<add_15>.4s, v<add_35>.4s
    mls v<column_product_45>.4s, v<column_quotient_46>.4s, v28.4s
    add v<add_53>.4s, v<add_18>.4s, v<add_38>.4s
    sub v<sub_54>.4s, v<add_18>.4s, v<add_38>.4s
    add v<add_49>.4s, v<sub_42>.4s, v<column_product_45>.4s
    sub v<sub_50>.4s, v<sub_42>.4s, v<column_product_45>.4s
    mul v<column_product_55>.4s, v<sub_54>.4s, v23.s[0]
    sqrdmulh v<column_quotient_56>.4s, v<sub_54>.4s, v23.s[1]
    mls v<column_product_55>.4s, v<column_quotient_56>.4s, v28.4s
    add v<add_57>.4s, v<add_51>.4s, v<add_53>.4s
    sub v<sub_58>.4s, v<add_51>.4s, v<add_53>.4s
    add v<add_59>.4s, v<sub_52>.4s, v<column_product_55>.4s
    sub v<sub_60>.4s, v<sub_52>.4s, v<column_product_55>.4s
    ldp q<load_lo_61>, q<load_hi_62>, [x12, #0] // @slothy:reads=[ntt_x12_0,ntt_x12_16]
    mul v<column_product_63>.4s, v<add_57>.4s, v<load_lo_61>.s[0]
    sqrdmulh v<column_quotient_64>.4s, v<add_57>.4s, v<load_lo_61>.s[1]
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    smull v<quartic_accumulator_65>.2d, v<add_57>.2s, v<add_47>.s[0]
    ext v<quartic_wrapped_67>.16b, v<column_product_63>.16b, v<add_57>.16b, #12
    smlal v<quartic_accumulator_65>.2d, v<quartic_wrapped_67>.2s, v<add_47>.s[1]
    smull2 v<quartic_accumulator_66>.2d, v<add_57>.4s, v<add_47>.s[0]
    smlal2 v<quartic_accumulator_66>.2d, v<quartic_wrapped_67>.4s, v<add_47>.s[1]
    ext v<quartic_wrapped_68>.16b, v<column_product_63>.16b, v<add_57>.16b, #8
    smlal2 v<quartic_accumulator_66>.2d, v<quartic_wrapped_68>.4s, v<add_47>.s[2]
    smlal v<quartic_accumulator_65>.2d, v<quartic_wrapped_68>.2s, v<add_47>.s[2]
    ext v<quartic_wrapped_69>.16b, v<column_product_63>.16b, v<add_57>.16b, #4
    smlal2 v<quartic_accumulator_66>.2d, v<quartic_wrapped_69>.4s, v<add_47>.s[3]
    smlal v<quartic_accumulator_65>.2d, v<quartic_wrapped_69>.2s, v<add_47>.s[3]
    uzp1 v<uzp1_70>.4s, v<quartic_accumulator_65>.4s, v<quartic_accumulator_66>.4s
    mul v<mul_71>.4s, v<uzp1_70>.4s, v29.4s
    smlsl2 v<quartic_accumulator_66>.2d, v<mul_71>.4s, v28.4s
    smlsl v<quartic_accumulator_65>.2d, v<mul_71>.2s, v28.2s
    mul v<column_product_73>.4s, v<sub_58>.4s, v<load_lo_61>.s[2]
    uzp2 v<uzp2_72>.4s, v<quartic_accumulator_65>.4s, v<quartic_accumulator_66>.4s
    sqrdmulh v<column_quotient_74>.4s, v<sub_58>.4s, v<load_lo_61>.s[3]
    mls v<column_product_73>.4s, v<column_quotient_74>.4s, v28.4s
    smull v<quartic_accumulator_75>.2d, v<sub_58>.2s, v<sub_48>.s[0]
    smull2 v<quartic_accumulator_76>.2d, v<sub_58>.4s, v<sub_48>.s[0]
    ext v<quartic_wrapped_77>.16b, v<column_product_73>.16b, v<sub_58>.16b, #12
    smlal2 v<quartic_accumulator_76>.2d, v<quartic_wrapped_77>.4s, v<sub_48>.s[1]
    smlal v<quartic_accumulator_75>.2d, v<quartic_wrapped_77>.2s, v<sub_48>.s[1]
    ext v<quartic_wrapped_78>.16b, v<column_product_73>.16b, v<sub_58>.16b, #8
    smlal2 v<quartic_accumulator_76>.2d, v<quartic_wrapped_78>.4s, v<sub_48>.s[2]
    smlal v<quartic_accumulator_75>.2d, v<quartic_wrapped_78>.2s, v<sub_48>.s[2]
    ext v<quartic_wrapped_79>.16b, v<column_product_73>.16b, v<sub_58>.16b, #4
    smlal2 v<quartic_accumulator_76>.2d, v<quartic_wrapped_79>.4s, v<sub_48>.s[3]
    smlal v<quartic_accumulator_75>.2d, v<quartic_wrapped_79>.2s, v<sub_48>.s[3]
    uzp1 v<uzp1_80>.4s, v<quartic_accumulator_75>.4s, v<quartic_accumulator_76>.4s
    mul v<mul_81>.4s, v<uzp1_80>.4s, v29.4s
    smlsl v<quartic_accumulator_75>.2d, v<mul_81>.2s, v28.2s
    smlsl2 v<quartic_accumulator_76>.2d, v<mul_81>.4s, v28.4s
    uzp2 v<uzp2_82>.4s, v<quartic_accumulator_75>.4s, v<quartic_accumulator_76>.4s
    sqrdmulh v<column_quotient_84>.4s, v<add_59>.4s, v<load_hi_62>.s[1]
    smull v<quartic_accumulator_85>.2d, v<add_59>.2s, v<add_49>.s[0]
    smull2 v<quartic_accumulator_86>.2d, v<add_59>.4s, v<add_49>.s[0]
    mul v<column_product_83>.4s, v<add_59>.4s, v<load_hi_62>.s[0]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    ext v<quartic_wrapped_87>.16b, v<column_product_83>.16b, v<add_59>.16b, #12
    smlal2 v<quartic_accumulator_86>.2d, v<quartic_wrapped_87>.4s, v<add_49>.s[1]
    smlal v<quartic_accumulator_85>.2d, v<quartic_wrapped_87>.2s, v<add_49>.s[1]
    ext v<quartic_wrapped_88>.16b, v<column_product_83>.16b, v<add_59>.16b, #8
    smlal v<quartic_accumulator_85>.2d, v<quartic_wrapped_88>.2s, v<add_49>.s[2]
    smlal2 v<quartic_accumulator_86>.2d, v<quartic_wrapped_88>.4s, v<add_49>.s[2]
    ext v<quartic_wrapped_89>.16b, v<column_product_83>.16b, v<add_59>.16b, #4
    smlal2 v<quartic_accumulator_86>.2d, v<quartic_wrapped_89>.4s, v<add_49>.s[3]
    smlal v<quartic_accumulator_85>.2d, v<quartic_wrapped_89>.2s, v<add_49>.s[3]
    mul v<column_product_93>.4s, v<sub_60>.4s, v<load_hi_62>.s[2]
    mul v<column_product_116>.4s, v<sub_30>.4s, v23.s[2]
    sqrdmulh v<column_quotient_117>.4s, v<sub_30>.4s, v23.s[3]
    mls v<column_product_116>.4s, v<column_quotient_117>.4s, v28.4s
    mul v<column_product_118>.4s, v<sub_10>.4s, v25.s[2]
    sqrdmulh v<column_quotient_119>.4s, v<sub_10>.4s, v25.s[3]
    mls v<column_product_118>.4s, v<column_quotient_119>.4s, v28.4s
    add v<add_121>.4s, v<column_product_118>.4s, v<column_product_116>.4s
    sqrdmulh v<column_quotient_123>.4s, v<add_121>.4s, v25.s[1]
    sqrdmulh v<column_quotient_94>.4s, v<sub_60>.4s, v<load_hi_62>.s[3]
    mls v<column_product_93>.4s, v<column_quotient_94>.4s, v28.4s
    ext v<quartic_wrapped_97>.16b, v<column_product_93>.16b, v<sub_60>.16b, #12
    smull v<quartic_accumulator_95>.2d, v<sub_60>.2s, v<sub_50>.s[0]
    smull2 v<quartic_accumulator_96>.2d, v<sub_60>.4s, v<sub_50>.s[0]
    smlal2 v<quartic_accumulator_96>.2d, v<quartic_wrapped_97>.4s, v<sub_50>.s[1]
    smlal v<quartic_accumulator_95>.2d, v<quartic_wrapped_97>.2s, v<sub_50>.s[1]
    uzp1 v<uzp1_90>.4s, v<quartic_accumulator_85>.4s, v<quartic_accumulator_86>.4s
    ext v<quartic_wrapped_98>.16b, v<column_product_93>.16b, v<sub_60>.16b, #8
    smlal2 v<quartic_accumulator_96>.2d, v<quartic_wrapped_98>.4s, v<sub_50>.s[2]
    smlal v<quartic_accumulator_95>.2d, v<quartic_wrapped_98>.2s, v<sub_50>.s[2]
    sqrdmulh v<column_quotient_134>.4s, v<sub_40>.4s, v23.s[3]
    mul v<column_product_135>.4s, v<sub_20>.4s, v25.s[2]
    sqrdmulh v<column_quotient_136>.4s, v<sub_20>.4s, v25.s[3]
    mul v<column_product_133>.4s, v<sub_40>.4s, v23.s[2]
    mls v<column_product_133>.4s, v<column_quotient_134>.4s, v28.4s
    mls v<column_product_135>.4s, v<column_quotient_136>.4s, v28.4s
    add v<add_138>.4s, v<column_product_135>.4s, v<column_product_133>.4s
    add v<add_103>.4s, v<uzp2_72>.4s, v<uzp2_82>.4s
    ext v<quartic_wrapped_99>.16b, v<column_product_93>.16b, v<sub_60>.16b, #4
    smlal2 v<quartic_accumulator_96>.2d, v<quartic_wrapped_99>.4s, v<sub_50>.s[3]
    sub v<sub_104>.4s, v<uzp2_72>.4s, v<uzp2_82>.4s
    srshr v<reduce_quotient_113>.4s, v<sub_7>.4s, #28
    mls v<sub_7>.4s, v<reduce_quotient_113>.4s, v28.4s
    mul v<column_product_114>.4s, v<sub_27>.4s, v23.s[0]
    sqrdmulh v<column_quotient_115>.4s, v<sub_27>.4s, v23.s[1]
    srshr v<reduce_quotient_130>.4s, v<sub_17>.4s, #28
    mls v<sub_17>.4s, v<reduce_quotient_130>.4s, v28.4s
    mls v<column_product_114>.4s, v<column_quotient_115>.4s, v28.4s
    mul v<column_product_122>.4s, v<add_121>.4s, v25.s[0]
    mls v<column_product_122>.4s, v<column_quotient_123>.4s, v28.4s
    add v<add_124>.4s, v<sub_7>.4s, v<column_product_114>.4s
    sub v<sub_125>.4s, v<sub_7>.4s, v<column_product_114>.4s
    add v<add_128>.4s, v<sub_125>.4s, v<column_product_122>.4s
    smlal v<quartic_accumulator_95>.2d, v<quartic_wrapped_99>.2s, v<sub_50>.s[3]
    uzp1 v<uzp1_100>.4s, v<quartic_accumulator_95>.4s, v<quartic_accumulator_96>.4s
    mul v<mul_101>.4s, v<uzp1_100>.4s, v29.4s
    smlsl2 v<quartic_accumulator_96>.2d, v<mul_101>.4s, v28.4s
    smlsl v<quartic_accumulator_95>.2d, v<mul_101>.2s, v28.2s
    uzp2 v<uzp2_102>.4s, v<quartic_accumulator_95>.4s, v<quartic_accumulator_96>.4s
    sub v<sub_129>.4s, v<sub_125>.4s, v<column_product_122>.4s
    mul v<column_product_131>.4s, v<sub_37>.4s, v23.s[0]
    sqrdmulh v<column_quotient_132>.4s, v<sub_37>.4s, v23.s[1]
    mls v<column_product_131>.4s, v<column_quotient_132>.4s, v28.4s
    sub v<sub_120>.4s, v<column_product_116>.4s, v<column_product_118>.4s
    add v<add_126>.4s, v<add_124>.4s, v<sub_120>.4s
    sub v<sub_127>.4s, v<add_124>.4s, v<sub_120>.4s
    mul v<mul_91>.4s, v<uzp1_90>.4s, v29.4s
    smlsl2 v<quartic_accumulator_86>.2d, v<mul_91>.4s, v28.4s
    add v<add_141>.4s, v<sub_17>.4s, v<column_product_131>.4s
    sub v<sub_142>.4s, v<sub_17>.4s, v<column_product_131>.4s
    ldp q<load_lo_147>, q<load_hi_148>, [x12, #32] // @slothy:reads=[ntt_x12_32,ntt_x12_48]
    sub v<sub_137>.4s, v<column_product_133>.4s, v<column_product_135>.4s
    sqrdmulh v<column_quotient_140>.4s, v<add_138>.4s, v25.s[1]
    add v<add_143>.4s, v<add_141>.4s, v<sub_137>.4s
    sub v<sub_144>.4s, v<add_141>.4s, v<sub_137>.4s
    mul v<column_product_159>.4s, v<sub_144>.4s, v<load_lo_147>.s[2]
    smull v<quartic_accumulator_161>.2d, v<sub_144>.2s, v<sub_127>.s[0]
    sqrdmulh v<column_quotient_160>.4s, v<sub_144>.4s, v<load_lo_147>.s[3]
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    ext v<quartic_wrapped_163>.16b, v<column_product_159>.16b, v<sub_144>.16b, #12
    smull2 v<quartic_accumulator_162>.2d, v<sub_144>.4s, v<sub_127>.s[0]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_163>.2s, v<sub_127>.s[1]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_163>.4s, v<sub_127>.s[1]
    ext v<quartic_wrapped_164>.16b, v<column_product_159>.16b, v<sub_144>.16b, #8
    ext v<quartic_wrapped_165>.16b, v<column_product_159>.16b, v<sub_144>.16b, #4
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_164>.2s, v<sub_127>.s[2]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_164>.4s, v<sub_127>.s[2]
    smlal2 v<quartic_accumulator_162>.2d, v<quartic_wrapped_165>.4s, v<sub_127>.s[3]
    smlal v<quartic_accumulator_161>.2d, v<quartic_wrapped_165>.2s, v<sub_127>.s[3]
    uzp1 v<uzp1_166>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    mul v<mul_167>.4s, v<uzp1_166>.4s, v29.4s
    smlsl v<quartic_accumulator_161>.2d, v<mul_167>.2s, v28.2s
    smlsl2 v<quartic_accumulator_162>.2d, v<mul_167>.4s, v28.4s
    uzp2 v<uzp2_168>.4s, v<quartic_accumulator_161>.4s, v<quartic_accumulator_162>.4s
    sqrdmulh v<column_quotient_150>.4s, v<add_143>.4s, v<load_lo_147>.s[1]
    smull2 v<quartic_accumulator_152>.2d, v<add_143>.4s, v<add_126>.s[0]
    smull v<quartic_accumulator_151>.2d, v<add_143>.2s, v<add_126>.s[0]
    mul v<column_product_149>.4s, v<add_143>.4s, v<load_lo_147>.s[0]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    ext v<quartic_wrapped_153>.16b, v<column_product_149>.16b, v<add_143>.16b, #12
    mul v<column_product_139>.4s, v<add_138>.4s, v25.s[0]
    mls v<column_product_139>.4s, v<column_quotient_140>.4s, v28.4s
    add v<add_145>.4s, v<sub_142>.4s, v<column_product_139>.4s
    sub v<sub_146>.4s, v<sub_142>.4s, v<column_product_139>.4s
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_153>.2s, v<add_126>.s[1]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_153>.4s, v<add_126>.s[1]
    ext v<quartic_wrapped_154>.16b, v<column_product_149>.16b, v<add_143>.16b, #8
    ext v<quartic_wrapped_155>.16b, v<column_product_149>.16b, v<add_143>.16b, #4
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_154>.2s, v<add_126>.s[2]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_154>.4s, v<add_126>.s[2]
    smlal2 v<quartic_accumulator_152>.2d, v<quartic_wrapped_155>.4s, v<add_126>.s[3]
    smlal v<quartic_accumulator_151>.2d, v<quartic_wrapped_155>.2s, v<add_126>.s[3]
    uzp1 v<uzp1_156>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    mul v<mul_157>.4s, v<uzp1_156>.4s, v29.4s
    smlsl2 v<quartic_accumulator_152>.2d, v<mul_157>.4s, v28.4s
    smlsl v<quartic_accumulator_151>.2d, v<mul_157>.2s, v28.2s
    mul v<column_product_169>.4s, v<add_145>.4s, v<load_hi_148>.s[0]
    sqrdmulh v<column_quotient_170>.4s, v<add_145>.4s, v<load_hi_148>.s[1]
    mls v<column_product_169>.4s, v<column_quotient_170>.4s, v28.4s
    uzp2 v<uzp2_158>.4s, v<quartic_accumulator_151>.4s, v<quartic_accumulator_152>.4s
    smull v<quartic_accumulator_171>.2d, v<add_145>.2s, v<add_128>.s[0]
    ext v<quartic_wrapped_173>.16b, v<column_product_169>.16b, v<add_145>.16b, #12
    smlsl v<quartic_accumulator_85>.2d, v<mul_91>.2s, v28.2s
    uzp2 v<uzp2_92>.4s, v<quartic_accumulator_85>.4s, v<quartic_accumulator_86>.4s
    add v<add_105>.4s, v<uzp2_92>.4s, v<uzp2_102>.4s
    sub v<sub_106>.4s, v<uzp2_92>.4s, v<uzp2_102>.4s
    add v<add_107>.4s, v<add_103>.4s, v<add_105>.4s
    sub v<sub_108>.4s, v<add_103>.4s, v<add_105>.4s
    mul v<column_product_109>.4s, v<sub_106>.4s, v25.s[0]
    sqrdmulh v<column_quotient_110>.4s, v<sub_106>.4s, v25.s[1]
    mls v<column_product_109>.4s, v<column_quotient_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_104>.4s, v<column_product_109>.4s
    sub v<sub_112>.4s, v<sub_104>.4s, v<column_product_109>.4s
    smull2 v<quartic_accumulator_172>.2d, v<add_145>.4s, v<add_128>.s[0]
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_173>.2s, v<add_128>.s[1]
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_173>.4s, v<add_128>.s[1]
    ext v<quartic_wrapped_174>.16b, v<column_product_169>.16b, v<add_145>.16b, #8
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_174>.2s, v<add_128>.s[2]
    ext v<quartic_wrapped_175>.16b, v<column_product_169>.16b, v<add_145>.16b, #4
    smlal v<quartic_accumulator_171>.2d, v<quartic_wrapped_175>.2s, v<add_128>.s[3]
    mul v<column_product_179>.4s, v<sub_146>.4s, v<load_hi_148>.s[2]
    sqrdmulh v<column_quotient_180>.4s, v<sub_146>.4s, v<load_hi_148>.s[3]
    mls v<column_product_179>.4s, v<column_quotient_180>.4s, v28.4s
    smull v<quartic_accumulator_181>.2d, v<sub_146>.2s, v<sub_129>.s[0]
    ext v<quartic_wrapped_183>.16b, v<column_product_179>.16b, v<sub_146>.16b, #12
    smull2 v<quartic_accumulator_182>.2d, v<sub_146>.4s, v<sub_129>.s[0]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_183>.4s, v<sub_129>.s[1]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_183>.2s, v<sub_129>.s[1]
    ext v<quartic_wrapped_184>.16b, v<column_product_179>.16b, v<sub_146>.16b, #8
    ext v<quartic_wrapped_185>.16b, v<column_product_179>.16b, v<sub_146>.16b, #4
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_174>.4s, v<add_128>.s[2]
    smlal2 v<quartic_accumulator_172>.2d, v<quartic_wrapped_175>.4s, v<add_128>.s[3]
    uzp1 v<uzp1_176>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    mul v<mul_177>.4s, v<uzp1_176>.4s, v29.4s
    smlsl2 v<quartic_accumulator_172>.2d, v<mul_177>.4s, v28.4s
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_184>.2s, v<sub_129>.s[2]
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_184>.4s, v<sub_129>.s[2]
    smlal v<quartic_accumulator_181>.2d, v<quartic_wrapped_185>.2s, v<sub_129>.s[3]
    smlsl v<quartic_accumulator_171>.2d, v<mul_177>.2s, v28.2s
    uzp2 v<uzp2_178>.4s, v<quartic_accumulator_171>.4s, v<quartic_accumulator_172>.4s
    smlal2 v<quartic_accumulator_182>.2d, v<quartic_wrapped_185>.4s, v<sub_129>.s[3]
    uzp1 v<uzp1_186>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
    mul v<mul_187>.4s, v<uzp1_186>.4s, v29.4s
    smlsl v<quartic_accumulator_181>.2d, v<mul_187>.2s, v28.2s
    smlsl2 v<quartic_accumulator_182>.2d, v<mul_187>.4s, v28.4s
    uzp2 v<uzp2_188>.4s, v<quartic_accumulator_181>.4s, v<quartic_accumulator_182>.4s
    add v<add_189>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    sub v<sub_190>.4s, v<uzp2_158>.4s, v<uzp2_168>.4s
    add v<add_191>.4s, v<uzp2_178>.4s, v<uzp2_188>.4s
    sub v<sub_192>.4s, v<uzp2_178>.4s, v<uzp2_188>.4s
    add v<add_193>.4s, v<add_189>.4s, v<add_191>.4s
    sub v<sub_194>.4s, v<add_189>.4s, v<add_191>.4s
    mul v<column_product_195>.4s, v<sub_192>.4s, v25.s[0]
    sqrdmulh v<column_quotient_196>.4s, v<sub_192>.4s, v25.s[1]
    mls v<column_product_195>.4s, v<column_quotient_196>.4s, v28.4s
    add v<add_197>.4s, v<sub_190>.4s, v<column_product_195>.4s
    sub v<sub_198>.4s, v<sub_190>.4s, v<column_product_195>.4s
    srshr v<reduce_quotient_199>.4s, v<add_193>.4s, #28
    mls v<add_193>.4s, v<reduce_quotient_199>.4s, v28.4s
    add v<add_200>.4s, v<add_107>.4s, v<add_193>.4s
    sub v<sub_201>.4s, v<add_107>.4s, v<add_193>.4s
    mul v<column_product_202>.4s, v<add_197>.4s, v24.s[2]
    sqrdmulh v<column_quotient_203>.4s, v<add_197>.4s, v24.s[3]
    mls v<column_product_202>.4s, v<column_quotient_203>.4s, v28.4s
    add v<add_204>.4s, v<add_111>.4s, v<column_product_202>.4s
    stp q<add_200>, q<add_204>, [x5, #0] // @slothy:writes=[ntt_x5_0,ntt_x5_16]
    sub v<sub_205>.4s, v<add_111>.4s, v<column_product_202>.4s
    mul v<column_product_206>.4s, v<sub_194>.4s, v25.s[0]
    stp q<sub_201>, q<sub_205>, [x5, #64] // @slothy:writes=[ntt_x5_64,ntt_x5_80]
    sqrdmulh v<column_quotient_207>.4s, v<sub_194>.4s, v25.s[1]
    mls v<column_product_206>.4s, v<column_quotient_207>.4s, v28.4s
    add v<add_208>.4s, v<sub_108>.4s, v<column_product_206>.4s
    sub v<sub_209>.4s, v<sub_108>.4s, v<column_product_206>.4s
    mul v<column_product_210>.4s, v<sub_198>.4s, v25.s[2]
    sqrdmulh v<column_quotient_211>.4s, v<sub_198>.4s, v25.s[3]
    mls v<column_product_210>.4s, v<column_quotient_211>.4s, v28.4s
    add v<add_212>.4s, v<sub_112>.4s, v<column_product_210>.4s
    sub v<sub_213>.4s, v<sub_112>.4s, v<column_product_210>.4s
    stp q<add_208>, q<add_212>, [x5, #32] // @slothy:writes=[ntt_x5_32,ntt_x5_48]
    stp q<sub_209>, q<sub_213>, [x5, #96] // @slothy:writes=[ntt_x5_96,ntt_x5_112]
slothy_zone10_end:
    add x5, x5, #128
    add x8, x8, #128
    add x12, x12, #64
    subs x9, x9, #1
    b.ne .Lwntt_spectral_radix8_1
    ret
.Lwntt_pack:
    movi v23.2d, #0
    movi v22.2d, #0
    ldp q24, q31, [x7, #32]
    ldr q27, [x7, #64]

    // Prepare the first four corrected CRT coefficients.
slothy_zone11_begin:
    ldr q28, [x10, #0] // @slothy:reads=[ntt_x10_0]
    ldr q29, [x12, #0] // @slothy:reads=[ntt_x12_0]
    ldr q25, [x8, #0] // @slothy:reads=[ntt_x8_0]
    ldr q26, [x6, #0] // @slothy:reads=[ntt_x6_0]
    shadd v<shadd_3>.4s, v28.4s, v29.4s
    shadd v<shadd_2>.4s, v25.4s, v26.4s
    shadd v<shadd_4>.4s, v<shadd_2>.4s, v<shadd_3>.4s
    add v<add_6>.4s, v25.4s, v26.4s
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    add v<add_7>.4s, v28.4s, v29.4s
    ssra v<shadd_4>.4s, v<input_1>.4s, #2
    add v<add_8>.4s, v<add_6>.4s, v<add_7>.4s
    srshr v<estimated_quotient_5>.4s, v<shadd_4>.4s, #26
    add v30.4s, v<add_8>.4s, v<input_1>.4s
    mls v30.4s, v<estimated_quotient_5>.4s, v31.s[3]
    smov x11, v30.s[0]
    lsl x11, x11, #19
slothy_zone11_end:
    sub x9, x9, #16
.Lwntt_pack_loop:

    // Read the next reference and correct both edges of each 64-bit carry.
slothy_zone12_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    smull v<low_4>.2d, v30.2s, v<load_lo_1>.s[0]
    smull2 v<high_10>.2d, v30.4s, v<load_hi_2>.s[0]
    smull v<delayed_even_6>.2d, v30.2s, v24.s[0]
    smull2 v<low_9>.2d, v30.4s, v<load_lo_1>.s[0]
    smull v<high_5>.2d, v30.2s, v<load_hi_2>.s[0]
    smull2 v<delayed_even_11>.2d, v30.4s, v24.s[0]
    smlal v<delayed_even_6>.2d, v25.2s, v24.s[1]
    smlal v<low_4>.2d, v25.2s, v<load_lo_1>.s[1]
    smlal v<high_5>.2d, v25.2s, v<load_hi_2>.s[1]
    smlal2 v<high_10>.2d, v25.4s, v<load_hi_2>.s[1]
    smlal2 v<delayed_even_11>.2d, v25.4s, v24.s[1]
    smlal2 v<low_9>.2d, v25.4s, v<load_lo_1>.s[1]
    smlal v<low_4>.2d, v26.2s, v<load_lo_1>.s[2]
    smlal2 v<low_9>.2d, v26.4s, v<load_lo_1>.s[2]
    smlal v<high_5>.2d, v26.2s, v<load_hi_2>.s[2]
    smlal2 v<high_10>.2d, v26.4s, v<load_hi_2>.s[2]
    smlal2 v<delayed_even_11>.2d, v26.4s, v24.s[2]
    smlal v<delayed_even_6>.2d, v26.2s, v24.s[2]
    smlal2 v<low_9>.2d, v28.4s, v<load_lo_1>.s[3]
    smlal v<low_4>.2d, v28.2s, v<load_lo_1>.s[3]
    smlal2 v<delayed_even_11>.2d, v28.4s, v24.s[3]
    smlal2 v<high_10>.2d, v28.4s, v<load_hi_2>.s[3]
    smlal v<high_5>.2d, v28.2s, v<load_hi_2>.s[3]
    smlal v<delayed_even_6>.2d, v28.2s, v24.s[3]
    smlal2 v<high_10>.2d, v29.4s, v31.s[1]
    smlal v<low_4>.2d, v29.2s, v31.s[0]
    smlal v<high_5>.2d, v29.2s, v31.s[1]
    smlal2 v<delayed_even_11>.2d, v29.4s, v31.s[2]
    smlal2 v<low_9>.2d, v29.4s, v31.s[0]
    smlal v<delayed_even_6>.2d, v29.2s, v31.s[2]
    ldr q28, [x10, #16] // @slothy:reads=[ntt_x10_16]
    ldr q29, [x12, #16] // @slothy:reads=[ntt_x12_16]
    ldr q25, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q26, [x6, #16] // @slothy:reads=[ntt_x6_16]
    shadd v<shadd_15>.4s, v25.4s, v26.4s
    shadd v<shadd_16>.4s, v28.4s, v29.4s
    shadd v<shadd_17>.4s, v<shadd_15>.4s, v<shadd_16>.4s
    add v<add_20>.4s, v28.4s, v29.4s
    add v<add_19>.4s, v25.4s, v26.4s
    add v<add_21>.4s, v<add_19>.4s, v<add_20>.4s
    ext v<previous_correction_3>.16b, v22.16b, v30.16b, #12
    mov v22.16b, v30.16b
    smlal v<high_5>.2d, v<previous_correction_3>.2s, v27.s[0]
    smlal2 v<high_10>.2d, v<previous_correction_3>.4s, v27.s[0]
    ldr q<input_14>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ssra v<shadd_17>.4s, v<input_14>.4s, #2
    add v30.4s, v<add_21>.4s, v<input_14>.4s
    srshr v<estimated_quotient_18>.4s, v<shadd_17>.4s, #26
    ext v<previous_even_7>.16b, v23.16b, v<delayed_even_6>.16b, #8
    mls v30.4s, v<estimated_quotient_18>.4s, v31.s[3]
    mov v23.16b, v<delayed_even_11>.16b
    ext v<next_correction_22>.16b, v22.16b, v30.16b, #4
    add v<add_8>.2d, v<low_4>.2d, v<previous_even_7>.2d
    umov x<umov_23>, v<add_8>.d[0]
    smlal v<high_5>.2d, v<next_correction_22>.2s, v27.s[1]
    umov x<umov_24>, v<high_5>.d[0]
    add x<add_25>, x<umov_23>, x11, asr #32
    umov x<umov_28>, v<add_8>.d[1]
    bfi x11, x<add_25>, #32, #32
    ext v<previous_even_12>.16b, v<delayed_even_6>.16b, v<delayed_even_11>.16b, #8
    add x<add_26>, x<umov_24>, x<add_25>, asr #32
    add v<add_13>.2d, v<low_9>.2d, v<previous_even_12>.2d
    umov x<umov_29>, v<high_5>.d[1]
    add x<add_30>, x<umov_28>, x<add_26>, asr #32
    extr x<extr_27>, x<add_26>, x11, #19
    add x<add_31>, x<umov_29>, x<add_30>, asr #32
    smlal2 v<high_10>.2d, v<next_correction_22>.4s, v27.s[1]
    bfi x<add_26>, x<add_30>, #32, #32
    umov x<umov_33>, v<add_13>.d[0]
    add x<add_35>, x<umov_33>, x<add_31>, asr #32
    extr x<extr_32>, x<add_31>, x<add_26>, #19
    stp x<extr_27>, x<extr_32>, [x0, #0] // @slothy:writes=[ntt_x0_0,ntt_x0_8]
    umov x<umov_34>, v<high_10>.d[0]
    umov x<umov_38>, v<add_13>.d[1]
    bfi x<add_31>, x<add_35>, #32, #32
    add x<add_36>, x<umov_34>, x<add_35>, asr #32
    umov x<umov_39>, v<high_10>.d[1]
    extr x<extr_37>, x<add_36>, x<add_31>, #19
    add x<add_40>, x<umov_38>, x<add_36>, asr #32
    bfi x<add_36>, x<add_40>, #32, #32
    add x<add_41>, x<umov_39>, x<add_40>, asr #32
    mov x11, x<add_41>
    extr x<extr_42>, x<add_41>, x<add_36>, #19
    stp x<extr_37>, x<extr_42>, [x0, #16] // @slothy:writes=[ntt_x0_16,ntt_x0_24]
slothy_zone12_end:
    add x8, x8, #16
    add x6, x6, #16
    add x10, x10, #16
    add x12, x12, #16
    add x5, x5, #16
    add x0, x0, #32
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop

    // Finish the final quartet without any speculative reads.
slothy_zone13_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x7, #0] // @slothy:reads=[ntt_x7_0,ntt_x7_16]
    smull v<delayed_even_6>.2d, v30.2s, v24.s[0]
    smlal v<delayed_even_6>.2d, v25.2s, v24.s[1]
    smull v<low_4>.2d, v30.2s, v<load_lo_1>.s[0]
    smull v<high_5>.2d, v30.2s, v<load_hi_2>.s[0]
    smlal v<low_4>.2d, v25.2s, v<load_lo_1>.s[1]
    smlal v<high_5>.2d, v25.2s, v<load_hi_2>.s[1]
    smlal v<delayed_even_6>.2d, v26.2s, v24.s[2]
    smlal v<low_4>.2d, v26.2s, v<load_lo_1>.s[2]
    smlal v<high_5>.2d, v26.2s, v<load_hi_2>.s[2]
    ext v<previous_correction_3>.16b, v22.16b, v30.16b, #12
    smlal v<delayed_even_6>.2d, v28.2s, v24.s[3]
    mov v22.16b, v30.16b
    smlal v<low_4>.2d, v28.2s, v<load_lo_1>.s[3]
    smull2 v<high_10>.2d, v30.4s, v<load_hi_2>.s[0]
    smlal v<high_5>.2d, v28.2s, v<load_hi_2>.s[3]
    smull2 v<low_9>.2d, v30.4s, v<load_lo_1>.s[0]
    smlal v<delayed_even_6>.2d, v29.2s, v31.s[2]
    smull2 v<delayed_even_11>.2d, v30.4s, v24.s[0]
    smlal v<low_4>.2d, v29.2s, v31.s[0]
    smlal v<high_5>.2d, v29.2s, v31.s[1]
    movi v30.2d, #0
    smlal2 v<delayed_even_11>.2d, v25.4s, v24.s[1]
    smlal2 v<high_10>.2d, v25.4s, v<load_hi_2>.s[1]
    smlal v<high_5>.2d, v<previous_correction_3>.2s, v27.s[0]
    smlal2 v<delayed_even_11>.2d, v26.4s, v24.s[2]
    smlal2 v<low_9>.2d, v25.4s, v<load_lo_1>.s[1]
    smlal2 v<low_9>.2d, v26.4s, v<load_lo_1>.s[2]
    smlal2 v<delayed_even_11>.2d, v28.4s, v24.s[3]
    smlal2 v<high_10>.2d, v26.4s, v<load_hi_2>.s[2]
    smlal2 v<low_9>.2d, v28.4s, v<load_lo_1>.s[3]
    ext v<previous_even_7>.16b, v23.16b, v<delayed_even_6>.16b, #8
    add v<add_8>.2d, v<low_4>.2d, v<previous_even_7>.2d
    ext v<next_correction_14>.16b, v22.16b, v30.16b, #4
    smlal v<high_5>.2d, v<next_correction_14>.2s, v27.s[1]
    umov x<umov_15>, v<add_8>.d[0]
    add x<add_17>, x<umov_15>, x11, asr #32
    smlal2 v<delayed_even_11>.2d, v29.4s, v31.s[2]
    smlal2 v<high_10>.2d, v28.4s, v<load_hi_2>.s[3]
    umov x<umov_16>, v<high_5>.d[0]
    smlal2 v<high_10>.2d, v29.4s, v31.s[1]
    mov v23.16b, v<delayed_even_11>.16b
    bfi x11, x<add_17>, #32, #32
    ext v<previous_even_12>.16b, v<delayed_even_6>.16b, v<delayed_even_11>.16b, #8
    smlal2 v<low_9>.2d, v29.4s, v31.s[0]
    add x<add_18>, x<umov_16>, x<add_17>, asr #32
    umov x<umov_20>, v<add_8>.d[1]
    smlal2 v<high_10>.2d, v<previous_correction_3>.4s, v27.s[0]
    extr x<extr_19>, x<add_18>, x11, #19
    add v<add_13>.2d, v<low_9>.2d, v<previous_even_12>.2d
    add x<add_22>, x<umov_20>, x<add_18>, asr #32
    umov x<umov_21>, v<high_5>.d[1]
    bfi x<add_18>, x<add_22>, #32, #32
    add x<add_23>, x<umov_21>, x<add_22>, asr #32
    umov x<umov_25>, v<add_13>.d[0]
    smlal2 v<high_10>.2d, v<next_correction_14>.4s, v27.s[1]
    extr x<extr_24>, x<add_23>, x<add_18>, #19
    add x<add_27>, x<umov_25>, x<add_23>, asr #32
    stp x<extr_19>, x<extr_24>, [x0, #0] // @slothy:writes=[ntt_x0_0,ntt_x0_8]
    umov x<umov_26>, v<high_10>.d[0]
    umov x<umov_30>, v<add_13>.d[1]
    bfi x<add_23>, x<add_27>, #32, #32
    add x<add_28>, x<umov_26>, x<add_27>, asr #32
    umov x<umov_31>, v<high_10>.d[1]
    add x<add_32>, x<umov_30>, x<add_28>, asr #32
    extr x<extr_29>, x<add_28>, x<add_23>, #19
    add x<add_33>, x<umov_31>, x<add_32>, asr #32
    bfi x<add_28>, x<add_32>, #32, #32
    extr x<extr_34>, x<add_33>, x<add_28>, #19
    mov x11, x<add_33>
    stp x<extr_29>, x<extr_34>, [x0, #16] // @slothy:writes=[ntt_x0_16,ntt_x0_24]
slothy_zone13_end:
    ret
.Lwntt_restore_gprs:
    add sp, sp, #4, lsl #12
    add sp, sp, #2048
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
.size mul24576, .-mul24576

.section .rodata
.p2align 6
.Lwntt_constants0:
    .word 268369921, 268369921, 268369921, 268369921
    .word 4026597377, 4026597377, 4026597377, 4026597377
    .word 237398976, 237398976, 237398976, 237398976
    .word 3799311168, 3799311168, 3799311168, 3799311168
    .word 13311168, 13311168, 13311168, 13311168
    .word 213030697, 213030697, 213030697, 213030697
    .word 32306620, 258516073
    .word -32306621, -258516081
    .quad 68736257793, 0
.Lwntt_open0:
    .word 1, 8
    .word 0, 0
    .word -133035932, -1064547351
    .word 0, 0
    .word 87759933, 702250909
    .word 0, 0
    .word -125976015, -1008054223
    .word 0, 0
    .word -18186460, -145527209
    .word 0, 0
    .word 131414476, 1051572536
    .word 0, 0
    .word 105446074, 843774589
    .word 0, 0
    .word 112745081, 902180904
    .word 0, 0
    .word -82776351, -662372518
    .word 0, 0
    .word -73648196, -589329445
    .word 0, 0
    .word -130838261, -1046961690
    .word 0, 0
    .word -47600907, -380900248
    .word 0, 0
    .word -69574326, -556730526
    .word 0, 0
    .word -46265048, -370210766
    .word 0, 0
    .word -71274504, -570335272
    .word 0, 0
    .word 133782759, 1070523426
    .word 0, 0
    .word -75074761, -600744752
    .word 0, 0
    .word 42982065, 343940489
    .word 0, 0
    .word -96332896, -770851361
    .word 0, 0
    .word -69075086, -552735631
    .word 0, 0
    .word 88202115, 705789229
    .word 0, 0
    .word -70516281, -564268007
    .word 0, 0
    .word -90670588, -725541836
    .word 0, 0
    .word -7802111, -62432130
    .word 0, 0
    .word -84873119, -679150758
    .word 0, 0
    .word 105312654, 842706968
    .word 0, 0
    .word 48587502, 388794935
    .word 0, 0
    .word -33383981, -267137066
    .word 0, 0
    .word -93509205, -748256317
    .word 0, 0
    .word -25800822, -206456980
    .word 0, 0
    .word -128108241, -1025116197
    .word 0, 0
    .word -57620092, -461073301
    .word 0, 0
.Lwntt_close0:
    .word 32306620, 258516073
    .word -32306621, -258516081
    .word 1, 8
    .word 0, 0
    .word 57620092, 461073301
    .word 0, 0
    .word 128108241, 1025116197
    .word 0, 0
    .word 25800822, 206456980
    .word 0, 0
    .word 93509205, 748256317
    .word 0, 0
    .word 33383981, 267137066
    .word 0, 0
    .word -48587502, -388794935
    .word 0, 0
    .word -105312654, -842706968
    .word 0, 0
    .word 84873119, 679150758
    .word 0, 0
    .word 7802111, 62432130
    .word 0, 0
    .word 90670588, 725541836
    .word 0, 0
    .word 70516281, 564268007
    .word 0, 0
    .word -88202115, -705789229
    .word 0, 0
    .word 69075086, 552735631
    .word 0, 0
    .word 96332896, 770851361
    .word 0, 0
    .word -42982065, -343940489
    .word 0, 0
    .word 75074761, 600744752
    .word 0, 0
    .word -133782759, -1070523426
    .word 0, 0
    .word 71274504, 570335272
    .word 0, 0
    .word 46265048, 370210766
    .word 0, 0
    .word 69574326, 556730526
    .word 0, 0
    .word 47600907, 380900248
    .word 0, 0
    .word 130838261, 1046961690
    .word 0, 0
    .word 73648196, 589329445
    .word 0, 0
    .word 82776351, 662372518
    .word 0, 0
    .word -112745081, -902180904
    .word 0, 0
    .word -105446074, -843774589
    .word 0, 0
    .word -131414476, -1051572536
    .word 0, 0
    .word 18186460, 145527209
    .word 0, 0
    .word 125976015, 1008054223
    .word 0, 0
    .word -87759933, -702250909
    .word 0, 0
    .word 133035932, 1064547351
    .word 0, 0
.Lwntt_f0_layers_16:
    .word 1, 8
    .word -69574326, -556730526
    .word 1, 8
    .word -90670588, -725541836
    .word -75074761, -600744752
    .word 105446074, 843774589
    .word -84873119, -679150758
    .word -18186460, -145527209
    .word -69574326, -556730526
    .word 87759933, 702250909
    .word -93509205, -748256317
    .word -96332896, -770851361
    .word -75074761, -600744752
    .word -93509205, -748256317
    .word -84873119, -679150758
    .word -71274504, -570335272
    .word -82776351, -662372518
    .word -128108241, -1025116197
    .word -82776351, -662372518
    .word 88202115, 705789229
    .word -18186460, -145527209
    .word 48587502, 388794935
    .word 88202115, 705789229
    .word -130838261, -1046961690
.Lwntt_i0_layers_16:
    .word 1, 8
    .word -88202115, -705789229
    .word 1, 8
    .word 130838261, 1046961690
    .word 75074761, 600744752
    .word -48587502, -388794935
    .word 82776351, 662372518
    .word 93509205, 748256317
    .word -88202115, -705789229
    .word 128108241, 1025116197
    .word 18186460, 145527209
    .word 71274504, 570335272
    .word 75074761, 600744752
    .word 18186460, 145527209
    .word 82776351, 662372518
    .word 96332896, 770851361
    .word 84873119, 679150758
    .word -87759933, -702250909
    .word 84873119, 679150758
    .word 69574326, 556730526
    .word 93509205, 748256317
    .word -105446074, -843774589
    .word 69574326, 556730526
    .word 90670588, 725541836
.Lwntt_radix8_0:
    .word 1, 8
    .word -84873119, -679150758
    .word -75074761, -600744752
    .word -82776351, -662372518
    .word 1, 8
    .word 82776351, 662372518
    .word 75074761, 600744752
    .word 84873119, 679150758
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
    .word 32306620, 258516073
    .word -32306620, -258516073
    .word -96655771, -773434992
    .word 96655771, 773434992
    .word 57950925, 463720611
    .word -57950925, -463720611
    .word 24825554, 198652931
    .word -24825554, -198652931
    .word 28643542, 229204293
    .word -28643542, -229204293
    .word 46531625, 372343903
    .word -46531625, -372343903
    .word 20789863, 166359518
    .word -20789863, -166359518
    .word 110071608, 880787897
    .word -110071608, -880787897
    .word -128648271, -1029437492
    .word 128648271, 1029437492
    .word 50491864, 404033551
    .word -50491864, -404033551
    .word 27426331, 219464227
    .word -27426331, -219464227
    .word 34753249, 278093885
    .word -34753249, -278093885
    .word 35121598, 281041397
    .word -35121598, -281041397
    .word -98796317, -790563542
    .word 98796317, 790563542
    .word -119395049, -955393639
    .word 119395049, 955393639
    .word -56401869, -451325137
    .word 56401869, 451325137
    .word -89623379, -717162118
    .word 89623379, 717162118
    .word 108410975, 867499589
    .word -108410975, -867499589
    .word 126937010, 1015744061
    .word -126937010, -1015744061
    .word 21730163, 173883755
    .word -21730163, -173883755
    .word -96223595, -769976740
    .word 96223595, 769976740
    .word 112862423, 903119869
    .word -112862423, -903119869
    .word -104558873, -836675247
    .word 104558873, 836675247
    .word -31381480, -251113146
    .word 31381480, 251113146
    .word 31276029, 250269332
    .word -31276029, -250269332
    .word -40236241, -321968532
    .word 40236241, 321968532
    .word -9447355, -75597296
    .word 9447355, 75597296
    .word -38198722, -305664400
    .word 38198722, 305664400
    .word -104272651, -834384912
    .word 104272651, 834384912
    .word 31580127, 252702710
    .word -31580127, -252702710
    .word -132494917, -1060218174
    .word 132494917, 1060218174
    .word -83146605, -665335273
    .word 83146605, 665335273
    .word -32306621, -258516081
    .word 32306621, 258516081
    .word -96639389, -773303904
    .word 96639389, 773303904
    .word 26922194, 215430146
    .word -26922194, -215430146
    .word 57950797, 463719587
    .word -57950797, -463719587
    .word 40930784, 327526233
    .word -40930784, -327526233
    .word 46977580, 375912414
    .word -46977580, -375912414
    .word -2603403, -20832310
    .word 2603403, 20832310
    .word 70096198, 560906522
    .word -70096198, -560906522
    .word -49051062, -392504321
    .word 49051062, 392504321
    .word 112431983, 899675508
    .word -112431983, -899675508
    .word 43848173, 350871045
    .word -43848173, -350871045
    .word 93354992, 747022312
    .word -93354992, -747022312
    .word -122881531, -983292306
    .word 122881531, 983292306
    .word -73240708, -586068745
    .word 73240708, 586068745
    .word 70807547, 566598704
    .word -70807547, -566598704
    .word -81129791, -649196821
    .word 81129791, 649196821
    .word -131145635, -1049421282
    .word 131145635, 1049421282
    .word -75026994, -600362523
    .word 75026994, 600362523
    .word -960995, -7689837
    .word 960995, 7689837
    .word 47344923, 378851876
    .word -47344923, -378851876
    .word 104025706, 832408870
    .word -104025706, -832408870
    .word 42762417, 342182875
    .word -42762417, -342182875
    .word -29223886, -233848179
    .word 29223886, 233848179
    .word 89001572, 712186447
    .word -89001572, -712186447
    .word 101759903, 814278019
    .word -101759903, -814278019
    .word -2745824, -21971956
    .word 2745824, 21971956
    .word -95865299, -767109672
    .word 95865299, 767109672
    .word 111846918, 894993845
    .word -111846918, -894993845
    .word -117832222, -942887970
    .word 117832222, 942887970
    .word -5779305, -46245730
    .word 5779305, 46245730
    .word 1080441, 8645639
    .word -1080441, -8645639
    .word -114707035, -917880368
    .word 114707035, 917880368
.Lwntt_constants1:
    .word 268271617, 268271617, 268271617, 268271617
    .word 805470209, 805470209, 805470209, 805470209
    .word 267624009, 267624009, 267624009, 267624009
    .word 4284599240, 4284599240, 4284599240, 4284599240
    .word 235910201, 235910201, 235910201, 235910201
    .word 3776868420, 3776868420, 3776868420, 3776868420
    .word 9684449, 77522908
    .word -9684450, -77522916
    .quad 68761445136, 0
.Lwntt_open1:
    .word 1, 8
    .word 0, 0
    .word -55190071, -441790214
    .word 0, 0
    .word 69789806, 558659425
    .word 0, 0
    .word 27428934, 219565483
    .word 0, 0
    .word -124877012, -999626216
    .word 0, 0
    .word 79666411, 637720519
    .word 0, 0
    .word 132229216, 1058479769
    .word 0, 0
    .word 128428115, 1028052390
    .word 0, 0
    .word 123434626, 988080081
    .word 0, 0
    .word -3915883, -31346196
    .word 0, 0
    .word 124043812, 992956545
    .word 0, 0
    .word -117892436, -943715483
    .word 0, 0
    .word 52517198, 420394171
    .word 0, 0
    .word 125456302, 1004263366
    .word 0, 0
    .word 134059974, 1073134777
    .word 0, 0
    .word -128193376, -1026173331
    .word 0, 0
    .word -12582931, -100724925
    .word 0, 0
    .word 118622795, 949561923
    .word 0, 0
    .word -2313586, -18519992
    .word 0, 0
    .word -119765948, -958712732
    .word 0, 0
    .word -79980526, -640234974
    .word 0, 0
    .word -83239208, -666320351
    .word 0, 0
    .word 69885033, 559421706
    .word 0, 0
    .word -116485153, -932450343
    .word 0, 0
    .word 124482626, 996469201
    .word 0, 0
    .word -105970300, -848280146
    .word 0, 0
    .word -123297366, -986981330
    .word 0, 0
    .word 68691269, 549865761
    .word 0, 0
    .word 50099529, 401041007
    .word 0, 0
    .word 121987043, 976492344
    .word 0, 0
    .word 112275059, 898749022
    .word 0, 0
    .word 117649625, 941771808
    .word 0, 0
.Lwntt_close1:
    .word 9684449, 77522908
    .word -9684450, -77522916
    .word 1, 8
    .word 0, 0
    .word -117649625, -941771808
    .word 0, 0
    .word -112275059, -898749022
    .word 0, 0
    .word -121987043, -976492344
    .word 0, 0
    .word -50099529, -401041007
    .word 0, 0
    .word -68691269, -549865761
    .word 0, 0
    .word 123297366, 986981330
    .word 0, 0
    .word 105970300, 848280146
    .word 0, 0
    .word -124482626, -996469201
    .word 0, 0
    .word 116485153, 932450343
    .word 0, 0
    .word -69885033, -559421706
    .word 0, 0
    .word 83239208, 666320351
    .word 0, 0
    .word 79980526, 640234974
    .word 0, 0
    .word 119765948, 958712732
    .word 0, 0
    .word 2313586, 18519992
    .word 0, 0
    .word -118622795, -949561923
    .word 0, 0
    .word 12582931, 100724925
    .word 0, 0
    .word 128193376, 1026173331
    .word 0, 0
    .word -134059974, -1073134777
    .word 0, 0
    .word -125456302, -1004263366
    .word 0, 0
    .word -52517198, -420394171
    .word 0, 0
    .word 117892436, 943715483
    .word 0, 0
    .word -124043812, -992956545
    .word 0, 0
    .word 3915883, 31346196
    .word 0, 0
    .word -123434626, -988080081
    .word 0, 0
    .word -128428115, -1028052390
    .word 0, 0
    .word -132229216, -1058479769
    .word 0, 0
    .word -79666411, -637720519
    .word 0, 0
    .word 124877012, 999626216
    .word 0, 0
    .word -27428934, -219565483
    .word 0, 0
    .word -69789806, -558659425
    .word 0, 0
    .word 55190071, 441790214
    .word 0, 0
.Lwntt_f1_layers_16:
    .word 1, 8
    .word 52517198, 420394171
    .word 1, 8
    .word 69885033, 559421706
    .word -12582931, -100724925
    .word 132229216, 1058479769
    .word 124482626, 996469201
    .word -124877012, -999626216
    .word 52517198, 420394171
    .word 69789806, 558659425
    .word 50099529, 401041007
    .word -2313586, -18519992
    .word -12582931, -100724925
    .word 50099529, 401041007
    .word 124482626, 996469201
    .word 134059974, 1073134777
    .word 123434626, 988080081
    .word 112275059, 898749022
    .word 123434626, 988080081
    .word -79980526, -640234974
    .word -124877012, -999626216
    .word -123297366, -986981330
    .word -79980526, -640234974
    .word 124043812, 992956545
.Lwntt_i1_layers_16:
    .word 1, 8
    .word 79980526, 640234974
    .word 1, 8
    .word -124043812, -992956545
    .word 12582931, 100724925
    .word 123297366, 986981330
    .word -123434626, -988080081
    .word -50099529, -401041007
    .word 79980526, 640234974
    .word -112275059, -898749022
    .word 124877012, 999626216
    .word -134059974, -1073134777
    .word 12582931, 100724925
    .word 124877012, 999626216
    .word -123434626, -988080081
    .word 2313586, 18519992
    .word -124482626, -996469201
    .word -69789806, -558659425
    .word -124482626, -996469201
    .word -52517198, -420394171
    .word -50099529, -401041007
    .word -132229216, -1058479769
    .word -52517198, -420394171
    .word -69885033, -559421706
.Lwntt_radix8_1:
    .word 1, 8
    .word 124482626, 996469201
    .word -12582931, -100724925
    .word 123434626, 988080081
    .word 1, 8
    .word -123434626, -988080081
    .word 12582931, 100724925
    .word -124482626, -996469201
.Lwntt_quartic_twists1:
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
    .word 9684449, 77522908
    .word -9684449, -77522908
    .word -127320407, -1019185314
    .word 127320407, 1019185314
    .word 63989324, 512227229
    .word -63989324, -512227229
    .word 13251668, 106078089
    .word -13251668, -106078089
    .word 63280622, 506554150
    .word -63280622, -506554150
    .word -55203467, -441897447
    .word 55203467, 441897447
    .word -92081409, -737101160
    .word 92081409, 737101160
    .word -98856924, -791338384
    .word 98856924, 791338384
    .word -11860336, -94940635
    .word 11860336, 94940635
    .word -101382582, -811555987
    .word 101382582, 811555987
    .word -21796153, -174475715
    .word 21796153, 174475715
    .word 49773003, 398427203
    .word -49773003, -398427203
    .word 84933987, 679886863
    .word -84933987, -679886863
    .word -28443891, -227690098
    .word 28443891, 227690098
    .word -11644163, -93210195
    .word 11644163, 93210195
    .word 82870735, 663370767
    .word -82870735, -663370767
    .word -59261548, -474381922
    .word 59261548, 474381922
    .word -61373374, -491286848
    .word 61373374, 491286848
    .word -126285907, -1010904259
    .word 126285907, 1010904259
    .word 23596125, 188884285
    .word -23596125, -188884285
    .word -33506315, -268214224
    .word 33506315, 268214224
    .word 24580575, 196764695
    .word -24580575, -196764695
    .word -40389222, -323311108
    .word 40389222, 323311108
    .word -30761586, -246242982
    .word 30761586, 246242982
    .word -105479886, -844354438
    .word 105479886, 844354438
    .word -65705083, -525961684
    .word 65705083, 525961684
    .word -16266178, -130208897
    .word 16266178, 130208897
    .word -25152730, -201344730
    .word 25152730, 201344730
    .word 100487915, 804394280
    .word -100487915, -804394280
    .word 39404470, 315428281
    .word -39404470, -315428281
    .word 24452, 195735
    .word -24452, -195735
    .word 29715887, 237872281
    .word -29715887, -237872281
    .word -9684450, -77522916
    .word 9684450, 77522916
    .word -128368279, -1027573409
    .word 128368279, 1027573409
    .word 79799667, 638787218
    .word -79799667, -638787218
    .word 131585323, 1053325479
    .word -131585323, -1053325479
    .word -115797820, -926948321
    .word 115797820, 926948321
    .word 5103938, 40856441
    .word -5103938, -40856441
    .word -51313196, -410756272
    .word 51313196, 410756272
    .word -89434167, -715910290
    .word 89434167, 715910290
    .word -58024697, -464481071
    .word 58024697, 464481071
    .word -30846634, -246923781
    .word 30846634, 246923781
    .word -112263821, -898659063
    .word 112263821, 898659063
    .word 106223555, 850307423
    .word -106223555, -850307423
    .word 113547824, 908937360
    .word -113547824, -908937360
    .word 30757477, 246210090
    .word -30757477, -246210090
    .word -133330088, -1067292123
    .word 133330088, 1067292123
    .word 61357070, 491156336
    .word -61357070, -491156336
    .word -91117633, -729386243
    .word 91117633, 729386243
    .word -7317895, -58578914
    .word 7317895, 58578914
    .word 98856973, 791338776
    .word -98856973, -791338776
    .word 96169823, 769828447
    .word -96169823, -769828447
    .word -118280149, -946819081
    .word 118280149, 946819081
    .word 115262927, 922666564
    .word -115262927, -922666564
    .word -99689019, -797999209
    .word 99689019, 797999209
    .word -86888039, -695528827
    .word 86888039, 695528827
    .word -107601660, -861338996
    .word 107601660, 861338996
    .word -52917712, -423600239
    .word 52917712, 423600239
    .word 122236478, 978489043
    .word -122236478, -978489043
    .word 29068613, 232690926
    .word -29068613, -232690926
    .word 42327400, 338826002
    .word -42327400, -338826002
    .word 106880104, 855563023
    .word -106880104, -855563023
    .word -79690863, -637916255
    .word 79690863, 637916255
    .word 53523321, 428448070
    .word -53523321, -428448070
.Lwntt_constants2:
    .word 268148737, 268148737, 268148737, 268148737
    .word 335831041, 335831041, 335831041, 335831041
    .word 16151571, 16151571, 16151571, 16151571
    .word 258701458, 258701458, 258701458, 258701458
    .word 1263470, 1263470, 1263470, 1263470
    .word 20237136, 20237136, 20237136, 20237136
    .word 54145575, 433627763
    .word -54145576, -433627771
    .quad 68792955284, 0
.Lwntt_open2:
    .word 1, 8
    .word 0, 0
    .word 52786833, 422746204
    .word 0, 0
    .word 103599768, 829684339
    .word 0, 0
    .word 10445540, 83653671
    .word 0, 0
    .word -32302381, -258695363
    .word 0, 0
    .word -2434278, -19495047
    .word 0, 0
    .word 121103774, 969866117
    .word 0, 0
    .word 33316152, 266814203
    .word 0, 0
    .word 123914642, 992377105
    .word 0, 0
    .word -32816910, -262815997
    .word 0, 0
    .word -109557679, -877398592
    .word 0, 0
    .word -55353995, -443305460
    .word 0, 0
    .word -5201183, -41653955
    .word 0, 0
    .word 27457280, 219893110
    .word 0, 0
    .word 48942375, 391957654
    .word 0, 0
    .word -85767724, -686875452
    .word 0, 0
    .word 126708214, 1014749578
    .word 0, 0
    .word -53564055, -428970628
    .word 0, 0
    .word 101540780, 813194823
    .word 0, 0
    .word -58434939, -467979366
    .word 0, 0
    .word -26087, -208919
    .word 0, 0
    .word -106347976, -851693512
    .word 0, 0
    .word -63972407, -512326478
    .word 0, 0
    .word 53685188, 429940729
    .word 0, 0
    .word 119267244, 955158167
    .word 0, 0
    .word 48240483, 386336514
    .word 0, 0
    .word -94266996, -754942331
    .word 0, 0
    .word 48400607, 387618876
    .word 0, 0
    .word 28241319, 226172129
    .word 0, 0
    .word 104186071, 834379779
    .word 0, 0
    .word -101933127, -816336955
    .word 0, 0
    .word 38718820, 310081762
    .word 0, 0
.Lwntt_close2:
    .word 54145575, 433627763
    .word -54145576, -433627771
    .word 1, 8
    .word 0, 0
    .word -38718820, -310081762
    .word 0, 0
    .word 101933127, 816336955
    .word 0, 0
    .word -104186071, -834379779
    .word 0, 0
    .word -28241319, -226172129
    .word 0, 0
    .word -48400607, -387618876
    .word 0, 0
    .word 94266996, 754942331
    .word 0, 0
    .word -48240483, -386336514
    .word 0, 0
    .word -119267244, -955158167
    .word 0, 0
    .word -53685188, -429940729
    .word 0, 0
    .word 63972407, 512326478
    .word 0, 0
    .word 106347976, 851693512
    .word 0, 0
    .word 26087, 208919
    .word 0, 0
    .word 58434939, 467979366
    .word 0, 0
    .word -101540780, -813194823
    .word 0, 0
    .word 53564055, 428970628
    .word 0, 0
    .word -126708214, -1014749578
    .word 0, 0
    .word 85767724, 686875452
    .word 0, 0
    .word -48942375, -391957654
    .word 0, 0
    .word -27457280, -219893110
    .word 0, 0
    .word 5201183, 41653955
    .word 0, 0
    .word 55353995, 443305460
    .word 0, 0
    .word 109557679, 877398592
    .word 0, 0
    .word 32816910, 262815997
    .word 0, 0
    .word -123914642, -992377105
    .word 0, 0
    .word -33316152, -266814203
    .word 0, 0
    .word -121103774, -969866117
    .word 0, 0
    .word 2434278, 19495047
    .word 0, 0
    .word 32302381, 258695363
    .word 0, 0
    .word -10445540, -83653671
    .word 0, 0
    .word -103599768, -829684339
    .word 0, 0
    .word -52786833, -422746204
    .word 0, 0
.Lwntt_f2_layers_16:
    .word 1, 8
    .word -5201183, -41653955
    .word 1, 8
    .word -63972407, -512326478
    .word 126708214, 1014749578
    .word 121103774, 969866117
    .word 119267244, 955158167
    .word -32302381, -258695363
    .word -5201183, -41653955
    .word 103599768, 829684339
    .word 28241319, 226172129
    .word 101540780, 813194823
    .word 126708214, 1014749578
    .word 28241319, 226172129
    .word 119267244, 955158167
    .word 48942375, 391957654
    .word 123914642, 992377105
    .word -101933127, -816336955
    .word 123914642, 992377105
    .word -26087, -208919
    .word -32302381, -258695363
    .word -94266996, -754942331
    .word -26087, -208919
    .word -109557679, -877398592
.Lwntt_i2_layers_16:
    .word 1, 8
    .word 26087, 208919
    .word 1, 8
    .word 109557679, 877398592
    .word -126708214, -1014749578
    .word 94266996, 754942331
    .word -123914642, -992377105
    .word -28241319, -226172129
    .word 26087, 208919
    .word 101933127, 816336955
    .word 32302381, 258695363
    .word -48942375, -391957654
    .word -126708214, -1014749578
    .word 32302381, 258695363
    .word -123914642, -992377105
    .word -101540780, -813194823
    .word -119267244, -955158167
    .word -103599768, -829684339
    .word -119267244, -955158167
    .word 5201183, 41653955
    .word -28241319, -226172129
    .word -121103774, -969866117
    .word 5201183, 41653955
    .word 63972407, 512326478
.Lwntt_radix8_2:
    .word 1, 8
    .word 119267244, 955158167
    .word 126708214, 1014749578
    .word 123914642, 992377105
    .word 1, 8
    .word -123914642, -992377105
    .word -126708214, -1014749578
    .word -119267244, -955158167
.Lwntt_quartic_twists2:
    .word 1, 8
    .word -1, -8
    .word 126708214, 1014749578
    .word -126708214, -1014749578
    .word 119267244, 955158167
    .word -119267244, -955158167
    .word 123914642, 992377105
    .word -123914642, -992377105
    .word -5201183, -41653955
    .word 5201183, 41653955
    .word 28241319, 226172129
    .word -28241319, -226172129
    .word -32302381, -258695363
    .word 32302381, 258695363
    .word -26087, -208919
    .word 26087, 208919
    .word -63972407, -512326478
    .word 63972407, 512326478
    .word 121103774, 969866117
    .word -121103774, -969866117
    .word 48942375, 391957654
    .word -48942375, -391957654
    .word -101933127, -816336955
    .word 101933127, 816336955
    .word 103599768, 829684339
    .word -103599768, -829684339
    .word 101540780, 813194823
    .word -101540780, -813194823
    .word -94266996, -754942331
    .word 94266996, 754942331
    .word -109557679, -877398592
    .word 109557679, 877398592
    .word -55353995, -443305460
    .word 55353995, 443305460
    .word 48400607, 387618876
    .word -48400607, -387618876
    .word 10445540, 83653671
    .word -10445540, -83653671
    .word -58434939, -467979366
    .word 58434939, 467979366
    .word 53685188, 429940729
    .word -53685188, -429940729
    .word 33316152, 266814203
    .word -33316152, -266814203
    .word -85767724, -686875452
    .word 85767724, 686875452
    .word 38718820, 310081762
    .word -38718820, -310081762
    .word 52786833, 422746204
    .word -52786833, -422746204
    .word -53564055, -428970628
    .word 53564055, 428970628
    .word 48240483, 386336514
    .word -48240483, -386336514
    .word -32816910, -262815997
    .word 32816910, 262815997
    .word 27457280, 219893110
    .word -27457280, -219893110
    .word 104186071, 834379779
    .word -104186071, -834379779
    .word -2434278, -19495047
    .word 2434278, 19495047
    .word -106347976, -851693512
    .word 106347976, 851693512
    .word 54145575, 433627763
    .word -54145575, -433627763
    .word -105453169, -844527401
    .word 105453169, 844527401
    .word -82128523, -657730714
    .word 82128523, 657730714
    .word 85208524, 682397068
    .word -85208524, -682397068
    .word 21629129, 173218048
    .word -21629129, -173218048
    .word -118264142, -947124771
    .word 118264142, 947124771
    .word -18926820, -151576461
    .word 18926820, 151576461
    .word 111931491, 896409393
    .word -111931491, -896409393
    .word 79444166, 636232896
    .word -79444166, -636232896
    .word -118754116, -951048754
    .word 118754116, 951048754
    .word -107605263, -861762563
    .word 107605263, 861762563
    .word -82425755, -660111112
    .word 82425755, 660111112
    .word -117516965, -941140963
    .word 117516965, 941140963
    .word 44051318, 352787360
    .word -44051318, -352787360
    .word -16265531, -130263384
    .word 16265531, 130263384
    .word 61629831, 493565831
    .word -61629831, -493565831
    .word -104578028, -837518787
    .word 104578028, 837518787
    .word -48249011, -386404811
    .word 48249011, 386404811
    .word -82892374, -663848056
    .word 82892374, 663848056
    .word 30666664, 245595636
    .word -30666664, -245595636
    .word -61945370, -496092842
    .word 61945370, 496092842
    .word 113581297, 909621954
    .word -113581297, -909621954
    .word 18221521, 145928035
    .word -18221521, -145928035
    .word -18233802, -146026388
    .word 18233802, 146026388
    .word -97231432, -778683176
    .word 97231432, 778683176
    .word -40225175, -322145487
    .word 40225175, 322145487
    .word -1186890, -9505273
    .word 1186890, 9505273
    .word 93693357, 750348312
    .word -93693357, -750348312
    .word -125294675, -1003429174
    .word 125294675, 1003429174
    .word 2866304, 22954950
    .word -2866304, -22954950
    .word -88132344, -705812639
    .word 88132344, 705812639
    .word 57463301, 460197951
    .word -57463301, -460197951
    .word -54145576, -433627771
    .word 54145576, 433627771
    .word -21255045, -170222176
    .word 21255045, 170222176
    .word -37138721, -297427454
    .word 37138721, 297427454
    .word 59025571, 472709474
    .word -59025571, -472709474
    .word -16427946, -131564093
    .word 16427946, 131564093
    .word 90022823, 720952642
    .word -90022823, -720952642
    .word 51229201, 410271824
    .word -51229201, -410271824
    .word -111905404, -896200474
    .word 111905404, 896200474
    .word -15471759, -123906418
    .word 15471759, 123906418
    .word -2349658, -18817363
    .word 2349658, 18817363
    .word 58662888, 469804908
    .word -58662888, -469804908
    .word -83789855, -671035581
    .word 83789855, 671035581
    .word 13917197, 111456624
    .word -13917197, -111456624
    .word 122556639, 981501465
    .word -122556639, -981501465
    .word 110532527, 885205714
    .word -110532527, -885205714
    .word 47927848, 383832760
    .word -47927848, -383832760
    .word -108216714, -866659401
    .word 108216714, 866659401
    .word -151596, -1214065
    .word 151596, 1214065
    .word 72446834, 580194384
    .word -72446834, -580194384
    .word 27768275, 222383731
    .word -27768275, -222383731
    .word 8260182, 66152114
    .word -8260182, -66152114
    .word 121251288, 971047491
    .word -121251288, -971047491
    .word 67546203, 540947416
    .word -67546203, -540947416
    .word -20485018, -164055373
    .word 20485018, 164055373
    .word 44444599, 355936972
    .word -44444599, -355936972
    .word 93789230, 751116116
    .word -93789230, -751116116
    .word -47053593, -376831242
    .word 47053593, 376831242
    .word -60876447, -487532315
    .word 60876447, 487532315
    .word 97837395, 783536064
    .word -97837395, -783536064
    .word -107052375, -857334729
    .word 107052375, 857334729
    .word 90566622, 725307685
    .word -90566622, -725307685
    .word 48884675, 391495561
    .word -48884675, -391495561
.Lwntt_constants3:
    .word 268001281, 268001281, 268001281, 268001281
    .word 3557203969, 3557203969, 3557203969, 3557203969
    .word 13816850, 13816850, 13816850, 13816850
    .word 221427744, 221427744, 221427744, 221427744
    .word 110798817, 110798817, 110798817, 110798817
    .word 1775653063, 1775653063, 1775653063, 1775653063
    .word -82938515, -664583035
    .word 82938514, 664583027
    .quad 68830805603, 0
.Lwntt_open3:
    .word 1, 8
    .word 0, 0
    .word 63691611, 510358356
    .word 0, 0
    .word 89824027, 719756370
    .word 0, 0
    .word -27434834, -219834238
    .word 0, 0
    .word 113144988, 906626307
    .word 0, 0
    .word -114992426, -921429754
    .word 0, 0
    .word 42974139, 344350073
    .word 0, 0
    .word -114582013, -918141131
    .word 0, 0
    .word -132825415, -1064324789
    .word 0, 0
    .word -82396817, -660242431
    .word 0, 0
    .word 60468077, 484528306
    .word 0, 0
    .word -45606919, -365446435
    .word 0, 0
    .word 104483604, 837222980
    .word 0, 0
    .word -26613716, -213254652
    .word 0, 0
    .word -132592097, -1062455221
    .word 0, 0
    .word -86131688, -690169804
    .word 0, 0
    .word -77374537, -619999100
    .word 0, 0
    .word -52396889, -419854196
    .word 0, 0
    .word -4354482, -34892292
    .word 0, 0
    .word 100006439, 801347634
    .word 0, 0
    .word 40829246, 327163131
    .word 0, 0
    .word -28193853, -225916227
    .word 0, 0
    .word -113327283, -908087029
    .word 0, 0
    .word 72261944, 579032095
    .word 0, 0
    .word 96291715, 771581698
    .word 0, 0
    .word -92259979, -739275557
    .word 0, 0
    .word 13824996, 110779145
    .word 0, 0
    .word 102497229, 821306236
    .word 0, 0
    .word -85692171, -686647972
    .word 0, 0
    .word -69386943, -555994826
    .word 0, 0
    .word 133775241, 1071935707
    .word 0, 0
    .word 101346373, 812084472
    .word 0, 0
.Lwntt_close3:
    .word -82938515, -664583035
    .word 82938514, 664583027
    .word 1, 8
    .word 0, 0
    .word -101346373, -812084472
    .word 0, 0
    .word -133775241, -1071935707
    .word 0, 0
    .word 69386943, 555994826
    .word 0, 0
    .word 85692171, 686647972
    .word 0, 0
    .word -102497229, -821306236
    .word 0, 0
    .word -13824996, -110779145
    .word 0, 0
    .word 92259979, 739275557
    .word 0, 0
    .word -96291715, -771581698
    .word 0, 0
    .word -72261944, -579032095
    .word 0, 0
    .word 113327283, 908087029
    .word 0, 0
    .word 28193853, 225916227
    .word 0, 0
    .word -40829246, -327163131
    .word 0, 0
    .word -100006439, -801347634
    .word 0, 0
    .word 4354482, 34892292
    .word 0, 0
    .word 52396889, 419854196
    .word 0, 0
    .word 77374537, 619999100
    .word 0, 0
    .word 86131688, 690169804
    .word 0, 0
    .word 132592097, 1062455221
    .word 0, 0
    .word 26613716, 213254652
    .word 0, 0
    .word -104483604, -837222980
    .word 0, 0
    .word 45606919, 365446435
    .word 0, 0
    .word -60468077, -484528306
    .word 0, 0
    .word 82396817, 660242431
    .word 0, 0
    .word 132825415, 1064324789
    .word 0, 0
    .word 114582013, 918141131
    .word 0, 0
    .word -42974139, -344350073
    .word 0, 0
    .word 114992426, 921429754
    .word 0, 0
    .word -113144988, -906626307
    .word 0, 0
    .word 27434834, 219834238
    .word 0, 0
    .word -89824027, -719756370
    .word 0, 0
    .word -63691611, -510358356
    .word 0, 0
.Lwntt_f3_layers_16:
    .word 1, 8
    .word 104483604, 837222980
    .word 1, 8
    .word -113327283, -908087029
    .word -77374537, -619999100
    .word 42974139, 344350073
    .word 96291715, 771581698
    .word 113144988, 906626307
    .word 104483604, 837222980
    .word 89824027, 719756370
    .word -85692171, -686647972
    .word -4354482, -34892292
    .word -77374537, -619999100
    .word -85692171, -686647972
    .word 96291715, 771581698
    .word -132592097, -1062455221
    .word -132825415, -1064324789
    .word 133775241, 1071935707
    .word -132825415, -1064324789
    .word 40829246, 327163131
    .word 113144988, 906626307
    .word 13824996, 110779145
    .word 40829246, 327163131
    .word 60468077, 484528306
.Lwntt_i3_layers_16:
    .word 1, 8
    .word -40829246, -327163131
    .word 1, 8
    .word -60468077, -484528306
    .word 77374537, 619999100
    .word -13824996, -110779145
    .word 132825415, 1064324789
    .word 85692171, 686647972
    .word -40829246, -327163131
    .word -133775241, -1071935707
    .word -113144988, -906626307
    .word 132592097, 1062455221
    .word 77374537, 619999100
    .word -113144988, -906626307
    .word 132825415, 1064324789
    .word 4354482, 34892292
    .word -96291715, -771581698
    .word -89824027, -719756370
    .word -96291715, -771581698
    .word -104483604, -837222980
    .word 85692171, 686647972
    .word -42974139, -344350073
    .word -104483604, -837222980
    .word 113327283, 908087029
.Lwntt_radix8_3:
    .word 1, 8
    .word 96291715, 771581698
    .word -77374537, -619999100
    .word -132825415, -1064324789
    .word 1, 8
    .word 132825415, 1064324789
    .word 77374537, 619999100
    .word -96291715, -771581698
.Lwntt_quartic_twists3:
    .word 1, 8
    .word -1, -8
    .word -77374537, -619999100
    .word 77374537, 619999100
    .word 96291715, 771581698
    .word -96291715, -771581698
    .word -132825415, -1064324789
    .word 132825415, 1064324789
    .word 104483604, 837222980
    .word -104483604, -837222980
    .word -85692171, -686647972
    .word 85692171, 686647972
    .word 113144988, 906626307
    .word -113144988, -906626307
    .word 40829246, 327163131
    .word -40829246, -327163131
    .word -113327283, -908087029
    .word 113327283, 908087029
    .word 42974139, 344350073
    .word -42974139, -344350073
    .word -132592097, -1062455221
    .word 132592097, 1062455221
    .word 133775241, 1071935707
    .word -133775241, -1071935707
    .word 89824027, 719756370
    .word -89824027, -719756370
    .word -4354482, -34892292
    .word 4354482, 34892292
    .word 13824996, 110779145
    .word -13824996, -110779145
    .word 60468077, 484528306
    .word -60468077, -484528306
    .word -45606919, -365446435
    .word 45606919, 365446435
    .word 102497229, 821306236
    .word -102497229, -821306236
    .word -27434834, -219834238
    .word 27434834, 219834238
    .word 100006439, 801347634
    .word -100006439, -801347634
    .word 72261944, 579032095
    .word -72261944, -579032095
    .word -114582013, -918141131
    .word 114582013, 918141131
    .word -86131688, -690169804
    .word 86131688, 690169804
    .word 101346373, 812084472
    .word -101346373, -812084472
    .word 63691611, 510358356
    .word -63691611, -510358356
    .word -52396889, -419854196
    .word 52396889, 419854196
    .word -92259979, -739275557
    .word 92259979, 739275557
    .word -82396817, -660242431
    .word 82396817, 660242431
    .word -26613716, -213254652
    .word 26613716, 213254652
    .word -69386943, -555994826
    .word 69386943, 555994826
    .word -114992426, -921429754
    .word 114992426, 921429754
    .word -28193853, -225916227
    .word 28193853, 225916227
    .word -82938515, -664583035
    .word 82938515, 664583035
    .word -68136909, -545978353
    .word 68136909, 545978353
    .word -3802651, -30470492
    .word 3802651, 30470492
    .word -61863635, -495710857
    .word 61863635, 495710857
    .word 67018383, 537015648
    .word -67018383, -537015648
    .word -37238102, -298387436
    .word 37238102, 298387436
    .word -102138894, -818434911
    .word 102138894, 818434911
    .word 22203041, 177912088
    .word -22203041, -177912088
    .word 86463204, 692826228
    .word -86463204, -692826228
    .word -59747393, -478753493
    .word 59747393, 478753493
    .word -77811800, -623502871
    .word 77811800, 623502871
    .word 4456228, 35707578
    .word -4456228, -35707578
    .word 58403590, 467985653
    .word -58403590, -467985653
    .word 32419126, 259773172
    .word -32419126, -259773172
    .word 82547890, 661452973
    .word -82547890, -661452973
    .word 116185197, 930987381
    .word -116185197, -930987381
    .word 55551285, 445130246
    .word -55551285, -445130246
    .word -27711217, -222048884
    .word 27711217, 222048884
    .word 83190516, 666602309
    .word -83190516, -666602309
    .word 40637527, 325626894
    .word -40637527, -325626894
    .word 116561947, 934006264
    .word -116561947, -934006264
    .word 95974292, 769038200
    .word -95974292, -769038200
    .word 119821376, 960123939
    .word -119821376, -960123939
    .word -4328213, -34681799
    .word 4328213, 34681799
    .word 123084696, 986272793
    .word -123084696, -986272793
    .word 64485659, 516721031
    .word -64485659, -516721031
    .word 77399435, 620198607
    .word -77399435, -620198607
    .word -78014397, -625126273
    .word 78014397, 625126273
    .word 117148218, 938704030
    .word -117148218, -938704030
    .word 81617387, 653996889
    .word -81617387, -653996889
    .word 30029896, 240628367
    .word -30029896, -240628367
    .word 99008087, 793347879
    .word -99008087, -793347879
    .word 82938514, 664583027
    .word -82938514, -664583027
    .word -122489835, -981506196
    .word 122489835, 981506196
    .word -92489064, -741111206
    .word 92489064, 741111206
    .word -73312231, -587448003
    .word 73312231, 587448003
    .word 96499294, 773245020
    .word -96499294, -773245020
    .word 122930273, 985035408
    .word -122930273, -985035408
    .word -11006094, -88191395
    .word 11006094, 88191395
    .word -63032287, -505075219
    .word 63032287, 505075219
    .word 26864079, 215260801
    .word -26864079, -215260801
    .word 16773254, 134403420
    .word -16773254, -134403420
    .word -57597384, -461525556
    .word 57597384, 461525556
    .word 129769812, 1039840363
    .word -129769812, -1039840363
    .word 119773664, 959741625
    .word -119773664, -959741625
    .word -28064644, -224880881
    .word 28064644, 224880881
    .word -96372886, -772232118
    .word 96372886, 772232118
    .word 91348007, 731967961
    .word -91348007, -731967961
    .word -9944366, -79683811
    .word 9944366, 79683811
    .word -74786012, -599257352
    .word 74786012, 599257352
    .word -55755682, -446768071
    .word 55755682, 446768071
    .word 127357315, 1020509120
    .word -127357315, -1020509120
    .word 79177390, 634445290
    .word -79177390, -634445290
    .word 18607721, 149102931
    .word -18607721, -149102931
    .word -33689688, -269954135
    .word 33689688, 269954135
    .word -97018160, -777402673
    .word 97018160, 777402673
    .word 81224974, 650852499
    .word -81224974, -650852499
    .word -12088770, -96866835
    .word 12088770, 96866835
    .word 14860544, 119076950
    .word -14860544, -119076950
    .word -107590067, -862114945
    .word 107590067, 862114945
    .word -90534502, -725449378
    .word 90534502, 725449378
    .word -12230444, -98002063
    .word 12230444, 98002063
    .word 84962530, 680801387
    .word -84962530, -680801387
    .word -70814234, -567431652
    .word 70814234, 567431652
.Lwntt_constants4:
    .word 267804673, 267804673, 267804673, 267804673
    .word 2483658753, 2483658753, 2483658753, 2483658753
    .word 180151082, 180151082, 180151082, 180151082
    .word 2889206514, 2889206514, 2889206514, 2889206514
    .word 85579023, 85579023, 85579023, 85579023
    .word 1372489512, 1372489512, 1372489512, 1372489512
    .word -123069909, -986878288
    .word 123069908, 986878280
    .quad 68881337533, 0
.Lwntt_open4:
    .word 1, 8
    .word 0, 0
    .word 103795731, 832321679
    .word 0, 0
    .word -51384243, -412042181
    .word 0, 0
    .word -27716441, -222253791
    .word 0, 0
    .word 61032103, 489406857
    .word 0, 0
    .word -125230913, -1004207040
    .word 0, 0
    .word -84254768, -675625763
    .word 0, 0
    .word 87778518, 703882161
    .word 0, 0
    .word -95746923, -767779551
    .word 0, 0
    .word 19133030, 153424765
    .word 0, 0
    .word 125894263, 1009526339
    .word 0, 0
    .word -133180645, -1067954693
    .word 0, 0
    .word -85602199, -686430601
    .word 0, 0
    .word 11174958, 89610235
    .word 0, 0
    .word 12853428, 103069622
    .word 0, 0
    .word 113686905, 911637451
    .word 0, 0
    .word -33916982, -271974956
    .word 0, 0
    .word -95481403, -765650387
    .word 0, 0
    .word 82729720, 663396642
    .word 0, 0
    .word -109241112, -875987335
    .word 0, 0
    .word -131624308, -1055474671
    .word 0, 0
    .word -66781817, -535512911
    .word 0, 0
    .word -108418981, -869394795
    .word 0, 0
    .word 7689060, 61657366
    .word 0, 0
    .word -65525938, -525442214
    .word 0, 0
    .word -8529912, -68400026
    .word 0, 0
    .word -42960193, -344491046
    .word 0, 0
    .word 17301820, 138740580
    .word 0, 0
    .word 33944773, 272197808
    .word 0, 0
    .word -109295932, -876426928
    .word 0, 0
    .word 100094176, 802639490
    .word 0, 0
    .word 47868829, 383852628
    .word 0, 0
.Lwntt_close4:
    .word -123069909, -986878288
    .word 123069908, 986878280
    .word 1, 8
    .word 0, 0
    .word -47868829, -383852628
    .word 0, 0
    .word -100094176, -802639490
    .word 0, 0
    .word 109295932, 876426928
    .word 0, 0
    .word -33944773, -272197808
    .word 0, 0
    .word -17301820, -138740580
    .word 0, 0
    .word 42960193, 344491046
    .word 0, 0
    .word 8529912, 68400026
    .word 0, 0
    .word 65525938, 525442214
    .word 0, 0
    .word -7689060, -61657366
    .word 0, 0
    .word 108418981, 869394795
    .word 0, 0
    .word 66781817, 535512911
    .word 0, 0
    .word 131624308, 1055474671
    .word 0, 0
    .word 109241112, 875987335
    .word 0, 0
    .word -82729720, -663396642
    .word 0, 0
    .word 95481403, 765650387
    .word 0, 0
    .word 33916982, 271974956
    .word 0, 0
    .word -113686905, -911637451
    .word 0, 0
    .word -12853428, -103069622
    .word 0, 0
    .word -11174958, -89610235
    .word 0, 0
    .word 85602199, 686430601
    .word 0, 0
    .word 133180645, 1067954693
    .word 0, 0
    .word -125894263, -1009526339
    .word 0, 0
    .word -19133030, -153424765
    .word 0, 0
    .word 95746923, 767779551
    .word 0, 0
    .word -87778518, -703882161
    .word 0, 0
    .word 84254768, 675625763
    .word 0, 0
    .word 125230913, 1004207040
    .word 0, 0
    .word -61032103, -489406857
    .word 0, 0
    .word 27716441, 222253791
    .word 0, 0
    .word 51384243, 412042181
    .word 0, 0
    .word -103795731, -832321679
    .word 0, 0
.Lwntt_f4_layers_16:
    .word 1, 8
    .word -85602199, -686430601
    .word 1, 8
    .word -108418981, -869394795
    .word -33916982, -271974956
    .word -84254768, -675625763
    .word -65525938, -525442214
    .word 61032103, 489406857
    .word -85602199, -686430601
    .word -51384243, -412042181
    .word 33944773, 272197808
    .word 82729720, 663396642
    .word -33916982, -271974956
    .word 33944773, 272197808
    .word -65525938, -525442214
    .word 12853428, 103069622
    .word -95746923, -767779551
    .word 100094176, 802639490
    .word -95746923, -767779551
    .word -131624308, -1055474671
    .word 61032103, 489406857
    .word -42960193, -344491046
    .word -131624308, -1055474671
    .word 125894263, 1009526339
.Lwntt_i4_layers_16:
    .word 1, 8
    .word 131624308, 1055474671
    .word 1, 8
    .word -125894263, -1009526339
    .word 33916982, 271974956
    .word 42960193, 344491046
    .word 95746923, 767779551
    .word -33944773, -272197808
    .word 131624308, 1055474671
    .word -100094176, -802639490
    .word -61032103, -489406857
    .word -12853428, -103069622
    .word 33916982, 271974956
    .word -61032103, -489406857
    .word 95746923, 767779551
    .word -82729720, -663396642
    .word 65525938, 525442214
    .word 51384243, 412042181
    .word 65525938, 525442214
    .word 85602199, 686430601
    .word -33944773, -272197808
    .word 84254768, 675625763
    .word 85602199, 686430601
    .word 108418981, 869394795
.Lwntt_radix8_4:
    .word 1, 8
    .word -65525938, -525442214
    .word -33916982, -271974956
    .word -95746923, -767779551
    .word 1, 8
    .word 95746923, 767779551
    .word 33916982, 271974956
    .word 65525938, 525442214
.Lwntt_quartic_twists4:
    .word 1, 8
    .word -1, -8
    .word -33916982, -271974956
    .word 33916982, 271974956
    .word -65525938, -525442214
    .word 65525938, 525442214
    .word -95746923, -767779551
    .word 95746923, 767779551
    .word -85602199, -686430601
    .word 85602199, 686430601
    .word 33944773, 272197808
    .word -33944773, -272197808
    .word 61032103, 489406857
    .word -61032103, -489406857
    .word -131624308, -1055474671
    .word 131624308, 1055474671
    .word -108418981, -869394795
    .word 108418981, 869394795
    .word -84254768, -675625763
    .word 84254768, 675625763
    .word 12853428, 103069622
    .word -12853428, -103069622
    .word 100094176, 802639490
    .word -100094176, -802639490
    .word -51384243, -412042181
    .word 51384243, 412042181
    .word 82729720, 663396642
    .word -82729720, -663396642
    .word -42960193, -344491046
    .word 42960193, 344491046
    .word 125894263, 1009526339
    .word -125894263, -1009526339
    .word -133180645, -1067954693
    .word 133180645, 1067954693
    .word 17301820, 138740580
    .word -17301820, -138740580
    .word -27716441, -222253791
    .word 27716441, 222253791
    .word -109241112, -875987335
    .word 109241112, 875987335
    .word 7689060, 61657366
    .word -7689060, -61657366
    .word 87778518, 703882161
    .word -87778518, -703882161
    .word 113686905, 911637451
    .word -113686905, -911637451
    .word 47868829, 383852628
    .word -47868829, -383852628
    .word 103795731, 832321679
    .word -103795731, -832321679
    .word -95481403, -765650387
    .word 95481403, 765650387
    .word -8529912, -68400026
    .word 8529912, 68400026
    .word 19133030, 153424765
    .word -19133030, -153424765
    .word 11174958, 89610235
    .word -11174958, -89610235
    .word -109295932, -876426928
    .word 109295932, 876426928
    .word -125230913, -1004207040
    .word 125230913, 1004207040
    .word -66781817, -535512911
    .word 66781817, 535512911
    .word -123069909, -986878288
    .word 123069909, 986878288
    .word 124792279, 1000689702
    .word -124792279, -1000689702
    .word 65235739, 523115154
    .word -65235739, -523115154
    .word -122945101, -985877472
    .word 122945101, 985877472
    .word 91359570, 732598055
    .word -91359570, -732598055
    .word 40650258, 325968040
    .word -40650258, -325968040
    .word 50048018, 401327203
    .word -50048018, -401327203
    .word 51731440, 414826299
    .word -51731440, -414826299
    .word -95656940, -767057991
    .word 95656940, 767057991
    .word 15788140, 126602617
    .word -15788140, -126602617
    .word 35006386, 280710716
    .word -35006386, -280710716
    .word -17320244, -138888319
    .word 17320244, 138888319
    .word -8487426, -68059337
    .word 8487426, 68059337
    .word 79181191, 634941545
    .word -79181191, -634941545
    .word 66897237, 536438446
    .word -66897237, -536438446
    .word -54583439, -437696032
    .word 54583439, 437696032
    .word 117690405, 943740889
    .word -117690405, -943740889
    .word 20611057, 165276832
    .word -20611057, -165276832
    .word -117083218, -938871952
    .word 117083218, 938871952
    .word -59611664, -478016579
    .word 59611664, 478016579
    .word -85379945, -684648381
    .word 85379945, 684648381
    .word 14962949, 119985540
    .word -14962949, -119985540
    .word -122674409, -983706835
    .word 122674409, 983706835
    .word 26677176, 213920088
    .word -26677176, -213920088
    .word -111908070, -897373252
    .word 111908070, 897373252
    .word -118983321, -954108580
    .word 118983321, 954108580
    .word -78214882, -627192865
    .word 78214882, 627192865
    .word -89760451, -719774971
    .word 89760451, 719774971
    .word -74720223, -599169743
    .word 74720223, 599169743
    .word 97477500, 781656776
    .word -97477500, -781656776
    .word 10379628, 83232608
    .word -10379628, -83232608
    .word -77299143, -619849698
    .word 77299143, 619849698
    .word 123069908, 986878280
    .word -123069908, -986878280
    .word -90875297, -728714746
    .word 90875297, 728714746
    .word 290199, 2327060
    .word -290199, -2327060
    .word -49112649, -393826625
    .word 49112649, 393826625
    .word -5757371, -46167455
    .word 5757371, 46167455
    .word -74595031, -598165848
    .word 74595031, 598165848
    .word -111080121, -890734059
    .word 111080121, 890734059
    .word 79892868, 640648371
    .word -79892868, -640648371
    .word -63728752, -511030862
    .word 63728752, 511030862
    .word 68466628, 549023146
    .word -68466628, -549023146
    .word -47859814, -383780338
    .word 47859814, 383780338
    .word -82773932, -663751172
    .word 82773932, 663751172
    .word 59871669, 480101518
    .word -59871669, -480101518
    .word 105893762, 849145460
    .word -105893762, -849145460
    .word -23937044, -191947400
    .word 23937044, 191947400
    .word -71310824, -571830307
    .word 71310824, 571830307
    .word 15490240, 124213804
    .word -15490240, -124213804
    .word -37912877, -304017411
    .word 37912877, 304017411
    .word -123005014, -986357905
    .word 123005014, 986357905
    .word -98951897, -793479734
    .word 98951897, 793479734
    .word 77690885, 622991015
    .word -77690885, -622991015
    .word -102741467, -823867701
    .word 102741467, 823867701
    .word 8987504, 72069384
    .word -8987504, -72069384
    .word -74546005, -597772716
    .word 74546005, 597772716
    .word 8112339, 65051573
    .word -8112339, -65051573
    .word -53339949, -427724681
    .word 53339949, 427724681
    .word 86744794, 695592891
    .word -86744794, -695592891
    .word 70627421, 566350206
    .word -70627421, -566350206
    .word 63545265, 509559508
    .word -63545265, -509559508
    .word 11818432, 94770152
    .word -11818432, -94770152
    .word 114851285, 920974432
    .word -114851285, -920974432
    .word -123723713, -992121039
    .word 123723713, 992121039
.Lwntt_crt:
    .word -1305354356, -1482457157, 917241799, 1101610966
    .word 764008419, -1371787590, -368471282, 384615361
    .word -121491042, -72113524, -59593871, -43931396
    .word 12386280, 18751056, -25117467, 267804673
    .word 8, 524288, 0, 0
.section .note.GNU-stack,"",%progbits
