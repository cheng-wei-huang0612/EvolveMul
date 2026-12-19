// @id: mull_8192bits__5
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_8192bits__2
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b8 u8 l30 columns tile-ranges select-outer ld4 join-scale scale-tail pack4 paircarry direct-crt shift vec-save
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v28, v29, v30, v31
// Digits: 256 unsigned radix-2^32; transform length: 512.
// @wide-ntt-neon-pool: d8-d15
// Modulus 33538049; root 16712099; maximum spectrum magnitude 205387544; normalize sum after spans 16.
// Modulus 33540097; root 6041499; maximum spectrum magnitude 204880120; normalize sum after spans 16.
// Modulus 33550337; root 8433925; maximum spectrum magnitude 202342024; normalize sum after spans 16.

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
    adr x7, .Lwntt_f0_128
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f0_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f0_128
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f0_64
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f0_32
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f0_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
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
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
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
    bl .Lwntt_join_fused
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
    adr x7, .Lwntt_f1_128
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f1_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f1_128
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f1_64
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f1_32
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f1_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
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
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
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
    adr x7, .Lwntt_f2_128
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
    bl .Lwntt_forward
    mov x5, x2
    mov x6, x4
    adr x7, .Lwntt_f2_pair512
    mov x9, #128
    bl .Lwntt_partition0
    mov x5, x4
    mov x6, #1024
    adr x7, .Lwntt_f2_128
    mov x9, #1
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #512
    adr x7, .Lwntt_f2_64
    mov x9, #2
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #256
    adr x7, .Lwntt_f2_32
    mov x9, #4
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    adr x7, .Lwntt_f2_16
    mov x9, #1
    bl .Lwntt_forward_reduced
    mov x7, x12
    mov x9, #7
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
    mov x9, #128
    bl .Lwntt_spectral_11111111
    mov x9, #128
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
.Lwntt_spectral_11111111:

    // Keep the smallest transforms and the point products in quadrant lanes.
slothy_zone8_begin:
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
    srshr v<reduce_quotient_97>.4s, v<add_89>.4s, #25
    mls v<add_89>.4s, v<reduce_quotient_97>.4s, v28.4s
    srshr v<reduce_quotient_98>.4s, v<sub_90>.4s, #25
    mls v<sub_90>.4s, v<reduce_quotient_98>.4s, v28.4s
    srshr v<reduce_quotient_99>.4s, v<add_91>.4s, #25
    mls v<add_91>.4s, v<reduce_quotient_99>.4s, v28.4s
    srshr v<reduce_quotient_100>.4s, v<sub_92>.4s, #25
    mls v<sub_92>.4s, v<reduce_quotient_100>.4s, v28.4s
    sqdmulh v<sqdmulh_101>.4s, v<add_43>.4s, v<add_85>.4s
    mul v<mul_102>.4s, v<add_85>.4s, v29.4s
    mul v<mul_103>.4s, v<mul_102>.4s, v<add_43>.4s
    sqdmulh v<sqdmulh_104>.4s, v<mul_103>.4s, v28.4s
    shsub v<shsub_105>.4s, v<sqdmulh_101>.4s, v<sqdmulh_104>.4s
    sqdmulh v<sqdmulh_106>.4s, v<sub_44>.4s, v<sub_86>.4s
    mul v<mul_107>.4s, v<sub_86>.4s, v29.4s
    mul v<mul_108>.4s, v<mul_107>.4s, v<sub_44>.4s
    sqdmulh v<sqdmulh_109>.4s, v<mul_108>.4s, v28.4s
    shsub v<shsub_110>.4s, v<sqdmulh_106>.4s, v<sqdmulh_109>.4s
    sqdmulh v<sqdmulh_111>.4s, v<add_45>.4s, v<add_87>.4s
    mul v<mul_112>.4s, v<add_87>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<add_45>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    shsub v<shsub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sqdmulh v<sqdmulh_116>.4s, v<sub_46>.4s, v<sub_88>.4s
    mul v<mul_117>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_46>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    shsub v<shsub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sqdmulh v<sqdmulh_121>.4s, v<add_47>.4s, v<add_89>.4s
    mul v<mul_122>.4s, v<add_89>.4s, v29.4s
    mul v<mul_123>.4s, v<mul_122>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_124>.4s, v<mul_123>.4s, v28.4s
    shsub v<shsub_125>.4s, v<sqdmulh_121>.4s, v<sqdmulh_124>.4s
    sqdmulh v<sqdmulh_126>.4s, v<sub_48>.4s, v<sub_90>.4s
    mul v<mul_127>.4s, v<sub_90>.4s, v29.4s
    mul v<mul_128>.4s, v<mul_127>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_129>.4s, v<mul_128>.4s, v28.4s
    shsub v<shsub_130>.4s, v<sqdmulh_126>.4s, v<sqdmulh_129>.4s
    sqdmulh v<sqdmulh_131>.4s, v<add_49>.4s, v<add_91>.4s
    mul v<mul_132>.4s, v<add_91>.4s, v29.4s
    mul v<mul_133>.4s, v<mul_132>.4s, v<add_49>.4s
    sqdmulh v<sqdmulh_134>.4s, v<mul_133>.4s, v28.4s
    shsub v<shsub_135>.4s, v<sqdmulh_131>.4s, v<sqdmulh_134>.4s
    sqdmulh v<sqdmulh_136>.4s, v<sub_50>.4s, v<sub_92>.4s
    mul v<mul_137>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_138>.4s, v<mul_137>.4s, v<sub_50>.4s
    sqdmulh v<sqdmulh_139>.4s, v<mul_138>.4s, v28.4s
    shsub v<shsub_140>.4s, v<sqdmulh_136>.4s, v<sqdmulh_139>.4s
    add v<add_141>.4s, v<shsub_105>.4s, v<shsub_110>.4s
    sub v<sub_142>.4s, v<shsub_105>.4s, v<shsub_110>.4s
    add v<add_143>.4s, v<shsub_115>.4s, v<shsub_120>.4s
    sub v<sub_144>.4s, v<shsub_115>.4s, v<shsub_120>.4s
    add v<add_145>.4s, v<shsub_125>.4s, v<shsub_130>.4s
    sub v<sub_146>.4s, v<shsub_125>.4s, v<shsub_130>.4s
    add v<add_147>.4s, v<shsub_135>.4s, v<shsub_140>.4s
    sub v<sub_148>.4s, v<shsub_135>.4s, v<shsub_140>.4s
    add v<add_149>.4s, v<add_141>.4s, v<add_143>.4s
    sub v<sub_150>.4s, v<add_141>.4s, v<add_143>.4s
    mul v<column_product_151>.4s, v<sub_144>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_152>.4s, v<sub_144>.4s, v<input_8>.s[1]
    mls v<column_product_151>.4s, v<column_quotient_152>.4s, v28.4s
    add v<add_153>.4s, v<sub_142>.4s, v<column_product_151>.4s
    sub v<sub_154>.4s, v<sub_142>.4s, v<column_product_151>.4s
    add v<add_155>.4s, v<add_145>.4s, v<add_147>.4s
    sub v<sub_156>.4s, v<add_145>.4s, v<add_147>.4s
    mul v<column_product_157>.4s, v<sub_148>.4s, v<input_8>.s[0]
    sqrdmulh v<column_quotient_158>.4s, v<sub_148>.4s, v<input_8>.s[1]
    mls v<column_product_157>.4s, v<column_quotient_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_146>.4s, v<column_product_157>.4s
    sub v<sub_160>.4s, v<sub_146>.4s, v<column_product_157>.4s
    add v<add_161>.4s, v<add_149>.4s, v<add_155>.4s
    sub v<sub_162>.4s, v<add_149>.4s, v<add_155>.4s
    mul v<column_product_163>.4s, v<add_159>.4s, v<input_5>.s[0]
    sqrdmulh v<column_quotient_164>.4s, v<add_159>.4s, v<input_5>.s[1]
    mls v<column_product_163>.4s, v<column_quotient_164>.4s, v28.4s
    add v<add_165>.4s, v<add_153>.4s, v<column_product_163>.4s
    sub v<sub_166>.4s, v<add_153>.4s, v<column_product_163>.4s
    mul v<column_product_167>.4s, v<sub_156>.4s, v<input_6>.s[0]
    sqrdmulh v<column_quotient_168>.4s, v<sub_156>.4s, v<input_6>.s[1]
    mls v<column_product_167>.4s, v<column_quotient_168>.4s, v28.4s
    add v<add_169>.4s, v<sub_150>.4s, v<column_product_167>.4s
    sub v<sub_170>.4s, v<sub_150>.4s, v<column_product_167>.4s
    mul v<column_product_171>.4s, v<sub_160>.4s, v<input_7>.s[0]
    sqrdmulh v<column_quotient_172>.4s, v<sub_160>.4s, v<input_7>.s[1]
    mls v<column_product_171>.4s, v<column_quotient_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_154>.4s, v<column_product_171>.4s
    sub v<sub_174>.4s, v<sub_154>.4s, v<column_product_171>.4s
    str q<add_161>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_165>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<add_169>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<add_173>, [x5, #48] // @slothy:writes=[ntt_x5_48]
    str q<sub_162>, [x5, #64] // @slothy:writes=[ntt_x5_64]
    str q<sub_166>, [x5, #80] // @slothy:writes=[ntt_x5_80]
    str q<sub_170>, [x5, #96] // @slothy:writes=[ntt_x5_96]
    str q<sub_174>, [x5, #112] // @slothy:writes=[ntt_x5_112]
slothy_zone8_end:
    add x5, x5, #128
    add x8, x8, #128
    subs x9, x9, #128
    b.ne .Lwntt_spectral_11111111
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct signed CRT representatives with a shared rounded quotient.
slothy_zone9_begin:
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
slothy_zone9_end:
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
    .word 11179350, 11179350, 11179350, 11179350
    .word 715827904, 715827904, 715827904, 715827904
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
    .word 11179350, 11199381, 7572531, -14108967
    .word 715827904, 717110514, 484878727, -903414982
    .word -15309042, 652171, -14415207, -13181837
    .word -980257300, 41759333, -923023916, -844049676
    .word 1, -10820456, -76436, -9451573
    .word 64, -692847468, -4894294, -605196160
    .word 11153871, -10723440, -14329874, -16502032
    .word 714196451, -686635411, -917559936, -1056645957
    .word -14133347, -11801742, 15238455, -16713175
    .word -904976064, -755680450, 975737525, -1070165710
    .word 6841570, -2679681, 16553537, 7231673
    .word 438074370, -171583360, 1059943887, 463053158
    .word 13459873, -13057720, -893227, -16704938
    .word 861852673, -836102308, -57194453, -1069638284
    .word 2414953, 5047559, 9895390, -9580159
    .word 154632492, 323201580, 633614323, -613429684
    .word 3820491, 13966190, -7257433, -3599170
    .word 244630865, 894272790, -464702604, -230459402
    .word -5661504, -12452320, -8768792, -1960560
    .word -362513254, -797337781, -561476830, -125537134
    .word 4074188, 6495972, -13948992, -728542
    .word 260875405, 415945294, -893171580, -46649465
    .word 9818328, -6457827, 7203465, -2540610
    .word 628679946, -413502821, 461246964, -162678468
    .word 1273497, -4299100, -6523953, 9361228
    .word 81543622, -275276804, -417736953, 599411255
    .word -13849003, 4699653, -2963247, 13674972
    .word -886769158, 300924719, -189740449, 875625734
    .word -9900307, 8762250, -12671784, 3497530
    .word -633929165, 561057937, -811390339, 223951265
    .word -13598494, 203498, -12379073, -547993
    .word -870728751, 13030234, -792647683, -35088684
    .word 952721, 3366131, 16302795, -13324658
    .word 61003929, 215537621, 1043888560, -853194686
    .word 1626704, -5414501, -13199301, 3273776
    .word 104159912, -346697339, -845167918, 209624013
    .word 3272776, 7081608, -2152609, -2630253
    .word 209559982, 453444307, -137834274, -168418423
    .word -11077977, 10322812, -14228025, 86856
    .word -709336863, 660982694, -911038416, 5561499
    .word 10181218, -6958747, 5309948, -14671448
    .word 651916251, -445577362, 340002679, -939431351
    .word 2401155, 14321772, -846870, -14585447
    .word 153748988, 917041155, -54226156, -933924598
    .word -12411180, 15220791, -4996023, 1608486
    .word -794703535, 974606477, -319901664, 102993391
    .word 6283670, 15054915, -200391, -13483701
    .word 402351329, 963985227, -12831289, -863378410
    .word -14479452, 16492817, 2920750, 14940083
    .word -927137604, 1056055909, 187019312, 956632389
    .word 3700466, -14999115, 11788114, 4251738
    .word 236945513, -960412283, 754807832, 272244156
    .word -9801917, 15923866, 12851201, 6252732
    .word -627629129, 1019625258, 822878636, 400370329
    .word -4223928, 16763649, 12345193, 10384262
    .word -270463446, 1073397624, 790478304, 664917415
    .word 11086090, 7687124, -3057270, -2150958
    .word 709856348, 492216261, -195760861, -137728558
    .word 1517525, -16624902, 14570591, -15667338
    .word 97169043, -1064513478, 932973350, -1003199446
    .word -10637115, 8425130, 9374516, 13555451
    .word -681107912, 539471718, 600262103, 867972653
    .word -4029206, 13608416, -7635712, 7109490
    .word -257995151, 871364069, -488924286, 455229627
    .word 13837516, 5531725, 5078337, -8748357
    .word 886033631, 354203340, 325172334, -560168351
    .word -4399767, 14380218, -10088091, 33170
    .word -281722639, 920783526, -645953212, 2123917
    .word -3514151, 9704359, 14153734, -3969693
    .word -225015528, 621382367, 906281469, -254184458
    .word 1612194, 7794690, -10868558, 8515645
    .word 103230819, 499103848, -695927500, 545267508
    .word 14573089, 9674878, -13498932, 13509604
    .word 933133300, 619494661, -864353670, 865037012
    .word 1411395, -1354791, 15572618, 8724845
    .word 90373405, -86748979, 997134404, 558662848
    .word 11625558, 4613772, 12995016, -5691357
    .word 744399166, 295425650, 832087292, -364424779
    .word -9409367, 5005642, 6288867, 16437366
    .word -602493656, 320517581, 402684099, 1052505311
    .word 10515413, -10690436, -9732389, 11851945
    .word 673315179, -684522123, -623177163, 758895012
    .word 9354257, 2530073, -4321421, -8269294
    .word 598964893, 162003771, -276706046, -529493342
    .word -9084793, -9188920, 5018305, -4115938
    .word -581710773, -588378156, 321328409, -263548710
    .word -16763783, 13140260, -2579265, 14511568
    .word -1073406204, 841387449, -165153596, 929194032
    .word -4109045, 13684730, -4865265, 12187981
    .word -263107343, 876250551, -311529065, 780411821
    .word -66797, 10466962, -4494567, -14600701
    .word -4277096, 670212800, -287792803, -934901331
    .word 1817294, 8578092, 12047518, -2317071
    .word 116363631, 549266068, 771417798, -148364983
    .word 11508228, -14128643, -6966236, 11778548
    .word 736886378, -904674861, -446056892, 754195309
    .word 7912044, -2548537, 16487305, 7063112
    .word 506618173, -163186044, 1055702969, 452259985
    .word 7914774, -6182162, -9874455, -6797813
    .word 506792978, -395851643, -632273829, -435272554
    .word -12389077, -9707572, -8861992, 12177316
    .word -793288252, -621588099, -567444544, 779728928
    .word -6895616, 10985540, 2084244, -14054079
    .word -441535004, 703418005, 133456776, -899900434
    .word -14337602, -11375778, -9950365, -7358689
    .word -918054770, -728405437, -637134442, -471186153
    .word 7244859, -3851879, 12222564, -8308927
    .word 463897475, -246640679, 782626214, -532031093
    .word -10673508, 1397373, -5541634, 13872974
    .word -683438202, 89475559, -354837826, 888304052
    .word -13880701, 11508834, -9776082, 2132625
    .word -888798821, 736925181, -625974881, 136554673
    .word -8008960, -8889741, 2858163, 15370336
    .word -512823827, -569221347, 183011788, 984182032
    .word -6322486, 9083437, -5222446, 11392618
    .word -404836766, 581623947, -334399815, 729483723
    .word 9081521, 13789646, -16666017, -14406360
    .word 581501263, 882968455, -1067146124, -922457431
    .word 304118, -9146026, -3695491, -14988069
    .word 19473060, -585631599, -236626957, -959704993
    .word 15791855, 3099866, 13023258, 9292837
    .word 1011172426, 198488336, 833895663, 595032093
    .word 15399046, 8422316, 7960245, 9770143
    .word 986020370, 539291534, 509704544, 625594599
    .word 11101398, 1826293, -279779, -9171810
    .word 710836539, 116939848, -17914603, -587282582
    .word 1692779, 4958609, -2916119, -4949161
    .word 108390778, 317505999, -186722784, -316901031
    .word 9887648, -5295221, -2001862, 1086735
    .word 633118593, -339059690, -128181753, 69585015
    .word -12087618, 10630913, -10542453, 8923153
    .word -773985452, 680710790, -675046584, 571360760
    .word 537398, -2745775, 2598230, -15122524
    .word 34410273, -175815442, 166367949, -968314317
    .word 7671687, 8337024, 13744294, 8070913
    .word 491227811, 533830179, 880064509, 516790756
    .word 4234185, 13179805, -1991810, 4340882
    .word 271120215, 843919565, -127538111, 277952159
    .word 7556497, -5052742, 14017898, 16385679
    .word 483852049, -323533454, 897583719, 1049195727
    .word -13818816, 7702585, -13009308, -9432762
    .word -884836247, 493206249, -833002427, -603991668
    .word -16753300, -7737795, 5451882, 2604505
    .word -1072734964, -495460789, 349090892, 166769746
    .word 3875186, -12784772, 1537924, -10858188
    .word 248133055, -818625103, 98475217, -695263495
    .word 7704570, 5663135, 9851487, 1618830
    .word 493333351, 362617689, 630803159, 103655730
    .word -9793727, 3914684, -9474757, 3686954
    .word -627104713, 250662162, -606680661, 236080323
    .word 4331672, -14839170, -1897119, -9640635
    .word 277362431, -950170802, -121474926, -617302039
    .word -11910129, 8211583, -11984184, -15027119
    .word -762620607, 525798034, -767362442, -962205414
    .word -8104054, 4209803, -6293486, -16460002
    .word -518912816, 269559005, -402979859, -1053954723
    .word -8061264, -10019060, -10335992, -6435768
    .word -516172918, -641533069, -661826626, -412090356
    .word 5818188, 4028847, -1644113, 1765732
    .word 372545928, 257972163, -105274632, 113062051
    .word 12659089, -9657314, -3875105, -6005586
    .word 810577462, -618370016, -248127869, -384545259
    .word 9738876, 9059294, -13935781, -11739884
    .word 623592534, 580078040, -892325663, -751719604
    .word -4488228, -2583374, 2351665, -8381976
    .word -287386909, -165416701, 150580081, -536708513
    .word -10522988, 7694833, -7918399, -5489875
    .word -673800216, 492709878, -507025092, -351523632
    .word 9809668, 3901519, -6617773, 5734380
    .word 628125435, 249819191, -423744366, 367179596
    .word 1492187, -9257448, 12076700, 7367489
    .word 95546619, -592766091, 773286358, 471749628
    .word -10424339, -3983588, -2192338, -2414503
    .word -667483596, -255074172, -140378172, -154603677
    .word -1621755, 3825424, 15242010, -4307299
    .word -103843022, 244946732, 975965156, -275801797
    .word 6099117, 16537526, 6619476, -4008445
    .word 390534167, 1058918683, 423853411, -256665797
    .word -16083485, -4932339, -13464684, 7054995
    .word -1029845864, -315823897, -862160727, 451740243
    .word 3836076, -15397682, 6469802, -10320669
    .word 245628793, -985933031, 414269596, -660845475
    .word -13225912, -13270526, -11260322, -14113644
    .word -846871854, -849728545, -721012643, -903714456
    .word 4476561, 2692051, -15240698, -13679621
    .word 286639856, 172375427, -975881147, -875923415
    .word 8857271, -13532205, -7253167, -11332894
    .word 567142252, -866484182, -464429446, -725659520
    .word -1601375, -12366669, 7020905, 5608650
    .word -102538064, -791853440, 449557417, 359128945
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
    .word 6708019, 6708019, 6708019, 6708019
    .word 429496704, 429496704, 429496704, 429496704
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
    .word 6708019, 5487787, 3058443, 11622408
    .word 429496704, 351368478, 195824011, 744152026
    .word -5910448, -16265610, -5916640, 11151546
    .word -378430344, -1041443962, -378826801, 714003978
    .word 1, 9123941, 13398160, -6208601
    .word 64, 584181796, 857848727, -397520291
    .word -5359264, 16569587, -4224579, -7099216
    .word -343139491, 1060906805, -270488613, -454544013
    .word 13704133, -16593019, -3042706, -508018
    .word 877439368, -1062407094, -194816413, -32527048
    .word 349766, 4738547, -1522280, -3957101
    .word 22394591, 303396624, -97467560, -253362705
    .word 6568113, 8636726, 11520620, -3680066
    .word 420538893, 552986709, 737634810, -235624887
    .word 3663524, 14526171, -15521340, -13322088
    .word 234565746, 930072286, -993790323, -852978038
    .word 15520997, -1263253, 7253395, 6254436
    .word 993768362, -80882746, 464415686, 400454985
    .word 608912, -15814279, -5125179, 9617745
    .word 38987024, -1012546432, -328151648, 615798759
    .word -9019489, 3881035, -7828986, 8010118
    .word -577494011, 248492400, -501269254, 512866657
    .word -15983524, 14289080, -15521607, 3315345
    .word -1023382742, 914891977, -993807419, 212272766
    .word 7207640, 10729714, 13921340, 6338013
    .word 461486114, 686995192, 891346558, 405806199
    .word 10269596, 6212135, -3365923, 11624511
    .word 657535054, 397746564, -215511142, 744286675
    .word 3652673, -9038787, 3866846, 13185689
    .word 233870985, -578729611, 247583916, 844244771
    .word -2901358, 1528138, 4206245, -10911139
    .word -185766274, 97842632, 269314736, -698611354
    .word 3854052, -14258071, 1022095, -4450216
    .word 246764750, -912906553, 65442038, -284935553
    .word 4989691, -4370719, -13153489, 8200886
    .word 319476710, -279845571, -842183090, 525081027
    .word 13101429, -12926697, -5715632, -11256257
    .word 838849826, -827662199, -365956791, -720708346
    .word 12366418, -953444, 5520779, -6004302
    .word 791789017, -61046496, 353480869, -384439567
    .word -1144992, -4820591, -15208278, 8457139
    .word -73310808, -308649684, -973745792, 541488229
    .word -7207396, -4270084, -1326138, 14493671
    .word -461470492, -273402178, -84909107, 927991397
    .word 6313305, -12058747, -9814153, -5427880
    .word 404224211, -772089657, -628374244, -347532792
    .word -10513692, 15384581, -13339136, -15635344
    .word -673163875, 985034007, -854069576, -1001089698
    .word -14877108, -13407011, -9800524, 14760386
    .word -952541853, -858415433, -627501615, 945068453
    .word -11891029, 6890367, 10323230, 12480323
    .word -761351118, 441171964, 660969097, 799082053
    .word 4239008, -2104149, -14589088, 1086346
    .word 271412464, -134723092, -934100695, 69555859
    .word 5161281, 10319066, -11982295, 8910018
    .word 330463163, 660702487, -767194638, 570484872
    .word 70441, -5425258, 4189267, 15774508
    .word 4510151, -347364912, 268227679, 1010000000
    .word -12655854, 10569337, -10135925, -8863877
    .word -810320838, 676726677, -648976453, -567530586
    .word 4712143, -8567662, 8456307, -11801146
    .word 301706046, -548564724, 541434958, -755596147
    .word -5000923, -7565813, -10738258, 16110062
    .word -320195865, -484418984, -687542241, 1031484635
    .word 1031799, 5233802, -13690650, -3936587
    .word 66063359, 335106491, -876576088, -252049248
    .word 11969415, 8600386, 3427665, 9702936
    .word 766369966, 550659955, 219464319, 621253314
    .word -14104489, -6261756, -3056117, 7068531
    .word -903073104, -400923665, -195675084, 452579333
    .word -3234686, -12503928, -4239210, 3773402
    .word -207108384, -800593419, -271425397, 241600944
    .word -12958042, -3360530, -4779783, 5945566
    .word -829669136, -215165842, -306036856, 380678856
    .word -3235371, 15963445, 9594626, 15649492
    .word -207152243, 1022097137, 614318511, 1001995557
    .word -8631472, 12067467, 9083316, 4906982
    .word -552650309, 772647976, 581580685, 314181071
    .word -14040747, 11930037, -10090875, 2398031
    .word -898991872, 763848697, -646092021, 153539579
    .word 8007768, -14555093, -2927232, -9356415
    .word 512716193, -931924085, -187422918, -599066491
    .word 15775612, 3235951, 16495925, 15162625
    .word 1010070687, 207189379, 1056190422, 970822751
    .word -9210562, 13563385, 554187, 3743362
    .word -589727909, 868427646, 35483127, 239677562
    .word -13440503, -16723914, -13987916, -16531334
    .word -860559837, -1070787954, -895609243, -1058457566
    .word -9270969, 15064201, 12057222, 10558110
    .word -593595610, 964520923, 771992016, 676007842
    .word -1372365, -2146428, 12962157, 12505067
    .word -87868899, -137430104, 829932609, 800666346
    .word 12102109, 6964907, -1226690, -15044503
    .word 774866011, 445944563, -78541714, -963259712
    .word -13165294, -2671152, 8673660, 2602269
    .word -842938933, -171026793, 555351495, 166616397
    .word -15111642, -1022061, 7549679, -4013297
    .word -967558445, -65439861, 483385966, -256960786
    .word 16103416, 3492870, -3478266, 12914374
    .word 1031059109, 223639222, -222704167, 826873190
    .word 14776120, 14791600, 16049813, 7606765
    .word 946075859, 947067002, 1027627051, 487041032
    .word -14288423, 13995400, 6273481, -16165157
    .word -914849911, 896088424, 401674386, -1035012222
    .word 11854706, 3336458, -9533716, 16641935
    .word 759025452, 213624576, -610418605, 1065539056
    .word -9158810, 5263253, 5778674, -13967632
    .word -586414366, 336992161, 369993203, -894310512
    .word 11770361, -11833900, 9188304, 5301142
    .word 753625065, -757693299, 588302789, 339418093
    .word 5371349, -10864805, -12787372, -3626991
    .word 343913261, -695644711, -818741588, -232226635
    .word 7866107, -8355241, -9635130, 14214811
    .word 503646014, -534963969, -616911875, 910136729
    .word 4054370, 4999444, -9870488, -451487
    .word 259590581, 320101168, -631981225, -28907518
    .word 12147268, -14566190, -13266716, -176849
    .word 777757423, -932634597, -849432715, -11323173
    .word 2624052, 2968101, 986786, 7765334
    .word 168011105, 190039652, 63181296, 497193785
    .word -7120739, -13116921, 11322518, -4409582
    .word -455922073, -839841738, 724950863, -282333866
    .word 260976, -12855433, -16020002, -11045275
    .word 16709603, -823099353, -1025718332, -707199727
    .word 12957524, 7732022, 16593946, 6296881
    .word 829635970, 495060906, 1062466447, 403172626
    .word 5476260, -10967088, -11841404, -8025366
    .word 350630435, -702193621, -758173760, -513842946
    .word 9551813, 16262857, -7308603, -7828466
    .word 611577308, 1041267695, -467950508, -501235960
    .word -4267741, -6694452, -15048923, -9129756
    .word -273252162, -428628045, -963542713, -584554115
    .word -5414145, -3742147, -15122487, -14037364
    .word -346653376, -239599769, -968252821, -898775267
    .word -15612418, -7974858, -9874615, -12662899
    .word -999621807, -510609053, -632245466, -810771911
    .word -8681621, 9553532, 13520677, 7318080
    .word -555861217, 611687371, 865693166, 468557295
    .word 1695684, -687712, 11906678, 4093671
    .word 108570159, -44032379, 762353082, 262106920
    .word 3903685, -4769156, -8803946, 15199930
    .word 249942620, -305356437, -563693363, 973211292
    .word -16708888, 1429693, -13485224, 3066725
    .word -1069825879, 91539459, -863423204, 196354286
    .word -9963450, -7042274, 8589052, 7982618
    .word -637933336, -450898167, 549934269, 511105905
    .word 3738479, -5556320, -13101515, -14642590
    .word 239364917, -355756465, -838855333, -937526287
    .word -6718443, 8695665, 3903332, -9705807
    .word -430164125, 556760417, 249920018, -621437136
    .word 3074693, 11300292, 11453246, 190056
    .word 196864456, 723527791, 733321031, 12168783
    .word -7521063, -5433298, -4671066, 11481007
    .word -481553760, -347879692, -299075994, 735098494
    .word 3341676, -1571667, 3171927, -373307
    .word 213958671, -100629679, 203090091, -23901859
    .word 7105794, 3175699, 5413639, 2992623
    .word 454965185, 203331603, 346620978, 191609731
    .word -1375728, 2019351, -15202768, -7942331
    .word -88084223, 129293700, -973393001, -508526435
    .word -652440, 6509908, -7109484, 1501459
    .word -41774007, 416812181, -455201445, 96134446
    .word -6598370, -7719099, -6065050, -1345358
    .word -422476169, -494233481, -388329101, -86139712
    .word 4766646, -1012248, -8405589, 10700843
    .word 305195729, -64811561, -538187619, 685146658
    .word 5490948, 7916489, 7010836, -11530232
    .word 351570869, 506871840, 448885275, -738250241
    .word 10416407, 4144085, 682339, -1570958
    .word 666934973, 265334795, 43688360, -100584283
    .word -16648086, 12959240, 2085995, 1189479
    .word -1065932888, 829745841, 133560739, 76159192
    .word 7423851, 15983739, 2032609, 11677665
    .word 475329533, 1023396508, 130142575, 747689985
    .word 8593150, -1192625, -4223244, 7074682
    .word 550196653, -76360623, -270403137, 452973166
    .word -436840, -670036, 1500458, -15451686
    .word -27969709, -42900632, 96070355, -989330562
    .word 3439320, 4466823, -11916615, 4243924
    .word 220210558, 285998855, -762989321, 271727222
    .word 11974137, -8797842, -12347578, -13826774
    .word 766672303, -563302540, -790582742, -885291747
    .word -4667609, -7791031, 12397129, 7948726
    .word -298854652, -498839096, 793755361, 508935890
    .word 8080118, 11555061, 1092100, -3751145
    .word 517348572, 739839976, 69924273, -240175887
    .word -3469464, -1489361, -7748927, -4511957
    .word -222140598, -95359843, -496143288, -288888666
    .word -16637605, -11153837, 7295069, 9124619
    .word -1065261817, -714150665, 467083962, 584225207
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
    .word 15656824, 15656824, 15656824, 15656824
    .word 1002159040, 1002159040, 1002159040, 1002159040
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
    .word 15656824, 15937938, -8072892, -8269250
    .word 1002159040, 1020152532, -516728150, -529296596
    .word -16507446, -10103847, -186646, -8435960
    .word -1056605493, -646725135, -11946802, -539967338
    .word 1, 13107968, 486199, -6881540
    .word 64, 839012345, 31120534, -440472315
    .word -4440965, -11168217, -11642215, 3553645
    .word -284256451, -714853129, -745192704, 227461039
    .word 7879386, -6413676, 6563031, 6932547
    .word 504342254, -410525365, 420085251, 443737162
    .word -6206901, 9490865, -3346823, 2821829
    .word -397290149, 607489498, -214222816, 180619099
    .word 6296274, 11904919, 11816170, 3390529
    .word 403010720, 762007812, 756327183, 217020341
    .word 4363469, 13214941, 107436, -3637515
    .word 279296101, 845859453, 6876743, -232829375
    .word 2899060, -3492970, 3314896, 5987573
    .word 185562486, -223577365, 212179238, 383251444
    .word 8723635, -11527033, -15468702, 9551113
    .word 558380785, -737820156, -990117762, 611345841
    .word -7745527, 261737, -2598945, 16309133
    .word -495774233, 16753213, -166352782, 1043911912
    .word 8031498, -10736463, 16123009, 5809356
    .word 514078610, -687217500, 1031998522, 371844164
    .word -10990175, -15873402, 10950581, 5894980
    .word -703457050, -1016021724, 700922725, 377324769
    .word -9905308, -160578, 1882376, -3793135
    .word -634017088, -10278246, 120486768, -242790270
    .word -11836922, 856825, -9031846, -7076354
    .word -757655473, 54843493, -578108697, -452941933
    .word 15877817, -14608551, -8547585, -4808216
    .word 1016304318, -935061379, -547112210, -307763384
    .word -1269964, -1228823, -10314199, 10030688
    .word -81287616, -78654271, -660189306, 642042387
    .word -5084772, 3720230, 12620891, 6337426
    .word -325465128, 238123781, 807835613, 405644769
    .word 13955568, 10555925, -14135899, 4120839
    .word 893265367, 675661658, -904807959, 263765886
    .word 5175312, 11887519, 15631789, -61745
    .word 331260395, 760894076, 1000556604, -3952162
    .word 8597020, -12766306, -6208165, 14885791
    .word 550276436, -817143309, -397371055, 952806905
    .word -3398511, -15522826, -6322777, -11224005
    .word -217531252, -993582121, -404707119, -718423997
    .word -10205575, -16704709, 2339401, 7194360
    .word -653236521, -1069231866, 149739938, 460495239
    .word -13996293, 11551106, -2356934, 11074316
    .word -895872085, 739361016, -150862187, 708842732
    .word 1447561, -619887, -11126324, -3492597
    .word 92655212, -39677610, -712171650, -223553491
    .word -13268810, -14330805, -9098175, -397306
    .word -849307490, -917283466, -582354271, -25430688
    .word 6356706, -4468561, 606391, 9283470
    .word 406878840, -286022810, 38813761, 594214598
    .word -16258947, -5762242, 15185067, -13962222
    .word -1040699616, -368828500, 971962907, -893691275
    .word 11497529, 10276954, -12304386, 13060552
    .word 735931669, 657805335, -787576820, 835977351
    .word -13663747, -13657091, 2101717, -16140428
    .word -874586543, -874160507, 134526306, -1033113474
    .word 13081150, -8957310, 11431461, -10937283
    .word 837295784, -573337810, 731702801, -700071549
    .word -2947995, -6931564, 13971993, -11411805
    .word -188694708, -443674242, 894316695, -730444664
    .word 10089674, -2578535, -6665666, -5695786
    .word 645817952, -165046382, -426654693, -364574797
    .word 5314771, -120068, 16079319, -1193154
    .word 340186861, -7685290, 1029202020, -76371176
    .word -8274028, 11866414, -2560142, 12352517
    .word -529602425, 759543191, -163869087, 790657580
    .word -11790682, -7091097, -5915876, 15460491
    .word -754695751, -453885600, -378662276, 989592194
    .word -10610311, 644848, -16507911, 8595421
    .word -679142787, 41275309, -1056635256, 550174088
    .word -4531924, -11531482, 12572779, 2687187
    .word -290078537, -738104927, 804756069, 172000959
    .word 10946023, -10640467, -10320385, 10449793
    .word 700630977, -681073006, -660585258, 668868381
    .word 10769568, -3446513, 16649210, -11982615
    .word 689336479, -220603755, 1065679496, -766980963
    .word 1465599, 1799152, 1175621, -9591241
    .word 93809785, 115159782, 75248927, -613914346
    .word -6015232, -16376788, 16643459, -10669950
    .word -385021836, -1048242360, 1065311387, -682960149
    .word -14353221, 13957715, 5243452, 13488991
    .word -918718265, 893402791, 335621887, 863400794
    .word -2839342, -12033353, -11336890, 10207682
    .word -181740068, -770228591, -725649519, 653371386
    .word -6209026, 1838575, 3540749, -1852603
    .word -397426166, 117683162, 226635595, -118581064
    .word 15499695, 410295, 5211666, 14709460
    .word 992101557, 26262085, 333587335, 941520344
    .word 10475481, 4221824, 284620, -2370344
    .word 670512614, 270229715, 18217903, -151720532
    .word 7281244, -7828558, 2642327, 15111271
    .word 466056494, -501088865, 169129569, 967239386
    .word -6286287, -5285097, -15954728, 706272
    .word -402371474, -338287493, -1021227223, 45206925
    .word -7622240, 3438979, -13180745, -4806506
    .word -487882901, 220121520, -843670642, -307653930
    .word -12759331, -2799690, -16010558, -2205546
    .word -816696854, -179202030, -1024800779, -141172173
    .word 15697250, 11434527, 618898, 1040933
    .word 1004746620, 731899049, 39614307, 66627843
    .word 11208923, 13556089, -15167885, -3237296
    .word 717458631, 867695590, -970863125, -207212232
    .word -1648639, 1611540, -15531894, -5433838
    .word -105525774, 103151149, -994162544, -347808079
    .word -9857673, -2999712, -5383851, -6249978
    .word -630968076, -192005000, -344608520, -400047414
    .word -15387255, -6787939, -11594156, 10432114
    .word -984904518, -434481120, -742116552, 667736787
    .word -14378272, -5314697, 14500877, 13038700
    .word -920321725, -340182124, 928169402, 834578652
    .word 9086871, 9725039, 7870728, -11930858
    .word 581630727, 622478464, 503788075, -763668110
    .word -12547463, -9603845, -6530978, 10547700
    .word -803135647, -614721101, -418033609, 675135194
    .word 10529006, -375524, 14668060, 1540678
    .word 673938632, -24036469, 938870420, 98615427
    .word -14984179, -11857323, -11355348, 14937884
    .word -959104506, -758961296, -726830975, 956141264
    .word -5535416, -11683180, 16672743, 11530839
    .word -354309864, -747814784, 1067185792, 738063770
    .word 2269872, -2271277, 4711250, 16736232
    .word 145289539, -145379470, 301556802, 1071249584
    .word -4917756, 2922107, -16036543, 8611178
    .word -314774799, 187037674, -1026464022, 551182659
    .word -6340655, -9976024, 6299602, -12472076
    .word -405851450, -638543464, 403223738, -798310290
    .word -10669588, 8277873, 10090928, -4851793
    .word -682936978, 529848535, 645898218, -310552652
    .word -9732802, 2930691, 12947395, -421808
    .word -622975356, 187587117, 828734419, -26999007
    .word -13854763, 5776977, 16377731, 10580593
    .word -886813059, 369771655, 1048302719, 677240603
    .word -878186, -12710337, -11566352, -15916022
    .word -56210764, -813560855, -740336879, -1018749737
    .word -4867770, 16221119, -5679368, 10582289
    .word -311575305, 1038278328, -363523917, 677349160
    .word -2353651, -6672543, -549111, 563797
    .word -150652050, -427094875, -35147393, 36087412
    .word -9039793, -2301665, -10619470, 4269300
    .word -578617367, -147324540, -679729034, 273268550
    .word 2966424, 14118091, -9656121, -13601124
    .word 189874308, 903668108, -618067173, -870578182
    .word -7868153, -347505, 16362757, 11284313
    .word -503623254, -22243035, 1047344266, 722284180
    .word -13682589, 3590847, 382160, 7334084
    .word -875792578, 229842258, 24461225, 469438667
    .word 10495420, 4077931, 2933342, -14364302
    .word 671788865, 261019439, 187756802, -919427535
    .word -11595033, 2913637, -469808, 2187351
    .word -742172687, 186495528, -30071382, 140007551
    .word 4043534, -6160655, 13090077, 2686341
    .word 258817762, -394330044, 837867182, 171946808
    .word -9347772, -4741083, -3328475, -4017504
    .word -598330429, -303466347, -213048401, -257151639
    .word 3226880, 11516612, -9485496, 9286623
    .word 206545527, 737153131, -607145840, 594416415
    .word -15930566, 15238786, 5541186, -6156981
    .word -1019680666, 975401342, 354679189, -394094880
    .word -14547260, -359595, -711330, -5807156
    .word -931138277, -23016889, -45530677, -371703347
    .word -8580011, 15294510, -9345684, 9563191
    .word -549187727, 978968114, -598196780, 612118927
    .word -6519423, 10813606, -1754428, -8236665
    .word -417293999, 692155255, -112297097, -527210901
    .word -16070759, -3923298, -11060874, -4829809
    .word -1028654113, -251121719, -707982339, -309145504
    .word -10966283, 11674136, -5873858, 6897527
    .word -701927776, 747235897, -375972796, 441495608
    .word 16179053, 10588996, -6173810, -7047120
    .word 1035585775, 677778460, -395172067, -451070729
    .word -15420774, 845833, -2360196, 6881313
    .word -987049996, 54139919, -151070981, 440457786
    .word -9822614, 7886415, 7900372, 13244701
    .word -628724026, 504792165, 505685522, 847764326
    .word 14852863, -8081092, 5501183, -5983912
    .word 950699256, -517253014, 352118685, -383017112
    .word -3987962, 16678158, -2758593, 14343310
    .word -255260720, 1067532394, -176571501, 918083883
    .word 11166416, -278134, 8433235, 9348730
    .word 714737851, -17802749, 539792917, 598391748
    .word 3257440, 12543141, -13137862, -15695768
    .word 208501606, 802859005, -840925795, -1004651760
    .word -2060534, -11409436, 16664242, -2969456
    .word -131890272, -730293029, 1066641661, -190068380
    .word -15240556, 12935781, 10188658, 10621184
    .word -975514636, 827991032, 652153701, 679838744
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
    .word 125810689, 134197249, 301959169, -461338625
    .word 262000, 261984, 261904, 533267200
    .word -2046, 0, 0, 0
.section .note.GNU-stack,"",%progbits
