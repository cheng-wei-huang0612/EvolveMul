// @id: mull_1024bits__22
// @tags: ntt, radix256, single-prime, hybrid, comba, interleaved
// @parent: mull_1024bits__21
// @note: Compute one low 256-bit diagonal with a 64-point NTT, then accumulate the other Comba terms. Schedule the independent transform and residual columns together.
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10

// The exact subproduct has coefficient bound 2080800 and degree at most 62.
// An unsigned widening multiply by 65528 on the right absorbs the inverse normalization.
// Substitute its normalized limbs for the corresponding square of the 64-bit multiplication grid.
// At most 16 remaining products plus one full limb fit in the three-limb accumulator.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #2048
    add x3, sp, #0
    add x8, sp, #1024

    // Transform and reconstruct modulo 8380417.
    adr x4, .Lmul1024_ntt_p0_forward
    adr x5, .Lmul1024_ntt_p0_forward_small
    adr x6, .Lmul1024_ntt_p0_inverse
    adr x7, .Lmul1024_ntt_p0_inverse_small
    ldr q28, [x5, #64]
    ldr q29, [x5, #80]
    ldr q30, [x5, #96]
    ldr q31, [x5, #112]

    // Forward high layers, x1, column 0.
slothy_zone0_begin:
    // Alternate independent transform and residual instructions.
    ldr s<bytes_1>, [x1, #0]
    mov x9, #0
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    mov x10, #0
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    mov x<carry_high_1>, #0
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #0]
    ldr x<left_2>, [x1, #0]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    ldr x<right_3>, [x2, #32]
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mul x<lo_4>, x<left_2>, x<right_3>
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    umulh x<hi_5>, x<left_2>, x<right_3>
    ldr s<bytes_8>, [x1, #4]
    adds x9, x9, x<lo_4>
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    adcs x10, x10, x<hi_5>
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #32]
    ldr x<left_6>, [x1, #32]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    ldr x<right_7>, [x2, #0]
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mul x<lo_8>, x<left_6>, x<right_7>
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    umulh x<hi_9>, x<left_6>, x<right_7>
    ldr s<bytes_15>, [x1, #8]
    adds x9, x9, x<lo_8>
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    adcs x10, x10, x<hi_9>
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #64]
    str x9, [x3, #800]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    mov x9, x10
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mov x10, x<carry_high_1>
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    mov x<carry_high_10>, #0
    ldr s<bytes_22>, [x1, #12]
    ldr x<left_11>, [x1, #0]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    ldr x<right_12>, [x2, #40]
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    mul x<lo_13>, x<left_11>, x<right_12>
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #96]
    umulh x<hi_14>, x<left_11>, x<right_12>
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    adds x9, x9, x<lo_13>
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    adcs x10, x10, x<hi_14>
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    adc x<carry_high_10>, x<carry_high_10>, xzr
    ldr s<bytes_29>, [x1, #16]
    ldr x<left_15>, [x1, #8]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    ldr x<right_16>, [x2, #32]
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    mul x<lo_17>, x<left_15>, x<right_16>
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #128]
    umulh x<hi_18>, x<left_15>, x<right_16>
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    adds x9, x9, x<lo_17>
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    adcs x10, x10, x<hi_18>
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    adc x<carry_high_10>, x<carry_high_10>, xzr
    ldr s<bytes_36>, [x1, #20]
    ldr x<left_19>, [x1, #32]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    ldr x<right_20>, [x2, #8]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    mul x<lo_21>, x<left_19>, x<right_20>
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #160]
    umulh x<hi_22>, x<left_19>, x<right_20>
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    adds x9, x9, x<lo_21>
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    adcs x10, x10, x<hi_22>
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    adc x<carry_high_10>, x<carry_high_10>, xzr
    ldr s<bytes_43>, [x1, #24]
    ldr x<left_23>, [x1, #40]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    ldr x<right_24>, [x2, #0]
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    mul x<lo_25>, x<left_23>, x<right_24>
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #192]
    umulh x<hi_26>, x<left_23>, x<right_24>
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    adds x9, x9, x<lo_25>
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    adcs x10, x10, x<hi_26>
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    adc x<carry_high_10>, x<carry_high_10>, xzr
    ldr s<bytes_50>, [x1, #28]
    str x9, [x3, #808]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    mov x9, x10
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    mov x10, x<carry_high_10>
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #224]
    mov x<carry_high_27>, #0
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    ldr x<left_28>, [x1, #0]
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    ldr x<right_29>, [x2, #48]
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    mul x<lo_30>, x<left_28>, x<right_29>
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #256]
    umulh x<hi_31>, x<left_28>, x<right_29>
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    adds x9, x9, x<lo_30>
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    adcs x10, x10, x<hi_31>
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    adc x<carry_high_27>, x<carry_high_27>, xzr
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    ldr x<left_32>, [x1, #8]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    ldr x<right_33>, [x2, #40]
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul x<lo_34>, x<left_32>, x<right_33>
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    umulh x<hi_35>, x<left_32>, x<right_33>
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    adds x9, x9, x<lo_34>
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    adcs x10, x10, x<hi_35>
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    adc x<carry_high_27>, x<carry_high_27>, xzr
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #288]
    ldr x<left_36>, [x1, #16]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    ldr x<right_37>, [x2, #32]
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul x<lo_38>, x<left_36>, x<right_37>
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    umulh x<hi_39>, x<left_36>, x<right_37>
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    adds x9, x9, x<lo_38>
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    adcs x10, x10, x<hi_39>
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    adc x<carry_high_27>, x<carry_high_27>, xzr
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    ldr x<left_40>, [x1, #32]
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    ldr x<right_41>, [x2, #16]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mul x<lo_42>, x<left_40>, x<right_41>
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    umulh x<hi_43>, x<left_40>, x<right_41>
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #320]
    adds x9, x9, x<lo_42>
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    adcs x10, x10, x<hi_43>
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    adc x<carry_high_27>, x<carry_high_27>, xzr
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    ldr x<left_44>, [x1, #40]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    ldr x<right_45>, [x2, #8]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    mul x<lo_46>, x<left_44>, x<right_45>
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    umulh x<hi_47>, x<left_44>, x<right_45>
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    adds x9, x9, x<lo_46>
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    adcs x10, x10, x<hi_47>
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    adc x<carry_high_27>, x<carry_high_27>, xzr
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldr x<left_48>, [x1, #48]
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #352]
    ldr x<right_49>, [x2, #0]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul x<lo_50>, x<left_48>, x<right_49>
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    umulh x<hi_51>, x<left_48>, x<right_49>
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    adds x9, x9, x<lo_50>
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    adcs x10, x10, x<hi_51>
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    adc x<carry_high_27>, x<carry_high_27>, xzr
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    str x9, [x3, #816]
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mov x9, x10
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    mov x10, x<carry_high_27>
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mov x<carry_high_52>, #0
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldr x<left_53>, [x1, #0]
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #384]
    ldr x<right_54>, [x2, #56]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    mul x<lo_55>, x<left_53>, x<right_54>
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    umulh x<hi_56>, x<left_53>, x<right_54>
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    adds x9, x9, x<lo_55>
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    adcs x10, x10, x<hi_56>
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    ldr x<left_57>, [x1, #8]
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    ldr x<right_58>, [x2, #48]
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    mul x<lo_59>, x<left_57>, x<right_58>
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    umulh x<hi_60>, x<left_57>, x<right_58>
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    adds x9, x9, x<lo_59>
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    adcs x10, x10, x<hi_60>
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    ldr x<left_61>, [x1, #16]
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    ldr x<right_62>, [x2, #40]
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    mul x<lo_63>, x<left_61>, x<right_62>
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    umulh x<hi_64>, x<left_61>, x<right_62>
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    adds x9, x9, x<lo_63>
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    adcs x10, x10, x<hi_64>
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldr x<left_65>, [x1, #24]
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #416]
    ldr x<right_66>, [x2, #32]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    mul x<lo_67>, x<left_65>, x<right_66>
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    umulh x<hi_68>, x<left_65>, x<right_66>
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    adds x9, x9, x<lo_67>
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    adcs x10, x10, x<hi_68>
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    ldr x<left_69>, [x1, #32]
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    ldr x<right_70>, [x2, #24]
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    mul x<lo_71>, x<left_69>, x<right_70>
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    umulh x<hi_72>, x<left_69>, x<right_70>
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    adds x9, x9, x<lo_71>
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    adcs x10, x10, x<hi_72>
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    ldr x<left_73>, [x1, #40]
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    ldr x<right_74>, [x2, #16]
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    mul x<lo_75>, x<left_73>, x<right_74>
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    umulh x<hi_76>, x<left_73>, x<right_74>
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    adds x9, x9, x<lo_75>
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    adcs x10, x10, x<hi_76>
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldr x<left_77>, [x1, #48]
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #0]
    ldr x<right_78>, [x2, #8]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    mul x<lo_79>, x<left_77>, x<right_78>
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    umulh x<hi_80>, x<left_77>, x<right_78>
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    adds x9, x9, x<lo_79>
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    adcs x10, x10, x<hi_80>
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    ldr x<left_81>, [x1, #56]
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    ldr x<right_82>, [x2, #0]
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    mul x<lo_83>, x<left_81>, x<right_82>
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    umulh x<hi_84>, x<left_81>, x<right_82>
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    adds x9, x9, x<lo_83>
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    adcs x10, x10, x<hi_84>
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    adc x<carry_high_52>, x<carry_high_52>, xzr
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    str x9, [x3, #824]
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mov x9, x10
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    mov x10, x<carry_high_52>
    add v<add_147>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_148>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_134>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_107>.4s, v<add_125>.4s
    sub v<sub_152>.4s, v<add_107>.4s, v<add_125>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_134>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_109>.4s, v<mul_127>.4s
    sub v<sub_156>.4s, v<mul_109>.4s, v<mul_127>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_134>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<add_111>.4s, v<add_129>.4s
    sub v<sub_160>.4s, v<add_111>.4s, v<add_129>.4s
    mul v<mul_161>.4s, v<sub_160>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_162>.4s, v<sub_160>.4s, v<load_hi_134>.4s
    mls v<mul_161>.4s, v<sqrdmulh_162>.4s, v28.4s
    add v<add_163>.4s, v<mul_113>.4s, v<mul_131>.4s
    sub v<sub_164>.4s, v<mul_113>.4s, v<mul_131>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<load_hi_134>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    str q<add_135>, [x3, #0]
    str q<mul_137>, [x3, #16]
    str q<add_139>, [x3, #32]
    str q<mul_141>, [x3, #48]
    str q<add_143>, [x3, #64]
    str q<mul_145>, [x3, #80]
    str q<add_147>, [x3, #96]
    str q<mul_149>, [x3, #112]
    str q<add_151>, [x3, #128]
    str q<mul_153>, [x3, #144]
    str q<add_155>, [x3, #160]
    str q<mul_157>, [x3, #176]
    str q<add_159>, [x3, #192]
    str q<mul_161>, [x3, #208]
    str q<add_163>, [x3, #224]
    str q<mul_165>, [x3, #240]
slothy_zone0_end:

    // Forward high layers, x2, column 0.
slothy_zone1_begin:
    // Alternate independent transform and residual instructions.
    dup v<input_scale_1>.8h, v30.h[0]
    mov x<carry_high_1>, #0
    ldr s<bytes_2>, [x2, #0]
    ldr x<left_2>, [x1, #0]
    uxtl v<halfwords_3>.8h, v<bytes_2>.8b
    ldr x<right_3>, [x2, #64]
    umull v<digits_4>.4s, v<halfwords_3>.4h, v<input_scale_1>.4h
    mul x<lo_4>, x<left_2>, x<right_3>
    ldp q<load_lo_5>, q<load_hi_6>, [x4, #0]
    umulh x<hi_5>, x<left_2>, x<right_3>
    mul v<mul_7>.4s, v<digits_4>.4s, v<load_lo_5>.4s
    adds x9, x9, x<lo_4>
    sqrdmulh v<sqrdmulh_8>.4s, v<digits_4>.4s, v<load_hi_6>.4s
    adcs x10, x10, x<hi_5>
    mls v<mul_7>.4s, v<sqrdmulh_8>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr s<bytes_9>, [x2, #4]
    ldr x<left_6>, [x1, #8]
    uxtl v<halfwords_10>.8h, v<bytes_9>.8b
    ldr x<right_7>, [x2, #56]
    umull v<digits_11>.4s, v<halfwords_10>.4h, v<input_scale_1>.4h
    mul x<lo_8>, x<left_6>, x<right_7>
    ldp q<load_lo_12>, q<load_hi_13>, [x4, #32]
    umulh x<hi_9>, x<left_6>, x<right_7>
    mul v<mul_14>.4s, v<digits_11>.4s, v<load_lo_12>.4s
    adds x9, x9, x<lo_8>
    sqrdmulh v<sqrdmulh_15>.4s, v<digits_11>.4s, v<load_hi_13>.4s
    adcs x10, x10, x<hi_9>
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr s<bytes_16>, [x2, #8]
    ldr x<left_10>, [x1, #16]
    uxtl v<halfwords_17>.8h, v<bytes_16>.8b
    ldr x<right_11>, [x2, #48]
    umull v<digits_18>.4s, v<halfwords_17>.4h, v<input_scale_1>.4h
    mul x<lo_12>, x<left_10>, x<right_11>
    ldp q<load_lo_19>, q<load_hi_20>, [x4, #64]
    umulh x<hi_13>, x<left_10>, x<right_11>
    mul v<mul_21>.4s, v<digits_18>.4s, v<load_lo_19>.4s
    adds x9, x9, x<lo_12>
    sqrdmulh v<sqrdmulh_22>.4s, v<digits_18>.4s, v<load_hi_20>.4s
    adcs x10, x10, x<hi_13>
    mls v<mul_21>.4s, v<sqrdmulh_22>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr s<bytes_23>, [x2, #12]
    ldr x<left_14>, [x1, #24]
    uxtl v<halfwords_24>.8h, v<bytes_23>.8b
    ldr x<right_15>, [x2, #40]
    umull v<digits_25>.4s, v<halfwords_24>.4h, v<input_scale_1>.4h
    mul x<lo_16>, x<left_14>, x<right_15>
    ldp q<load_lo_26>, q<load_hi_27>, [x4, #96]
    umulh x<hi_17>, x<left_14>, x<right_15>
    mul v<mul_28>.4s, v<digits_25>.4s, v<load_lo_26>.4s
    adds x9, x9, x<lo_16>
    sqrdmulh v<sqrdmulh_29>.4s, v<digits_25>.4s, v<load_hi_27>.4s
    adcs x10, x10, x<hi_17>
    mls v<mul_28>.4s, v<sqrdmulh_29>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr s<bytes_30>, [x2, #16]
    ldr x<left_18>, [x1, #32]
    uxtl v<halfwords_31>.8h, v<bytes_30>.8b
    ldr x<right_19>, [x2, #32]
    umull v<digits_32>.4s, v<halfwords_31>.4h, v<input_scale_1>.4h
    mul x<lo_20>, x<left_18>, x<right_19>
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #128]
    umulh x<hi_21>, x<left_18>, x<right_19>
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    adds x9, x9, x<lo_20>
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    adcs x10, x10, x<hi_21>
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr s<bytes_37>, [x2, #20]
    ldr x<left_22>, [x1, #40]
    uxtl v<halfwords_38>.8h, v<bytes_37>.8b
    ldr x<right_23>, [x2, #24]
    umull v<digits_39>.4s, v<halfwords_38>.4h, v<input_scale_1>.4h
    mul x<lo_24>, x<left_22>, x<right_23>
    ldp q<load_lo_40>, q<load_hi_41>, [x4, #160]
    umulh x<hi_25>, x<left_22>, x<right_23>
    mul v<mul_42>.4s, v<digits_39>.4s, v<load_lo_40>.4s
    adds x9, x9, x<lo_24>
    sqrdmulh v<sqrdmulh_43>.4s, v<digits_39>.4s, v<load_hi_41>.4s
    adcs x10, x10, x<hi_25>
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr s<bytes_44>, [x2, #24]
    ldr x<left_26>, [x1, #48]
    uxtl v<halfwords_45>.8h, v<bytes_44>.8b
    ldr x<right_27>, [x2, #16]
    umull v<digits_46>.4s, v<halfwords_45>.4h, v<input_scale_1>.4h
    mul x<lo_28>, x<left_26>, x<right_27>
    ldp q<load_lo_47>, q<load_hi_48>, [x4, #192]
    umulh x<hi_29>, x<left_26>, x<right_27>
    mul v<mul_49>.4s, v<digits_46>.4s, v<load_lo_47>.4s
    adds x9, x9, x<lo_28>
    sqrdmulh v<sqrdmulh_50>.4s, v<digits_46>.4s, v<load_hi_48>.4s
    adcs x10, x10, x<hi_29>
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr s<bytes_51>, [x2, #28]
    ldr x<left_30>, [x1, #56]
    uxtl v<halfwords_52>.8h, v<bytes_51>.8b
    ldr x<right_31>, [x2, #8]
    umull v<digits_53>.4s, v<halfwords_52>.4h, v<input_scale_1>.4h
    mul x<lo_32>, x<left_30>, x<right_31>
    ldp q<load_lo_54>, q<load_hi_55>, [x4, #224]
    umulh x<hi_33>, x<left_30>, x<right_31>
    mul v<mul_56>.4s, v<digits_53>.4s, v<load_lo_54>.4s
    adds x9, x9, x<lo_32>
    sqrdmulh v<sqrdmulh_57>.4s, v<digits_53>.4s, v<load_hi_55>.4s
    adcs x10, x10, x<hi_33>
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldp q<load_lo_58>, q<load_hi_59>, [x4, #256]
    ldr x<left_34>, [x1, #64]
    add v<add_60>.4s, v<digits_4>.4s, v<digits_32>.4s
    ldr x<right_35>, [x2, #0]
    sub v<sub_61>.4s, v<digits_4>.4s, v<digits_32>.4s
    mul x<lo_36>, x<left_34>, x<right_35>
    mul v<mul_62>.4s, v<sub_61>.4s, v<load_lo_58>.4s
    umulh x<hi_37>, x<left_34>, x<right_35>
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_61>.4s, v<load_hi_59>.4s
    adds x9, x9, x<lo_36>
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    adcs x10, x10, x<hi_37>
    add v<add_64>.4s, v<mul_7>.4s, v<mul_35>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_65>.4s, v<mul_7>.4s, v<mul_35>.4s
    str x9, [x3, #832]
    mul v<mul_66>.4s, v<sub_65>.4s, v<load_lo_58>.4s
    mov x9, x10
    sqrdmulh v<sqrdmulh_67>.4s, v<sub_65>.4s, v<load_hi_59>.4s
    mov x10, x<carry_high_1>
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    mov x<carry_high_38>, #0
    ldp q<load_lo_68>, q<load_hi_69>, [x4, #288]
    ldr x<left_39>, [x1, #0]
    add v<add_70>.4s, v<digits_11>.4s, v<digits_39>.4s
    ldr x<right_40>, [x2, #72]
    sub v<sub_71>.4s, v<digits_11>.4s, v<digits_39>.4s
    mul x<lo_41>, x<left_39>, x<right_40>
    mul v<mul_72>.4s, v<sub_71>.4s, v<load_lo_68>.4s
    umulh x<hi_42>, x<left_39>, x<right_40>
    sqrdmulh v<sqrdmulh_73>.4s, v<sub_71>.4s, v<load_hi_69>.4s
    adds x9, x9, x<lo_41>
    mls v<mul_72>.4s, v<sqrdmulh_73>.4s, v28.4s
    adcs x10, x10, x<hi_42>
    add v<add_74>.4s, v<mul_14>.4s, v<mul_42>.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    sub v<sub_75>.4s, v<mul_14>.4s, v<mul_42>.4s
    ldr x<left_43>, [x1, #8]
    mul v<mul_76>.4s, v<sub_75>.4s, v<load_lo_68>.4s
    ldr x<right_44>, [x2, #64]
    sqrdmulh v<sqrdmulh_77>.4s, v<sub_75>.4s, v<load_hi_69>.4s
    mul x<lo_45>, x<left_43>, x<right_44>
    mls v<mul_76>.4s, v<sqrdmulh_77>.4s, v28.4s
    umulh x<hi_46>, x<left_43>, x<right_44>
    ldp q<load_lo_78>, q<load_hi_79>, [x4, #320]
    adds x9, x9, x<lo_45>
    add v<add_80>.4s, v<digits_18>.4s, v<digits_46>.4s
    adcs x10, x10, x<hi_46>
    sub v<sub_81>.4s, v<digits_18>.4s, v<digits_46>.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    mul v<mul_82>.4s, v<sub_81>.4s, v<load_lo_78>.4s
    ldr x<left_47>, [x1, #16]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_81>.4s, v<load_hi_79>.4s
    ldr x<right_48>, [x2, #56]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    mul x<lo_49>, x<left_47>, x<right_48>
    add v<add_84>.4s, v<mul_21>.4s, v<mul_49>.4s
    umulh x<hi_50>, x<left_47>, x<right_48>
    sub v<sub_85>.4s, v<mul_21>.4s, v<mul_49>.4s
    adds x9, x9, x<lo_49>
    mul v<mul_86>.4s, v<sub_85>.4s, v<load_lo_78>.4s
    adcs x10, x10, x<hi_50>
    sqrdmulh v<sqrdmulh_87>.4s, v<sub_85>.4s, v<load_hi_79>.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    ldr x<left_51>, [x1, #24]
    ldp q<load_lo_88>, q<load_hi_89>, [x4, #352]
    ldr x<right_52>, [x2, #48]
    add v<add_90>.4s, v<digits_25>.4s, v<digits_53>.4s
    mul x<lo_53>, x<left_51>, x<right_52>
    sub v<sub_91>.4s, v<digits_25>.4s, v<digits_53>.4s
    umulh x<hi_54>, x<left_51>, x<right_52>
    mul v<mul_92>.4s, v<sub_91>.4s, v<load_lo_88>.4s
    adds x9, x9, x<lo_53>
    sqrdmulh v<sqrdmulh_93>.4s, v<sub_91>.4s, v<load_hi_89>.4s
    adcs x10, x10, x<hi_54>
    mls v<mul_92>.4s, v<sqrdmulh_93>.4s, v28.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    add v<add_94>.4s, v<mul_28>.4s, v<mul_56>.4s
    ldr x<left_55>, [x1, #32]
    sub v<sub_95>.4s, v<mul_28>.4s, v<mul_56>.4s
    ldr x<right_56>, [x2, #40]
    mul v<mul_96>.4s, v<sub_95>.4s, v<load_lo_88>.4s
    mul x<lo_57>, x<left_55>, x<right_56>
    sqrdmulh v<sqrdmulh_97>.4s, v<sub_95>.4s, v<load_hi_89>.4s
    umulh x<hi_58>, x<left_55>, x<right_56>
    mls v<mul_96>.4s, v<sqrdmulh_97>.4s, v28.4s
    adds x9, x9, x<lo_57>
    ldp q<load_lo_98>, q<load_hi_99>, [x4, #384]
    adcs x10, x10, x<hi_58>
    add v<add_100>.4s, v<add_60>.4s, v<add_80>.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    sub v<sub_101>.4s, v<add_60>.4s, v<add_80>.4s
    ldr x<left_59>, [x1, #40]
    mul v<mul_102>.4s, v<sub_101>.4s, v<load_lo_98>.4s
    ldr x<right_60>, [x2, #32]
    sqrdmulh v<sqrdmulh_103>.4s, v<sub_101>.4s, v<load_hi_99>.4s
    mul x<lo_61>, x<left_59>, x<right_60>
    mls v<mul_102>.4s, v<sqrdmulh_103>.4s, v28.4s
    umulh x<hi_62>, x<left_59>, x<right_60>
    add v<add_104>.4s, v<mul_62>.4s, v<mul_82>.4s
    adds x9, x9, x<lo_61>
    sub v<sub_105>.4s, v<mul_62>.4s, v<mul_82>.4s
    adcs x10, x10, x<hi_62>
    mul v<mul_106>.4s, v<sub_105>.4s, v<load_lo_98>.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    sqrdmulh v<sqrdmulh_107>.4s, v<sub_105>.4s, v<load_hi_99>.4s
    ldr x<left_63>, [x1, #48]
    mls v<mul_106>.4s, v<sqrdmulh_107>.4s, v28.4s
    ldr x<right_64>, [x2, #24]
    add v<add_108>.4s, v<add_64>.4s, v<add_84>.4s
    mul x<lo_65>, x<left_63>, x<right_64>
    sub v<sub_109>.4s, v<add_64>.4s, v<add_84>.4s
    umulh x<hi_66>, x<left_63>, x<right_64>
    mul v<mul_110>.4s, v<sub_109>.4s, v<load_lo_98>.4s
    adds x9, x9, x<lo_65>
    sqrdmulh v<sqrdmulh_111>.4s, v<sub_109>.4s, v<load_hi_99>.4s
    adcs x10, x10, x<hi_66>
    mls v<mul_110>.4s, v<sqrdmulh_111>.4s, v28.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    add v<add_112>.4s, v<mul_66>.4s, v<mul_86>.4s
    ldr x<left_67>, [x1, #56]
    sub v<sub_113>.4s, v<mul_66>.4s, v<mul_86>.4s
    ldr x<right_68>, [x2, #16]
    mul v<mul_114>.4s, v<sub_113>.4s, v<load_lo_98>.4s
    mul x<lo_69>, x<left_67>, x<right_68>
    sqrdmulh v<sqrdmulh_115>.4s, v<sub_113>.4s, v<load_hi_99>.4s
    umulh x<hi_70>, x<left_67>, x<right_68>
    mls v<mul_114>.4s, v<sqrdmulh_115>.4s, v28.4s
    adds x9, x9, x<lo_69>
    ldp q<load_lo_116>, q<load_hi_117>, [x4, #416]
    adcs x10, x10, x<hi_70>
    add v<add_118>.4s, v<add_70>.4s, v<add_90>.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    sub v<sub_119>.4s, v<add_70>.4s, v<add_90>.4s
    ldr x<left_71>, [x1, #64]
    mul v<mul_120>.4s, v<sub_119>.4s, v<load_lo_116>.4s
    ldr x<right_72>, [x2, #8]
    sqrdmulh v<sqrdmulh_121>.4s, v<sub_119>.4s, v<load_hi_117>.4s
    mul x<lo_73>, x<left_71>, x<right_72>
    mls v<mul_120>.4s, v<sqrdmulh_121>.4s, v28.4s
    umulh x<hi_74>, x<left_71>, x<right_72>
    add v<add_122>.4s, v<mul_72>.4s, v<mul_92>.4s
    adds x9, x9, x<lo_73>
    sub v<sub_123>.4s, v<mul_72>.4s, v<mul_92>.4s
    adcs x10, x10, x<hi_74>
    mul v<mul_124>.4s, v<sub_123>.4s, v<load_lo_116>.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    sqrdmulh v<sqrdmulh_125>.4s, v<sub_123>.4s, v<load_hi_117>.4s
    ldr x<left_75>, [x1, #72]
    mls v<mul_124>.4s, v<sqrdmulh_125>.4s, v28.4s
    ldr x<right_76>, [x2, #0]
    add v<add_126>.4s, v<add_74>.4s, v<add_94>.4s
    mul x<lo_77>, x<left_75>, x<right_76>
    sub v<sub_127>.4s, v<add_74>.4s, v<add_94>.4s
    umulh x<hi_78>, x<left_75>, x<right_76>
    mul v<mul_128>.4s, v<sub_127>.4s, v<load_lo_116>.4s
    adds x9, x9, x<lo_77>
    sqrdmulh v<sqrdmulh_129>.4s, v<sub_127>.4s, v<load_hi_117>.4s
    adcs x10, x10, x<hi_78>
    mls v<mul_128>.4s, v<sqrdmulh_129>.4s, v28.4s
    adc x<carry_high_38>, x<carry_high_38>, xzr
    add v<add_130>.4s, v<mul_76>.4s, v<mul_96>.4s
    str x9, [x3, #840]
    sub v<sub_131>.4s, v<mul_76>.4s, v<mul_96>.4s
    mov x9, x10
    mul v<mul_132>.4s, v<sub_131>.4s, v<load_lo_116>.4s
    mov x10, x<carry_high_38>
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<load_hi_117>.4s
    mov x<carry_high_79>, #0
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldr x<left_80>, [x1, #0]
    ldp q<load_lo_134>, q<load_hi_135>, [x5, #0]
    ldr x<right_81>, [x2, #80]
    add v<add_136>.4s, v<add_100>.4s, v<add_118>.4s
    mul x<lo_82>, x<left_80>, x<right_81>
    sub v<sub_137>.4s, v<add_100>.4s, v<add_118>.4s
    umulh x<hi_83>, x<left_80>, x<right_81>
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    adds x9, x9, x<lo_82>
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    adcs x10, x10, x<hi_83>
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    adc x<carry_high_79>, x<carry_high_79>, xzr
    add v<add_140>.4s, v<mul_102>.4s, v<mul_120>.4s
    ldr x<left_84>, [x1, #8]
    sub v<sub_141>.4s, v<mul_102>.4s, v<mul_120>.4s
    ldr x<right_85>, [x2, #72]
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    mul x<lo_86>, x<left_84>, x<right_85>
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    umulh x<hi_87>, x<left_84>, x<right_85>
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    adds x9, x9, x<lo_86>
    add v<add_144>.4s, v<add_104>.4s, v<add_122>.4s
    adcs x10, x10, x<hi_87>
    sub v<sub_145>.4s, v<add_104>.4s, v<add_122>.4s
    adc x<carry_high_79>, x<carry_high_79>, xzr
    mul v<mul_146>.4s, v<sub_145>.4s, v<load_lo_134>.4s
    ldr x<left_88>, [x1, #16]
    sqrdmulh v<sqrdmulh_147>.4s, v<sub_145>.4s, v<load_hi_135>.4s
    ldr x<right_89>, [x2, #64]
    mls v<mul_146>.4s, v<sqrdmulh_147>.4s, v28.4s
    mul x<lo_90>, x<left_88>, x<right_89>
    add v<add_148>.4s, v<mul_106>.4s, v<mul_124>.4s
    umulh x<hi_91>, x<left_88>, x<right_89>
    sub v<sub_149>.4s, v<mul_106>.4s, v<mul_124>.4s
    adds x9, x9, x<lo_90>
    mul v<mul_150>.4s, v<sub_149>.4s, v<load_lo_134>.4s
    adcs x10, x10, x<hi_91>
    sqrdmulh v<sqrdmulh_151>.4s, v<sub_149>.4s, v<load_hi_135>.4s
    adc x<carry_high_79>, x<carry_high_79>, xzr
    mls v<mul_150>.4s, v<sqrdmulh_151>.4s, v28.4s
    ldr x<left_92>, [x1, #24]
    add v<add_152>.4s, v<add_108>.4s, v<add_126>.4s
    ldr x<right_93>, [x2, #56]
    sub v<sub_153>.4s, v<add_108>.4s, v<add_126>.4s
    mul x<lo_94>, x<left_92>, x<right_93>
    mul v<mul_154>.4s, v<sub_153>.4s, v<load_lo_134>.4s
    umulh x<hi_95>, x<left_92>, x<right_93>
    sqrdmulh v<sqrdmulh_155>.4s, v<sub_153>.4s, v<load_hi_135>.4s
    adds x9, x9, x<lo_94>
    mls v<mul_154>.4s, v<sqrdmulh_155>.4s, v28.4s
    adcs x10, x10, x<hi_95>
    add v<add_156>.4s, v<mul_110>.4s, v<mul_128>.4s
    adc x<carry_high_79>, x<carry_high_79>, xzr
    sub v<sub_157>.4s, v<mul_110>.4s, v<mul_128>.4s
    ldr x<left_96>, [x1, #32]
    mul v<mul_158>.4s, v<sub_157>.4s, v<load_lo_134>.4s
    ldr x<right_97>, [x2, #48]
    sqrdmulh v<sqrdmulh_159>.4s, v<sub_157>.4s, v<load_hi_135>.4s
    mul x<lo_98>, x<left_96>, x<right_97>
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    umulh x<hi_99>, x<left_96>, x<right_97>
    add v<add_160>.4s, v<add_112>.4s, v<add_130>.4s
    adds x9, x9, x<lo_98>
    sub v<sub_161>.4s, v<add_112>.4s, v<add_130>.4s
    adcs x10, x10, x<hi_99>
    mul v<mul_162>.4s, v<sub_161>.4s, v<load_lo_134>.4s
    adc x<carry_high_79>, x<carry_high_79>, xzr
    sqrdmulh v<sqrdmulh_163>.4s, v<sub_161>.4s, v<load_hi_135>.4s
    ldr x<left_100>, [x1, #40]
    mls v<mul_162>.4s, v<sqrdmulh_163>.4s, v28.4s
    ldr x<right_101>, [x2, #40]
    add v<add_164>.4s, v<mul_114>.4s, v<mul_132>.4s
    mul x<lo_102>, x<left_100>, x<right_101>
    sub v<sub_165>.4s, v<mul_114>.4s, v<mul_132>.4s
    umulh x<hi_103>, x<left_100>, x<right_101>
    mul v<mul_166>.4s, v<sub_165>.4s, v<load_lo_134>.4s
    adds x9, x9, x<lo_102>
    sqrdmulh v<sqrdmulh_167>.4s, v<sub_165>.4s, v<load_hi_135>.4s
    adcs x10, x10, x<hi_103>
    mls v<mul_166>.4s, v<sqrdmulh_167>.4s, v28.4s
    adc x<carry_high_79>, x<carry_high_79>, xzr
    str q<add_136>, [x8, #0]
    ldr x<left_104>, [x1, #48]
    str q<mul_138>, [x8, #16]
    ldr x<right_105>, [x2, #32]
    str q<add_140>, [x8, #32]
    mul x<lo_106>, x<left_104>, x<right_105>
    str q<mul_142>, [x8, #48]
    umulh x<hi_107>, x<left_104>, x<right_105>
    str q<add_144>, [x8, #64]
    adds x9, x9, x<lo_106>
    str q<mul_146>, [x8, #80]
    adcs x10, x10, x<hi_107>
    str q<add_148>, [x8, #96]
    adc x<carry_high_79>, x<carry_high_79>, xzr
    str q<mul_150>, [x8, #112]
    ldr x<left_108>, [x1, #56]
    str q<add_152>, [x8, #128]
    ldr x<right_109>, [x2, #24]
    str q<mul_154>, [x8, #144]
    mul x<lo_110>, x<left_108>, x<right_109>
    str q<add_156>, [x8, #160]
    umulh x<hi_111>, x<left_108>, x<right_109>
    str q<mul_158>, [x8, #176]
    adds x9, x9, x<lo_110>
    str q<add_160>, [x8, #192]
    adcs x10, x10, x<hi_111>
    str q<mul_162>, [x8, #208]
    adc x<carry_high_79>, x<carry_high_79>, xzr
    str q<add_164>, [x8, #224]
    ldr x<left_112>, [x1, #64]
    str q<mul_166>, [x8, #240]
    ldr x<right_113>, [x2, #16]
    mul x<lo_114>, x<left_112>, x<right_113>
    umulh x<hi_115>, x<left_112>, x<right_113>
    adds x9, x9, x<lo_114>
    adcs x10, x10, x<hi_115>
    adc x<carry_high_79>, x<carry_high_79>, xzr
    ldr x<left_116>, [x1, #72]
    ldr x<right_117>, [x2, #8]
    mul x<lo_118>, x<left_116>, x<right_117>
    umulh x<hi_119>, x<left_116>, x<right_117>
    adds x9, x9, x<lo_118>
    adcs x10, x10, x<hi_119>
    adc x<carry_high_79>, x<carry_high_79>, xzr
    ldr x<left_120>, [x1, #80]
    ldr x<right_121>, [x2, #0]
    mul x<lo_122>, x<left_120>, x<right_121>
    umulh x<hi_123>, x<left_120>, x<right_121>
    adds x9, x9, x<lo_122>
    adcs x10, x10, x<hi_123>
    adc x<carry_high_79>, x<carry_high_79>, xzr
    str x9, [x3, #848]
    mov x9, x10
    mov x10, x<carry_high_79>
    mov x<carry_high_124>, #0
    ldr x<left_125>, [x1, #0]
    ldr x<right_126>, [x2, #88]
    mul x<lo_127>, x<left_125>, x<right_126>
    umulh x<hi_128>, x<left_125>, x<right_126>
    adds x9, x9, x<lo_127>
    adcs x10, x10, x<hi_128>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_129>, [x1, #8]
    ldr x<right_130>, [x2, #80]
    mul x<lo_131>, x<left_129>, x<right_130>
    umulh x<hi_132>, x<left_129>, x<right_130>
    adds x9, x9, x<lo_131>
    adcs x10, x10, x<hi_132>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_133>, [x1, #16]
    ldr x<right_134>, [x2, #72]
    mul x<lo_135>, x<left_133>, x<right_134>
    umulh x<hi_136>, x<left_133>, x<right_134>
    adds x9, x9, x<lo_135>
    adcs x10, x10, x<hi_136>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_137>, [x1, #24]
    ldr x<right_138>, [x2, #64]
    mul x<lo_139>, x<left_137>, x<right_138>
    umulh x<hi_140>, x<left_137>, x<right_138>
    adds x9, x9, x<lo_139>
    adcs x10, x10, x<hi_140>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_141>, [x1, #32]
    ldr x<right_142>, [x2, #56]
    mul x<lo_143>, x<left_141>, x<right_142>
    umulh x<hi_144>, x<left_141>, x<right_142>
    adds x9, x9, x<lo_143>
    adcs x10, x10, x<hi_144>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_145>, [x1, #40]
    ldr x<right_146>, [x2, #48]
    mul x<lo_147>, x<left_145>, x<right_146>
    umulh x<hi_148>, x<left_145>, x<right_146>
    adds x9, x9, x<lo_147>
    adcs x10, x10, x<hi_148>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_149>, [x1, #48]
    ldr x<right_150>, [x2, #40]
    mul x<lo_151>, x<left_149>, x<right_150>
    umulh x<hi_152>, x<left_149>, x<right_150>
    adds x9, x9, x<lo_151>
    adcs x10, x10, x<hi_152>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_153>, [x1, #56]
    ldr x<right_154>, [x2, #32]
    mul x<lo_155>, x<left_153>, x<right_154>
    umulh x<hi_156>, x<left_153>, x<right_154>
    adds x9, x9, x<lo_155>
    adcs x10, x10, x<hi_156>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_157>, [x1, #64]
    ldr x<right_158>, [x2, #24]
    mul x<lo_159>, x<left_157>, x<right_158>
    umulh x<hi_160>, x<left_157>, x<right_158>
    adds x9, x9, x<lo_159>
    adcs x10, x10, x<hi_160>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_161>, [x1, #72]
    ldr x<right_162>, [x2, #16]
    mul x<lo_163>, x<left_161>, x<right_162>
    umulh x<hi_164>, x<left_161>, x<right_162>
    adds x9, x9, x<lo_163>
    adcs x10, x10, x<hi_164>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_165>, [x1, #80]
    ldr x<right_166>, [x2, #8]
    mul x<lo_167>, x<left_165>, x<right_166>
    umulh x<hi_168>, x<left_165>, x<right_166>
    adds x9, x9, x<lo_167>
    adcs x10, x10, x<hi_168>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    ldr x<left_169>, [x1, #88]
    ldr x<right_170>, [x2, #0]
    mul x<lo_171>, x<left_169>, x<right_170>
    umulh x<hi_172>, x<left_169>, x<right_170>
    adds x9, x9, x<lo_171>
    adcs x10, x10, x<hi_172>
    adc x<carry_high_124>, x<carry_high_124>, xzr
    str x9, [x3, #856]
    mov x9, x10
    mov x10, x<carry_high_124>
slothy_zone1_end:

    // Fused low layers and products at byte 0.
slothy_zone2_begin:
    // Alternate independent transform and residual instructions.
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_work_0]
    mov x<carry_high_1>, #0
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_work_32]
    ldr x<left_2>, [x1, #0]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #0]
    ldr x<right_3>, [x2, #96]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #32]
    mul x<lo_4>, x<left_2>, x<right_3>
    zip1 v<zip1_9>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    umulh x<hi_5>, x<left_2>, x<right_3>
    zip2 v<zip2_10>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    adds x9, x9, x<lo_4>
    zip1 v<zip1_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    adcs x10, x10, x<hi_5>
    zip2 v<zip2_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    ldr x<left_6>, [x1, #8]
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    ldr x<right_7>, [x2, #88]
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    mul x<lo_8>, x<left_6>, x<right_7>
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    umulh x<hi_9>, x<left_6>, x<right_7>
    add v<add_17>.4s, v<zip1_13>.4s, v<zip1_15>.4s
    adds x9, x9, x<lo_8>
    add v<add_18>.4s, v<zip2_14>.4s, v<zip2_16>.4s
    adcs x10, x10, x<hi_9>
    sub v<sub_19>.4s, v<zip1_13>.4s, v<zip1_15>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_20>.4s, v<zip2_14>.4s, v<zip2_16>.4s
    ldr x<left_10>, [x1, #16]
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #32]
    ldr x<right_11>, [x2, #80]
    mul v<root4_product_23>.4s, v<sub_20>.4s, v<load_lo_21>.s[1]
    mul x<lo_12>, x<left_10>, x<right_11>
    sqrdmulh v<root4_quotient_24>.4s, v<sub_20>.4s, v<load_hi_22>.s[1]
    umulh x<hi_13>, x<left_10>, x<right_11>
    mls v<root4_product_23>.4s, v<root4_quotient_24>.4s, v28.4s
    adds x9, x9, x<lo_12>
    add v<add_25>.4s, v<add_17>.4s, v<add_18>.4s
    adcs x10, x10, x<hi_13>
    sub v<sub_26>.4s, v<add_17>.4s, v<add_18>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    add v<add_27>.4s, v<sub_19>.4s, v<root4_product_23>.4s
    ldr x<left_14>, [x1, #24]
    sub v<sub_28>.4s, v<sub_19>.4s, v<root4_product_23>.4s
    ldr x<right_15>, [x2, #72]
    zip1 v<zip1_29>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul x<lo_16>, x<left_14>, x<right_15>
    zip2 v<zip2_30>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    umulh x<hi_17>, x<left_14>, x<right_15>
    zip1 v<zip1_31>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    adds x9, x9, x<lo_16>
    zip2 v<zip2_32>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    adcs x10, x10, x<hi_17>
    zip1 v<zip1_33>.2d, v<zip1_29>.2d, v<zip1_31>.2d
    adc x<carry_high_1>, x<carry_high_1>, xzr
    zip2 v<zip2_34>.2d, v<zip1_29>.2d, v<zip1_31>.2d
    ldr x<left_18>, [x1, #32]
    zip1 v<zip1_35>.2d, v<zip2_30>.2d, v<zip2_32>.2d
    ldr x<right_19>, [x2, #64]
    zip2 v<zip2_36>.2d, v<zip2_30>.2d, v<zip2_32>.2d
    mul x<lo_20>, x<left_18>, x<right_19>
    add v<add_37>.4s, v<zip1_33>.4s, v<zip1_35>.4s
    umulh x<hi_21>, x<left_18>, x<right_19>
    add v<add_38>.4s, v<zip2_34>.4s, v<zip2_36>.4s
    adds x9, x9, x<lo_20>
    sub v<sub_39>.4s, v<zip1_33>.4s, v<zip1_35>.4s
    adcs x10, x10, x<hi_21>
    sub v<sub_40>.4s, v<zip2_34>.4s, v<zip2_36>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    mul v<root4_product_41>.4s, v<sub_40>.4s, v<load_lo_21>.s[1]
    ldr x<left_22>, [x1, #40]
    sqrdmulh v<root4_quotient_42>.4s, v<sub_40>.4s, v<load_hi_22>.s[1]
    ldr x<right_23>, [x2, #56]
    mls v<root4_product_41>.4s, v<root4_quotient_42>.4s, v28.4s
    mul x<lo_24>, x<left_22>, x<right_23>
    add v<add_43>.4s, v<add_37>.4s, v<add_38>.4s
    umulh x<hi_25>, x<left_22>, x<right_23>
    sub v<sub_44>.4s, v<add_37>.4s, v<add_38>.4s
    adds x9, x9, x<lo_24>
    add v<add_45>.4s, v<sub_39>.4s, v<root4_product_41>.4s
    adcs x10, x10, x<hi_25>
    sub v<sub_46>.4s, v<sub_39>.4s, v<root4_product_41>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    srshr v<center_quotient_47>.4s, v<add_43>.4s, #23
    ldr x<left_26>, [x1, #48]
    mls v<add_43>.4s, v<center_quotient_47>.4s, v28.4s
    ldr x<right_27>, [x2, #48]
    sqdmulh v<sqdmulh_48>.4s, v<add_25>.4s, v<add_43>.4s
    mul x<lo_28>, x<left_26>, x<right_27>
    mul v<mul_49>.4s, v<add_43>.4s, v29.4s
    umulh x<hi_29>, x<left_26>, x<right_27>
    mul v<mul_50>.4s, v<mul_49>.4s, v<add_25>.4s
    adds x9, x9, x<lo_28>
    sqdmulh v<sqdmulh_51>.4s, v<mul_50>.4s, v28.4s
    adcs x10, x10, x<hi_29>
    sub v<sub_52>.4s, v<sqdmulh_48>.4s, v<sqdmulh_51>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sshr v<montgomery_product_53>.4s, v<sub_52>.4s, #1
    ldr x<left_30>, [x1, #56]
    srshr v<center_quotient_54>.4s, v<sub_44>.4s, #23
    ldr x<right_31>, [x2, #40]
    mls v<sub_44>.4s, v<center_quotient_54>.4s, v28.4s
    mul x<lo_32>, x<left_30>, x<right_31>
    sqdmulh v<sqdmulh_55>.4s, v<sub_26>.4s, v<sub_44>.4s
    umulh x<hi_33>, x<left_30>, x<right_31>
    mul v<mul_56>.4s, v<sub_44>.4s, v29.4s
    adds x9, x9, x<lo_32>
    mul v<mul_57>.4s, v<mul_56>.4s, v<sub_26>.4s
    adcs x10, x10, x<hi_33>
    sqdmulh v<sqdmulh_58>.4s, v<mul_57>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_59>.4s, v<sqdmulh_55>.4s, v<sqdmulh_58>.4s
    ldr x<left_34>, [x1, #64]
    sshr v<montgomery_product_60>.4s, v<sub_59>.4s, #1
    ldr x<right_35>, [x2, #32]
    srshr v<center_quotient_61>.4s, v<add_45>.4s, #23
    mul x<lo_36>, x<left_34>, x<right_35>
    mls v<add_45>.4s, v<center_quotient_61>.4s, v28.4s
    umulh x<hi_37>, x<left_34>, x<right_35>
    sqdmulh v<sqdmulh_62>.4s, v<add_27>.4s, v<add_45>.4s
    adds x9, x9, x<lo_36>
    mul v<mul_63>.4s, v<add_45>.4s, v29.4s
    adcs x10, x10, x<hi_37>
    mul v<mul_64>.4s, v<mul_63>.4s, v<add_27>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sqdmulh v<sqdmulh_65>.4s, v<mul_64>.4s, v28.4s
    ldr x<left_38>, [x1, #72]
    sub v<sub_66>.4s, v<sqdmulh_62>.4s, v<sqdmulh_65>.4s
    ldr x<right_39>, [x2, #24]
    sshr v<montgomery_product_67>.4s, v<sub_66>.4s, #1
    mul x<lo_40>, x<left_38>, x<right_39>
    srshr v<center_quotient_68>.4s, v<sub_46>.4s, #23
    umulh x<hi_41>, x<left_38>, x<right_39>
    mls v<sub_46>.4s, v<center_quotient_68>.4s, v28.4s
    adds x9, x9, x<lo_40>
    sqdmulh v<sqdmulh_69>.4s, v<sub_28>.4s, v<sub_46>.4s
    adcs x10, x10, x<hi_41>
    mul v<mul_70>.4s, v<sub_46>.4s, v29.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    mul v<mul_71>.4s, v<mul_70>.4s, v<sub_28>.4s
    ldr x<left_42>, [x1, #80]
    sqdmulh v<sqdmulh_72>.4s, v<mul_71>.4s, v28.4s
    ldr x<right_43>, [x2, #16]
    sub v<sub_73>.4s, v<sqdmulh_69>.4s, v<sqdmulh_72>.4s
    mul x<lo_44>, x<left_42>, x<right_43>
    sshr v<montgomery_product_74>.4s, v<sub_73>.4s, #1
    umulh x<hi_45>, x<left_42>, x<right_43>
    add v<add_75>.4s, v<montgomery_product_53>.4s, v<montgomery_product_60>.4s
    adds x9, x9, x<lo_44>
    sub v<sub_76>.4s, v<montgomery_product_53>.4s, v<montgomery_product_60>.4s
    adcs x10, x10, x<hi_45>
    add v<add_77>.4s, v<montgomery_product_67>.4s, v<montgomery_product_74>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_78>.4s, v<montgomery_product_67>.4s, v<montgomery_product_74>.4s
    ldr x<left_46>, [x1, #88]
    ldp q<load_lo_79>, q<load_hi_80>, [x7, #32]
    ldr x<right_47>, [x2, #8]
    mul v<root4_product_81>.4s, v<sub_78>.4s, v<load_lo_79>.s[1]
    mul x<lo_48>, x<left_46>, x<right_47>
    sqrdmulh v<root4_quotient_82>.4s, v<sub_78>.4s, v<load_hi_80>.s[1]
    umulh x<hi_49>, x<left_46>, x<right_47>
    mls v<root4_product_81>.4s, v<root4_quotient_82>.4s, v28.4s
    adds x9, x9, x<lo_48>
    add v<add_83>.4s, v<add_75>.4s, v<add_77>.4s
    adcs x10, x10, x<hi_49>
    add v<add_84>.4s, v<sub_76>.4s, v<root4_product_81>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_85>.4s, v<add_75>.4s, v<add_77>.4s
    ldr x<left_50>, [x1, #96]
    sub v<sub_86>.4s, v<sub_76>.4s, v<root4_product_81>.4s
    ldr x<right_51>, [x2, #0]
    zip1 v<zip1_87>.4s, v<add_83>.4s, v<add_84>.4s
    mul x<lo_52>, x<left_50>, x<right_51>
    zip2 v<zip2_88>.4s, v<add_83>.4s, v<add_84>.4s
    umulh x<hi_53>, x<left_50>, x<right_51>
    zip1 v<zip1_89>.4s, v<sub_85>.4s, v<sub_86>.4s
    adds x9, x9, x<lo_52>
    zip2 v<zip2_90>.4s, v<sub_85>.4s, v<sub_86>.4s
    adcs x10, x10, x<hi_53>
    zip1 v<zip1_91>.2d, v<zip1_87>.2d, v<zip1_89>.2d
    adc x<carry_high_1>, x<carry_high_1>, xzr
    zip2 v<zip2_92>.2d, v<zip1_87>.2d, v<zip1_89>.2d
    str x9, [x3, #864]
    zip1 v<zip1_93>.2d, v<zip2_88>.2d, v<zip2_90>.2d
    mov x9, x10
    zip2 v<zip2_94>.2d, v<zip2_88>.2d, v<zip2_90>.2d
    mov x10, x<carry_high_1>
    stp q<zip1_91>, q<zip2_92>, [x3, #0] // @slothy:writes=[ntt_work_0]
    mov x<carry_high_54>, #0
    stp q<zip1_93>, q<zip2_94>, [x3, #32] // @slothy:writes=[ntt_work_32]
    ldr x<left_55>, [x1, #0]
    ldp q<load_lo_95>, q<load_hi_96>, [x3, #64] // @slothy:reads=[ntt_work_64]
    ldr x<right_56>, [x2, #104]
    ldp q<load_lo_97>, q<load_hi_98>, [x3, #96] // @slothy:reads=[ntt_work_96]
    mul x<lo_57>, x<left_55>, x<right_56>
    ldp q<load_lo_99>, q<load_hi_100>, [x8, #64]
    umulh x<hi_58>, x<left_55>, x<right_56>
    ldp q<load_lo_101>, q<load_hi_102>, [x8, #96]
    adds x9, x9, x<lo_57>
    zip1 v<zip1_103>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    adcs x10, x10, x<hi_58>
    zip2 v<zip2_104>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    zip1 v<zip1_105>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    ldr x<left_59>, [x1, #8]
    zip2 v<zip2_106>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    ldr x<right_60>, [x2, #96]
    zip1 v<zip1_107>.2d, v<zip1_103>.2d, v<zip1_105>.2d
    mul x<lo_61>, x<left_59>, x<right_60>
    zip2 v<zip2_108>.2d, v<zip1_103>.2d, v<zip1_105>.2d
    umulh x<hi_62>, x<left_59>, x<right_60>
    zip1 v<zip1_109>.2d, v<zip2_104>.2d, v<zip2_106>.2d
    adds x9, x9, x<lo_61>
    zip2 v<zip2_110>.2d, v<zip2_104>.2d, v<zip2_106>.2d
    adcs x10, x10, x<hi_62>
    add v<add_111>.4s, v<zip1_107>.4s, v<zip1_109>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    add v<add_112>.4s, v<zip2_108>.4s, v<zip2_110>.4s
    ldr x<left_63>, [x1, #16]
    sub v<sub_113>.4s, v<zip1_107>.4s, v<zip1_109>.4s
    ldr x<right_64>, [x2, #88]
    sub v<sub_114>.4s, v<zip2_108>.4s, v<zip2_110>.4s
    mul x<lo_65>, x<left_63>, x<right_64>
    mul v<root4_product_115>.4s, v<sub_114>.4s, v<load_lo_21>.s[1]
    umulh x<hi_66>, x<left_63>, x<right_64>
    sqrdmulh v<root4_quotient_116>.4s, v<sub_114>.4s, v<load_hi_22>.s[1]
    adds x9, x9, x<lo_65>
    mls v<root4_product_115>.4s, v<root4_quotient_116>.4s, v28.4s
    adcs x10, x10, x<hi_66>
    add v<add_117>.4s, v<add_111>.4s, v<add_112>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    sub v<sub_118>.4s, v<add_111>.4s, v<add_112>.4s
    ldr x<left_67>, [x1, #24]
    add v<add_119>.4s, v<sub_113>.4s, v<root4_product_115>.4s
    ldr x<right_68>, [x2, #80]
    sub v<sub_120>.4s, v<sub_113>.4s, v<root4_product_115>.4s
    mul x<lo_69>, x<left_67>, x<right_68>
    zip1 v<zip1_121>.4s, v<load_lo_99>.4s, v<load_hi_100>.4s
    umulh x<hi_70>, x<left_67>, x<right_68>
    zip2 v<zip2_122>.4s, v<load_lo_99>.4s, v<load_hi_100>.4s
    adds x9, x9, x<lo_69>
    zip1 v<zip1_123>.4s, v<load_lo_101>.4s, v<load_hi_102>.4s
    adcs x10, x10, x<hi_70>
    zip2 v<zip2_124>.4s, v<load_lo_101>.4s, v<load_hi_102>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    zip1 v<zip1_125>.2d, v<zip1_121>.2d, v<zip1_123>.2d
    ldr x<left_71>, [x1, #32]
    zip2 v<zip2_126>.2d, v<zip1_121>.2d, v<zip1_123>.2d
    ldr x<right_72>, [x2, #72]
    zip1 v<zip1_127>.2d, v<zip2_122>.2d, v<zip2_124>.2d
    mul x<lo_73>, x<left_71>, x<right_72>
    zip2 v<zip2_128>.2d, v<zip2_122>.2d, v<zip2_124>.2d
    umulh x<hi_74>, x<left_71>, x<right_72>
    add v<add_129>.4s, v<zip1_125>.4s, v<zip1_127>.4s
    adds x9, x9, x<lo_73>
    add v<add_130>.4s, v<zip2_126>.4s, v<zip2_128>.4s
    adcs x10, x10, x<hi_74>
    sub v<sub_131>.4s, v<zip1_125>.4s, v<zip1_127>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    sub v<sub_132>.4s, v<zip2_126>.4s, v<zip2_128>.4s
    ldr x<left_75>, [x1, #40]
    mul v<root4_product_133>.4s, v<sub_132>.4s, v<load_lo_21>.s[1]
    ldr x<right_76>, [x2, #64]
    sqrdmulh v<root4_quotient_134>.4s, v<sub_132>.4s, v<load_hi_22>.s[1]
    mul x<lo_77>, x<left_75>, x<right_76>
    mls v<root4_product_133>.4s, v<root4_quotient_134>.4s, v28.4s
    umulh x<hi_78>, x<left_75>, x<right_76>
    add v<add_135>.4s, v<add_129>.4s, v<add_130>.4s
    adds x9, x9, x<lo_77>
    sub v<sub_136>.4s, v<add_129>.4s, v<add_130>.4s
    adcs x10, x10, x<hi_78>
    add v<add_137>.4s, v<sub_131>.4s, v<root4_product_133>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    sub v<sub_138>.4s, v<sub_131>.4s, v<root4_product_133>.4s
    ldr x<left_79>, [x1, #48]
    srshr v<center_quotient_139>.4s, v<add_135>.4s, #23
    ldr x<right_80>, [x2, #56]
    mls v<add_135>.4s, v<center_quotient_139>.4s, v28.4s
    mul x<lo_81>, x<left_79>, x<right_80>
    sqdmulh v<sqdmulh_140>.4s, v<add_117>.4s, v<add_135>.4s
    umulh x<hi_82>, x<left_79>, x<right_80>
    mul v<mul_141>.4s, v<add_135>.4s, v29.4s
    adds x9, x9, x<lo_81>
    mul v<mul_142>.4s, v<mul_141>.4s, v<add_117>.4s
    adcs x10, x10, x<hi_82>
    sqdmulh v<sqdmulh_143>.4s, v<mul_142>.4s, v28.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    sub v<sub_144>.4s, v<sqdmulh_140>.4s, v<sqdmulh_143>.4s
    ldr x<left_83>, [x1, #56]
    sshr v<montgomery_product_145>.4s, v<sub_144>.4s, #1
    ldr x<right_84>, [x2, #48]
    srshr v<center_quotient_146>.4s, v<sub_136>.4s, #23
    mul x<lo_85>, x<left_83>, x<right_84>
    mls v<sub_136>.4s, v<center_quotient_146>.4s, v28.4s
    umulh x<hi_86>, x<left_83>, x<right_84>
    sqdmulh v<sqdmulh_147>.4s, v<sub_118>.4s, v<sub_136>.4s
    adds x9, x9, x<lo_85>
    mul v<mul_148>.4s, v<sub_136>.4s, v29.4s
    adcs x10, x10, x<hi_86>
    mul v<mul_149>.4s, v<mul_148>.4s, v<sub_118>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    sqdmulh v<sqdmulh_150>.4s, v<mul_149>.4s, v28.4s
    ldr x<left_87>, [x1, #64]
    sub v<sub_151>.4s, v<sqdmulh_147>.4s, v<sqdmulh_150>.4s
    ldr x<right_88>, [x2, #40]
    sshr v<montgomery_product_152>.4s, v<sub_151>.4s, #1
    mul x<lo_89>, x<left_87>, x<right_88>
    srshr v<center_quotient_153>.4s, v<add_137>.4s, #23
    umulh x<hi_90>, x<left_87>, x<right_88>
    mls v<add_137>.4s, v<center_quotient_153>.4s, v28.4s
    adds x9, x9, x<lo_89>
    sqdmulh v<sqdmulh_154>.4s, v<add_119>.4s, v<add_137>.4s
    adcs x10, x10, x<hi_90>
    mul v<mul_155>.4s, v<add_137>.4s, v29.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    mul v<mul_156>.4s, v<mul_155>.4s, v<add_119>.4s
    ldr x<left_91>, [x1, #72]
    sqdmulh v<sqdmulh_157>.4s, v<mul_156>.4s, v28.4s
    ldr x<right_92>, [x2, #32]
    sub v<sub_158>.4s, v<sqdmulh_154>.4s, v<sqdmulh_157>.4s
    mul x<lo_93>, x<left_91>, x<right_92>
    sshr v<montgomery_product_159>.4s, v<sub_158>.4s, #1
    umulh x<hi_94>, x<left_91>, x<right_92>
    srshr v<center_quotient_160>.4s, v<sub_138>.4s, #23
    adds x9, x9, x<lo_93>
    mls v<sub_138>.4s, v<center_quotient_160>.4s, v28.4s
    adcs x10, x10, x<hi_94>
    sqdmulh v<sqdmulh_161>.4s, v<sub_120>.4s, v<sub_138>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    mul v<mul_162>.4s, v<sub_138>.4s, v29.4s
    ldr x<left_95>, [x1, #80]
    mul v<mul_163>.4s, v<mul_162>.4s, v<sub_120>.4s
    ldr x<right_96>, [x2, #24]
    sqdmulh v<sqdmulh_164>.4s, v<mul_163>.4s, v28.4s
    mul x<lo_97>, x<left_95>, x<right_96>
    sub v<sub_165>.4s, v<sqdmulh_161>.4s, v<sqdmulh_164>.4s
    umulh x<hi_98>, x<left_95>, x<right_96>
    sshr v<montgomery_product_166>.4s, v<sub_165>.4s, #1
    adds x9, x9, x<lo_97>
    add v<add_167>.4s, v<montgomery_product_145>.4s, v<montgomery_product_152>.4s
    adcs x10, x10, x<hi_98>
    sub v<sub_168>.4s, v<montgomery_product_145>.4s, v<montgomery_product_152>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    add v<add_169>.4s, v<montgomery_product_159>.4s, v<montgomery_product_166>.4s
    ldr x<left_99>, [x1, #88]
    sub v<sub_170>.4s, v<montgomery_product_159>.4s, v<montgomery_product_166>.4s
    ldr x<right_100>, [x2, #16]
    mul v<root4_product_171>.4s, v<sub_170>.4s, v<load_lo_79>.s[1]
    mul x<lo_101>, x<left_99>, x<right_100>
    sqrdmulh v<root4_quotient_172>.4s, v<sub_170>.4s, v<load_hi_80>.s[1]
    umulh x<hi_102>, x<left_99>, x<right_100>
    mls v<root4_product_171>.4s, v<root4_quotient_172>.4s, v28.4s
    adds x9, x9, x<lo_101>
    add v<add_173>.4s, v<add_167>.4s, v<add_169>.4s
    adcs x10, x10, x<hi_102>
    add v<add_174>.4s, v<sub_168>.4s, v<root4_product_171>.4s
    adc x<carry_high_54>, x<carry_high_54>, xzr
    sub v<sub_175>.4s, v<add_167>.4s, v<add_169>.4s
    ldr x<left_103>, [x1, #96]
    sub v<sub_176>.4s, v<sub_168>.4s, v<root4_product_171>.4s
    ldr x<right_104>, [x2, #8]
    zip1 v<zip1_177>.4s, v<add_173>.4s, v<add_174>.4s
    mul x<lo_105>, x<left_103>, x<right_104>
    zip2 v<zip2_178>.4s, v<add_173>.4s, v<add_174>.4s
    umulh x<hi_106>, x<left_103>, x<right_104>
    zip1 v<zip1_179>.4s, v<sub_175>.4s, v<sub_176>.4s
    adds x9, x9, x<lo_105>
    zip2 v<zip2_180>.4s, v<sub_175>.4s, v<sub_176>.4s
    adcs x10, x10, x<hi_106>
    zip1 v<zip1_181>.2d, v<zip1_177>.2d, v<zip1_179>.2d
    adc x<carry_high_54>, x<carry_high_54>, xzr
    zip2 v<zip2_182>.2d, v<zip1_177>.2d, v<zip1_179>.2d
    ldr x<left_107>, [x1, #104]
    zip1 v<zip1_183>.2d, v<zip2_178>.2d, v<zip2_180>.2d
    ldr x<right_108>, [x2, #0]
    zip2 v<zip2_184>.2d, v<zip2_178>.2d, v<zip2_180>.2d
    mul x<lo_109>, x<left_107>, x<right_108>
    stp q<zip1_181>, q<zip2_182>, [x3, #64] // @slothy:writes=[ntt_work_64]
    umulh x<hi_110>, x<left_107>, x<right_108>
    stp q<zip1_183>, q<zip2_184>, [x3, #96] // @slothy:writes=[ntt_work_96]
    adds x9, x9, x<lo_109>
    adcs x10, x10, x<hi_110>
    adc x<carry_high_54>, x<carry_high_54>, xzr
    str x9, [x3, #872]
    mov x9, x10
    mov x10, x<carry_high_54>
    mov x<carry_high_111>, #0
    ldr x<left_112>, [x1, #0]
    ldr x<right_113>, [x2, #112]
    mul x<lo_114>, x<left_112>, x<right_113>
    umulh x<hi_115>, x<left_112>, x<right_113>
    adds x9, x9, x<lo_114>
    adcs x10, x10, x<hi_115>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_116>, [x1, #8]
    ldr x<right_117>, [x2, #104]
    mul x<lo_118>, x<left_116>, x<right_117>
    umulh x<hi_119>, x<left_116>, x<right_117>
    adds x9, x9, x<lo_118>
    adcs x10, x10, x<hi_119>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_120>, [x1, #16]
    ldr x<right_121>, [x2, #96]
    mul x<lo_122>, x<left_120>, x<right_121>
    umulh x<hi_123>, x<left_120>, x<right_121>
    adds x9, x9, x<lo_122>
    adcs x10, x10, x<hi_123>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_124>, [x1, #24]
    ldr x<right_125>, [x2, #88]
    mul x<lo_126>, x<left_124>, x<right_125>
    umulh x<hi_127>, x<left_124>, x<right_125>
    adds x9, x9, x<lo_126>
    adcs x10, x10, x<hi_127>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_128>, [x1, #32]
    ldr x<right_129>, [x2, #80]
    mul x<lo_130>, x<left_128>, x<right_129>
    umulh x<hi_131>, x<left_128>, x<right_129>
    adds x9, x9, x<lo_130>
    adcs x10, x10, x<hi_131>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_132>, [x1, #40]
    ldr x<right_133>, [x2, #72]
    mul x<lo_134>, x<left_132>, x<right_133>
    umulh x<hi_135>, x<left_132>, x<right_133>
    adds x9, x9, x<lo_134>
    adcs x10, x10, x<hi_135>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_136>, [x1, #48]
    ldr x<right_137>, [x2, #64]
    mul x<lo_138>, x<left_136>, x<right_137>
    umulh x<hi_139>, x<left_136>, x<right_137>
    adds x9, x9, x<lo_138>
    adcs x10, x10, x<hi_139>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_140>, [x1, #56]
    ldr x<right_141>, [x2, #56]
    mul x<lo_142>, x<left_140>, x<right_141>
    umulh x<hi_143>, x<left_140>, x<right_141>
    adds x9, x9, x<lo_142>
    adcs x10, x10, x<hi_143>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_144>, [x1, #64]
    ldr x<right_145>, [x2, #48]
    mul x<lo_146>, x<left_144>, x<right_145>
    umulh x<hi_147>, x<left_144>, x<right_145>
    adds x9, x9, x<lo_146>
    adcs x10, x10, x<hi_147>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_148>, [x1, #72]
    ldr x<right_149>, [x2, #40]
    mul x<lo_150>, x<left_148>, x<right_149>
    umulh x<hi_151>, x<left_148>, x<right_149>
    adds x9, x9, x<lo_150>
    adcs x10, x10, x<hi_151>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_152>, [x1, #80]
    ldr x<right_153>, [x2, #32]
    mul x<lo_154>, x<left_152>, x<right_153>
    umulh x<hi_155>, x<left_152>, x<right_153>
    adds x9, x9, x<lo_154>
    adcs x10, x10, x<hi_155>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_156>, [x1, #88]
    ldr x<right_157>, [x2, #24]
    mul x<lo_158>, x<left_156>, x<right_157>
    umulh x<hi_159>, x<left_156>, x<right_157>
    adds x9, x9, x<lo_158>
    adcs x10, x10, x<hi_159>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_160>, [x1, #96]
    ldr x<right_161>, [x2, #16]
    mul x<lo_162>, x<left_160>, x<right_161>
    umulh x<hi_163>, x<left_160>, x<right_161>
    adds x9, x9, x<lo_162>
    adcs x10, x10, x<hi_163>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_164>, [x1, #104]
    ldr x<right_165>, [x2, #8]
    mul x<lo_166>, x<left_164>, x<right_165>
    umulh x<hi_167>, x<left_164>, x<right_165>
    adds x9, x9, x<lo_166>
    adcs x10, x10, x<hi_167>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    ldr x<left_168>, [x1, #112]
    ldr x<right_169>, [x2, #0]
    mul x<lo_170>, x<left_168>, x<right_169>
    umulh x<hi_171>, x<left_168>, x<right_169>
    adds x9, x9, x<lo_170>
    adcs x10, x10, x<hi_171>
    adc x<carry_high_111>, x<carry_high_111>, xzr
    str x9, [x3, #880]
    mov x9, x10
    mov x10, x<carry_high_111>
    mov x<carry_high_172>, #0
    ldr x<left_173>, [x1, #0]
    ldr x<right_174>, [x2, #120]
    mul x<lo_175>, x<left_173>, x<right_174>
    umulh x<hi_176>, x<left_173>, x<right_174>
    adds x9, x9, x<lo_175>
    adcs x10, x10, x<hi_176>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_177>, [x1, #8]
    ldr x<right_178>, [x2, #112]
    mul x<lo_179>, x<left_177>, x<right_178>
    umulh x<hi_180>, x<left_177>, x<right_178>
    adds x9, x9, x<lo_179>
    adcs x10, x10, x<hi_180>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_181>, [x1, #16]
    ldr x<right_182>, [x2, #104]
    mul x<lo_183>, x<left_181>, x<right_182>
    umulh x<hi_184>, x<left_181>, x<right_182>
    adds x9, x9, x<lo_183>
    adcs x10, x10, x<hi_184>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_185>, [x1, #24]
    ldr x<right_186>, [x2, #96]
    mul x<lo_187>, x<left_185>, x<right_186>
    umulh x<hi_188>, x<left_185>, x<right_186>
    adds x9, x9, x<lo_187>
    adcs x10, x10, x<hi_188>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_189>, [x1, #32]
    ldr x<right_190>, [x2, #88]
    mul x<lo_191>, x<left_189>, x<right_190>
    umulh x<hi_192>, x<left_189>, x<right_190>
    adds x9, x9, x<lo_191>
    adcs x10, x10, x<hi_192>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_193>, [x1, #40]
    ldr x<right_194>, [x2, #80]
    mul x<lo_195>, x<left_193>, x<right_194>
    umulh x<hi_196>, x<left_193>, x<right_194>
    adds x9, x9, x<lo_195>
    adcs x10, x10, x<hi_196>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_197>, [x1, #48]
    ldr x<right_198>, [x2, #72]
    mul x<lo_199>, x<left_197>, x<right_198>
    umulh x<hi_200>, x<left_197>, x<right_198>
    adds x9, x9, x<lo_199>
    adcs x10, x10, x<hi_200>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_201>, [x1, #56]
    ldr x<right_202>, [x2, #64]
    mul x<lo_203>, x<left_201>, x<right_202>
    umulh x<hi_204>, x<left_201>, x<right_202>
    adds x9, x9, x<lo_203>
    adcs x10, x10, x<hi_204>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_205>, [x1, #64]
    ldr x<right_206>, [x2, #56]
    mul x<lo_207>, x<left_205>, x<right_206>
    umulh x<hi_208>, x<left_205>, x<right_206>
    adds x9, x9, x<lo_207>
    adcs x10, x10, x<hi_208>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_209>, [x1, #72]
    ldr x<right_210>, [x2, #48]
    mul x<lo_211>, x<left_209>, x<right_210>
    umulh x<hi_212>, x<left_209>, x<right_210>
    adds x9, x9, x<lo_211>
    adcs x10, x10, x<hi_212>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_213>, [x1, #80]
    ldr x<right_214>, [x2, #40]
    mul x<lo_215>, x<left_213>, x<right_214>
    umulh x<hi_216>, x<left_213>, x<right_214>
    adds x9, x9, x<lo_215>
    adcs x10, x10, x<hi_216>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_217>, [x1, #88]
    ldr x<right_218>, [x2, #32]
    mul x<lo_219>, x<left_217>, x<right_218>
    umulh x<hi_220>, x<left_217>, x<right_218>
    adds x9, x9, x<lo_219>
    adcs x10, x10, x<hi_220>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_221>, [x1, #96]
    ldr x<right_222>, [x2, #24]
    mul x<lo_223>, x<left_221>, x<right_222>
    umulh x<hi_224>, x<left_221>, x<right_222>
    adds x9, x9, x<lo_223>
    adcs x10, x10, x<hi_224>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_225>, [x1, #104]
    ldr x<right_226>, [x2, #16]
    mul x<lo_227>, x<left_225>, x<right_226>
    umulh x<hi_228>, x<left_225>, x<right_226>
    adds x9, x9, x<lo_227>
    adcs x10, x10, x<hi_228>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_229>, [x1, #112]
    ldr x<right_230>, [x2, #8]
    mul x<lo_231>, x<left_229>, x<right_230>
    umulh x<hi_232>, x<left_229>, x<right_230>
    adds x9, x9, x<lo_231>
    adcs x10, x10, x<hi_232>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_233>, [x1, #120]
    ldr x<right_234>, [x2, #0]
    mul x<lo_235>, x<left_233>, x<right_234>
    umulh x<hi_236>, x<left_233>, x<right_234>
    adds x9, x9, x<lo_235>
    adcs x10, x10, x<hi_236>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    str x9, [x3, #888]
    mov x9, x10
    mov x10, x<carry_high_172>
slothy_zone2_end:

    // Fused low layers and products at byte 128.
slothy_zone3_begin:
    // Alternate independent transform and residual instructions.
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_work_128]
    mov x<carry_high_1>, #0
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_work_160]
    ldr x<left_2>, [x1, #8]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #128]
    ldr x<right_3>, [x2, #120]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #160]
    mul x<lo_4>, x<left_2>, x<right_3>
    zip1 v<zip1_9>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    umulh x<hi_5>, x<left_2>, x<right_3>
    zip2 v<zip2_10>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    adds x9, x9, x<lo_4>
    zip1 v<zip1_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    adcs x10, x10, x<hi_5>
    zip2 v<zip2_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    zip1 v<zip1_13>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    ldr x<left_6>, [x1, #16]
    zip2 v<zip2_14>.2d, v<zip1_9>.2d, v<zip1_11>.2d
    ldr x<right_7>, [x2, #112]
    zip1 v<zip1_15>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    mul x<lo_8>, x<left_6>, x<right_7>
    zip2 v<zip2_16>.2d, v<zip2_10>.2d, v<zip2_12>.2d
    umulh x<hi_9>, x<left_6>, x<right_7>
    add v<add_17>.4s, v<zip1_13>.4s, v<zip1_15>.4s
    adds x9, x9, x<lo_8>
    add v<add_18>.4s, v<zip2_14>.4s, v<zip2_16>.4s
    adcs x10, x10, x<hi_9>
    sub v<sub_19>.4s, v<zip1_13>.4s, v<zip1_15>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_20>.4s, v<zip2_14>.4s, v<zip2_16>.4s
    ldr x<left_10>, [x1, #24]
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #32]
    ldr x<right_11>, [x2, #104]
    mul v<root4_product_23>.4s, v<sub_20>.4s, v<load_lo_21>.s[1]
    mul x<lo_12>, x<left_10>, x<right_11>
    sqrdmulh v<root4_quotient_24>.4s, v<sub_20>.4s, v<load_hi_22>.s[1]
    umulh x<hi_13>, x<left_10>, x<right_11>
    mls v<root4_product_23>.4s, v<root4_quotient_24>.4s, v28.4s
    adds x9, x9, x<lo_12>
    add v<add_25>.4s, v<add_17>.4s, v<add_18>.4s
    adcs x10, x10, x<hi_13>
    sub v<sub_26>.4s, v<add_17>.4s, v<add_18>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    add v<add_27>.4s, v<sub_19>.4s, v<root4_product_23>.4s
    ldr x<left_14>, [x1, #32]
    sub v<sub_28>.4s, v<sub_19>.4s, v<root4_product_23>.4s
    ldr x<right_15>, [x2, #96]
    zip1 v<zip1_29>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul x<lo_16>, x<left_14>, x<right_15>
    zip2 v<zip2_30>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    umulh x<hi_17>, x<left_14>, x<right_15>
    zip1 v<zip1_31>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    adds x9, x9, x<lo_16>
    zip2 v<zip2_32>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    adcs x10, x10, x<hi_17>
    zip1 v<zip1_33>.2d, v<zip1_29>.2d, v<zip1_31>.2d
    adc x<carry_high_1>, x<carry_high_1>, xzr
    zip2 v<zip2_34>.2d, v<zip1_29>.2d, v<zip1_31>.2d
    ldr x<left_18>, [x1, #40]
    zip1 v<zip1_35>.2d, v<zip2_30>.2d, v<zip2_32>.2d
    ldr x<right_19>, [x2, #88]
    zip2 v<zip2_36>.2d, v<zip2_30>.2d, v<zip2_32>.2d
    mul x<lo_20>, x<left_18>, x<right_19>
    add v<add_37>.4s, v<zip1_33>.4s, v<zip1_35>.4s
    umulh x<hi_21>, x<left_18>, x<right_19>
    add v<add_38>.4s, v<zip2_34>.4s, v<zip2_36>.4s
    adds x9, x9, x<lo_20>
    sub v<sub_39>.4s, v<zip1_33>.4s, v<zip1_35>.4s
    adcs x10, x10, x<hi_21>
    sub v<sub_40>.4s, v<zip2_34>.4s, v<zip2_36>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    mul v<root4_product_41>.4s, v<sub_40>.4s, v<load_lo_21>.s[1]
    ldr x<left_22>, [x1, #48]
    sqrdmulh v<root4_quotient_42>.4s, v<sub_40>.4s, v<load_hi_22>.s[1]
    ldr x<right_23>, [x2, #80]
    mls v<root4_product_41>.4s, v<root4_quotient_42>.4s, v28.4s
    mul x<lo_24>, x<left_22>, x<right_23>
    add v<add_43>.4s, v<add_37>.4s, v<add_38>.4s
    umulh x<hi_25>, x<left_22>, x<right_23>
    sub v<sub_44>.4s, v<add_37>.4s, v<add_38>.4s
    adds x9, x9, x<lo_24>
    add v<add_45>.4s, v<sub_39>.4s, v<root4_product_41>.4s
    adcs x10, x10, x<hi_25>
    sub v<sub_46>.4s, v<sub_39>.4s, v<root4_product_41>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    srshr v<center_quotient_47>.4s, v<add_43>.4s, #23
    ldr x<left_26>, [x1, #56]
    mls v<add_43>.4s, v<center_quotient_47>.4s, v28.4s
    ldr x<right_27>, [x2, #72]
    sqdmulh v<sqdmulh_48>.4s, v<add_25>.4s, v<add_43>.4s
    mul x<lo_28>, x<left_26>, x<right_27>
    mul v<mul_49>.4s, v<add_43>.4s, v29.4s
    umulh x<hi_29>, x<left_26>, x<right_27>
    mul v<mul_50>.4s, v<mul_49>.4s, v<add_25>.4s
    adds x9, x9, x<lo_28>
    sqdmulh v<sqdmulh_51>.4s, v<mul_50>.4s, v28.4s
    adcs x10, x10, x<hi_29>
    sub v<sub_52>.4s, v<sqdmulh_48>.4s, v<sqdmulh_51>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sshr v<montgomery_product_53>.4s, v<sub_52>.4s, #1
    ldr x<left_30>, [x1, #64]
    srshr v<center_quotient_54>.4s, v<sub_44>.4s, #23
    ldr x<right_31>, [x2, #64]
    mls v<sub_44>.4s, v<center_quotient_54>.4s, v28.4s
    mul x<lo_32>, x<left_30>, x<right_31>
    sqdmulh v<sqdmulh_55>.4s, v<sub_26>.4s, v<sub_44>.4s
    umulh x<hi_33>, x<left_30>, x<right_31>
    mul v<mul_56>.4s, v<sub_44>.4s, v29.4s
    adds x9, x9, x<lo_32>
    mul v<mul_57>.4s, v<mul_56>.4s, v<sub_26>.4s
    adcs x10, x10, x<hi_33>
    sqdmulh v<sqdmulh_58>.4s, v<mul_57>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_59>.4s, v<sqdmulh_55>.4s, v<sqdmulh_58>.4s
    ldr x<left_34>, [x1, #72]
    sshr v<montgomery_product_60>.4s, v<sub_59>.4s, #1
    ldr x<right_35>, [x2, #56]
    srshr v<center_quotient_61>.4s, v<add_45>.4s, #23
    mul x<lo_36>, x<left_34>, x<right_35>
    mls v<add_45>.4s, v<center_quotient_61>.4s, v28.4s
    umulh x<hi_37>, x<left_34>, x<right_35>
    sqdmulh v<sqdmulh_62>.4s, v<add_27>.4s, v<add_45>.4s
    adds x9, x9, x<lo_36>
    mul v<mul_63>.4s, v<add_45>.4s, v29.4s
    adcs x10, x10, x<hi_37>
    mul v<mul_64>.4s, v<mul_63>.4s, v<add_27>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sqdmulh v<sqdmulh_65>.4s, v<mul_64>.4s, v28.4s
    ldr x<left_38>, [x1, #80]
    sub v<sub_66>.4s, v<sqdmulh_62>.4s, v<sqdmulh_65>.4s
    ldr x<right_39>, [x2, #48]
    sshr v<montgomery_product_67>.4s, v<sub_66>.4s, #1
    mul x<lo_40>, x<left_38>, x<right_39>
    srshr v<center_quotient_68>.4s, v<sub_46>.4s, #23
    umulh x<hi_41>, x<left_38>, x<right_39>
    mls v<sub_46>.4s, v<center_quotient_68>.4s, v28.4s
    adds x9, x9, x<lo_40>
    sqdmulh v<sqdmulh_69>.4s, v<sub_28>.4s, v<sub_46>.4s
    adcs x10, x10, x<hi_41>
    mul v<mul_70>.4s, v<sub_46>.4s, v29.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    mul v<mul_71>.4s, v<mul_70>.4s, v<sub_28>.4s
    ldr x<left_42>, [x1, #88]
    sqdmulh v<sqdmulh_72>.4s, v<mul_71>.4s, v28.4s
    ldr x<right_43>, [x2, #40]
    sub v<sub_73>.4s, v<sqdmulh_69>.4s, v<sqdmulh_72>.4s
    mul x<lo_44>, x<left_42>, x<right_43>
    sshr v<montgomery_product_74>.4s, v<sub_73>.4s, #1
    umulh x<hi_45>, x<left_42>, x<right_43>
    add v<add_75>.4s, v<montgomery_product_53>.4s, v<montgomery_product_60>.4s
    adds x9, x9, x<lo_44>
    sub v<sub_76>.4s, v<montgomery_product_53>.4s, v<montgomery_product_60>.4s
    adcs x10, x10, x<hi_45>
    add v<add_77>.4s, v<montgomery_product_67>.4s, v<montgomery_product_74>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_78>.4s, v<montgomery_product_67>.4s, v<montgomery_product_74>.4s
    ldr x<left_46>, [x1, #96]
    ldp q<load_lo_79>, q<load_hi_80>, [x7, #32]
    ldr x<right_47>, [x2, #32]
    mul v<root4_product_81>.4s, v<sub_78>.4s, v<load_lo_79>.s[1]
    mul x<lo_48>, x<left_46>, x<right_47>
    sqrdmulh v<root4_quotient_82>.4s, v<sub_78>.4s, v<load_hi_80>.s[1]
    umulh x<hi_49>, x<left_46>, x<right_47>
    mls v<root4_product_81>.4s, v<root4_quotient_82>.4s, v28.4s
    adds x9, x9, x<lo_48>
    add v<add_83>.4s, v<add_75>.4s, v<add_77>.4s
    adcs x10, x10, x<hi_49>
    add v<add_84>.4s, v<sub_76>.4s, v<root4_product_81>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_85>.4s, v<add_75>.4s, v<add_77>.4s
    ldr x<left_50>, [x1, #104]
    sub v<sub_86>.4s, v<sub_76>.4s, v<root4_product_81>.4s
    ldr x<right_51>, [x2, #24]
    zip1 v<zip1_87>.4s, v<add_83>.4s, v<add_84>.4s
    mul x<lo_52>, x<left_50>, x<right_51>
    zip2 v<zip2_88>.4s, v<add_83>.4s, v<add_84>.4s
    umulh x<hi_53>, x<left_50>, x<right_51>
    zip1 v<zip1_89>.4s, v<sub_85>.4s, v<sub_86>.4s
    adds x9, x9, x<lo_52>
    zip2 v<zip2_90>.4s, v<sub_85>.4s, v<sub_86>.4s
    adcs x10, x10, x<hi_53>
    zip1 v<zip1_91>.2d, v<zip1_87>.2d, v<zip1_89>.2d
    adc x<carry_high_1>, x<carry_high_1>, xzr
    zip2 v<zip2_92>.2d, v<zip1_87>.2d, v<zip1_89>.2d
    ldr x<left_54>, [x1, #112]
    zip1 v<zip1_93>.2d, v<zip2_88>.2d, v<zip2_90>.2d
    ldr x<right_55>, [x2, #16]
    zip2 v<zip2_94>.2d, v<zip2_88>.2d, v<zip2_90>.2d
    mul x<lo_56>, x<left_54>, x<right_55>
    stp q<zip1_91>, q<zip2_92>, [x3, #128] // @slothy:writes=[ntt_work_128]
    umulh x<hi_57>, x<left_54>, x<right_55>
    stp q<zip1_93>, q<zip2_94>, [x3, #160] // @slothy:writes=[ntt_work_160]
    adds x9, x9, x<lo_56>
    ldp q<load_lo_95>, q<load_hi_96>, [x3, #192] // @slothy:reads=[ntt_work_192]
    adcs x10, x10, x<hi_57>
    ldp q<load_lo_97>, q<load_hi_98>, [x3, #224] // @slothy:reads=[ntt_work_224]
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldp q<load_lo_99>, q<load_hi_100>, [x8, #192]
    ldr x<left_58>, [x1, #120]
    ldp q<load_lo_101>, q<load_hi_102>, [x8, #224]
    ldr x<right_59>, [x2, #8]
    zip1 v<zip1_103>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul x<lo_60>, x<left_58>, x<right_59>
    zip2 v<zip2_104>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    umulh x<hi_61>, x<left_58>, x<right_59>
    zip1 v<zip1_105>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    adds x9, x9, x<lo_60>
    zip2 v<zip2_106>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    adcs x10, x10, x<hi_61>
    zip1 v<zip1_107>.2d, v<zip1_103>.2d, v<zip1_105>.2d
    adc x<carry_high_1>, x<carry_high_1>, xzr
    zip2 v<zip2_108>.2d, v<zip1_103>.2d, v<zip1_105>.2d
    str x9, [x3, #896]
    zip1 v<zip1_109>.2d, v<zip2_104>.2d, v<zip2_106>.2d
    mov x9, x10
    zip2 v<zip2_110>.2d, v<zip2_104>.2d, v<zip2_106>.2d
    mov x10, x<carry_high_1>
    add v<add_111>.4s, v<zip1_107>.4s, v<zip1_109>.4s
    mov x<carry_high_62>, #0
    add v<add_112>.4s, v<zip2_108>.4s, v<zip2_110>.4s
    ldr x<left_63>, [x1, #16]
    sub v<sub_113>.4s, v<zip1_107>.4s, v<zip1_109>.4s
    ldr x<right_64>, [x2, #120]
    sub v<sub_114>.4s, v<zip2_108>.4s, v<zip2_110>.4s
    mul x<lo_65>, x<left_63>, x<right_64>
    mul v<root4_product_115>.4s, v<sub_114>.4s, v<load_lo_21>.s[1]
    umulh x<hi_66>, x<left_63>, x<right_64>
    sqrdmulh v<root4_quotient_116>.4s, v<sub_114>.4s, v<load_hi_22>.s[1]
    adds x9, x9, x<lo_65>
    mls v<root4_product_115>.4s, v<root4_quotient_116>.4s, v28.4s
    adcs x10, x10, x<hi_66>
    add v<add_117>.4s, v<add_111>.4s, v<add_112>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    sub v<sub_118>.4s, v<add_111>.4s, v<add_112>.4s
    ldr x<left_67>, [x1, #24]
    add v<add_119>.4s, v<sub_113>.4s, v<root4_product_115>.4s
    ldr x<right_68>, [x2, #112]
    sub v<sub_120>.4s, v<sub_113>.4s, v<root4_product_115>.4s
    mul x<lo_69>, x<left_67>, x<right_68>
    zip1 v<zip1_121>.4s, v<load_lo_99>.4s, v<load_hi_100>.4s
    umulh x<hi_70>, x<left_67>, x<right_68>
    zip2 v<zip2_122>.4s, v<load_lo_99>.4s, v<load_hi_100>.4s
    adds x9, x9, x<lo_69>
    zip1 v<zip1_123>.4s, v<load_lo_101>.4s, v<load_hi_102>.4s
    adcs x10, x10, x<hi_70>
    zip2 v<zip2_124>.4s, v<load_lo_101>.4s, v<load_hi_102>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    zip1 v<zip1_125>.2d, v<zip1_121>.2d, v<zip1_123>.2d
    ldr x<left_71>, [x1, #32]
    zip2 v<zip2_126>.2d, v<zip1_121>.2d, v<zip1_123>.2d
    ldr x<right_72>, [x2, #104]
    zip1 v<zip1_127>.2d, v<zip2_122>.2d, v<zip2_124>.2d
    mul x<lo_73>, x<left_71>, x<right_72>
    zip2 v<zip2_128>.2d, v<zip2_122>.2d, v<zip2_124>.2d
    umulh x<hi_74>, x<left_71>, x<right_72>
    add v<add_129>.4s, v<zip1_125>.4s, v<zip1_127>.4s
    adds x9, x9, x<lo_73>
    add v<add_130>.4s, v<zip2_126>.4s, v<zip2_128>.4s
    adcs x10, x10, x<hi_74>
    sub v<sub_131>.4s, v<zip1_125>.4s, v<zip1_127>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    sub v<sub_132>.4s, v<zip2_126>.4s, v<zip2_128>.4s
    ldr x<left_75>, [x1, #40]
    mul v<root4_product_133>.4s, v<sub_132>.4s, v<load_lo_21>.s[1]
    ldr x<right_76>, [x2, #96]
    sqrdmulh v<root4_quotient_134>.4s, v<sub_132>.4s, v<load_hi_22>.s[1]
    mul x<lo_77>, x<left_75>, x<right_76>
    mls v<root4_product_133>.4s, v<root4_quotient_134>.4s, v28.4s
    umulh x<hi_78>, x<left_75>, x<right_76>
    add v<add_135>.4s, v<add_129>.4s, v<add_130>.4s
    adds x9, x9, x<lo_77>
    sub v<sub_136>.4s, v<add_129>.4s, v<add_130>.4s
    adcs x10, x10, x<hi_78>
    add v<add_137>.4s, v<sub_131>.4s, v<root4_product_133>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    sub v<sub_138>.4s, v<sub_131>.4s, v<root4_product_133>.4s
    ldr x<left_79>, [x1, #48]
    srshr v<center_quotient_139>.4s, v<add_135>.4s, #23
    ldr x<right_80>, [x2, #88]
    mls v<add_135>.4s, v<center_quotient_139>.4s, v28.4s
    mul x<lo_81>, x<left_79>, x<right_80>
    sqdmulh v<sqdmulh_140>.4s, v<add_117>.4s, v<add_135>.4s
    umulh x<hi_82>, x<left_79>, x<right_80>
    mul v<mul_141>.4s, v<add_135>.4s, v29.4s
    adds x9, x9, x<lo_81>
    mul v<mul_142>.4s, v<mul_141>.4s, v<add_117>.4s
    adcs x10, x10, x<hi_82>
    sqdmulh v<sqdmulh_143>.4s, v<mul_142>.4s, v28.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    sub v<sub_144>.4s, v<sqdmulh_140>.4s, v<sqdmulh_143>.4s
    ldr x<left_83>, [x1, #56]
    sshr v<montgomery_product_145>.4s, v<sub_144>.4s, #1
    ldr x<right_84>, [x2, #80]
    srshr v<center_quotient_146>.4s, v<sub_136>.4s, #23
    mul x<lo_85>, x<left_83>, x<right_84>
    mls v<sub_136>.4s, v<center_quotient_146>.4s, v28.4s
    umulh x<hi_86>, x<left_83>, x<right_84>
    sqdmulh v<sqdmulh_147>.4s, v<sub_118>.4s, v<sub_136>.4s
    adds x9, x9, x<lo_85>
    mul v<mul_148>.4s, v<sub_136>.4s, v29.4s
    adcs x10, x10, x<hi_86>
    mul v<mul_149>.4s, v<mul_148>.4s, v<sub_118>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    sqdmulh v<sqdmulh_150>.4s, v<mul_149>.4s, v28.4s
    ldr x<left_87>, [x1, #64]
    sub v<sub_151>.4s, v<sqdmulh_147>.4s, v<sqdmulh_150>.4s
    ldr x<right_88>, [x2, #72]
    sshr v<montgomery_product_152>.4s, v<sub_151>.4s, #1
    mul x<lo_89>, x<left_87>, x<right_88>
    srshr v<center_quotient_153>.4s, v<add_137>.4s, #23
    umulh x<hi_90>, x<left_87>, x<right_88>
    mls v<add_137>.4s, v<center_quotient_153>.4s, v28.4s
    adds x9, x9, x<lo_89>
    sqdmulh v<sqdmulh_154>.4s, v<add_119>.4s, v<add_137>.4s
    adcs x10, x10, x<hi_90>
    mul v<mul_155>.4s, v<add_137>.4s, v29.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    mul v<mul_156>.4s, v<mul_155>.4s, v<add_119>.4s
    ldr x<left_91>, [x1, #72]
    sqdmulh v<sqdmulh_157>.4s, v<mul_156>.4s, v28.4s
    ldr x<right_92>, [x2, #64]
    sub v<sub_158>.4s, v<sqdmulh_154>.4s, v<sqdmulh_157>.4s
    mul x<lo_93>, x<left_91>, x<right_92>
    sshr v<montgomery_product_159>.4s, v<sub_158>.4s, #1
    umulh x<hi_94>, x<left_91>, x<right_92>
    srshr v<center_quotient_160>.4s, v<sub_138>.4s, #23
    adds x9, x9, x<lo_93>
    mls v<sub_138>.4s, v<center_quotient_160>.4s, v28.4s
    adcs x10, x10, x<hi_94>
    sqdmulh v<sqdmulh_161>.4s, v<sub_120>.4s, v<sub_138>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    mul v<mul_162>.4s, v<sub_138>.4s, v29.4s
    ldr x<left_95>, [x1, #80]
    mul v<mul_163>.4s, v<mul_162>.4s, v<sub_120>.4s
    ldr x<right_96>, [x2, #56]
    sqdmulh v<sqdmulh_164>.4s, v<mul_163>.4s, v28.4s
    mul x<lo_97>, x<left_95>, x<right_96>
    sub v<sub_165>.4s, v<sqdmulh_161>.4s, v<sqdmulh_164>.4s
    umulh x<hi_98>, x<left_95>, x<right_96>
    sshr v<montgomery_product_166>.4s, v<sub_165>.4s, #1
    adds x9, x9, x<lo_97>
    add v<add_167>.4s, v<montgomery_product_145>.4s, v<montgomery_product_152>.4s
    adcs x10, x10, x<hi_98>
    sub v<sub_168>.4s, v<montgomery_product_145>.4s, v<montgomery_product_152>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    add v<add_169>.4s, v<montgomery_product_159>.4s, v<montgomery_product_166>.4s
    ldr x<left_99>, [x1, #88]
    sub v<sub_170>.4s, v<montgomery_product_159>.4s, v<montgomery_product_166>.4s
    ldr x<right_100>, [x2, #48]
    mul v<root4_product_171>.4s, v<sub_170>.4s, v<load_lo_79>.s[1]
    mul x<lo_101>, x<left_99>, x<right_100>
    sqrdmulh v<root4_quotient_172>.4s, v<sub_170>.4s, v<load_hi_80>.s[1]
    umulh x<hi_102>, x<left_99>, x<right_100>
    mls v<root4_product_171>.4s, v<root4_quotient_172>.4s, v28.4s
    adds x9, x9, x<lo_101>
    add v<add_173>.4s, v<add_167>.4s, v<add_169>.4s
    adcs x10, x10, x<hi_102>
    add v<add_174>.4s, v<sub_168>.4s, v<root4_product_171>.4s
    adc x<carry_high_62>, x<carry_high_62>, xzr
    sub v<sub_175>.4s, v<add_167>.4s, v<add_169>.4s
    ldr x<left_103>, [x1, #96]
    sub v<sub_176>.4s, v<sub_168>.4s, v<root4_product_171>.4s
    ldr x<right_104>, [x2, #40]
    zip1 v<zip1_177>.4s, v<add_173>.4s, v<add_174>.4s
    mul x<lo_105>, x<left_103>, x<right_104>
    zip2 v<zip2_178>.4s, v<add_173>.4s, v<add_174>.4s
    umulh x<hi_106>, x<left_103>, x<right_104>
    zip1 v<zip1_179>.4s, v<sub_175>.4s, v<sub_176>.4s
    adds x9, x9, x<lo_105>
    zip2 v<zip2_180>.4s, v<sub_175>.4s, v<sub_176>.4s
    adcs x10, x10, x<hi_106>
    zip1 v<zip1_181>.2d, v<zip1_177>.2d, v<zip1_179>.2d
    adc x<carry_high_62>, x<carry_high_62>, xzr
    zip2 v<zip2_182>.2d, v<zip1_177>.2d, v<zip1_179>.2d
    ldr x<left_107>, [x1, #104]
    zip1 v<zip1_183>.2d, v<zip2_178>.2d, v<zip2_180>.2d
    ldr x<right_108>, [x2, #32]
    zip2 v<zip2_184>.2d, v<zip2_178>.2d, v<zip2_180>.2d
    mul x<lo_109>, x<left_107>, x<right_108>
    stp q<zip1_181>, q<zip2_182>, [x3, #192] // @slothy:writes=[ntt_work_192]
    umulh x<hi_110>, x<left_107>, x<right_108>
    stp q<zip1_183>, q<zip2_184>, [x3, #224] // @slothy:writes=[ntt_work_224]
    adds x9, x9, x<lo_109>
    adcs x10, x10, x<hi_110>
    adc x<carry_high_62>, x<carry_high_62>, xzr
    ldr x<left_111>, [x1, #112]
    ldr x<right_112>, [x2, #24]
    mul x<lo_113>, x<left_111>, x<right_112>
    umulh x<hi_114>, x<left_111>, x<right_112>
    adds x9, x9, x<lo_113>
    adcs x10, x10, x<hi_114>
    adc x<carry_high_62>, x<carry_high_62>, xzr
    ldr x<left_115>, [x1, #120]
    ldr x<right_116>, [x2, #16]
    mul x<lo_117>, x<left_115>, x<right_116>
    umulh x<hi_118>, x<left_115>, x<right_116>
    adds x9, x9, x<lo_117>
    adcs x10, x10, x<hi_118>
    adc x<carry_high_62>, x<carry_high_62>, xzr
    str x9, [x3, #904]
    mov x9, x10
    mov x10, x<carry_high_62>
    mov x<carry_high_119>, #0
    ldr x<left_120>, [x1, #24]
    ldr x<right_121>, [x2, #120]
    mul x<lo_122>, x<left_120>, x<right_121>
    umulh x<hi_123>, x<left_120>, x<right_121>
    adds x9, x9, x<lo_122>
    adcs x10, x10, x<hi_123>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_124>, [x1, #32]
    ldr x<right_125>, [x2, #112]
    mul x<lo_126>, x<left_124>, x<right_125>
    umulh x<hi_127>, x<left_124>, x<right_125>
    adds x9, x9, x<lo_126>
    adcs x10, x10, x<hi_127>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_128>, [x1, #40]
    ldr x<right_129>, [x2, #104]
    mul x<lo_130>, x<left_128>, x<right_129>
    umulh x<hi_131>, x<left_128>, x<right_129>
    adds x9, x9, x<lo_130>
    adcs x10, x10, x<hi_131>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_132>, [x1, #48]
    ldr x<right_133>, [x2, #96]
    mul x<lo_134>, x<left_132>, x<right_133>
    umulh x<hi_135>, x<left_132>, x<right_133>
    adds x9, x9, x<lo_134>
    adcs x10, x10, x<hi_135>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_136>, [x1, #56]
    ldr x<right_137>, [x2, #88]
    mul x<lo_138>, x<left_136>, x<right_137>
    umulh x<hi_139>, x<left_136>, x<right_137>
    adds x9, x9, x<lo_138>
    adcs x10, x10, x<hi_139>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_140>, [x1, #64]
    ldr x<right_141>, [x2, #80]
    mul x<lo_142>, x<left_140>, x<right_141>
    umulh x<hi_143>, x<left_140>, x<right_141>
    adds x9, x9, x<lo_142>
    adcs x10, x10, x<hi_143>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_144>, [x1, #72]
    ldr x<right_145>, [x2, #72]
    mul x<lo_146>, x<left_144>, x<right_145>
    umulh x<hi_147>, x<left_144>, x<right_145>
    adds x9, x9, x<lo_146>
    adcs x10, x10, x<hi_147>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_148>, [x1, #80]
    ldr x<right_149>, [x2, #64]
    mul x<lo_150>, x<left_148>, x<right_149>
    umulh x<hi_151>, x<left_148>, x<right_149>
    adds x9, x9, x<lo_150>
    adcs x10, x10, x<hi_151>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_152>, [x1, #88]
    ldr x<right_153>, [x2, #56]
    mul x<lo_154>, x<left_152>, x<right_153>
    umulh x<hi_155>, x<left_152>, x<right_153>
    adds x9, x9, x<lo_154>
    adcs x10, x10, x<hi_155>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_156>, [x1, #96]
    ldr x<right_157>, [x2, #48]
    mul x<lo_158>, x<left_156>, x<right_157>
    umulh x<hi_159>, x<left_156>, x<right_157>
    adds x9, x9, x<lo_158>
    adcs x10, x10, x<hi_159>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_160>, [x1, #104]
    ldr x<right_161>, [x2, #40]
    mul x<lo_162>, x<left_160>, x<right_161>
    umulh x<hi_163>, x<left_160>, x<right_161>
    adds x9, x9, x<lo_162>
    adcs x10, x10, x<hi_163>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_164>, [x1, #112]
    ldr x<right_165>, [x2, #32]
    mul x<lo_166>, x<left_164>, x<right_165>
    umulh x<hi_167>, x<left_164>, x<right_165>
    adds x9, x9, x<lo_166>
    adcs x10, x10, x<hi_167>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    ldr x<left_168>, [x1, #120]
    ldr x<right_169>, [x2, #24]
    mul x<lo_170>, x<left_168>, x<right_169>
    umulh x<hi_171>, x<left_168>, x<right_169>
    adds x9, x9, x<lo_170>
    adcs x10, x10, x<hi_171>
    adc x<carry_high_119>, x<carry_high_119>, xzr
    str x9, [x3, #912]
    mov x9, x10
    mov x10, x<carry_high_119>
    mov x<carry_high_172>, #0
    ldr x<left_173>, [x1, #32]
    ldr x<right_174>, [x2, #120]
    mul x<lo_175>, x<left_173>, x<right_174>
    umulh x<hi_176>, x<left_173>, x<right_174>
    adds x9, x9, x<lo_175>
    adcs x10, x10, x<hi_176>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_177>, [x1, #40]
    ldr x<right_178>, [x2, #112]
    mul x<lo_179>, x<left_177>, x<right_178>
    umulh x<hi_180>, x<left_177>, x<right_178>
    adds x9, x9, x<lo_179>
    adcs x10, x10, x<hi_180>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_181>, [x1, #48]
    ldr x<right_182>, [x2, #104]
    mul x<lo_183>, x<left_181>, x<right_182>
    umulh x<hi_184>, x<left_181>, x<right_182>
    adds x9, x9, x<lo_183>
    adcs x10, x10, x<hi_184>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_185>, [x1, #56]
    ldr x<right_186>, [x2, #96]
    mul x<lo_187>, x<left_185>, x<right_186>
    umulh x<hi_188>, x<left_185>, x<right_186>
    adds x9, x9, x<lo_187>
    adcs x10, x10, x<hi_188>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_189>, [x1, #64]
    ldr x<right_190>, [x2, #88]
    mul x<lo_191>, x<left_189>, x<right_190>
    umulh x<hi_192>, x<left_189>, x<right_190>
    adds x9, x9, x<lo_191>
    adcs x10, x10, x<hi_192>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_193>, [x1, #72]
    ldr x<right_194>, [x2, #80]
    mul x<lo_195>, x<left_193>, x<right_194>
    umulh x<hi_196>, x<left_193>, x<right_194>
    adds x9, x9, x<lo_195>
    adcs x10, x10, x<hi_196>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_197>, [x1, #80]
    ldr x<right_198>, [x2, #72]
    mul x<lo_199>, x<left_197>, x<right_198>
    umulh x<hi_200>, x<left_197>, x<right_198>
    adds x9, x9, x<lo_199>
    adcs x10, x10, x<hi_200>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_201>, [x1, #88]
    ldr x<right_202>, [x2, #64]
    mul x<lo_203>, x<left_201>, x<right_202>
    umulh x<hi_204>, x<left_201>, x<right_202>
    adds x9, x9, x<lo_203>
    adcs x10, x10, x<hi_204>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_205>, [x1, #96]
    ldr x<right_206>, [x2, #56]
    mul x<lo_207>, x<left_205>, x<right_206>
    umulh x<hi_208>, x<left_205>, x<right_206>
    adds x9, x9, x<lo_207>
    adcs x10, x10, x<hi_208>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_209>, [x1, #104]
    ldr x<right_210>, [x2, #48]
    mul x<lo_211>, x<left_209>, x<right_210>
    umulh x<hi_212>, x<left_209>, x<right_210>
    adds x9, x9, x<lo_211>
    adcs x10, x10, x<hi_212>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_213>, [x1, #112]
    ldr x<right_214>, [x2, #40]
    mul x<lo_215>, x<left_213>, x<right_214>
    umulh x<hi_216>, x<left_213>, x<right_214>
    adds x9, x9, x<lo_215>
    adcs x10, x10, x<hi_216>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    ldr x<left_217>, [x1, #120]
    ldr x<right_218>, [x2, #32]
    mul x<lo_219>, x<left_217>, x<right_218>
    umulh x<hi_220>, x<left_217>, x<right_218>
    adds x9, x9, x<lo_219>
    adcs x10, x10, x<hi_220>
    adc x<carry_high_172>, x<carry_high_172>, xzr
    str x9, [x3, #920]
    mov x9, x10
    mov x10, x<carry_high_172>
slothy_zone3_end:

    // Inverse high layers, column 0.
slothy_zone4_begin:
    // Alternate independent transform and residual instructions.
    ldr q<inverse_input_1>, [x3, #0]
    mov x<carry_high_1>, #0
    ldr q<inverse_input_2>, [x3, #16]
    ldr x<left_2>, [x1, #40]
    ldr q<inverse_input_3>, [x3, #32]
    ldr x<right_3>, [x2, #120]
    ldr q<inverse_input_4>, [x3, #48]
    mul x<lo_4>, x<left_2>, x<right_3>
    ldr q<inverse_input_5>, [x3, #64]
    umulh x<hi_5>, x<left_2>, x<right_3>
    ldr q<inverse_input_6>, [x3, #80]
    adds x9, x9, x<lo_4>
    ldr q<inverse_input_7>, [x3, #96]
    adcs x10, x10, x<hi_5>
    ldr q<inverse_input_8>, [x3, #112]
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr q<inverse_input_9>, [x3, #128]
    ldr x<left_6>, [x1, #48]
    ldr q<inverse_input_10>, [x3, #144]
    ldr x<right_7>, [x2, #112]
    ldr q<inverse_input_11>, [x3, #160]
    mul x<lo_8>, x<left_6>, x<right_7>
    ldr q<inverse_input_12>, [x3, #176]
    umulh x<hi_9>, x<left_6>, x<right_7>
    ldr q<inverse_input_13>, [x3, #192]
    adds x9, x9, x<lo_8>
    ldr q<inverse_input_14>, [x3, #208]
    adcs x10, x10, x<hi_9>
    ldr q<inverse_input_15>, [x3, #224]
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr q<inverse_input_16>, [x3, #240]
    ldr x<left_10>, [x1, #56]
    ldp q<load_lo_17>, q<load_hi_18>, [x7, #0]
    ldr x<right_11>, [x2, #104]
    mul v<mul_19>.4s, v<inverse_input_2>.4s, v<load_lo_17>.4s
    mul x<lo_12>, x<left_10>, x<right_11>
    sqrdmulh v<sqrdmulh_20>.4s, v<inverse_input_2>.4s, v<load_hi_18>.4s
    umulh x<hi_13>, x<left_10>, x<right_11>
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    adds x9, x9, x<lo_12>
    add v<add_21>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    adcs x10, x10, x<hi_13>
    sub v<sub_22>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    mul v<mul_23>.4s, v<inverse_input_4>.4s, v<load_lo_17>.4s
    ldr x<left_14>, [x1, #64]
    sqrdmulh v<sqrdmulh_24>.4s, v<inverse_input_4>.4s, v<load_hi_18>.4s
    ldr x<right_15>, [x2, #96]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    mul x<lo_16>, x<left_14>, x<right_15>
    add v<add_25>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    umulh x<hi_17>, x<left_14>, x<right_15>
    sub v<sub_26>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    adds x9, x9, x<lo_16>
    mul v<mul_27>.4s, v<inverse_input_6>.4s, v<load_lo_17>.4s
    adcs x10, x10, x<hi_17>
    sqrdmulh v<sqrdmulh_28>.4s, v<inverse_input_6>.4s, v<load_hi_18>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr x<left_18>, [x1, #72]
    add v<add_29>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    ldr x<right_19>, [x2, #88]
    sub v<sub_30>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    mul x<lo_20>, x<left_18>, x<right_19>
    mul v<mul_31>.4s, v<inverse_input_8>.4s, v<load_lo_17>.4s
    umulh x<hi_21>, x<left_18>, x<right_19>
    sqrdmulh v<sqrdmulh_32>.4s, v<inverse_input_8>.4s, v<load_hi_18>.4s
    adds x9, x9, x<lo_20>
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    adcs x10, x10, x<hi_21>
    add v<add_33>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sub v<sub_34>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    ldr x<left_22>, [x1, #80]
    mul v<mul_35>.4s, v<inverse_input_10>.4s, v<load_lo_17>.4s
    ldr x<right_23>, [x2, #80]
    sqrdmulh v<sqrdmulh_36>.4s, v<inverse_input_10>.4s, v<load_hi_18>.4s
    mul x<lo_24>, x<left_22>, x<right_23>
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    umulh x<hi_25>, x<left_22>, x<right_23>
    add v<add_37>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    adds x9, x9, x<lo_24>
    sub v<sub_38>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    adcs x10, x10, x<hi_25>
    mul v<mul_39>.4s, v<inverse_input_12>.4s, v<load_lo_17>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sqrdmulh v<sqrdmulh_40>.4s, v<inverse_input_12>.4s, v<load_hi_18>.4s
    ldr x<left_26>, [x1, #88]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    ldr x<right_27>, [x2, #72]
    add v<add_41>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    mul x<lo_28>, x<left_26>, x<right_27>
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    umulh x<hi_29>, x<left_26>, x<right_27>
    mul v<mul_43>.4s, v<inverse_input_14>.4s, v<load_lo_17>.4s
    adds x9, x9, x<lo_28>
    sqrdmulh v<sqrdmulh_44>.4s, v<inverse_input_14>.4s, v<load_hi_18>.4s
    adcs x10, x10, x<hi_29>
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    add v<add_45>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    ldr x<left_30>, [x1, #96]
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    ldr x<right_31>, [x2, #64]
    mul v<mul_47>.4s, v<inverse_input_16>.4s, v<load_lo_17>.4s
    mul x<lo_32>, x<left_30>, x<right_31>
    sqrdmulh v<sqrdmulh_48>.4s, v<inverse_input_16>.4s, v<load_hi_18>.4s
    umulh x<hi_33>, x<left_30>, x<right_31>
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    adds x9, x9, x<lo_32>
    add v<add_49>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    adcs x10, x10, x<hi_33>
    sub v<sub_50>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #384]
    ldr x<left_34>, [x1, #104]
    mul v<mul_53>.4s, v<add_25>.4s, v<load_lo_51>.4s
    ldr x<right_35>, [x2, #56]
    sqrdmulh v<sqrdmulh_54>.4s, v<add_25>.4s, v<load_hi_52>.4s
    mul x<lo_36>, x<left_34>, x<right_35>
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    umulh x<hi_37>, x<left_34>, x<right_35>
    add v<add_55>.4s, v<add_21>.4s, v<mul_53>.4s
    adds x9, x9, x<lo_36>
    sub v<sub_56>.4s, v<add_21>.4s, v<mul_53>.4s
    adcs x10, x10, x<hi_37>
    mul v<mul_57>.4s, v<add_33>.4s, v<load_lo_51>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    sqrdmulh v<sqrdmulh_58>.4s, v<add_33>.4s, v<load_hi_52>.4s
    ldr x<left_38>, [x1, #112]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldr x<right_39>, [x2, #48]
    add v<add_59>.4s, v<add_29>.4s, v<mul_57>.4s
    mul x<lo_40>, x<left_38>, x<right_39>
    sub v<sub_60>.4s, v<add_29>.4s, v<mul_57>.4s
    umulh x<hi_41>, x<left_38>, x<right_39>
    mul v<mul_61>.4s, v<add_41>.4s, v<load_lo_51>.4s
    adds x9, x9, x<lo_40>
    sqrdmulh v<sqrdmulh_62>.4s, v<add_41>.4s, v<load_hi_52>.4s
    adcs x10, x10, x<hi_41>
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    add v<add_63>.4s, v<add_37>.4s, v<mul_61>.4s
    ldr x<left_42>, [x1, #120]
    sub v<sub_64>.4s, v<add_37>.4s, v<mul_61>.4s
    ldr x<right_43>, [x2, #40]
    mul v<mul_65>.4s, v<add_49>.4s, v<load_lo_51>.4s
    mul x<lo_44>, x<left_42>, x<right_43>
    sqrdmulh v<sqrdmulh_66>.4s, v<add_49>.4s, v<load_hi_52>.4s
    umulh x<hi_45>, x<left_42>, x<right_43>
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    adds x9, x9, x<lo_44>
    add v<add_67>.4s, v<add_45>.4s, v<mul_65>.4s
    adcs x10, x10, x<hi_45>
    sub v<sub_68>.4s, v<add_45>.4s, v<mul_65>.4s
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldp q<load_lo_69>, q<load_hi_70>, [x6, #416]
    str x9, [x3, #928]
    mul v<mul_71>.4s, v<sub_26>.4s, v<load_lo_69>.4s
    mov x9, x10
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_26>.4s, v<load_hi_70>.4s
    mov x10, x<carry_high_1>
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    mov x<carry_high_46>, #0
    add v<add_73>.4s, v<sub_22>.4s, v<mul_71>.4s
    ldr x<left_47>, [x1, #48]
    sub v<sub_74>.4s, v<sub_22>.4s, v<mul_71>.4s
    ldr x<right_48>, [x2, #120]
    mul v<mul_75>.4s, v<sub_34>.4s, v<load_lo_69>.4s
    mul x<lo_49>, x<left_47>, x<right_48>
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_34>.4s, v<load_hi_70>.4s
    umulh x<hi_50>, x<left_47>, x<right_48>
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    adds x9, x9, x<lo_49>
    add v<add_77>.4s, v<sub_30>.4s, v<mul_75>.4s
    adcs x10, x10, x<hi_50>
    sub v<sub_78>.4s, v<sub_30>.4s, v<mul_75>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    mul v<mul_79>.4s, v<sub_42>.4s, v<load_lo_69>.4s
    ldr x<left_51>, [x1, #56]
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_42>.4s, v<load_hi_70>.4s
    ldr x<right_52>, [x2, #112]
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    mul x<lo_53>, x<left_51>, x<right_52>
    add v<add_81>.4s, v<sub_38>.4s, v<mul_79>.4s
    umulh x<hi_54>, x<left_51>, x<right_52>
    sub v<sub_82>.4s, v<sub_38>.4s, v<mul_79>.4s
    adds x9, x9, x<lo_53>
    mul v<mul_83>.4s, v<sub_50>.4s, v<load_lo_69>.4s
    adcs x10, x10, x<hi_54>
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_50>.4s, v<load_hi_70>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    ldr x<left_55>, [x1, #64]
    add v<add_85>.4s, v<sub_46>.4s, v<mul_83>.4s
    ldr x<right_56>, [x2, #104]
    sub v<sub_86>.4s, v<sub_46>.4s, v<mul_83>.4s
    mul x<lo_57>, x<left_55>, x<right_56>
    ldp q<load_lo_87>, q<load_hi_88>, [x6, #256]
    umulh x<hi_58>, x<left_55>, x<right_56>
    mul v<mul_89>.4s, v<add_59>.4s, v<load_lo_87>.4s
    adds x9, x9, x<lo_57>
    sqrdmulh v<sqrdmulh_90>.4s, v<add_59>.4s, v<load_hi_88>.4s
    adcs x10, x10, x<hi_58>
    mls v<mul_89>.4s, v<sqrdmulh_90>.4s, v28.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    add v<add_91>.4s, v<add_55>.4s, v<mul_89>.4s
    ldr x<left_59>, [x1, #72]
    sub v<sub_92>.4s, v<add_55>.4s, v<mul_89>.4s
    ldr x<right_60>, [x2, #96]
    mul v<mul_93>.4s, v<add_67>.4s, v<load_lo_87>.4s
    mul x<lo_61>, x<left_59>, x<right_60>
    sqrdmulh v<sqrdmulh_94>.4s, v<add_67>.4s, v<load_hi_88>.4s
    umulh x<hi_62>, x<left_59>, x<right_60>
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    adds x9, x9, x<lo_61>
    add v<add_95>.4s, v<add_63>.4s, v<mul_93>.4s
    adcs x10, x10, x<hi_62>
    sub v<sub_96>.4s, v<add_63>.4s, v<mul_93>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    ldp q<load_lo_97>, q<load_hi_98>, [x6, #288]
    ldr x<left_63>, [x1, #80]
    mul v<mul_99>.4s, v<add_77>.4s, v<load_lo_97>.4s
    ldr x<right_64>, [x2, #88]
    sqrdmulh v<sqrdmulh_100>.4s, v<add_77>.4s, v<load_hi_98>.4s
    mul x<lo_65>, x<left_63>, x<right_64>
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    umulh x<hi_66>, x<left_63>, x<right_64>
    add v<add_101>.4s, v<add_73>.4s, v<mul_99>.4s
    adds x9, x9, x<lo_65>
    sub v<sub_102>.4s, v<add_73>.4s, v<mul_99>.4s
    adcs x10, x10, x<hi_66>
    mul v<mul_103>.4s, v<add_85>.4s, v<load_lo_97>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    sqrdmulh v<sqrdmulh_104>.4s, v<add_85>.4s, v<load_hi_98>.4s
    ldr x<left_67>, [x1, #88]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    ldr x<right_68>, [x2, #80]
    add v<add_105>.4s, v<add_81>.4s, v<mul_103>.4s
    mul x<lo_69>, x<left_67>, x<right_68>
    sub v<sub_106>.4s, v<add_81>.4s, v<mul_103>.4s
    umulh x<hi_70>, x<left_67>, x<right_68>
    ldp q<load_lo_107>, q<load_hi_108>, [x6, #320]
    adds x9, x9, x<lo_69>
    mul v<mul_109>.4s, v<sub_60>.4s, v<load_lo_107>.4s
    adcs x10, x10, x<hi_70>
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_60>.4s, v<load_hi_108>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldr x<left_71>, [x1, #96]
    add v<add_111>.4s, v<sub_56>.4s, v<mul_109>.4s
    ldr x<right_72>, [x2, #72]
    sub v<sub_112>.4s, v<sub_56>.4s, v<mul_109>.4s
    mul x<lo_73>, x<left_71>, x<right_72>
    mul v<mul_113>.4s, v<sub_68>.4s, v<load_lo_107>.4s
    umulh x<hi_74>, x<left_71>, x<right_72>
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_68>.4s, v<load_hi_108>.4s
    adds x9, x9, x<lo_73>
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    adcs x10, x10, x<hi_74>
    add v<add_115>.4s, v<sub_64>.4s, v<mul_113>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    sub v<sub_116>.4s, v<sub_64>.4s, v<mul_113>.4s
    ldr x<left_75>, [x1, #104]
    ldp q<load_lo_117>, q<load_hi_118>, [x6, #352]
    ldr x<right_76>, [x2, #64]
    mul v<mul_119>.4s, v<sub_78>.4s, v<load_lo_117>.4s
    mul x<lo_77>, x<left_75>, x<right_76>
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_78>.4s, v<load_hi_118>.4s
    umulh x<hi_78>, x<left_75>, x<right_76>
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    adds x9, x9, x<lo_77>
    add v<add_121>.4s, v<sub_74>.4s, v<mul_119>.4s
    adcs x10, x10, x<hi_78>
    sub v<sub_122>.4s, v<sub_74>.4s, v<mul_119>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    mul v<mul_123>.4s, v<sub_86>.4s, v<load_lo_117>.4s
    ldr x<left_79>, [x1, #112]
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_86>.4s, v<load_hi_118>.4s
    ldr x<right_80>, [x2, #56]
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    mul x<lo_81>, x<left_79>, x<right_80>
    add v<add_125>.4s, v<sub_82>.4s, v<mul_123>.4s
    umulh x<hi_82>, x<left_79>, x<right_80>
    sub v<sub_126>.4s, v<sub_82>.4s, v<mul_123>.4s
    adds x9, x9, x<lo_81>
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #0]
    adcs x10, x10, x<hi_82>
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    ldr x<left_83>, [x1, #120]
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    ldr x<right_84>, [x2, #48]
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    mul x<lo_85>, x<left_83>, x<right_84>
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    umulh x<hi_86>, x<left_83>, x<right_84>
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #32]
    adds x9, x9, x<lo_85>
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    adcs x10, x10, x<hi_86>
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    adc x<carry_high_46>, x<carry_high_46>, xzr
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    str x9, [x3, #936]
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    mov x9, x10
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    mov x10, x<carry_high_46>
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #64]
    mov x<carry_high_87>, #0
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    ldr x<left_88>, [x1, #56]
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    ldr x<right_89>, [x2, #120]
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    mul x<lo_90>, x<left_88>, x<right_89>
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    umulh x<hi_91>, x<left_88>, x<right_89>
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    adds x9, x9, x<lo_90>
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #96]
    adcs x10, x10, x<hi_91>
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    adc x<carry_high_87>, x<carry_high_87>, xzr
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    ldr x<left_92>, [x1, #64]
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    ldr x<right_93>, [x2, #112]
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    mul x<lo_94>, x<left_92>, x<right_93>
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    umulh x<hi_95>, x<left_92>, x<right_93>
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #128]
    adds x9, x9, x<lo_94>
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    adcs x10, x10, x<hi_95>
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    adc x<carry_high_87>, x<carry_high_87>, xzr
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    ldr x<left_96>, [x1, #72]
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldr x<right_97>, [x2, #104]
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    mul x<lo_98>, x<left_96>, x<right_97>
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #160]
    umulh x<hi_99>, x<left_96>, x<right_97>
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    adds x9, x9, x<lo_98>
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    adcs x10, x10, x<hi_99>
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    adc x<carry_high_87>, x<carry_high_87>, xzr
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldr x<left_100>, [x1, #80]
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldr x<right_101>, [x2, #96]
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #192]
    mul x<lo_102>, x<left_100>, x<right_101>
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    umulh x<hi_103>, x<left_100>, x<right_101>
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    adds x9, x9, x<lo_102>
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    adcs x10, x10, x<hi_103>
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    adc x<carry_high_87>, x<carry_high_87>, xzr
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldr x<left_104>, [x1, #88]
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #224]
    ldr x<right_105>, [x2, #88]
    mul v<mul_171>.4s, v<sub_126>.4s, v<load_lo_169>.4s
    mul x<lo_106>, x<left_104>, x<right_105>
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_126>.4s, v<load_hi_170>.4s
    umulh x<hi_107>, x<left_104>, x<right_105>
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    adds x9, x9, x<lo_106>
    add v<add_173>.4s, v<sub_122>.4s, v<mul_171>.4s
    adcs x10, x10, x<hi_107>
    sub v<sub_174>.4s, v<sub_122>.4s, v<mul_171>.4s
    adc x<carry_high_87>, x<carry_high_87>, xzr
    srshr v<center_quotient_175>.4s, v<add_131>.4s, #23
    ldr x<left_108>, [x1, #96]
    mls v<add_131>.4s, v<center_quotient_175>.4s, v28.4s
    ldr x<right_109>, [x2, #80]
    sshr v<sign_176>.4s, v<add_131>.4s, #31
    mul x<lo_110>, x<left_108>, x<right_109>
    and v<and_177>.16b, v<sign_176>.16b, v28.16b
    umulh x<hi_111>, x<left_108>, x<right_109>
    add v<add_178>.4s, v<add_131>.4s, v<and_177>.4s
    adds x9, x9, x<lo_110>
    str q<add_178>, [x8, #0]
    adcs x10, x10, x<hi_111>
    srshr v<center_quotient_179>.4s, v<add_137>.4s, #23
    adc x<carry_high_87>, x<carry_high_87>, xzr
    mls v<add_137>.4s, v<center_quotient_179>.4s, v28.4s
    ldr x<left_112>, [x1, #104]
    sshr v<sign_180>.4s, v<add_137>.4s, #31
    ldr x<right_113>, [x2, #72]
    and v<and_181>.16b, v<sign_180>.16b, v28.16b
    mul x<lo_114>, x<left_112>, x<right_113>
    add v<add_182>.4s, v<add_137>.4s, v<and_181>.4s
    umulh x<hi_115>, x<left_112>, x<right_113>
    str q<add_182>, [x8, #16]
    adds x9, x9, x<lo_114>
    srshr v<center_quotient_183>.4s, v<add_143>.4s, #23
    adcs x10, x10, x<hi_115>
    mls v<add_143>.4s, v<center_quotient_183>.4s, v28.4s
    adc x<carry_high_87>, x<carry_high_87>, xzr
    sshr v<sign_184>.4s, v<add_143>.4s, #31
    ldr x<left_116>, [x1, #112]
    and v<and_185>.16b, v<sign_184>.16b, v28.16b
    ldr x<right_117>, [x2, #64]
    add v<add_186>.4s, v<add_143>.4s, v<and_185>.4s
    mul x<lo_118>, x<left_116>, x<right_117>
    str q<add_186>, [x8, #32]
    umulh x<hi_119>, x<left_116>, x<right_117>
    srshr v<center_quotient_187>.4s, v<add_149>.4s, #23
    adds x9, x9, x<lo_118>
    mls v<add_149>.4s, v<center_quotient_187>.4s, v28.4s
    adcs x10, x10, x<hi_119>
    sshr v<sign_188>.4s, v<add_149>.4s, #31
    adc x<carry_high_87>, x<carry_high_87>, xzr
    and v<and_189>.16b, v<sign_188>.16b, v28.16b
    ldr x<left_120>, [x1, #120]
    add v<add_190>.4s, v<add_149>.4s, v<and_189>.4s
    ldr x<right_121>, [x2, #56]
    str q<add_190>, [x8, #48]
    mul x<lo_122>, x<left_120>, x<right_121>
    srshr v<center_quotient_191>.4s, v<add_155>.4s, #23
    umulh x<hi_123>, x<left_120>, x<right_121>
    mls v<add_155>.4s, v<center_quotient_191>.4s, v28.4s
    adds x9, x9, x<lo_122>
    sshr v<sign_192>.4s, v<add_155>.4s, #31
    adcs x10, x10, x<hi_123>
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    adc x<carry_high_87>, x<carry_high_87>, xzr
    add v<add_194>.4s, v<add_155>.4s, v<and_193>.4s
    str x9, [x3, #944]
    str q<add_194>, [x8, #64]
    mov x9, x10
    srshr v<center_quotient_195>.4s, v<add_161>.4s, #23
    mov x10, x<carry_high_87>
    mls v<add_161>.4s, v<center_quotient_195>.4s, v28.4s
    mov x<carry_high_124>, #0
    sshr v<sign_196>.4s, v<add_161>.4s, #31
    ldr x<left_125>, [x1, #64]
    and v<and_197>.16b, v<sign_196>.16b, v28.16b
    ldr x<right_126>, [x2, #120]
    add v<add_198>.4s, v<add_161>.4s, v<and_197>.4s
    mul x<lo_127>, x<left_125>, x<right_126>
    str q<add_198>, [x8, #80]
    umulh x<hi_128>, x<left_125>, x<right_126>
    srshr v<center_quotient_199>.4s, v<add_167>.4s, #23
    adds x9, x9, x<lo_127>
    mls v<add_167>.4s, v<center_quotient_199>.4s, v28.4s
    adcs x10, x10, x<hi_128>
    sshr v<sign_200>.4s, v<add_167>.4s, #31
    adc x<carry_high_124>, x<carry_high_124>, xzr
    and v<and_201>.16b, v<sign_200>.16b, v28.16b
    ldr x<left_129>, [x1, #72]
    add v<add_202>.4s, v<add_167>.4s, v<and_201>.4s
    ldr x<right_130>, [x2, #112]
    str q<add_202>, [x8, #96]
    mul x<lo_131>, x<left_129>, x<right_130>
    srshr v<center_quotient_203>.4s, v<add_173>.4s, #23
    umulh x<hi_132>, x<left_129>, x<right_130>
    mls v<add_173>.4s, v<center_quotient_203>.4s, v28.4s
    adds x9, x9, x<lo_131>
    sshr v<sign_204>.4s, v<add_173>.4s, #31
    adcs x10, x10, x<hi_132>
    and v<and_205>.16b, v<sign_204>.16b, v28.16b
    adc x<carry_high_124>, x<carry_high_124>, xzr
    add v<add_206>.4s, v<add_173>.4s, v<and_205>.4s
    ldr x<left_133>, [x1, #80]
    str q<add_206>, [x8, #112]
    ldr x<right_134>, [x2, #104]
    srshr v<center_quotient_207>.4s, v<sub_132>.4s, #23
    mul x<lo_135>, x<left_133>, x<right_134>
    mls v<sub_132>.4s, v<center_quotient_207>.4s, v28.4s
    umulh x<hi_136>, x<left_133>, x<right_134>
    sshr v<sign_208>.4s, v<sub_132>.4s, #31
    adds x9, x9, x<lo_135>
    and v<and_209>.16b, v<sign_208>.16b, v28.16b
    adcs x10, x10, x<hi_136>
    add v<add_210>.4s, v<sub_132>.4s, v<and_209>.4s
    adc x<carry_high_124>, x<carry_high_124>, xzr
    str q<add_210>, [x8, #128]
    ldr x<left_137>, [x1, #88]
    srshr v<center_quotient_211>.4s, v<sub_138>.4s, #23
    ldr x<right_138>, [x2, #96]
    mls v<sub_138>.4s, v<center_quotient_211>.4s, v28.4s
    mul x<lo_139>, x<left_137>, x<right_138>
    sshr v<sign_212>.4s, v<sub_138>.4s, #31
    umulh x<hi_140>, x<left_137>, x<right_138>
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    adds x9, x9, x<lo_139>
    add v<add_214>.4s, v<sub_138>.4s, v<and_213>.4s
    adcs x10, x10, x<hi_140>
    str q<add_214>, [x8, #144]
    adc x<carry_high_124>, x<carry_high_124>, xzr
    srshr v<center_quotient_215>.4s, v<sub_144>.4s, #23
    ldr x<left_141>, [x1, #96]
    mls v<sub_144>.4s, v<center_quotient_215>.4s, v28.4s
    ldr x<right_142>, [x2, #88]
    sshr v<sign_216>.4s, v<sub_144>.4s, #31
    mul x<lo_143>, x<left_141>, x<right_142>
    and v<and_217>.16b, v<sign_216>.16b, v28.16b
    umulh x<hi_144>, x<left_141>, x<right_142>
    add v<add_218>.4s, v<sub_144>.4s, v<and_217>.4s
    adds x9, x9, x<lo_143>
    str q<add_218>, [x8, #160]
    adcs x10, x10, x<hi_144>
    srshr v<center_quotient_219>.4s, v<sub_150>.4s, #23
    adc x<carry_high_124>, x<carry_high_124>, xzr
    mls v<sub_150>.4s, v<center_quotient_219>.4s, v28.4s
    ldr x<left_145>, [x1, #104]
    sshr v<sign_220>.4s, v<sub_150>.4s, #31
    ldr x<right_146>, [x2, #80]
    and v<and_221>.16b, v<sign_220>.16b, v28.16b
    mul x<lo_147>, x<left_145>, x<right_146>
    add v<add_222>.4s, v<sub_150>.4s, v<and_221>.4s
    umulh x<hi_148>, x<left_145>, x<right_146>
    str q<add_222>, [x8, #176]
    adds x9, x9, x<lo_147>
    srshr v<center_quotient_223>.4s, v<sub_156>.4s, #23
    adcs x10, x10, x<hi_148>
    mls v<sub_156>.4s, v<center_quotient_223>.4s, v28.4s
    adc x<carry_high_124>, x<carry_high_124>, xzr
    sshr v<sign_224>.4s, v<sub_156>.4s, #31
    ldr x<left_149>, [x1, #112]
    and v<and_225>.16b, v<sign_224>.16b, v28.16b
    ldr x<right_150>, [x2, #72]
    add v<add_226>.4s, v<sub_156>.4s, v<and_225>.4s
    mul x<lo_151>, x<left_149>, x<right_150>
    str q<add_226>, [x8, #192]
    umulh x<hi_152>, x<left_149>, x<right_150>
    srshr v<center_quotient_227>.4s, v<sub_162>.4s, #23
    adds x9, x9, x<lo_151>
    mls v<sub_162>.4s, v<center_quotient_227>.4s, v28.4s
    adcs x10, x10, x<hi_152>
    sshr v<sign_228>.4s, v<sub_162>.4s, #31
    adc x<carry_high_124>, x<carry_high_124>, xzr
    and v<and_229>.16b, v<sign_228>.16b, v28.16b
    ldr x<left_153>, [x1, #120]
    add v<add_230>.4s, v<sub_162>.4s, v<and_229>.4s
    ldr x<right_154>, [x2, #64]
    str q<add_230>, [x8, #208]
    mul x<lo_155>, x<left_153>, x<right_154>
    srshr v<center_quotient_231>.4s, v<sub_168>.4s, #23
    umulh x<hi_156>, x<left_153>, x<right_154>
    mls v<sub_168>.4s, v<center_quotient_231>.4s, v28.4s
    adds x9, x9, x<lo_155>
    sshr v<sign_232>.4s, v<sub_168>.4s, #31
    adcs x10, x10, x<hi_156>
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    adc x<carry_high_124>, x<carry_high_124>, xzr
    add v<add_234>.4s, v<sub_168>.4s, v<and_233>.4s
    str x9, [x3, #952]
    str q<add_234>, [x8, #224]
    mov x9, x10
    srshr v<center_quotient_235>.4s, v<sub_174>.4s, #23
    mov x10, x<carry_high_124>
    mls v<sub_174>.4s, v<center_quotient_235>.4s, v28.4s
    sshr v<sign_236>.4s, v<sub_174>.4s, #31
    and v<and_237>.16b, v<sign_236>.16b, v28.16b
    add v<add_238>.4s, v<sub_174>.4s, v<and_237>.4s
    str q<add_238>, [x8, #240]
slothy_zone4_end:

    adr x4, .Lmul1024_ntt_pack
    ldr q31, [x4, #0]

    // Carry the exact NTT subproduct into ordinary limbs.
slothy_zone5_begin:
    mov x<carry_1>, #0
    ldp q<load_lo_2>, q<load_hi_3>, [x8, #0]
    umull v<weighted_bytes_4>.2d, v<load_lo_2>.2s, v31.2s
    umlal2 v<weighted_bytes_4>.2d, v<load_lo_2>.4s, v31.4s
    umull v<weighted_bytes_5>.2d, v<load_hi_3>.2s, v31.2s
    umlal2 v<weighted_bytes_5>.2d, v<load_hi_3>.4s, v31.4s
    addp v<addp_6>.2d, v<weighted_bytes_4>.2d, v<weighted_bytes_5>.2d
    umov x<low_group_7>, v<addp_6>.d[0]
    umov x<high_group_8>, v<addp_6>.d[1]
    add x<low_group_7>, x<low_group_7>, x<carry_1>
    add x<high_group_8>, x<high_group_8>, x<low_group_7>, lsr #32
    lsr x<carry_1>, x<high_group_8>, #32
    and x<low_group_7>, x<low_group_7>, #0xffffffff
    orr x<low_group_7>, x<low_group_7>, x<high_group_8>, lsl #32
    str x<low_group_7>, [x3, #512]
    ldp q<load_lo_9>, q<load_hi_10>, [x8, #32]
    umull v<weighted_bytes_11>.2d, v<load_lo_9>.2s, v31.2s
    umlal2 v<weighted_bytes_11>.2d, v<load_lo_9>.4s, v31.4s
    umull v<weighted_bytes_12>.2d, v<load_hi_10>.2s, v31.2s
    umlal2 v<weighted_bytes_12>.2d, v<load_hi_10>.4s, v31.4s
    addp v<addp_13>.2d, v<weighted_bytes_11>.2d, v<weighted_bytes_12>.2d
    umov x<low_group_14>, v<addp_13>.d[0]
    umov x<high_group_15>, v<addp_13>.d[1]
    add x<low_group_14>, x<low_group_14>, x<carry_1>
    add x<high_group_15>, x<high_group_15>, x<low_group_14>, lsr #32
    lsr x<carry_1>, x<high_group_15>, #32
    and x<low_group_14>, x<low_group_14>, #0xffffffff
    orr x<low_group_14>, x<low_group_14>, x<high_group_15>, lsl #32
    str x<low_group_14>, [x3, #520]
    ldp q<load_lo_16>, q<load_hi_17>, [x8, #64]
    umull v<weighted_bytes_18>.2d, v<load_lo_16>.2s, v31.2s
    umlal2 v<weighted_bytes_18>.2d, v<load_lo_16>.4s, v31.4s
    umull v<weighted_bytes_19>.2d, v<load_hi_17>.2s, v31.2s
    umlal2 v<weighted_bytes_19>.2d, v<load_hi_17>.4s, v31.4s
    addp v<addp_20>.2d, v<weighted_bytes_18>.2d, v<weighted_bytes_19>.2d
    umov x<low_group_21>, v<addp_20>.d[0]
    umov x<high_group_22>, v<addp_20>.d[1]
    add x<low_group_21>, x<low_group_21>, x<carry_1>
    add x<high_group_22>, x<high_group_22>, x<low_group_21>, lsr #32
    lsr x<carry_1>, x<high_group_22>, #32
    and x<low_group_21>, x<low_group_21>, #0xffffffff
    orr x<low_group_21>, x<low_group_21>, x<high_group_22>, lsl #32
    str x<low_group_21>, [x3, #528]
    ldp q<load_lo_23>, q<load_hi_24>, [x8, #96]
    umull v<weighted_bytes_25>.2d, v<load_lo_23>.2s, v31.2s
    umlal2 v<weighted_bytes_25>.2d, v<load_lo_23>.4s, v31.4s
    umull v<weighted_bytes_26>.2d, v<load_hi_24>.2s, v31.2s
    umlal2 v<weighted_bytes_26>.2d, v<load_hi_24>.4s, v31.4s
    addp v<addp_27>.2d, v<weighted_bytes_25>.2d, v<weighted_bytes_26>.2d
    umov x<low_group_28>, v<addp_27>.d[0]
    umov x<high_group_29>, v<addp_27>.d[1]
    add x<low_group_28>, x<low_group_28>, x<carry_1>
    add x<high_group_29>, x<high_group_29>, x<low_group_28>, lsr #32
    lsr x<carry_1>, x<high_group_29>, #32
    and x<low_group_28>, x<low_group_28>, #0xffffffff
    orr x<low_group_28>, x<low_group_28>, x<high_group_29>, lsl #32
    str x<low_group_28>, [x3, #536]
    ldp q<load_lo_30>, q<load_hi_31>, [x8, #128]
    umull v<weighted_bytes_32>.2d, v<load_lo_30>.2s, v31.2s
    umlal2 v<weighted_bytes_32>.2d, v<load_lo_30>.4s, v31.4s
    umull v<weighted_bytes_33>.2d, v<load_hi_31>.2s, v31.2s
    umlal2 v<weighted_bytes_33>.2d, v<load_hi_31>.4s, v31.4s
    addp v<addp_34>.2d, v<weighted_bytes_32>.2d, v<weighted_bytes_33>.2d
    umov x<low_group_35>, v<addp_34>.d[0]
    umov x<high_group_36>, v<addp_34>.d[1]
    add x<low_group_35>, x<low_group_35>, x<carry_1>
    add x<high_group_36>, x<high_group_36>, x<low_group_35>, lsr #32
    lsr x<carry_1>, x<high_group_36>, #32
    and x<low_group_35>, x<low_group_35>, #0xffffffff
    orr x<low_group_35>, x<low_group_35>, x<high_group_36>, lsl #32
    str x<low_group_35>, [x3, #544]
    ldp q<load_lo_37>, q<load_hi_38>, [x8, #160]
    umull v<weighted_bytes_39>.2d, v<load_lo_37>.2s, v31.2s
    umlal2 v<weighted_bytes_39>.2d, v<load_lo_37>.4s, v31.4s
    umull v<weighted_bytes_40>.2d, v<load_hi_38>.2s, v31.2s
    umlal2 v<weighted_bytes_40>.2d, v<load_hi_38>.4s, v31.4s
    addp v<addp_41>.2d, v<weighted_bytes_39>.2d, v<weighted_bytes_40>.2d
    umov x<low_group_42>, v<addp_41>.d[0]
    umov x<high_group_43>, v<addp_41>.d[1]
    add x<low_group_42>, x<low_group_42>, x<carry_1>
    add x<high_group_43>, x<high_group_43>, x<low_group_42>, lsr #32
    lsr x<carry_1>, x<high_group_43>, #32
    and x<low_group_42>, x<low_group_42>, #0xffffffff
    orr x<low_group_42>, x<low_group_42>, x<high_group_43>, lsl #32
    str x<low_group_42>, [x3, #552]
    ldp q<load_lo_44>, q<load_hi_45>, [x8, #192]
    umull v<weighted_bytes_46>.2d, v<load_lo_44>.2s, v31.2s
    umlal2 v<weighted_bytes_46>.2d, v<load_lo_44>.4s, v31.4s
    umull v<weighted_bytes_47>.2d, v<load_hi_45>.2s, v31.2s
    umlal2 v<weighted_bytes_47>.2d, v<load_hi_45>.4s, v31.4s
    addp v<addp_48>.2d, v<weighted_bytes_46>.2d, v<weighted_bytes_47>.2d
    umov x<low_group_49>, v<addp_48>.d[0]
    umov x<high_group_50>, v<addp_48>.d[1]
    add x<low_group_49>, x<low_group_49>, x<carry_1>
    add x<high_group_50>, x<high_group_50>, x<low_group_49>, lsr #32
    lsr x<carry_1>, x<high_group_50>, #32
    and x<low_group_49>, x<low_group_49>, #0xffffffff
    orr x<low_group_49>, x<low_group_49>, x<high_group_50>, lsl #32
    str x<low_group_49>, [x3, #560]
    ldp q<load_lo_51>, q<load_hi_52>, [x8, #224]
    umull v<weighted_bytes_53>.2d, v<load_lo_51>.2s, v31.2s
    umlal2 v<weighted_bytes_53>.2d, v<load_lo_51>.4s, v31.4s
    umull v<weighted_bytes_54>.2d, v<load_hi_52>.2s, v31.2s
    umlal2 v<weighted_bytes_54>.2d, v<load_hi_52>.4s, v31.4s
    addp v<addp_55>.2d, v<weighted_bytes_53>.2d, v<weighted_bytes_54>.2d
    umov x<low_group_56>, v<addp_55>.d[0]
    umov x<high_group_57>, v<addp_55>.d[1]
    add x<low_group_56>, x<low_group_56>, x<carry_1>
    add x<high_group_57>, x<high_group_57>, x<low_group_56>, lsr #32
    lsr x<carry_1>, x<high_group_57>, #32
    and x<low_group_56>, x<low_group_56>, #0xffffffff
    orr x<low_group_56>, x<low_group_56>, x<high_group_57>, lsl #32
    str x<low_group_56>, [x3, #568]
slothy_zone5_end:

    // Finish the remaining scalar columns.
slothy_zone6_begin:
    mov x<carry_high_1>, #0
    ldr x<left_2>, [x1, #72]
    ldr x<right_3>, [x2, #120]
    mul x<lo_4>, x<left_2>, x<right_3>
    umulh x<hi_5>, x<left_2>, x<right_3>
    adds x9, x9, x<lo_4>
    adcs x10, x10, x<hi_5>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_6>, [x1, #80]
    ldr x<right_7>, [x2, #112]
    mul x<lo_8>, x<left_6>, x<right_7>
    umulh x<hi_9>, x<left_6>, x<right_7>
    adds x9, x9, x<lo_8>
    adcs x10, x10, x<hi_9>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_10>, [x1, #88]
    ldr x<right_11>, [x2, #104]
    mul x<lo_12>, x<left_10>, x<right_11>
    umulh x<hi_13>, x<left_10>, x<right_11>
    adds x9, x9, x<lo_12>
    adcs x10, x10, x<hi_13>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_14>, [x1, #96]
    ldr x<right_15>, [x2, #96]
    mul x<lo_16>, x<left_14>, x<right_15>
    umulh x<hi_17>, x<left_14>, x<right_15>
    adds x9, x9, x<lo_16>
    adcs x10, x10, x<hi_17>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_18>, [x1, #104]
    ldr x<right_19>, [x2, #88]
    mul x<lo_20>, x<left_18>, x<right_19>
    umulh x<hi_21>, x<left_18>, x<right_19>
    adds x9, x9, x<lo_20>
    adcs x10, x10, x<hi_21>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_22>, [x1, #112]
    ldr x<right_23>, [x2, #80]
    mul x<lo_24>, x<left_22>, x<right_23>
    umulh x<hi_25>, x<left_22>, x<right_23>
    adds x9, x9, x<lo_24>
    adcs x10, x10, x<hi_25>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_26>, [x1, #120]
    ldr x<right_27>, [x2, #72]
    mul x<lo_28>, x<left_26>, x<right_27>
    umulh x<hi_29>, x<left_26>, x<right_27>
    adds x9, x9, x<lo_28>
    adcs x10, x10, x<hi_29>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    str x9, [x3, #960]
    mov x9, x10
    mov x10, x<carry_high_1>
    mov x<carry_high_30>, #0
    ldr x<left_31>, [x1, #80]
    ldr x<right_32>, [x2, #120]
    mul x<lo_33>, x<left_31>, x<right_32>
    umulh x<hi_34>, x<left_31>, x<right_32>
    adds x9, x9, x<lo_33>
    adcs x10, x10, x<hi_34>
    adc x<carry_high_30>, x<carry_high_30>, xzr
    ldr x<left_35>, [x1, #88]
    ldr x<right_36>, [x2, #112]
    mul x<lo_37>, x<left_35>, x<right_36>
    umulh x<hi_38>, x<left_35>, x<right_36>
    adds x9, x9, x<lo_37>
    adcs x10, x10, x<hi_38>
    adc x<carry_high_30>, x<carry_high_30>, xzr
    ldr x<left_39>, [x1, #96]
    ldr x<right_40>, [x2, #104]
    mul x<lo_41>, x<left_39>, x<right_40>
    umulh x<hi_42>, x<left_39>, x<right_40>
    adds x9, x9, x<lo_41>
    adcs x10, x10, x<hi_42>
    adc x<carry_high_30>, x<carry_high_30>, xzr
    ldr x<left_43>, [x1, #104]
    ldr x<right_44>, [x2, #96]
    mul x<lo_45>, x<left_43>, x<right_44>
    umulh x<hi_46>, x<left_43>, x<right_44>
    adds x9, x9, x<lo_45>
    adcs x10, x10, x<hi_46>
    adc x<carry_high_30>, x<carry_high_30>, xzr
    ldr x<left_47>, [x1, #112]
    ldr x<right_48>, [x2, #88]
    mul x<lo_49>, x<left_47>, x<right_48>
    umulh x<hi_50>, x<left_47>, x<right_48>
    adds x9, x9, x<lo_49>
    adcs x10, x10, x<hi_50>
    adc x<carry_high_30>, x<carry_high_30>, xzr
    ldr x<left_51>, [x1, #120]
    ldr x<right_52>, [x2, #80]
    mul x<lo_53>, x<left_51>, x<right_52>
    umulh x<hi_54>, x<left_51>, x<right_52>
    adds x9, x9, x<lo_53>
    adcs x10, x10, x<hi_54>
    adc x<carry_high_30>, x<carry_high_30>, xzr
    str x9, [x3, #968]
    mov x9, x10
    mov x10, x<carry_high_30>
    mov x<carry_high_55>, #0
    ldr x<left_56>, [x1, #88]
    ldr x<right_57>, [x2, #120]
    mul x<lo_58>, x<left_56>, x<right_57>
    umulh x<hi_59>, x<left_56>, x<right_57>
    adds x9, x9, x<lo_58>
    adcs x10, x10, x<hi_59>
    adc x<carry_high_55>, x<carry_high_55>, xzr
    ldr x<left_60>, [x1, #96]
    ldr x<right_61>, [x2, #112]
    mul x<lo_62>, x<left_60>, x<right_61>
    umulh x<hi_63>, x<left_60>, x<right_61>
    adds x9, x9, x<lo_62>
    adcs x10, x10, x<hi_63>
    adc x<carry_high_55>, x<carry_high_55>, xzr
    ldr x<left_64>, [x1, #104]
    ldr x<right_65>, [x2, #104]
    mul x<lo_66>, x<left_64>, x<right_65>
    umulh x<hi_67>, x<left_64>, x<right_65>
    adds x9, x9, x<lo_66>
    adcs x10, x10, x<hi_67>
    adc x<carry_high_55>, x<carry_high_55>, xzr
    ldr x<left_68>, [x1, #112]
    ldr x<right_69>, [x2, #96]
    mul x<lo_70>, x<left_68>, x<right_69>
    umulh x<hi_71>, x<left_68>, x<right_69>
    adds x9, x9, x<lo_70>
    adcs x10, x10, x<hi_71>
    adc x<carry_high_55>, x<carry_high_55>, xzr
    ldr x<left_72>, [x1, #120]
    ldr x<right_73>, [x2, #88]
    mul x<lo_74>, x<left_72>, x<right_73>
    umulh x<hi_75>, x<left_72>, x<right_73>
    adds x9, x9, x<lo_74>
    adcs x10, x10, x<hi_75>
    adc x<carry_high_55>, x<carry_high_55>, xzr
    str x9, [x3, #976]
    mov x9, x10
    mov x10, x<carry_high_55>
    mov x<carry_high_76>, #0
    ldr x<left_77>, [x1, #96]
    ldr x<right_78>, [x2, #120]
    mul x<lo_79>, x<left_77>, x<right_78>
    umulh x<hi_80>, x<left_77>, x<right_78>
    adds x9, x9, x<lo_79>
    adcs x10, x10, x<hi_80>
    adc x<carry_high_76>, x<carry_high_76>, xzr
    ldr x<left_81>, [x1, #104]
    ldr x<right_82>, [x2, #112]
    mul x<lo_83>, x<left_81>, x<right_82>
    umulh x<hi_84>, x<left_81>, x<right_82>
    adds x9, x9, x<lo_83>
    adcs x10, x10, x<hi_84>
    adc x<carry_high_76>, x<carry_high_76>, xzr
    ldr x<left_85>, [x1, #112]
    ldr x<right_86>, [x2, #104]
    mul x<lo_87>, x<left_85>, x<right_86>
    umulh x<hi_88>, x<left_85>, x<right_86>
    adds x9, x9, x<lo_87>
    adcs x10, x10, x<hi_88>
    adc x<carry_high_76>, x<carry_high_76>, xzr
    ldr x<left_89>, [x1, #120]
    ldr x<right_90>, [x2, #96]
    mul x<lo_91>, x<left_89>, x<right_90>
    umulh x<hi_92>, x<left_89>, x<right_90>
    adds x9, x9, x<lo_91>
    adcs x10, x10, x<hi_92>
    adc x<carry_high_76>, x<carry_high_76>, xzr
    str x9, [x3, #984]
    mov x9, x10
    mov x10, x<carry_high_76>
slothy_zone6_end:

    // Finish the remaining scalar columns.
slothy_zone7_begin:
    mov x<carry_high_1>, #0
    ldr x<left_2>, [x1, #104]
    ldr x<right_3>, [x2, #120]
    mul x<lo_4>, x<left_2>, x<right_3>
    umulh x<hi_5>, x<left_2>, x<right_3>
    adds x9, x9, x<lo_4>
    adcs x10, x10, x<hi_5>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_6>, [x1, #112]
    ldr x<right_7>, [x2, #112]
    mul x<lo_8>, x<left_6>, x<right_7>
    umulh x<hi_9>, x<left_6>, x<right_7>
    adds x9, x9, x<lo_8>
    adcs x10, x10, x<hi_9>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    ldr x<left_10>, [x1, #120]
    ldr x<right_11>, [x2, #104]
    mul x<lo_12>, x<left_10>, x<right_11>
    umulh x<hi_13>, x<left_10>, x<right_11>
    adds x9, x9, x<lo_12>
    adcs x10, x10, x<hi_13>
    adc x<carry_high_1>, x<carry_high_1>, xzr
    str x9, [x3, #992]
    mov x9, x10
    mov x10, x<carry_high_1>
    mov x<carry_high_14>, #0
    ldr x<left_15>, [x1, #112]
    ldr x<right_16>, [x2, #120]
    mul x<lo_17>, x<left_15>, x<right_16>
    umulh x<hi_18>, x<left_15>, x<right_16>
    adds x9, x9, x<lo_17>
    adcs x10, x10, x<hi_18>
    adc x<carry_high_14>, x<carry_high_14>, xzr
    ldr x<left_19>, [x1, #120]
    ldr x<right_20>, [x2, #112]
    mul x<lo_21>, x<left_19>, x<right_20>
    umulh x<hi_22>, x<left_19>, x<right_20>
    adds x9, x9, x<lo_21>
    adcs x10, x10, x<hi_22>
    adc x<carry_high_14>, x<carry_high_14>, xzr
    str x9, [x3, #1000]
    mov x9, x10
    mov x10, x<carry_high_14>
    mov x<carry_high_23>, #0
    ldr x<left_24>, [x1, #120]
    ldr x<right_25>, [x2, #120]
    mul x<lo_26>, x<left_24>, x<right_25>
    umulh x<hi_27>, x<left_24>, x<right_25>
    adds x9, x9, x<lo_26>
    adcs x10, x10, x<hi_27>
    adc x<carry_high_23>, x<carry_high_23>, xzr
    str x9, [x3, #1008]
    mov x9, x10
    mov x10, x<carry_high_23>
    str x9, [x3, #1016]
slothy_zone7_end:

    // Add the independent NTT diagonal and residual Comba product.
slothy_zone8_begin:
    ldr x<output_word_1>, [x3, #512]
    str x<output_word_1>, [x0, #0]
    ldr x<output_word_2>, [x3, #520]
    str x<output_word_2>, [x0, #8]
    ldr x<output_word_3>, [x3, #528]
    str x<output_word_3>, [x0, #16]
    ldr x<output_word_4>, [x3, #536]
    str x<output_word_4>, [x0, #24]
    ldr x<output_word_5>, [x3, #800]
    ldr x<ntt_word_6>, [x3, #544]
    adds x<output_word_5>, x<output_word_5>, x<ntt_word_6>
    str x<output_word_5>, [x0, #32]
    ldr x<output_word_7>, [x3, #808]
    ldr x<ntt_word_8>, [x3, #552]
    adcs x<output_word_7>, x<output_word_7>, x<ntt_word_8>
    str x<output_word_7>, [x0, #40]
    ldr x<output_word_9>, [x3, #816]
    ldr x<ntt_word_10>, [x3, #560]
    adcs x<output_word_9>, x<output_word_9>, x<ntt_word_10>
    str x<output_word_9>, [x0, #48]
    ldr x<output_word_11>, [x3, #824]
    ldr x<ntt_word_12>, [x3, #568]
    adcs x<output_word_11>, x<output_word_11>, x<ntt_word_12>
    str x<output_word_11>, [x0, #56]
    ldr x<output_word_13>, [x3, #832]
    adcs x<output_word_13>, x<output_word_13>, xzr
    str x<output_word_13>, [x0, #64]
    ldr x<output_word_14>, [x3, #840]
    adcs x<output_word_14>, x<output_word_14>, xzr
    str x<output_word_14>, [x0, #72]
    ldr x<output_word_15>, [x3, #848]
    adcs x<output_word_15>, x<output_word_15>, xzr
    str x<output_word_15>, [x0, #80]
    ldr x<output_word_16>, [x3, #856]
    adcs x<output_word_16>, x<output_word_16>, xzr
    str x<output_word_16>, [x0, #88]
    ldr x<output_word_17>, [x3, #864]
    adcs x<output_word_17>, x<output_word_17>, xzr
    str x<output_word_17>, [x0, #96]
    ldr x<output_word_18>, [x3, #872]
    adcs x<output_word_18>, x<output_word_18>, xzr
    str x<output_word_18>, [x0, #104]
    ldr x<output_word_19>, [x3, #880]
    adcs x<output_word_19>, x<output_word_19>, xzr
    str x<output_word_19>, [x0, #112]
    ldr x<output_word_20>, [x3, #888]
    adcs x<output_word_20>, x<output_word_20>, xzr
    str x<output_word_20>, [x0, #120]
    ldr x<output_word_21>, [x3, #896]
    adcs x<output_word_21>, x<output_word_21>, xzr
    str x<output_word_21>, [x0, #128]
    ldr x<output_word_22>, [x3, #904]
    adcs x<output_word_22>, x<output_word_22>, xzr
    str x<output_word_22>, [x0, #136]
    ldr x<output_word_23>, [x3, #912]
    adcs x<output_word_23>, x<output_word_23>, xzr
    str x<output_word_23>, [x0, #144]
    ldr x<output_word_24>, [x3, #920]
    adcs x<output_word_24>, x<output_word_24>, xzr
    str x<output_word_24>, [x0, #152]
    ldr x<output_word_25>, [x3, #928]
    adcs x<output_word_25>, x<output_word_25>, xzr
    str x<output_word_25>, [x0, #160]
    ldr x<output_word_26>, [x3, #936]
    adcs x<output_word_26>, x<output_word_26>, xzr
    str x<output_word_26>, [x0, #168]
    ldr x<output_word_27>, [x3, #944]
    adcs x<output_word_27>, x<output_word_27>, xzr
    str x<output_word_27>, [x0, #176]
    ldr x<output_word_28>, [x3, #952]
    adcs x<output_word_28>, x<output_word_28>, xzr
    str x<output_word_28>, [x0, #184]
    ldr x<output_word_29>, [x3, #960]
    adcs x<output_word_29>, x<output_word_29>, xzr
    str x<output_word_29>, [x0, #192]
    ldr x<output_word_30>, [x3, #968]
    adcs x<output_word_30>, x<output_word_30>, xzr
    str x<output_word_30>, [x0, #200]
    ldr x<output_word_31>, [x3, #976]
    adcs x<output_word_31>, x<output_word_31>, xzr
    str x<output_word_31>, [x0, #208]
    ldr x<output_word_32>, [x3, #984]
    adcs x<output_word_32>, x<output_word_32>, xzr
    str x<output_word_32>, [x0, #216]
    ldr x<output_word_33>, [x3, #992]
    adcs x<output_word_33>, x<output_word_33>, xzr
    str x<output_word_33>, [x0, #224]
    ldr x<output_word_34>, [x3, #1000]
    adcs x<output_word_34>, x<output_word_34>, xzr
    str x<output_word_34>, [x0, #232]
    ldr x<output_word_35>, [x3, #1008]
    adcs x<output_word_35>, x<output_word_35>, xzr
    str x<output_word_35>, [x0, #240]
    ldr x<output_word_36>, [x3, #1016]
    adcs x<output_word_36>, x<output_word_36>, xzr
    str x<output_word_36>, [x0, #248]
slothy_zone8_end:
    add sp, sp, #2048
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul1024, .-mul1024

.section .rodata
.p2align 4
.Lmul1024_ntt_p0_forward:
    .word 1, -3227876, 3764867, 2663378
    .word 256, -827143915, 964747974, 682491182
    .word -3145678, 2815639, 3542485, -434125
    .word -806080660, 721508096, 907762539, -111244624
    .word 3761513, 1460718, -1221177, 3370349
    .word 963888510, 374309300, -312926867, 863652652
    .word 3201494, 642628, -2682288, -676590
    .word 820383522, 164673562, -687336873, -173376332
    .word 3572223, -1714295, 1005239, 1674615
    .word 915382907, -439288460, 257592709, 429120452
    .word 3201430, -2283733, -601683, -3524442
    .word 820367122, -585207070, -154181397, -903139016
    .word 3765607, 2453983, 557458, -4063053
    .word 964937599, 628833668, 142848732, -1041158200
    .word -2883726, -3585098, 2129892, -1335936
    .word -738955404, -918682129, 545785280, -342333886
    .word 1, 3764867, -3145678, 3542485
    .word 256, 964747974, -806080660, 907762539
    .word 3761513, -1221177, 3201494, -2682288
    .word 963888510, -312926867, 820383522, -687336873
    .word 3572223, 1005239, 3201430, -601683
    .word 915382907, 257592709, 820367122, -154181397
    .word 3765607, 557458, -2883726, 2129892
    .word 964937599, 142848732, -738955404, 545785280
    .word 1, -3145678, 3761513, 3201494
    .word 256, -806080660, 963888510, 820383522
    .word 3572223, 3201430, 3765607, -2883726
    .word 915382907, 820367122, 964937599, -738955404
.Lmul1024_ntt_p0_forward_small:
    .word 1, 3761513, 3572223, 3765607
    .word 256, 963888510, 915382907, 964937599
    .word 1, 3572223, 1, 3572223
    .word 256, 915382907, 256, 915382907
    .word 8380417, 8380417, 8380417, 8380417
    .word 58728449, 58728449, 58728449, 58728449
    .word 65528, 65528, 65528, 65528
    .word 16791564, 16791564, 16791564, 16791564
.Lmul1024_ntt_p0_inverse:
    .word 1, 1335936, -2129892, 3585098
    .word 256, 342333886, -545785280, 918682129
    .word 2883726, 4063053, -557458, -2453983
    .word 738955404, 1041158200, -142848732, -628833668
    .word -3765607, 3524442, 601683, 2283733
    .word -964937599, 903139016, 154181397, 585207070
    .word -3201430, -1674615, -1005239, 1714295
    .word -820367122, -429120452, -257592709, 439288460
    .word -3572223, 676590, 2682288, -642628
    .word -915382907, 173376332, 687336873, -164673562
    .word -3201494, -3370349, 1221177, -1460718
    .word -820383522, -863652652, 312926867, -374309300
    .word -3761513, 434125, -3542485, -2815639
    .word -963888510, 111244624, -907762539, -721508096
    .word 3145678, -2663378, -3764867, 3227876
    .word 806080660, -682491182, -964747974, 827143915
    .word 1, -2129892, 2883726, -557458
    .word 256, -545785280, 738955404, -142848732
    .word -3765607, 601683, -3201430, -1005239
    .word -964937599, 154181397, -820367122, -257592709
    .word -3572223, 2682288, -3201494, 1221177
    .word -915382907, 687336873, -820383522, 312926867
    .word -3761513, -3542485, 3145678, -3764867
    .word -963888510, -907762539, 806080660, -964747974
    .word 1, 2883726, -3765607, -3201430
    .word 256, 738955404, -964937599, -820367122
    .word -3572223, -3201494, -3761513, 3145678
    .word -915382907, -820383522, -963888510, 806080660
.Lmul1024_ntt_p0_inverse_small:
    .word 1, -3765607, -3572223, -3761513
    .word 256, -964937599, -915382907, -963888510
    .word 1, -3572223, 1, -3572223
    .word 256, -915382907, 256, -915382907
.Lmul1024_ntt_pack:
    .word 1, 256, 65536, 16777216
.section .note.GNU-stack,"",%progbits
