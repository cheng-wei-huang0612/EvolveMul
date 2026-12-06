// @id: mull_1024bits__26
// @tags: ntt, hybrid, karatsuba, radix256, neon
// @parent: mull_1024bits__17
// @note: Three 512-bit exact NTT subproducts from four forward spectra and frequency-domain Karatsuba.
// @region-live-gprs: x3, x4, x5, x6, x7, x8

// Diagonal coefficients are at most 64*255^2 and cross coefficients at most 2*64*255^2.
// Individual degrees are at most 126. Shift the cross and high polynomials by 64 and 128 bytes.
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

    // Half-input x1 byte 0, column 0.
slothy_zone0_begin:
    ldr s<bytes_1>, [x1, #0]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #0]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #8]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #64]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #16]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #128]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #24]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #192]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #32]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #256]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #40]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #320]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #48]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #384]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #56]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #448]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #512]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #576]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #640]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #704]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #768]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #832]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #896]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<mul_137>, [x3, #32]
    str q<add_139>, [x3, #64]
    str q<mul_141>, [x3, #96]
    str q<add_143>, [x3, #128]
    str q<mul_145>, [x3, #160]
    str q<add_147>, [x3, #192]
    str q<mul_149>, [x3, #224]
    str q<add_151>, [x3, #256]
    str q<mul_153>, [x3, #288]
    str q<add_155>, [x3, #320]
    str q<mul_157>, [x3, #352]
    str q<add_159>, [x3, #384]
    str q<mul_161>, [x3, #416]
    str q<add_163>, [x3, #448]
    str q<mul_165>, [x3, #480]
slothy_zone0_end:

    // Half-input x1 byte 0, column 4.
slothy_zone1_begin:
    ldr s<bytes_1>, [x1, #4]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #32]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #12]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #96]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #20]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #160]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #28]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #224]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #36]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #288]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #44]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #352]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #52]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #416]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #60]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #480]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #544]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #608]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #672]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #736]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #800]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #864]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #928]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<add_135>, [x3, #16]
    str q<mul_137>, [x3, #48]
    str q<add_139>, [x3, #80]
    str q<mul_141>, [x3, #112]
    str q<add_143>, [x3, #144]
    str q<mul_145>, [x3, #176]
    str q<add_147>, [x3, #208]
    str q<mul_149>, [x3, #240]
    str q<add_151>, [x3, #272]
    str q<mul_153>, [x3, #304]
    str q<add_155>, [x3, #336]
    str q<mul_157>, [x3, #368]
    str q<add_159>, [x3, #400]
    str q<mul_161>, [x3, #432]
    str q<add_163>, [x3, #464]
    str q<mul_165>, [x3, #496]
slothy_zone1_end:

    // Half-input x1 byte 64, column 0.
slothy_zone2_begin:
    ldr s<bytes_1>, [x1, #64]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #0]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #72]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #64]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #80]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #128]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #88]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #192]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #96]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #256]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #104]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #320]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #112]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #384]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #120]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #448]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #512]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #576]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #640]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #704]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #768]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #832]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #896]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<add_135>, [x3, #512]
    str q<mul_137>, [x3, #544]
    str q<add_139>, [x3, #576]
    str q<mul_141>, [x3, #608]
    str q<add_143>, [x3, #640]
    str q<mul_145>, [x3, #672]
    str q<add_147>, [x3, #704]
    str q<mul_149>, [x3, #736]
    str q<add_151>, [x3, #768]
    str q<mul_153>, [x3, #800]
    str q<add_155>, [x3, #832]
    str q<mul_157>, [x3, #864]
    str q<add_159>, [x3, #896]
    str q<mul_161>, [x3, #928]
    str q<add_163>, [x3, #960]
    str q<mul_165>, [x3, #992]
slothy_zone2_end:

    // Half-input x1 byte 64, column 4.
slothy_zone3_begin:
    ldr s<bytes_1>, [x1, #68]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #32]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #76]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #96]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #84]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #160]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #92]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #224]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #100]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #288]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #108]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #352]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #116]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #416]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #124]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #480]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #544]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #608]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #672]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #736]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #800]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #864]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #928]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<add_135>, [x3, #528]
    str q<mul_137>, [x3, #560]
    str q<add_139>, [x3, #592]
    str q<mul_141>, [x3, #624]
    str q<add_143>, [x3, #656]
    str q<mul_145>, [x3, #688]
    str q<add_147>, [x3, #720]
    str q<mul_149>, [x3, #752]
    str q<add_151>, [x3, #784]
    str q<mul_153>, [x3, #816]
    str q<add_155>, [x3, #848]
    str q<mul_157>, [x3, #880]
    str q<add_159>, [x3, #912]
    str q<mul_161>, [x3, #944]
    str q<add_163>, [x3, #976]
    str q<mul_165>, [x3, #1008]
slothy_zone3_end:

    // Half-input x2 byte 0, column 0.
slothy_zone4_begin:
    ldr s<bytes_1>, [x2, #0]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #0]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #8]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #64]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #16]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #128]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #24]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #192]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #32]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #256]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #40]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #320]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #48]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #384]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #56]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #448]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #512]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #576]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #640]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #704]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #768]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #832]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #896]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<add_135>, [x8, #0]
    str q<mul_137>, [x8, #32]
    str q<add_139>, [x8, #64]
    str q<mul_141>, [x8, #96]
    str q<add_143>, [x8, #128]
    str q<mul_145>, [x8, #160]
    str q<add_147>, [x8, #192]
    str q<mul_149>, [x8, #224]
    str q<add_151>, [x8, #256]
    str q<mul_153>, [x8, #288]
    str q<add_155>, [x8, #320]
    str q<mul_157>, [x8, #352]
    str q<add_159>, [x8, #384]
    str q<mul_161>, [x8, #416]
    str q<add_163>, [x8, #448]
    str q<mul_165>, [x8, #480]
slothy_zone4_end:

    // Half-input x2 byte 0, column 4.
slothy_zone5_begin:
    ldr s<bytes_1>, [x2, #4]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #32]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #12]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #96]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #20]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #160]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #28]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #224]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #36]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #288]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #44]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #352]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #52]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #416]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #60]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #480]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #544]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #608]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #672]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #736]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #800]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #864]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #928]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<add_135>, [x8, #16]
    str q<mul_137>, [x8, #48]
    str q<add_139>, [x8, #80]
    str q<mul_141>, [x8, #112]
    str q<add_143>, [x8, #144]
    str q<mul_145>, [x8, #176]
    str q<add_147>, [x8, #208]
    str q<mul_149>, [x8, #240]
    str q<add_151>, [x8, #272]
    str q<mul_153>, [x8, #304]
    str q<add_155>, [x8, #336]
    str q<mul_157>, [x8, #368]
    str q<add_159>, [x8, #400]
    str q<mul_161>, [x8, #432]
    str q<add_163>, [x8, #464]
    str q<mul_165>, [x8, #496]
slothy_zone5_end:

    // Half-input x2 byte 64, column 0.
slothy_zone6_begin:
    ldr s<bytes_1>, [x2, #64]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #0]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #72]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #64]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #80]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #128]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #88]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #192]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #96]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #256]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #104]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #320]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #112]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #384]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #120]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #448]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #512]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #576]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #640]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #704]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #768]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #832]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #896]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<add_135>, [x8, #512]
    str q<mul_137>, [x8, #544]
    str q<add_139>, [x8, #576]
    str q<mul_141>, [x8, #608]
    str q<add_143>, [x8, #640]
    str q<mul_145>, [x8, #672]
    str q<add_147>, [x8, #704]
    str q<mul_149>, [x8, #736]
    str q<add_151>, [x8, #768]
    str q<mul_153>, [x8, #800]
    str q<add_155>, [x8, #832]
    str q<mul_157>, [x8, #864]
    str q<add_159>, [x8, #896]
    str q<mul_161>, [x8, #928]
    str q<add_163>, [x8, #960]
    str q<mul_165>, [x8, #992]
slothy_zone6_end:

    // Half-input x2 byte 64, column 4.
slothy_zone7_begin:
    ldr s<bytes_1>, [x2, #68]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #32]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #76]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #96]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #84]
    uxtl v<halfwords_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halfwords_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #160]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #92]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #224]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #100]
    uxtl v<halfwords_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halfwords_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #288]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #108]
    uxtl v<halfwords_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #352]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #116]
    uxtl v<halfwords_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halfwords_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #416]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #124]
    uxtl v<halfwords_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halfwords_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #480]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x4, #544]
    add v<add_59>.4s, v<digits_3>.4s, v<digits_31>.4s
    sub v<sub_60>.4s, v<digits_3>.4s, v<digits_31>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<load_hi_58>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<mul_6>.4s, v<mul_34>.4s
    sub v<sub_64>.4s, v<mul_6>.4s, v<mul_34>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<load_lo_57>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<load_hi_58>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    ldp q<load_lo_67>, q<load_hi_68>, [x4, #608]
    add v<add_69>.4s, v<digits_10>.4s, v<digits_38>.4s
    sub v<sub_70>.4s, v<digits_10>.4s, v<digits_38>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_68>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_13>.4s, v<mul_41>.4s
    sub v<sub_74>.4s, v<mul_13>.4s, v<mul_41>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_67>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_68>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    ldp q<load_lo_77>, q<load_hi_78>, [x4, #672]
    add v<add_79>.4s, v<digits_17>.4s, v<digits_45>.4s
    sub v<sub_80>.4s, v<digits_17>.4s, v<digits_45>.4s
    mul v<mul_81>.4s, v<sub_80>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_80>.4s, v<load_hi_78>.4s
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<mul_20>.4s, v<mul_48>.4s
    sub v<sub_84>.4s, v<mul_20>.4s, v<mul_48>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<load_lo_77>.4s
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<load_hi_78>.4s
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x4, #736]
    add v<add_89>.4s, v<digits_24>.4s, v<digits_52>.4s
    sub v<sub_90>.4s, v<digits_24>.4s, v<digits_52>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<load_hi_88>.4s
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<mul_27>.4s, v<mul_55>.4s
    sub v<sub_94>.4s, v<mul_27>.4s, v<mul_55>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<load_hi_88>.4s
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x4, #800]
    add v<add_99>.4s, v<add_59>.4s, v<add_79>.4s
    sub v<sub_100>.4s, v<add_59>.4s, v<add_79>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_98>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_61>.4s, v<mul_81>.4s
    sub v<sub_104>.4s, v<mul_61>.4s, v<mul_81>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_98>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_63>.4s, v<add_83>.4s
    sub v<sub_108>.4s, v<add_63>.4s, v<add_83>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_98>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<mul_65>.4s, v<mul_85>.4s
    sub v<sub_112>.4s, v<mul_65>.4s, v<mul_85>.4s
    mul v<mul_113>.4s, v<sub_112>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_112>.4s, v<load_hi_98>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    ldp q<load_lo_115>, q<load_hi_116>, [x4, #864]
    add v<add_117>.4s, v<add_69>.4s, v<add_89>.4s
    sub v<sub_118>.4s, v<add_69>.4s, v<add_89>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_116>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_71>.4s, v<mul_91>.4s
    sub v<sub_122>.4s, v<mul_71>.4s, v<mul_91>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_116>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_73>.4s, v<add_93>.4s
    sub v<sub_126>.4s, v<add_73>.4s, v<add_93>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<load_hi_116>.4s
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<mul_75>.4s, v<mul_95>.4s
    sub v<sub_130>.4s, v<mul_75>.4s, v<mul_95>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<load_lo_115>.4s
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<load_hi_116>.4s
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x4, #928]
    add v<add_135>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_136>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_134>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_140>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_134>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_144>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_134>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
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
    str q<add_135>, [x8, #528]
    str q<mul_137>, [x8, #560]
    str q<add_139>, [x8, #592]
    str q<mul_141>, [x8, #624]
    str q<add_143>, [x8, #656]
    str q<mul_145>, [x8, #688]
    str q<add_147>, [x8, #720]
    str q<mul_149>, [x8, #752]
    str q<add_151>, [x8, #784]
    str q<mul_153>, [x8, #816]
    str q<add_155>, [x8, #848]
    str q<mul_157>, [x8, #880]
    str q<add_159>, [x8, #912]
    str q<mul_161>, [x8, #944]
    str q<add_163>, [x8, #976]
    str q<mul_165>, [x8, #1008]
slothy_zone7_end:

    // Fused short layers and three products at byte 0.
slothy_zone8_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_x3_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_x3_32]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #512] // @slothy:reads=[ntt_x3_512]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #544] // @slothy:reads=[ntt_x3_544]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #0] // @slothy:reads=[ntt_x8_0]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #32] // @slothy:reads=[ntt_x8_32]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #512] // @slothy:reads=[ntt_x8_512]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #544] // @slothy:reads=[ntt_x8_544]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #0] // @slothy:writes=[ntt_x3_0]
    stp q<add_253>, q<sub_254>, [x3, #32] // @slothy:writes=[ntt_x3_32]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #512] // @slothy:writes=[ntt_x3_512]
    stp q<add_279>, q<sub_280>, [x3, #544] // @slothy:writes=[ntt_x3_544]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #0] // @slothy:writes=[ntt_x8_0]
    stp q<add_305>, q<sub_306>, [x8, #32] // @slothy:writes=[ntt_x8_32]
slothy_zone8_end:

    // Fused short layers and three products at byte 64.
slothy_zone9_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #64] // @slothy:reads=[ntt_x3_64]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #96] // @slothy:reads=[ntt_x3_96]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #576] // @slothy:reads=[ntt_x3_576]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #608] // @slothy:reads=[ntt_x3_608]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #64] // @slothy:reads=[ntt_x8_64]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #96] // @slothy:reads=[ntt_x8_96]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #576] // @slothy:reads=[ntt_x8_576]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #608] // @slothy:reads=[ntt_x8_608]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #64] // @slothy:writes=[ntt_x3_64]
    stp q<add_253>, q<sub_254>, [x3, #96] // @slothy:writes=[ntt_x3_96]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #576] // @slothy:writes=[ntt_x3_576]
    stp q<add_279>, q<sub_280>, [x3, #608] // @slothy:writes=[ntt_x3_608]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #64] // @slothy:writes=[ntt_x8_64]
    stp q<add_305>, q<sub_306>, [x8, #96] // @slothy:writes=[ntt_x8_96]
slothy_zone9_end:

    // Fused short layers and three products at byte 128.
slothy_zone10_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_x3_128]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_x3_160]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #640] // @slothy:reads=[ntt_x3_640]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #672] // @slothy:reads=[ntt_x3_672]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #128] // @slothy:reads=[ntt_x8_128]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #160] // @slothy:reads=[ntt_x8_160]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #640] // @slothy:reads=[ntt_x8_640]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #672] // @slothy:reads=[ntt_x8_672]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #128] // @slothy:writes=[ntt_x3_128]
    stp q<add_253>, q<sub_254>, [x3, #160] // @slothy:writes=[ntt_x3_160]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #640] // @slothy:writes=[ntt_x3_640]
    stp q<add_279>, q<sub_280>, [x3, #672] // @slothy:writes=[ntt_x3_672]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #128] // @slothy:writes=[ntt_x8_128]
    stp q<add_305>, q<sub_306>, [x8, #160] // @slothy:writes=[ntt_x8_160]
slothy_zone10_end:

    // Fused short layers and three products at byte 192.
slothy_zone11_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #192] // @slothy:reads=[ntt_x3_192]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #224] // @slothy:reads=[ntt_x3_224]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #704] // @slothy:reads=[ntt_x3_704]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #736] // @slothy:reads=[ntt_x3_736]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #192] // @slothy:reads=[ntt_x8_192]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #224] // @slothy:reads=[ntt_x8_224]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #704] // @slothy:reads=[ntt_x8_704]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #736] // @slothy:reads=[ntt_x8_736]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #192] // @slothy:writes=[ntt_x3_192]
    stp q<add_253>, q<sub_254>, [x3, #224] // @slothy:writes=[ntt_x3_224]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #704] // @slothy:writes=[ntt_x3_704]
    stp q<add_279>, q<sub_280>, [x3, #736] // @slothy:writes=[ntt_x3_736]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #192] // @slothy:writes=[ntt_x8_192]
    stp q<add_305>, q<sub_306>, [x8, #224] // @slothy:writes=[ntt_x8_224]
slothy_zone11_end:

    // Fused short layers and three products at byte 256.
slothy_zone12_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #256] // @slothy:reads=[ntt_x3_256]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #288] // @slothy:reads=[ntt_x3_288]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #768] // @slothy:reads=[ntt_x3_768]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #800] // @slothy:reads=[ntt_x3_800]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #256] // @slothy:reads=[ntt_x8_256]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #288] // @slothy:reads=[ntt_x8_288]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #768] // @slothy:reads=[ntt_x8_768]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #800] // @slothy:reads=[ntt_x8_800]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #256] // @slothy:writes=[ntt_x3_256]
    stp q<add_253>, q<sub_254>, [x3, #288] // @slothy:writes=[ntt_x3_288]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #768] // @slothy:writes=[ntt_x3_768]
    stp q<add_279>, q<sub_280>, [x3, #800] // @slothy:writes=[ntt_x3_800]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #256] // @slothy:writes=[ntt_x8_256]
    stp q<add_305>, q<sub_306>, [x8, #288] // @slothy:writes=[ntt_x8_288]
slothy_zone12_end:

    // Fused short layers and three products at byte 320.
slothy_zone13_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #320] // @slothy:reads=[ntt_x3_320]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #352] // @slothy:reads=[ntt_x3_352]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #832] // @slothy:reads=[ntt_x3_832]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #864] // @slothy:reads=[ntt_x3_864]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #320] // @slothy:reads=[ntt_x8_320]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #352] // @slothy:reads=[ntt_x8_352]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #832] // @slothy:reads=[ntt_x8_832]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #864] // @slothy:reads=[ntt_x8_864]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #320] // @slothy:writes=[ntt_x3_320]
    stp q<add_253>, q<sub_254>, [x3, #352] // @slothy:writes=[ntt_x3_352]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #832] // @slothy:writes=[ntt_x3_832]
    stp q<add_279>, q<sub_280>, [x3, #864] // @slothy:writes=[ntt_x3_864]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #320] // @slothy:writes=[ntt_x8_320]
    stp q<add_305>, q<sub_306>, [x8, #352] // @slothy:writes=[ntt_x8_352]
slothy_zone13_end:

    // Fused short layers and three products at byte 384.
slothy_zone14_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #384] // @slothy:reads=[ntt_x3_384]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #416] // @slothy:reads=[ntt_x3_416]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #896] // @slothy:reads=[ntt_x3_896]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #928] // @slothy:reads=[ntt_x3_928]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #384] // @slothy:reads=[ntt_x8_384]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #416] // @slothy:reads=[ntt_x8_416]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #896] // @slothy:reads=[ntt_x8_896]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #928] // @slothy:reads=[ntt_x8_928]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #384] // @slothy:writes=[ntt_x3_384]
    stp q<add_253>, q<sub_254>, [x3, #416] // @slothy:writes=[ntt_x3_416]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #896] // @slothy:writes=[ntt_x3_896]
    stp q<add_279>, q<sub_280>, [x3, #928] // @slothy:writes=[ntt_x3_928]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #384] // @slothy:writes=[ntt_x8_384]
    stp q<add_305>, q<sub_306>, [x8, #416] // @slothy:writes=[ntt_x8_416]
slothy_zone14_end:

    // Fused short layers and three products at byte 448.
slothy_zone15_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #448] // @slothy:reads=[ntt_x3_448]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #480] // @slothy:reads=[ntt_x3_480]
    ldp q<load_lo_5>, q<load_hi_6>, [x5, #0]
    add v<add_7>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_8>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_9>.4s, v<sub_8>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_10>.4s, v<sub_8>.4s, v<load_hi_6>.4s
    mls v<mul_9>.4s, v<sqrdmulh_10>.4s, v28.4s
    add v<add_11>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_6>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    zip1 v<zip1_15>.4s, v<add_7>.4s, v<mul_9>.4s
    zip2 v<zip2_16>.4s, v<add_7>.4s, v<mul_9>.4s
    zip1 v<zip1_17>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_18>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_19>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip2 v<zip2_20>.2d, v<zip1_15>.2d, v<zip1_17>.2d
    zip1 v<zip1_21>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    zip2 v<zip2_22>.2d, v<zip2_16>.2d, v<zip2_18>.2d
    add v<add_23>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    add v<add_24>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    sub v<sub_25>.4s, v<zip1_19>.4s, v<zip1_21>.4s
    sub v<sub_26>.4s, v<zip2_20>.4s, v<zip2_22>.4s
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #32]
    mul v<root4_product_29>.4s, v<sub_26>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_30>.4s, v<sub_26>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_29>.4s, v<root4_quotient_30>.4s, v28.4s
    add v<add_31>.4s, v<add_23>.4s, v<add_24>.4s
    sub v<sub_32>.4s, v<add_23>.4s, v<add_24>.4s
    add v<add_33>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    sub v<sub_34>.4s, v<sub_25>.4s, v<root4_product_29>.4s
    ldp q<load_lo_35>, q<load_hi_36>, [x3, #960] // @slothy:reads=[ntt_x3_960]
    ldp q<load_lo_37>, q<load_hi_38>, [x3, #992] // @slothy:reads=[ntt_x3_992]
    add v<add_39>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    sub v<sub_40>.4s, v<load_lo_35>.4s, v<load_hi_36>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_6>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    sub v<sub_44>.4s, v<load_lo_37>.4s, v<load_hi_38>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_6>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    zip1 v<zip1_47>.4s, v<add_39>.4s, v<mul_41>.4s
    zip2 v<zip2_48>.4s, v<add_39>.4s, v<mul_41>.4s
    zip1 v<zip1_49>.4s, v<add_43>.4s, v<mul_45>.4s
    zip2 v<zip2_50>.4s, v<add_43>.4s, v<mul_45>.4s
    zip1 v<zip1_51>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip2 v<zip2_52>.2d, v<zip1_47>.2d, v<zip1_49>.2d
    zip1 v<zip1_53>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    zip2 v<zip2_54>.2d, v<zip2_48>.2d, v<zip2_50>.2d
    add v<add_55>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    add v<add_56>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    sub v<sub_57>.4s, v<zip1_51>.4s, v<zip1_53>.4s
    sub v<sub_58>.4s, v<zip2_52>.4s, v<zip2_54>.4s
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #448] // @slothy:reads=[ntt_x8_448]
    ldp q<load_lo_67>, q<load_hi_68>, [x8, #480] // @slothy:reads=[ntt_x8_480]
    add v<add_69>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    sub v<sub_70>.4s, v<load_lo_65>.4s, v<load_hi_66>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<load_hi_6>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    sub v<sub_74>.4s, v<load_lo_67>.4s, v<load_hi_68>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<load_hi_6>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    zip1 v<zip1_77>.4s, v<add_69>.4s, v<mul_71>.4s
    zip2 v<zip2_78>.4s, v<add_69>.4s, v<mul_71>.4s
    zip1 v<zip1_79>.4s, v<add_73>.4s, v<mul_75>.4s
    zip2 v<zip2_80>.4s, v<add_73>.4s, v<mul_75>.4s
    zip1 v<zip1_81>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip2 v<zip2_82>.2d, v<zip1_77>.2d, v<zip1_79>.2d
    zip1 v<zip1_83>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    zip2 v<zip2_84>.2d, v<zip2_78>.2d, v<zip2_80>.2d
    add v<add_85>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    add v<add_86>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    sub v<sub_87>.4s, v<zip1_81>.4s, v<zip1_83>.4s
    sub v<sub_88>.4s, v<zip2_82>.4s, v<zip2_84>.4s
    mul v<root4_product_89>.4s, v<sub_88>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_90>.4s, v<sub_88>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_89>.4s, v<root4_quotient_90>.4s, v28.4s
    add v<add_91>.4s, v<add_85>.4s, v<add_86>.4s
    sub v<sub_92>.4s, v<add_85>.4s, v<add_86>.4s
    add v<add_93>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    sub v<sub_94>.4s, v<sub_87>.4s, v<root4_product_89>.4s
    ldp q<load_lo_95>, q<load_hi_96>, [x8, #960] // @slothy:reads=[ntt_x8_960]
    ldp q<load_lo_97>, q<load_hi_98>, [x8, #992] // @slothy:reads=[ntt_x8_992]
    add v<add_99>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    sub v<sub_100>.4s, v<load_lo_95>.4s, v<load_hi_96>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_6>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    sub v<sub_104>.4s, v<load_lo_97>.4s, v<load_hi_98>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_5>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_6>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    zip1 v<zip1_107>.4s, v<add_99>.4s, v<mul_101>.4s
    zip2 v<zip2_108>.4s, v<add_99>.4s, v<mul_101>.4s
    zip1 v<zip1_109>.4s, v<add_103>.4s, v<mul_105>.4s
    zip2 v<zip2_110>.4s, v<add_103>.4s, v<mul_105>.4s
    zip1 v<zip1_111>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip2 v<zip2_112>.2d, v<zip1_107>.2d, v<zip1_109>.2d
    zip1 v<zip1_113>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    zip2 v<zip2_114>.2d, v<zip2_108>.2d, v<zip2_110>.2d
    add v<add_115>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    add v<add_116>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    sub v<sub_117>.4s, v<zip1_111>.4s, v<zip1_113>.4s
    sub v<sub_118>.4s, v<zip2_112>.4s, v<zip2_114>.4s
    mul v<root4_product_119>.4s, v<sub_118>.4s, v<load_lo_27>.s[1]
    sqrdmulh v<root4_quotient_120>.4s, v<sub_118>.4s, v<load_hi_28>.s[1]
    mls v<root4_product_119>.4s, v<root4_quotient_120>.4s, v28.4s
    add v<add_121>.4s, v<add_115>.4s, v<add_116>.4s
    sub v<sub_122>.4s, v<add_115>.4s, v<add_116>.4s
    add v<add_123>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_124>.4s, v<sub_117>.4s, v<root4_product_119>.4s
    sub v<sub_125>.4s, v<add_61>.4s, v<add_31>.4s
    sub v<sub_126>.4s, v<add_121>.4s, v<add_91>.4s
    srshr v<center_quotient_127>.4s, v<add_91>.4s, #23
    mls v<add_91>.4s, v<center_quotient_127>.4s, v28.4s
    sqdmulh v<sqdmulh_128>.4s, v<add_31>.4s, v<add_91>.4s
    mul v<mul_129>.4s, v<add_91>.4s, v29.4s
    mul v<mul_130>.4s, v<mul_129>.4s, v<add_31>.4s
    sqdmulh v<sqdmulh_131>.4s, v<mul_130>.4s, v28.4s
    sub v<sub_132>.4s, v<sqdmulh_128>.4s, v<sqdmulh_131>.4s
    sshr v<montgomery_product_133>.4s, v<sub_132>.4s, #1
    srshr v<center_quotient_134>.4s, v<add_121>.4s, #23
    mls v<add_121>.4s, v<center_quotient_134>.4s, v28.4s
    sqdmulh v<sqdmulh_135>.4s, v<add_61>.4s, v<add_121>.4s
    mul v<mul_136>.4s, v<add_121>.4s, v29.4s
    mul v<mul_137>.4s, v<mul_136>.4s, v<add_61>.4s
    sqdmulh v<sqdmulh_138>.4s, v<mul_137>.4s, v28.4s
    sub v<sub_139>.4s, v<sqdmulh_135>.4s, v<sqdmulh_138>.4s
    sshr v<montgomery_product_140>.4s, v<sub_139>.4s, #1
    srshr v<center_quotient_141>.4s, v<sub_126>.4s, #23
    mls v<sub_126>.4s, v<center_quotient_141>.4s, v28.4s
    sqdmulh v<sqdmulh_142>.4s, v<sub_125>.4s, v<sub_126>.4s
    mul v<mul_143>.4s, v<sub_126>.4s, v29.4s
    mul v<mul_144>.4s, v<mul_143>.4s, v<sub_125>.4s
    sqdmulh v<sqdmulh_145>.4s, v<mul_144>.4s, v28.4s
    sub v<sub_146>.4s, v<sqdmulh_142>.4s, v<sqdmulh_145>.4s
    sshr v<montgomery_product_147>.4s, v<sub_146>.4s, #1
    add v<add_148>.4s, v<montgomery_product_133>.4s, v<montgomery_product_140>.4s
    sub v<sub_149>.4s, v<add_148>.4s, v<montgomery_product_147>.4s
    sub v<sub_150>.4s, v<sub_62>.4s, v<sub_32>.4s
    sub v<sub_151>.4s, v<sub_122>.4s, v<sub_92>.4s
    srshr v<center_quotient_152>.4s, v<sub_92>.4s, #23
    mls v<sub_92>.4s, v<center_quotient_152>.4s, v28.4s
    sqdmulh v<sqdmulh_153>.4s, v<sub_32>.4s, v<sub_92>.4s
    mul v<mul_154>.4s, v<sub_92>.4s, v29.4s
    mul v<mul_155>.4s, v<mul_154>.4s, v<sub_32>.4s
    sqdmulh v<sqdmulh_156>.4s, v<mul_155>.4s, v28.4s
    sub v<sub_157>.4s, v<sqdmulh_153>.4s, v<sqdmulh_156>.4s
    sshr v<montgomery_product_158>.4s, v<sub_157>.4s, #1
    srshr v<center_quotient_159>.4s, v<sub_122>.4s, #23
    mls v<sub_122>.4s, v<center_quotient_159>.4s, v28.4s
    sqdmulh v<sqdmulh_160>.4s, v<sub_62>.4s, v<sub_122>.4s
    mul v<mul_161>.4s, v<sub_122>.4s, v29.4s
    mul v<mul_162>.4s, v<mul_161>.4s, v<sub_62>.4s
    sqdmulh v<sqdmulh_163>.4s, v<mul_162>.4s, v28.4s
    sub v<sub_164>.4s, v<sqdmulh_160>.4s, v<sqdmulh_163>.4s
    sshr v<montgomery_product_165>.4s, v<sub_164>.4s, #1
    srshr v<center_quotient_166>.4s, v<sub_151>.4s, #23
    mls v<sub_151>.4s, v<center_quotient_166>.4s, v28.4s
    sqdmulh v<sqdmulh_167>.4s, v<sub_150>.4s, v<sub_151>.4s
    mul v<mul_168>.4s, v<sub_151>.4s, v29.4s
    mul v<mul_169>.4s, v<mul_168>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_170>.4s, v<mul_169>.4s, v28.4s
    sub v<sub_171>.4s, v<sqdmulh_167>.4s, v<sqdmulh_170>.4s
    sshr v<montgomery_product_172>.4s, v<sub_171>.4s, #1
    add v<add_173>.4s, v<montgomery_product_158>.4s, v<montgomery_product_165>.4s
    sub v<sub_174>.4s, v<add_173>.4s, v<montgomery_product_172>.4s
    sub v<sub_175>.4s, v<add_63>.4s, v<add_33>.4s
    sub v<sub_176>.4s, v<add_123>.4s, v<add_93>.4s
    srshr v<center_quotient_177>.4s, v<add_93>.4s, #23
    mls v<add_93>.4s, v<center_quotient_177>.4s, v28.4s
    sqdmulh v<sqdmulh_178>.4s, v<add_33>.4s, v<add_93>.4s
    mul v<mul_179>.4s, v<add_93>.4s, v29.4s
    mul v<mul_180>.4s, v<mul_179>.4s, v<add_33>.4s
    sqdmulh v<sqdmulh_181>.4s, v<mul_180>.4s, v28.4s
    sub v<sub_182>.4s, v<sqdmulh_178>.4s, v<sqdmulh_181>.4s
    sshr v<montgomery_product_183>.4s, v<sub_182>.4s, #1
    srshr v<center_quotient_184>.4s, v<add_123>.4s, #23
    mls v<add_123>.4s, v<center_quotient_184>.4s, v28.4s
    sqdmulh v<sqdmulh_185>.4s, v<add_63>.4s, v<add_123>.4s
    mul v<mul_186>.4s, v<add_123>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<add_63>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    srshr v<center_quotient_191>.4s, v<sub_176>.4s, #23
    mls v<sub_176>.4s, v<center_quotient_191>.4s, v28.4s
    sqdmulh v<sqdmulh_192>.4s, v<sub_175>.4s, v<sub_176>.4s
    mul v<mul_193>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_194>.4s, v<mul_193>.4s, v<sub_175>.4s
    sqdmulh v<sqdmulh_195>.4s, v<mul_194>.4s, v28.4s
    sub v<sub_196>.4s, v<sqdmulh_192>.4s, v<sqdmulh_195>.4s
    sshr v<montgomery_product_197>.4s, v<sub_196>.4s, #1
    add v<add_198>.4s, v<montgomery_product_183>.4s, v<montgomery_product_190>.4s
    sub v<sub_199>.4s, v<add_198>.4s, v<montgomery_product_197>.4s
    sub v<sub_200>.4s, v<sub_64>.4s, v<sub_34>.4s
    sub v<sub_201>.4s, v<sub_124>.4s, v<sub_94>.4s
    srshr v<center_quotient_202>.4s, v<sub_94>.4s, #23
    mls v<sub_94>.4s, v<center_quotient_202>.4s, v28.4s
    sqdmulh v<sqdmulh_203>.4s, v<sub_34>.4s, v<sub_94>.4s
    mul v<mul_204>.4s, v<sub_94>.4s, v29.4s
    mul v<mul_205>.4s, v<mul_204>.4s, v<sub_34>.4s
    sqdmulh v<sqdmulh_206>.4s, v<mul_205>.4s, v28.4s
    sub v<sub_207>.4s, v<sqdmulh_203>.4s, v<sqdmulh_206>.4s
    sshr v<montgomery_product_208>.4s, v<sub_207>.4s, #1
    srshr v<center_quotient_209>.4s, v<sub_124>.4s, #23
    mls v<sub_124>.4s, v<center_quotient_209>.4s, v28.4s
    sqdmulh v<sqdmulh_210>.4s, v<sub_64>.4s, v<sub_124>.4s
    mul v<mul_211>.4s, v<sub_124>.4s, v29.4s
    mul v<mul_212>.4s, v<mul_211>.4s, v<sub_64>.4s
    sqdmulh v<sqdmulh_213>.4s, v<mul_212>.4s, v28.4s
    sub v<sub_214>.4s, v<sqdmulh_210>.4s, v<sqdmulh_213>.4s
    sshr v<montgomery_product_215>.4s, v<sub_214>.4s, #1
    srshr v<center_quotient_216>.4s, v<sub_201>.4s, #23
    mls v<sub_201>.4s, v<center_quotient_216>.4s, v28.4s
    sqdmulh v<sqdmulh_217>.4s, v<sub_200>.4s, v<sub_201>.4s
    mul v<mul_218>.4s, v<sub_201>.4s, v29.4s
    mul v<mul_219>.4s, v<mul_218>.4s, v<sub_200>.4s
    sqdmulh v<sqdmulh_220>.4s, v<mul_219>.4s, v28.4s
    sub v<sub_221>.4s, v<sqdmulh_217>.4s, v<sqdmulh_220>.4s
    sshr v<montgomery_product_222>.4s, v<sub_221>.4s, #1
    add v<add_223>.4s, v<montgomery_product_208>.4s, v<montgomery_product_215>.4s
    sub v<sub_224>.4s, v<add_223>.4s, v<montgomery_product_222>.4s
    add v<add_225>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    sub v<sub_226>.4s, v<montgomery_product_133>.4s, v<montgomery_product_158>.4s
    add v<add_227>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    sub v<sub_228>.4s, v<montgomery_product_183>.4s, v<montgomery_product_208>.4s
    ldp q<load_lo_229>, q<load_hi_230>, [x7, #32]
    mul v<root4_product_231>.4s, v<sub_228>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_232>.4s, v<sub_228>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_231>.4s, v<root4_quotient_232>.4s, v28.4s
    add v<add_233>.4s, v<add_225>.4s, v<add_227>.4s
    add v<add_234>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    sub v<sub_235>.4s, v<add_225>.4s, v<add_227>.4s
    sub v<sub_236>.4s, v<sub_226>.4s, v<root4_product_231>.4s
    zip1 v<zip1_237>.4s, v<add_233>.4s, v<add_234>.4s
    zip2 v<zip2_238>.4s, v<add_233>.4s, v<add_234>.4s
    zip1 v<zip1_239>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip2 v<zip2_240>.4s, v<sub_235>.4s, v<sub_236>.4s
    zip1 v<zip1_241>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip2 v<zip2_242>.2d, v<zip1_237>.2d, v<zip1_239>.2d
    zip1 v<zip1_243>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    zip2 v<zip2_244>.2d, v<zip2_238>.2d, v<zip2_240>.2d
    ldp q<load_lo_245>, q<load_hi_246>, [x7, #0]
    mul v<mul_247>.4s, v<zip2_242>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_248>.4s, v<zip2_242>.4s, v<load_hi_246>.4s
    mls v<mul_247>.4s, v<sqrdmulh_248>.4s, v28.4s
    add v<add_249>.4s, v<zip1_241>.4s, v<mul_247>.4s
    sub v<sub_250>.4s, v<zip1_241>.4s, v<mul_247>.4s
    mul v<mul_251>.4s, v<zip2_244>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_252>.4s, v<zip2_244>.4s, v<load_hi_246>.4s
    mls v<mul_251>.4s, v<sqrdmulh_252>.4s, v28.4s
    add v<add_253>.4s, v<zip1_243>.4s, v<mul_251>.4s
    sub v<sub_254>.4s, v<zip1_243>.4s, v<mul_251>.4s
    stp q<add_249>, q<sub_250>, [x3, #448] // @slothy:writes=[ntt_x3_448]
    stp q<add_253>, q<sub_254>, [x3, #480] // @slothy:writes=[ntt_x3_480]
    add v<add_255>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    sub v<sub_256>.4s, v<montgomery_product_140>.4s, v<montgomery_product_165>.4s
    add v<add_257>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    sub v<sub_258>.4s, v<montgomery_product_190>.4s, v<montgomery_product_215>.4s
    mul v<root4_product_259>.4s, v<sub_258>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_260>.4s, v<sub_258>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_259>.4s, v<root4_quotient_260>.4s, v28.4s
    add v<add_261>.4s, v<add_255>.4s, v<add_257>.4s
    add v<add_262>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    sub v<sub_263>.4s, v<add_255>.4s, v<add_257>.4s
    sub v<sub_264>.4s, v<sub_256>.4s, v<root4_product_259>.4s
    zip1 v<zip1_265>.4s, v<add_261>.4s, v<add_262>.4s
    zip2 v<zip2_266>.4s, v<add_261>.4s, v<add_262>.4s
    zip1 v<zip1_267>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip2 v<zip2_268>.4s, v<sub_263>.4s, v<sub_264>.4s
    zip1 v<zip1_269>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip2 v<zip2_270>.2d, v<zip1_265>.2d, v<zip1_267>.2d
    zip1 v<zip1_271>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    zip2 v<zip2_272>.2d, v<zip2_266>.2d, v<zip2_268>.2d
    mul v<mul_273>.4s, v<zip2_270>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_270>.4s, v<load_hi_246>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_269>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_269>.4s, v<mul_273>.4s
    mul v<mul_277>.4s, v<zip2_272>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_278>.4s, v<zip2_272>.4s, v<load_hi_246>.4s
    mls v<mul_277>.4s, v<sqrdmulh_278>.4s, v28.4s
    add v<add_279>.4s, v<zip1_271>.4s, v<mul_277>.4s
    sub v<sub_280>.4s, v<zip1_271>.4s, v<mul_277>.4s
    stp q<add_275>, q<sub_276>, [x3, #960] // @slothy:writes=[ntt_x3_960]
    stp q<add_279>, q<sub_280>, [x3, #992] // @slothy:writes=[ntt_x3_992]
    add v<add_281>.4s, v<sub_149>.4s, v<sub_174>.4s
    sub v<sub_282>.4s, v<sub_149>.4s, v<sub_174>.4s
    add v<add_283>.4s, v<sub_199>.4s, v<sub_224>.4s
    sub v<sub_284>.4s, v<sub_199>.4s, v<sub_224>.4s
    mul v<root4_product_285>.4s, v<sub_284>.4s, v<load_lo_229>.s[1]
    sqrdmulh v<root4_quotient_286>.4s, v<sub_284>.4s, v<load_hi_230>.s[1]
    mls v<root4_product_285>.4s, v<root4_quotient_286>.4s, v28.4s
    add v<add_287>.4s, v<add_281>.4s, v<add_283>.4s
    add v<add_288>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    sub v<sub_289>.4s, v<add_281>.4s, v<add_283>.4s
    sub v<sub_290>.4s, v<sub_282>.4s, v<root4_product_285>.4s
    zip1 v<zip1_291>.4s, v<add_287>.4s, v<add_288>.4s
    zip2 v<zip2_292>.4s, v<add_287>.4s, v<add_288>.4s
    zip1 v<zip1_293>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip2 v<zip2_294>.4s, v<sub_289>.4s, v<sub_290>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    mul v<mul_299>.4s, v<zip2_296>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_300>.4s, v<zip2_296>.4s, v<load_hi_246>.4s
    mls v<mul_299>.4s, v<sqrdmulh_300>.4s, v28.4s
    add v<add_301>.4s, v<zip1_295>.4s, v<mul_299>.4s
    sub v<sub_302>.4s, v<zip1_295>.4s, v<mul_299>.4s
    mul v<mul_303>.4s, v<zip2_298>.4s, v<load_lo_245>.4s
    sqrdmulh v<sqrdmulh_304>.4s, v<zip2_298>.4s, v<load_hi_246>.4s
    mls v<mul_303>.4s, v<sqrdmulh_304>.4s, v28.4s
    add v<add_305>.4s, v<zip1_297>.4s, v<mul_303>.4s
    sub v<sub_306>.4s, v<zip1_297>.4s, v<mul_303>.4s
    stp q<add_301>, q<sub_302>, [x8, #448] // @slothy:writes=[ntt_x8_448]
    stp q<add_305>, q<sub_306>, [x8, #480] // @slothy:writes=[ntt_x8_480]
slothy_zone15_end:

    // Inverse outer layers of x3+0.
slothy_zone16_begin:
    ldr q<inverse_input_1>, [x3, #0]
    ldr q<inverse_input_2>, [x3, #32]
    ldr q<inverse_input_3>, [x3, #64]
    ldr q<inverse_input_4>, [x3, #96]
    ldr q<inverse_input_5>, [x3, #128]
    ldr q<inverse_input_6>, [x3, #160]
    ldr q<inverse_input_7>, [x3, #192]
    ldr q<inverse_input_8>, [x3, #224]
    ldr q<inverse_input_9>, [x3, #256]
    ldr q<inverse_input_10>, [x3, #288]
    ldr q<inverse_input_11>, [x3, #320]
    ldr q<inverse_input_12>, [x3, #352]
    ldr q<inverse_input_13>, [x3, #384]
    ldr q<inverse_input_14>, [x3, #416]
    ldr q<inverse_input_15>, [x3, #448]
    ldr q<inverse_input_16>, [x3, #480]
    ldp q<load_lo_17>, q<load_hi_18>, [x6, #896]
    mul v<mul_19>.4s, v<inverse_input_2>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<inverse_input_2>.4s, v<load_hi_18>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    mul v<mul_23>.4s, v<inverse_input_4>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<inverse_input_4>.4s, v<load_hi_18>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<inverse_input_6>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<inverse_input_6>.4s, v<load_hi_18>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<inverse_input_8>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_32>.4s, v<inverse_input_8>.4s, v<load_hi_18>.4s
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<inverse_input_10>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<inverse_input_10>.4s, v<load_hi_18>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<inverse_input_12>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<inverse_input_12>.4s, v<load_hi_18>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<inverse_input_14>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_44>.4s, v<inverse_input_14>.4s, v<load_hi_18>.4s
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<inverse_input_16>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<inverse_input_16>.4s, v<load_hi_18>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #768]
    mul v<mul_53>.4s, v<add_25>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<add_25>.4s, v<load_hi_52>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<add_21>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<add_21>.4s, v<mul_53>.4s
    mul v<mul_57>.4s, v<add_33>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<add_33>.4s, v<load_hi_52>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_29>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_29>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<add_41>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<add_41>.4s, v<load_hi_52>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_37>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<add_37>.4s, v<mul_61>.4s
    mul v<mul_65>.4s, v<add_49>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<add_49>.4s, v<load_hi_52>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<add_45>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<add_45>.4s, v<mul_65>.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x6, #832]
    mul v<mul_71>.4s, v<sub_26>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_26>.4s, v<load_hi_70>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<sub_22>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<sub_22>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_34>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_34>.4s, v<load_hi_70>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_30>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_30>.4s, v<mul_75>.4s
    mul v<mul_79>.4s, v<sub_42>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_42>.4s, v<load_hi_70>.4s
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<sub_38>.4s, v<mul_79>.4s
    sub v<sub_82>.4s, v<sub_38>.4s, v<mul_79>.4s
    mul v<mul_83>.4s, v<sub_50>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_50>.4s, v<load_hi_70>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_46>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_46>.4s, v<mul_83>.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x6, #512]
    mul v<mul_89>.4s, v<add_59>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_90>.4s, v<add_59>.4s, v<load_hi_88>.4s
    mls v<mul_89>.4s, v<sqrdmulh_90>.4s, v28.4s
    add v<add_91>.4s, v<add_55>.4s, v<mul_89>.4s
    sub v<sub_92>.4s, v<add_55>.4s, v<mul_89>.4s
    mul v<mul_93>.4s, v<add_67>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<add_67>.4s, v<load_hi_88>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<add_63>.4s, v<mul_93>.4s
    sub v<sub_96>.4s, v<add_63>.4s, v<mul_93>.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x6, #576]
    mul v<mul_99>.4s, v<add_77>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_100>.4s, v<add_77>.4s, v<load_hi_98>.4s
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_73>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<add_73>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_85>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_104>.4s, v<add_85>.4s, v<load_hi_98>.4s
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<mul_103>.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x6, #640]
    mul v<mul_109>.4s, v<sub_60>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_60>.4s, v<load_hi_108>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_56>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_56>.4s, v<mul_109>.4s
    mul v<mul_113>.4s, v<sub_68>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_68>.4s, v<load_hi_108>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    add v<add_115>.4s, v<sub_64>.4s, v<mul_113>.4s
    sub v<sub_116>.4s, v<sub_64>.4s, v<mul_113>.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x6, #704]
    mul v<mul_119>.4s, v<sub_78>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_78>.4s, v<load_hi_118>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<sub_74>.4s, v<mul_119>.4s
    sub v<sub_122>.4s, v<sub_74>.4s, v<mul_119>.4s
    mul v<mul_123>.4s, v<sub_86>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_86>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<sub_82>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<sub_82>.4s, v<mul_123>.4s
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #0]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #64]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #128]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #192]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #256]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #320]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #384]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #448]
    mul v<mul_171>.4s, v<sub_126>.4s, v<load_lo_169>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_126>.4s, v<load_hi_170>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_122>.4s, v<mul_171>.4s
    sub v<sub_174>.4s, v<sub_122>.4s, v<mul_171>.4s
    mul v<mul_175>.4s, v<add_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<add_131>.4s, v31.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    sshr v<sign_177>.4s, v<mul_175>.4s, #31
    and v<and_178>.16b, v<sign_177>.16b, v28.16b
    add v<add_179>.4s, v<mul_175>.4s, v<and_178>.4s
    str q<add_179>, [x8, #512]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x8, #544]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #576]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #608]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #640]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #672]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #704]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #736]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #768]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #800]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #832]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #864]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #896]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #928]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #960]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #992]
slothy_zone16_end:

    // Inverse outer layers of x3+0.
slothy_zone17_begin:
    ldr q<inverse_input_1>, [x3, #16]
    ldr q<inverse_input_2>, [x3, #48]
    ldr q<inverse_input_3>, [x3, #80]
    ldr q<inverse_input_4>, [x3, #112]
    ldr q<inverse_input_5>, [x3, #144]
    ldr q<inverse_input_6>, [x3, #176]
    ldr q<inverse_input_7>, [x3, #208]
    ldr q<inverse_input_8>, [x3, #240]
    ldr q<inverse_input_9>, [x3, #272]
    ldr q<inverse_input_10>, [x3, #304]
    ldr q<inverse_input_11>, [x3, #336]
    ldr q<inverse_input_12>, [x3, #368]
    ldr q<inverse_input_13>, [x3, #400]
    ldr q<inverse_input_14>, [x3, #432]
    ldr q<inverse_input_15>, [x3, #464]
    ldr q<inverse_input_16>, [x3, #496]
    ldp q<load_lo_17>, q<load_hi_18>, [x6, #928]
    mul v<mul_19>.4s, v<inverse_input_2>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<inverse_input_2>.4s, v<load_hi_18>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    mul v<mul_23>.4s, v<inverse_input_4>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<inverse_input_4>.4s, v<load_hi_18>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<inverse_input_6>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<inverse_input_6>.4s, v<load_hi_18>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<inverse_input_8>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_32>.4s, v<inverse_input_8>.4s, v<load_hi_18>.4s
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<inverse_input_10>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<inverse_input_10>.4s, v<load_hi_18>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<inverse_input_12>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<inverse_input_12>.4s, v<load_hi_18>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<inverse_input_14>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_44>.4s, v<inverse_input_14>.4s, v<load_hi_18>.4s
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<inverse_input_16>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<inverse_input_16>.4s, v<load_hi_18>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #800]
    mul v<mul_53>.4s, v<add_25>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<add_25>.4s, v<load_hi_52>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<add_21>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<add_21>.4s, v<mul_53>.4s
    mul v<mul_57>.4s, v<add_33>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<add_33>.4s, v<load_hi_52>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_29>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_29>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<add_41>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<add_41>.4s, v<load_hi_52>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_37>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<add_37>.4s, v<mul_61>.4s
    mul v<mul_65>.4s, v<add_49>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<add_49>.4s, v<load_hi_52>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<add_45>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<add_45>.4s, v<mul_65>.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x6, #864]
    mul v<mul_71>.4s, v<sub_26>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_26>.4s, v<load_hi_70>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<sub_22>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<sub_22>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_34>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_34>.4s, v<load_hi_70>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_30>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_30>.4s, v<mul_75>.4s
    mul v<mul_79>.4s, v<sub_42>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_42>.4s, v<load_hi_70>.4s
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<sub_38>.4s, v<mul_79>.4s
    sub v<sub_82>.4s, v<sub_38>.4s, v<mul_79>.4s
    mul v<mul_83>.4s, v<sub_50>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_50>.4s, v<load_hi_70>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_46>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_46>.4s, v<mul_83>.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x6, #544]
    mul v<mul_89>.4s, v<add_59>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_90>.4s, v<add_59>.4s, v<load_hi_88>.4s
    mls v<mul_89>.4s, v<sqrdmulh_90>.4s, v28.4s
    add v<add_91>.4s, v<add_55>.4s, v<mul_89>.4s
    sub v<sub_92>.4s, v<add_55>.4s, v<mul_89>.4s
    mul v<mul_93>.4s, v<add_67>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<add_67>.4s, v<load_hi_88>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<add_63>.4s, v<mul_93>.4s
    sub v<sub_96>.4s, v<add_63>.4s, v<mul_93>.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x6, #608]
    mul v<mul_99>.4s, v<add_77>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_100>.4s, v<add_77>.4s, v<load_hi_98>.4s
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_73>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<add_73>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_85>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_104>.4s, v<add_85>.4s, v<load_hi_98>.4s
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<mul_103>.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x6, #672]
    mul v<mul_109>.4s, v<sub_60>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_60>.4s, v<load_hi_108>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_56>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_56>.4s, v<mul_109>.4s
    mul v<mul_113>.4s, v<sub_68>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_68>.4s, v<load_hi_108>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    add v<add_115>.4s, v<sub_64>.4s, v<mul_113>.4s
    sub v<sub_116>.4s, v<sub_64>.4s, v<mul_113>.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x6, #736]
    mul v<mul_119>.4s, v<sub_78>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_78>.4s, v<load_hi_118>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<sub_74>.4s, v<mul_119>.4s
    sub v<sub_122>.4s, v<sub_74>.4s, v<mul_119>.4s
    mul v<mul_123>.4s, v<sub_86>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_86>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<sub_82>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<sub_82>.4s, v<mul_123>.4s
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #32]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #96]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #160]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #224]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #288]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #352]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #416]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #480]
    mul v<mul_171>.4s, v<sub_126>.4s, v<load_lo_169>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_126>.4s, v<load_hi_170>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_122>.4s, v<mul_171>.4s
    sub v<sub_174>.4s, v<sub_122>.4s, v<mul_171>.4s
    mul v<mul_175>.4s, v<add_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<add_131>.4s, v31.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    sshr v<sign_177>.4s, v<mul_175>.4s, #31
    and v<and_178>.16b, v<sign_177>.16b, v28.16b
    add v<add_179>.4s, v<mul_175>.4s, v<and_178>.4s
    str q<add_179>, [x8, #528]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x8, #560]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #592]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #624]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #656]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #688]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #720]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #752]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #784]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #816]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #848]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #880]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #912]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #944]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #976]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #1008]
slothy_zone17_end:

    // Inverse outer layers of x8+0.
slothy_zone18_begin:
    ldr q<inverse_input_1>, [x8, #0]
    ldr q<inverse_input_2>, [x8, #32]
    ldr q<inverse_input_3>, [x8, #64]
    ldr q<inverse_input_4>, [x8, #96]
    ldr q<inverse_input_5>, [x8, #128]
    ldr q<inverse_input_6>, [x8, #160]
    ldr q<inverse_input_7>, [x8, #192]
    ldr q<inverse_input_8>, [x8, #224]
    ldr q<inverse_input_9>, [x8, #256]
    ldr q<inverse_input_10>, [x8, #288]
    ldr q<inverse_input_11>, [x8, #320]
    ldr q<inverse_input_12>, [x8, #352]
    ldr q<inverse_input_13>, [x8, #384]
    ldr q<inverse_input_14>, [x8, #416]
    ldr q<inverse_input_15>, [x8, #448]
    ldr q<inverse_input_16>, [x8, #480]
    ldp q<load_lo_17>, q<load_hi_18>, [x6, #896]
    mul v<mul_19>.4s, v<inverse_input_2>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<inverse_input_2>.4s, v<load_hi_18>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    mul v<mul_23>.4s, v<inverse_input_4>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<inverse_input_4>.4s, v<load_hi_18>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<inverse_input_6>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<inverse_input_6>.4s, v<load_hi_18>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<inverse_input_8>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_32>.4s, v<inverse_input_8>.4s, v<load_hi_18>.4s
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<inverse_input_10>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<inverse_input_10>.4s, v<load_hi_18>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<inverse_input_12>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<inverse_input_12>.4s, v<load_hi_18>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<inverse_input_14>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_44>.4s, v<inverse_input_14>.4s, v<load_hi_18>.4s
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<inverse_input_16>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<inverse_input_16>.4s, v<load_hi_18>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #768]
    mul v<mul_53>.4s, v<add_25>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<add_25>.4s, v<load_hi_52>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<add_21>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<add_21>.4s, v<mul_53>.4s
    mul v<mul_57>.4s, v<add_33>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<add_33>.4s, v<load_hi_52>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_29>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_29>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<add_41>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<add_41>.4s, v<load_hi_52>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_37>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<add_37>.4s, v<mul_61>.4s
    mul v<mul_65>.4s, v<add_49>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<add_49>.4s, v<load_hi_52>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<add_45>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<add_45>.4s, v<mul_65>.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x6, #832]
    mul v<mul_71>.4s, v<sub_26>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_26>.4s, v<load_hi_70>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<sub_22>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<sub_22>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_34>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_34>.4s, v<load_hi_70>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_30>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_30>.4s, v<mul_75>.4s
    mul v<mul_79>.4s, v<sub_42>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_42>.4s, v<load_hi_70>.4s
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<sub_38>.4s, v<mul_79>.4s
    sub v<sub_82>.4s, v<sub_38>.4s, v<mul_79>.4s
    mul v<mul_83>.4s, v<sub_50>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_50>.4s, v<load_hi_70>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_46>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_46>.4s, v<mul_83>.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x6, #512]
    mul v<mul_89>.4s, v<add_59>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_90>.4s, v<add_59>.4s, v<load_hi_88>.4s
    mls v<mul_89>.4s, v<sqrdmulh_90>.4s, v28.4s
    add v<add_91>.4s, v<add_55>.4s, v<mul_89>.4s
    sub v<sub_92>.4s, v<add_55>.4s, v<mul_89>.4s
    mul v<mul_93>.4s, v<add_67>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<add_67>.4s, v<load_hi_88>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<add_63>.4s, v<mul_93>.4s
    sub v<sub_96>.4s, v<add_63>.4s, v<mul_93>.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x6, #576]
    mul v<mul_99>.4s, v<add_77>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_100>.4s, v<add_77>.4s, v<load_hi_98>.4s
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_73>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<add_73>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_85>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_104>.4s, v<add_85>.4s, v<load_hi_98>.4s
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<mul_103>.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x6, #640]
    mul v<mul_109>.4s, v<sub_60>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_60>.4s, v<load_hi_108>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_56>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_56>.4s, v<mul_109>.4s
    mul v<mul_113>.4s, v<sub_68>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_68>.4s, v<load_hi_108>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    add v<add_115>.4s, v<sub_64>.4s, v<mul_113>.4s
    sub v<sub_116>.4s, v<sub_64>.4s, v<mul_113>.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x6, #704]
    mul v<mul_119>.4s, v<sub_78>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_78>.4s, v<load_hi_118>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<sub_74>.4s, v<mul_119>.4s
    sub v<sub_122>.4s, v<sub_74>.4s, v<mul_119>.4s
    mul v<mul_123>.4s, v<sub_86>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_86>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<sub_82>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<sub_82>.4s, v<mul_123>.4s
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #0]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #64]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #128]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #192]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #256]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #320]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #384]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #448]
    mul v<mul_171>.4s, v<sub_126>.4s, v<load_lo_169>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_126>.4s, v<load_hi_170>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_122>.4s, v<mul_171>.4s
    sub v<sub_174>.4s, v<sub_122>.4s, v<mul_171>.4s
    mul v<mul_175>.4s, v<add_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<add_131>.4s, v31.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    sshr v<sign_177>.4s, v<mul_175>.4s, #31
    and v<and_178>.16b, v<sign_177>.16b, v28.16b
    add v<add_179>.4s, v<mul_175>.4s, v<and_178>.4s
    str q<add_179>, [x3, #0]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x3, #32]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x3, #64]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x3, #96]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x3, #128]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x3, #160]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x3, #192]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x3, #224]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x3, #256]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x3, #288]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x3, #320]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x3, #352]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x3, #384]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x3, #416]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x3, #448]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x3, #480]
slothy_zone18_end:

    // Inverse outer layers of x8+0.
slothy_zone19_begin:
    ldr q<inverse_input_1>, [x8, #16]
    ldr q<inverse_input_2>, [x8, #48]
    ldr q<inverse_input_3>, [x8, #80]
    ldr q<inverse_input_4>, [x8, #112]
    ldr q<inverse_input_5>, [x8, #144]
    ldr q<inverse_input_6>, [x8, #176]
    ldr q<inverse_input_7>, [x8, #208]
    ldr q<inverse_input_8>, [x8, #240]
    ldr q<inverse_input_9>, [x8, #272]
    ldr q<inverse_input_10>, [x8, #304]
    ldr q<inverse_input_11>, [x8, #336]
    ldr q<inverse_input_12>, [x8, #368]
    ldr q<inverse_input_13>, [x8, #400]
    ldr q<inverse_input_14>, [x8, #432]
    ldr q<inverse_input_15>, [x8, #464]
    ldr q<inverse_input_16>, [x8, #496]
    ldp q<load_lo_17>, q<load_hi_18>, [x6, #928]
    mul v<mul_19>.4s, v<inverse_input_2>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<inverse_input_2>.4s, v<load_hi_18>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    mul v<mul_23>.4s, v<inverse_input_4>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<inverse_input_4>.4s, v<load_hi_18>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<inverse_input_6>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<inverse_input_6>.4s, v<load_hi_18>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<inverse_input_8>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_32>.4s, v<inverse_input_8>.4s, v<load_hi_18>.4s
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<inverse_input_10>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<inverse_input_10>.4s, v<load_hi_18>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<inverse_input_12>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<inverse_input_12>.4s, v<load_hi_18>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<inverse_input_14>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_44>.4s, v<inverse_input_14>.4s, v<load_hi_18>.4s
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<inverse_input_16>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<inverse_input_16>.4s, v<load_hi_18>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #800]
    mul v<mul_53>.4s, v<add_25>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<add_25>.4s, v<load_hi_52>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<add_21>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<add_21>.4s, v<mul_53>.4s
    mul v<mul_57>.4s, v<add_33>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<add_33>.4s, v<load_hi_52>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_29>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_29>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<add_41>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<add_41>.4s, v<load_hi_52>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_37>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<add_37>.4s, v<mul_61>.4s
    mul v<mul_65>.4s, v<add_49>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<add_49>.4s, v<load_hi_52>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<add_45>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<add_45>.4s, v<mul_65>.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x6, #864]
    mul v<mul_71>.4s, v<sub_26>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_26>.4s, v<load_hi_70>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<sub_22>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<sub_22>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_34>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_34>.4s, v<load_hi_70>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_30>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_30>.4s, v<mul_75>.4s
    mul v<mul_79>.4s, v<sub_42>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_42>.4s, v<load_hi_70>.4s
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<sub_38>.4s, v<mul_79>.4s
    sub v<sub_82>.4s, v<sub_38>.4s, v<mul_79>.4s
    mul v<mul_83>.4s, v<sub_50>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_50>.4s, v<load_hi_70>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_46>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_46>.4s, v<mul_83>.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x6, #544]
    mul v<mul_89>.4s, v<add_59>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_90>.4s, v<add_59>.4s, v<load_hi_88>.4s
    mls v<mul_89>.4s, v<sqrdmulh_90>.4s, v28.4s
    add v<add_91>.4s, v<add_55>.4s, v<mul_89>.4s
    sub v<sub_92>.4s, v<add_55>.4s, v<mul_89>.4s
    mul v<mul_93>.4s, v<add_67>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<add_67>.4s, v<load_hi_88>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<add_63>.4s, v<mul_93>.4s
    sub v<sub_96>.4s, v<add_63>.4s, v<mul_93>.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x6, #608]
    mul v<mul_99>.4s, v<add_77>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_100>.4s, v<add_77>.4s, v<load_hi_98>.4s
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_73>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<add_73>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_85>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_104>.4s, v<add_85>.4s, v<load_hi_98>.4s
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<mul_103>.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x6, #672]
    mul v<mul_109>.4s, v<sub_60>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_60>.4s, v<load_hi_108>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_56>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_56>.4s, v<mul_109>.4s
    mul v<mul_113>.4s, v<sub_68>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_68>.4s, v<load_hi_108>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    add v<add_115>.4s, v<sub_64>.4s, v<mul_113>.4s
    sub v<sub_116>.4s, v<sub_64>.4s, v<mul_113>.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x6, #736]
    mul v<mul_119>.4s, v<sub_78>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_78>.4s, v<load_hi_118>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<sub_74>.4s, v<mul_119>.4s
    sub v<sub_122>.4s, v<sub_74>.4s, v<mul_119>.4s
    mul v<mul_123>.4s, v<sub_86>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_86>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<sub_82>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<sub_82>.4s, v<mul_123>.4s
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #32]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #96]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #160]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #224]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #288]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #352]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #416]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #480]
    mul v<mul_171>.4s, v<sub_126>.4s, v<load_lo_169>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_126>.4s, v<load_hi_170>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_122>.4s, v<mul_171>.4s
    sub v<sub_174>.4s, v<sub_122>.4s, v<mul_171>.4s
    mul v<mul_175>.4s, v<add_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<add_131>.4s, v31.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    sshr v<sign_177>.4s, v<mul_175>.4s, #31
    and v<and_178>.16b, v<sign_177>.16b, v28.16b
    add v<add_179>.4s, v<mul_175>.4s, v<and_178>.4s
    str q<add_179>, [x3, #16]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x3, #48]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x3, #80]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x3, #112]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x3, #144]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x3, #176]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x3, #208]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x3, #240]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x3, #272]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x3, #304]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x3, #336]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x3, #368]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x3, #400]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x3, #432]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x3, #464]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x3, #496]
slothy_zone19_end:

    // Inverse outer layers of x3+512.
slothy_zone20_begin:
    ldr q<inverse_input_1>, [x3, #512]
    ldr q<inverse_input_2>, [x3, #544]
    ldr q<inverse_input_3>, [x3, #576]
    ldr q<inverse_input_4>, [x3, #608]
    ldr q<inverse_input_5>, [x3, #640]
    ldr q<inverse_input_6>, [x3, #672]
    ldr q<inverse_input_7>, [x3, #704]
    ldr q<inverse_input_8>, [x3, #736]
    ldr q<inverse_input_9>, [x3, #768]
    ldr q<inverse_input_10>, [x3, #800]
    ldr q<inverse_input_11>, [x3, #832]
    ldr q<inverse_input_12>, [x3, #864]
    ldr q<inverse_input_13>, [x3, #896]
    ldr q<inverse_input_14>, [x3, #928]
    ldr q<inverse_input_15>, [x3, #960]
    ldr q<inverse_input_16>, [x3, #992]
    ldp q<load_lo_17>, q<load_hi_18>, [x6, #896]
    mul v<mul_19>.4s, v<inverse_input_2>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<inverse_input_2>.4s, v<load_hi_18>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    mul v<mul_23>.4s, v<inverse_input_4>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<inverse_input_4>.4s, v<load_hi_18>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<inverse_input_6>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<inverse_input_6>.4s, v<load_hi_18>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<inverse_input_8>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_32>.4s, v<inverse_input_8>.4s, v<load_hi_18>.4s
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<inverse_input_10>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<inverse_input_10>.4s, v<load_hi_18>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<inverse_input_12>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<inverse_input_12>.4s, v<load_hi_18>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<inverse_input_14>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_44>.4s, v<inverse_input_14>.4s, v<load_hi_18>.4s
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<inverse_input_16>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<inverse_input_16>.4s, v<load_hi_18>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #768]
    mul v<mul_53>.4s, v<add_25>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<add_25>.4s, v<load_hi_52>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<add_21>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<add_21>.4s, v<mul_53>.4s
    mul v<mul_57>.4s, v<add_33>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<add_33>.4s, v<load_hi_52>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_29>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_29>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<add_41>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<add_41>.4s, v<load_hi_52>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_37>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<add_37>.4s, v<mul_61>.4s
    mul v<mul_65>.4s, v<add_49>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<add_49>.4s, v<load_hi_52>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<add_45>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<add_45>.4s, v<mul_65>.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x6, #832]
    mul v<mul_71>.4s, v<sub_26>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_26>.4s, v<load_hi_70>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<sub_22>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<sub_22>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_34>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_34>.4s, v<load_hi_70>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_30>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_30>.4s, v<mul_75>.4s
    mul v<mul_79>.4s, v<sub_42>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_42>.4s, v<load_hi_70>.4s
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<sub_38>.4s, v<mul_79>.4s
    sub v<sub_82>.4s, v<sub_38>.4s, v<mul_79>.4s
    mul v<mul_83>.4s, v<sub_50>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_50>.4s, v<load_hi_70>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_46>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_46>.4s, v<mul_83>.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x6, #512]
    mul v<mul_89>.4s, v<add_59>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_90>.4s, v<add_59>.4s, v<load_hi_88>.4s
    mls v<mul_89>.4s, v<sqrdmulh_90>.4s, v28.4s
    add v<add_91>.4s, v<add_55>.4s, v<mul_89>.4s
    sub v<sub_92>.4s, v<add_55>.4s, v<mul_89>.4s
    mul v<mul_93>.4s, v<add_67>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<add_67>.4s, v<load_hi_88>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<add_63>.4s, v<mul_93>.4s
    sub v<sub_96>.4s, v<add_63>.4s, v<mul_93>.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x6, #576]
    mul v<mul_99>.4s, v<add_77>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_100>.4s, v<add_77>.4s, v<load_hi_98>.4s
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_73>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<add_73>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_85>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_104>.4s, v<add_85>.4s, v<load_hi_98>.4s
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<mul_103>.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x6, #640]
    mul v<mul_109>.4s, v<sub_60>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_60>.4s, v<load_hi_108>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_56>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_56>.4s, v<mul_109>.4s
    mul v<mul_113>.4s, v<sub_68>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_68>.4s, v<load_hi_108>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    add v<add_115>.4s, v<sub_64>.4s, v<mul_113>.4s
    sub v<sub_116>.4s, v<sub_64>.4s, v<mul_113>.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x6, #704]
    mul v<mul_119>.4s, v<sub_78>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_78>.4s, v<load_hi_118>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<sub_74>.4s, v<mul_119>.4s
    sub v<sub_122>.4s, v<sub_74>.4s, v<mul_119>.4s
    mul v<mul_123>.4s, v<sub_86>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_86>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<sub_82>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<sub_82>.4s, v<mul_123>.4s
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #0]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #64]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #128]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #192]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #256]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #320]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #384]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #448]
    mul v<mul_171>.4s, v<sub_126>.4s, v<load_lo_169>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_126>.4s, v<load_hi_170>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_122>.4s, v<mul_171>.4s
    sub v<sub_174>.4s, v<sub_122>.4s, v<mul_171>.4s
    mul v<mul_175>.4s, v<add_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<add_131>.4s, v31.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    sshr v<sign_177>.4s, v<mul_175>.4s, #31
    and v<and_178>.16b, v<sign_177>.16b, v28.16b
    add v<add_179>.4s, v<mul_175>.4s, v<and_178>.4s
    str q<add_179>, [x8, #0]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x8, #32]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #64]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #96]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #128]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #160]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #192]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #224]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #256]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #288]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #320]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #352]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #384]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #416]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #448]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #480]
slothy_zone20_end:

    // Inverse outer layers of x3+512.
slothy_zone21_begin:
    ldr q<inverse_input_1>, [x3, #528]
    ldr q<inverse_input_2>, [x3, #560]
    ldr q<inverse_input_3>, [x3, #592]
    ldr q<inverse_input_4>, [x3, #624]
    ldr q<inverse_input_5>, [x3, #656]
    ldr q<inverse_input_6>, [x3, #688]
    ldr q<inverse_input_7>, [x3, #720]
    ldr q<inverse_input_8>, [x3, #752]
    ldr q<inverse_input_9>, [x3, #784]
    ldr q<inverse_input_10>, [x3, #816]
    ldr q<inverse_input_11>, [x3, #848]
    ldr q<inverse_input_12>, [x3, #880]
    ldr q<inverse_input_13>, [x3, #912]
    ldr q<inverse_input_14>, [x3, #944]
    ldr q<inverse_input_15>, [x3, #976]
    ldr q<inverse_input_16>, [x3, #1008]
    ldp q<load_lo_17>, q<load_hi_18>, [x6, #928]
    mul v<mul_19>.4s, v<inverse_input_2>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<inverse_input_2>.4s, v<load_hi_18>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<inverse_input_1>.4s, v<mul_19>.4s
    mul v<mul_23>.4s, v<inverse_input_4>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<inverse_input_4>.4s, v<load_hi_18>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<inverse_input_3>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<inverse_input_6>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<inverse_input_6>.4s, v<load_hi_18>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<inverse_input_5>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<inverse_input_8>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_32>.4s, v<inverse_input_8>.4s, v<load_hi_18>.4s
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<inverse_input_7>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<inverse_input_10>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<inverse_input_10>.4s, v<load_hi_18>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<inverse_input_9>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<inverse_input_12>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<inverse_input_12>.4s, v<load_hi_18>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<inverse_input_14>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_44>.4s, v<inverse_input_14>.4s, v<load_hi_18>.4s
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<inverse_input_16>.4s, v<load_lo_17>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<inverse_input_16>.4s, v<load_hi_18>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<inverse_input_15>.4s, v<mul_47>.4s
    ldp q<load_lo_51>, q<load_hi_52>, [x6, #800]
    mul v<mul_53>.4s, v<add_25>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<add_25>.4s, v<load_hi_52>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<add_21>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<add_21>.4s, v<mul_53>.4s
    mul v<mul_57>.4s, v<add_33>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<add_33>.4s, v<load_hi_52>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_29>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_29>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<add_41>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_62>.4s, v<add_41>.4s, v<load_hi_52>.4s
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_37>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<add_37>.4s, v<mul_61>.4s
    mul v<mul_65>.4s, v<add_49>.4s, v<load_lo_51>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<add_49>.4s, v<load_hi_52>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<add_45>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<add_45>.4s, v<mul_65>.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x6, #864]
    mul v<mul_71>.4s, v<sub_26>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_26>.4s, v<load_hi_70>.4s
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<sub_22>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<sub_22>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_34>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_34>.4s, v<load_hi_70>.4s
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_30>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_30>.4s, v<mul_75>.4s
    mul v<mul_79>.4s, v<sub_42>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_42>.4s, v<load_hi_70>.4s
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<sub_38>.4s, v<mul_79>.4s
    sub v<sub_82>.4s, v<sub_38>.4s, v<mul_79>.4s
    mul v<mul_83>.4s, v<sub_50>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_50>.4s, v<load_hi_70>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_46>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_46>.4s, v<mul_83>.4s
    ldp q<load_lo_87>, q<load_hi_88>, [x6, #544]
    mul v<mul_89>.4s, v<add_59>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_90>.4s, v<add_59>.4s, v<load_hi_88>.4s
    mls v<mul_89>.4s, v<sqrdmulh_90>.4s, v28.4s
    add v<add_91>.4s, v<add_55>.4s, v<mul_89>.4s
    sub v<sub_92>.4s, v<add_55>.4s, v<mul_89>.4s
    mul v<mul_93>.4s, v<add_67>.4s, v<load_lo_87>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<add_67>.4s, v<load_hi_88>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<add_63>.4s, v<mul_93>.4s
    sub v<sub_96>.4s, v<add_63>.4s, v<mul_93>.4s
    ldp q<load_lo_97>, q<load_hi_98>, [x6, #608]
    mul v<mul_99>.4s, v<add_77>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_100>.4s, v<add_77>.4s, v<load_hi_98>.4s
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_73>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<add_73>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_85>.4s, v<load_lo_97>.4s
    sqrdmulh v<sqrdmulh_104>.4s, v<add_85>.4s, v<load_hi_98>.4s
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<mul_103>.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x6, #672]
    mul v<mul_109>.4s, v<sub_60>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_60>.4s, v<load_hi_108>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_56>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_56>.4s, v<mul_109>.4s
    mul v<mul_113>.4s, v<sub_68>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_114>.4s, v<sub_68>.4s, v<load_hi_108>.4s
    mls v<mul_113>.4s, v<sqrdmulh_114>.4s, v28.4s
    add v<add_115>.4s, v<sub_64>.4s, v<mul_113>.4s
    sub v<sub_116>.4s, v<sub_64>.4s, v<mul_113>.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x6, #736]
    mul v<mul_119>.4s, v<sub_78>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_78>.4s, v<load_hi_118>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<sub_74>.4s, v<mul_119>.4s
    sub v<sub_122>.4s, v<sub_74>.4s, v<mul_119>.4s
    mul v<mul_123>.4s, v<sub_86>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_86>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<sub_82>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<sub_82>.4s, v<mul_123>.4s
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #32]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #96]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #160]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #224]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #288]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #352]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #416]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #480]
    mul v<mul_171>.4s, v<sub_126>.4s, v<load_lo_169>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_126>.4s, v<load_hi_170>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_122>.4s, v<mul_171>.4s
    sub v<sub_174>.4s, v<sub_122>.4s, v<mul_171>.4s
    mul v<mul_175>.4s, v<add_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<add_131>.4s, v31.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    sshr v<sign_177>.4s, v<mul_175>.4s, #31
    and v<and_178>.16b, v<sign_177>.16b, v28.16b
    add v<add_179>.4s, v<mul_175>.4s, v<and_178>.4s
    str q<add_179>, [x8, #16]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x8, #48]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #80]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #112]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #144]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #176]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #208]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #240]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #272]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #304]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #336]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #368]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #400]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #432]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #464]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #496]
slothy_zone21_end:

    adr x4, .Lmul1024_ntt_pack

    // Merge the three nonnegative coefficient polynomials and carry.
slothy_zone22_begin:
    ldr q<byte_weights_1>, [x4, #0]
    mov x<carry_2>, #0
    ldp q<load_lo_3>, q<load_hi_4>, [x8, #512]
    umull v<weighted_bytes_5>.2d, v<load_lo_3>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_5>.2d, v<load_lo_3>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_6>.2d, v<load_hi_4>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_6>.2d, v<load_hi_4>.4s, v<byte_weights_1>.4s
    addp v<addp_7>.2d, v<weighted_bytes_5>.2d, v<weighted_bytes_6>.2d
    umov x<low_group_8>, v<addp_7>.d[0]
    umov x<high_group_9>, v<addp_7>.d[1]
    add x<low_group_8>, x<low_group_8>, x<carry_2>
    add x<high_group_9>, x<high_group_9>, x<low_group_8>, lsr #32
    lsr x<carry_2>, x<high_group_9>, #32
    and x<low_group_8>, x<low_group_8>, #0xffffffff
    orr x<low_group_8>, x<low_group_8>, x<high_group_9>, lsl #32
    str x<low_group_8>, [x0, #0]
    ldp q<load_lo_10>, q<load_hi_11>, [x8, #544]
    umull v<weighted_bytes_12>.2d, v<load_lo_10>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_12>.2d, v<load_lo_10>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_13>.2d, v<load_hi_11>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_13>.2d, v<load_hi_11>.4s, v<byte_weights_1>.4s
    addp v<addp_14>.2d, v<weighted_bytes_12>.2d, v<weighted_bytes_13>.2d
    umov x<low_group_15>, v<addp_14>.d[0]
    umov x<high_group_16>, v<addp_14>.d[1]
    add x<low_group_15>, x<low_group_15>, x<carry_2>
    add x<high_group_16>, x<high_group_16>, x<low_group_15>, lsr #32
    lsr x<carry_2>, x<high_group_16>, #32
    and x<low_group_15>, x<low_group_15>, #0xffffffff
    orr x<low_group_15>, x<low_group_15>, x<high_group_16>, lsl #32
    str x<low_group_15>, [x0, #8]
    ldp q<load_lo_17>, q<load_hi_18>, [x8, #576]
    umull v<weighted_bytes_19>.2d, v<load_lo_17>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_19>.2d, v<load_lo_17>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_20>.2d, v<load_hi_18>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_20>.2d, v<load_hi_18>.4s, v<byte_weights_1>.4s
    addp v<addp_21>.2d, v<weighted_bytes_19>.2d, v<weighted_bytes_20>.2d
    umov x<low_group_22>, v<addp_21>.d[0]
    umov x<high_group_23>, v<addp_21>.d[1]
    add x<low_group_22>, x<low_group_22>, x<carry_2>
    add x<high_group_23>, x<high_group_23>, x<low_group_22>, lsr #32
    lsr x<carry_2>, x<high_group_23>, #32
    and x<low_group_22>, x<low_group_22>, #0xffffffff
    orr x<low_group_22>, x<low_group_22>, x<high_group_23>, lsl #32
    str x<low_group_22>, [x0, #16]
    ldp q<load_lo_24>, q<load_hi_25>, [x8, #608]
    umull v<weighted_bytes_26>.2d, v<load_lo_24>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_26>.2d, v<load_lo_24>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_27>.2d, v<load_hi_25>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_27>.2d, v<load_hi_25>.4s, v<byte_weights_1>.4s
    addp v<addp_28>.2d, v<weighted_bytes_26>.2d, v<weighted_bytes_27>.2d
    umov x<low_group_29>, v<addp_28>.d[0]
    umov x<high_group_30>, v<addp_28>.d[1]
    add x<low_group_29>, x<low_group_29>, x<carry_2>
    add x<high_group_30>, x<high_group_30>, x<low_group_29>, lsr #32
    lsr x<carry_2>, x<high_group_30>, #32
    and x<low_group_29>, x<low_group_29>, #0xffffffff
    orr x<low_group_29>, x<low_group_29>, x<high_group_30>, lsl #32
    str x<low_group_29>, [x0, #24]
    ldp q<load_lo_31>, q<load_hi_32>, [x8, #640]
    umull v<weighted_bytes_33>.2d, v<load_lo_31>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_33>.2d, v<load_lo_31>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_34>.2d, v<load_hi_32>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_34>.2d, v<load_hi_32>.4s, v<byte_weights_1>.4s
    addp v<addp_35>.2d, v<weighted_bytes_33>.2d, v<weighted_bytes_34>.2d
    umov x<low_group_36>, v<addp_35>.d[0]
    umov x<high_group_37>, v<addp_35>.d[1]
    add x<low_group_36>, x<low_group_36>, x<carry_2>
    add x<high_group_37>, x<high_group_37>, x<low_group_36>, lsr #32
    lsr x<carry_2>, x<high_group_37>, #32
    and x<low_group_36>, x<low_group_36>, #0xffffffff
    orr x<low_group_36>, x<low_group_36>, x<high_group_37>, lsl #32
    str x<low_group_36>, [x0, #32]
    ldp q<load_lo_38>, q<load_hi_39>, [x8, #672]
    umull v<weighted_bytes_40>.2d, v<load_lo_38>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_40>.2d, v<load_lo_38>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_41>.2d, v<load_hi_39>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_41>.2d, v<load_hi_39>.4s, v<byte_weights_1>.4s
    addp v<addp_42>.2d, v<weighted_bytes_40>.2d, v<weighted_bytes_41>.2d
    umov x<low_group_43>, v<addp_42>.d[0]
    umov x<high_group_44>, v<addp_42>.d[1]
    add x<low_group_43>, x<low_group_43>, x<carry_2>
    add x<high_group_44>, x<high_group_44>, x<low_group_43>, lsr #32
    lsr x<carry_2>, x<high_group_44>, #32
    and x<low_group_43>, x<low_group_43>, #0xffffffff
    orr x<low_group_43>, x<low_group_43>, x<high_group_44>, lsl #32
    str x<low_group_43>, [x0, #40]
    ldp q<load_lo_45>, q<load_hi_46>, [x8, #704]
    umull v<weighted_bytes_47>.2d, v<load_lo_45>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_47>.2d, v<load_lo_45>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_48>.2d, v<load_hi_46>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_48>.2d, v<load_hi_46>.4s, v<byte_weights_1>.4s
    addp v<addp_49>.2d, v<weighted_bytes_47>.2d, v<weighted_bytes_48>.2d
    umov x<low_group_50>, v<addp_49>.d[0]
    umov x<high_group_51>, v<addp_49>.d[1]
    add x<low_group_50>, x<low_group_50>, x<carry_2>
    add x<high_group_51>, x<high_group_51>, x<low_group_50>, lsr #32
    lsr x<carry_2>, x<high_group_51>, #32
    and x<low_group_50>, x<low_group_50>, #0xffffffff
    orr x<low_group_50>, x<low_group_50>, x<high_group_51>, lsl #32
    str x<low_group_50>, [x0, #48]
    ldp q<load_lo_52>, q<load_hi_53>, [x8, #736]
    umull v<weighted_bytes_54>.2d, v<load_lo_52>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_54>.2d, v<load_lo_52>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_55>.2d, v<load_hi_53>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_55>.2d, v<load_hi_53>.4s, v<byte_weights_1>.4s
    addp v<addp_56>.2d, v<weighted_bytes_54>.2d, v<weighted_bytes_55>.2d
    umov x<low_group_57>, v<addp_56>.d[0]
    umov x<high_group_58>, v<addp_56>.d[1]
    add x<low_group_57>, x<low_group_57>, x<carry_2>
    add x<high_group_58>, x<high_group_58>, x<low_group_57>, lsr #32
    lsr x<carry_2>, x<high_group_58>, #32
    and x<low_group_57>, x<low_group_57>, #0xffffffff
    orr x<low_group_57>, x<low_group_57>, x<high_group_58>, lsl #32
    str x<low_group_57>, [x0, #56]
    ldp q<load_lo_59>, q<load_hi_60>, [x8, #768]
    ldp q<load_lo_61>, q<load_hi_62>, [x3, #0]
    add v<add_63>.4s, v<load_lo_59>.4s, v<load_lo_61>.4s
    add v<add_64>.4s, v<load_hi_60>.4s, v<load_hi_62>.4s
    umull v<weighted_bytes_65>.2d, v<add_63>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_65>.2d, v<add_63>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_66>.2d, v<add_64>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_66>.2d, v<add_64>.4s, v<byte_weights_1>.4s
    addp v<addp_67>.2d, v<weighted_bytes_65>.2d, v<weighted_bytes_66>.2d
    umov x<low_group_68>, v<addp_67>.d[0]
    umov x<high_group_69>, v<addp_67>.d[1]
    add x<low_group_68>, x<low_group_68>, x<carry_2>
    add x<high_group_69>, x<high_group_69>, x<low_group_68>, lsr #32
    lsr x<carry_2>, x<high_group_69>, #32
    and x<low_group_68>, x<low_group_68>, #0xffffffff
    orr x<low_group_68>, x<low_group_68>, x<high_group_69>, lsl #32
    str x<low_group_68>, [x0, #64]
    ldp q<load_lo_70>, q<load_hi_71>, [x8, #800]
    ldp q<load_lo_72>, q<load_hi_73>, [x3, #32]
    add v<add_74>.4s, v<load_lo_70>.4s, v<load_lo_72>.4s
    add v<add_75>.4s, v<load_hi_71>.4s, v<load_hi_73>.4s
    umull v<weighted_bytes_76>.2d, v<add_74>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_76>.2d, v<add_74>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_77>.2d, v<add_75>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_77>.2d, v<add_75>.4s, v<byte_weights_1>.4s
    addp v<addp_78>.2d, v<weighted_bytes_76>.2d, v<weighted_bytes_77>.2d
    umov x<low_group_79>, v<addp_78>.d[0]
    umov x<high_group_80>, v<addp_78>.d[1]
    add x<low_group_79>, x<low_group_79>, x<carry_2>
    add x<high_group_80>, x<high_group_80>, x<low_group_79>, lsr #32
    lsr x<carry_2>, x<high_group_80>, #32
    and x<low_group_79>, x<low_group_79>, #0xffffffff
    orr x<low_group_79>, x<low_group_79>, x<high_group_80>, lsl #32
    str x<low_group_79>, [x0, #72]
    ldp q<load_lo_81>, q<load_hi_82>, [x8, #832]
    ldp q<load_lo_83>, q<load_hi_84>, [x3, #64]
    add v<add_85>.4s, v<load_lo_81>.4s, v<load_lo_83>.4s
    add v<add_86>.4s, v<load_hi_82>.4s, v<load_hi_84>.4s
    umull v<weighted_bytes_87>.2d, v<add_85>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_87>.2d, v<add_85>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_88>.2d, v<add_86>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_88>.2d, v<add_86>.4s, v<byte_weights_1>.4s
    addp v<addp_89>.2d, v<weighted_bytes_87>.2d, v<weighted_bytes_88>.2d
    umov x<low_group_90>, v<addp_89>.d[0]
    umov x<high_group_91>, v<addp_89>.d[1]
    add x<low_group_90>, x<low_group_90>, x<carry_2>
    add x<high_group_91>, x<high_group_91>, x<low_group_90>, lsr #32
    lsr x<carry_2>, x<high_group_91>, #32
    and x<low_group_90>, x<low_group_90>, #0xffffffff
    orr x<low_group_90>, x<low_group_90>, x<high_group_91>, lsl #32
    str x<low_group_90>, [x0, #80]
    ldp q<load_lo_92>, q<load_hi_93>, [x8, #864]
    ldp q<load_lo_94>, q<load_hi_95>, [x3, #96]
    add v<add_96>.4s, v<load_lo_92>.4s, v<load_lo_94>.4s
    add v<add_97>.4s, v<load_hi_93>.4s, v<load_hi_95>.4s
    umull v<weighted_bytes_98>.2d, v<add_96>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_98>.2d, v<add_96>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_99>.2d, v<add_97>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_99>.2d, v<add_97>.4s, v<byte_weights_1>.4s
    addp v<addp_100>.2d, v<weighted_bytes_98>.2d, v<weighted_bytes_99>.2d
    umov x<low_group_101>, v<addp_100>.d[0]
    umov x<high_group_102>, v<addp_100>.d[1]
    add x<low_group_101>, x<low_group_101>, x<carry_2>
    add x<high_group_102>, x<high_group_102>, x<low_group_101>, lsr #32
    lsr x<carry_2>, x<high_group_102>, #32
    and x<low_group_101>, x<low_group_101>, #0xffffffff
    orr x<low_group_101>, x<low_group_101>, x<high_group_102>, lsl #32
    str x<low_group_101>, [x0, #88]
    ldp q<load_lo_103>, q<load_hi_104>, [x8, #896]
    ldp q<load_lo_105>, q<load_hi_106>, [x3, #128]
    add v<add_107>.4s, v<load_lo_103>.4s, v<load_lo_105>.4s
    add v<add_108>.4s, v<load_hi_104>.4s, v<load_hi_106>.4s
    umull v<weighted_bytes_109>.2d, v<add_107>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_109>.2d, v<add_107>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_110>.2d, v<add_108>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_110>.2d, v<add_108>.4s, v<byte_weights_1>.4s
    addp v<addp_111>.2d, v<weighted_bytes_109>.2d, v<weighted_bytes_110>.2d
    umov x<low_group_112>, v<addp_111>.d[0]
    umov x<high_group_113>, v<addp_111>.d[1]
    add x<low_group_112>, x<low_group_112>, x<carry_2>
    add x<high_group_113>, x<high_group_113>, x<low_group_112>, lsr #32
    lsr x<carry_2>, x<high_group_113>, #32
    and x<low_group_112>, x<low_group_112>, #0xffffffff
    orr x<low_group_112>, x<low_group_112>, x<high_group_113>, lsl #32
    str x<low_group_112>, [x0, #96]
    ldp q<load_lo_114>, q<load_hi_115>, [x8, #928]
    ldp q<load_lo_116>, q<load_hi_117>, [x3, #160]
    add v<add_118>.4s, v<load_lo_114>.4s, v<load_lo_116>.4s
    add v<add_119>.4s, v<load_hi_115>.4s, v<load_hi_117>.4s
    umull v<weighted_bytes_120>.2d, v<add_118>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_120>.2d, v<add_118>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_121>.2d, v<add_119>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_121>.2d, v<add_119>.4s, v<byte_weights_1>.4s
    addp v<addp_122>.2d, v<weighted_bytes_120>.2d, v<weighted_bytes_121>.2d
    umov x<low_group_123>, v<addp_122>.d[0]
    umov x<high_group_124>, v<addp_122>.d[1]
    add x<low_group_123>, x<low_group_123>, x<carry_2>
    add x<high_group_124>, x<high_group_124>, x<low_group_123>, lsr #32
    lsr x<carry_2>, x<high_group_124>, #32
    and x<low_group_123>, x<low_group_123>, #0xffffffff
    orr x<low_group_123>, x<low_group_123>, x<high_group_124>, lsl #32
    str x<low_group_123>, [x0, #104]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #960]
    ldp q<load_lo_127>, q<load_hi_128>, [x3, #192]
    add v<add_129>.4s, v<load_lo_125>.4s, v<load_lo_127>.4s
    add v<add_130>.4s, v<load_hi_126>.4s, v<load_hi_128>.4s
    umull v<weighted_bytes_131>.2d, v<add_129>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_131>.2d, v<add_129>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_132>.2d, v<add_130>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_132>.2d, v<add_130>.4s, v<byte_weights_1>.4s
    addp v<addp_133>.2d, v<weighted_bytes_131>.2d, v<weighted_bytes_132>.2d
    umov x<low_group_134>, v<addp_133>.d[0]
    umov x<high_group_135>, v<addp_133>.d[1]
    add x<low_group_134>, x<low_group_134>, x<carry_2>
    add x<high_group_135>, x<high_group_135>, x<low_group_134>, lsr #32
    lsr x<carry_2>, x<high_group_135>, #32
    and x<low_group_134>, x<low_group_134>, #0xffffffff
    orr x<low_group_134>, x<low_group_134>, x<high_group_135>, lsl #32
    str x<low_group_134>, [x0, #112]
    ldp q<load_lo_136>, q<load_hi_137>, [x8, #992]
    ldp q<load_lo_138>, q<load_hi_139>, [x3, #224]
    add v<add_140>.4s, v<load_lo_136>.4s, v<load_lo_138>.4s
    add v<add_141>.4s, v<load_hi_137>.4s, v<load_hi_139>.4s
    umull v<weighted_bytes_142>.2d, v<add_140>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_142>.2d, v<add_140>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_143>.2d, v<add_141>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_143>.2d, v<add_141>.4s, v<byte_weights_1>.4s
    addp v<addp_144>.2d, v<weighted_bytes_142>.2d, v<weighted_bytes_143>.2d
    umov x<low_group_145>, v<addp_144>.d[0]
    umov x<high_group_146>, v<addp_144>.d[1]
    add x<low_group_145>, x<low_group_145>, x<carry_2>
    add x<high_group_146>, x<high_group_146>, x<low_group_145>, lsr #32
    lsr x<carry_2>, x<high_group_146>, #32
    and x<low_group_145>, x<low_group_145>, #0xffffffff
    orr x<low_group_145>, x<low_group_145>, x<high_group_146>, lsl #32
    str x<low_group_145>, [x0, #120]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #256]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #0]
    add v<add_151>.4s, v<load_lo_147>.4s, v<load_lo_149>.4s
    add v<add_152>.4s, v<load_hi_148>.4s, v<load_hi_150>.4s
    umull v<weighted_bytes_153>.2d, v<add_151>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_153>.2d, v<add_151>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_154>.2d, v<add_152>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_154>.2d, v<add_152>.4s, v<byte_weights_1>.4s
    addp v<addp_155>.2d, v<weighted_bytes_153>.2d, v<weighted_bytes_154>.2d
    umov x<low_group_156>, v<addp_155>.d[0]
    umov x<high_group_157>, v<addp_155>.d[1]
    add x<low_group_156>, x<low_group_156>, x<carry_2>
    add x<high_group_157>, x<high_group_157>, x<low_group_156>, lsr #32
    lsr x<carry_2>, x<high_group_157>, #32
    and x<low_group_156>, x<low_group_156>, #0xffffffff
    orr x<low_group_156>, x<low_group_156>, x<high_group_157>, lsl #32
    str x<low_group_156>, [x0, #128]
    ldp q<load_lo_158>, q<load_hi_159>, [x3, #288]
    ldp q<load_lo_160>, q<load_hi_161>, [x8, #32]
    add v<add_162>.4s, v<load_lo_158>.4s, v<load_lo_160>.4s
    add v<add_163>.4s, v<load_hi_159>.4s, v<load_hi_161>.4s
    umull v<weighted_bytes_164>.2d, v<add_162>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_164>.2d, v<add_162>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_165>.2d, v<add_163>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_165>.2d, v<add_163>.4s, v<byte_weights_1>.4s
    addp v<addp_166>.2d, v<weighted_bytes_164>.2d, v<weighted_bytes_165>.2d
    umov x<low_group_167>, v<addp_166>.d[0]
    umov x<high_group_168>, v<addp_166>.d[1]
    add x<low_group_167>, x<low_group_167>, x<carry_2>
    add x<high_group_168>, x<high_group_168>, x<low_group_167>, lsr #32
    lsr x<carry_2>, x<high_group_168>, #32
    and x<low_group_167>, x<low_group_167>, #0xffffffff
    orr x<low_group_167>, x<low_group_167>, x<high_group_168>, lsl #32
    str x<low_group_167>, [x0, #136]
    ldp q<load_lo_169>, q<load_hi_170>, [x3, #320]
    ldp q<load_lo_171>, q<load_hi_172>, [x8, #64]
    add v<add_173>.4s, v<load_lo_169>.4s, v<load_lo_171>.4s
    add v<add_174>.4s, v<load_hi_170>.4s, v<load_hi_172>.4s
    umull v<weighted_bytes_175>.2d, v<add_173>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_175>.2d, v<add_173>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_176>.2d, v<add_174>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_176>.2d, v<add_174>.4s, v<byte_weights_1>.4s
    addp v<addp_177>.2d, v<weighted_bytes_175>.2d, v<weighted_bytes_176>.2d
    umov x<low_group_178>, v<addp_177>.d[0]
    umov x<high_group_179>, v<addp_177>.d[1]
    add x<low_group_178>, x<low_group_178>, x<carry_2>
    add x<high_group_179>, x<high_group_179>, x<low_group_178>, lsr #32
    lsr x<carry_2>, x<high_group_179>, #32
    and x<low_group_178>, x<low_group_178>, #0xffffffff
    orr x<low_group_178>, x<low_group_178>, x<high_group_179>, lsl #32
    str x<low_group_178>, [x0, #144]
    ldp q<load_lo_180>, q<load_hi_181>, [x3, #352]
    ldp q<load_lo_182>, q<load_hi_183>, [x8, #96]
    add v<add_184>.4s, v<load_lo_180>.4s, v<load_lo_182>.4s
    add v<add_185>.4s, v<load_hi_181>.4s, v<load_hi_183>.4s
    umull v<weighted_bytes_186>.2d, v<add_184>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_186>.2d, v<add_184>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_187>.2d, v<add_185>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_187>.2d, v<add_185>.4s, v<byte_weights_1>.4s
    addp v<addp_188>.2d, v<weighted_bytes_186>.2d, v<weighted_bytes_187>.2d
    umov x<low_group_189>, v<addp_188>.d[0]
    umov x<high_group_190>, v<addp_188>.d[1]
    add x<low_group_189>, x<low_group_189>, x<carry_2>
    add x<high_group_190>, x<high_group_190>, x<low_group_189>, lsr #32
    lsr x<carry_2>, x<high_group_190>, #32
    and x<low_group_189>, x<low_group_189>, #0xffffffff
    orr x<low_group_189>, x<low_group_189>, x<high_group_190>, lsl #32
    str x<low_group_189>, [x0, #152]
    ldp q<load_lo_191>, q<load_hi_192>, [x3, #384]
    ldp q<load_lo_193>, q<load_hi_194>, [x8, #128]
    add v<add_195>.4s, v<load_lo_191>.4s, v<load_lo_193>.4s
    add v<add_196>.4s, v<load_hi_192>.4s, v<load_hi_194>.4s
    umull v<weighted_bytes_197>.2d, v<add_195>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_197>.2d, v<add_195>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_198>.2d, v<add_196>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_198>.2d, v<add_196>.4s, v<byte_weights_1>.4s
    addp v<addp_199>.2d, v<weighted_bytes_197>.2d, v<weighted_bytes_198>.2d
    umov x<low_group_200>, v<addp_199>.d[0]
    umov x<high_group_201>, v<addp_199>.d[1]
    add x<low_group_200>, x<low_group_200>, x<carry_2>
    add x<high_group_201>, x<high_group_201>, x<low_group_200>, lsr #32
    lsr x<carry_2>, x<high_group_201>, #32
    and x<low_group_200>, x<low_group_200>, #0xffffffff
    orr x<low_group_200>, x<low_group_200>, x<high_group_201>, lsl #32
    str x<low_group_200>, [x0, #160]
    ldp q<load_lo_202>, q<load_hi_203>, [x3, #416]
    ldp q<load_lo_204>, q<load_hi_205>, [x8, #160]
    add v<add_206>.4s, v<load_lo_202>.4s, v<load_lo_204>.4s
    add v<add_207>.4s, v<load_hi_203>.4s, v<load_hi_205>.4s
    umull v<weighted_bytes_208>.2d, v<add_206>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_208>.2d, v<add_206>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_209>.2d, v<add_207>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_209>.2d, v<add_207>.4s, v<byte_weights_1>.4s
    addp v<addp_210>.2d, v<weighted_bytes_208>.2d, v<weighted_bytes_209>.2d
    umov x<low_group_211>, v<addp_210>.d[0]
    umov x<high_group_212>, v<addp_210>.d[1]
    add x<low_group_211>, x<low_group_211>, x<carry_2>
    add x<high_group_212>, x<high_group_212>, x<low_group_211>, lsr #32
    lsr x<carry_2>, x<high_group_212>, #32
    and x<low_group_211>, x<low_group_211>, #0xffffffff
    orr x<low_group_211>, x<low_group_211>, x<high_group_212>, lsl #32
    str x<low_group_211>, [x0, #168]
    ldp q<load_lo_213>, q<load_hi_214>, [x3, #448]
    ldp q<load_lo_215>, q<load_hi_216>, [x8, #192]
    add v<add_217>.4s, v<load_lo_213>.4s, v<load_lo_215>.4s
    add v<add_218>.4s, v<load_hi_214>.4s, v<load_hi_216>.4s
    umull v<weighted_bytes_219>.2d, v<add_217>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_219>.2d, v<add_217>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_220>.2d, v<add_218>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_220>.2d, v<add_218>.4s, v<byte_weights_1>.4s
    addp v<addp_221>.2d, v<weighted_bytes_219>.2d, v<weighted_bytes_220>.2d
    umov x<low_group_222>, v<addp_221>.d[0]
    umov x<high_group_223>, v<addp_221>.d[1]
    add x<low_group_222>, x<low_group_222>, x<carry_2>
    add x<high_group_223>, x<high_group_223>, x<low_group_222>, lsr #32
    lsr x<carry_2>, x<high_group_223>, #32
    and x<low_group_222>, x<low_group_222>, #0xffffffff
    orr x<low_group_222>, x<low_group_222>, x<high_group_223>, lsl #32
    str x<low_group_222>, [x0, #176]
    ldp q<load_lo_224>, q<load_hi_225>, [x3, #480]
    ldp q<load_lo_226>, q<load_hi_227>, [x8, #224]
    add v<add_228>.4s, v<load_lo_224>.4s, v<load_lo_226>.4s
    add v<add_229>.4s, v<load_hi_225>.4s, v<load_hi_227>.4s
    umull v<weighted_bytes_230>.2d, v<add_228>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_230>.2d, v<add_228>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_231>.2d, v<add_229>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_231>.2d, v<add_229>.4s, v<byte_weights_1>.4s
    addp v<addp_232>.2d, v<weighted_bytes_230>.2d, v<weighted_bytes_231>.2d
    umov x<low_group_233>, v<addp_232>.d[0]
    umov x<high_group_234>, v<addp_232>.d[1]
    add x<low_group_233>, x<low_group_233>, x<carry_2>
    add x<high_group_234>, x<high_group_234>, x<low_group_233>, lsr #32
    lsr x<carry_2>, x<high_group_234>, #32
    and x<low_group_233>, x<low_group_233>, #0xffffffff
    orr x<low_group_233>, x<low_group_233>, x<high_group_234>, lsl #32
    str x<low_group_233>, [x0, #184]
    ldp q<load_lo_235>, q<load_hi_236>, [x8, #256]
    umull v<weighted_bytes_237>.2d, v<load_lo_235>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_237>.2d, v<load_lo_235>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_238>.2d, v<load_hi_236>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_238>.2d, v<load_hi_236>.4s, v<byte_weights_1>.4s
    addp v<addp_239>.2d, v<weighted_bytes_237>.2d, v<weighted_bytes_238>.2d
    umov x<low_group_240>, v<addp_239>.d[0]
    umov x<high_group_241>, v<addp_239>.d[1]
    add x<low_group_240>, x<low_group_240>, x<carry_2>
    add x<high_group_241>, x<high_group_241>, x<low_group_240>, lsr #32
    lsr x<carry_2>, x<high_group_241>, #32
    and x<low_group_240>, x<low_group_240>, #0xffffffff
    orr x<low_group_240>, x<low_group_240>, x<high_group_241>, lsl #32
    str x<low_group_240>, [x0, #192]
    ldp q<load_lo_242>, q<load_hi_243>, [x8, #288]
    umull v<weighted_bytes_244>.2d, v<load_lo_242>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_244>.2d, v<load_lo_242>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_245>.2d, v<load_hi_243>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_245>.2d, v<load_hi_243>.4s, v<byte_weights_1>.4s
    addp v<addp_246>.2d, v<weighted_bytes_244>.2d, v<weighted_bytes_245>.2d
    umov x<low_group_247>, v<addp_246>.d[0]
    umov x<high_group_248>, v<addp_246>.d[1]
    add x<low_group_247>, x<low_group_247>, x<carry_2>
    add x<high_group_248>, x<high_group_248>, x<low_group_247>, lsr #32
    lsr x<carry_2>, x<high_group_248>, #32
    and x<low_group_247>, x<low_group_247>, #0xffffffff
    orr x<low_group_247>, x<low_group_247>, x<high_group_248>, lsl #32
    str x<low_group_247>, [x0, #200]
    ldp q<load_lo_249>, q<load_hi_250>, [x8, #320]
    umull v<weighted_bytes_251>.2d, v<load_lo_249>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_251>.2d, v<load_lo_249>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_252>.2d, v<load_hi_250>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_252>.2d, v<load_hi_250>.4s, v<byte_weights_1>.4s
    addp v<addp_253>.2d, v<weighted_bytes_251>.2d, v<weighted_bytes_252>.2d
    umov x<low_group_254>, v<addp_253>.d[0]
    umov x<high_group_255>, v<addp_253>.d[1]
    add x<low_group_254>, x<low_group_254>, x<carry_2>
    add x<high_group_255>, x<high_group_255>, x<low_group_254>, lsr #32
    lsr x<carry_2>, x<high_group_255>, #32
    and x<low_group_254>, x<low_group_254>, #0xffffffff
    orr x<low_group_254>, x<low_group_254>, x<high_group_255>, lsl #32
    str x<low_group_254>, [x0, #208]
    ldp q<load_lo_256>, q<load_hi_257>, [x8, #352]
    umull v<weighted_bytes_258>.2d, v<load_lo_256>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_258>.2d, v<load_lo_256>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_259>.2d, v<load_hi_257>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_259>.2d, v<load_hi_257>.4s, v<byte_weights_1>.4s
    addp v<addp_260>.2d, v<weighted_bytes_258>.2d, v<weighted_bytes_259>.2d
    umov x<low_group_261>, v<addp_260>.d[0]
    umov x<high_group_262>, v<addp_260>.d[1]
    add x<low_group_261>, x<low_group_261>, x<carry_2>
    add x<high_group_262>, x<high_group_262>, x<low_group_261>, lsr #32
    lsr x<carry_2>, x<high_group_262>, #32
    and x<low_group_261>, x<low_group_261>, #0xffffffff
    orr x<low_group_261>, x<low_group_261>, x<high_group_262>, lsl #32
    str x<low_group_261>, [x0, #216]
    ldp q<load_lo_263>, q<load_hi_264>, [x8, #384]
    umull v<weighted_bytes_265>.2d, v<load_lo_263>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_265>.2d, v<load_lo_263>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_266>.2d, v<load_hi_264>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_266>.2d, v<load_hi_264>.4s, v<byte_weights_1>.4s
    addp v<addp_267>.2d, v<weighted_bytes_265>.2d, v<weighted_bytes_266>.2d
    umov x<low_group_268>, v<addp_267>.d[0]
    umov x<high_group_269>, v<addp_267>.d[1]
    add x<low_group_268>, x<low_group_268>, x<carry_2>
    add x<high_group_269>, x<high_group_269>, x<low_group_268>, lsr #32
    lsr x<carry_2>, x<high_group_269>, #32
    and x<low_group_268>, x<low_group_268>, #0xffffffff
    orr x<low_group_268>, x<low_group_268>, x<high_group_269>, lsl #32
    str x<low_group_268>, [x0, #224]
    ldp q<load_lo_270>, q<load_hi_271>, [x8, #416]
    umull v<weighted_bytes_272>.2d, v<load_lo_270>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_272>.2d, v<load_lo_270>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_273>.2d, v<load_hi_271>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_273>.2d, v<load_hi_271>.4s, v<byte_weights_1>.4s
    addp v<addp_274>.2d, v<weighted_bytes_272>.2d, v<weighted_bytes_273>.2d
    umov x<low_group_275>, v<addp_274>.d[0]
    umov x<high_group_276>, v<addp_274>.d[1]
    add x<low_group_275>, x<low_group_275>, x<carry_2>
    add x<high_group_276>, x<high_group_276>, x<low_group_275>, lsr #32
    lsr x<carry_2>, x<high_group_276>, #32
    and x<low_group_275>, x<low_group_275>, #0xffffffff
    orr x<low_group_275>, x<low_group_275>, x<high_group_276>, lsl #32
    str x<low_group_275>, [x0, #232]
    ldp q<load_lo_277>, q<load_hi_278>, [x8, #448]
    umull v<weighted_bytes_279>.2d, v<load_lo_277>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_279>.2d, v<load_lo_277>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_280>.2d, v<load_hi_278>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_280>.2d, v<load_hi_278>.4s, v<byte_weights_1>.4s
    addp v<addp_281>.2d, v<weighted_bytes_279>.2d, v<weighted_bytes_280>.2d
    umov x<low_group_282>, v<addp_281>.d[0]
    umov x<high_group_283>, v<addp_281>.d[1]
    add x<low_group_282>, x<low_group_282>, x<carry_2>
    add x<high_group_283>, x<high_group_283>, x<low_group_282>, lsr #32
    lsr x<carry_2>, x<high_group_283>, #32
    and x<low_group_282>, x<low_group_282>, #0xffffffff
    orr x<low_group_282>, x<low_group_282>, x<high_group_283>, lsl #32
    str x<low_group_282>, [x0, #240]
    ldp q<load_lo_284>, q<load_hi_285>, [x8, #480]
    umull v<weighted_bytes_286>.2d, v<load_lo_284>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_286>.2d, v<load_lo_284>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_287>.2d, v<load_hi_285>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_287>.2d, v<load_hi_285>.4s, v<byte_weights_1>.4s
    addp v<addp_288>.2d, v<weighted_bytes_286>.2d, v<weighted_bytes_287>.2d
    umov x<low_group_289>, v<addp_288>.d[0]
    umov x<high_group_290>, v<addp_288>.d[1]
    add x<low_group_289>, x<low_group_289>, x<carry_2>
    add x<high_group_290>, x<high_group_290>, x<low_group_289>, lsr #32
    lsr x<carry_2>, x<high_group_290>, #32
    and x<low_group_289>, x<low_group_289>, #0xffffffff
    orr x<low_group_289>, x<low_group_289>, x<high_group_290>, lsl #32
    str x<low_group_289>, [x0, #248]
slothy_zone22_end:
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
    .word 1, 3415069, -3227876, -3110818
    .word 256, 875112161, -827143915, -797147778
    .word 3764867, 2917338, 2663378, 1095468
    .word 964747974, 747568486, 682491182, 280713909
    .word -3145678, -1716988, 2815639, 3182878
    .word -806080660, -439978542, 721508096, 815613168
    .word 3542485, 3192354, -434125, -4018989
    .word 907762539, 818041395, -111244624, -1029866791
    .word 3761513, -3574466, 1460718, 1159875
    .word 963888510, -915957677, 374309300, 297218217
    .word -1221177, 1858416, 3370349, -394148
    .word -312926867, 476219497, 863652652, -101000509
    .word 3201494, -3756790, 642628, -2740543
    .word 820383522, -962678241, 164673562, -702264730
    .word -2682288, -556856, -676590, -3241972
    .word -687336873, -142694469, -173376332, -830756018
    .word 3572223, -1759347, -1714295, -2101410
    .word 915382907, -450833045, -439288460, -538486762
    .word 1005239, -1853806, 1674615, 3506380
    .word 257592709, -475038184, 429120452, 898510625
    .word 3201430, 3950053, -2283733, 3602218
    .word 820367122, 1012201926, -585207070, 923069133
    .word -601683, -2897314, -3524442, 2071829
    .word -154181397, -742437332, -903139016, 530906624
    .word 3765607, -817536, 2453983, 3704823
    .word 964937599, -209493775, 628833668, 949361686
    .word 557458, 3345963, -4063053, 928749
    .word 142848732, 857403734, -1041158200, 237992130
    .word -2883726, -1935799, -3585098, -3586446
    .word -738955404, -496048908, -918682129, -919027554
    .word 2129892, 3870317, -1335936, 2156050
    .word 545785280, 991769559, -342333886, 552488273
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
    .word 32764, 32764, 32764, 32764
    .word 8395782, 8395782, 8395782, 8395782
.Lmul1024_ntt_p0_inverse:
    .word 1, -2156050, 1335936, -3870317
    .word 256, -552488273, 342333886, -991769559
    .word -2129892, 3586446, 3585098, 1935799
    .word -545785280, 919027554, 918682129, 496048908
    .word 2883726, -928749, 4063053, -3345963
    .word 738955404, -237992130, 1041158200, -857403734
    .word -557458, -3704823, -2453983, 817536
    .word -142848732, -949361686, -628833668, 209493775
    .word -3765607, -2071829, 3524442, 2897314
    .word -964937599, -530906624, 903139016, 742437332
    .word 601683, -3602218, 2283733, -3950053
    .word 154181397, -923069133, 585207070, -1012201926
    .word -3201430, -3506380, -1674615, 1853806
    .word -820367122, -898510625, -429120452, 475038184
    .word -1005239, 2101410, 1714295, 1759347
    .word -257592709, 538486762, 439288460, 450833045
    .word -3572223, 3241972, 676590, 556856
    .word -915382907, 830756018, 173376332, 142694469
    .word 2682288, 2740543, -642628, 3756790
    .word 687336873, 702264730, -164673562, 962678241
    .word -3201494, 394148, -3370349, -1858416
    .word -820383522, 101000509, -863652652, -476219497
    .word 1221177, -1159875, -1460718, 3574466
    .word 312926867, -297218217, -374309300, 915957677
    .word -3761513, 4018989, 434125, -3192354
    .word -963888510, 1029866791, 111244624, -818041395
    .word -3542485, -3182878, -2815639, 1716988
    .word -907762539, -815613168, -721508096, 439978542
    .word 3145678, -1095468, -2663378, -2917338
    .word 806080660, -280713909, -682491182, -747568486
    .word -3764867, 3110818, 3227876, -3415069
    .word -964747974, 797147778, 827143915, -875112161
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
