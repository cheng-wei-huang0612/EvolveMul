// @id: mull_4096bits__5
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_4096bits__2
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b8 u8 l30 columns tile-ranges select-outer ld4 join-scale scale-tail pack4 paircarry direct-crt shift vec-save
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
    adr x7, .Lwntt_f0_64
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #256
    adr x7, .Lwntt_bottom0
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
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
    bl .Lwntt_join_fused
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
    adr x7, .Lwntt_f1_64
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #256
    adr x7, .Lwntt_bottom1
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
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
    adr x7, .Lwntt_f2_64
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair256
    mov x9, #64
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #3
    bl .Lwntt_forward
    mov x5, x3
    mov x8, x4
    mov x9, #256
    adr x7, .Lwntt_bottom2
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11110000
    mov x9, #128
    bl .Lwntt_spectral_00000000
    mov x9, #128
    bl .Lwntt_spectral_11000000
    mov x9, #128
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
.Lwntt_forward:
    mov x12, x7
.Lwntt_forward_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_forward_loop:

    // Reuse one twiddle across the four parallel quadrants.
slothy_zone2_begin:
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
slothy_zone2_end:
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
slothy_zone3_begin:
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
slothy_zone3_end:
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
slothy_zone4_begin:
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
slothy_zone4_end:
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
slothy_zone5_begin:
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
slothy_zone5_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_00000000
    ret
.Lwntt_spectral_11000000:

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
slothy_zone6_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11000000
    ret
.Lwntt_spectral_11110000:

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
    srshr v<reduce_quotient_95>.4s, v<add_87>.4s, #25
    mls v<add_87>.4s, v<reduce_quotient_95>.4s, v28.4s
    srshr v<reduce_quotient_96>.4s, v<sub_88>.4s, #25
    mls v<sub_88>.4s, v<reduce_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<add_43>.4s, v<add_85>.4s
    mul v<mul_98>.4s, v<add_85>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<add_43>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    shsub v<shsub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sqdmulh v<sqdmulh_102>.4s, v<sub_44>.4s, v<sub_86>.4s
    mul v<mul_103>.4s, v<sub_86>.4s, v29.4s
    mul v<mul_104>.4s, v<mul_103>.4s, v<sub_44>.4s
    sqdmulh v<sqdmulh_105>.4s, v<mul_104>.4s, v28.4s
    shsub v<shsub_106>.4s, v<sqdmulh_102>.4s, v<sqdmulh_105>.4s
    sqdmulh v<sqdmulh_107>.4s, v<add_45>.4s, v<add_87>.4s
    mul v<mul_108>.4s, v<add_87>.4s, v29.4s
    mul v<mul_109>.4s, v<mul_108>.4s, v<add_45>.4s
    sqdmulh v<sqdmulh_110>.4s, v<mul_109>.4s, v28.4s
    shsub v<shsub_111>.4s, v<sqdmulh_107>.4s, v<sqdmulh_110>.4s
    sqdmulh v<sqdmulh_112>.4s, v<sub_46>.4s, v<sub_88>.4s
    mul v<mul_113>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_114>.4s, v<mul_113>.4s, v<sub_46>.4s
    sqdmulh v<sqdmulh_115>.4s, v<mul_114>.4s, v28.4s
    shsub v<shsub_116>.4s, v<sqdmulh_112>.4s, v<sqdmulh_115>.4s
    sqdmulh v<sqdmulh_117>.4s, v<add_47>.4s, v<add_89>.4s
    mul v<mul_118>.4s, v<add_89>.4s, v29.4s
    mul v<mul_119>.4s, v<mul_118>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_120>.4s, v<mul_119>.4s, v28.4s
    shsub v<shsub_121>.4s, v<sqdmulh_117>.4s, v<sqdmulh_120>.4s
    sqdmulh v<sqdmulh_122>.4s, v<sub_48>.4s, v<sub_90>.4s
    mul v<mul_123>.4s, v<sub_90>.4s, v29.4s
    mul v<mul_124>.4s, v<mul_123>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_125>.4s, v<mul_124>.4s, v28.4s
    shsub v<shsub_126>.4s, v<sqdmulh_122>.4s, v<sqdmulh_125>.4s
    sqdmulh v<sqdmulh_127>.4s, v<add_49>.4s, v<add_91>.4s
    mul v<mul_128>.4s, v<add_91>.4s, v29.4s
    mul v<mul_129>.4s, v<mul_128>.4s, v<add_49>.4s
    sqdmulh v<sqdmulh_130>.4s, v<mul_129>.4s, v28.4s
    shsub v<shsub_131>.4s, v<sqdmulh_127>.4s, v<sqdmulh_130>.4s
    sqdmulh v<sqdmulh_132>.4s, v<sub_50>.4s, v<sub_92>.4s
    mul v<mul_133>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_134>.4s, v<mul_133>.4s, v<sub_50>.4s
    sqdmulh v<sqdmulh_135>.4s, v<mul_134>.4s, v28.4s
    shsub v<shsub_136>.4s, v<sqdmulh_132>.4s, v<sqdmulh_135>.4s
    add v<add_137>.4s, v<shsub_101>.4s, v<shsub_106>.4s
    sub v<sub_138>.4s, v<shsub_101>.4s, v<shsub_106>.4s
    add v<add_139>.4s, v<shsub_111>.4s, v<shsub_116>.4s
    sub v<sub_140>.4s, v<shsub_111>.4s, v<shsub_116>.4s
    add v<add_141>.4s, v<shsub_121>.4s, v<shsub_126>.4s
    sub v<sub_142>.4s, v<shsub_121>.4s, v<shsub_126>.4s
    add v<add_143>.4s, v<shsub_131>.4s, v<shsub_136>.4s
    sub v<sub_144>.4s, v<shsub_131>.4s, v<shsub_136>.4s
    add v<add_145>.4s, v<add_137>.4s, v<add_139>.4s
    sub v<sub_146>.4s, v<add_137>.4s, v<add_139>.4s
    mul v<column_product_147>.4s, v<sub_140>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_148>.4s, v<sub_140>.4s, v<input_8>.s[1]
    mls v<column_product_147>.4s, v<column_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<sub_138>.4s, v<column_product_147>.4s
    sub v<sub_150>.4s, v<sub_138>.4s, v<column_product_147>.4s
    add v<add_151>.4s, v<add_141>.4s, v<add_143>.4s
    sub v<sub_152>.4s, v<add_141>.4s, v<add_143>.4s
    mul v<column_product_153>.4s, v<sub_144>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_154>.4s, v<sub_144>.4s, v<input_8>.s[1]
    mls v<column_product_153>.4s, v<column_quotient_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_142>.4s, v<column_product_153>.4s
    sub v<sub_156>.4s, v<sub_142>.4s, v<column_product_153>.4s
    add v<add_157>.4s, v<add_145>.4s, v<add_151>.4s
    sub v<sub_158>.4s, v<add_145>.4s, v<add_151>.4s
    mul v<column_product_159>.4s, v<add_155>.4s, v<input_5>.s[0]
    sqrdmulh v<column_quotient_160>.4s, v<add_155>.4s, v<input_5>.s[1]
    mls v<column_product_159>.4s, v<column_quotient_160>.4s, v28.4s
    add v<add_161>.4s, v<add_149>.4s, v<column_product_159>.4s
    sub v<sub_162>.4s, v<add_149>.4s, v<column_product_159>.4s
    mul v<column_product_163>.4s, v<sub_152>.4s, v<input_6>.s[0]
    sqrdmulh v<column_quotient_164>.4s, v<sub_152>.4s, v<input_6>.s[1]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    add v<add_165>.4s, v<sub_146>.4s, v<column_product_163>.4s
    sub v<sub_166>.4s, v<sub_146>.4s, v<column_product_163>.4s
    mul v<column_product_167>.4s, v<sub_156>.4s, v<input_7>.s[0]
    sqrdmulh v<column_quotient_168>.4s, v<sub_156>.4s, v<input_7>.s[1]
    mls v<column_product_167>.4s, v<column_quotient_168>.4s, v28.4s
    add v<add_169>.4s, v<sub_150>.4s, v<column_product_167>.4s
    sub v<sub_170>.4s, v<sub_150>.4s, v<column_product_167>.4s
    str q<add_157>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_161>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_165>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_169>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_158>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_162>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_166>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_170>, [x5, #112] // @slothy:writes=[ntt_x5_112]
slothy_zone7_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11110000
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct signed CRT representatives with a shared rounded quotient.
slothy_zone8_begin:
    ldr q<input_1>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x5] // @slothy:reads=[ntt_x5_0]
    add v<add_4>.4s, v<input_1>.4s, v<input_2>.4s
    add v<add_5>.4s, v<add_4>.4s, v<input_3>.4s
    srshr v<crt_quotient_6>.4s, v<add_5>.4s, #25
    ldr q<input_7>, [x7] // @slothy:reads=[ntt_x7_0]
    ldr q<input_8>, [x7, #16] // @slothy:reads=[ntt_x7_16]
    ldr q<input_9>, [x7, #32] // @slothy:reads=[ntt_x7_32]
    smull v<crt_partial_10>.2d, v<input_1>.2s, v<input_7>.s[0]
    smlal v<crt_partial_10>.2d, v<input_2>.2s, v<input_7>.s[1]
    smlal v<crt_partial_10>.2d, v<input_3>.2s, v<input_7>.s[2]
    smlal v<crt_partial_10>.2d, v<crt_quotient_6>.2s, v<input_7>.s[3]
    smull v<crt_partial_11>.2d, v<input_1>.2s, v<input_8>.s[0]
    smlal v<crt_partial_11>.2d, v<input_2>.2s, v<input_8>.s[1]
    smlal v<crt_partial_11>.2d, v<input_3>.2s, v<input_8>.s[2]
    smlal v<crt_partial_11>.2d, v<crt_quotient_6>.2s, v<input_8>.s[3]
    smull v<crt_high_correction_12>.2d, v<crt_quotient_6>.2s, v<input_9>.s[0]
    shl v<crt_high_correction_12>.2d, v<crt_high_correction_12>.2d, #32
    add v<add_13>.2d, v<crt_partial_11>.2d, v<crt_high_correction_12>.2d
    smull2 v<crt_partial_14>.2d, v<input_1>.4s, v<input_7>.s[0]
    smlal2 v<crt_partial_14>.2d, v<input_2>.4s, v<input_7>.s[1]
    smlal2 v<crt_partial_14>.2d, v<input_3>.4s, v<input_7>.s[2]
    smlal2 v<crt_partial_14>.2d, v<crt_quotient_6>.4s, v<input_7>.s[3]
    smull2 v<crt_partial_15>.2d, v<input_1>.4s, v<input_8>.s[0]
    smlal2 v<crt_partial_15>.2d, v<input_2>.4s, v<input_8>.s[1]
    smlal2 v<crt_partial_15>.2d, v<input_3>.4s, v<input_8>.s[2]
    smlal2 v<crt_partial_15>.2d, v<crt_quotient_6>.4s, v<input_8>.s[3]
    smull2 v<crt_high_correction_16>.2d, v<crt_quotient_6>.4s, v<input_9>.s[0]
    shl v<crt_high_correction_16>.2d, v<crt_high_correction_16>.2d, #32
    add v<add_17>.2d, v<crt_partial_15>.2d, v<crt_high_correction_16>.2d
    uzp1 v<uzp1_18>.2d, v<crt_partial_10>.2d, v<crt_partial_14>.2d
    uzp2 v<uzp2_19>.2d, v<crt_partial_10>.2d, v<crt_partial_14>.2d
    uzp1 v<uzp1_20>.2d, v<add_13>.2d, v<add_17>.2d
    uzp2 v<uzp2_21>.2d, v<add_13>.2d, v<add_17>.2d
    add v<add_22>.2d, v<uzp1_20>.2d, v<uzp2_19>.2d
    sshr v<low_carry_23>.2d, v<uzp1_18>.2d, #32
    add v<add_25>.2d, v<add_22>.2d, v<low_carry_23>.2d
    sshr v<middle_carry_24>.2d, v<add_25>.2d, #32
    add v<add_26>.2d, v<uzp2_21>.2d, v<middle_carry_24>.2d
    sli v<uzp1_18>.2d, v<add_25>.2d, #32
    umov x<pair_lo_27>, v<uzp1_18>.d[0]
    umov x<pair_hi_28>, v<add_26>.d[0]
    adds x<pair_lo_27>, x<pair_lo_27>, x11
    adc x11, x<pair_hi_28>, xzr
    str x<pair_lo_27>, [x0, #0] // @slothy:writes=[ntt_x0_0]
    umov x<pair_lo_29>, v<uzp1_18>.d[1]
    umov x<pair_hi_30>, v<add_26>.d[1]
    adds x<pair_lo_29>, x<pair_lo_29>, x11
    adc x11, x<pair_hi_30>, xzr
    str x<pair_lo_29>, [x0, #8] // @slothy:writes=[ntt_x0_8]
slothy_zone8_end:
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
    .word -11179349, -11179349, -11179349, -11179349
    .word -715827840, -715827840, -715827840, -715827840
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
    .word -11179349, 15145062, -11230307, 4878301
    .word -715827840, 969757453, -719090745, 312363776
    .word 2919965, 4707635, 5271355, -3061139
    .word 186969048, 301435816, 337531520, -196008597
    .word 1, -76436, 6841570, 16553537
    .word 64, -4894294, 438074370, 1059943887
    .word -6618303, -1786454, -11323008, 16000465
    .word -423778302, -114388907, -725026507, 1024529988
    .word 4829906, -13747269, 8148376, 5640065
    .word 309264983, -880255002, 521750810, 361140487
    .word 3820491, -7257433, 9818328, 7203465
    .word 244630865, -464702604, 628679946, 461246964
    .word 2546994, -13047906, 6341061, 8779903
    .word 163087244, -835473905, 406026147, 562188281
    .word 5840043, -5926494, 1905442, -932459
    .word 373945331, -379480898, 122007859, -59706528
    .word -9900307, -12671784, 1626704, -13199301
    .word -633929165, -811390339, 104159912, -845167918
    .word 6545552, -4305218, 4802310, -1693740
    .word 419119964, -275668548, 307497976, -108452312
    .word 11382095, 5081999, 8715689, -9992046
    .word 728809922, 325406816, 558076578, -639803329
    .word 10181218, 5309948, 6283670, -200391
    .word 651916251, 340002679, 402351329, -12831289
    .word 4579145, 5841500, -8447856, -8847663
    .word 293208439, 374038625, -540926892, -566527040
    .word 7400932, -9961821, -11365869, -6114540
    .word 473891026, -637867984, -727770951, -391521721
    .word -9801917, 12851201, 1517525, 14570591
    .word -627629129, 822878636, 97169043, 932973350
    .word 12263819, -14789017, -8799534, 13361867
    .word 785267824, -946959442, -563445279, 855577225
    .word -8058412, -15271424, -7028302, -5230581
    .word -515990301, -977848572, -450031056, -334920710
    .word 13837516, 5078337, 1612194, -10868558
    .word 886033631, 325172334, 103230819, -695927500
    .word -4391871, 6540185, 14719315, 12577734
    .word -281217049, 418776308, 942496335, 805368198
    .word 2822790, -2392813, -12507223, 14073271
    .word 180746810, -153214839, -800853290, 901129322
    .word 11625558, 12995016, 9354257, -4321421
    .word 744399166, 832087292, 598964893, -276706046
    .word 15368463, 10036610, -133594, -8989134
    .word 984062102, 642656818, -8554193, -575585607
    .word 10483, -5158530, 3634588, -9443013
    .word 671240, -330307193, 232727261, -604648052
    .word -4109045, -4865265, 11508228, -6966236
    .word -263107343, -311529065, 736886378, -446056892
    .word 15824088, -563439, -13791232, 4168488
    .word 1013236346, -36077711, -883070008, 266913553
    .word 15829548, 13789139, 4862845, 13637319
    .word 1013585957, 882935991, 311374109, 873214764
    .word -12389077, -8861992, 7244859, 12222564
    .word -793288252, -567444544, 463897475, 782626214
    .word 12191033, -11083268, -12644972, -10444892
    .word 780607245, -709675652, -809673532, -668799630
    .word 5776647, 13985885, -15375007, 206015
    .word 369886005, 895533886, -984481122, 13191401
    .word -8008960, 2858163, 304118, -3695491
    .word -512823827, 183011788, 19473060, -236626957
    .word -1954339, -7491533, 3385558, -5832238
    .word -125138795, -479692322, 216781556, -373445567
    .word -2739957, 15920490, -13762753, -4003724
    .word -175442908, 1019409088, -881246462, -256363506
    .word 11101398, -279779, -12087618, -10542453
    .word 710836539, -17914603, -773985452, -675046584
    .word 1074796, 5196460, 15112994, -5502253
    .word 68820546, 332735899, 967704099, -352316211
    .word 15343374, -6049461, 5900417, 7519433
    .word 982455621, -387354630, 377811155, 481478795
    .word 4234185, -1991810, -16753300, 5451882
    .word 271120215, -127538111, -1072734964, 349090892
    .word 7750372, 3075848, 8663344, -3794238
    .word 496266111, 196950433, 554724861, -242949853
    .word 15409140, -13835075, 9717791, 9569681
    .word 986666701, -885877331, 622242435, 612758764
    .word -9793727, -9474757, -8104054, -6293486
    .word -627104713, -606680661, -518912816, -402979859
    .word -16122528, 12866065, -14060297, 5666487
    .word -1032345836, 823830396, -900298580, 362832321
    .word 11636376, -3288226, -8976456, 4703330
    .word 745091856, -210549265, -574773818, 301160162
    .word 12659089, -3875105, -10522988, -7918399
    .word 810577462, -248127869, -673800216, -507025092
    .word -13918713, -13235546, -3243510, -3054029
    .word -891232778, -847488732, -207686043, -195553335
    .word 2984374, -9384649, 12198234, 13238952
    .word 191093238, -600910932, 781068334, 847706822
    .word -10424339, -2192338, -16083485, -13464684
    .word -667483596, -140378172, -1029845864, -862160727
    .word 7672152, 12939604, -15823507, -14506334
    .word 491257585, 828539191, -1013199144, -928858893
    .word 7086225, 11017405, -3202750, 14041810
    .word 453739939, 705458361, -205076129, 899114834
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
    .word 13416038, 13416038, 13416038, 13416038
    .word 858993408, 858993408, 858993408, 858993408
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
    .word 13416038, 6116886, -10718528, -8449158
    .word 858993408, 391648022, -686278982, -540977226
    .word -11820896, -11833280, -6131831, -6085412
    .word -756860687, -757653602, -392604911, -389632825
    .word 1, 13398160, 349766, -1522280
    .word 64, 857848727, 22394591, -97467560
    .word 13136226, -10498857, 1217824, -10250358
    .word 841077786, -672214029, 77974048, -656303295
    .word 7327048, 2497417, 15501119, -15657972
    .word 469131493, 159903001, 992495626, -1002538509
    .word 15520997, 7253395, -15983524, -15521607
    .word 993768362, 464415686, -1023382742, -993807419
    .word 14415280, -5697417, -5802716, 8412490
    .word 922972229, -364790532, -371532549, 538629471
    .word -13000905, -6731846, 7708104, 2044190
    .word -832413541, -431022284, 493529500, 130884076
    .word 3652673, 3866846, 4989691, -13153489
    .word 233870985, 247583916, 319476710, -842183090
    .word -7337239, -11431264, -14414792, -2652276
    .word -469783995, -731913581, -922940983, -169818213
    .word -8807261, 11041558, 12626610, 13911791
    .word -563905614, 706961738, 808448422, 890735161
    .word -1144992, -15208278, -10513692, -13339136
    .word -73310808, -973745792, -673163875, -854069576
    .word 3785881, 13939049, 10322562, 9575507
    .word 242399941, 892480418, 660926326, 613094372
    .word 9758039, -12893637, 140882, 8378534
    .word 624781413, -825545454, 9020302, 536455358
    .word 4239008, -14589088, -12655854, -10135925
    .word 271412464, -934100695, -810320838, -648976453
    .word 9424286, -16627483, -9601267, 6855330
    .word 603412091, -1064613732, -614743717, 438928637
    .word -10001846, 12063581, 5331119, -6112234
    .word -640391730, 772399166, 341337441, -391350167
    .word 1031799, -13690650, -3234686, -4239210
    .word 66063359, -876576088, -207108384, -271425397
    .word 7624013, -9559566, 5458603, 13358347
    .word 488145376, -612073712, 349499904, 855299606
    .word -6470742, -14350845, 16015536, -5854464
    .word -414304486, -918846626, 1025432385, -374845836
    .word -8631472, 9083316, 15775612, 16495925
    .word -552650309, 581580685, 1010070687, 1056190422
    .word 15118973, 1108374, -2744730, -7615783
    .word 968027829, 70966254, -175737798, -487618431
    .word 6659091, 5564265, -9335879, -2453380
    .word 426363974, 356265162, -597751625, -157083429
    .word -9270969, 12057222, -13165294, 8673660
    .word -593595610, 771992016, -842938933, 555351495
    .word 3316813, 15099358, 4963251, 12546962
    .word 212366759, 966771933, 317783826, 803348772
    .word -1333265, -6956532, -9830685, 14472665
    .word -85365430, -445408334, -629432744, 926646438
    .word 14776120, 16049813, -9158810, 5778674
    .word 946075859, 1027627051, -586414366, 369993203
    .word -9999375, -15163489, 8108740, 13799121
    .word -640233518, -970878071, 519181163, 883521199
    .word 10742698, 7965353, -9245561, 7006665
    .word 687826523, 510000473, -591968803, 448618217
    .word 7866107, -9635130, 2624052, 986786
    .word 503646014, -616911875, 168011105, 63181296
    .word -14241478, -10895061, 10952520, 9857289
    .word -911844147, -697581922, 701260870, 631136128
    .word 521952, 1500093, -14436471, -14617206
    .word 33419205, 96046985, -924329032, -935901016
    .word 12957524, 16593946, -4267741, -15048923
    .word 829635970, 1062466447, -273252162, -963542713
    .word -10828290, 3295123, 3391368, -9726741
    .word -693306752, 210978005, 217140318, -622777485
    .word 2315261, 13790867, 7807370, 15932205
    .word 148240035, 882992717, 499885239, 1020096922
    .word -8681621, 13520677, -16708888, -13485224
    .word -555861217, 865693166, -1069825879, -863423204
    .word 13613197, -16361993, 6149386, -10633605
    .word 871616977, -1047615110, 393728911, -680841587
    .word 7476958, 7337067, -15042126, -9342132
    .word 478729833, 469772983, -963107519, -598151988
    .word -6718443, 3903332, 3341676, 3171927
    .word -430164125, 249920018, 213958671, 203090091
    .word 14211588, 10827278, -13196740, -12130100
    .word 909930369, 693241956, -844952337, -776658201
    .word -2751456, 3134561, 9533292, 16728919
    .word -176168446, 200697645, 610391457, 1071108411
    .word -652440, -7109484, 5490948, 7010836
    .word -41774007, -455201445, 351570869, 448885275
    .word -12707283, 1364678, -16353797, -8446488
    .word -813613701, 87376721, -1047090342, -540806273
    .word 243925, 4171990, -873680, 3000916
    .word 15617872, 267121479, -55939418, 192140710
    .word 7423851, 2032609, 3439320, -11916615
    .word 475329533, 130142575, 220210558, -762989321
    .word -9591823, 8844941, -6938928, -15497854
    .word -614139042, 566318164, -444281196, -992286577
    .word -9335218, -8745839, 264887, 14590138
    .word -597709303, -559972926, 16960014, 934167924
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
    .word -2236689, -2236689, -2236689, -2236689
    .word -143165568, -143165568, -143165568, -143165568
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
    .word -2236689, -16145784, -8881930, 10265907
    .word -143165568, -1033456300, -568512902, 657098241
    .word 535445, -373292, 15758772, 13126062
    .word 34272663, -23893604, 1008684508, 840170503
    .word 1, 486199, -6206901, -3346823
    .word 64, 31120534, -397290149, -214222816
    .word 12592548, -9917997, -16103067, 2612933
    .word 806021439, -634829283, -1030722078, 167248123
    .word 8726938, 214872, -15491054, -5197890
    .word 558592203, 13753486, -991548465, -332705564
    .word 2899060, 3314896, 8031498, 16123009
    .word 185562486, 212179238, 514078610, 1031998522
    .word 11569987, -11649175, -1794703, 16455167
    .word 740569547, -745638198, -114875011, 1053259228
    .word 13739721, 3764752, -2539928, 12921939
    .word 879449472, 240973537, -162575233, 827105036
    .word -11836922, -9031846, -5084772, 12620891
    .word -757655473, -578108697, -325465128, 807835613
    .word -5639201, 5278539, -6797022, -12645554
    .word -360952915, 337867730, -435062503, -809414237
    .word 10350624, -2286759, 13139187, 4678802
    .word 662520790, -146370439, 841010605, 299479877
    .word 8597020, -6208165, -13996293, -2356934
    .word 550276436, -397371055, -895872085, -150862187
    .word 2895122, 11297689, 1032443, -3180203
    .word 185310423, 723140348, 66084417, -203557834
    .word 7012717, 15353987, -10555279, 8941565
    .word 448868668, 982775106, -675620309, 572330007
    .word 6356706, 606391, -13663747, 2101717
    .word 406878840, 38813761, -874586543, 134526306
    .word -7388037, -10687415, 10629542, -1391699
    .word -472892080, -684078045, 680373721, -89079607
    .word -5895990, -5606351, -16548056, -5120284
    .word -377389417, -358850258, -1059204850, -327738173
    .word 10089674, -6665666, -11790682, -5915876
    .word 645817952, -426654693, -754695751, -378662276
    .word 12329715, 534515, -12011201, -251917
    .word 789198074, 34213135, -768810690, -16124656
    .word -9063848, -8404779, 2931198, 2351242
    .word -580157075, -537971510, 187619569, 150497855
    .word 10946023, -10320385, -6015232, 16643459
    .word 700630977, -660585258, -385021836, 1065311387
    .word 4843895, 10486904, -2550947, 10423332
    .word 310047118, 671243775, -163280535, 667174670
    .word -5678684, 10876557, -12599375, 569240
    .word -363480135, 696184611, -806458421, 36435807
    .word -6209026, 3540749, 7281244, 2642327
    .word -397426166, 226635595, 466056494, 169129569
    .word -12572574, 1640881, -2155837, 1237796
    .word -804742947, 105029202, -137990408, 79228613
    .word -15244480, 7188847, -11132491, 3214567
    .word -975765803, 460142364, -712566386, 205757399
    .word -12759331, -16010558, -1648639, -15531894
    .word -816696854, -1024800779, -105525774, -994162544
    .word 13834991, -10767702, -15376595, 15741456
    .word 885547497, -689217040, -984222195, 1007576149
    .word 2775827, 10362025, 8455411, -13061956
    .word 177674612, 663250543, 541212354, -836067218
    .word -14378272, 14500877, 10529006, 14668060
    .word -920321725, 928169402, 673938632, 938870420
    .word 3581979, 10839641, -9835512, 1477251
    .word 229274637, 693821698, -629549599, 94555604
    .word -11070832, -204851, -12681310, 12599204
    .word -708619728, -13112064, -811702901, 806447475
    .word 2269872, 4711250, -10669588, 10090928
    .word 145289539, 301556802, -682936978, 645898218
    .word 14084733, -7655547, -9735540, -11358736
    .word 901532936, -490014810, -623150610, -727047833
    .word 5840811, -794875, -4707302, -1098222
    .word 373857530, -50878209, -301304099, -70294787
    .word -878186, -11566352, -9039793, -10619470
    .word -56210764, -740336879, -578617367, -679729034
    .word 5932848, 14238095, -12559497, 5866684
    .word 379748617, 911349302, -803905917, 375513604
    .word -15736306, -824823, 10360271, -939616
    .word -1007246509, -52795115, 663138274, -60142764
    .word -13682589, 382160, 4043534, 13090077
    .word -875792578, 24461225, 258817762, 837867182
    .word 14854793, -6656950, 4455817, -1422660
    .word 950822791, -426096801, 285207095, -91061353
    .word 6453760, 14579345, 16390315, 14858969
    .word 413091054, 933191967, 1049108194, 951090088
    .word -15930566, 5541186, -6519423, -1754428
    .word -1019680666, 354679189, -417293999, -112297097
    .word 1408819, 11428589, 2708789, -4720392
    .word 90175421, 731518971, 173383656, -302141962
    .word 11617771, -11747716, 13905109, 15800744
    .word 743628097, -751945592, 890035596, 1011371044
    .word 16179053, -6173810, 14852863, 5501183
    .word 1035585775, -395172067, 950699256, 352118685
    .word -7975924, -5517186, -4121068, -221853
    .word -510521440, -353143002, -263780544, -14200325
    .word -11217505, -16683867, 3069225, -13173021
    .word -718007946, -1067897815, 196454375, -843176246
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
    .word 125810689, 134197249, 301959169, -461338625
    .word 262000, 261984, 261904, 533267200
    .word -2046, 0, 0, 0
.section .note.GNU-stack,"",%progbits
