// @id: mull_4096bits__3
// @tags: ntt, neon, dif-dit, tri32
// @parent: mull_4096bits__2
// @note: Exact integer convolution with fixed public NTT loops and signed lane bounds.
// @wide-recipe: wide-ntt tri32 b16 u1 l28 transpose pack4
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12
// @region-live-vectors: v25, v26, v27, v28, v29, v30, v31
// Digits: 128 unsigned radix-2^32; transform length: 256.
// Modulus 33538049; root 12475334; maximum spectrum magnitude 303922080; normalize sum after spans 32.
// Modulus 33540097; root 1467624; maximum spectrum magnitude 303680640; normalize sum after spans 32.
// Modulus 33550337; root 14921815; maximum spectrum magnitude 302473040; normalize sum after spans 32.

.text
.p2align 6
.global mul4096
.type mul4096, %function
mul4096:
    str x30, [sp, #-16]!
    sub sp, sp, #1, lsl #12
    add x3, sp, #0
    add x4, x3, #1024
    adr x7, .Lwntt_constants0
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #512
    adr x7, .Lwntt_f0_256
    mov x9, #128
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward_reduced
    mov x5, x2
    mov x6, x4
    add x8, x4, #512
    adr x7, .Lwntt_f0_256
    mov x9, #128
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f0_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f0_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_f0_32
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom0
    mov x9, #1024
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_i0_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_i0_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_i0_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_i0_256
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #1024
    mov x9, #1024
    bl .Lwntt_save
    adr x7, .Lwntt_constants1
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #512
    adr x7, .Lwntt_f1_256
    mov x9, #128
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward_reduced
    mov x5, x2
    mov x6, x4
    add x8, x4, #512
    adr x7, .Lwntt_f1_256
    mov x9, #128
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f1_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f1_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_f1_32
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom1
    mov x9, #1024
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_i1_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_i1_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_i1_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_i1_256
    bl .Lwntt_inverse
    mov x5, x3
    add x8, x4, #2048
    mov x9, #1024
    bl .Lwntt_save
    adr x7, .Lwntt_constants2
    ldp q28, q29, [x7]
    ldp q30, q31, [x7, #32]
    ldp q27, q26, [x7, #64]
    ldr q25, [x7, #96]
    mov x5, x1
    mov x6, x3
    add x8, x3, #512
    adr x7, .Lwntt_f2_256
    mov x9, #128
    bl .Lwntt_unpack
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x3
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward_reduced
    mov x5, x2
    mov x6, x4
    add x8, x4, #512
    adr x7, .Lwntt_f2_256
    mov x9, #128
    bl .Lwntt_unpack
    mov x5, x4
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_f2_128
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_f2_64
    bl .Lwntt_forward
    mov x5, x4
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_f2_32
    bl .Lwntt_forward_reduced
    mov x5, x3
    mov x8, x4
    adr x7, .Lwntt_bottom2
    mov x9, #1024
    bl .Lwntt_spectral_reduce
    mov x5, x3
    mov x6, #64
    mov x9, #8
    adr x7, .Lwntt_i2_32
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #128
    mov x9, #4
    adr x7, .Lwntt_i2_64
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #256
    mov x9, #2
    adr x7, .Lwntt_i2_128
    bl .Lwntt_inverse
    mov x5, x3
    mov x6, #512
    mov x9, #1
    adr x7, .Lwntt_i2_256
    bl .Lwntt_inverse
    mov x5, x3
    mov x9, #1024
    mov x11, #0
    add x8, x4, #1024
    adr x7, .Lwntt_crt
    add x6, x4, #2048
    bl .Lwntt_pack
    add sp, sp, #1, lsl #12
    ldr x30, [sp], #16
    ret
.Lwntt_unpack:
.Lwntt_unpack_loop:

    // Unpack the input and materialize the first DIF layer with a zero upper half.
slothy_zone0_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ushr v<high_digit_2>.4s, v<input_1>.4s, #25
    and v<and_3>.16b, v<input_1>.16b, v26.16b
    mla v<and_3>.4s, v<high_digit_2>.4s, v25.4s
    ldp q<load_lo_4>, q<load_hi_5>, [x7, #0]
    mul v<mul_6>.4s, v<and_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<and_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    str q<and_3>, [x6] // @slothy:writes=[ntt_x6_0]
    str q<mul_6>, [x8] // @slothy:writes=[ntt_x8_0]
slothy_zone0_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x9, x9, #4
    b.ne .Lwntt_unpack_loop
    ret
.Lwntt_forward:
    mov x12, x7
.Lwntt_forward_group:
    add x8, x5, x6
    mov x10, x6
    mov x7, x12
.Lwntt_forward_loop:

    // Apply butterflies to one fixed-size column of an outer transform layer.
slothy_zone1_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x8] // @slothy:reads=[ntt_x8_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x7, #0]
    add v<add_5>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    mul v<mul_7>.4s, v<sub_6>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_8>.4s, v<sub_6>.4s, v<load_hi_4>.4s
    mls v<mul_7>.4s, v<sqrdmulh_8>.4s, v28.4s
    str q<add_5>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<mul_7>, [x8] // @slothy:writes=[ntt_x8_0]
slothy_zone1_end:
    add x5, x5, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x10, x10, #16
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

    // Apply butterflies to one fixed-size column of an outer transform layer.
slothy_zone2_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x8] // @slothy:reads=[ntt_x8_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x7, #0]
    add v<add_5>.4s, v<input_1>.4s, v<input_2>.4s
    sub v<sub_6>.4s, v<input_1>.4s, v<input_2>.4s
    mul v<mul_7>.4s, v<sub_6>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_8>.4s, v<sub_6>.4s, v<load_hi_4>.4s
    mls v<mul_7>.4s, v<sqrdmulh_8>.4s, v28.4s
    sqrdmulh v<sqrdmulh_9>.4s, v<add_5>.4s, v27.4s
    mls v<add_5>.4s, v<sqrdmulh_9>.4s, v28.4s
    str q<add_5>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<mul_7>, [x8] // @slothy:writes=[ntt_x8_0]
slothy_zone2_end:
    add x5, x5, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x10, x10, #16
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

    // Apply butterflies to one fixed-size column of an outer transform layer.
slothy_zone3_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x8] // @slothy:reads=[ntt_x8_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x7, #0]
    mul v<mul_5>.4s, v<input_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<input_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    add v<add_7>.4s, v<input_1>.4s, v<mul_5>.4s
    sub v<sub_8>.4s, v<input_1>.4s, v<mul_5>.4s
    str q<add_7>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<sub_8>, [x8] // @slothy:writes=[ntt_x8_0]
slothy_zone3_end:
    add x5, x5, #16
    add x8, x8, #16
    add x7, x7, #32
    subs x10, x10, #16
    b.ne .Lwntt_inverse_loop
    mov x5, x8
    subs x9, x9, #1
    b.ne .Lwntt_inverse_group
    ret
.Lwntt_spectral_reduce:
.Lwntt_spectral_reduce_loop:

    // Fuse the innermost DIF layers, the pointwise product, and innermost DIT layers.
slothy_zone4_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    ldr q<input_2>, [x5, #16] // @slothy:reads=[ntt_x5_16]
    ldr q<input_3>, [x5, #32] // @slothy:reads=[ntt_x5_32]
    ldr q<input_4>, [x5, #48] // @slothy:reads=[ntt_x5_48]
    ldp q<load_lo_5>, q<load_hi_6>, [x7, #0]
    add v<add_7>.4s, v<input_1>.4s, v<input_3>.4s
    sub v<sub_8>.4s, v<input_1>.4s, v<input_3>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    ldp q<load_lo_11>, q<load_hi_12>, [x7, #32]
    add v<add_13>.4s, v<input_2>.4s, v<input_4>.4s
    sub v<sub_14>.4s, v<input_2>.4s, v<input_4>.4s
    mul v<mul_15>.4s, v<sub_14>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_16>.4s, v<sub_14>.4s, v<load_hi_12>.4s
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    ldp q<load_lo_17>, q<load_hi_18>, [x7, #64]
    add v<add_19>.4s, v<add_7>.4s, v<add_13>.4s
    sub v<sub_20>.4s, v<add_7>.4s, v<add_13>.4s
    mul v<mul_21>.4s, v<sub_20>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_22>.4s, v<sub_20>.4s, v<load_hi_18>.4s
    mls v<mul_21>.4s, v<sqrdmulh_22>.4s, v28.4s
    add v<add_23>.4s, v<mul_9>.4s, v<mul_15>.4s
    sub v<sub_24>.4s, v<mul_9>.4s, v<mul_15>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_18>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    zip1 v<zip1_27>.4s, v<add_19>.4s, v<mul_21>.4s
    zip2 v<zip2_28>.4s, v<add_19>.4s, v<mul_21>.4s
    zip1 v<zip1_29>.4s, v<add_23>.4s, v<mul_25>.4s
    zip2 v<zip2_30>.4s, v<add_23>.4s, v<mul_25>.4s
    zip1 v<zip1_31>.2d, v<zip1_27>.2d, v<zip1_29>.2d
    zip2 v<zip2_32>.2d, v<zip1_27>.2d, v<zip1_29>.2d
    zip1 v<zip1_33>.2d, v<zip2_28>.2d, v<zip2_30>.2d
    zip2 v<zip2_34>.2d, v<zip2_28>.2d, v<zip2_30>.2d
    add v<add_35>.4s, v<zip1_31>.4s, v<zip1_33>.4s
    add v<add_36>.4s, v<zip2_32>.4s, v<zip2_34>.4s
    sub v<sub_37>.4s, v<zip1_31>.4s, v<zip1_33>.4s
    sub v<sub_38>.4s, v<zip2_32>.4s, v<zip2_34>.4s
    ldp q<load_lo_39>, q<load_hi_40>, [x7, #96]
    mul v<root4_product_41>.4s, v<sub_38>.4s, v<load_lo_39>.s[1]
    sqrdmulh v<root4_quotient_42>.4s, v<sub_38>.4s, v<load_hi_40>.s[1]
    mls v<root4_product_41>.4s, v<root4_quotient_42>.4s, v28.4s
    add v<add_43>.4s, v<add_35>.4s, v<add_36>.4s
    sub v<sub_44>.4s, v<add_35>.4s, v<add_36>.4s
    add v<add_45>.4s, v<sub_37>.4s, v<root4_product_41>.4s
    sub v<sub_46>.4s, v<sub_37>.4s, v<root4_product_41>.4s
    ldr q<input_47>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_48>, [x8, #16] // @slothy:reads=[ntt_x8_16]
    ldr q<input_49>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    ldr q<input_50>, [x8, #48] // @slothy:reads=[ntt_x8_48]
    add v<add_51>.4s, v<input_47>.4s, v<input_49>.4s
    sub v<sub_52>.4s, v<input_47>.4s, v<input_49>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_6>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<input_48>.4s, v<input_50>.4s
    sub v<sub_56>.4s, v<input_48>.4s, v<input_50>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_12>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_51>.4s, v<add_55>.4s
    sub v<sub_60>.4s, v<add_51>.4s, v<add_55>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_18>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_53>.4s, v<mul_57>.4s
    sub v<sub_64>.4s, v<mul_53>.4s, v<mul_57>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_18>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    zip1 v<zip1_67>.4s, v<add_59>.4s, v<mul_61>.4s
    zip2 v<zip2_68>.4s, v<add_59>.4s, v<mul_61>.4s
    zip1 v<zip1_69>.4s, v<add_63>.4s, v<mul_65>.4s
    zip2 v<zip2_70>.4s, v<add_63>.4s, v<mul_65>.4s
    zip1 v<zip1_71>.2d, v<zip1_67>.2d, v<zip1_69>.2d
    zip2 v<zip2_72>.2d, v<zip1_67>.2d, v<zip1_69>.2d
    zip1 v<zip1_73>.2d, v<zip2_68>.2d, v<zip2_70>.2d
    zip2 v<zip2_74>.2d, v<zip2_68>.2d, v<zip2_70>.2d
    add v<add_75>.4s, v<zip1_71>.4s, v<zip1_73>.4s
    add v<add_76>.4s, v<zip2_72>.4s, v<zip2_74>.4s
    sub v<sub_77>.4s, v<zip1_71>.4s, v<zip1_73>.4s
    sub v<sub_78>.4s, v<zip2_72>.4s, v<zip2_74>.4s
    mul v<root4_product_79>.4s, v<sub_78>.4s, v<load_lo_39>.s[1]
    sqrdmulh v<root4_quotient_80>.4s, v<sub_78>.4s, v<load_hi_40>.s[1]
    mls v<root4_product_79>.4s, v<root4_quotient_80>.4s, v28.4s
    add v<add_81>.4s, v<add_75>.4s, v<add_76>.4s
    sub v<sub_82>.4s, v<add_75>.4s, v<add_76>.4s
    add v<add_83>.4s, v<sub_77>.4s, v<root4_product_79>.4s
    sub v<sub_84>.4s, v<sub_77>.4s, v<root4_product_79>.4s
    sqrdmulh v<sqrdmulh_85>.4s, v<add_81>.4s, v27.4s
    mls v<add_81>.4s, v<sqrdmulh_85>.4s, v28.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_82>.4s, v27.4s
    mls v<sub_82>.4s, v<sqrdmulh_86>.4s, v28.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<add_83>.4s, v27.4s
    mls v<add_83>.4s, v<sqrdmulh_87>.4s, v28.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_84>.4s, v27.4s
    mls v<sub_84>.4s, v<sqrdmulh_88>.4s, v28.4s
    sqdmulh v<sqdmulh_89>.4s, v<add_43>.4s, v<add_81>.4s
    mul v<mul_90>.4s, v<add_81>.4s, v29.4s
    mul v<mul_91>.4s, v<mul_90>.4s, v<add_43>.4s
    sqdmulh v<sqdmulh_92>.4s, v<mul_91>.4s, v28.4s
    shsub v<shsub_93>.4s, v<sqdmulh_89>.4s, v<sqdmulh_92>.4s
    sqdmulh v<sqdmulh_94>.4s, v<sub_44>.4s, v<sub_82>.4s
    mul v<mul_95>.4s, v<sub_82>.4s, v29.4s
    mul v<mul_96>.4s, v<mul_95>.4s, v<sub_44>.4s
    sqdmulh v<sqdmulh_97>.4s, v<mul_96>.4s, v28.4s
    shsub v<shsub_98>.4s, v<sqdmulh_94>.4s, v<sqdmulh_97>.4s
    sqdmulh v<sqdmulh_99>.4s, v<add_45>.4s, v<add_83>.4s
    mul v<mul_100>.4s, v<add_83>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<add_45>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    shsub v<shsub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sqdmulh v<sqdmulh_104>.4s, v<sub_46>.4s, v<sub_84>.4s
    mul v<mul_105>.4s, v<sub_84>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_46>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    shsub v<shsub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    add v<add_109>.4s, v<shsub_93>.4s, v<shsub_98>.4s
    sub v<sub_110>.4s, v<shsub_93>.4s, v<shsub_98>.4s
    add v<add_111>.4s, v<shsub_103>.4s, v<shsub_108>.4s
    sub v<sub_112>.4s, v<shsub_103>.4s, v<shsub_108>.4s
    ldp q<load_lo_113>, q<load_hi_114>, [x7, #224]
    mul v<root4_product_115>.4s, v<sub_112>.4s, v<load_lo_113>.s[1]
    sqrdmulh v<root4_quotient_116>.4s, v<sub_112>.4s, v<load_hi_114>.s[1]
    mls v<root4_product_115>.4s, v<root4_quotient_116>.4s, v28.4s
    add v<add_117>.4s, v<add_109>.4s, v<add_111>.4s
    add v<add_118>.4s, v<sub_110>.4s, v<root4_product_115>.4s
    sub v<sub_119>.4s, v<add_109>.4s, v<add_111>.4s
    sub v<sub_120>.4s, v<sub_110>.4s, v<root4_product_115>.4s
    zip1 v<zip1_121>.4s, v<add_117>.4s, v<add_118>.4s
    zip2 v<zip2_122>.4s, v<add_117>.4s, v<add_118>.4s
    zip1 v<zip1_123>.4s, v<sub_119>.4s, v<sub_120>.4s
    zip2 v<zip2_124>.4s, v<sub_119>.4s, v<sub_120>.4s
    zip1 v<zip1_125>.2d, v<zip1_121>.2d, v<zip1_123>.2d
    zip2 v<zip2_126>.2d, v<zip1_121>.2d, v<zip1_123>.2d
    zip1 v<zip1_127>.2d, v<zip2_122>.2d, v<zip2_124>.2d
    zip2 v<zip2_128>.2d, v<zip2_122>.2d, v<zip2_124>.2d
    ldp q<load_lo_129>, q<load_hi_130>, [x7, #192]
    mul v<mul_131>.4s, v<zip2_126>.4s, v<load_lo_129>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<zip2_126>.4s, v<load_hi_130>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    add v<add_133>.4s, v<zip1_125>.4s, v<mul_131>.4s
    sub v<sub_134>.4s, v<zip1_125>.4s, v<mul_131>.4s
    mul v<mul_135>.4s, v<zip2_128>.4s, v<load_lo_129>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<zip2_128>.4s, v<load_hi_130>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<zip1_127>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<zip1_127>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #128]
    mul v<mul_141>.4s, v<add_137>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_137>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_133>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_133>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x7, #160]
    mul v<mul_147>.4s, v<sub_138>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<sub_138>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<sub_134>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<sub_134>.4s, v<mul_147>.4s
    str q<add_143>, [x5] // @slothy:writes=[ntt_x5_0]
    str q<add_149>, [x5, #16] // @slothy:writes=[ntt_x5_16]
    str q<sub_144>, [x5, #32] // @slothy:writes=[ntt_x5_32]
    str q<sub_150>, [x5, #48] // @slothy:writes=[ntt_x5_48]
slothy_zone4_end:
    add x5, x5, #64
    add x8, x8, #64
    subs x9, x9, #64
    b.ne .Lwntt_spectral_reduce_loop
    ret
.Lwntt_save:
.Lwntt_save_loop:

    // Recover the first prime's residues into fixed CRT workspace.
slothy_zone5_begin:
    ldr q<input_1>, [x5] // @slothy:reads=[ntt_x5_0]
    mul v<mul_2>.4s, v<input_1>.4s, v30.4s
    sqrdmulh v<sqrdmulh_3>.4s, v<input_1>.4s, v31.4s
    mls v<mul_2>.4s, v<sqrdmulh_3>.4s, v28.4s
    sshr v<sign_4>.4s, v<mul_2>.4s, #31
    and v<and_5>.16b, v<sign_4>.16b, v28.16b
    add v<add_6>.4s, v<mul_2>.4s, v<and_5>.4s
    str q<add_6>, [x8] // @slothy:writes=[ntt_x8_0]
slothy_zone5_end:
    add x5, x5, #16
    add x8, x8, #16
    subs x9, x9, #16
    b.ne .Lwntt_save_loop
    ret
.Lwntt_pack:
.Lwntt_pack_loop:

    // Reconstruct coefficients above one machine word and integrate the outgoing carry.
slothy_zone6_begin:
    ldr q<input_1>, [x8] // @slothy:reads=[ntt_x8_0]
    ldr q<input_2>, [x6] // @slothy:reads=[ntt_x6_0]
    ldr q<input_3>, [x5] // @slothy:reads=[ntt_x5_0]
    mul v<mul_4>.4s, v<input_3>.4s, v30.4s
    sqrdmulh v<sqrdmulh_5>.4s, v<input_3>.4s, v31.4s
    mls v<mul_4>.4s, v<sqrdmulh_5>.4s, v28.4s
    sshr v<sign_6>.4s, v<mul_4>.4s, #31
    and v<and_7>.16b, v<sign_6>.16b, v28.16b
    add v<add_8>.4s, v<mul_4>.4s, v<and_7>.4s
    ldr q<input_9>, [x7, #96] // @slothy:reads=[ntt_x7_96]
    sub v<sub_10>.4s, v<input_2>.4s, v<input_1>.4s
    ldp q<load_lo_11>, q<load_hi_12>, [x7, #0]
    mul v<mul_13>.4s, v<sub_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v<input_9>.4s
    sshr v<sign_15>.4s, v<mul_13>.4s, #31
    and v<and_16>.16b, v<sign_15>.16b, v<input_9>.16b
    add v<add_17>.4s, v<mul_13>.4s, v<and_16>.4s
    ldp q<load_lo_18>, q<load_hi_19>, [x7, #32]
    mul v<mul_20>.4s, v<add_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<add_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    sub v<sub_22>.4s, v<add_8>.4s, v<input_1>.4s
    sub v<sub_23>.4s, v<sub_22>.4s, v<mul_20>.4s
    ldp q<load_lo_24>, q<load_hi_25>, [x7, #64]
    mul v<mul_26>.4s, v<sub_23>.4s, v<load_lo_24>.4s
    sqrdmulh v<sqrdmulh_27>.4s, v<sub_23>.4s, v<load_hi_25>.4s
    mls v<mul_26>.4s, v<sqrdmulh_27>.4s, v28.4s
    sshr v<sign_28>.4s, v<mul_26>.4s, #31
    and v<and_29>.16b, v<sign_28>.16b, v28.16b
    add v<add_30>.4s, v<mul_26>.4s, v<and_29>.4s
    ldr q<input_31>, [x7, #128] // @slothy:reads=[ntt_x7_128]
    ldr q<input_32>, [x7, #144] // @slothy:reads=[ntt_x7_144]
    ldr q<input_33>, [x7, #160] // @slothy:reads=[ntt_x7_160]
    uxtl v<low_coefficient_34>.2d, v<input_1>.2s
    umlal v<low_coefficient_34>.2d, v<add_17>.2s, v<input_31>.2s
    umlal v<low_coefficient_34>.2d, v<add_30>.2s, v<input_32>.2s
    umull v<high_coefficient_35>.2d, v<add_30>.2s, v<input_33>.2s
    umov x<low_part_36>, v<low_coefficient_34>.d[0]
    umov x<high_part_37>, v<high_coefficient_35>.d[0]
    add x<low_part_36>, x<low_part_36>, x11
    add x11, x<high_part_37>, x<low_part_36>, lsr #32
    str w<low_part_36>, [x0, #0] // @slothy:writes=[ntt_x0_0]
    umov x<low_part_38>, v<low_coefficient_34>.d[1]
    umov x<high_part_39>, v<high_coefficient_35>.d[1]
    add x<low_part_38>, x<low_part_38>, x11
    add x11, x<high_part_39>, x<low_part_38>, lsr #32
    str w<low_part_38>, [x0, #4] // @slothy:writes=[ntt_x0_4]
    ext v<upper_residues_40>.16b, v<input_1>.16b, v<input_1>.16b, #8
    uxtl v<low_coefficient_41>.2d, v<upper_residues_40>.2s
    umlal2 v<low_coefficient_41>.2d, v<add_17>.4s, v<input_31>.4s
    umlal2 v<low_coefficient_41>.2d, v<add_30>.4s, v<input_32>.4s
    umull2 v<high_coefficient_42>.2d, v<add_30>.4s, v<input_33>.4s
    umov x<low_part_43>, v<low_coefficient_41>.d[0]
    umov x<high_part_44>, v<high_coefficient_42>.d[0]
    add x<low_part_43>, x<low_part_43>, x11
    add x11, x<high_part_44>, x<low_part_43>, lsr #32
    str w<low_part_43>, [x0, #8] // @slothy:writes=[ntt_x0_8]
    umov x<low_part_45>, v<low_coefficient_41>.d[1]
    umov x<high_part_46>, v<high_coefficient_42>.d[1]
    add x<low_part_45>, x<low_part_45>, x11
    add x11, x<high_part_46>, x<low_part_45>, lsr #32
    str w<low_part_45>, [x0, #12] // @slothy:writes=[ntt_x0_12]
slothy_zone6_end:
    add x5, x5, #16
    add x6, x6, #16
    add x8, x8, #16
    add x0, x0, #16
    subs x9, x9, #16
    b.ne .Lwntt_pack_loop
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
.Lwntt_f0_256:
    .word 1, 12475334, 4804125, 242917
    .word 64, 798811397, 307614193, 15554282
    .word 6139687, 13679621, 15240698, -2692051
    .word 393131915, 875923415, 975881147, -172375427
    .word -4476561, -7054995, 13464684, 4932339
    .word -286639856, -451740243, 862160727, 315823897
    .word 16083485, 2414503, 2192338, 3983588
    .word 1029845864, 154603677, 140378172, 255074172
    .word 10424339, 5489875, 7918399, -7694833
    .word 667483596, 351523632, 507025092, -492709878
    .word 10522988, 6005586, 3875105, 9657314
    .word 673800216, 384545259, 248127869, 618370016
    .word -12659089, 16460002, 6293486, -4209803
    .word -810577462, 1053954723, 402979859, -269559005
    .word 8104054, -3686954, 9474757, -3914684
    .word 518912816, -236080323, 606680661, -250662162
    .word 9793727, -2604505, -5451882, 7737795
    .word 627104713, -166769746, -349090892, 495460789
    .word 16753300, -4340882, 1991810, -13179805
    .word 1072734964, -277952159, 127538111, -843919565
    .word -4234185, -8923153, 10542453, -10630913
    .word -271120215, -571360760, 675046584, -680710790
    .word 12087618, 9171810, 279779, -1826293
    .word 773985452, 587282582, 17914603, -116939848
    .word -11101398, 14988069, 3695491, 9146026
    .word -710836539, 959704993, 236626957, 585631599
    .word -304118, -15370336, -2858163, 8889741
    .word -19473060, -984182032, -183011788, 569221347
    .word 8008960, 8308927, -12222564, 3851879
    .word 512823827, 532031093, -782626214, 246640679
    .word -7244859, -12177316, 8861992, 9707572
    .word -463897475, -779728928, 567444544, 621588099
    .word 12389077, -11778548, 6966236, 14128643
    .word 793288252, -754195309, 446056892, 904674861
    .word -11508228, -12187981, 4865265, -13684730
    .word -736886378, -780411821, 311529065, -876250551
    .word 4109045, 8269294, 4321421, -2530073
    .word 263107343, 529493342, 276706046, -162003771
    .word -9354257, 5691357, -12995016, -4613772
    .word -598964893, 364424779, -832087292, -295425650
    .word -11625558, -8515645, 10868558, -7794690
    .word -744399166, -545267508, 695927500, -499103848
    .word -1612194, 8748357, -5078337, -5531725
    .word -103230819, 560168351, -325172334, -354203340
    .word -13837516, 15667338, -14570591, 16624902
    .word -886033631, 1003199446, -932973350, 1064513478
    .word -1517525, -6252732, -12851201, -15923866
    .word -97169043, -400370329, -822878636, -1019625258
    .word 9801917, 13483701, 200391, -15054915
    .word 627629129, 863378410, 12831289, -963985227
    .word -6283670, 14671448, -5309948, 6958747
    .word -402351329, 939431351, -340002679, 445577362
    .word -10181218, -3273776, 13199301, 5414501
    .word -651916251, -209624013, 845167918, 346697339
    .word -1626704, -3497530, 12671784, -8762250
    .word -104159912, -223951265, 811390339, -561057937
    .word 9900307, 2540610, -7203465, 6457827
    .word 633929165, 162678468, -461246964, 413502821
    .word -9818328, 3599170, 7257433, -13966190
    .word -628679946, 230459402, 464702604, -894272790
    .word -3820491, -7231673, -16553537, 2679681
    .word -244630865, -463053158, -1059943887, 171583360
    .word -6841570, 9451573, 76436, 10820456
    .word -438074370, 605196160, 4894294, 692847468
.Lwntt_f0_128:
    .word 1, 4804125, 6139687, 15240698
    .word 64, 307614193, 393131915, 975881147
    .word -4476561, 13464684, 16083485, 2192338
    .word -286639856, 862160727, 1029845864, 140378172
    .word 10424339, 7918399, 10522988, 3875105
    .word 667483596, 507025092, 673800216, 248127869
    .word -12659089, 6293486, 8104054, 9474757
    .word -810577462, 402979859, 518912816, 606680661
    .word 9793727, -5451882, 16753300, 1991810
    .word 627104713, -349090892, 1072734964, 127538111
    .word -4234185, 10542453, 12087618, 279779
    .word -271120215, 675046584, 773985452, 17914603
    .word -11101398, 3695491, -304118, -2858163
    .word -710836539, 236626957, -19473060, -183011788
    .word 8008960, -12222564, -7244859, 8861992
    .word 512823827, -782626214, -463897475, 567444544
    .word 12389077, 6966236, -11508228, 4865265
    .word 793288252, 446056892, -736886378, 311529065
    .word 4109045, 4321421, -9354257, -12995016
    .word 263107343, 276706046, -598964893, -832087292
    .word -11625558, 10868558, -1612194, -5078337
    .word -744399166, 695927500, -103230819, -325172334
    .word -13837516, -14570591, -1517525, -12851201
    .word -886033631, -932973350, -97169043, -822878636
    .word 9801917, 200391, -6283670, -5309948
    .word 627629129, 12831289, -402351329, -340002679
    .word -10181218, 13199301, -1626704, 12671784
    .word -651916251, 845167918, -104159912, 811390339
    .word 9900307, -7203465, -9818328, 7257433
    .word 633929165, -461246964, -628679946, 464702604
    .word -3820491, -16553537, -6841570, 76436
    .word -244630865, -1059943887, -438074370, 4894294
.Lwntt_f0_64:
    .word 1, 6139687, -4476561, 16083485
    .word 64, 393131915, -286639856, 1029845864
    .word 10424339, 10522988, -12659089, 8104054
    .word 667483596, 673800216, -810577462, 518912816
    .word 9793727, 16753300, -4234185, 12087618
    .word 627104713, 1072734964, -271120215, 773985452
    .word -11101398, -304118, 8008960, -7244859
    .word -710836539, -19473060, 512823827, -463897475
    .word 12389077, -11508228, 4109045, -9354257
    .word 793288252, -736886378, 263107343, -598964893
    .word -11625558, -1612194, -13837516, -1517525
    .word -744399166, -103230819, -886033631, -97169043
    .word 9801917, -6283670, -10181218, -1626704
    .word 627629129, -402351329, -651916251, -104159912
    .word 9900307, -9818328, -3820491, -6841570
    .word 633929165, -628679946, -244630865, -438074370
.Lwntt_f0_32:
    .word 1, -4476561, 10424339, -12659089
    .word 64, -286639856, 667483596, -810577462
    .word 9793727, -4234185, -11101398, 8008960
    .word 627104713, -271120215, -710836539, 512823827
    .word 12389077, 4109045, -11625558, -13837516
    .word 793288252, 263107343, -744399166, -886033631
    .word 9801917, -10181218, 9900307, -3820491
    .word 627629129, -651916251, 633929165, -244630865
.Lwntt_i0_256:
    .word 1, -10820456, -76436, -9451573
    .word 64, -692847468, -4894294, -605196160
    .word 6841570, -2679681, 16553537, 7231673
    .word 438074370, -171583360, 1059943887, 463053158
    .word 3820491, 13966190, -7257433, -3599170
    .word 244630865, 894272790, -464702604, -230459402
    .word 9818328, -6457827, 7203465, -2540610
    .word 628679946, -413502821, 461246964, -162678468
    .word -9900307, 8762250, -12671784, 3497530
    .word -633929165, 561057937, -811390339, 223951265
    .word 1626704, -5414501, -13199301, 3273776
    .word 104159912, -346697339, -845167918, 209624013
    .word 10181218, -6958747, 5309948, -14671448
    .word 651916251, -445577362, 340002679, -939431351
    .word 6283670, 15054915, -200391, -13483701
    .word 402351329, 963985227, -12831289, -863378410
    .word -9801917, 15923866, 12851201, 6252732
    .word -627629129, 1019625258, 822878636, 400370329
    .word 1517525, -16624902, 14570591, -15667338
    .word 97169043, -1064513478, 932973350, -1003199446
    .word 13837516, 5531725, 5078337, -8748357
    .word 886033631, 354203340, 325172334, -560168351
    .word 1612194, 7794690, -10868558, 8515645
    .word 103230819, 499103848, -695927500, 545267508
    .word 11625558, 4613772, 12995016, -5691357
    .word 744399166, 295425650, 832087292, -364424779
    .word 9354257, 2530073, -4321421, -8269294
    .word 598964893, 162003771, -276706046, -529493342
    .word -4109045, 13684730, -4865265, 12187981
    .word -263107343, 876250551, -311529065, 780411821
    .word 11508228, -14128643, -6966236, 11778548
    .word 736886378, -904674861, -446056892, 754195309
    .word -12389077, -9707572, -8861992, 12177316
    .word -793288252, -621588099, -567444544, 779728928
    .word 7244859, -3851879, 12222564, -8308927
    .word 463897475, -246640679, 782626214, -532031093
    .word -8008960, -8889741, 2858163, 15370336
    .word -512823827, -569221347, 183011788, 984182032
    .word 304118, -9146026, -3695491, -14988069
    .word 19473060, -585631599, -236626957, -959704993
    .word 11101398, 1826293, -279779, -9171810
    .word 710836539, 116939848, -17914603, -587282582
    .word -12087618, 10630913, -10542453, 8923153
    .word -773985452, 680710790, -675046584, 571360760
    .word 4234185, 13179805, -1991810, 4340882
    .word 271120215, 843919565, -127538111, 277952159
    .word -16753300, -7737795, 5451882, 2604505
    .word -1072734964, -495460789, 349090892, 166769746
    .word -9793727, 3914684, -9474757, 3686954
    .word -627104713, 250662162, -606680661, 236080323
    .word -8104054, 4209803, -6293486, -16460002
    .word -518912816, 269559005, -402979859, -1053954723
    .word 12659089, -9657314, -3875105, -6005586
    .word 810577462, -618370016, -248127869, -384545259
    .word -10522988, 7694833, -7918399, -5489875
    .word -673800216, 492709878, -507025092, -351523632
    .word -10424339, -3983588, -2192338, -2414503
    .word -667483596, -255074172, -140378172, -154603677
    .word -16083485, -4932339, -13464684, 7054995
    .word -1029845864, -315823897, -862160727, 451740243
    .word 4476561, 2692051, -15240698, -13679621
    .word 286639856, 172375427, -975881147, -875923415
    .word -6139687, -242917, -4804125, -12475334
    .word -393131915, -15554282, -307614193, -798811397
.Lwntt_i0_128:
    .word 1, -76436, 6841570, 16553537
    .word 64, -4894294, 438074370, 1059943887
    .word 3820491, -7257433, 9818328, 7203465
    .word 244630865, -464702604, 628679946, 461246964
    .word -9900307, -12671784, 1626704, -13199301
    .word -633929165, -811390339, 104159912, -845167918
    .word 10181218, 5309948, 6283670, -200391
    .word 651916251, 340002679, 402351329, -12831289
    .word -9801917, 12851201, 1517525, 14570591
    .word -627629129, 822878636, 97169043, 932973350
    .word 13837516, 5078337, 1612194, -10868558
    .word 886033631, 325172334, 103230819, -695927500
    .word 11625558, 12995016, 9354257, -4321421
    .word 744399166, 832087292, 598964893, -276706046
    .word -4109045, -4865265, 11508228, -6966236
    .word -263107343, -311529065, 736886378, -446056892
    .word -12389077, -8861992, 7244859, 12222564
    .word -793288252, -567444544, 463897475, 782626214
    .word -8008960, 2858163, 304118, -3695491
    .word -512823827, 183011788, 19473060, -236626957
    .word 11101398, -279779, -12087618, -10542453
    .word 710836539, -17914603, -773985452, -675046584
    .word 4234185, -1991810, -16753300, 5451882
    .word 271120215, -127538111, -1072734964, 349090892
    .word -9793727, -9474757, -8104054, -6293486
    .word -627104713, -606680661, -518912816, -402979859
    .word 12659089, -3875105, -10522988, -7918399
    .word 810577462, -248127869, -673800216, -507025092
    .word -10424339, -2192338, -16083485, -13464684
    .word -667483596, -140378172, -1029845864, -862160727
    .word 4476561, -15240698, -6139687, -4804125
    .word 286639856, -975881147, -393131915, -307614193
.Lwntt_i0_64:
    .word 1, 6841570, 3820491, 9818328
    .word 64, 438074370, 244630865, 628679946
    .word -9900307, 1626704, 10181218, 6283670
    .word -633929165, 104159912, 651916251, 402351329
    .word -9801917, 1517525, 13837516, 1612194
    .word -627629129, 97169043, 886033631, 103230819
    .word 11625558, 9354257, -4109045, 11508228
    .word 744399166, 598964893, -263107343, 736886378
    .word -12389077, 7244859, -8008960, 304118
    .word -793288252, 463897475, -512823827, 19473060
    .word 11101398, -12087618, 4234185, -16753300
    .word 710836539, -773985452, 271120215, -1072734964
    .word -9793727, -8104054, 12659089, -10522988
    .word -627104713, -518912816, 810577462, -673800216
    .word -10424339, -16083485, 4476561, -6139687
    .word -667483596, -1029845864, 286639856, -393131915
.Lwntt_i0_32:
    .word 1, 3820491, -9900307, 10181218
    .word 64, 244630865, -633929165, 651916251
    .word -9801917, 13837516, 11625558, -4109045
    .word -627629129, 886033631, 744399166, -263107343
    .word -12389077, -8008960, 11101398, 4234185
    .word -793288252, -512823827, 710836539, 271120215
    .word -9793727, 12659089, -10424339, 4476561
    .word -627104713, 810577462, -667483596, 286639856
.Lwntt_bottom0:
    .word 1, 10424339, 9793727, -11101398
    .word 64, 667483596, 627104713, -710836539
    .word 12389077, -11625558, 9801917, 9900307
    .word 793288252, -744399166, 627629129, 633929165
    .word 1, 9793727, 12389077, 9801917
    .word 64, 627104713, 793288252, 627629129
    .word 1, 12389077, 1, 12389077
    .word 64, 793288252, 64, 793288252
    .word 1, -9900307, -9801917, 11625558
    .word 64, -633929165, -627629129, 744399166
    .word -12389077, 11101398, -9793727, -10424339
    .word -793288252, 710836539, -627104713, -667483596
    .word 1, -9801917, -12389077, -9793727
    .word 64, -627629129, -793288252, -627104713
    .word 1, -12389077, 1, -12389077
    .word 64, -793288252, 64, -793288252
.Lwntt_constants1:
    .word 33540097, 33540097, 33540097, 33540097
    .word 171980801, 171980801, 171980801, 171980801
    .word -16762881, -16762881, -16762881, -16762881
    .word -1073282908, -1073282908, -1073282908, -1073282908
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 14335, 14335, 14335, 14335
.Lwntt_f1_256:
    .word 1, 1467624, 8716133, 14222774
    .word 64, 93968081, 558070929, 910646579
    .word 5101026, 3751145, -1092100, -11555061
    .word 326605195, 240175887, -69924273, -739839976
    .word -8080118, -4243924, 11916615, -4466823
    .word -517348572, -271727222, 762989321, -285998855
    .word -3439320, -11677665, -2032609, -15983739
    .word -220210558, -747689985, -130142575, -1023396508
    .word -7423851, 11530232, -7010836, -7916489
    .word -475329533, 738250241, -448885275, -506871840
    .word -5490948, -1501459, 7109484, -6509908
    .word -351570869, -96134446, 455201445, -416812181
    .word 652440, 373307, -3171927, 1571667
    .word 41774007, 23901859, -203090091, 100629679
    .word -3341676, 9705807, -3903332, -8695665
    .word -213958671, 621437136, -249920018, -556760417
    .word 6718443, -3066725, 13485224, -1429693
    .word 430164125, -196354286, 863423204, -91539459
    .word 16708888, -7318080, -13520677, -9553532
    .word 1069825879, -468557295, -865693166, -611687371
    .word 8681621, 9129756, 15048923, 6694452
    .word 555861217, 584554115, 963542713, 428628045
    .word 4267741, -6296881, -16593946, -7732022
    .word 273252162, -403172626, -1062466447, -495060906
    .word -12957524, -7765334, -986786, -2968101
    .word -829635970, -497193785, -63181296, -190039652
    .word -2624052, -14214811, 9635130, 8355241
    .word -168011105, -910136729, 616911875, 534963969
    .word -7866107, 13967632, -5778674, -5263253
    .word -503646014, 894310512, -369993203, -336992161
    .word 9158810, -7606765, -16049813, -14791600
    .word 586414366, -487041032, -1027627051, -947067002
    .word -14776120, -2602269, -8673660, 2671152
    .word -946075859, -166616397, -555351495, 171026793
    .word 13165294, -10558110, -12057222, -15064201
    .word 842938933, -676007842, -771992016, -964520923
    .word 9270969, -15162625, -16495925, -3235951
    .word 593595610, -970822751, -1056190422, -207189379
    .word -15775612, -4906982, -9083316, -12067467
    .word -1010070687, -314181071, -581580685, -772647976
    .word 8631472, -3773402, 4239210, 12503928
    .word 552650309, -241600944, 271425397, 800593419
    .word 3234686, 3936587, 13690650, -5233802
    .word 207108384, 252049248, 876576088, -335106491
    .word -1031799, 8863877, 10135925, -10569337
    .word -66063359, 567530586, 648976453, -676726677
    .word 12655854, -1086346, 14589088, 2104149
    .word 810320838, -69555859, 934100695, 134723092
    .word -4239008, 15635344, 13339136, -15384581
    .word -271412464, 1001089698, 854069576, -985034007
    .word 10513692, -8457139, 15208278, 4820591
    .word 673163875, -541488229, 973745792, 308649684
    .word 1144992, -8200886, 13153489, 4370719
    .word 73310808, -525081027, 842183090, 279845571
    .word -4989691, -13185689, -3866846, 9038787
    .word -319476710, -844244771, -247583916, 578729611
    .word -3652673, -3315345, 15521607, -14289080
    .word -233870985, -212272766, 993807419, -914891977
    .word 15983524, -6254436, -7253395, 1263253
    .word 1023382742, -400454985, -464415686, 80882746
    .word -15520997, 3957101, 1522280, -4738547
    .word -993768362, 253362705, 97467560, -303396624
    .word -349766, 6208601, -13398160, -9123941
    .word -22394591, 397520291, -857848727, -584181796
.Lwntt_f1_128:
    .word 1, 8716133, 5101026, -1092100
    .word 64, 558070929, 326605195, -69924273
    .word -8080118, 11916615, -3439320, -2032609
    .word -517348572, 762989321, -220210558, -130142575
    .word -7423851, -7010836, -5490948, 7109484
    .word -475329533, -448885275, -351570869, 455201445
    .word 652440, -3171927, -3341676, -3903332
    .word 41774007, -203090091, -213958671, -249920018
    .word 6718443, 13485224, 16708888, -13520677
    .word 430164125, 863423204, 1069825879, -865693166
    .word 8681621, 15048923, 4267741, -16593946
    .word 555861217, 963542713, 273252162, -1062466447
    .word -12957524, -986786, -2624052, 9635130
    .word -829635970, -63181296, -168011105, 616911875
    .word -7866107, -5778674, 9158810, -16049813
    .word -503646014, -369993203, 586414366, -1027627051
    .word -14776120, -8673660, 13165294, -12057222
    .word -946075859, -555351495, 842938933, -771992016
    .word 9270969, -16495925, -15775612, -9083316
    .word 593595610, -1056190422, -1010070687, -581580685
    .word 8631472, 4239210, 3234686, 13690650
    .word 552650309, 271425397, 207108384, 876576088
    .word -1031799, 10135925, 12655854, 14589088
    .word -66063359, 648976453, 810320838, 934100695
    .word -4239008, 13339136, 10513692, 15208278
    .word -271412464, 854069576, 673163875, 973745792
    .word 1144992, 13153489, -4989691, -3866846
    .word 73310808, 842183090, -319476710, -247583916
    .word -3652673, 15521607, 15983524, -7253395
    .word -233870985, 993807419, 1023382742, -464415686
    .word -15520997, 1522280, -349766, -13398160
    .word -993768362, 97467560, -22394591, -857848727
.Lwntt_f1_64:
    .word 1, 5101026, -8080118, -3439320
    .word 64, 326605195, -517348572, -220210558
    .word -7423851, -5490948, 652440, -3341676
    .word -475329533, -351570869, 41774007, -213958671
    .word 6718443, 16708888, 8681621, 4267741
    .word 430164125, 1069825879, 555861217, 273252162
    .word -12957524, -2624052, -7866107, 9158810
    .word -829635970, -168011105, -503646014, 586414366
    .word -14776120, 13165294, 9270969, -15775612
    .word -946075859, 842938933, 593595610, -1010070687
    .word 8631472, 3234686, -1031799, 12655854
    .word 552650309, 207108384, -66063359, 810320838
    .word -4239008, 10513692, 1144992, -4989691
    .word -271412464, 673163875, 73310808, -319476710
    .word -3652673, 15983524, -15520997, -349766
    .word -233870985, 1023382742, -993768362, -22394591
.Lwntt_f1_32:
    .word 1, -8080118, -7423851, 652440
    .word 64, -517348572, -475329533, 41774007
    .word 6718443, 8681621, -12957524, -7866107
    .word 430164125, 555861217, -829635970, -503646014
    .word -14776120, 9270969, 8631472, -1031799
    .word -946075859, 593595610, 552650309, -66063359
    .word -4239008, 1144992, -3652673, -15520997
    .word -271412464, 73310808, -233870985, -993768362
.Lwntt_i1_256:
    .word 1, 9123941, 13398160, -6208601
    .word 64, 584181796, 857848727, -397520291
    .word 349766, 4738547, -1522280, -3957101
    .word 22394591, 303396624, -97467560, -253362705
    .word 15520997, -1263253, 7253395, 6254436
    .word 993768362, -80882746, 464415686, 400454985
    .word -15983524, 14289080, -15521607, 3315345
    .word -1023382742, 914891977, -993807419, 212272766
    .word 3652673, -9038787, 3866846, 13185689
    .word 233870985, -578729611, 247583916, 844244771
    .word 4989691, -4370719, -13153489, 8200886
    .word 319476710, -279845571, -842183090, 525081027
    .word -1144992, -4820591, -15208278, 8457139
    .word -73310808, -308649684, -973745792, 541488229
    .word -10513692, 15384581, -13339136, -15635344
    .word -673163875, 985034007, -854069576, -1001089698
    .word 4239008, -2104149, -14589088, 1086346
    .word 271412464, -134723092, -934100695, 69555859
    .word -12655854, 10569337, -10135925, -8863877
    .word -810320838, 676726677, -648976453, -567530586
    .word 1031799, 5233802, -13690650, -3936587
    .word 66063359, 335106491, -876576088, -252049248
    .word -3234686, -12503928, -4239210, 3773402
    .word -207108384, -800593419, -271425397, 241600944
    .word -8631472, 12067467, 9083316, 4906982
    .word -552650309, 772647976, 581580685, 314181071
    .word 15775612, 3235951, 16495925, 15162625
    .word 1010070687, 207189379, 1056190422, 970822751
    .word -9270969, 15064201, 12057222, 10558110
    .word -593595610, 964520923, 771992016, 676007842
    .word -13165294, -2671152, 8673660, 2602269
    .word -842938933, -171026793, 555351495, 166616397
    .word 14776120, 14791600, 16049813, 7606765
    .word 946075859, 947067002, 1027627051, 487041032
    .word -9158810, 5263253, 5778674, -13967632
    .word -586414366, 336992161, 369993203, -894310512
    .word 7866107, -8355241, -9635130, 14214811
    .word 503646014, -534963969, -616911875, 910136729
    .word 2624052, 2968101, 986786, 7765334
    .word 168011105, 190039652, 63181296, 497193785
    .word 12957524, 7732022, 16593946, 6296881
    .word 829635970, 495060906, 1062466447, 403172626
    .word -4267741, -6694452, -15048923, -9129756
    .word -273252162, -428628045, -963542713, -584554115
    .word -8681621, 9553532, 13520677, 7318080
    .word -555861217, 611687371, 865693166, 468557295
    .word -16708888, 1429693, -13485224, 3066725
    .word -1069825879, 91539459, -863423204, 196354286
    .word -6718443, 8695665, 3903332, -9705807
    .word -430164125, 556760417, 249920018, -621437136
    .word 3341676, -1571667, 3171927, -373307
    .word 213958671, -100629679, 203090091, -23901859
    .word -652440, 6509908, -7109484, 1501459
    .word -41774007, 416812181, -455201445, 96134446
    .word 5490948, 7916489, 7010836, -11530232
    .word 351570869, 506871840, 448885275, -738250241
    .word 7423851, 15983739, 2032609, 11677665
    .word 475329533, 1023396508, 130142575, 747689985
    .word 3439320, 4466823, -11916615, 4243924
    .word 220210558, 285998855, -762989321, 271727222
    .word 8080118, 11555061, 1092100, -3751145
    .word 517348572, 739839976, 69924273, -240175887
    .word -5101026, -14222774, -8716133, -1467624
    .word -326605195, -910646579, -558070929, -93968081
.Lwntt_i1_128:
    .word 1, 13398160, 349766, -1522280
    .word 64, 857848727, 22394591, -97467560
    .word 15520997, 7253395, -15983524, -15521607
    .word 993768362, 464415686, -1023382742, -993807419
    .word 3652673, 3866846, 4989691, -13153489
    .word 233870985, 247583916, 319476710, -842183090
    .word -1144992, -15208278, -10513692, -13339136
    .word -73310808, -973745792, -673163875, -854069576
    .word 4239008, -14589088, -12655854, -10135925
    .word 271412464, -934100695, -810320838, -648976453
    .word 1031799, -13690650, -3234686, -4239210
    .word 66063359, -876576088, -207108384, -271425397
    .word -8631472, 9083316, 15775612, 16495925
    .word -552650309, 581580685, 1010070687, 1056190422
    .word -9270969, 12057222, -13165294, 8673660
    .word -593595610, 771992016, -842938933, 555351495
    .word 14776120, 16049813, -9158810, 5778674
    .word 946075859, 1027627051, -586414366, 369993203
    .word 7866107, -9635130, 2624052, 986786
    .word 503646014, -616911875, 168011105, 63181296
    .word 12957524, 16593946, -4267741, -15048923
    .word 829635970, 1062466447, -273252162, -963542713
    .word -8681621, 13520677, -16708888, -13485224
    .word -555861217, 865693166, -1069825879, -863423204
    .word -6718443, 3903332, 3341676, 3171927
    .word -430164125, 249920018, 213958671, 203090091
    .word -652440, -7109484, 5490948, 7010836
    .word -41774007, -455201445, 351570869, 448885275
    .word 7423851, 2032609, 3439320, -11916615
    .word 475329533, 130142575, 220210558, -762989321
    .word 8080118, 1092100, -5101026, -8716133
    .word 517348572, 69924273, -326605195, -558070929
.Lwntt_i1_64:
    .word 1, 349766, 15520997, -15983524
    .word 64, 22394591, 993768362, -1023382742
    .word 3652673, 4989691, -1144992, -10513692
    .word 233870985, 319476710, -73310808, -673163875
    .word 4239008, -12655854, 1031799, -3234686
    .word 271412464, -810320838, 66063359, -207108384
    .word -8631472, 15775612, -9270969, -13165294
    .word -552650309, 1010070687, -593595610, -842938933
    .word 14776120, -9158810, 7866107, 2624052
    .word 946075859, -586414366, 503646014, 168011105
    .word 12957524, -4267741, -8681621, -16708888
    .word 829635970, -273252162, -555861217, -1069825879
    .word -6718443, 3341676, -652440, 5490948
    .word -430164125, 213958671, -41774007, 351570869
    .word 7423851, 3439320, 8080118, -5101026
    .word 475329533, 220210558, 517348572, -326605195
.Lwntt_i1_32:
    .word 1, 15520997, 3652673, -1144992
    .word 64, 993768362, 233870985, -73310808
    .word 4239008, 1031799, -8631472, -9270969
    .word 271412464, 66063359, -552650309, -593595610
    .word 14776120, 7866107, 12957524, -8681621
    .word 946075859, 503646014, 829635970, -555861217
    .word -6718443, -652440, 7423851, 8080118
    .word -430164125, -41774007, 475329533, 517348572
.Lwntt_bottom1:
    .word 1, -7423851, 6718443, -12957524
    .word 64, -475329533, 430164125, -829635970
    .word -14776120, 8631472, -4239008, -3652673
    .word -946075859, 552650309, -271412464, -233870985
    .word 1, 6718443, -14776120, -4239008
    .word 64, 430164125, -946075859, -271412464
    .word 1, -14776120, 1, -14776120
    .word 64, -946075859, 64, -946075859
    .word 1, 3652673, 4239008, -8631472
    .word 64, 233870985, 271412464, -552650309
    .word 14776120, 12957524, -6718443, 7423851
    .word 946075859, 829635970, -430164125, 475329533
    .word 1, 4239008, 14776120, -6718443
    .word 64, 271412464, 946075859, -430164125
    .word 1, 14776120, 1, 14776120
    .word 64, 946075859, 64, 946075859
.Lwntt_constants2:
    .word 33550337, 33550337, 33550337, 33550337
    .word 4278194177, 4278194177, 4278194177, 4278194177
    .word -16773121, -16773121, -16773121, -16773121
    .word -1073610768, -1073610768, -1073610768, -1073610768
    .word 64, 64, 64, 64
    .word 33554431, 33554431, 33554431, 33554431
    .word 4095, 4095, 4095, 4095
.Lwntt_f2_256:
    .word 1, 14921815, -6244019, 7702823
    .word 64, 955112722, -399665991, 493040843
    .word 255445, 15695768, 13137862, -12543141
    .word 16350475, 1004651760, 840925795, -802859005
    .word -3257440, 5983912, -5501183, 8081092
    .word -208501606, 383017112, -352118685, 517253014
    .word -14852863, 7047120, 6173810, -10588996
    .word -950699256, 451070729, 395172067, -677778460
    .word -16179053, 8236665, 1754428, -10813606
    .word -1035585775, 527210901, 112297097, -692155255
    .word 6519423, 6156981, -5541186, -15238786
    .word 417293999, 394094880, -354679189, -975401342
    .word 15930566, -2686341, -13090077, 6160655
    .word 1019680666, -171946808, -837867182, 394330044
    .word -4043534, -7334084, -382160, -3590847
    .word -258817762, -469438667, -24461225, -229842258
    .word 13682589, -4269300, 10619470, 2301665
    .word 875792578, -273268550, 679729034, 147324540
    .word 9039793, 15916022, 11566352, 12710337
    .word 578617367, 1018749737, 740336879, 813560855
    .word 878186, 4851793, -10090928, -8277873
    .word 56210764, 310552652, -645898218, -529848535
    .word 10669588, -16736232, -4711250, 2271277
    .word 682936978, -1071249584, -301556802, 145379470
    .word -2269872, -1540678, -14668060, 375524
    .word -145289539, -98615427, -938870420, 24036469
    .word -10529006, -13038700, -14500877, 5314697
    .word -673938632, -834578652, -928169402, 340182124
    .word 14378272, 5433838, 15531894, -1611540
    .word 920321725, 347808079, 994162544, -103151149
    .word 1648639, 2205546, 16010558, 2799690
    .word 105525774, 141172173, 1024800779, 179202030
    .word 12759331, -15111271, -2642327, 7828558
    .word 816696854, -967239386, -169129569, 501088865
    .word -7281244, 1852603, -3540749, -1838575
    .word -466056494, 118581064, -226635595, -117683162
    .word 6209026, 10669950, -16643459, 16376788
    .word 397426166, 682960149, -1065311387, 1048242360
    .word 6015232, -10449793, 10320385, 10640467
    .word 385021836, -668868381, 660585258, 681073006
    .word -10946023, -15460491, 5915876, 7091097
    .word -700630977, -989592194, 378662276, 453885600
    .word 11790682, 5695786, 6665666, 2578535
    .word 754695751, 364574797, 426654693, 165046382
    .word -10089674, 16140428, -2101717, 13657091
    .word -645817952, 1033113474, -134526306, 874160507
    .word 13663747, -9283470, -606391, 4468561
    .word 874586543, -594214598, -38813761, 286022810
    .word -6356706, -11074316, 2356934, -11551106
    .word -406878840, -708842732, 150862187, -739361016
    .word 13996293, -14885791, 6208165, 12766306
    .word 895872085, -952806905, 397371055, 817143309
    .word -8597020, -6337426, -12620891, -3720230
    .word -550276436, -405644769, -807835613, -238123781
    .word 5084772, 7076354, 9031846, -856825
    .word 325465128, 452941933, 578108697, -54843493
    .word 11836922, -5809356, -16123009, 10736463
    .word 757655473, -371844164, -1031998522, 687217500
    .word -8031498, -5987573, -3314896, 3492970
    .word -514078610, -383251444, -212179238, 223577365
    .word -2899060, -2821829, 3346823, -9490865
    .word -185562486, -180619099, 214222816, -607489498
    .word 6206901, 6881540, -486199, -13107968
    .word 397290149, 440472315, -31120534, -839012345
.Lwntt_f2_128:
    .word 1, -6244019, 255445, 13137862
    .word 64, -399665991, 16350475, 840925795
    .word -3257440, -5501183, -14852863, 6173810
    .word -208501606, -352118685, -950699256, 395172067
    .word -16179053, 1754428, 6519423, -5541186
    .word -1035585775, 112297097, 417293999, -354679189
    .word 15930566, -13090077, -4043534, -382160
    .word 1019680666, -837867182, -258817762, -24461225
    .word 13682589, 10619470, 9039793, 11566352
    .word 875792578, 679729034, 578617367, 740336879
    .word 878186, -10090928, 10669588, -4711250
    .word 56210764, -645898218, 682936978, -301556802
    .word -2269872, -14668060, -10529006, -14500877
    .word -145289539, -938870420, -673938632, -928169402
    .word 14378272, 15531894, 1648639, 16010558
    .word 920321725, 994162544, 105525774, 1024800779
    .word 12759331, -2642327, -7281244, -3540749
    .word 816696854, -169129569, -466056494, -226635595
    .word 6209026, -16643459, 6015232, 10320385
    .word 397426166, -1065311387, 385021836, 660585258
    .word -10946023, 5915876, 11790682, 6665666
    .word -700630977, 378662276, 754695751, 426654693
    .word -10089674, -2101717, 13663747, -606391
    .word -645817952, -134526306, 874586543, -38813761
    .word -6356706, 2356934, 13996293, 6208165
    .word -406878840, 150862187, 895872085, 397371055
    .word -8597020, -12620891, 5084772, 9031846
    .word -550276436, -807835613, 325465128, 578108697
    .word 11836922, -16123009, -8031498, -3314896
    .word 757655473, -1031998522, -514078610, -212179238
    .word -2899060, 3346823, 6206901, -486199
    .word -185562486, 214222816, 397290149, -31120534
.Lwntt_f2_64:
    .word 1, 255445, -3257440, -14852863
    .word 64, 16350475, -208501606, -950699256
    .word -16179053, 6519423, 15930566, -4043534
    .word -1035585775, 417293999, 1019680666, -258817762
    .word 13682589, 9039793, 878186, 10669588
    .word 875792578, 578617367, 56210764, 682936978
    .word -2269872, -10529006, 14378272, 1648639
    .word -145289539, -673938632, 920321725, 105525774
    .word 12759331, -7281244, 6209026, 6015232
    .word 816696854, -466056494, 397426166, 385021836
    .word -10946023, 11790682, -10089674, 13663747
    .word -700630977, 754695751, -645817952, 874586543
    .word -6356706, 13996293, -8597020, 5084772
    .word -406878840, 895872085, -550276436, 325465128
    .word 11836922, -8031498, -2899060, 6206901
    .word 757655473, -514078610, -185562486, 397290149
.Lwntt_f2_32:
    .word 1, -3257440, -16179053, 15930566
    .word 64, -208501606, -1035585775, 1019680666
    .word 13682589, 878186, -2269872, 14378272
    .word 875792578, 56210764, -145289539, 920321725
    .word 12759331, 6209026, -10946023, -10089674
    .word 816696854, 397426166, -700630977, -645817952
    .word -6356706, -8597020, 11836922, -2899060
    .word -406878840, -550276436, 757655473, -185562486
.Lwntt_i2_256:
    .word 1, 13107968, 486199, -6881540
    .word 64, 839012345, 31120534, -440472315
    .word -6206901, 9490865, -3346823, 2821829
    .word -397290149, 607489498, -214222816, 180619099
    .word 2899060, -3492970, 3314896, 5987573
    .word 185562486, -223577365, 212179238, 383251444
    .word 8031498, -10736463, 16123009, 5809356
    .word 514078610, -687217500, 1031998522, 371844164
    .word -11836922, 856825, -9031846, -7076354
    .word -757655473, 54843493, -578108697, -452941933
    .word -5084772, 3720230, 12620891, 6337426
    .word -325465128, 238123781, 807835613, 405644769
    .word 8597020, -12766306, -6208165, 14885791
    .word 550276436, -817143309, -397371055, 952806905
    .word -13996293, 11551106, -2356934, 11074316
    .word -895872085, 739361016, -150862187, 708842732
    .word 6356706, -4468561, 606391, 9283470
    .word 406878840, -286022810, 38813761, 594214598
    .word -13663747, -13657091, 2101717, -16140428
    .word -874586543, -874160507, 134526306, -1033113474
    .word 10089674, -2578535, -6665666, -5695786
    .word 645817952, -165046382, -426654693, -364574797
    .word -11790682, -7091097, -5915876, 15460491
    .word -754695751, -453885600, -378662276, 989592194
    .word 10946023, -10640467, -10320385, 10449793
    .word 700630977, -681073006, -660585258, 668868381
    .word -6015232, -16376788, 16643459, -10669950
    .word -385021836, -1048242360, 1065311387, -682960149
    .word -6209026, 1838575, 3540749, -1852603
    .word -397426166, 117683162, 226635595, -118581064
    .word 7281244, -7828558, 2642327, 15111271
    .word 466056494, -501088865, 169129569, 967239386
    .word -12759331, -2799690, -16010558, -2205546
    .word -816696854, -179202030, -1024800779, -141172173
    .word -1648639, 1611540, -15531894, -5433838
    .word -105525774, 103151149, -994162544, -347808079
    .word -14378272, -5314697, 14500877, 13038700
    .word -920321725, -340182124, 928169402, 834578652
    .word 10529006, -375524, 14668060, 1540678
    .word 673938632, -24036469, 938870420, 98615427
    .word 2269872, -2271277, 4711250, 16736232
    .word 145289539, -145379470, 301556802, 1071249584
    .word -10669588, 8277873, 10090928, -4851793
    .word -682936978, 529848535, 645898218, -310552652
    .word -878186, -12710337, -11566352, -15916022
    .word -56210764, -813560855, -740336879, -1018749737
    .word -9039793, -2301665, -10619470, 4269300
    .word -578617367, -147324540, -679729034, 273268550
    .word -13682589, 3590847, 382160, 7334084
    .word -875792578, 229842258, 24461225, 469438667
    .word 4043534, -6160655, 13090077, 2686341
    .word 258817762, -394330044, 837867182, 171946808
    .word -15930566, 15238786, 5541186, -6156981
    .word -1019680666, 975401342, 354679189, -394094880
    .word -6519423, 10813606, -1754428, -8236665
    .word -417293999, 692155255, -112297097, -527210901
    .word 16179053, 10588996, -6173810, -7047120
    .word 1035585775, 677778460, -395172067, -451070729
    .word 14852863, -8081092, 5501183, -5983912
    .word 950699256, -517253014, 352118685, -383017112
    .word 3257440, 12543141, -13137862, -15695768
    .word 208501606, 802859005, -840925795, -1004651760
    .word -255445, -7702823, 6244019, -14921815
    .word -16350475, -493040843, 399665991, -955112722
.Lwntt_i2_128:
    .word 1, 486199, -6206901, -3346823
    .word 64, 31120534, -397290149, -214222816
    .word 2899060, 3314896, 8031498, 16123009
    .word 185562486, 212179238, 514078610, 1031998522
    .word -11836922, -9031846, -5084772, 12620891
    .word -757655473, -578108697, -325465128, 807835613
    .word 8597020, -6208165, -13996293, -2356934
    .word 550276436, -397371055, -895872085, -150862187
    .word 6356706, 606391, -13663747, 2101717
    .word 406878840, 38813761, -874586543, 134526306
    .word 10089674, -6665666, -11790682, -5915876
    .word 645817952, -426654693, -754695751, -378662276
    .word 10946023, -10320385, -6015232, 16643459
    .word 700630977, -660585258, -385021836, 1065311387
    .word -6209026, 3540749, 7281244, 2642327
    .word -397426166, 226635595, 466056494, 169129569
    .word -12759331, -16010558, -1648639, -15531894
    .word -816696854, -1024800779, -105525774, -994162544
    .word -14378272, 14500877, 10529006, 14668060
    .word -920321725, 928169402, 673938632, 938870420
    .word 2269872, 4711250, -10669588, 10090928
    .word 145289539, 301556802, -682936978, 645898218
    .word -878186, -11566352, -9039793, -10619470
    .word -56210764, -740336879, -578617367, -679729034
    .word -13682589, 382160, 4043534, 13090077
    .word -875792578, 24461225, 258817762, 837867182
    .word -15930566, 5541186, -6519423, -1754428
    .word -1019680666, 354679189, -417293999, -112297097
    .word 16179053, -6173810, 14852863, 5501183
    .word 1035585775, -395172067, 950699256, 352118685
    .word 3257440, -13137862, -255445, 6244019
    .word 208501606, -840925795, -16350475, 399665991
.Lwntt_i2_64:
    .word 1, -6206901, 2899060, 8031498
    .word 64, -397290149, 185562486, 514078610
    .word -11836922, -5084772, 8597020, -13996293
    .word -757655473, -325465128, 550276436, -895872085
    .word 6356706, -13663747, 10089674, -11790682
    .word 406878840, -874586543, 645817952, -754695751
    .word 10946023, -6015232, -6209026, 7281244
    .word 700630977, -385021836, -397426166, 466056494
    .word -12759331, -1648639, -14378272, 10529006
    .word -816696854, -105525774, -920321725, 673938632
    .word 2269872, -10669588, -878186, -9039793
    .word 145289539, -682936978, -56210764, -578617367
    .word -13682589, 4043534, -15930566, -6519423
    .word -875792578, 258817762, -1019680666, -417293999
    .word 16179053, 14852863, 3257440, -255445
    .word 1035585775, 950699256, 208501606, -16350475
.Lwntt_i2_32:
    .word 1, 2899060, -11836922, 8597020
    .word 64, 185562486, -757655473, 550276436
    .word 6356706, 10089674, 10946023, -6209026
    .word 406878840, 645817952, 700630977, -397426166
    .word -12759331, -14378272, 2269872, -878186
    .word -816696854, -920321725, 145289539, -56210764
    .word -13682589, -15930566, 16179053, 3257440
    .word -875792578, -1019680666, 1035585775, 208501606
.Lwntt_bottom2:
    .word 1, -16179053, 13682589, -2269872
    .word 64, -1035585775, 875792578, -145289539
    .word 12759331, -10946023, -6356706, 11836922
    .word 816696854, -700630977, -406878840, 757655473
    .word 1, 13682589, 12759331, -6356706
    .word 64, 875792578, 816696854, -406878840
    .word 1, 12759331, 1, 12759331
    .word 64, 816696854, 64, 816696854
    .word 1, -11836922, 6356706, 10946023
    .word 64, -757655473, 406878840, 700630977
    .word -12759331, 2269872, -13682589, 16179053
    .word -816696854, 145289539, -875792578, 1035585775
    .word 1, 6356706, -12759331, -13682589
    .word 64, 406878840, -816696854, -875792578
    .word 1, -12759331, 1, -12759331
    .word 64, -816696854, 64, -816696854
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
