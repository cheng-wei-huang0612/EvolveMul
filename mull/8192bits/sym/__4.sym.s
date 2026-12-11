// @id: mull_8192bits__4
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_8192bits__2
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b8 u8 l29 columns tile-ranges ld4 join-scale scale-tail pack4 paircarry shift vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v28, v29, v30, v31
// Digits: 256 unsigned radix-2^32; transform length: 512.
// @wide-ntt-neon-pool: d8-d15
// Modulus 33538049; root 16712099; maximum spectrum magnitude 339539744; normalize sum after spans 32.
// Modulus 33540097; root 6041499; maximum spectrum magnitude 339040512; normalize sum after spans 32.
// Modulus 33550337; root 8433925; maximum spectrum magnitude 336543376; normalize sum after spans 32.

.text
.p2align 6
.global mul8192
.type mul8192, %function
mul8192:
    str x30, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #2, lsl #12
    add x3, sp, #0
    add x4, x3, #2048
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f0_16
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f0_16
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_i0_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_i0_128
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #2048
    mov x9, #128
    adr x7, .Lwntt_i0_pair512
    bl .Lwntt_join_scaled
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f1_16
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f1_16
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_i1_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_i1_128
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #1, lsl #12
    mov x9, #128
    adr x7, .Lwntt_i1_pair512
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f2_16
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward_reduced
    mov x5, x4
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_f2_16
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #8
    adr x7, .Lwntt_i2_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #4
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #2
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #1024
    mov x9, #1
    adr x7, .Lwntt_i2_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x8, x4
    mov x9, #128
    adr x7, .Lwntt_i2_pair512
    bl .Lwntt_join_fused
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    add x8, x4, #2048
    add x6, x4, #1, lsl #12
    mov x9, #2048
    bl .Lwntt_pack
    b .Lwntt_restore
.Lwntt_partition0:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
slothy_zone0_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ushr v<high_digit_2>.4s, v<input_1>.4s, #25
    and v<and_3>.16b, v<input_1>.16b, v26.16b
    mla v<and_3>.4s, v<high_digit_2>.4s, v25.4s
    ldr q<input_4>, [x5, #512] // @slothy:reads=[ntt_x5_512]
    ushr v<high_digit_5>.4s, v<input_4>.4s, #25
    and v<and_6>.16b, v<input_4>.16b, v26.16b
    mla v<and_6>.4s, v<high_digit_5>.4s, v25.4s
    ldp q<load_lo_7>, q<load_hi_8>, [x7, #0]
    ldp q<load_lo_9>, q<load_hi_10>, [x7, #32]
    ldp q<load_lo_11>, q<load_hi_12>, [x7, #64]
    mul v<mul_13>.4s, v<and_3>.4s, v<load_lo_7>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<and_3>.4s, v<load_hi_8>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    mul v<mul_15>.4s, v<and_6>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_16>.4s, v<and_6>.4s, v<load_hi_10>.4s
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<and_3>.4s, v<and_6>.4s
    sub v<sub_18>.4s, v<and_3>.4s, v<and_6>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_12>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<mul_13>.4s, v<mul_15>.4s
    sub v<sub_22>.4s, v<mul_13>.4s, v<mul_15>.4s
    mul v<mul_23>.4s, v<sub_22>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<sub_22>.4s, v<load_hi_12>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    zip1 v<zip1_25>.4s, v<add_17>.4s, v<mul_19>.4s
    zip2 v<zip2_26>.4s, v<add_17>.4s, v<mul_19>.4s
    zip1 v<zip1_27>.4s, v<add_21>.4s, v<mul_23>.4s
    zip2 v<zip2_28>.4s, v<add_21>.4s, v<mul_23>.4s
    zip1 v<zip1_29>.2d, v<zip1_25>.2d, v<zip1_27>.2d
    zip2 v<zip2_30>.2d, v<zip1_25>.2d, v<zip1_27>.2d
    zip1 v<zip1_31>.2d, v<zip2_26>.2d, v<zip2_28>.2d
    zip2 v<zip2_32>.2d, v<zip2_26>.2d, v<zip2_28>.2d
    str q<zip1_29>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<zip2_30>, [x6, #16] // @slothy:writes=[ntt_x6_16]
    str q<zip1_31>, [x6, #32] // @slothy:writes=[ntt_x6_32]
    str q<zip2_32>, [x6, #48] // @slothy:writes=[ntt_x6_48]
slothy_zone0_end:
    add x5, x5, #16
    add x6, x6, #64
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_partition0
    ret
.Lwntt_join_fused:

    // Return to natural coefficient order while performing the final two inverse layers.
slothy_zone1_begin:
    ld4 {v<quadrant_1>.4s, v<quadrant_2>.4s, v<quadrant_3>.4s, v<quadrant_4>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16,ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_5>, q<load_hi_6>, [x7, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x7, #32]
    ldp q<load_lo_9>, q<load_hi_10>, [x7, #64]
    mul v<mul_11>.4s, v<quadrant_2>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<quadrant_2>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    add v<add_13>.4s, v<quadrant_1>.4s, v<mul_11>.4s
    sub v<sub_14>.4s, v<quadrant_1>.4s, v<mul_11>.4s
    mul v<mul_15>.4s, v<quadrant_4>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_16>.4s, v<quadrant_4>.4s, v<load_hi_10>.4s
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<quadrant_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<quadrant_3>.4s, v<mul_15>.4s
    mul v<mul_19>.4s, v<add_13>.4s, v30.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<add_13>.4s, v31.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    mul v<mul_21>.4s, v<sub_14>.4s, v30.4s
    sqrdmulh v<sqrdmulh_22>.4s, v<sub_14>.4s, v31.4s
    mls v<mul_21>.4s, v<sqrdmulh_22>.4s, v28.4s
    mul v<mul_23>.4s, v<add_17>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<add_17>.4s, v<load_hi_6>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<mul_19>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<mul_19>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<sub_18>.4s, v<load_lo_7>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<sub_18>.4s, v<load_hi_8>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<mul_21>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<mul_21>.4s, v<mul_27>.4s
    str q<add_25>, [x8] // @slothy:writes=[ntt_x8_0]
    str q<add_29>, [x8, #512] // @slothy:writes=[ntt_x8_512]
    str q<sub_26>, [x8, #1024] // @slothy:writes=[ntt_x8_1024]
    str q<sub_30>, [x8, #1536] // @slothy:writes=[ntt_x8_1536]
slothy_zone1_end:
    add x5, x5, #64
    add x8, x8, #16
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_join_fused
    ret
.Lwntt_join_scaled:

    // Return to natural coefficient order while performing the final two inverse layers.
slothy_zone2_begin:
    ld4 {v<quadrant_1>.4s, v<quadrant_2>.4s, v<quadrant_3>.4s, v<quadrant_4>.4s}, [x5] // @slothy:reads=[ntt_x5_0,ntt_x5_16,ntt_x5_32,ntt_x5_48]
    ldp q<load_lo_5>, q<load_hi_6>, [x7, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x7, #32]
    ldp q<load_lo_9>, q<load_hi_10>, [x7, #64]
    mul v<mul_11>.4s, v<quadrant_2>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<quadrant_2>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    add v<add_13>.4s, v<quadrant_1>.4s, v<mul_11>.4s
    sub v<sub_14>.4s, v<quadrant_1>.4s, v<mul_11>.4s
    mul v<mul_15>.4s, v<quadrant_4>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_16>.4s, v<quadrant_4>.4s, v<load_hi_10>.4s
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<quadrant_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<quadrant_3>.4s, v<mul_15>.4s
    mul v<mul_19>.4s, v<add_17>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<add_17>.4s, v<load_hi_6>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_13>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_13>.4s, v<mul_19>.4s
    mul v<mul_23>.4s, v<sub_18>.4s, v<load_lo_7>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<sub_18>.4s, v<load_hi_8>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<sub_14>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<sub_14>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<add_21>.4s, v30.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<add_21>.4s, v31.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    sshr v<sign_29>.4s, v<mul_27>.4s, #31
    and v<and_30>.16b, v<sign_29>.16b, v28.16b
    add v<add_31>.4s, v<mul_27>.4s, v<and_30>.4s
    str q<add_31>, [x8] // @slothy:writes=[ntt_x8_0]
    mul v<mul_32>.4s, v<add_25>.4s, v30.4s
    sqrdmulh v<sqrdmulh_33>.4s, v<add_25>.4s, v31.4s
    mls v<mul_32>.4s, v<sqrdmulh_33>.4s, v28.4s
    sshr v<sign_34>.4s, v<mul_32>.4s, #31
    and v<and_35>.16b, v<sign_34>.16b, v28.16b
    add v<add_36>.4s, v<mul_32>.4s, v<and_35>.4s
    str q<add_36>, [x8, #512] // @slothy:writes=[ntt_x8_512]
    mul v<mul_37>.4s, v<sub_22>.4s, v30.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_22>.4s, v31.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    sshr v<sign_39>.4s, v<mul_37>.4s, #31
    and v<and_40>.16b, v<sign_39>.16b, v28.16b
    add v<add_41>.4s, v<mul_37>.4s, v<and_40>.4s
    str q<add_41>, [x8, #1024] // @slothy:writes=[ntt_x8_1024]
    mul v<mul_42>.4s, v<sub_26>.4s, v30.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<sub_26>.4s, v31.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    sshr v<sign_44>.4s, v<mul_42>.4s, #31
    and v<and_45>.16b, v<sign_44>.16b, v28.16b
    add v<add_46>.4s, v<mul_42>.4s, v<and_45>.4s
    str q<add_46>, [x8, #1536] // @slothy:writes=[ntt_x8_1536]
slothy_zone2_end:
    add x5, x5, #64
    add x8, x8, #16
    add x7, x7, #96
    subs x9, x9, #4
    b.ne .Lwntt_join_scaled
    ret
.Lwntt_forward:
    mov x12, x7
.Lwntt_forward_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_forward_loop:

    // Reuse one twiddle across the four parallel quadrants.
slothy_zone3_begin:
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    add v<add_4>.4s, v<input_2>.4s, v<input_3>.4s
    sub v<sub_5>.4s, v<input_2>.4s, v<input_3>.4s
    mul v<column_product_6>.4s, v<sub_5>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_7>.4s, v<sub_5>.4s, v<input_1>.s[1]
    mls v<column_product_6>.4s, v<column_quotient_7>.4s, v28.4s
    str q<add_4>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<column_product_6>, [x8] // @slothy:writes=[ntt_x8_0]
    ldr q<input_8>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_9>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    add v<add_10>.4s, v<input_8>.4s, v<input_9>.4s
    sub v<sub_11>.4s, v<input_8>.4s, v<input_9>.4s
    mul v<column_product_12>.4s, v<sub_11>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_13>.4s, v<sub_11>.4s, v<input_1>.s[3]
    mls v<column_product_12>.4s, v<column_quotient_13>.4s, v28.4s
    str q<add_10>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<column_product_12>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    ldr q<input_14>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_15>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_16>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    add v<add_17>.4s, v<input_15>.4s, v<input_16>.4s
    sub v<sub_18>.4s, v<input_15>.4s, v<input_16>.4s
    mul v<column_product_19>.4s, v<sub_18>.4s, v<input_14>.s[0]
    sqrdmulh v<column_quotient_20>.4s, v<sub_18>.4s, v<input_14>.s[1]
    mls v<column_product_19>.4s, v<column_quotient_20>.4s, v28.4s
    str q<add_17>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<column_product_19>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    ldr q<input_21>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_22>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_23>.4s, v<input_21>.4s, v<input_22>.4s
    sub v<sub_24>.4s, v<input_21>.4s, v<input_22>.4s
    mul v<column_product_25>.4s, v<sub_24>.4s, v<input_14>.s[2]
    sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_14>.s[3]
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    str q<add_23>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<column_product_25>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    ldr q<input_27>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_28>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_29>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    add v<add_30>.4s, v<input_28>.4s, v<input_29>.4s
    sub v<sub_31>.4s, v<input_28>.4s, v<input_29>.4s
    mul v<column_product_32>.4s, v<sub_31>.4s, v<input_27>.s[0]
    sqrdmulh v<column_quotient_33>.4s, v<sub_31>.4s, v<input_27>.s[1]
    mls v<column_product_32>.4s, v<column_quotient_33>.4s, v28.4s
    str q<add_30>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<column_product_32>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    ldr q<input_34>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_35>, [x8, #80] // @slothy:reads=[ntt_x8_80]
    add v<add_36>.4s, v<input_34>.4s, v<input_35>.4s
    sub v<sub_37>.4s, v<input_34>.4s, v<input_35>.4s
    mul v<column_product_38>.4s, v<sub_37>.4s, v<input_27>.s[2]
    sqrdmulh v<column_quotient_39>.4s, v<sub_37>.4s, v<input_27>.s[3]
    mls v<column_product_38>.4s, v<column_quotient_39>.4s, v28.4s
    str q<add_36>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<column_product_38>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    ldr q<input_40>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_41>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_42>, [x8, #96] // @slothy:reads=[ntt_x8_96]
    add v<add_43>.4s, v<input_41>.4s, v<input_42>.4s
    sub v<sub_44>.4s, v<input_41>.4s, v<input_42>.4s
    mul v<column_product_45>.4s, v<sub_44>.4s, v<input_40>.s[0]
    sqrdmulh v<column_quotient_46>.4s, v<sub_44>.4s, v<input_40>.s[1]
    mls v<column_product_45>.4s, v<column_quotient_46>.4s, v28.4s
    str q<add_43>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<column_product_45>, [x8, #96] // @slothy:writes=[ntt_x8_96]
    ldr q<input_47>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_48>, [x8, #112] // @slothy:reads=[ntt_x8_112]
    add v<add_49>.4s, v<input_47>.4s, v<input_48>.4s
    sub v<sub_50>.4s, v<input_47>.4s, v<input_48>.4s
    mul v<column_product_51>.4s, v<sub_50>.4s, v<input_40>.s[2]
    sqrdmulh v<column_quotient_52>.4s, v<sub_50>.4s, v<input_40>.s[3]
    mls v<column_product_51>.4s, v<column_quotient_52>.4s, v28.4s
    str q<add_49>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<column_product_51>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone3_end:
    add x5, x5, #128
    add x8, x8, #128
    add x7, x7, #64
    subs x10, x10, #128
    b.ne .Lwntt_forward_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_forward_group
    ret
.Lwntt_forward_reduced:
    mov x12, x7
.Lwntt_forward_reduced_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_forward_reduced_loop:

    // Reuse one twiddle across the four parallel quadrants.
slothy_zone4_begin:
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    add v<add_4>.4s, v<input_2>.4s, v<input_3>.4s
    sub v<sub_5>.4s, v<input_2>.4s, v<input_3>.4s
    mul v<column_product_6>.4s, v<sub_5>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_7>.4s, v<sub_5>.4s, v<input_1>.s[1]
    mls v<column_product_6>.4s, v<column_quotient_7>.4s, v28.4s
    srshr v<reduce_quotient_8>.4s, v<add_4>.4s, #25
    mls v<add_4>.4s, v<reduce_quotient_8>.4s, v28.4s
    str q<add_4>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<column_product_6>, [x8] // @slothy:writes=[ntt_x8_0]
    ldr q<input_9>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_10>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    add v<add_11>.4s, v<input_9>.4s, v<input_10>.4s
    sub v<sub_12>.4s, v<input_9>.4s, v<input_10>.4s
    mul v<column_product_13>.4s, v<sub_12>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_14>.4s, v<sub_12>.4s, v<input_1>.s[3]
    mls v<column_product_13>.4s, v<column_quotient_14>.4s, v28.4s
    srshr v<reduce_quotient_15>.4s, v<add_11>.4s, #25
    mls v<add_11>.4s, v<reduce_quotient_15>.4s, v28.4s
    str q<add_11>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<column_product_13>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    ldr q<input_16>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_17>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_18>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    add v<add_19>.4s, v<input_17>.4s, v<input_18>.4s
    sub v<sub_20>.4s, v<input_17>.4s, v<input_18>.4s
    mul v<column_product_21>.4s, v<sub_20>.4s, v<input_16>.s[0]
    sqrdmulh v<column_quotient_22>.4s, v<sub_20>.4s, v<input_16>.s[1]
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    srshr v<reduce_quotient_23>.4s, v<add_19>.4s, #25
    mls v<add_19>.4s, v<reduce_quotient_23>.4s, v28.4s
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<column_product_21>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    ldr q<input_24>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_25>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_26>.4s, v<input_24>.4s, v<input_25>.4s
    sub v<sub_27>.4s, v<input_24>.4s, v<input_25>.4s
    mul v<column_product_28>.4s, v<sub_27>.4s, v<input_16>.s[2]
    sqrdmulh v<column_quotient_29>.4s, v<sub_27>.4s, v<input_16>.s[3]
    mls v<column_product_28>.4s, v<column_quotient_29>.4s, v28.4s
    srshr v<reduce_quotient_30>.4s, v<add_26>.4s, #25
    mls v<add_26>.4s, v<reduce_quotient_30>.4s, v28.4s
    str q<add_26>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<column_product_28>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    ldr q<input_31>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_32>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_33>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    add v<add_34>.4s, v<input_32>.4s, v<input_33>.4s
    sub v<sub_35>.4s, v<input_32>.4s, v<input_33>.4s
    mul v<column_product_36>.4s, v<sub_35>.4s, v<input_31>.s[0]
    sqrdmulh v<column_quotient_37>.4s, v<sub_35>.4s, v<input_31>.s[1]
    mls v<column_product_36>.4s, v<column_quotient_37>.4s, v28.4s
    srshr v<reduce_quotient_38>.4s, v<add_34>.4s, #25
    mls v<add_34>.4s, v<reduce_quotient_38>.4s, v28.4s
    str q<add_34>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<column_product_36>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    ldr q<input_39>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_40>, [x8, #80] // @slothy:reads=[ntt_x8_80]
    add v<add_41>.4s, v<input_39>.4s, v<input_40>.4s
    sub v<sub_42>.4s, v<input_39>.4s, v<input_40>.4s
    mul v<column_product_43>.4s, v<sub_42>.4s, v<input_31>.s[2]
    sqrdmulh v<column_quotient_44>.4s, v<sub_42>.4s, v<input_31>.s[3]
    mls v<column_product_43>.4s, v<column_quotient_44>.4s, v28.4s
    srshr v<reduce_quotient_45>.4s, v<add_41>.4s, #25
    mls v<add_41>.4s, v<reduce_quotient_45>.4s, v28.4s
    str q<add_41>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<column_product_43>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    ldr q<input_46>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_47>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_48>, [x8, #96] // @slothy:reads=[ntt_x8_96]
    add v<add_49>.4s, v<input_47>.4s, v<input_48>.4s
    sub v<sub_50>.4s, v<input_47>.4s, v<input_48>.4s
    mul v<column_product_51>.4s, v<sub_50>.4s, v<input_46>.s[0]
    sqrdmulh v<column_quotient_52>.4s, v<sub_50>.4s, v<input_46>.s[1]
    mls v<column_product_51>.4s, v<column_quotient_52>.4s, v28.4s
    srshr v<reduce_quotient_53>.4s, v<add_49>.4s, #25
    mls v<add_49>.4s, v<reduce_quotient_53>.4s, v28.4s
    str q<add_49>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<column_product_51>, [x8, #96] // @slothy:writes=[ntt_x8_96]
    ldr q<input_54>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_55>, [x8, #112] // @slothy:reads=[ntt_x8_112]
    add v<add_56>.4s, v<input_54>.4s, v<input_55>.4s
    sub v<sub_57>.4s, v<input_54>.4s, v<input_55>.4s
    mul v<column_product_58>.4s, v<sub_57>.4s, v<input_46>.s[2]
    sqrdmulh v<column_quotient_59>.4s, v<sub_57>.4s, v<input_46>.s[3]
    mls v<column_product_58>.4s, v<column_quotient_59>.4s, v28.4s
    srshr v<reduce_quotient_60>.4s, v<add_56>.4s, #25
    mls v<add_56>.4s, v<reduce_quotient_60>.4s, v28.4s
    str q<add_56>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<column_product_58>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone4_end:
    add x5, x5, #128
    add x8, x8, #128
    add x7, x7, #64
    subs x10, x10, #128
    b.ne .Lwntt_forward_reduced_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_forward_reduced_group
    ret
.Lwntt_inverse:
    mov x12, x7
.Lwntt_inverse_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_inverse_loop:

    // Reuse one twiddle across the four parallel quadrants.
slothy_zone5_begin:
    ldr q<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_2>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_3>, [x8] // @slothy:reads=[ntt_x8_0]
    mul v<column_product_4>.4s, v<input_3>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_5>.4s, v<input_3>.4s, v<input_1>.s[1]
    mls v<column_product_4>.4s, v<column_quotient_5>.4s, v28.4s
    add v<add_6>.4s, v<input_2>.4s, v<column_product_4>.4s
    sub v<sub_7>.4s, v<input_2>.4s, v<column_product_4>.4s
    str q<add_6>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_7>, [x8] // @slothy:writes=[ntt_x8_0]
    ldr q<input_8>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_9>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    mul v<column_product_10>.4s, v<input_9>.4s, v<input_1>.s[2]
    sqrdmulh v<column_quotient_11>.4s, v<input_9>.4s, v<input_1>.s[3]
    mls v<column_product_10>.4s, v<column_quotient_11>.4s, v28.4s
    add v<add_12>.4s, v<input_8>.4s, v<column_product_10>.4s
    sub v<sub_13>.4s, v<input_8>.4s, v<column_product_10>.4s
    str q<add_12>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_13>, [x8, #16] // @slothy:writes=[ntt_x8_16]
    ldr q<input_14>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_15>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_16>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    mul v<column_product_17>.4s, v<input_16>.4s, v<input_14>.s[0]
    sqrdmulh v<column_quotient_18>.4s, v<input_16>.4s, v<input_14>.s[1]
    mls v<column_product_17>.4s, v<column_quotient_18>.4s, v28.4s
    add v<add_19>.4s, v<input_15>.4s, v<column_product_17>.4s
    sub v<sub_20>.4s, v<input_15>.4s, v<column_product_17>.4s
    str q<add_19>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_20>, [x8, #32] // @slothy:writes=[ntt_x8_32]
    ldr q<input_21>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_22>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    mul v<column_product_23>.4s, v<input_22>.4s, v<input_14>.s[2]
    sqrdmulh v<column_quotient_24>.4s, v<input_22>.4s, v<input_14>.s[3]
    mls v<column_product_23>.4s, v<column_quotient_24>.4s, v28.4s
    add v<add_25>.4s, v<input_21>.4s, v<column_product_23>.4s
    sub v<sub_26>.4s, v<input_21>.4s, v<column_product_23>.4s
    str q<add_25>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_26>, [x8, #48] // @slothy:writes=[ntt_x8_48]
    ldr q<input_27>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr q<input_28>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_29>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    mul v<column_product_30>.4s, v<input_29>.4s, v<input_27>.s[0]
    sqrdmulh v<column_quotient_31>.4s, v<input_29>.4s, v<input_27>.s[1]
    mls v<column_product_30>.4s, v<column_quotient_31>.4s, v28.4s
    add v<add_32>.4s, v<input_28>.4s, v<column_product_30>.4s
    sub v<sub_33>.4s, v<input_28>.4s, v<column_product_30>.4s
    str q<add_32>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_33>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    ldr q<input_34>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_35>, [x8, #80] // @slothy:reads=[ntt_x8_80]
    mul v<column_product_36>.4s, v<input_35>.4s, v<input_27>.s[2]
    sqrdmulh v<column_quotient_37>.4s, v<input_35>.4s, v<input_27>.s[3]
    mls v<column_product_36>.4s, v<column_quotient_37>.4s, v28.4s
    add v<add_38>.4s, v<input_34>.4s, v<column_product_36>.4s
    sub v<sub_39>.4s, v<input_34>.4s, v<column_product_36>.4s
    str q<add_38>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_39>, [x8, #80] // @slothy:writes=[ntt_x8_80]
    ldr q<input_40>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr q<input_41>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_42>, [x8, #96] // @slothy:reads=[ntt_x8_96]
    mul v<column_product_43>.4s, v<input_42>.4s, v<input_40>.s[0]
    sqrdmulh v<column_quotient_44>.4s, v<input_42>.4s, v<input_40>.s[1]
    mls v<column_product_43>.4s, v<column_quotient_44>.4s, v28.4s
    add v<add_45>.4s, v<input_41>.4s, v<column_product_43>.4s
    sub v<sub_46>.4s, v<input_41>.4s, v<column_product_43>.4s
    str q<add_45>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_46>, [x8, #96] // @slothy:writes=[ntt_x8_96]
    ldr q<input_47>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    ldr q<input_48>, [x8, #112] // @slothy:reads=[ntt_x8_112]
    mul v<column_product_49>.4s, v<input_48>.4s, v<input_40>.s[2]
    sqrdmulh v<column_quotient_50>.4s, v<input_48>.4s, v<input_40>.s[3]
    mls v<column_product_49>.4s, v<column_quotient_50>.4s, v28.4s
    add v<add_51>.4s, v<input_47>.4s, v<column_product_49>.4s
    sub v<sub_52>.4s, v<input_47>.4s, v<column_product_49>.4s
    str q<add_51>, [x5, #112] // @slothy:writes=[ntt_x5_112]
    str q<sub_52>, [x8, #112] // @slothy:writes=[ntt_x8_112]
slothy_zone5_end:
    add x5, x5, #128
    add x8, x8, #128
    add x7, x7, #64
    subs x10, x10, #128
    b.ne .Lwntt_inverse_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_spectral_00000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
slothy_zone6_begin:
    ldr d<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr d<input_2>, [x7, #8] // @slothy:reads=[ntt_x7_8]
    ldr d<input_3>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr d<input_4>, [x7, #24] // @slothy:reads=[ntt_x7_24]
    ldr d<input_5>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr d<input_6>, [x7, #40] // @slothy:reads=[ntt_x7_40]
    ldr d<input_7>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr d<input_8>, [x7, #56] // @slothy:reads=[ntt_x7_56]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_10>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_11>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_12>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_13>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_14>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_15>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_16>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    add v<add_17>.4s, v<input_9>.4s, v<input_13>.4s
    sub v<sub_18>.4s, v<input_9>.4s, v<input_13>.4s
    add v<add_19>.4s, v<input_10>.4s, v<input_14>.4s
    sub v<sub_20>.4s, v<input_10>.4s, v<input_14>.4s
    mul v<column_product_21>.4s, v<sub_20>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_22>.4s, v<sub_20>.4s, v<input_1>.s[1]
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    add v<add_23>.4s, v<input_11>.4s, v<input_15>.4s
    sub v<sub_24>.4s, v<input_11>.4s, v<input_15>.4s
    mul v<column_product_25>.4s, v<sub_24>.4s, v<input_2>.s[0]
    sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_2>.s[1]
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    add v<add_27>.4s, v<input_12>.4s, v<input_16>.4s
    sub v<sub_28>.4s, v<input_12>.4s, v<input_16>.4s
    mul v<column_product_29>.4s, v<sub_28>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_30>.4s, v<sub_28>.4s, v<input_3>.s[1]
    mls v<column_product_29>.4s, v<column_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_17>.4s, v<add_23>.4s
    sub v<sub_32>.4s, v<add_17>.4s, v<add_23>.4s
    add v<add_33>.4s, v<add_19>.4s, v<add_27>.4s
    sub v<sub_34>.4s, v<add_19>.4s, v<add_27>.4s
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_4>.s[1]
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    add v<add_37>.4s, v<sub_18>.4s, v<column_product_25>.4s
    sub v<sub_38>.4s, v<sub_18>.4s, v<column_product_25>.4s
    add v<add_39>.4s, v<column_product_21>.4s, v<column_product_29>.4s
    sub v<sub_40>.4s, v<column_product_21>.4s, v<column_product_29>.4s
    mul v<column_product_41>.4s, v<sub_40>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_42>.4s, v<sub_40>.4s, v<input_4>.s[1]
    mls v<column_product_41>.4s, v<column_quotient_42>.4s, v28.4s
    add v<add_43>.4s, v<add_31>.4s, v<add_33>.4s
    sub v<sub_44>.4s, v<add_31>.4s, v<add_33>.4s
    add v<add_45>.4s, v<sub_32>.4s, v<column_product_35>.4s
    sub v<sub_46>.4s, v<sub_32>.4s, v<column_product_35>.4s
    add v<add_47>.4s, v<add_37>.4s, v<add_39>.4s
    sub v<sub_48>.4s, v<add_37>.4s, v<add_39>.4s
    add v<add_49>.4s, v<sub_38>.4s, v<column_product_41>.4s
    sub v<sub_50>.4s, v<sub_38>.4s, v<column_product_41>.4s
    ldr q<input_51>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_52>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_53>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_54>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_55>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    ldr q<input_56>, [x8, #80] // @slothy:reads=[ntt_x8_80]
    ldr q<input_57>, [x8, #96] // @slothy:reads=[ntt_x8_96]
    ldr q<input_58>, [x8, #112] // @slothy:reads=[ntt_x8_112]
    add v<add_59>.4s, v<input_51>.4s, v<input_55>.4s
    sub v<sub_60>.4s, v<input_51>.4s, v<input_55>.4s
    add v<add_61>.4s, v<input_52>.4s, v<input_56>.4s
    sub v<sub_62>.4s, v<input_52>.4s, v<input_56>.4s
    mul v<column_product_63>.4s, v<sub_62>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_64>.4s, v<sub_62>.4s, v<input_1>.s[1]
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    add v<add_65>.4s, v<input_53>.4s, v<input_57>.4s
    sub v<sub_66>.4s, v<input_53>.4s, v<input_57>.4s
    mul v<column_product_67>.4s, v<sub_66>.4s, v<input_2>.s[0]
    sqrdmulh v<column_quotient_68>.4s, v<sub_66>.4s, v<input_2>.s[1]
    mls v<column_product_67>.4s, v<column_quotient_68>.4s, v28.4s
    add v<add_69>.4s, v<input_54>.4s, v<input_58>.4s
    sub v<sub_70>.4s, v<input_54>.4s, v<input_58>.4s
    mul v<column_product_71>.4s, v<sub_70>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_72>.4s, v<sub_70>.4s, v<input_3>.s[1]
    mls v<column_product_71>.4s, v<column_quotient_72>.4s, v28.4s
    add v<add_73>.4s, v<add_59>.4s, v<add_65>.4s
    sub v<sub_74>.4s, v<add_59>.4s, v<add_65>.4s
    add v<add_75>.4s, v<add_61>.4s, v<add_69>.4s
    sub v<sub_76>.4s, v<add_61>.4s, v<add_69>.4s
    mul v<column_product_77>.4s, v<sub_76>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_78>.4s, v<sub_76>.4s, v<input_4>.s[1]
    mls v<column_product_77>.4s, v<column_quotient_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_60>.4s, v<column_product_67>.4s
    sub v<sub_80>.4s, v<sub_60>.4s, v<column_product_67>.4s
    add v<add_81>.4s, v<column_product_63>.4s, v<column_product_71>.4s
    sub v<sub_82>.4s, v<column_product_63>.4s, v<column_product_71>.4s
    mul v<column_product_83>.4s, v<sub_82>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_84>.4s, v<sub_82>.4s, v<input_4>.s[1]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    add v<add_85>.4s, v<add_73>.4s, v<add_75>.4s
    sub v<sub_86>.4s, v<add_73>.4s, v<add_75>.4s
    add v<add_87>.4s, v<sub_74>.4s, v<column_product_77>.4s
    sub v<sub_88>.4s, v<sub_74>.4s, v<column_product_77>.4s
    add v<add_89>.4s, v<add_79>.4s, v<add_81>.4s
    sub v<sub_90>.4s, v<add_79>.4s, v<add_81>.4s
    add v<add_91>.4s, v<sub_80>.4s, v<column_product_83>.4s
    sub v<sub_92>.4s, v<sub_80>.4s, v<column_product_83>.4s
    sqdmulh v<sqdmulh_93>.4s, v<add_43>.4s, v<add_85>.4s
    mul v<mul_94>.4s, v<add_85>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_43>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    shsub v<shsub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sqdmulh v<sqdmulh_98>.4s, v<sub_44>.4s, v<sub_86>.4s
    mul v<mul_99>.4s, v<sub_86>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<sub_44>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    shsub v<shsub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sqdmulh v<sqdmulh_103>.4s, v<add_45>.4s, v<add_87>.4s
    mul v<mul_104>.4s, v<add_87>.4s, v29.4s
    mul v<mul_105>.4s, v<mul_104>.4s, v<add_45>.4s
    sqdmulh v<sqdmulh_106>.4s, v<mul_105>.4s, v28.4s
    shsub v<shsub_107>.4s, v<sqdmulh_103>.4s, v<sqdmulh_106>.4s
    sqdmulh v<sqdmulh_108>.4s, v<sub_46>.4s, v<sub_88>.4s
    mul v<mul_109>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_110>.4s, v<mul_109>.4s, v<sub_46>.4s
    sqdmulh v<sqdmulh_111>.4s, v<mul_110>.4s, v28.4s
    shsub v<shsub_112>.4s, v<sqdmulh_108>.4s, v<sqdmulh_111>.4s
    sqdmulh v<sqdmulh_113>.4s, v<add_47>.4s, v<add_89>.4s
    mul v<mul_114>.4s, v<add_89>.4s, v29.4s
    mul v<mul_115>.4s, v<mul_114>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_116>.4s, v<mul_115>.4s, v28.4s
    shsub v<shsub_117>.4s, v<sqdmulh_113>.4s, v<sqdmulh_116>.4s
    sqdmulh v<sqdmulh_118>.4s, v<sub_48>.4s, v<sub_90>.4s
    mul v<mul_119>.4s, v<sub_90>.4s, v29.4s
    mul v<mul_120>.4s, v<mul_119>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_121>.4s, v<mul_120>.4s, v28.4s
    shsub v<shsub_122>.4s, v<sqdmulh_118>.4s, v<sqdmulh_121>.4s
    sqdmulh v<sqdmulh_123>.4s, v<add_49>.4s, v<add_91>.4s
    mul v<mul_124>.4s, v<add_91>.4s, v29.4s
    mul v<mul_125>.4s, v<mul_124>.4s, v<add_49>.4s
    sqdmulh v<sqdmulh_126>.4s, v<mul_125>.4s, v28.4s
    shsub v<shsub_127>.4s, v<sqdmulh_123>.4s, v<sqdmulh_126>.4s
    sqdmulh v<sqdmulh_128>.4s, v<sub_50>.4s, v<sub_92>.4s
    mul v<mul_129>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<sub_50>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    shsub v<shsub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    add v<add_133>.4s, v<shsub_97>.4s, v<shsub_102>.4s
    sub v<sub_134>.4s, v<shsub_97>.4s, v<shsub_102>.4s
    add v<add_135>.4s, v<shsub_107>.4s, v<shsub_112>.4s
    sub v<sub_136>.4s, v<shsub_107>.4s, v<shsub_112>.4s
    add v<add_137>.4s, v<shsub_117>.4s, v<shsub_122>.4s
    sub v<sub_138>.4s, v<shsub_117>.4s, v<shsub_122>.4s
    add v<add_139>.4s, v<shsub_127>.4s, v<shsub_132>.4s
    sub v<sub_140>.4s, v<shsub_127>.4s, v<shsub_132>.4s
    add v<add_141>.4s, v<add_133>.4s, v<add_135>.4s
    sub v<sub_142>.4s, v<add_133>.4s, v<add_135>.4s
    mul v<column_product_143>.4s, v<sub_136>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_144>.4s, v<sub_136>.4s, v<input_8>.s[1]
    mls v<column_product_143>.4s, v<column_quotient_144>.4s, v28.4s
    add v<add_145>.4s, v<sub_134>.4s, v<column_product_143>.4s
    sub v<sub_146>.4s, v<sub_134>.4s, v<column_product_143>.4s
    add v<add_147>.4s, v<add_137>.4s, v<add_139>.4s
    sub v<sub_148>.4s, v<add_137>.4s, v<add_139>.4s
    mul v<column_product_149>.4s, v<sub_140>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_150>.4s, v<sub_140>.4s, v<input_8>.s[1]
    mls v<column_product_149>.4s, v<column_quotient_150>.4s, v28.4s
    add v<add_151>.4s, v<sub_138>.4s, v<column_product_149>.4s
    sub v<sub_152>.4s, v<sub_138>.4s, v<column_product_149>.4s
    add v<add_153>.4s, v<add_141>.4s, v<add_147>.4s
    sub v<sub_154>.4s, v<add_141>.4s, v<add_147>.4s
    mul v<column_product_155>.4s, v<add_151>.4s, v<input_5>.s[0]
    sqrdmulh v<column_quotient_156>.4s, v<add_151>.4s, v<input_5>.s[1]
    mls v<column_product_155>.4s, v<column_quotient_156>.4s, v28.4s
    add v<add_157>.4s, v<add_145>.4s, v<column_product_155>.4s
    sub v<sub_158>.4s, v<add_145>.4s, v<column_product_155>.4s
    mul v<column_product_159>.4s, v<sub_148>.4s, v<input_6>.s[0]
    sqrdmulh v<column_quotient_160>.4s, v<sub_148>.4s, v<input_6>.s[1]
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_142>.4s, v<column_product_159>.4s
    sub v<sub_162>.4s, v<sub_142>.4s, v<column_product_159>.4s
    mul v<column_product_163>.4s, v<sub_152>.4s, v<input_7>.s[0]
    sqrdmulh v<column_quotient_164>.4s, v<sub_152>.4s, v<input_7>.s[1]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    add v<add_165>.4s, v<sub_146>.4s, v<column_product_163>.4s
    sub v<sub_166>.4s, v<sub_146>.4s, v<column_product_163>.4s
    str q<add_153>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_157>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_161>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_165>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_154>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_158>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_162>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_166>, [x5, #112] // @slothy:writes=[ntt_x5_112]
slothy_zone6_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_00000000
    ret
.Lwntt_spectral_11000000:

    // Keep the smallest transforms and the point products in quadrant lanes.
slothy_zone7_begin:
    ldr d<input_1>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr d<input_2>, [x7, #8] // @slothy:reads=[ntt_x7_8]
    ldr d<input_3>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr d<input_4>, [x7, #24] // @slothy:reads=[ntt_x7_24]
    ldr d<input_5>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    ldr d<input_6>, [x7, #40] // @slothy:reads=[ntt_x7_40]
    ldr d<input_7>, [x7, #48] // @slothy:reads=[ntt_x7_48]
    ldr d<input_8>, [x7, #56] // @slothy:reads=[ntt_x7_56]
    ldr q<input_9>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_10>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_11>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_12>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldr q<input_13>, [x5, #64] // @slothy:reads=[ntt_x5_64]
    ldr q<input_14>, [x5, #80] // @slothy:reads=[ntt_x5_80]
    ldr q<input_15>, [x5, #96] // @slothy:reads=[ntt_x5_96]
    ldr q<input_16>, [x5, #112] // @slothy:reads=[ntt_x5_112]
    add v<add_17>.4s, v<input_9>.4s, v<input_13>.4s
    sub v<sub_18>.4s, v<input_9>.4s, v<input_13>.4s
    add v<add_19>.4s, v<input_10>.4s, v<input_14>.4s
    sub v<sub_20>.4s, v<input_10>.4s, v<input_14>.4s
    mul v<column_product_21>.4s, v<sub_20>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_22>.4s, v<sub_20>.4s, v<input_1>.s[1]
    mls v<column_product_21>.4s, v<column_quotient_22>.4s, v28.4s
    add v<add_23>.4s, v<input_11>.4s, v<input_15>.4s
    sub v<sub_24>.4s, v<input_11>.4s, v<input_15>.4s
    mul v<column_product_25>.4s, v<sub_24>.4s, v<input_2>.s[0]
    sqrdmulh v<column_quotient_26>.4s, v<sub_24>.4s, v<input_2>.s[1]
    mls v<column_product_25>.4s, v<column_quotient_26>.4s, v28.4s
    add v<add_27>.4s, v<input_12>.4s, v<input_16>.4s
    sub v<sub_28>.4s, v<input_12>.4s, v<input_16>.4s
    mul v<column_product_29>.4s, v<sub_28>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_30>.4s, v<sub_28>.4s, v<input_3>.s[1]
    mls v<column_product_29>.4s, v<column_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_17>.4s, v<add_23>.4s
    sub v<sub_32>.4s, v<add_17>.4s, v<add_23>.4s
    add v<add_33>.4s, v<add_19>.4s, v<add_27>.4s
    sub v<sub_34>.4s, v<add_19>.4s, v<add_27>.4s
    mul v<column_product_35>.4s, v<sub_34>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_36>.4s, v<sub_34>.4s, v<input_4>.s[1]
    mls v<column_product_35>.4s, v<column_quotient_36>.4s, v28.4s
    add v<add_37>.4s, v<sub_18>.4s, v<column_product_25>.4s
    sub v<sub_38>.4s, v<sub_18>.4s, v<column_product_25>.4s
    add v<add_39>.4s, v<column_product_21>.4s, v<column_product_29>.4s
    sub v<sub_40>.4s, v<column_product_21>.4s, v<column_product_29>.4s
    mul v<column_product_41>.4s, v<sub_40>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_42>.4s, v<sub_40>.4s, v<input_4>.s[1]
    mls v<column_product_41>.4s, v<column_quotient_42>.4s, v28.4s
    add v<add_43>.4s, v<add_31>.4s, v<add_33>.4s
    sub v<sub_44>.4s, v<add_31>.4s, v<add_33>.4s
    add v<add_45>.4s, v<sub_32>.4s, v<column_product_35>.4s
    sub v<sub_46>.4s, v<sub_32>.4s, v<column_product_35>.4s
    add v<add_47>.4s, v<add_37>.4s, v<add_39>.4s
    sub v<sub_48>.4s, v<add_37>.4s, v<add_39>.4s
    add v<add_49>.4s, v<sub_38>.4s, v<column_product_41>.4s
    sub v<sub_50>.4s, v<sub_38>.4s, v<column_product_41>.4s
    ldr q<input_51>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_52>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_53>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_54>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    ldr q<input_55>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    ldr q<input_56>, [x8, #80] // @slothy:reads=[ntt_x8_80]
    ldr q<input_57>, [x8, #96] // @slothy:reads=[ntt_x8_96]
    ldr q<input_58>, [x8, #112] // @slothy:reads=[ntt_x8_112]
    add v<add_59>.4s, v<input_51>.4s, v<input_55>.4s
    sub v<sub_60>.4s, v<input_51>.4s, v<input_55>.4s
    add v<add_61>.4s, v<input_52>.4s, v<input_56>.4s
    sub v<sub_62>.4s, v<input_52>.4s, v<input_56>.4s
    mul v<column_product_63>.4s, v<sub_62>.4s, v<input_1>.s[0]
    sqrdmulh v<column_quotient_64>.4s, v<sub_62>.4s, v<input_1>.s[1]
    mls v<column_product_63>.4s, v<column_quotient_64>.4s, v28.4s
    add v<add_65>.4s, v<input_53>.4s, v<input_57>.4s
    sub v<sub_66>.4s, v<input_53>.4s, v<input_57>.4s
    mul v<column_product_67>.4s, v<sub_66>.4s, v<input_2>.s[0]
    sqrdmulh v<column_quotient_68>.4s, v<sub_66>.4s, v<input_2>.s[1]
    mls v<column_product_67>.4s, v<column_quotient_68>.4s, v28.4s
    add v<add_69>.4s, v<input_54>.4s, v<input_58>.4s
    sub v<sub_70>.4s, v<input_54>.4s, v<input_58>.4s
    mul v<column_product_71>.4s, v<sub_70>.4s, v<input_3>.s[0]
    sqrdmulh v<column_quotient_72>.4s, v<sub_70>.4s, v<input_3>.s[1]
    mls v<column_product_71>.4s, v<column_quotient_72>.4s, v28.4s
    add v<add_73>.4s, v<add_59>.4s, v<add_65>.4s
    sub v<sub_74>.4s, v<add_59>.4s, v<add_65>.4s
    add v<add_75>.4s, v<add_61>.4s, v<add_69>.4s
    sub v<sub_76>.4s, v<add_61>.4s, v<add_69>.4s
    mul v<column_product_77>.4s, v<sub_76>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_78>.4s, v<sub_76>.4s, v<input_4>.s[1]
    mls v<column_product_77>.4s, v<column_quotient_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_60>.4s, v<column_product_67>.4s
    sub v<sub_80>.4s, v<sub_60>.4s, v<column_product_67>.4s
    add v<add_81>.4s, v<column_product_63>.4s, v<column_product_71>.4s
    sub v<sub_82>.4s, v<column_product_63>.4s, v<column_product_71>.4s
    mul v<column_product_83>.4s, v<sub_82>.4s, v<input_4>.s[0]
    sqrdmulh v<column_quotient_84>.4s, v<sub_82>.4s, v<input_4>.s[1]
    mls v<column_product_83>.4s, v<column_quotient_84>.4s, v28.4s
    add v<add_85>.4s, v<add_73>.4s, v<add_75>.4s
    sub v<sub_86>.4s, v<add_73>.4s, v<add_75>.4s
    add v<add_87>.4s, v<sub_74>.4s, v<column_product_77>.4s
    sub v<sub_88>.4s, v<sub_74>.4s, v<column_product_77>.4s
    add v<add_89>.4s, v<add_79>.4s, v<add_81>.4s
    sub v<sub_90>.4s, v<add_79>.4s, v<add_81>.4s
    add v<add_91>.4s, v<sub_80>.4s, v<column_product_83>.4s
    sub v<sub_92>.4s, v<sub_80>.4s, v<column_product_83>.4s
    srshr v<reduce_quotient_93>.4s, v<add_85>.4s, #25
    mls v<add_85>.4s, v<reduce_quotient_93>.4s, v28.4s
    srshr v<reduce_quotient_94>.4s, v<sub_86>.4s, #25
    mls v<sub_86>.4s, v<reduce_quotient_94>.4s, v28.4s
    sqdmulh v<sqdmulh_95>.4s, v<add_43>.4s, v<add_85>.4s
    mul v<mul_96>.4s, v<add_85>.4s, v29.4s
    mul v<mul_97>.4s, v<mul_96>.4s, v<add_43>.4s
    sqdmulh v<sqdmulh_98>.4s, v<mul_97>.4s, v28.4s
    shsub v<shsub_99>.4s, v<sqdmulh_95>.4s, v<sqdmulh_98>.4s
    sqdmulh v<sqdmulh_100>.4s, v<sub_44>.4s, v<sub_86>.4s
    mul v<mul_101>.4s, v<sub_86>.4s, v29.4s
    mul v<mul_102>.4s, v<mul_101>.4s, v<sub_44>.4s
    sqdmulh v<sqdmulh_103>.4s, v<mul_102>.4s, v28.4s
    shsub v<shsub_104>.4s, v<sqdmulh_100>.4s, v<sqdmulh_103>.4s
    sqdmulh v<sqdmulh_105>.4s, v<add_45>.4s, v<add_87>.4s
    mul v<mul_106>.4s, v<add_87>.4s, v29.4s
    mul v<mul_107>.4s, v<mul_106>.4s, v<add_45>.4s
    sqdmulh v<sqdmulh_108>.4s, v<mul_107>.4s, v28.4s
    shsub v<shsub_109>.4s, v<sqdmulh_105>.4s, v<sqdmulh_108>.4s
    sqdmulh v<sqdmulh_110>.4s, v<sub_46>.4s, v<sub_88>.4s
    mul v<mul_111>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<sub_46>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    shsub v<shsub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sqdmulh v<sqdmulh_115>.4s, v<add_47>.4s, v<add_89>.4s
    mul v<mul_116>.4s, v<add_89>.4s, v29.4s
    mul v<mul_117>.4s, v<mul_116>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_118>.4s, v<mul_117>.4s, v28.4s
    shsub v<shsub_119>.4s, v<sqdmulh_115>.4s, v<sqdmulh_118>.4s
    sqdmulh v<sqdmulh_120>.4s, v<sub_48>.4s, v<sub_90>.4s
    mul v<mul_121>.4s, v<sub_90>.4s, v29.4s
    mul v<mul_122>.4s, v<mul_121>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_123>.4s, v<mul_122>.4s, v28.4s
    shsub v<shsub_124>.4s, v<sqdmulh_120>.4s, v<sqdmulh_123>.4s
    sqdmulh v<sqdmulh_125>.4s, v<add_49>.4s, v<add_91>.4s
    mul v<mul_126>.4s, v<add_91>.4s, v29.4s
    mul v<mul_127>.4s, v<mul_126>.4s, v<add_49>.4s
    sqdmulh v<sqdmulh_128>.4s, v<mul_127>.4s, v28.4s
    shsub v<shsub_129>.4s, v<sqdmulh_125>.4s, v<sqdmulh_128>.4s
    sqdmulh v<sqdmulh_130>.4s, v<sub_50>.4s, v<sub_92>.4s
    mul v<mul_131>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_132>.4s, v<mul_131>.4s, v<sub_50>.4s
    sqdmulh v<sqdmulh_133>.4s, v<mul_132>.4s, v28.4s
    shsub v<shsub_134>.4s, v<sqdmulh_130>.4s, v<sqdmulh_133>.4s
    add v<add_135>.4s, v<shsub_99>.4s, v<shsub_104>.4s
    sub v<sub_136>.4s, v<shsub_99>.4s, v<shsub_104>.4s
    add v<add_137>.4s, v<shsub_109>.4s, v<shsub_114>.4s
    sub v<sub_138>.4s, v<shsub_109>.4s, v<shsub_114>.4s
    add v<add_139>.4s, v<shsub_119>.4s, v<shsub_124>.4s
    sub v<sub_140>.4s, v<shsub_119>.4s, v<shsub_124>.4s
    add v<add_141>.4s, v<shsub_129>.4s, v<shsub_134>.4s
    sub v<sub_142>.4s, v<shsub_129>.4s, v<shsub_134>.4s
    add v<add_143>.4s, v<add_135>.4s, v<add_137>.4s
    sub v<sub_144>.4s, v<add_135>.4s, v<add_137>.4s
    mul v<column_product_145>.4s, v<sub_138>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_146>.4s, v<sub_138>.4s, v<input_8>.s[1]
    mls v<column_product_145>.4s, v<column_quotient_146>.4s, v28.4s
    add v<add_147>.4s, v<sub_136>.4s, v<column_product_145>.4s
    sub v<sub_148>.4s, v<sub_136>.4s, v<column_product_145>.4s
    add v<add_149>.4s, v<add_139>.4s, v<add_141>.4s
    sub v<sub_150>.4s, v<add_139>.4s, v<add_141>.4s
    mul v<column_product_151>.4s, v<sub_142>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_152>.4s, v<sub_142>.4s, v<input_8>.s[1]
    mls v<column_product_151>.4s, v<column_quotient_152>.4s, v28.4s
    add v<add_153>.4s, v<sub_140>.4s, v<column_product_151>.4s
    sub v<sub_154>.4s, v<sub_140>.4s, v<column_product_151>.4s
    add v<add_155>.4s, v<add_143>.4s, v<add_149>.4s
    sub v<sub_156>.4s, v<add_143>.4s, v<add_149>.4s
    mul v<column_product_157>.4s, v<add_153>.4s, v<input_5>.s[0]
    sqrdmulh v<column_quotient_158>.4s, v<add_153>.4s, v<input_5>.s[1]
    mls v<column_product_157>.4s, v<column_quotient_158>.4s, v28.4s
    add v<add_159>.4s, v<add_147>.4s, v<column_product_157>.4s
    sub v<sub_160>.4s, v<add_147>.4s, v<column_product_157>.4s
    mul v<column_product_161>.4s, v<sub_150>.4s, v<input_6>.s[0]
    sqrdmulh v<column_quotient_162>.4s, v<sub_150>.4s, v<input_6>.s[1]
    mls v<column_product_161>.4s, v<column_quotient_162>.4s, v28.4s
    add v<add_163>.4s, v<sub_144>.4s, v<column_product_161>.4s
    sub v<sub_164>.4s, v<sub_144>.4s, v<column_product_161>.4s
    mul v<column_product_165>.4s, v<sub_154>.4s, v<input_7>.s[0]
    sqrdmulh v<column_quotient_166>.4s, v<sub_154>.4s, v<input_7>.s[1]
    mls v<column_product_165>.4s, v<column_quotient_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_148>.4s, v<column_product_165>.4s
    sub v<sub_168>.4s, v<sub_148>.4s, v<column_product_165>.4s
    str q<add_155>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_159>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_163>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_167>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_156>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_160>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_164>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_168>, [x5, #112] // @slothy:writes=[ntt_x5_112]
slothy_zone7_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11000000
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct coefficients above one machine word and integrate the outgoing carry.
slothy_zone8_begin:
    ldr q<input_1>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_4>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    sub v<sub_5>.4s, v<input_2>.4s, v<input_1>.4s
    ldp q<load_lo_6>, q<load_hi_7>, [x7, #0]
    mul v<mul_8>.4s, v<sub_5>.4s, v<load_lo_6>.4s
    sqrdmulh v<sqrdmulh_9>.4s, v<sub_5>.4s, v<load_hi_7>.4s
    mls v<mul_8>.4s, v<sqrdmulh_9>.4s, v<input_4>.4s
    sshr v<sign_10>.4s, v<mul_8>.4s, #31
    and v<and_11>.16b, v<sign_10>.16b, v<input_4>.16b
    add v<add_12>.4s, v<mul_8>.4s, v<and_11>.4s
    ldp q<load_lo_13>, q<load_hi_14>, [x7, #32]
    mul v<mul_15>.4s, v<add_12>.4s, v<load_lo_13>.4s
    sqrdmulh v<sqrdmulh_16>.4s, v<add_12>.4s, v<load_hi_14>.4s
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    sub v<sub_17>.4s, v<input_3>.4s, v<input_1>.4s
    sub v<sub_18>.4s, v<sub_17>.4s, v<mul_15>.4s
    ldp q<load_lo_19>, q<load_hi_20>, [x7, #64]
    mul v<mul_21>.4s, v<sub_18>.4s, v<load_lo_19>.4s
    sqrdmulh v<sqrdmulh_22>.4s, v<sub_18>.4s, v<load_hi_20>.4s
    mls v<mul_21>.4s, v<sqrdmulh_22>.4s, v28.4s
    sshr v<sign_23>.4s, v<mul_21>.4s, #31
    and v<and_24>.16b, v<sign_23>.16b, v28.16b
    add v<add_25>.4s, v<mul_21>.4s, v<and_24>.4s
    ldr q<input_26>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    ldr q<input_27>, [x7, #144] // @slothy:reads=[ntt_x7_144]
    ldr q<input_28>, [x7, #160] // @slothy:reads=[ntt_x7_160]
    uxtl v<low_coefficient_29>.2d, v<input_1>.2s
    umlal v<low_coefficient_29>.2d, v<add_12>.2s, v<input_26>.2s
    umlal v<low_coefficient_29>.2d, v<add_25>.2s, v<input_27>.2s
    umull v<high_coefficient_30>.2d, v<add_25>.2s, v<input_28>.2s
    ext v<upper_residues_31>.16b, v<input_1>.16b, v<input_1>.16b, #8
    uxtl v<low_coefficient_32>.2d, v<upper_residues_31>.2s
    umlal2 v<low_coefficient_32>.2d, v<add_12>.4s, v<input_26>.4s
    umlal2 v<low_coefficient_32>.2d, v<add_25>.4s, v<input_27>.4s
    umull2 v<high_coefficient_33>.2d, v<add_25>.4s, v<input_28>.4s
    uzp1 v<uzp1_34>.2d, v<low_coefficient_29>.2d, v<low_coefficient_32>.2d
    uzp2 v<uzp2_35>.2d, v<low_coefficient_29>.2d, v<low_coefficient_32>.2d
    uzp1 v<uzp1_36>.2d, v<high_coefficient_30>.2d, v<high_coefficient_33>.2d
    uzp2 v<uzp2_37>.2d, v<high_coefficient_30>.2d, v<high_coefficient_33>.2d
    add v<add_38>.2d, v<uzp1_36>.2d, v<uzp2_35>.2d
    usra v<add_38>.2d, v<uzp1_34>.2d, #32
    usra v<uzp2_37>.2d, v<add_38>.2d, #32
    sli v<uzp1_34>.2d, v<add_38>.2d, #32
    umov x<pair_lo_39>, v<uzp1_34>.d[0]
    umov x<pair_hi_40>, v<uzp2_37>.d[0]
    adds x<pair_lo_39>, x<pair_lo_39>, x11
    adc x11, x<pair_hi_40>, xzr
    str x<pair_lo_39>, [x0, #0] // @slothy:writes=[ntt_x0_0]
    umov x<pair_lo_41>, v<uzp1_34>.d[1]
    umov x<pair_hi_42>, v<uzp2_37>.d[1]
    adds x<pair_lo_41>, x<pair_lo_41>, x11
    adc x11, x<pair_hi_42>, xzr
    str x<pair_lo_41>, [x0, #8] // @slothy:writes=[ntt_x0_8]
slothy_zone8_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.Lwntt_restore:
    add sp, sp, #2, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x30, [sp], #16
    ret
.size mul8192, .-mul8192

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 33538049, 33538049, 33538049, 33538049
    .word 234897409, 234897409, 234897409, 234897409
    .word 8388608, 8388608, 8388608, 8388608
    .word 537133168, 537133168, 537133168, 537133168
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 16383, 16383, 16383, 16383
.Lwntt_f0_128:
    .word 1, 64
    .word 4804125, 307614193
    .word 6139687, 393131915
    .word 15240698, 975881147
    .word -4476561, -286639856
    .word 13464684, 862160727
    .word 16083485, 1029845864
    .word 2192338, 140378172
    .word 10424339, 667483596
    .word 7918399, 507025092
    .word 10522988, 673800216
    .word 3875105, 248127869
    .word -12659089, -810577462
    .word 6293486, 402979859
    .word 8104054, 518912816
    .word 9474757, 606680661
    .word 9793727, 627104713
    .word -5451882, -349090892
    .word 16753300, 1072734964
    .word 1991810, 127538111
    .word -4234185, -271120215
    .word 10542453, 675046584
    .word 12087618, 773985452
    .word 279779, 17914603
    .word -11101398, -710836539
    .word 3695491, 236626957
    .word -304118, -19473060
    .word -2858163, -183011788
    .word 8008960, 512823827
    .word -12222564, -782626214
    .word -7244859, -463897475
    .word 8861992, 567444544
    .word 12389077, 793288252
    .word 6966236, 446056892
    .word -11508228, -736886378
    .word 4865265, 311529065
    .word 4109045, 263107343
    .word 4321421, 276706046
    .word -9354257, -598964893
    .word -12995016, -832087292
    .word -11625558, -744399166
    .word 10868558, 695927500
    .word -1612194, -103230819
    .word -5078337, -325172334
    .word -13837516, -886033631
    .word -14570591, -932973350
    .word -1517525, -97169043
    .word -12851201, -822878636
    .word 9801917, 627629129
    .word 200391, 12831289
    .word -6283670, -402351329
    .word -5309948, -340002679
    .word -10181218, -651916251
    .word 13199301, 845167918
    .word -1626704, -104159912
    .word 12671784, 811390339
    .word 9900307, 633929165
    .word -7203465, -461246964
    .word -9818328, -628679946
    .word 7257433, 464702604
    .word -3820491, -244630865
    .word -16553537, -1059943887
    .word -6841570, -438074370
    .word 76436, 4894294
.Lwntt_f0_64:
    .word 1, 64
    .word 6139687, 393131915
    .word -4476561, -286639856
    .word 16083485, 1029845864
    .word 10424339, 667483596
    .word 10522988, 673800216
    .word -12659089, -810577462
    .word 8104054, 518912816
    .word 9793727, 627104713
    .word 16753300, 1072734964
    .word -4234185, -271120215
    .word 12087618, 773985452
    .word -11101398, -710836539
    .word -304118, -19473060
    .word 8008960, 512823827
    .word -7244859, -463897475
    .word 12389077, 793288252
    .word -11508228, -736886378
    .word 4109045, 263107343
    .word -9354257, -598964893
    .word -11625558, -744399166
    .word -1612194, -103230819
    .word -13837516, -886033631
    .word -1517525, -97169043
    .word 9801917, 627629129
    .word -6283670, -402351329
    .word -10181218, -651916251
    .word -1626704, -104159912
    .word 9900307, 633929165
    .word -9818328, -628679946
    .word -3820491, -244630865
    .word -6841570, -438074370
.Lwntt_f0_32:
    .word 1, 64
    .word -4476561, -286639856
    .word 10424339, 667483596
    .word -12659089, -810577462
    .word 9793727, 627104713
    .word -4234185, -271120215
    .word -11101398, -710836539
    .word 8008960, 512823827
    .word 12389077, 793288252
    .word 4109045, 263107343
    .word -11625558, -744399166
    .word -13837516, -886033631
    .word 9801917, 627629129
    .word -10181218, -651916251
    .word 9900307, 633929165
    .word -3820491, -244630865
.Lwntt_f0_16:
    .word 1, 64
    .word 10424339, 667483596
    .word 9793727, 627104713
    .word -11101398, -710836539
    .word 12389077, 793288252
    .word -11625558, -744399166
    .word 9801917, 627629129
    .word 9900307, 633929165
.Lwntt_f0_pair512:
    .word 1, 16712099, 12475334, 3561958
    .word 64, 1070096812, 798811397, 228076671
    .word 12389077, 460633, -11778548, 7058566
    .word 793288252, 29494913, -754195309, 451968898
    .word 1, 12475334, 4804125, 242917
    .word 64, 798811397, 307614193, 15554282
    .word 4804125, 8802883, 242917, 6273529
    .word 307614193, 563659720, 15554282, 401701988
    .word 6966236, -2576042, 14128643, 12654997
    .word 446056892, -164947224, 904674861, 810315446
    .word 6139687, 13679621, 15240698, -2692051
    .word 393131915, 875923415, 975881147, -172375427
    .word 6139687, 12025335, 13679621, -16074529
    .word 393131915, 769997392, 875923415, -1029272400
    .word -11508228, 12921897, -12187981, -11476272
    .word -736886378, 827405390, -780411821, -734840195
    .word -4476561, -7054995, 13464684, 4932339
    .word -286639856, -451740243, 862160727, 315823897
    .word 15240698, 11435582, -2692051, -5765705
    .word 975881147, 732234763, -172375427, -369185375
    .word 4865265, 16334909, -13684730, -11704557
    .word 311529065, 1045944860, -876250551, -749457572
    .word 16083485, 2414503, 2192338, 3983588
    .word 1029845864, 154603677, 140378172, 255074172
    .word -4476561, -8392121, -7054995, 7750122
    .word -286639856, -537358110, -451740243, 496250103
    .word 4109045, 1681603, 8269294, 6360167
    .word 263107343, 107675165, 529493342, 407249528
    .word 10424339, 5489875, 7918399, -7694833
    .word 667483596, 351523632, 507025092, -492709878
    .word 13464684, -5297196, 4932339, -12086541
    .word 862160727, -339186152, 315823897, -773916490
    .word 4321421, -14230745, -2530073, -3480869
    .word 276706046, -911212581, -162003771, -222884440
    .word 10522988, 6005586, 3875105, 9657314
    .word 673800216, 384545259, 248127869, 618370016
    .word 16083485, 11543308, 2414503, 8903300
    .word 1029845864, 739132595, 154603677, 570089547
    .word -9354257, -4616144, 5691357, 10979461
    .word -598964893, -295577532, 364424779, 703028759
    .word -12659089, 16460002, 6293486, -4209803
    .word -810577462, 1053954723, 402979859, -269559005
    .word 2192338, -4856490, 3983588, 16548644
    .word 140378172, -310967190, 255074172, 1059630582
    .word -12995016, -963485, -4613772, 4816267
    .word -832087292, -61693162, -295425650, 308391661
    .word 8104054, -3686954, 9474757, -3914684
    .word 518912816, -236080323, 606680661, -250662162
    .word 10424339, -5239763, 5489875, 10430294
    .word 667483596, -335508645, 351523632, 667864902
    .word -11625558, -15618988, -8515645, 15158226
    .word -744399166, -1000103534, -545267508, 970600361
    .word 9793727, -2604505, -5451882, 7737795
    .word 627104713, -166769746, -349090892, 495460789
    .word 7918399, 9325310, -7694833, 8526977
    .word 507025092, 597111380, -492709878, 545993110
    .word 10868558, 11829523, -7794690, 8237325
    .word 695927500, 757459303, -499103848, 527446326
    .word 16753300, -4340882, 1991810, -13179805
    .word 1072734964, -277952159, 127538111, -843919565
    .word 10522988, -3260205, 6005586, 15885663
    .word 673800216, -208755045, 384545259, 1017179071
    .word -1612194, 14847483, 8748357, -14875827
    .word -103230819, 950703094, 560168351, -952517996
    .word -4234185, -8923153, 10542453, -10630913
    .word -271120215, -571360760, 675046584, -680710790
    .word 3875105, 4227620, 9657314, 8271101
    .word 248127869, 270699850, 618370016, 529609046
    .word -5078337, 5659538, -5531725, -9299598
    .word -325172334, 362387368, -354203340, -595465009
    .word 12087618, 9171810, 279779, -1826293
    .word 773985452, 587282582, 17914603, -116939848
    .word -12659089, 9681031, 16460002, -7830889
    .word -810577462, 619888646, 1053954723, -501421716
    .word -13837516, -639805, 15667338, 6287738
    .word -886033631, -40967522, 1003199446, 402611808
    .word -11101398, 14988069, 3695491, 9146026
    .word -710836539, 959704993, 236626957, 585631599
    .word 6293486, -6397875, -4209803, -988453
    .word 402979859, -409664019, -269559005, -63291894
    .word -14570591, -8080873, 16624902, -4192119
    .word -932973350, -517428507, 1064513478, -268426676
    .word -304118, -15370336, -2858163, 8889741
    .word -19473060, -984182032, -183011788, 569221347
    .word 8104054, -11461982, -3686954, 589285
    .word 518912816, -733925188, -236080323, 37732663
    .word -1517525, 8624188, -6252732, 581429
    .word -97169043, 552217653, -400370329, 37229633
    .word 8008960, 8308927, -12222564, 3851879
    .word 512823827, 532031093, -782626214, 246640679
    .word 9474757, -13144610, -3914684, -14991563
    .word 606680661, -841665985, -250662162, -959928719
    .word -12851201, 12348713, -15923866, 7645611
    .word -822878636, 790703694, -1019625258, 489558131
    .word -7244859, -12177316, 8861992, 9707572
    .word -463897475, -779728928, 567444544, 621588099
    .word 9793727, 6951213, -2604505, 7803773
    .word 627104713, 445094950, -166769746, 499685444
    .word 9801917, 10264054, 13483701, 2137163
    .word 627629129, 657220345, 863378410, 136845247
    .word 12389077, -11778548, 6966236, 14128643
    .word 793288252, -754195309, 446056892, 904674861
    .word -5451882, -9996655, 7737795, -5882731
    .word -349090892, -640098449, 495460789, -376678698
    .word 200391, 12347814, -15054915, -5971289
    .word 12831289, 790646130, -963985227, -382349179
    .word -11508228, -12187981, 4865265, -13684730
    .word -736886378, -780411821, 311529065, -876250551
    .word 16753300, -2017786, -4340882, -1466741
    .word 1072734964, -129201387, -277952159, -93917279
    .word -6283670, -15774049, 14671448, -15016926
    .word -402351329, -1010032286, 939431351, -961552744
    .word 4109045, 8269294, 4321421, -2530073
    .word 263107343, 529493342, 276706046, -162003771
    .word 1991810, 7363514, -13179805, 4064373
    .word 127538111, 471495104, -843919565, 260246938
    .word -5309948, -6990763, 6958747, 4513415
    .word -340002679, -447627387, 445577362, 288999665
    .word -9354257, 5691357, -12995016, -4613772
    .word -598964893, 364424779, -832087292, -295425650
    .word -4234185, 11909079, -8923153, 4424972
    .word -271120215, 762553374, -571360760, 283336547
    .word -10181218, -99510, -3273776, -9602605
    .word -651916251, -6371751, -209624013, -614866930
    .word -11625558, -8515645, 10868558, -7794690
    .word -744399166, -545267508, 695927500, -499103848
    .word 10542453, 12209579, -10630913, -7287199
    .word 675046584, 781794768, -680710790, -466608558
    .word 13199301, -7128304, 5414501, 8262659
    .word 845167918, -456434311, 346697339, 529068494
    .word -1612194, 8748357, -5078337, -5531725
    .word -103230819, 560168351, -325172334, -354203340
    .word 12087618, 6452874, 9171810, 10476677
    .word 773985452, 413185675, 587282582, 670834864
    .word -1626704, 2385263, -3497530, -16752898
    .word -104159912, 152731403, -223951265, -1072709224
    .word -13837516, 15667338, -14570591, 16624902
    .word -886033631, 1003199446, -932973350, 1064513478
    .word 279779, -12755214, -1826293, 11459296
    .word 17914603, -816732467, -116939848, 733753200
    .word 12671784, -11282200, -8762250, -15940402
    .word 811390339, -722413519, -561057937, -1020684078
    .word -1517525, -6252732, -12851201, -15923866
    .word -97169043, -400370329, -822878636, -1019625258
    .word -11101398, -4825458, 14988069, -12124324
    .word -710836539, -308980172, 959704993, -776335783
    .word 9900307, 10218292, 2540610, -9427267
    .word 633929165, 654290146, 162678468, -603639816
    .word 9801917, 13483701, 200391, -15054915
    .word 627629129, 863378410, 12831289, -963985227
    .word 3695491, -260568, 9146026, 2569613
    .word 236626957, -16684498, 585631599, 164535567
    .word -7203465, 7890759, 6457827, 12293225
    .word -461246964, 505255268, 413502821, 787150727
    .word -6283670, 14671448, -5309948, 6958747
    .word -402351329, 939431351, -340002679, 445577362
    .word -304118, 6435925, -15370336, -10098393
    .word -19473060, 412100409, -984182032, -646612862
    .word -9818328, 1643979, 3599170, -610494
    .word -628679946, 105266052, 230459402, -39090702
    .word -10181218, -3273776, 13199301, 5414501
    .word -651916251, -209624013, 845167918, 346697339
    .word -2858163, -7486867, 8889741, -14098959
    .word -183011788, -479393553, 569221347, -902774157
    .word 7257433, 5454365, -13966190, 12897300
    .word 464702604, 349249882, -894272790, 825830413
    .word -1626704, -3497530, 12671784, -8762250
    .word -104159912, -223951265, 811390339, -561057937
    .word 8008960, 2185626, 8308927, 14050133
    .word 512823827, 139948394, 532031093, 899647766
    .word -3820491, 5881680, -7231673, 3818911
    .word -244630865, 376611401, -463053158, 244529696
    .word 9900307, 2540610, -7203465, 6457827
    .word 633929165, 162678468, -461246964, 413502821
    .word -12222564, -4797572, 3851879, -15142677
    .word -782626214, -307194596, 246640679, -969604739
    .word -16553537, 16576765, 2679681, 5635111
    .word -1059943887, 1061431205, 171583360, 360823276
    .word -9818328, 3599170, 7257433, -13966190
    .word -628679946, 230459402, 464702604, -894272790
    .word -7244859, 16601476, -12177316, 1867177
    .word -463897475, 1063013482, -779728928, 119557702
    .word -6841570, 15968047, 9451573, -1367729
    .word -438074370, 1022454223, 605196160, -87577416
    .word -3820491, -7231673, -16553537, 2679681
    .word -244630865, -463053158, -1059943887, 171583360
    .word 8861992, 6007462, 9707572, -1956513
    .word 567444544, 384665381, 621588099, -125277999
    .word 76436, 8788852, 10820456, -60094
    .word 4894294, 562761297, 692847468, -3847895
    .word -6841570, 9451573, 76436, 10820456
    .word -438074370, 605196160, 4894294, 692847468
.Lwntt_i0_128:
    .word 1, 64
    .word -76436, -4894294
    .word 6841570, 438074370
    .word 16553537, 1059943887
    .word 3820491, 244630865
    .word -7257433, -464702604
    .word 9818328, 628679946
    .word 7203465, 461246964
    .word -9900307, -633929165
    .word -12671784, -811390339
    .word 1626704, 104159912
    .word -13199301, -845167918
    .word 10181218, 651916251
    .word 5309948, 340002679
    .word 6283670, 402351329
    .word -200391, -12831289
    .word -9801917, -627629129
    .word 12851201, 822878636
    .word 1517525, 97169043
    .word 14570591, 932973350
    .word 13837516, 886033631
    .word 5078337, 325172334
    .word 1612194, 103230819
    .word -10868558, -695927500
    .word 11625558, 744399166
    .word 12995016, 832087292
    .word 9354257, 598964893
    .word -4321421, -276706046
    .word -4109045, -263107343
    .word -4865265, -311529065
    .word 11508228, 736886378
    .word -6966236, -446056892
    .word -12389077, -793288252
    .word -8861992, -567444544
    .word 7244859, 463897475
    .word 12222564, 782626214
    .word -8008960, -512823827
    .word 2858163, 183011788
    .word 304118, 19473060
    .word -3695491, -236626957
    .word 11101398, 710836539
    .word -279779, -17914603
    .word -12087618, -773985452
    .word -10542453, -675046584
    .word 4234185, 271120215
    .word -1991810, -127538111
    .word -16753300, -1072734964
    .word 5451882, 349090892
    .word -9793727, -627104713
    .word -9474757, -606680661
    .word -8104054, -518912816
    .word -6293486, -402979859
    .word 12659089, 810577462
    .word -3875105, -248127869
    .word -10522988, -673800216
    .word -7918399, -507025092
    .word -10424339, -667483596
    .word -2192338, -140378172
    .word -16083485, -1029845864
    .word -13464684, -862160727
    .word 4476561, 286639856
    .word -15240698, -975881147
    .word -6139687, -393131915
    .word -4804125, -307614193
.Lwntt_i0_64:
    .word 1, 64
    .word 6841570, 438074370
    .word 3820491, 244630865
    .word 9818328, 628679946
    .word -9900307, -633929165
    .word 1626704, 104159912
    .word 10181218, 651916251
    .word 6283670, 402351329
    .word -9801917, -627629129
    .word 1517525, 97169043
    .word 13837516, 886033631
    .word 1612194, 103230819
    .word 11625558, 744399166
    .word 9354257, 598964893
    .word -4109045, -263107343
    .word 11508228, 736886378
    .word -12389077, -793288252
    .word 7244859, 463897475
    .word -8008960, -512823827
    .word 304118, 19473060
    .word 11101398, 710836539
    .word -12087618, -773985452
    .word 4234185, 271120215
    .word -16753300, -1072734964
    .word -9793727, -627104713
    .word -8104054, -518912816
    .word 12659089, 810577462
    .word -10522988, -673800216
    .word -10424339, -667483596
    .word -16083485, -1029845864
    .word 4476561, 286639856
    .word -6139687, -393131915
.Lwntt_i0_32:
    .word 1, 64
    .word 3820491, 244630865
    .word -9900307, -633929165
    .word 10181218, 651916251
    .word -9801917, -627629129
    .word 13837516, 886033631
    .word 11625558, 744399166
    .word -4109045, -263107343
    .word -12389077, -793288252
    .word -8008960, -512823827
    .word 11101398, 710836539
    .word 4234185, 271120215
    .word -9793727, -627104713
    .word 12659089, 810577462
    .word -10424339, -667483596
    .word 4476561, 286639856
.Lwntt_i0_16:
    .word 1, 64
    .word -9900307, -633929165
    .word -9801917, -627629129
    .word 11625558, 744399166
    .word -12389077, -793288252
    .word 11101398, 710836539
    .word -9793727, -627104713
    .word -10424339, -667483596
.Lwntt_i0_pair512:
    .word 1, 60094, -10820456, -8788852
    .word 64, 3847895, -692847468, -562761297
    .word -12389077, 1956513, -9707572, -6007462
    .word -793288252, 125277999, -621588099, -384665381
    .word 1, -10820456, -76436, -9451573
    .word 64, -692847468, -4894294, -605196160
    .word -76436, 1367729, -9451573, -15968047
    .word -4894294, 87577416, -605196160, -1022454223
    .word -8861992, -1867177, 12177316, -16601476
    .word -567444544, -119557702, 779728928, -1063013482
    .word 6841570, -2679681, 16553537, 7231673
    .word 438074370, -171583360, 1059943887, 463053158
    .word 6841570, -5635111, -2679681, -16576765
    .word 438074370, -360823276, -171583360, -1061431205
    .word 7244859, 15142677, -3851879, 4797572
    .word 463897475, 969604739, -246640679, 307194596
    .word 3820491, 13966190, -7257433, -3599170
    .word 244630865, 894272790, -464702604, -230459402
    .word 16553537, -3818911, 7231673, -5881680
    .word 1059943887, -244529696, 463053158, -376611401
    .word 12222564, -14050133, -8308927, -2185626
    .word 782626214, -899647766, -532031093, -139948394
    .word 9818328, -6457827, 7203465, -2540610
    .word 628679946, -413502821, 461246964, -162678468
    .word 3820491, -12897300, 13966190, -5454365
    .word 244630865, -825830413, 894272790, -349249882
    .word -8008960, 14098959, -8889741, 7486867
    .word -512823827, 902774157, -569221347, 479393553
    .word -9900307, 8762250, -12671784, 3497530
    .word -633929165, 561057937, -811390339, 223951265
    .word -7257433, 610494, -3599170, -1643979
    .word -464702604, 39090702, -230459402, -105266052
    .word 2858163, 10098393, 15370336, -6435925
    .word 183011788, 646612862, 984182032, -412100409
    .word 1626704, -5414501, -13199301, 3273776
    .word 104159912, -346697339, -845167918, 209624013
    .word 9818328, -12293225, -6457827, -7890759
    .word 628679946, -787150727, -413502821, -505255268
    .word 304118, -2569613, -9146026, 260568
    .word 19473060, -164535567, -585631599, 16684498
    .word 10181218, -6958747, 5309948, -14671448
    .word 651916251, -445577362, 340002679, -939431351
    .word 7203465, 9427267, -2540610, -10218292
    .word 461246964, 603639816, -162678468, -654290146
    .word -3695491, 12124324, -14988069, 4825458
    .word -236626957, 776335783, -959704993, 308980172
    .word 6283670, 15054915, -200391, -13483701
    .word 402351329, 963985227, -12831289, -863378410
    .word -9900307, 15940402, 8762250, 11282200
    .word -633929165, 1020684078, 561057937, 722413519
    .word 11101398, -11459296, 1826293, 12755214
    .word 710836539, -733753200, 116939848, 816732467
    .word -9801917, 15923866, 12851201, 6252732
    .word -627629129, 1019625258, 822878636, 400370329
    .word -12671784, 16752898, 3497530, -2385263
    .word -811390339, 1072709224, 223951265, -152731403
    .word -279779, -10476677, -9171810, -6452874
    .word -17914603, -670834864, -587282582, -413185675
    .word 1517525, -16624902, 14570591, -15667338
    .word 97169043, -1064513478, 932973350, -1003199446
    .word 1626704, -8262659, -5414501, 7128304
    .word 104159912, -529068494, -346697339, 456434311
    .word -12087618, 7287199, 10630913, -12209579
    .word -773985452, 466608558, 680710790, -781794768
    .word 13837516, 5531725, 5078337, -8748357
    .word 886033631, 354203340, 325172334, -560168351
    .word -13199301, 9602605, 3273776, 99510
    .word -845167918, 614866930, 209624013, 6371751
    .word -10542453, -4424972, 8923153, -11909079
    .word -675046584, -283336547, 571360760, -762553374
    .word 1612194, 7794690, -10868558, 8515645
    .word 103230819, 499103848, -695927500, 545267508
    .word 10181218, -4513415, -6958747, 6990763
    .word 651916251, -288999665, -445577362, 447627387
    .word 4234185, -4064373, 13179805, -7363514
    .word 271120215, -260246938, 843919565, -471495104
    .word 11625558, 4613772, 12995016, -5691357
    .word 744399166, 295425650, 832087292, -364424779
    .word 5309948, 15016926, -14671448, 15774049
    .word 340002679, 961552744, -939431351, 1010032286
    .word -1991810, 1466741, 4340882, 2017786
    .word -127538111, 93917279, 277952159, 129201387
    .word 9354257, 2530073, -4321421, -8269294
    .word 598964893, 162003771, -276706046, -529493342
    .word 6283670, 5971289, 15054915, -12347814
    .word 402351329, 382349179, 963985227, -790646130
    .word -16753300, 5882731, -7737795, 9996655
    .word -1072734964, 376678698, -495460789, 640098449
    .word -4109045, 13684730, -4865265, 12187981
    .word -263107343, 876250551, -311529065, 780411821
    .word -200391, -2137163, -13483701, -10264054
    .word -12831289, -136845247, -863378410, -657220345
    .word 5451882, -7803773, 2604505, -6951213
    .word 349090892, -499685444, 166769746, -445094950
    .word 11508228, -14128643, -6966236, 11778548
    .word 736886378, -904674861, -446056892, 754195309
    .word -9801917, -7645611, 15923866, -12348713
    .word -627629129, -489558131, 1019625258, -790703694
    .word -9793727, 14991563, 3914684, 13144610
    .word -627104713, 959928719, 250662162, 841665985
    .word -12389077, -9707572, -8861992, 12177316
    .word -793288252, -621588099, -567444544, 779728928
    .word 12851201, -581429, 6252732, -8624188
    .word 822878636, -37229633, 400370329, -552217653
    .word -9474757, -589285, 3686954, 11461982
    .word -606680661, -37732663, 236080323, 733925188
    .word 7244859, -3851879, 12222564, -8308927
    .word 463897475, -246640679, 782626214, -532031093
    .word 1517525, 4192119, -16624902, 8080873
    .word 97169043, 268426676, -1064513478, 517428507
    .word -8104054, 988453, 4209803, 6397875
    .word -518912816, 63291894, 269559005, 409664019
    .word -8008960, -8889741, 2858163, 15370336
    .word -512823827, -569221347, 183011788, 984182032
    .word 14570591, -6287738, -15667338, 639805
    .word 932973350, -402611808, -1003199446, 40967522
    .word -6293486, 7830889, -16460002, -9681031
    .word -402979859, 501421716, -1053954723, -619888646
    .word 304118, -9146026, -3695491, -14988069
    .word 19473060, -585631599, -236626957, -959704993
    .word 13837516, 9299598, 5531725, -5659538
    .word 886033631, 595465009, 354203340, -362387368
    .word 12659089, -8271101, -9657314, -4227620
    .word 810577462, -529609046, -618370016, -270699850
    .word 11101398, 1826293, -279779, -9171810
    .word 710836539, 116939848, -17914603, -587282582
    .word 5078337, 14875827, -8748357, -14847483
    .word 325172334, 952517996, -560168351, -950703094
    .word -3875105, -15885663, -6005586, 3260205
    .word -248127869, -1017179071, -384545259, 208755045
    .word -12087618, 10630913, -10542453, 8923153
    .word -773985452, 680710790, -675046584, 571360760
    .word 1612194, -8237325, 7794690, -11829523
    .word 103230819, -527446326, 499103848, -757459303
    .word -10522988, -8526977, 7694833, -9325310
    .word -673800216, -545993110, 492709878, -597111380
    .word 4234185, 13179805, -1991810, 4340882
    .word 271120215, 843919565, -127538111, 277952159
    .word -10868558, -15158226, 8515645, 15618988
    .word -695927500, -970600361, 545267508, 1000103534
    .word -7918399, -10430294, -5489875, 5239763
    .word -507025092, -667864902, -351523632, 335508645
    .word -16753300, -7737795, 5451882, 2604505
    .word -1072734964, -495460789, 349090892, 166769746
    .word 11625558, -4816267, 4613772, 963485
    .word 744399166, -308391661, 295425650, 61693162
    .word -10424339, -16548644, -3983588, 4856490
    .word -667483596, -1059630582, -255074172, 310967190
    .word -9793727, 3914684, -9474757, 3686954
    .word -627104713, 250662162, -606680661, 236080323
    .word 12995016, -10979461, -5691357, 4616144
    .word 832087292, -703028759, -364424779, 295577532
    .word -2192338, -8903300, -2414503, -11543308
    .word -140378172, -570089547, -154603677, -739132595
    .word -8104054, 4209803, -6293486, -16460002
    .word -518912816, 269559005, -402979859, -1053954723
    .word 9354257, 3480869, 2530073, 14230745
    .word 598964893, 222884440, 162003771, 911212581
    .word -16083485, 12086541, -4932339, 5297196
    .word -1029845864, 773916490, -315823897, 339186152
    .word 12659089, -9657314, -3875105, -6005586
    .word 810577462, -618370016, -248127869, -384545259
    .word -4321421, -6360167, -8269294, -1681603
    .word -276706046, -407249528, -529493342, -107675165
    .word -13464684, -7750122, 7054995, 8392121
    .word -862160727, -496250103, 451740243, 537358110
    .word -10522988, 7694833, -7918399, -5489875
    .word -673800216, 492709878, -507025092, -351523632
    .word -4109045, 11704557, 13684730, -16334909
    .word -263107343, 749457572, 876250551, -1045944860
    .word 4476561, 5765705, 2692051, -11435582
    .word 286639856, 369185375, 172375427, -732234763
    .word -10424339, -3983588, -2192338, -2414503
    .word -667483596, -255074172, -140378172, -154603677
    .word -4865265, 11476272, 12187981, -12921897
    .word -311529065, 734840195, 780411821, -827405390
    .word -15240698, 16074529, -13679621, -12025335
    .word -975881147, 1029272400, -875923415, -769997392
    .word -16083485, -4932339, -13464684, 7054995
    .word -1029845864, -315823897, -862160727, 451740243
    .word 11508228, -12654997, -14128643, 2576042
    .word 736886378, -810315446, -904674861, 164947224
    .word -6139687, -6273529, -242917, -8802883
    .word -393131915, -401701988, -15554282, -563659720
    .word 4476561, 2692051, -15240698, -13679621
    .word 286639856, 172375427, -975881147, -875923415
    .word -6966236, -7058566, 11778548, -460633
    .word -446056892, -451968898, 754195309, -29494913
    .word -4804125, -3561958, -12475334, -16712099
    .word -307614193, -228076671, -798811397, -1070096812
    .word -6139687, -242917, -4804125, -12475334
    .word -393131915, -15554282, -307614193, -798811397
.Lwntt_bottom0:
    .word 9793727, 627104713
    .word 12389077, 793288252
    .word 9801917, 627629129
    .word 12389077, 793288252
    .word -9801917, -627629129
    .word -12389077, -793288252
    .word -9793727, -627104713
    .word -12389077, -793288252
.Lwntt_constants1:
    .word 33540097, 33540097, 33540097, 33540097
    .word 171980801, 171980801, 171980801, 171980801
    .word 8388608, 8388608, 8388608, 8388608
    .word 537100370, 537100370, 537100370, 537100370
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 14335, 14335, 14335, 14335
.Lwntt_f1_128:
    .word 1, 64
    .word 8716133, 558070929
    .word 5101026, 326605195
    .word -1092100, -69924273
    .word -8080118, -517348572
    .word 11916615, 762989321
    .word -3439320, -220210558
    .word -2032609, -130142575
    .word -7423851, -475329533
    .word -7010836, -448885275
    .word -5490948, -351570869
    .word 7109484, 455201445
    .word 652440, 41774007
    .word -3171927, -203090091
    .word -3341676, -213958671
    .word -3903332, -249920018
    .word 6718443, 430164125
    .word 13485224, 863423204
    .word 16708888, 1069825879
    .word -13520677, -865693166
    .word 8681621, 555861217
    .word 15048923, 963542713
    .word 4267741, 273252162
    .word -16593946, -1062466447
    .word -12957524, -829635970
    .word -986786, -63181296
    .word -2624052, -168011105
    .word 9635130, 616911875
    .word -7866107, -503646014
    .word -5778674, -369993203
    .word 9158810, 586414366
    .word -16049813, -1027627051
    .word -14776120, -946075859
    .word -8673660, -555351495
    .word 13165294, 842938933
    .word -12057222, -771992016
    .word 9270969, 593595610
    .word -16495925, -1056190422
    .word -15775612, -1010070687
    .word -9083316, -581580685
    .word 8631472, 552650309
    .word 4239210, 271425397
    .word 3234686, 207108384
    .word 13690650, 876576088
    .word -1031799, -66063359
    .word 10135925, 648976453
    .word 12655854, 810320838
    .word 14589088, 934100695
    .word -4239008, -271412464
    .word 13339136, 854069576
    .word 10513692, 673163875
    .word 15208278, 973745792
    .word 1144992, 73310808
    .word 13153489, 842183090
    .word -4989691, -319476710
    .word -3866846, -247583916
    .word -3652673, -233870985
    .word 15521607, 993807419
    .word 15983524, 1023382742
    .word -7253395, -464415686
    .word -15520997, -993768362
    .word 1522280, 97467560
    .word -349766, -22394591
    .word -13398160, -857848727
.Lwntt_f1_64:
    .word 1, 64
    .word 5101026, 326605195
    .word -8080118, -517348572
    .word -3439320, -220210558
    .word -7423851, -475329533
    .word -5490948, -351570869
    .word 652440, 41774007
    .word -3341676, -213958671
    .word 6718443, 430164125
    .word 16708888, 1069825879
    .word 8681621, 555861217
    .word 4267741, 273252162
    .word -12957524, -829635970
    .word -2624052, -168011105
    .word -7866107, -503646014
    .word 9158810, 586414366
    .word -14776120, -946075859
    .word 13165294, 842938933
    .word 9270969, 593595610
    .word -15775612, -1010070687
    .word 8631472, 552650309
    .word 3234686, 207108384
    .word -1031799, -66063359
    .word 12655854, 810320838
    .word -4239008, -271412464
    .word 10513692, 673163875
    .word 1144992, 73310808
    .word -4989691, -319476710
    .word -3652673, -233870985
    .word 15983524, 1023382742
    .word -15520997, -993768362
    .word -349766, -22394591
.Lwntt_f1_32:
    .word 1, 64
    .word -8080118, -517348572
    .word -7423851, -475329533
    .word 652440, 41774007
    .word 6718443, 430164125
    .word 8681621, 555861217
    .word -12957524, -829635970
    .word -7866107, -503646014
    .word -14776120, -946075859
    .word 9270969, 593595610
    .word 8631472, 552650309
    .word -1031799, -66063359
    .word -4239008, -271412464
    .word 1144992, 73310808
    .word -3652673, -233870985
    .word -15520997, -993768362
.Lwntt_f1_16:
    .word 1, 64
    .word -7423851, -475329533
    .word 6718443, 430164125
    .word -12957524, -829635970
    .word -14776120, -946075859
    .word 8631472, 552650309
    .word -4239008, -271412464
    .word -3652673, -233870985
.Lwntt_f1_pair512:
    .word 1, 6041499, 1467624, -11114544
    .word 64, 386821192, 93968081, -711634838
    .word -14776120, 5490156, -2602269, 13046646
    .word -946075859, 351520159, -166616397, 835342216
    .word 1, 1467624, 8716133, 14222774
    .word 64, 93968081, 558070929, 910646579
    .word 8716133, -13668282, 14222774, -2707529
    .word 558070929, -875143924, 910646579, -173355916
    .word -8673660, -1026838, 2671152, 11545492
    .word -555351495, -65745720, 171026793, 739227298
    .word 5101026, 3751145, -1092100, -11555061
    .word 326605195, 240175887, -69924273, -739839976
    .word 5101026, -5089118, 3751145, -1675090
    .word 326605195, -325842757, 240175887, -107251580
    .word 13165294, -15853392, -10558110, 13788486
    .word 842938933, -1015050734, -676007842, 882840268
    .word -8080118, -4243924, 11916615, -4466823
    .word -517348572, -271727222, 762989321, -285998855
    .word -1092100, -13796351, -11555061, -1141997
    .word -69924273, -883343843, -739839976, -73119046
    .word -12057222, -3927395, -15064201, -6409836
    .word -771992016, -251460708, -964520923, -410404836
    .word -3439320, -11677665, -2032609, -15983739
    .word -220210558, -747689985, -130142575, -1023396508
    .word -8080118, 9982059, -4243924, -2530620
    .word -517348572, 639124821, -271727222, -162028901
    .word 9270969, -3363395, -15162625, -2527699
    .word 593595610, -215349281, -970822751, -161841877
    .word -7423851, 11530232, -7010836, -7916489
    .word -475329533, 738250241, -448885275, -506871840
    .word 11916615, -3085779, -4466823, -11721671
    .word 762989321, -197574263, -285998855, -750507573
    .word -16495925, -9288491, -3235951, -8830801
    .word -1056190422, -594717497, -207189379, -565412818
    .word -5490948, -1501459, 7109484, -6509908
    .word -351570869, -96134446, 455201445, -416812181
    .word -3439320, 11932469, -11677665, -13583245
    .word -220210558, 764004411, -747689985, -869699230
    .word -15775612, 475140, -4906982, -5289367
    .word -1010070687, 30421957, -314181071, -338664171
    .word 652440, 373307, -3171927, 1571667
    .word 41774007, 23901859, -203090091, 100629679
    .word -2032609, -3066378, -15983739, -13890800
    .word -130142575, -196332068, -1023396508, -889391162
    .word -9083316, -13583552, -12067467, 15934412
    .word -581580685, -869718886, -772647976, 1020238230
    .word -3341676, 9705807, -3903332, -8695665
    .word -213958671, 621437136, -249920018, -556760417
    .word -7423851, 4459728, 11530232, -11922890
    .word -475329533, 285544581, 738250241, -763391093
    .word 8631472, -6535871, -3773402, -1719280
    .word 552650309, -418474523, -241600944, -110080948
    .word 6718443, -3066725, 13485224, -1429693
    .word 430164125, -196354286, 863423204, -91539459
    .word -7010836, -14887199, -7916489, 13602952
    .word -448885275, -953187953, -506871840, 870961017
    .word 4239210, -1553313, 12503928, 7414681
    .word 271425397, -99454521, 800593419, 474742402
    .word 16708888, -7318080, -13520677, -9553532
    .word 1069825879, -468557295, -865693166, -611687371
    .word -5490948, 13968932, -1501459, -9653003
    .word -351570869, 894393748, -96134446, -618056236
    .word 3234686, 13476682, 3936587, 6122377
    .word 207108384, 862876283, 252049248, 391999597
    .word 8681621, 9129756, 15048923, 6694452
    .word 555861217, 584554115, 963542713, 428628045
    .word 7109484, -10843139, -6509908, -15368534
    .word 455201445, -694257494, -416812181, -984006560
    .word 13690650, -11023955, -5233802, -16022254
    .word 876576088, -705834664, -335106491, -1025862521
    .word 4267741, -6296881, -16593946, -7732022
    .word 273252162, -403172626, -1062466447, -495060906
    .word 652440, 16327926, 373307, -2875378
    .word 41774007, 1045433890, 23901859, -184102844
    .word -1031799, 15641331, 8863877, 12498610
    .word -66063359, 1001473030, 567530586, 800252921
    .word -12957524, -7765334, -986786, -2968101
    .word -829635970, -497193785, -63181296, -190039652
    .word -3171927, 7702571, 1571667, -10391964
    .word -203090091, 493175236, 100629679, -665369953
    .word 10135925, 13252855, -10569337, 3955347
    .word 648976453, 848545232, -676726677, 253250401
    .word -2624052, -14214811, 9635130, 8355241
    .word -168011105, -910136729, 616911875, 534963969
    .word -3341676, -8705308, 9705807, 8341145
    .word -213958671, -557377833, 621437136, 534061440
    .word 12655854, 9897253, -1086346, 1448403
    .word 810320838, 633694917, -69555859, 92737411
    .word -7866107, 13967632, -5778674, -5263253
    .word -503646014, 894310512, -369993203, -336992161
    .word -3903332, -1254162, -8695665, 8732175
    .word -249920018, -80300674, -556760417, 559098056
    .word 14589088, 6736806, 2104149, 14214896
    .word 934100695, 431339859, 134723092, 910142172
    .word 9158810, -7606765, -16049813, -14791600
    .word 586414366, -487041032, -1027627051, -947067002
    .word 6718443, 12698888, -3066725, 642219
    .word 430164125, 813076191, -196354286, 41119583
    .word -4239008, 14492619, 15635344, -5366070
    .word -271412464, 927924040, 1001089698, -343575261
    .word -14776120, -2602269, -8673660, 2671152
    .word -946075859, -166616397, -555351495, 171026793
    .word 13485224, -7788238, -1429693, -8269688
    .word 863423204, -498660268, -91539459, -529486237
    .word 13339136, 9358405, -15384581, -16401683
    .word 854069576, 599193905, -985034007, -1050156356
    .word 13165294, -10558110, -12057222, -15064201
    .word 842938933, -676007842, -771992016, -964520923
    .word 16708888, -6620989, -7318080, 13922413
    .word 1069825879, -423924403, -468557295, 891415259
    .word 10513692, -10774971, -8457139, 13055044
    .word 673163875, -689892877, -541488229, 835879918
    .word 9270969, -15162625, -16495925, -3235951
    .word 593595610, -970822751, -1056190422, -207189379
    .word -13520677, 5583633, -9553532, -10401533
    .word -865693166, 357505244, -611687371, -665982631
    .word 15208278, 14863915, 4820591, -8401325
    .word 973745792, 951697141, 308649684, -537914606
    .word -15775612, -4906982, -9083316, -12067467
    .word -1010070687, -314181071, -581580685, -772647976
    .word 8681621, 901279, 9129756, -15654390
    .word 555861217, 57706509, 584554115, -1002309163
    .word 1144992, -9282757, -8200886, -12039132
    .word 73310808, -594350364, -525081027, -770833761
    .word 8631472, -3773402, 4239210, 12503928
    .word 552650309, -241600944, 271425397, 800593419
    .word 15048923, 6735058, 6694452, -2144484
    .word 963542713, 431227940, 428628045, -137305635
    .word 13153489, 4037232, 4370719, 12120942
    .word 842183090, 258493281, 279845571, 776071839
    .word 3234686, 3936587, 13690650, -5233802
    .word 207108384, 252049248, 876576088, -335106491
    .word 4267741, 5896173, -6296881, -13563145
    .word 273252162, 377516353, -403172626, -868412280
    .word -4989691, -11265052, -13185689, -7742432
    .word -319476710, -721271467, -844244771, -495727431
    .word -1031799, 8863877, 10135925, -10569337
    .word -66063359, 567530586, 648976453, -676726677
    .word -16593946, 14430759, -7732022, 455869
    .word -1062466447, 923963308, -495060906, 29188086
    .word -3866846, 3360868, 9038787, -16747479
    .word -247583916, 215187484, 578729611, -1072296759
    .word 12655854, -1086346, 14589088, 2104149
    .word 810320838, -69555859, 934100695, 134723092
    .word -12957524, -13569700, -7765334, -13376819
    .word -829635970, -868831979, -497193785, -856482319
    .word -3652673, -14075968, -3315345, -10675210
    .word -233870985, -901246979, -212272766, -683505445
    .word -4239008, 15635344, 13339136, -15384581
    .word -271412464, 1001089698, 854069576, -985034007
    .word -986786, -15010755, -2968101, -2383610
    .word -63181296, -961098917, -190039652, -152616240
    .word 15521607, -11370594, -14289080, -15546694
    .word 993807419, -728029042, -914891977, -995413673
    .word 10513692, -8457139, 15208278, 4820591
    .word 673163875, -541488229, 973745792, 308649684
    .word -2624052, -11125540, -14214811, 14664968
    .word -168011105, -712338883, -910136729, 938959091
    .word 15983524, -10507799, -6254436, 3820345
    .word 1023382742, -672786561, -400454985, 244606580
    .word 1144992, -8200886, 13153489, 4370719
    .word 73310808, -525081027, 842183090, 279845571
    .word 9635130, 12291229, 8355241, -1239711
    .word 616911875, 786974864, 534963969, -79375414
    .word -7253395, -925016, 1263253, -6715812
    .word -464415686, -59226326, 80882746, -429995669
    .word -4989691, -13185689, -3866846, 9038787
    .word -319476710, -844244771, -247583916, 578729611
    .word -7866107, -13514802, 13967632, -7067461
    .word -503646014, -865317006, 894310512, -452510824
    .word -15520997, 7274314, 3957101, 10774448
    .word -993768362, 465755074, 253362705, 689859391
    .word -3652673, -3315345, 15521607, -14289080
    .word -233870985, -212272766, 993807419, -914891977
    .word -5778674, 234877, -5263253, -13994718
    .word -369993203, 15038553, -336992161, -896044757
    .word 1522280, -9200165, -4738547, -11948282
    .word 97467560, -589062217, -303396624, -765016876
    .word 15983524, -6254436, -7253395, 1263253
    .word 1023382742, -400454985, -464415686, 80882746
    .word 9158810, -1270045, -7606765, 8827598
    .word 586414366, -81317620, -487041032, 565207738
    .word -349766, 15792057, 6208601, -8886178
    .word -22394591, 1011123616, 397520291, -568958460
    .word -15520997, 3957101, 1522280, -4738547
    .word -993768362, 253362705, 97467560, -303396624
    .word -16049813, -5661232, -14791600, -7123928
    .word -1027627051, -362473703, -947067002, -456126257
    .word -13398160, -4484077, -9123941, -3050581
    .word -857848727, -287103583, -584181796, -195320628
    .word -349766, 6208601, -13398160, -9123941
    .word -22394591, 397520291, -857848727, -584181796
.Lwntt_i1_128:
    .word 1, 64
    .word 13398160, 857848727
    .word 349766, 22394591
    .word -1522280, -97467560
    .word 15520997, 993768362
    .word 7253395, 464415686
    .word -15983524, -1023382742
    .word -15521607, -993807419
    .word 3652673, 233870985
    .word 3866846, 247583916
    .word 4989691, 319476710
    .word -13153489, -842183090
    .word -1144992, -73310808
    .word -15208278, -973745792
    .word -10513692, -673163875
    .word -13339136, -854069576
    .word 4239008, 271412464
    .word -14589088, -934100695
    .word -12655854, -810320838
    .word -10135925, -648976453
    .word 1031799, 66063359
    .word -13690650, -876576088
    .word -3234686, -207108384
    .word -4239210, -271425397
    .word -8631472, -552650309
    .word 9083316, 581580685
    .word 15775612, 1010070687
    .word 16495925, 1056190422
    .word -9270969, -593595610
    .word 12057222, 771992016
    .word -13165294, -842938933
    .word 8673660, 555351495
    .word 14776120, 946075859
    .word 16049813, 1027627051
    .word -9158810, -586414366
    .word 5778674, 369993203
    .word 7866107, 503646014
    .word -9635130, -616911875
    .word 2624052, 168011105
    .word 986786, 63181296
    .word 12957524, 829635970
    .word 16593946, 1062466447
    .word -4267741, -273252162
    .word -15048923, -963542713
    .word -8681621, -555861217
    .word 13520677, 865693166
    .word -16708888, -1069825879
    .word -13485224, -863423204
    .word -6718443, -430164125
    .word 3903332, 249920018
    .word 3341676, 213958671
    .word 3171927, 203090091
    .word -652440, -41774007
    .word -7109484, -455201445
    .word 5490948, 351570869
    .word 7010836, 448885275
    .word 7423851, 475329533
    .word 2032609, 130142575
    .word 3439320, 220210558
    .word -11916615, -762989321
    .word 8080118, 517348572
    .word 1092100, 69924273
    .word -5101026, -326605195
    .word -8716133, -558070929
.Lwntt_i1_64:
    .word 1, 64
    .word 349766, 22394591
    .word 15520997, 993768362
    .word -15983524, -1023382742
    .word 3652673, 233870985
    .word 4989691, 319476710
    .word -1144992, -73310808
    .word -10513692, -673163875
    .word 4239008, 271412464
    .word -12655854, -810320838
    .word 1031799, 66063359
    .word -3234686, -207108384
    .word -8631472, -552650309
    .word 15775612, 1010070687
    .word -9270969, -593595610
    .word -13165294, -842938933
    .word 14776120, 946075859
    .word -9158810, -586414366
    .word 7866107, 503646014
    .word 2624052, 168011105
    .word 12957524, 829635970
    .word -4267741, -273252162
    .word -8681621, -555861217
    .word -16708888, -1069825879
    .word -6718443, -430164125
    .word 3341676, 213958671
    .word -652440, -41774007
    .word 5490948, 351570869
    .word 7423851, 475329533
    .word 3439320, 220210558
    .word 8080118, 517348572
    .word -5101026, -326605195
.Lwntt_i1_32:
    .word 1, 64
    .word 15520997, 993768362
    .word 3652673, 233870985
    .word -1144992, -73310808
    .word 4239008, 271412464
    .word 1031799, 66063359
    .word -8631472, -552650309
    .word -9270969, -593595610
    .word 14776120, 946075859
    .word 7866107, 503646014
    .word 12957524, 829635970
    .word -8681621, -555861217
    .word -6718443, -430164125
    .word -652440, -41774007
    .word 7423851, 475329533
    .word 8080118, 517348572
.Lwntt_i1_16:
    .word 1, 64
    .word 3652673, 233870985
    .word 4239008, 271412464
    .word -8631472, -552650309
    .word 14776120, 946075859
    .word 12957524, 829635970
    .word -6718443, -430164125
    .word 7423851, 475329533
.Lwntt_i1_pair512:
    .word 8388608, 6833061, 4714008, 12489510
    .word 537100370, 437502812, 301825457, 799670272
    .word -5893113, 6363153, 16043240, -3318505
    .word -377320429, 407415847, 1027206199, -212475093
    .word 1, 9123941, 13398160, -6208601
    .word 64, 584181796, 857848727, -397520291
    .word -13763004, -481694, 12165550, 12514438
    .word -881208723, -30841592, 778927971, 801266346
    .word 5636008, 9177187, 1030232, -1544399
    .word 360858677, 587590996, 65963028, -98883781
    .word 349766, 4738547, -1522280, -3957101
    .word 22394591, 303396624, -97467560, -253362705
    .word -4279735, 5721797, 2093705, 9560992
    .word -274020106, 366351519, 134054390, 612165015
    .word -3900423, -5644431, -12506648, -11623048
    .word -249733762, -361397979, -800767573, -744193003
    .word 15520997, -1263253, 7253395, 6254436
    .word 993768362, -80882746, 464415686, 400454985
    .word 11564861, -8276373, -2184702, 8102620
    .word 740467444, -529914260, -139880687, 518789315
    .word -1686950, 13625148, -14676456, -14998449
    .word -108010944, 872382168, -939694637, -960310997
    .word -15983524, 14289080, -15521607, 3315345
    .word -1023382742, 914891977, -993807419, 212272766
    .word -11262900, -13998391, -7654868, -5443513
    .word -721133680, -896279929, -490120940, -348533731
    .word 8094457, 7136468, -173337, 14610505
    .word 518266660, 456929160, -11098309, 935471969
    .word 3652673, -9038787, 3866846, 13185689
    .word 233870985, -578729611, 247583916, 844244771
    .word -7605868, -15186842, 9550219, -16589289
    .word -486983599, -972373302, 611475248, -1062168272
    .word -367276, 1752929, -13463446, -8021358
    .word -23515710, 112235405, -862028817, -513586324
    .word 4989691, -4370719, -13153489, 8200886
    .word 319476710, -279845571, -842183090, 525081027
    .word 5531541, -11406543, -7237669, 14918441
    .word 354169931, -730330761, -463408792, 955188296
    .word 12719195, 6307651, 13106234, -11907381
    .word 814376395, 403862201, 839157478, -762398093
    .word -1144992, -4820591, -15208278, 8457139
    .word -73310808, -308649684, -973745792, 541488229
    .word -7693236, 4803209, 16558330, 444432
    .word -492577541, 307536761, 1060186049, 28455805
    .word -2085906, 1991454, 7505261, -2728275
    .word -133555041, 127507529, 480541999, -174684228
    .word -10513692, 15384581, -13339136, -15635344
    .word -673163875, 985034007, -854069576, -1001089698
    .word -15526039, 7159309, 15365815, -3615872
    .word -994091188, 458391608, 983832469, -231514715
    .word -16507710, 1359200, -11256328, 10982032
    .word -1056944984, 87025979, -720712892, 703150445
    .word 4239008, -2104149, -14589088, 1086346
    .word 271412464, -134723092, -934100695, 69555859
    .word -11020757, 9280461, 4601305, -11146683
    .word -705629905, 594203357, 294609382, -713692613
    .word -14808052, 15705365, 2347027, -8533903
    .word -948120380, 1005572957, 150273927, -546403224
    .word -12655854, 10569337, -10135925, -8863877
    .word -810320838, 676726677, -648976453, -567530586
    .word -3451604, 12769771, 8046107, -12648373
    .word -220997070, 817614642, 515170937, -809841850
    .word -8617601, 4612322, -10073000, -4664316
    .word -551762186, 295314771, -644947532, -298643810
    .word 1031799, 5233802, -13690650, -3936587
    .word 66063359, 335106491, -876576088, -252049248
    .word 10175154, 12674563, -7969818, 3689199
    .word 651488182, 811518726, -510286355, 236209649
    .word 9283199, 5607930, 16371607, -1724280
    .word 594378664, 359060917, 1048230669, -110401085
    .word -3234686, -12503928, -4239210, 3773402
    .word -207108384, -800593419, -271425397, 241600944
    .word -11473246, -2373613, 5741983, 1503679
    .word -734601578, -151976159, 367643975, 96276587
    .word 4065733, -11708951, -6968732, 4708121
    .word 260318124, -749693145, -446189467, 301448528
    .word -8631472, 12067467, 9083316, 4906982
    .word -552650309, 772647976, 581580685, 314181071
    .word 16761391, 2421380, 13179276, 1765650
    .word 1073187507, 155034553, 843834164, 113049897
    .word -2328942, 4831723, -2186654, -10034323
    .word -149115993, 309362437, -140005669, -642471146
    .word 15775612, 3235951, 16495925, 15162625
    .word 1010070687, 207189379, 1056190422, 970822751
    .word -12914774, 8896483, 2957715, -6471943
    .word -826898801, 569618262, 189374664, -414381382
    .word -11404225, -12951378, 412472, -11032820
    .word -730182346, -829242458, 26409491, -706402267
    .word -9270969, 15064201, 12057222, 10558110
    .word -593595610, 964520923, 771992016, 676007842
    .word -9490415, -4592267, 12338027, -9468161
    .word -607646156, -294030703, 789971217, -606221292
    .word 3608267, -12440721, -2391073, 4271759
    .word 231027787, -796546442, -153094076, 273509424
    .word -13165294, -2671152, 8673660, 2602269
    .word -842938933, -171026793, 555351495, 166616397
    .word -2119021, 4773803, -2607178, -10928711
    .word -135675307, 305653972, -166930708, -699736443
    .word 12954569, 7363369, 12724355, -16539979
    .word 829446769, 471457030, 814706776, -1059011083
    .word 14776120, 14791600, 16049813, 7606765
    .word 946075859, 947067002, 1027627051, 487041032
    .word 5367103, 16385808, -14228823, 7757163
    .word 343641401, 1049139922, -911033881, 496670618
    .word 2345606, -16736991, 6279777, 5357335
    .word 150182945, -1071625240, 402077502, 343015982
    .word -9158810, 5263253, 5778674, -13967632
    .word -586414366, 336992161, 369993203, -894310512
    .word 7564420, -12668853, -14063112, 6243270
    .word 484329794, -811153130, -900423844, 399740055
    .word 1916736, 12693315, 10659709, 7796034
    .word 122723533, 812719367, 682512957, 499159425
    .word 7866107, -8355241, -9635130, 14214811
    .word 503646014, -534963969, -616911875, 910136729
    .word -9081192, 905956, -11832364, -732860
    .word -581444691, 58005965, -757594953, -46923086
    .word -11084521, -8943920, 12149943, -4505586
    .word -709712545, -572655528, 777928696, -288480748
    .word 2624052, 2968101, 986786, 7765334
    .word 168011105, 190039652, 63181296, 497193785
    .word -86028, 15876757, -9046354, -11520559
    .word -5508145, 1016546733, -579214106, -737630904
    .word 9624940, -12625600, -14024717, 11282041
    .word 616259436, -808383755, -897965513, 722359228
    .word 12957524, 7732022, 16593946, 6296881
    .word 829635970, 495060906, 1062466447, 403172626
    .word -11475075, -14230160, -12517897, -16089486
    .word -734718684, -911119485, -801487817, -1030167208
    .word 11860435, 5724470, 6053147, 14204766
    .word 759392265, 366522664, 387566983, 909493574
    .word -4267741, -6694452, -15048923, -9129756
    .word -273252162, -428628045, -963542713, -584554115
    .word -4202439, 16548863, -1382378, 7414386
    .word -269071048, 1059579902, -88510005, 474723514
    .word -9852044, -15818289, 4180416, 14860162
    .word -630800304, -1012803182, 267660973, 951456846
    .word -8681621, 9553532, 13520677, 7318080
    .word -555861217, 611687371, 865693166, 468557295
    .word -15374945, -9908148, -10499722, 3554966
    .word -984417039, -634392495, -672269412, 227615065
    .word 3550862, 15343508, -69426, 16076049
    .word 227352297, 982404211, -4445163, 1029306873
    .word -16708888, 1429693, -13485224, 3066725
    .word -1069825879, 91539459, -863423204, 196354286
    .word -9068346, 13836186, 5214804, 13373733
    .word -580622195, 885894373, 333890099, 856284731
    .word -455924, 7650552, -13146059, 4750390
    .word -29191607, 489844598, -841707367, 304154900
    .word -6718443, 8695665, 3903332, -9705807
    .word -430164125, 556760417, 249920018, -621437136
    .word -15100472, -2770843, -6384134, 7761972
    .word -966843259, -177409744, -408759205, 496978525
    .word 14546479, -12881551, 175912, -7747128
    .word 931372554, -824771620, 11263180, -496028103
    .word 3341676, -1571667, 3171927, -373307
    .word 213958671, -100629679, 203090091, -23901859
    .word -12754037, -6083460, -16419190, 7468373
    .word -816607236, -389507844, -1051277283, 478180158
    .word 16447451, 6951978, 965633, 15583554
    .word 1053086760, 445116753, 61826925, 997773721
    .word -652440, 6509908, -7109484, 1501459
    .word -41774007, 416812181, -455201445, 96134446
    .word -5534768, -5569923, 12485228, 4286984
    .word -354376547, -356627429, 799396107, 274484240
    .word -1240501, 13283235, 15498694, -11075515
    .word -79425996, 850490383, 992340360, -709135914
    .word 5490948, 7916489, 7010836, -11530232
    .word 351570869, 506871840, 448885275, -738250241
    .word 5015949, -3716680, -4840812, 13116164
    .word 321157940, -237969184, -309944381, 839793269
    .word -4750877, 9124939, -3184912, -3815106
    .word -304186081, 584245695, -203921487, -244271141
    .word 7423851, 15983739, 2032609, 11677665
    .word 475329533, 1023396508, 130142575, 747689985
    .word -6345642, 6846227, -12372752, -2330738
    .word -406294664, 438345796, -792194566, -149230986
    .word -10377974, 16196473, -1972021, 9083913
    .word -664474210, 1037017303, -126263286, 581618909
    .word 3439320, 4466823, -11916615, 4243924
    .word 220210558, 285998855, -762989321, 271727222
    .word -6975942, 12322743, -13813335, 7290061
    .word -446651105, 788992623, -884431283, 466763313
    .word 15320986, -15136052, -6688931, -1606051
    .word 980962187, -969121352, -428274550, -102831195
    .word 8080118, 11555061, 1092100, -3751145
    .word 517348572, 739839976, 69924273, -240175887
    .word -7440894, 15747664, 10119587, 12690374
    .word -476420751, 1008281250, 647930374, 812531063
    .word 14543741, -13888176, 6197719, -9474452
    .word 931197247, -889223155, 396823545, -606624088
    .word -5101026, -14222774, -8716133, -1467624
    .word -326605195, -910646579, -558070929, -93968081
.Lwntt_bottom1:
    .word 6718443, 430164125
    .word -14776120, -946075859
    .word -4239008, -271412464
    .word -14776120, -946075859
    .word 4239008, 271412464
    .word 14776120, 946075859
    .word -6718443, -430164125
    .word 14776120, 946075859
.Lwntt_constants2:
    .word 33550337, 33550337, 33550337, 33550337
    .word 4278194177, 4278194177, 4278194177, 4278194177
    .word 8388608, 8388608, 8388608, 8388608
    .word 536936440, 536936440, 536936440, 536936440
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 4095, 4095, 4095, 4095
.Lwntt_f2_128:
    .word 1, 64
    .word -6244019, -399665991
    .word 255445, 16350475
    .word 13137862, 840925795
    .word -3257440, -208501606
    .word -5501183, -352118685
    .word -14852863, -950699256
    .word 6173810, 395172067
    .word -16179053, -1035585775
    .word 1754428, 112297097
    .word 6519423, 417293999
    .word -5541186, -354679189
    .word 15930566, 1019680666
    .word -13090077, -837867182
    .word -4043534, -258817762
    .word -382160, -24461225
    .word 13682589, 875792578
    .word 10619470, 679729034
    .word 9039793, 578617367
    .word 11566352, 740336879
    .word 878186, 56210764
    .word -10090928, -645898218
    .word 10669588, 682936978
    .word -4711250, -301556802
    .word -2269872, -145289539
    .word -14668060, -938870420
    .word -10529006, -673938632
    .word -14500877, -928169402
    .word 14378272, 920321725
    .word 15531894, 994162544
    .word 1648639, 105525774
    .word 16010558, 1024800779
    .word 12759331, 816696854
    .word -2642327, -169129569
    .word -7281244, -466056494
    .word -3540749, -226635595
    .word 6209026, 397426166
    .word -16643459, -1065311387
    .word 6015232, 385021836
    .word 10320385, 660585258
    .word -10946023, -700630977
    .word 5915876, 378662276
    .word 11790682, 754695751
    .word 6665666, 426654693
    .word -10089674, -645817952
    .word -2101717, -134526306
    .word 13663747, 874586543
    .word -606391, -38813761
    .word -6356706, -406878840
    .word 2356934, 150862187
    .word 13996293, 895872085
    .word 6208165, 397371055
    .word -8597020, -550276436
    .word -12620891, -807835613
    .word 5084772, 325465128
    .word 9031846, 578108697
    .word 11836922, 757655473
    .word -16123009, -1031998522
    .word -8031498, -514078610
    .word -3314896, -212179238
    .word -2899060, -185562486
    .word 3346823, 214222816
    .word 6206901, 397290149
    .word -486199, -31120534
.Lwntt_f2_64:
    .word 1, 64
    .word 255445, 16350475
    .word -3257440, -208501606
    .word -14852863, -950699256
    .word -16179053, -1035585775
    .word 6519423, 417293999
    .word 15930566, 1019680666
    .word -4043534, -258817762
    .word 13682589, 875792578
    .word 9039793, 578617367
    .word 878186, 56210764
    .word 10669588, 682936978
    .word -2269872, -145289539
    .word -10529006, -673938632
    .word 14378272, 920321725
    .word 1648639, 105525774
    .word 12759331, 816696854
    .word -7281244, -466056494
    .word 6209026, 397426166
    .word 6015232, 385021836
    .word -10946023, -700630977
    .word 11790682, 754695751
    .word -10089674, -645817952
    .word 13663747, 874586543
    .word -6356706, -406878840
    .word 13996293, 895872085
    .word -8597020, -550276436
    .word 5084772, 325465128
    .word 11836922, 757655473
    .word -8031498, -514078610
    .word -2899060, -185562486
    .word 6206901, 397290149
.Lwntt_f2_32:
    .word 1, 64
    .word -3257440, -208501606
    .word -16179053, -1035585775
    .word 15930566, 1019680666
    .word 13682589, 875792578
    .word 878186, 56210764
    .word -2269872, -145289539
    .word 14378272, 920321725
    .word 12759331, 816696854
    .word 6209026, 397426166
    .word -10946023, -700630977
    .word -10089674, -645817952
    .word -6356706, -406878840
    .word -8597020, -550276436
    .word 11836922, 757655473
    .word -2899060, -185562486
.Lwntt_f2_16:
    .word 1, 64
    .word -16179053, -1035585775
    .word 13682589, 875792578
    .word -2269872, -145289539
    .word 12759331, 816696854
    .word -10946023, -700630977
    .word -6356706, -406878840
    .word 11836922, 757655473
.Lwntt_f2_pair512:
    .word 1, 8433925, 14921815, 7265307
    .word 64, 539837082, 955112722, 465036401
    .word 12759331, 10991503, -15111271, 3389855
    .word 816696854, 703542053, -967239386, 216977200
    .word 1, 14921815, -6244019, 7702823
    .word 64, 955112722, -399665991, 493040843
    .word -6244019, -6029602, 7702823, 4172010
    .word -399665991, -385941629, 493040843, 267041230
    .word -2642327, -13847628, 7828558, -15320011
    .word -169129569, -886356363, 501088865, -980600377
    .word 255445, 15695768, 13137862, -12543141
    .word 16350475, 1004651760, 840925795, -802859005
    .word 255445, 2631507, 15695768, 15905123
    .word 16350475, 168437004, 1004651760, 1018052116
    .word -7281244, -2568684, 1852603, -12687495
    .word -466056494, -164415841, 118581064, -812098789
    .word -3257440, 5983912, -5501183, 8081092
    .word -208501606, 383017112, -352118685, 517253014
    .word 13137862, -2811894, -12543141, -7360355
    .word 840925795, -179983181, -802859005, -471120216
    .word -3540749, 5346461, -1838575, -8251204
    .word -226635595, 342215268, -117683162, -528141511
    .word -14852863, 7047120, 6173810, -10588996
    .word -950699256, 451070729, 395172067, -677778460
    .word -3257440, -9246517, 5983912, 5434709
    .word -208501606, -591849318, 383017112, 347863829
    .word 6209026, -13543671, 10669950, 5393925
    .word 397426166, -866900741, 682960149, 345253335
    .word -16179053, 8236665, 1754428, -10813606
    .word -1035585775, 527210901, 112297097, -692155255
    .word -5501183, -5097997, 8081092, -4997495
    .word -352118685, -326311631, 517253014, -319878718
    .word -16643459, -6838114, 16376788, 4015571
    .word -1065311387, -437692712, 1048242360, 257027912
    .word 6519423, 6156981, -5541186, -15238786
    .word 417293999, 394094880, -354679189, -975401342
    .word -14852863, 740072, 7047120, -10154218
    .word -950699256, 47370389, 451070729, -649949272
    .word 6015232, 14162508, -10449793, 5931709
    .word 385021836, 906511143, -668868381, 379675712
    .word 15930566, -2686341, -13090077, 6160655
    .word 1019680666, -171946808, -837867182, 394330044
    .word 6173810, -1513010, -10588996, 5212575
    .word 395172067, -96844459, -677778460, 333645518
    .word 10320385, 2714838, 10640467, -10469343
    .word 660585258, 173770839, 681073006, -670119734
    .word -4043534, -7334084, -382160, -3590847
    .word -258817762, -469438667, -24461225, -229842258
    .word -16179053, -8456955, 8236665, -562866
    .word -1035585775, -541311182, 527210901, -36027821
    .word -10946023, 9017350, -15460491, -8464426
    .word -700630977, 577180839, -989592194, -541789384
    .word 13682589, -4269300, 10619470, 2301665
    .word 875792578, -273268550, 679729034, 147324540
    .word 1754428, 9042790, -10813606, 13996356
    .word 112297097, 578809198, -692155255, 895876117
    .word 5915876, 6327120, 7091097, -10410028
    .word 378662276, 404985105, 453885600, -666323110
    .word 9039793, 15916022, 11566352, 12710337
    .word 578617367, 1018749737, 740336879, 813560855
    .word 6519423, -14220882, 6156981, 15439012
    .word 417293999, -910247535, 394094880, 988217371
    .word 11790682, 5033678, 5695786, -10281268
    .word 754695751, 322194713, 364574797, -658081465
    .word 878186, 4851793, -10090928, -8277873
    .word 56210764, 310552652, -645898218, -529848535
    .word -5541186, -5210900, -15238786, 7496015
    .word -354679189, -333538305, -975401342, 479803515
    .word 6665666, 10784099, 2578535, 10108160
    .word 426654693, 690266576, 165046382, 647001200
    .word 10669588, -16736232, -4711250, 2271277
    .word 682936978, -1071249584, -301556802, 145379470
    .word 15930566, 9536185, -2686341, 9856327
    .word 1019680666, 610390332, -171946808, 630881921
    .word -10089674, 11211185, 16140428, -11674237
    .word -645817952, 717603417, 1033113474, -747242362
    .word -2269872, -1540678, -14668060, 375524
    .word -145289539, -98615427, -938870420, 24036469
    .word -13090077, 11269975, 6160655, 1168074
    .word -837867182, 721366436, 394330044, 74765860
    .word -2101717, -6901341, 13657091, 11445343
    .word -134526306, -441739734, 874160507, 732591358
    .word -10529006, -13038700, -14500877, 5314697
    .word -673938632, -834578652, -928169402, 340182124
    .word -4043534, 15009103, -7334084, -2039313
    .word -258817762, 960699836, -469438667, -130531962
    .word 13663747, -15613995, -9283470, -3766220
    .word 874586543, -999417649, -594214598, -241067500
    .word 14378272, 5433838, 15531894, -1611540
    .word 920321725, 347808079, 994162544, -103151149
    .word -382160, 4996916, -3590847, 15515989
    .word -24461225, 319841658, -229842258, 993144500
    .word -606391, -10594080, 4468561, 12175781
    .word -38813761, -678103876, 286022810, 779345096
    .word 1648639, 2205546, 16010558, 2799690
    .word 105525774, 141172173, 1024800779, 179202030
    .word 13682589, 2004823, -4269300, 3773314
    .word 875792578, 128324333, -273268550, 241521571
    .word -6356706, 14210459, -11074316, -6154425
    .word -406878840, 909580382, -708842732, -393931276
    .word 12759331, -15111271, -2642327, 7828558
    .word 816696854, -967239386, -169129569, 501088865
    .word 10619470, 14636455, 2301665, 12748610
    .word 679729034, 936847453, 147324540, 816010626
    .word 2356934, -1032843, -11551106, -8063703
    .word 150862187, -66110020, -739361016, -516139982
    .word -7281244, 1852603, -3540749, -1838575
    .word -466056494, 118581064, -226635595, -117683162
    .word 9039793, 9667267, 15916022, 6563057
    .word 578617367, 618780604, 1018749737, 420086916
    .word 13996293, 11987540, -14885791, -15402979
    .word 895872085, 767296201, -952806905, -985910977
    .word 6209026, 10669950, -16643459, 16376788
    .word 397426166, 682960149, -1065311387, 1048242360
    .word 11566352, -6757468, 12710337, 5220545
    .word 740336879, -432530738, 813560855, 334155661
    .word 6208165, 5270033, 12766306, -9672720
    .word 397371055, 337323279, 817143309, -619129639
    .word 6015232, -10449793, 10320385, 10640467
    .word 385021836, -668868381, 660585258, 681073006
    .word 878186, 16014267, 4851793, -10244525
    .word 56210764, 1025038184, 310552652, -655729626
    .word -8597020, -15653027, -6337426, 1801020
    .word -550276436, -1001916002, -405644769, 115279349
    .word -10946023, -15460491, 5915876, 7091097
    .word -700630977, -989592194, 378662276, 453885600
    .word -10090928, 3425390, -8277873, 3322449
    .word -645898218, 219251718, -529848535, 212662689
    .word -12620891, -3692440, -3720230, 158302
    .word -807835613, -236345004, -238123781, 10132565
    .word 11790682, 5695786, 6665666, 2578535
    .word 754695751, 364574797, 426654693, 165046382
    .word 10669588, 5393742, -16736232, 13597375
    .word 682936978, 345241621, -1071249584, 870338217
    .word 5084772, 8131308, 7076354, -14217381
    .word 325465128, 520467230, 452941933, -910023444
    .word -10089674, 16140428, -2101717, 13657091
    .word -645817952, 1033113474, -134526306, 874160507
    .word -4711250, 5959590, 2271277, 13660053
    .word -301556802, 381460314, 145379470, 874350098
    .word 9031846, -14711719, -856825, 9298305
    .word 578108697, -941664937, -54843493, 595164154
    .word 13663747, -9283470, -606391, 4468561
    .word 874586543, -594214598, -38813761, 286022810
    .word -2269872, -7264389, -1540678, 15718276
    .word -145289539, -464977642, -98615427, 1006092448
    .word 11836922, 608390, -5809356, -2009969
    .word 757655473, 38941712, -371844164, -128653717
    .word -6356706, -11074316, 2356934, -11551106
    .word -406878840, -708842732, 150862187, -739361016
    .word -14668060, 926175, 375524, -10561100
    .word -938870420, 59282435, 24036469, -675992899
    .word -16123009, 5288089, 10736463, 9412810
    .word -1031998522, 338479004, 687217500, 602493369
    .word 13996293, -14885791, 6208165, 12766306
    .word 895872085, -952806905, 397371055, 817143309
    .word -10529006, -16258972, -13038700, -15117992
    .word -673938632, -1040701216, -834578652, -967669583
    .word -8031498, 5022566, -5987573, -15724094
    .word -514078610, 321483458, -383251444, -1006464845
    .word -8597020, -6337426, -12620891, -3720230
    .word -550276436, -405644769, -807835613, -238123781
    .word -14500877, -10203649, 5314697, 2408670
    .word -928169402, -653113242, 340182124, 154173695
    .word -3314896, 12226311, 3492970, 3248671
    .word -212179238, 782579410, 223577365, 207940321
    .word 5084772, 7076354, 9031846, -856825
    .word 325465128, 452941933, 578108697, -54843493
    .word 14378272, -9784636, 5433838, -3926055
    .word 920321725, -626293137, 347808079, -251298189
    .word -2899060, -9065347, -2821829, 5153810
    .word -185562486, -580253022, -180619099, 329884099
    .word 11836922, -5809356, -16123009, 10736463
    .word 757655473, -371844164, -1031998522, 687217500
    .word 15531894, -12537949, -1611540, 3077907
    .word 994162544, -802526677, -103151149, 197010091
    .word 3346823, 16242739, -9490865, -10822100
    .word 214222816, 1039662177, -607489498, -692698937
    .word -8031498, -5987573, -3314896, 3492970
    .word -514078610, -383251444, -212179238, 223577365
    .word 1648639, -3337194, 2205546, -4445871
    .word 105525774, -213606485, 141172173, -284570473
    .word 6206901, 13795999, 6881540, -228430
    .word 397290149, 883051704, 440472315, -14621304
    .word -2899060, -2821829, 3346823, -9490865
    .word -185562486, -180619099, 214222816, -607489498
    .word 16010558, -7661948, 2799690, -16193980
    .word 1024800779, -490424524, 179202030, -1036541220
    .word -486199, -10162598, -13107968, -4216711
    .word -31120534, -650485658, -839012345, -269902443
    .word 6206901, 6881540, -486199, -13107968
    .word 397290149, 440472315, -31120534, -839012345
.Lwntt_i2_128:
    .word 1, 64
    .word 486199, 31120534
    .word -6206901, -397290149
    .word -3346823, -214222816
    .word 2899060, 185562486
    .word 3314896, 212179238
    .word 8031498, 514078610
    .word 16123009, 1031998522
    .word -11836922, -757655473
    .word -9031846, -578108697
    .word -5084772, -325465128
    .word 12620891, 807835613
    .word 8597020, 550276436
    .word -6208165, -397371055
    .word -13996293, -895872085
    .word -2356934, -150862187
    .word 6356706, 406878840
    .word 606391, 38813761
    .word -13663747, -874586543
    .word 2101717, 134526306
    .word 10089674, 645817952
    .word -6665666, -426654693
    .word -11790682, -754695751
    .word -5915876, -378662276
    .word 10946023, 700630977
    .word -10320385, -660585258
    .word -6015232, -385021836
    .word 16643459, 1065311387
    .word -6209026, -397426166
    .word 3540749, 226635595
    .word 7281244, 466056494
    .word 2642327, 169129569
    .word -12759331, -816696854
    .word -16010558, -1024800779
    .word -1648639, -105525774
    .word -15531894, -994162544
    .word -14378272, -920321725
    .word 14500877, 928169402
    .word 10529006, 673938632
    .word 14668060, 938870420
    .word 2269872, 145289539
    .word 4711250, 301556802
    .word -10669588, -682936978
    .word 10090928, 645898218
    .word -878186, -56210764
    .word -11566352, -740336879
    .word -9039793, -578617367
    .word -10619470, -679729034
    .word -13682589, -875792578
    .word 382160, 24461225
    .word 4043534, 258817762
    .word 13090077, 837867182
    .word -15930566, -1019680666
    .word 5541186, 354679189
    .word -6519423, -417293999
    .word -1754428, -112297097
    .word 16179053, 1035585775
    .word -6173810, -395172067
    .word 14852863, 950699256
    .word 5501183, 352118685
    .word 3257440, 208501606
    .word -13137862, -840925795
    .word -255445, -16350475
    .word 6244019, 399665991
.Lwntt_i2_64:
    .word 1, 64
    .word -6206901, -397290149
    .word 2899060, 185562486
    .word 8031498, 514078610
    .word -11836922, -757655473
    .word -5084772, -325465128
    .word 8597020, 550276436
    .word -13996293, -895872085
    .word 6356706, 406878840
    .word -13663747, -874586543
    .word 10089674, 645817952
    .word -11790682, -754695751
    .word 10946023, 700630977
    .word -6015232, -385021836
    .word -6209026, -397426166
    .word 7281244, 466056494
    .word -12759331, -816696854
    .word -1648639, -105525774
    .word -14378272, -920321725
    .word 10529006, 673938632
    .word 2269872, 145289539
    .word -10669588, -682936978
    .word -878186, -56210764
    .word -9039793, -578617367
    .word -13682589, -875792578
    .word 4043534, 258817762
    .word -15930566, -1019680666
    .word -6519423, -417293999
    .word 16179053, 1035585775
    .word 14852863, 950699256
    .word 3257440, 208501606
    .word -255445, -16350475
.Lwntt_i2_32:
    .word 1, 64
    .word 2899060, 185562486
    .word -11836922, -757655473
    .word 8597020, 550276436
    .word 6356706, 406878840
    .word 10089674, 645817952
    .word 10946023, 700630977
    .word -6209026, -397426166
    .word -12759331, -816696854
    .word -14378272, -920321725
    .word 2269872, 145289539
    .word -878186, -56210764
    .word -13682589, -875792578
    .word -15930566, -1019680666
    .word 16179053, 1035585775
    .word 3257440, 208501606
.Lwntt_i2_16:
    .word 1, 64
    .word -11836922, -757655473
    .word 6356706, 406878840
    .word 10946023, 700630977
    .word -12759331, -816696854
    .word 2269872, 145289539
    .word -13682589, -875792578
    .word 16179053, 1035585775
.Lwntt_i2_pair512:
    .word 8388608, 14027166, -852560, -13419936
    .word 536936440, 897848198, -54570500, -858980734
    .word -2896434, 4720547, 2371176, -6859593
    .word -185394402, 302151883, 151773787, -439067536
    .word 1, 13107968, 486199, -6881540
    .word 64, 839012345, 31120534, -440472315
    .word -13896413, 15778022, 594195, 9425485
    .word -889478984, 1009916659, 38033122, 603304668
    .word -1469128, 13777357, 6720030, 11093152
    .word -94035668, 881858470, 430134414, 710048383
    .word -6206901, 9490865, -3346823, 2821829
    .word -397290149, 607489498, -214222816, 180619099
    .word 11861547, 7513665, -4937102, -12699652
    .word 759231665, 480933253, -316013094, -812876932
    .word -1889742, 11111971, 5847562, -5666198
    .word -120958250, 711252946, 374289646, -362680934
    .word 2899060, -3492970, 3314896, 5987573
    .word 185562486, -223577365, 212179238, 383251444
    .word 4211912, 7965090, 11906041, 12368395
    .word 269595270, 509827980, 762079629, 791673896
    .word -14691913, -15129218, -10310879, -14529658
    .word -940397199, -968388135, -659976800, -930011611
    .word 8031498, -10736463, 16123009, 5809356
    .word 514078610, -687217500, 1031998522, 371844164
    .word 15483019, 4044011, -2817147, 5977399
    .word 991034162, 258848294, -180319414, 382600229
    .word 8841983, 73857, -14154044, -13331896
    .word 565955982, 4727425, -905969381, -853345487
    .word -11836922, 856825, -9031846, -7076354
    .word -757655473, 54843493, -578108697, -452941933
    .word 5040743, 10154641, -1546228, 8124787
    .word 322646928, 649976347, -98970670, 520049835
    .word -9138878, 10338953, -4665001, 4155433
    .word -584959581, 661773755, -298596505, 265980172
    .word -5084772, 3720230, 12620891, 6337426
    .word -325465128, 238123781, 807835613, 405644769
    .word -14361656, 9357650, -12106213, 13085896
    .word -919258171, 598962698, -774892200, 837599565
    .word -7363453, 8717611, -15388988, -374636
    .word -471318512, 557995202, -985015444, -23979630
    .word 8597020, -12766306, -6208165, 14885791
    .word 550276436, -817143309, -397371055, 952806905
    .word 7552244, -14027546, 8918556, -2158028
    .word 483402611, -897872521, 570857252, -138130650
    .word -14124551, 12576705, -16371905, -2868991
    .word -904081599, 805007364, -1047929810, -183637835
    .word -13996293, 11551106, -2356934, 11074316
    .word -895872085, 739361016, -150862187, 708842732
    .word 10397928, 768380, 13253416, -11366571
    .word 665548616, 49182322, 848322154, -727549334
    .word 8808207, -2376314, 14916177, -11744097
    .word 563794054, -152102659, 954751846, -751713948
    .word 6356706, -4468561, 606391, 9283470
    .word 406878840, -286022810, 38813761, 594214598
    .word -3234499, 2585125, -14319784, -3942989
    .word -207033202, 165468194, -916578036, -252382097
    .word 8668828, 11464783, -10504697, -2812936
    .word 554872709, 733835670, -672382666, -180049877
    .word -13663747, -13657091, 2101717, -16140428
    .word -874586543, -874160507, 134526306, -1033113474
    .word -5233100, -11085156, 622213, -11052631
    .word -334959279, -709536576, 39826492, -707454722
    .word 14419147, 12389626, -5375193, -732796
    .word 922938044, 793032846, -344054341, -46904668
    .word 10089674, -2578535, -6665666, -5695786
    .word 645817952, -165046382, -426654693, -364574797
    .word -4630168, 1474310, -4050342, 12888058
    .word -296366921, 94367357, -259253527, 824936388
    .word -2916256, -5035428, -9960792, -13653801
    .word -186663164, -322306726, -637568497, -873949921
    .word -11790682, -7091097, -5915876, 15460491
    .word -754695751, -453885600, -378662276, 989592194
    .word 11010931, 5097685, -1649506, -1979611
    .word 704785596, 326291661, -105581269, -126710568
    .word -9958987, 15133392, -3064332, 6588443
    .word -637452963, 968655303, -196141185, 421711818
    .word 10946023, -10640467, -10320385, 10449793
    .word 700630977, -681073006, -660585258, 668868381
    .word 10567527, -8246223, -912046, 7179267
    .word 676404277, -527822688, -58378068, 459529169
    .word 2216101, 16300549, -5338909, 8872408
    .word 141847775, 1043362468, -341731881, 567903419
    .word -6015232, -16376788, 16643459, -10669950
    .word -385021836, -1048242360, 1065311387, -682960149
    .word -11098644, -6554540, -1049025, 8924990
    .word -710399914, -419541761, -67145795, 571269078
    .word -2982656, 16466774, -16193538, -12232920
    .word -190913283, 1054002167, -1036512929, -783002438
    .word -6209026, 1838575, 3540749, -1852603
    .word -397426166, 117683162, 226635595, -118581064
    .word -14062087, 1516822, -2682901, -12273896
    .word -900083415, 97088457, -171726622, -785625222
    .word 15401944, 12133716, 9152065, 2520595
    .word 985844729, 776652607, 585803652, 161337770
    .word 7281244, -7828558, 2642327, 15111271
    .word 466056494, -501088865, 169129569, 967239386
    .word 15687558, 7381981, 13319261, 8930549
    .word 1004126256, 472504449, 852536748, 571624897
    .word 8102793, 9978415, 10755299, -15941531
    .word 518642047, 638696507, 688423152, -1020382512
    .word -12759331, -2799690, -16010558, -2205546
    .word -816696854, -179202030, -1024800779, -141172173
    .word 8499136, -2621030, -7568127, 6479385
    .word 544011095, -167766394, -484419247, 414731254
    .word -11367744, 16013374, -7006993, 8872734
    .word -727624416, 1024981025, -448502287, 567924286
    .word -1648639, 1611540, -15531894, -5433838
    .word -105525774, 103151149, -994162544, -347808079
    .word 10617122, 285301, -16119135, -5485674
    .word 679578744, 18261493, -1031750555, -351125988
    .word -3898687, -4778794, 8880384, 12066606
    .word -249546423, -305880146, 568413946, 772357043
    .word -14378272, -5314697, 14500877, 13038700
    .word -920321725, -340182124, 928169402, 834578652
    .word 12798795, 15967741, 16552976, -11622974
    .word 819222858, 1022060157, 1059519768, -743961129
    .word -10780887, 16624255, 7401549, -7908911
    .word -690060983, 1064082181, 473756954, -506232085
    .word 10529006, -375524, 14668060, 1540678
    .word 673938632, -24036469, 938870420, 98615427
    .word 12575130, -14725004, -14461336, 6227106
    .word 804906551, -942515281, -925638469, 398583427
    .word 13322008, -16180936, 16575631, 155292
    .word 852712577, -1035706302, 1060969865, 9939901
    .word 2269872, -2271277, 4711250, 16736232
    .word 145289539, -145379470, 301556802, 1071249584
    .word 3518012, -9357703, -10077448, -3251123
    .word 225180249, -598966090, -645035392, -208097268
    .word -13992954, -3479808, -4133527, 14556858
    .word -895658363, -222734895, -264578017, 931752624
    .word -10669588, 8277873, 10090928, -4851793
    .word -682936978, 529848535, 645898218, -310552652
    .word -9364546, -11741001, 12524991, -2174059
    .word -599404096, -751515779, 801697264, -139156759
    .word 10645351, -2775556, 15593101, -14438419
    .word 681385621, -177657265, 998080270, -924171602
    .word -878186, -12710337, -11566352, -15916022
    .word -56210764, -813560855, -740336879, -1018749737
    .word 16232942, -7305997, -16468987, 11605781
    .word 1039035092, -467640879, -1054143816, 742860643
    .word 15622533, -10896830, 14011546, -6566849
    .word 999964148, -697482241, 896848396, -420329633
    .word -9039793, -2301665, -10619470, 4269300
    .word -578617367, -147324540, -679729034, 273268550
    .word -8209096, 7044809, -14481319, -11412600
    .word -525446270, 450922807, -926917537, -730495550
    .word -2173385, 6517511, 3725804, -11146683
    .word -139113617, 417171616, 238480560, -713474785
    .word -13682589, 3590847, 382160, 7334084
    .word -875792578, 229842258, 24461225, 469438667
    .word -5525573, -8363676, 3805665, -5121981
    .word -353679835, -535340597, 243592288, -327846795
    .word 3800537, 11551376, -1166645, 14009041
    .word 243264056, 739378298, -74674393, 896688056
    .word 4043534, -6160655, 13090077, 2686341
    .word 258817762, -394330044, 837867182, 171946808
    .word 15168248, -9412113, 9431785, 5273943
    .word 970886359, -602448755, 603707917, 337573550
    .word -1071749, 8146698, 13915304, -6390559
    .word -68600308, 521452310, 890688156, -409045696
    .word -15930566, 15238786, 5541186, -6156981
    .word -1019680666, 975401342, 354679189, -394094880
    .word -13217629, 5387302, -2726619, 656421
    .word -846031506, 344829411, -174524915, 42016072
    .word -13008104, -2814981, 13681761, 13314329
    .word -832620269, -180180773, 875739580, 852221061
    .word -6519423, 10813606, -1754428, -8236665
    .word -417293999, 692155255, -112297097, -527210901
    .word 1298494, -7514829, -4965300, -13122102
    .word 83113759, -481007758, -317817987, -839917032
    .word 13320837, 11500359, -350888, 10122669
    .word 852637624, 736112812, -22459573, 647929890
    .word 16179053, 10588996, -6173810, -7047120
    .word 1035585775, 677778460, -395172067, -451070729
    .word 9792977, -3544997, -9395865, 12763959
    .word 626827026, -226907500, -601408756, 816993082
    .word -12976254, -2568642, 2068933, -1590747
    .word -830581621, -164413153, 132427874, -101820234
    .word 14852863, -8081092, 5501183, -5983912
    .word 950699256, -517253014, 352118685, -383017112
    .word 5998731, 7466298, -12730878, -15283386
    .word 383965643, 477901395, -814875640, -978256091
    .word -1496707, 6572730, 6951733, 16318208
    .word -95800940, 420706063, 444965216, 1044492782
    .word 3257440, 12543141, -13137862, -15695768
    .word 208501606, 802859005, -840925795, -1004651760
    .word 12667722, -6291761, -4929255, -4800717
    .word 810833162, -402721852, -315510825, -307283389
    .word 9362837, -14845980, -2417187, 13368643
    .word 599294706, -950258690, -154718850, 855697582
    .word -255445, -7702823, 6244019, -14921815
    .word -16350475, -493040843, 399665991, -955112722
.Lwntt_bottom2:
    .word 13682589, 875792578
    .word 12759331, 816696854
    .word -6356706, -406878840
    .word 12759331, 816696854
    .word 6356706, 406878840
    .word -12759331, -816696854
    .word -13682589, -875792578
    .word -12759331, -816696854
.Lwntt_crt:
    .word 16377, 16377, 16377, 16377
    .word 1048576, 1048576, 1048576, 1048576
    .word -12288, -12288, -12288, -12288
    .word -786528, -786528, -786528, -786528
    .word 6708975, 6708975, 6708975, 6708975
    .word 429426807, 429426807, 429426807, 429426807
    .word 33540097, 33540097, 33540097, 33540097
    .quad 33538049, 1124869416650753
    .word 33538049, 33538049, 33538049, 33538049
    .word 301959169, 301959169, 301959169, 301959169
    .word 261904, 261904, 261904, 261904
.section .note.GNU-stack,"",%progbits
