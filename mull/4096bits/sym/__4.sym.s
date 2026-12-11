// @id: mull_4096bits__4
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_4096bits__2
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b8 u8 l29 columns tile-ranges ld4 join-scale scale-tail pack4 paircarry shift vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v28, v29, v30, v31
// Digits: 128 unsigned radix-2^32; transform length: 256.
// @wide-ntt-neon-pool: d8-d15
// Modulus 33538049; root 12475334; maximum spectrum magnitude 169769872; normalize sum after spans 16.
// Modulus 33540097; root 1467624; maximum spectrum magnitude 169520256; normalize sum after spans 16.
// Modulus 33550337; root 14921815; maximum spectrum magnitude 168271688; normalize sum after spans 16.

.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
    str x30, [sp, #-16]!
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #1, lsl #12
    add x3, sp, #0
    add x4, x3, #1024
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f0_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f0_16
    bl .Lwntt_forward_reduced
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f0_16
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x8, x4
    mov x9, #1024
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_i0_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #1024
    mov x9, #64
    adr x7, .Lwntt_i0_pair256
    bl .Lwntt_join_scaled
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f1_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f1_16
    bl .Lwntt_forward_reduced
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f1_16
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x8, x4
    mov x9, #1024
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_i1_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #2048
    mov x9, #64
    adr x7, .Lwntt_i1_pair256
    bl .Lwntt_join_fused
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldr q26, [x7, #80]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    adr x7, .Lwntt_f2_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f2_16
    bl .Lwntt_forward_reduced
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f2_16
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x8, x4
    mov x9, #1024
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_00000000
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_i2_16
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x8, x4
    mov x9, #64
    adr x7, .Lwntt_i2_pair256
    bl .Lwntt_join_fused
    mov x5, x4
    adr x7, .Lwntt_crt
    mov x11, #0
    add x8, x4, #1024
    add x6, x4, #2048
    mov x9, #1024
    bl .Lwntt_pack
    b .Lwntt_restore
.Lwntt_partition0:

    // Fuse the first two DIF layers and put the four quadrants in different lanes.
slothy_zone0_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ushr v<high_digit_2>.4s, v<input_1>.4s, #25
    and v<and_3>.16b, v<input_1>.16b, v26.16b
    mla v<and_3>.4s, v<high_digit_2>.4s, v25.4s
    ldr q<input_4>, [x5, #256] // @slothy:reads=[ntt_x5_256]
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
    str q<add_29>, [x8, #256] // @slothy:writes=[ntt_x8_256]
    str q<sub_26>, [x8, #512] // @slothy:writes=[ntt_x8_512]
    str q<sub_30>, [x8, #768] // @slothy:writes=[ntt_x8_768]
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
    str q<add_36>, [x8, #256] // @slothy:writes=[ntt_x8_256]
    mul v<mul_37>.4s, v<sub_22>.4s, v30.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_22>.4s, v31.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    sshr v<sign_39>.4s, v<mul_37>.4s, #31
    and v<and_40>.16b, v<sign_39>.16b, v28.16b
    add v<add_41>.4s, v<mul_37>.4s, v<and_40>.4s
    str q<add_41>, [x8, #512] // @slothy:writes=[ntt_x8_512]
    mul v<mul_42>.4s, v<sub_26>.4s, v30.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<sub_26>.4s, v31.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    sshr v<sign_44>.4s, v<mul_42>.4s, #31
    and v<and_45>.16b, v<sign_44>.16b, v28.16b
    add v<add_46>.4s, v<mul_42>.4s, v<and_45>.4s
    str q<add_46>, [x8, #768] // @slothy:writes=[ntt_x8_768]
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
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct coefficients above one machine word and integrate the outgoing carry.
slothy_zone7_begin:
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
slothy_zone7_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
    ret
.Lwntt_restore:
    add sp, sp, #1, lsl #12
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ldr x30, [sp], #16
    ret
.size mul4096, .-mul4096

.section .rodata
.p2align 4
.Lwntt_constants0:
    .word 33538049, 33538049, 33538049, 33538049
    .word 234897409, 234897409, 234897409, 234897409
    .word -16760833, -16760833, -16760833, -16760833
    .word -1073217312, -1073217312, -1073217312, -1073217312
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 16383, 16383, 16383, 16383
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
.Lwntt_f0_pair256:
    .word 1, 12475334, 4804125, 242917
    .word 64, 798811397, 307614193, 15554282
    .word 12389077, -11778548, 6966236, 14128643
    .word 793288252, -754195309, 446056892, 904674861
    .word 1, 4804125, 6139687, 15240698
    .word 64, 307614193, 393131915, 975881147
    .word 6139687, 13679621, 15240698, -2692051
    .word 393131915, 875923415, 975881147, -172375427
    .word -11508228, -12187981, 4865265, -13684730
    .word -736886378, -780411821, 311529065, -876250551
    .word -4476561, 13464684, 16083485, 2192338
    .word -286639856, 862160727, 1029845864, 140378172
    .word -4476561, -7054995, 13464684, 4932339
    .word -286639856, -451740243, 862160727, 315823897
    .word 4109045, 8269294, 4321421, -2530073
    .word 263107343, 529493342, 276706046, -162003771
    .word 10424339, 7918399, 10522988, 3875105
    .word 667483596, 507025092, 673800216, 248127869
    .word 16083485, 2414503, 2192338, 3983588
    .word 1029845864, 154603677, 140378172, 255074172
    .word -9354257, 5691357, -12995016, -4613772
    .word -598964893, 364424779, -832087292, -295425650
    .word -12659089, 6293486, 8104054, 9474757
    .word -810577462, 402979859, 518912816, 606680661
    .word 10424339, 5489875, 7918399, -7694833
    .word 667483596, 351523632, 507025092, -492709878
    .word -11625558, -8515645, 10868558, -7794690
    .word -744399166, -545267508, 695927500, -499103848
    .word 9793727, -5451882, 16753300, 1991810
    .word 627104713, -349090892, 1072734964, 127538111
    .word 10522988, 6005586, 3875105, 9657314
    .word 673800216, 384545259, 248127869, 618370016
    .word -1612194, 8748357, -5078337, -5531725
    .word -103230819, 560168351, -325172334, -354203340
    .word -4234185, 10542453, 12087618, 279779
    .word -271120215, 675046584, 773985452, 17914603
    .word -12659089, 16460002, 6293486, -4209803
    .word -810577462, 1053954723, 402979859, -269559005
    .word -13837516, 15667338, -14570591, 16624902
    .word -886033631, 1003199446, -932973350, 1064513478
    .word -11101398, 3695491, -304118, -2858163
    .word -710836539, 236626957, -19473060, -183011788
    .word 8104054, -3686954, 9474757, -3914684
    .word 518912816, -236080323, 606680661, -250662162
    .word -1517525, -6252732, -12851201, -15923866
    .word -97169043, -400370329, -822878636, -1019625258
    .word 8008960, -12222564, -7244859, 8861992
    .word 512823827, -782626214, -463897475, 567444544
    .word 9793727, -2604505, -5451882, 7737795
    .word 627104713, -166769746, -349090892, 495460789
    .word 9801917, 13483701, 200391, -15054915
    .word 627629129, 863378410, 12831289, -963985227
    .word 12389077, 6966236, -11508228, 4865265
    .word 793288252, 446056892, -736886378, 311529065
    .word 16753300, -4340882, 1991810, -13179805
    .word 1072734964, -277952159, 127538111, -843919565
    .word -6283670, 14671448, -5309948, 6958747
    .word -402351329, 939431351, -340002679, 445577362
    .word 4109045, 4321421, -9354257, -12995016
    .word 263107343, 276706046, -598964893, -832087292
    .word -4234185, -8923153, 10542453, -10630913
    .word -271120215, -571360760, 675046584, -680710790
    .word -10181218, -3273776, 13199301, 5414501
    .word -651916251, -209624013, 845167918, 346697339
    .word -11625558, 10868558, -1612194, -5078337
    .word -744399166, 695927500, -103230819, -325172334
    .word 12087618, 9171810, 279779, -1826293
    .word 773985452, 587282582, 17914603, -116939848
    .word -1626704, -3497530, 12671784, -8762250
    .word -104159912, -223951265, 811390339, -561057937
    .word -13837516, -14570591, -1517525, -12851201
    .word -886033631, -932973350, -97169043, -822878636
    .word -11101398, 14988069, 3695491, 9146026
    .word -710836539, 959704993, 236626957, 585631599
    .word 9900307, 2540610, -7203465, 6457827
    .word 633929165, 162678468, -461246964, 413502821
    .word 9801917, 200391, -6283670, -5309948
    .word 627629129, 12831289, -402351329, -340002679
    .word -304118, -15370336, -2858163, 8889741
    .word -19473060, -984182032, -183011788, 569221347
    .word -9818328, 3599170, 7257433, -13966190
    .word -628679946, 230459402, 464702604, -894272790
    .word -10181218, 13199301, -1626704, 12671784
    .word -651916251, 845167918, -104159912, 811390339
    .word 8008960, 8308927, -12222564, 3851879
    .word 512823827, 532031093, -782626214, 246640679
    .word -3820491, -7231673, -16553537, 2679681
    .word -244630865, -463053158, -1059943887, 171583360
    .word 9900307, -7203465, -9818328, 7257433
    .word 633929165, -461246964, -628679946, 464702604
    .word -7244859, -12177316, 8861992, 9707572
    .word -463897475, -779728928, 567444544, 621588099
    .word -6841570, 9451573, 76436, 10820456
    .word -438074370, 605196160, 4894294, 692847468
    .word -3820491, -16553537, -6841570, 76436
    .word -244630865, -1059943887, -438074370, 4894294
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
.Lwntt_i0_pair256:
    .word 1, -10820456, -76436, -9451573
    .word 64, -692847468, -4894294, -605196160
    .word -12389077, -9707572, -8861992, 12177316
    .word -793288252, -621588099, -567444544, 779728928
    .word 1, -76436, 6841570, 16553537
    .word 64, -4894294, 438074370, 1059943887
    .word 6841570, -2679681, 16553537, 7231673
    .word 438074370, -171583360, 1059943887, 463053158
    .word 7244859, -3851879, 12222564, -8308927
    .word 463897475, -246640679, 782626214, -532031093
    .word 3820491, -7257433, 9818328, 7203465
    .word 244630865, -464702604, 628679946, 461246964
    .word 3820491, 13966190, -7257433, -3599170
    .word 244630865, 894272790, -464702604, -230459402
    .word -8008960, -8889741, 2858163, 15370336
    .word -512823827, -569221347, 183011788, 984182032
    .word -9900307, -12671784, 1626704, -13199301
    .word -633929165, -811390339, 104159912, -845167918
    .word 9818328, -6457827, 7203465, -2540610
    .word 628679946, -413502821, 461246964, -162678468
    .word 304118, -9146026, -3695491, -14988069
    .word 19473060, -585631599, -236626957, -959704993
    .word 10181218, 5309948, 6283670, -200391
    .word 651916251, 340002679, 402351329, -12831289
    .word -9900307, 8762250, -12671784, 3497530
    .word -633929165, 561057937, -811390339, 223951265
    .word 11101398, 1826293, -279779, -9171810
    .word 710836539, 116939848, -17914603, -587282582
    .word -9801917, 12851201, 1517525, 14570591
    .word -627629129, 822878636, 97169043, 932973350
    .word 1626704, -5414501, -13199301, 3273776
    .word 104159912, -346697339, -845167918, 209624013
    .word -12087618, 10630913, -10542453, 8923153
    .word -773985452, 680710790, -675046584, 571360760
    .word 13837516, 5078337, 1612194, -10868558
    .word 886033631, 325172334, 103230819, -695927500
    .word 10181218, -6958747, 5309948, -14671448
    .word 651916251, -445577362, 340002679, -939431351
    .word 4234185, 13179805, -1991810, 4340882
    .word 271120215, 843919565, -127538111, 277952159
    .word 11625558, 12995016, 9354257, -4321421
    .word 744399166, 832087292, 598964893, -276706046
    .word 6283670, 15054915, -200391, -13483701
    .word 402351329, 963985227, -12831289, -863378410
    .word -16753300, -7737795, 5451882, 2604505
    .word -1072734964, -495460789, 349090892, 166769746
    .word -4109045, -4865265, 11508228, -6966236
    .word -263107343, -311529065, 736886378, -446056892
    .word -9801917, 15923866, 12851201, 6252732
    .word -627629129, 1019625258, 822878636, 400370329
    .word -9793727, 3914684, -9474757, 3686954
    .word -627104713, 250662162, -606680661, 236080323
    .word -12389077, -8861992, 7244859, 12222564
    .word -793288252, -567444544, 463897475, 782626214
    .word 1517525, -16624902, 14570591, -15667338
    .word 97169043, -1064513478, 932973350, -1003199446
    .word -8104054, 4209803, -6293486, -16460002
    .word -518912816, 269559005, -402979859, -1053954723
    .word -8008960, 2858163, 304118, -3695491
    .word -512823827, 183011788, 19473060, -236626957
    .word 13837516, 5531725, 5078337, -8748357
    .word 886033631, 354203340, 325172334, -560168351
    .word 12659089, -9657314, -3875105, -6005586
    .word 810577462, -618370016, -248127869, -384545259
    .word 11101398, -279779, -12087618, -10542453
    .word 710836539, -17914603, -773985452, -675046584
    .word 1612194, 7794690, -10868558, 8515645
    .word 103230819, 499103848, -695927500, 545267508
    .word -10522988, 7694833, -7918399, -5489875
    .word -673800216, 492709878, -507025092, -351523632
    .word 4234185, -1991810, -16753300, 5451882
    .word 271120215, -127538111, -1072734964, 349090892
    .word 11625558, 4613772, 12995016, -5691357
    .word 744399166, 295425650, 832087292, -364424779
    .word -10424339, -3983588, -2192338, -2414503
    .word -667483596, -255074172, -140378172, -154603677
    .word -9793727, -9474757, -8104054, -6293486
    .word -627104713, -606680661, -518912816, -402979859
    .word 9354257, 2530073, -4321421, -8269294
    .word 598964893, 162003771, -276706046, -529493342
    .word -16083485, -4932339, -13464684, 7054995
    .word -1029845864, -315823897, -862160727, 451740243
    .word 12659089, -3875105, -10522988, -7918399
    .word 810577462, -248127869, -673800216, -507025092
    .word -4109045, 13684730, -4865265, 12187981
    .word -263107343, 876250551, -311529065, 780411821
    .word 4476561, 2692051, -15240698, -13679621
    .word 286639856, 172375427, -975881147, -875923415
    .word -10424339, -2192338, -16083485, -13464684
    .word -667483596, -140378172, -1029845864, -862160727
    .word 11508228, -14128643, -6966236, 11778548
    .word 736886378, -904674861, -446056892, 754195309
    .word -6139687, -242917, -4804125, -12475334
    .word -393131915, -15554282, -307614193, -798811397
    .word 4476561, -15240698, -6139687, -4804125
    .word 286639856, -975881147, -393131915, -307614193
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
    .word -16762881, -16762881, -16762881, -16762881
    .word -1073282908, -1073282908, -1073282908, -1073282908
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 14335, 14335, 14335, 14335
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
.Lwntt_f1_pair256:
    .word 1, 1467624, 8716133, 14222774
    .word 64, 93968081, 558070929, 910646579
    .word -14776120, -2602269, -8673660, 2671152
    .word -946075859, -166616397, -555351495, 171026793
    .word 1, 8716133, 5101026, -1092100
    .word 64, 558070929, 326605195, -69924273
    .word 5101026, 3751145, -1092100, -11555061
    .word 326605195, 240175887, -69924273, -739839976
    .word 13165294, -10558110, -12057222, -15064201
    .word 842938933, -676007842, -771992016, -964520923
    .word -8080118, 11916615, -3439320, -2032609
    .word -517348572, 762989321, -220210558, -130142575
    .word -8080118, -4243924, 11916615, -4466823
    .word -517348572, -271727222, 762989321, -285998855
    .word 9270969, -15162625, -16495925, -3235951
    .word 593595610, -970822751, -1056190422, -207189379
    .word -7423851, -7010836, -5490948, 7109484
    .word -475329533, -448885275, -351570869, 455201445
    .word -3439320, -11677665, -2032609, -15983739
    .word -220210558, -747689985, -130142575, -1023396508
    .word -15775612, -4906982, -9083316, -12067467
    .word -1010070687, -314181071, -581580685, -772647976
    .word 652440, -3171927, -3341676, -3903332
    .word 41774007, -203090091, -213958671, -249920018
    .word -7423851, 11530232, -7010836, -7916489
    .word -475329533, 738250241, -448885275, -506871840
    .word 8631472, -3773402, 4239210, 12503928
    .word 552650309, -241600944, 271425397, 800593419
    .word 6718443, 13485224, 16708888, -13520677
    .word 430164125, 863423204, 1069825879, -865693166
    .word -5490948, -1501459, 7109484, -6509908
    .word -351570869, -96134446, 455201445, -416812181
    .word 3234686, 3936587, 13690650, -5233802
    .word 207108384, 252049248, 876576088, -335106491
    .word 8681621, 15048923, 4267741, -16593946
    .word 555861217, 963542713, 273252162, -1062466447
    .word 652440, 373307, -3171927, 1571667
    .word 41774007, 23901859, -203090091, 100629679
    .word -1031799, 8863877, 10135925, -10569337
    .word -66063359, 567530586, 648976453, -676726677
    .word -12957524, -986786, -2624052, 9635130
    .word -829635970, -63181296, -168011105, 616911875
    .word -3341676, 9705807, -3903332, -8695665
    .word -213958671, 621437136, -249920018, -556760417
    .word 12655854, -1086346, 14589088, 2104149
    .word 810320838, -69555859, 934100695, 134723092
    .word -7866107, -5778674, 9158810, -16049813
    .word -503646014, -369993203, 586414366, -1027627051
    .word 6718443, -3066725, 13485224, -1429693
    .word 430164125, -196354286, 863423204, -91539459
    .word -4239008, 15635344, 13339136, -15384581
    .word -271412464, 1001089698, 854069576, -985034007
    .word -14776120, -8673660, 13165294, -12057222
    .word -946075859, -555351495, 842938933, -771992016
    .word 16708888, -7318080, -13520677, -9553532
    .word 1069825879, -468557295, -865693166, -611687371
    .word 10513692, -8457139, 15208278, 4820591
    .word 673163875, -541488229, 973745792, 308649684
    .word 9270969, -16495925, -15775612, -9083316
    .word 593595610, -1056190422, -1010070687, -581580685
    .word 8681621, 9129756, 15048923, 6694452
    .word 555861217, 584554115, 963542713, 428628045
    .word 1144992, -8200886, 13153489, 4370719
    .word 73310808, -525081027, 842183090, 279845571
    .word 8631472, 4239210, 3234686, 13690650
    .word 552650309, 271425397, 207108384, 876576088
    .word 4267741, -6296881, -16593946, -7732022
    .word 273252162, -403172626, -1062466447, -495060906
    .word -4989691, -13185689, -3866846, 9038787
    .word -319476710, -844244771, -247583916, 578729611
    .word -1031799, 10135925, 12655854, 14589088
    .word -66063359, 648976453, 810320838, 934100695
    .word -12957524, -7765334, -986786, -2968101
    .word -829635970, -497193785, -63181296, -190039652
    .word -3652673, -3315345, 15521607, -14289080
    .word -233870985, -212272766, 993807419, -914891977
    .word -4239008, 13339136, 10513692, 15208278
    .word -271412464, 854069576, 673163875, 973745792
    .word -2624052, -14214811, 9635130, 8355241
    .word -168011105, -910136729, 616911875, 534963969
    .word 15983524, -6254436, -7253395, 1263253
    .word 1023382742, -400454985, -464415686, 80882746
    .word 1144992, 13153489, -4989691, -3866846
    .word 73310808, 842183090, -319476710, -247583916
    .word -7866107, 13967632, -5778674, -5263253
    .word -503646014, 894310512, -369993203, -336992161
    .word -15520997, 3957101, 1522280, -4738547
    .word -993768362, 253362705, 97467560, -303396624
    .word -3652673, 15521607, 15983524, -7253395
    .word -233870985, 993807419, 1023382742, -464415686
    .word 9158810, -7606765, -16049813, -14791600
    .word 586414366, -487041032, -1027627051, -947067002
    .word -349766, 6208601, -13398160, -9123941
    .word -22394591, 397520291, -857848727, -584181796
    .word -15520997, 1522280, -349766, -13398160
    .word -993768362, 97467560, -22394591, -857848727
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
.Lwntt_i1_pair256:
    .word -16762881, 9428016, 6014089, -9208997
    .word -1073282908, 603650914, 385066203, -589627707
    .word -11786226, -1453617, 11272016, 2060464
    .word -754640859, -93071250, 721717353, 131926057
    .word 1, 13398160, 349766, -1522280
    .word 64, 857848727, 22394591, -97467560
    .word -8559470, 4187410, -10410375, -4369404
    .word -548040212, 268108780, -666548760, -279761375
    .word -7800846, 8526801, -3373900, 4187185
    .word -499467525, 545948502, -216021888, 268094374
    .word 15520997, 7253395, -15983524, -15521607
    .word 993768362, 464415686, -1023382742, -993807419
    .word 11014297, -15309736, -15211736, -14439659
    .word 705216288, -980241879, -973967199, -924533152
    .word 16188914, -346674, -734552, 6613205
    .word 1036533320, -22196619, -47031421, 423426014
    .word 3652673, 3866846, 4989691, -13153489
    .word 233870985, 247583916, 319476710, -842183090
    .word 11063082, -14475338, -15386472, -423437
    .word 708339862, -926817584, -985155082, -27111550
    .word -8101707, -7327629, -4171812, 15010522
    .word -518730858, -469168693, -267110082, 961083999
    .word -1144992, -15208278, -10513692, -13339136
    .word -73310808, -973745792, -673163875, -854069576
    .word 2488019, -2808467, 11498583, 9202610
    .word 159301272, -179818709, 736223839, 589218764
    .word 524677, 11027441, 3923993, 4694054
    .word 33593680, 706057863, 251242887, 300547855
    .word 4239008, -14589088, -12655854, -10135925
    .word 271412464, -934100695, -810320838, -648976453
    .word -6903208, 16092214, -13189789, -15939636
    .word -441994139, 1030341875, -844507283, -1020572709
    .word 16304895, 13394097, -14973699, -796883
    .word 1043959276, 857588584, -958726320, -51022310
    .word 1031799, -13690650, -3234686, -4239210
    .word 66063359, -876576088, -207108384, -271425397
    .word 10593605, 11483966, -17315, -7181545
    .word 678280492, 735287951, -1108634, -459815321
    .word 8131466, -13937464, -4657884, -4373308
    .word 520636248, -892378935, -298231986, -280011337
    .word -8631472, 9083316, 15775612, 16495925
    .word -552650309, 581580685, 1010070687, 1056190422
    .word 7710549, 5915430, 14559267, -8864043
    .word 493686047, 378749328, 932191335, -567541215
    .word 10731647, 824944, 7216534, -4782146
    .word 687118956, 52818981, 462055574, -306188153
    .word -9270969, 12057222, -13165294, 8673660
    .word -593595610, 771992016, -842938933, 555351495
    .word -4238042, -5214356, 10734206, 5082451
    .word -271350613, -333861415, 687282802, 325415887
    .word -7630959, -8091387, 4691212, 12559554
    .word -488590110, -518070096, 300365889, 804155004
    .word 14776120, 16049813, -9158810, 5778674
    .word 946075859, 1027627051, -586414366, 369993203
    .word 15128840, 5413873, 15377713, 9875369
    .word 968659587, 346635961, 984594267, 632293742
    .word 3833472, -12220679, 11371055, -9240211
    .word 245447067, -782457735, 728058558, -591626256
    .word 7866107, -9635130, 2624052, 986786
    .word 503646014, -616911875, 168011105, 63181296
    .word -172056, 15447389, 10589947, 8504303
    .word -11016290, 989055437, 678046280, 544508015
    .word -14290217, 5490663, -9819227, 12106294
    .word -914964776, 351552621, -628699119, 775133966
    .word 12957524, 16593946, -4267741, -15048923
    .word 829635970, 1062466447, -273252162, -963542713
    .word -8404878, -2764756, 2790207, 12540653
    .word -538142095, -177020010, 178649570, 802944823
    .word 13836009, 8360832, 7101724, -138852
    .word 885883040, 535321946, 454704593, -8890326
    .word -8681621, 13520677, -16708888, -13485224
    .word -555861217, 865693166, -1069825879, -863423204
    .word 15403405, 10429608, 3339153, -12768268
    .word 986239257, 667780199, 213797130, -817518409
    .word -911848, 7247979, -4447139, 351824
    .word -58383214, 464068914, -284738541, 22526360
    .word -6718443, 3903332, 3341676, 3171927
    .word -430164125, 249920018, 213958671, 203090091
    .word 8032023, 701717, -11069536, -8569641
    .word 514269176, 44929082, -708753095, -548691434
    .word -645195, 1931266, -2481002, -2542709
    .word -41310128, 123653851, -158851992, -162802928
    .word -652440, -7109484, 5490948, 7010836
    .word -41774007, -455201445, 351570869, 448885275
    .word 10031898, -9681624, -12691284, 8794593
    .word 642315880, -619888763, -812589327, 563094515
    .word -9501754, -6369824, 12784149, -3944042
    .word -608372162, -407842973, 818535228, -252526571
    .word 7423851, 2032609, 3439320, -11916615
    .word 475329533, 130142575, 220210558, -762989321
    .word -13951884, 5913427, -14881788, -13300923
    .word -893302209, 378621081, -952841501, -851622899
    .word -2898125, -13377862, -4452615, 12395438
    .word -185559274, -856549100, -285089155, 793647091
    .word 8080118, 1092100, -5101026, -8716133
    .word 517348572, 69924273, -326605195, -558070929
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
    .word -16773121, -16773121, -16773121, -16773121
    .word -1073610768, -1073610768, -1073610768, -1073610768
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 4095, 4095, 4095, 4095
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
.Lwntt_f2_pair256:
    .word 1, 14921815, -6244019, 7702823
    .word 64, 955112722, -399665991, 493040843
    .word 12759331, -15111271, -2642327, 7828558
    .word 816696854, -967239386, -169129569, 501088865
    .word 1, -6244019, 255445, 13137862
    .word 64, -399665991, 16350475, 840925795
    .word 255445, 15695768, 13137862, -12543141
    .word 16350475, 1004651760, 840925795, -802859005
    .word -7281244, 1852603, -3540749, -1838575
    .word -466056494, 118581064, -226635595, -117683162
    .word -3257440, -5501183, -14852863, 6173810
    .word -208501606, -352118685, -950699256, 395172067
    .word -3257440, 5983912, -5501183, 8081092
    .word -208501606, 383017112, -352118685, 517253014
    .word 6209026, 10669950, -16643459, 16376788
    .word 397426166, 682960149, -1065311387, 1048242360
    .word -16179053, 1754428, 6519423, -5541186
    .word -1035585775, 112297097, 417293999, -354679189
    .word -14852863, 7047120, 6173810, -10588996
    .word -950699256, 451070729, 395172067, -677778460
    .word 6015232, -10449793, 10320385, 10640467
    .word 385021836, -668868381, 660585258, 681073006
    .word 15930566, -13090077, -4043534, -382160
    .word 1019680666, -837867182, -258817762, -24461225
    .word -16179053, 8236665, 1754428, -10813606
    .word -1035585775, 527210901, 112297097, -692155255
    .word -10946023, -15460491, 5915876, 7091097
    .word -700630977, -989592194, 378662276, 453885600
    .word 13682589, 10619470, 9039793, 11566352
    .word 875792578, 679729034, 578617367, 740336879
    .word 6519423, 6156981, -5541186, -15238786
    .word 417293999, 394094880, -354679189, -975401342
    .word 11790682, 5695786, 6665666, 2578535
    .word 754695751, 364574797, 426654693, 165046382
    .word 878186, -10090928, 10669588, -4711250
    .word 56210764, -645898218, 682936978, -301556802
    .word 15930566, -2686341, -13090077, 6160655
    .word 1019680666, -171946808, -837867182, 394330044
    .word -10089674, 16140428, -2101717, 13657091
    .word -645817952, 1033113474, -134526306, 874160507
    .word -2269872, -14668060, -10529006, -14500877
    .word -145289539, -938870420, -673938632, -928169402
    .word -4043534, -7334084, -382160, -3590847
    .word -258817762, -469438667, -24461225, -229842258
    .word 13663747, -9283470, -606391, 4468561
    .word 874586543, -594214598, -38813761, 286022810
    .word 14378272, 15531894, 1648639, 16010558
    .word 920321725, 994162544, 105525774, 1024800779
    .word 13682589, -4269300, 10619470, 2301665
    .word 875792578, -273268550, 679729034, 147324540
    .word -6356706, -11074316, 2356934, -11551106
    .word -406878840, -708842732, 150862187, -739361016
    .word 12759331, -2642327, -7281244, -3540749
    .word 816696854, -169129569, -466056494, -226635595
    .word 9039793, 15916022, 11566352, 12710337
    .word 578617367, 1018749737, 740336879, 813560855
    .word 13996293, -14885791, 6208165, 12766306
    .word 895872085, -952806905, 397371055, 817143309
    .word 6209026, -16643459, 6015232, 10320385
    .word 397426166, -1065311387, 385021836, 660585258
    .word 878186, 4851793, -10090928, -8277873
    .word 56210764, 310552652, -645898218, -529848535
    .word -8597020, -6337426, -12620891, -3720230
    .word -550276436, -405644769, -807835613, -238123781
    .word -10946023, 5915876, 11790682, 6665666
    .word -700630977, 378662276, 754695751, 426654693
    .word 10669588, -16736232, -4711250, 2271277
    .word 682936978, -1071249584, -301556802, 145379470
    .word 5084772, 7076354, 9031846, -856825
    .word 325465128, 452941933, 578108697, -54843493
    .word -10089674, -2101717, 13663747, -606391
    .word -645817952, -134526306, 874586543, -38813761
    .word -2269872, -1540678, -14668060, 375524
    .word -145289539, -98615427, -938870420, 24036469
    .word 11836922, -5809356, -16123009, 10736463
    .word 757655473, -371844164, -1031998522, 687217500
    .word -6356706, 2356934, 13996293, 6208165
    .word -406878840, 150862187, 895872085, 397371055
    .word -10529006, -13038700, -14500877, 5314697
    .word -673938632, -834578652, -928169402, 340182124
    .word -8031498, -5987573, -3314896, 3492970
    .word -514078610, -383251444, -212179238, 223577365
    .word -8597020, -12620891, 5084772, 9031846
    .word -550276436, -807835613, 325465128, 578108697
    .word 14378272, 5433838, 15531894, -1611540
    .word 920321725, 347808079, 994162544, -103151149
    .word -2899060, -2821829, 3346823, -9490865
    .word -185562486, -180619099, 214222816, -607489498
    .word 11836922, -16123009, -8031498, -3314896
    .word 757655473, -1031998522, -514078610, -212179238
    .word 1648639, 2205546, 16010558, 2799690
    .word 105525774, 141172173, 1024800779, 179202030
    .word 6206901, 6881540, -486199, -13107968
    .word 397290149, 440472315, -31120534, -839012345
    .word -2899060, 3346823, 6206901, -486199
    .word -185562486, 214222816, 397290149, -31120534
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
.Lwntt_i2_pair256:
    .word -16773121, -1705120, 5757511, 1188390
    .word -1073610768, -109141000, 368525679, 76066243
    .word -5792868, 4742352, -2938256, 13440060
    .word -370788803, 303547573, -188071336, 860268828
    .word 1, 486199, -6206901, -3346823
    .word 64, 31120534, -397290149, -214222816
    .word -9827243, -9874204, 8423824, -9738255
    .word -629020318, -632026189, 539190539, -623324391
    .word -3779484, 11695124, 4166511, 12928579
    .word -241916500, 748579293, 266689251, 827530048
    .word 2899060, 3314896, 8031498, 16123009
    .word 185562486, 212179238, 514078610, 1031998522
    .word -2584299, -5634294, 10081486, -3092456
    .word -165415323, -360638829, 645293856, -197941341
    .word -15866371, 5242249, 15272581, -9330002
    .word -1015571685, 335544886, 977564486, -597193010
    .word -11836922, -9031846, -5084772, 12620891
    .word -757655473, -578108697, -325465128, 807835613
    .word 4827025, 9337911, 15104488, -15713225
    .word 308967307, 597699248, 966805221, -1005769145
    .word -14726906, 2772361, 5301235, 806527
    .word -942637024, 177452760, 339320451, 51624028
    .word 8597020, -6208165, -13996293, -2356934
    .word 550276436, -397371055, -895872085, -150862187
    .word -12754481, -7043505, -6468998, 4910769
    .word -816386416, -450839341, -414066405, 314327577
    .word -15933923, -3717983, -16212681, 12540943
    .word -1019895541, -237979955, -1037738230, 802718316
    .word 6356706, 606391, -13663747, 2101717
    .word 406878840, 38813761, -874586543, 134526306
    .word -10466200, 1244426, -9260336, -8100684
    .word -669918557, 79652985, -592733842, -518507055
    .word -4712043, -10750386, -5832512, 13628753
    .word -301607560, -688108681, -373326329, 872346654
    .word 10089674, -6665666, -11790682, -5915876
    .word 645817952, -426654693, -754695751, -378662276
    .word -11528475, -3299012, -12415283, -1824092
    .word -737912455, -211162538, -794675095, -116756137
    .word 13632363, -6128664, 4432202, -10677818
    .word 872577722, -392282370, 283695550, -683463762
    .word 10946023, -10320385, -6015232, 16643459
    .word 700630977, -660585258, -385021836, 1065311387
    .word 11353049, -2098050, 5426163, -5365802
    .word 726683821, -134291589, 347316819, -343453243
    .word -5965312, 1163261, -2746449, -15246207
    .word -381826566, 74457791, -175794190, -975876344
    .word -6209026, 3540749, 7281244, 2642327
    .word -397426166, 226635595, 466056494, 169129569
    .word -2175221, -6911815, -16552065, -15136254
    .word -139231136, -442410152, -1059461457, -968838494
    .word 16205586, -12039739, 10814849, -14013986
    .word 1037284095, -770637345, 692234817, -897004575
    .word -12759331, -16010558, -1648639, -15531894
    .word -816696854, -1024800779, -105525774, -994162544
    .word -12316093, 1312067, -7952747, -444385
    .word -788326160, 83982537, -509037931, -28444111
    .word -7797374, -15789569, 11988563, 14803098
    .word -499092846, -1010655757, 767361681, 947513907
    .word -14378272, 14500877, 10529006, 14668060
    .word -920321725, 928169402, 673938632, 938870420
    .word -8400077, 4627665, 7036024, 13395441
    .word -537670546, 296206709, 450360498, 857412863
    .word -6906321, -399075, 5564429, -8267054
    .word -442058493, -25543917, 356166923, -529156034
    .word 2269872, 4711250, -10669588, 10090928
    .word 145289539, 301556802, -682936978, 645898218
    .word 14821245, -8500355, -1084453, 612363
    .word 948675457, -544089121, -69413463, 39196016
    .word -12259635, -2364135, -2305271, -5527245
    .word -784712407, -151323108, -147555352, -353786856
    .word -878186, -11566352, -9039793, -10619470
    .word -56210764, -740336879, -578617367, -679729034
    .word -16418192, 4587699, -11051146, 7611330
    .word -1050892539, 293648573, -707359671, 487184576
    .word -4346770, 7451608, 7601074, -2333290
    .word -278227235, 476961121, 486528112, -149348787
    .word -13682589, 382160, 4043534, 13090077
    .word -875792578, 24461225, 258817762, 837867182
    .word -3213841, -14686767, 7115079, -5453238
    .word -205710929, -940067814, 455420636, -349049830
    .word -2143498, -5719729, 7534129, -6186815
    .word -137200616, -366107336, 482243109, -396004489
    .word -15930566, 5541186, -6519423, -1754428
    .word -1019680666, 354679189, -417293999, -112297097
    .word 2596988, -9930600, -13964383, 14758607
    .word 166227518, -635635973, -893829595, 944666136
    .word -6908663, -701776, 7597829, 4137866
    .word -442208399, -44919146, 486320407, 264855747
    .word 16179053, -6173810, 14852863, 5501183
    .word 1035585775, -395172067, 950699256, 352118685
    .word 11997462, 8088581, -8214893, -9858510
    .word 767931287, 517732368, -525817323, -631021650
    .word -2993414, 13903466, -14824663, -4834374
    .word -191601879, 889930432, -948894236, -309437700
    .word 3257440, -13137862, -255445, 6244019
    .word 208501606, -840925795, -16350475, 399665991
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
