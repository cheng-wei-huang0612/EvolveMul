// @id: mull_1024bits__13
// @tags: ntt, radix256, single-prime, neon, fused-stages
// @parent: mull_1024bits__12
// @note: Exact full-width multiplication via a single-prime 256-point cyclic NTT.
// @region-live-gprs: x3, x4, x5, x6, x7, x8

// ABI: x0 = out[32], x1 = a[16], x2 = b[16].
// Unsigned little-endian limbs. Disjoint eight-byte-aligned buffers.
// Two 1024-byte work arrays are fixed algorithmic storage.
// Lazy butterfly inputs start below q; eight doublings stay below 2^31.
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
    adr x4, .Lmul1024_ntt_forward256
    adr x5, .Lmul1024_ntt_forward_small
    adr x6, .Lmul1024_ntt_inverse256
    adr x7, .Lmul1024_ntt_inverse_small
    ldr q28, [x5, #1024]
    ldr q29, [x5, #1040]
    ldr q30, [x5, #1056]
    ldr q31, [x5, #1072]

    // Forward high layers, input x1, column 0.
slothy_zone0_begin:
    ldr s<bytes_1>, [x1, #0]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #0]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #16]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #128]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #32]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #256]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #48]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #384]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #64]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #512]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #80]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #640]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #96]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #768]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #112]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #896]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #0]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #128]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #256]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #384]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #512]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #640]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #768]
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
    str q<mul_137>, [x3, #64]
    str q<add_139>, [x3, #128]
    str q<mul_141>, [x3, #192]
    str q<add_143>, [x3, #256]
    str q<mul_145>, [x3, #320]
    str q<add_147>, [x3, #384]
    str q<mul_149>, [x3, #448]
    str q<add_151>, [x3, #512]
    str q<mul_153>, [x3, #576]
    str q<add_155>, [x3, #640]
    str q<mul_157>, [x3, #704]
    str q<add_159>, [x3, #768]
    str q<mul_161>, [x3, #832]
    str q<add_163>, [x3, #896]
    str q<mul_165>, [x3, #960]
slothy_zone0_end:

    // Forward high layers, input x1, column 4.
slothy_zone1_begin:
    ldr s<bytes_1>, [x1, #4]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #32]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #20]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #160]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #36]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #288]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #52]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #416]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #68]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #544]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #84]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #672]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #100]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #800]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #116]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #928]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #32]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #160]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #288]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #416]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #544]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #672]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #800]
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
    str q<mul_137>, [x3, #80]
    str q<add_139>, [x3, #144]
    str q<mul_141>, [x3, #208]
    str q<add_143>, [x3, #272]
    str q<mul_145>, [x3, #336]
    str q<add_147>, [x3, #400]
    str q<mul_149>, [x3, #464]
    str q<add_151>, [x3, #528]
    str q<mul_153>, [x3, #592]
    str q<add_155>, [x3, #656]
    str q<mul_157>, [x3, #720]
    str q<add_159>, [x3, #784]
    str q<mul_161>, [x3, #848]
    str q<add_163>, [x3, #912]
    str q<mul_165>, [x3, #976]
slothy_zone1_end:

    // Forward high layers, input x1, column 8.
slothy_zone2_begin:
    ldr s<bytes_1>, [x1, #8]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #64]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #24]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #192]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #40]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #320]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #56]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #448]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #72]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #576]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #88]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #704]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #104]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #832]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #120]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #960]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #64]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #192]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #320]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #448]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #576]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #704]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #832]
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
    str q<add_135>, [x3, #32]
    str q<mul_137>, [x3, #96]
    str q<add_139>, [x3, #160]
    str q<mul_141>, [x3, #224]
    str q<add_143>, [x3, #288]
    str q<mul_145>, [x3, #352]
    str q<add_147>, [x3, #416]
    str q<mul_149>, [x3, #480]
    str q<add_151>, [x3, #544]
    str q<mul_153>, [x3, #608]
    str q<add_155>, [x3, #672]
    str q<mul_157>, [x3, #736]
    str q<add_159>, [x3, #800]
    str q<mul_161>, [x3, #864]
    str q<add_163>, [x3, #928]
    str q<mul_165>, [x3, #992]
slothy_zone2_end:

    // Forward high layers, input x1, column 12.
slothy_zone3_begin:
    ldr s<bytes_1>, [x1, #12]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #96]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x1, #28]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #224]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x1, #44]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #352]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x1, #60]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #480]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x1, #76]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #608]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x1, #92]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #736]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x1, #108]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #864]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x1, #124]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #992]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #96]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #224]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #352]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #480]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #608]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #736]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #864]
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
    str q<add_135>, [x3, #48]
    str q<mul_137>, [x3, #112]
    str q<add_139>, [x3, #176]
    str q<mul_141>, [x3, #240]
    str q<add_143>, [x3, #304]
    str q<mul_145>, [x3, #368]
    str q<add_147>, [x3, #432]
    str q<mul_149>, [x3, #496]
    str q<add_151>, [x3, #560]
    str q<mul_153>, [x3, #624]
    str q<add_155>, [x3, #688]
    str q<mul_157>, [x3, #752]
    str q<add_159>, [x3, #816]
    str q<mul_161>, [x3, #880]
    str q<add_163>, [x3, #944]
    str q<mul_165>, [x3, #1008]
slothy_zone3_end:

    // Forward high layers, input x2, column 0.
slothy_zone4_begin:
    ldr s<bytes_1>, [x2, #0]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #0]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #16]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #128]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #32]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #256]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #48]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #384]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #64]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #512]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #80]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #640]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #96]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #768]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #112]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #896]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #0]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #128]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #256]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #384]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #512]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #640]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #768]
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
    str q<mul_137>, [x8, #64]
    str q<add_139>, [x8, #128]
    str q<mul_141>, [x8, #192]
    str q<add_143>, [x8, #256]
    str q<mul_145>, [x8, #320]
    str q<add_147>, [x8, #384]
    str q<mul_149>, [x8, #448]
    str q<add_151>, [x8, #512]
    str q<mul_153>, [x8, #576]
    str q<add_155>, [x8, #640]
    str q<mul_157>, [x8, #704]
    str q<add_159>, [x8, #768]
    str q<mul_161>, [x8, #832]
    str q<add_163>, [x8, #896]
    str q<mul_165>, [x8, #960]
slothy_zone4_end:

    // Forward high layers, input x2, column 4.
slothy_zone5_begin:
    ldr s<bytes_1>, [x2, #4]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #32]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #20]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #160]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #36]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #288]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #52]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #416]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #68]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #544]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #84]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #672]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #100]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #800]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #116]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #928]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #32]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #160]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #288]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #416]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #544]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #672]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #800]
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
    str q<mul_137>, [x8, #80]
    str q<add_139>, [x8, #144]
    str q<mul_141>, [x8, #208]
    str q<add_143>, [x8, #272]
    str q<mul_145>, [x8, #336]
    str q<add_147>, [x8, #400]
    str q<mul_149>, [x8, #464]
    str q<add_151>, [x8, #528]
    str q<mul_153>, [x8, #592]
    str q<add_155>, [x8, #656]
    str q<mul_157>, [x8, #720]
    str q<add_159>, [x8, #784]
    str q<mul_161>, [x8, #848]
    str q<add_163>, [x8, #912]
    str q<mul_165>, [x8, #976]
slothy_zone5_end:

    // Forward high layers, input x2, column 8.
slothy_zone6_begin:
    ldr s<bytes_1>, [x2, #8]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #64]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #24]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #192]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #40]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #320]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #56]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #448]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #72]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #576]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #88]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #704]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #104]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #832]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #120]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #960]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #64]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #192]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #320]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #448]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #576]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #704]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #832]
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
    str q<add_135>, [x8, #32]
    str q<mul_137>, [x8, #96]
    str q<add_139>, [x8, #160]
    str q<mul_141>, [x8, #224]
    str q<add_143>, [x8, #288]
    str q<mul_145>, [x8, #352]
    str q<add_147>, [x8, #416]
    str q<mul_149>, [x8, #480]
    str q<add_151>, [x8, #544]
    str q<mul_153>, [x8, #608]
    str q<add_155>, [x8, #672]
    str q<mul_157>, [x8, #736]
    str q<add_159>, [x8, #800]
    str q<mul_161>, [x8, #864]
    str q<add_163>, [x8, #928]
    str q<mul_165>, [x8, #992]
slothy_zone6_end:

    // Forward high layers, input x2, column 12.
slothy_zone7_begin:
    ldr s<bytes_1>, [x2, #12]
    uxtl v<halves_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halves_2>.4h
    ldp q<load_lo_4>, q<load_hi_5>, [x4, #96]
    mul v<mul_6>.4s, v<digits_3>.4s, v<load_lo_4>.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<digits_3>.4s, v<load_hi_5>.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    ldr s<bytes_8>, [x2, #28]
    uxtl v<halves_9>.8h, v<bytes_8>.8b
    uxtl v<digits_10>.4s, v<halves_9>.4h
    ldp q<load_lo_11>, q<load_hi_12>, [x4, #224]
    mul v<mul_13>.4s, v<digits_10>.4s, v<load_lo_11>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<digits_10>.4s, v<load_hi_12>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldr s<bytes_15>, [x2, #44]
    uxtl v<halves_16>.8h, v<bytes_15>.8b
    uxtl v<digits_17>.4s, v<halves_16>.4h
    ldp q<load_lo_18>, q<load_hi_19>, [x4, #352]
    mul v<mul_20>.4s, v<digits_17>.4s, v<load_lo_18>.4s
    sqrdmulh v<sqrdmulh_21>.4s, v<digits_17>.4s, v<load_hi_19>.4s
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr s<bytes_22>, [x2, #60]
    uxtl v<halves_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halves_23>.4h
    ldp q<load_lo_25>, q<load_hi_26>, [x4, #480]
    mul v<mul_27>.4s, v<digits_24>.4s, v<load_lo_25>.4s
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_24>.4s, v<load_hi_26>.4s
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    ldr s<bytes_29>, [x2, #76]
    uxtl v<halves_30>.8h, v<bytes_29>.8b
    uxtl v<digits_31>.4s, v<halves_30>.4h
    ldp q<load_lo_32>, q<load_hi_33>, [x4, #608]
    mul v<mul_34>.4s, v<digits_31>.4s, v<load_lo_32>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_31>.4s, v<load_hi_33>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    ldr s<bytes_36>, [x2, #92]
    uxtl v<halves_37>.8h, v<bytes_36>.8b
    uxtl v<digits_38>.4s, v<halves_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #736]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr s<bytes_43>, [x2, #108]
    uxtl v<halves_44>.8h, v<bytes_43>.8b
    uxtl v<digits_45>.4s, v<halves_44>.4h
    ldp q<load_lo_46>, q<load_hi_47>, [x4, #864]
    mul v<mul_48>.4s, v<digits_45>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<digits_45>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    ldr s<bytes_50>, [x2, #124]
    uxtl v<halves_51>.8h, v<bytes_50>.8b
    uxtl v<digits_52>.4s, v<halves_51>.4h
    ldp q<load_lo_53>, q<load_hi_54>, [x4, #992]
    mul v<mul_55>.4s, v<digits_52>.4s, v<load_lo_53>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<digits_52>.4s, v<load_hi_54>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    ldp q<load_lo_57>, q<load_hi_58>, [x5, #96]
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
    ldp q<load_lo_67>, q<load_hi_68>, [x5, #224]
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
    ldp q<load_lo_77>, q<load_hi_78>, [x5, #352]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x5, #480]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x5, #608]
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
    ldp q<load_lo_115>, q<load_hi_116>, [x5, #736]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x5, #864]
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
    str q<add_135>, [x8, #48]
    str q<mul_137>, [x8, #112]
    str q<add_139>, [x8, #176]
    str q<mul_141>, [x8, #240]
    str q<add_143>, [x8, #304]
    str q<mul_145>, [x8, #368]
    str q<add_147>, [x8, #432]
    str q<mul_149>, [x8, #496]
    str q<add_151>, [x8, #560]
    str q<mul_153>, [x8, #624]
    str q<add_155>, [x8, #688]
    str q<mul_157>, [x8, #752]
    str q<add_159>, [x8, #816]
    str q<mul_161>, [x8, #880]
    str q<add_163>, [x8, #944]
    str q<mul_165>, [x8, #1008]
slothy_zone7_end:

    // Forward low layers, product and inverse low layers at byte 0.
slothy_zone8_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_work_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_work_32]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #32]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #0] // @slothy:writes=[ntt_work_0]
    stp q<sub_154>, q<sub_160>, [x3, #32] // @slothy:writes=[ntt_work_32]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #64] // @slothy:reads=[ntt_work_64]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #96] // @slothy:reads=[ntt_work_96]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #64]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #96]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #64] // @slothy:writes=[ntt_work_64]
    stp q<sub_300>, q<sub_304>, [x3, #96] // @slothy:writes=[ntt_work_96]
slothy_zone8_end:

    // Forward low layers, product and inverse low layers at byte 128.
slothy_zone9_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_work_128]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_work_160]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #128]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #160]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #128] // @slothy:writes=[ntt_work_128]
    stp q<sub_154>, q<sub_160>, [x3, #160] // @slothy:writes=[ntt_work_160]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #192] // @slothy:reads=[ntt_work_192]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #224] // @slothy:reads=[ntt_work_224]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #192]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #224]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #192] // @slothy:writes=[ntt_work_192]
    stp q<sub_300>, q<sub_304>, [x3, #224] // @slothy:writes=[ntt_work_224]
slothy_zone9_end:

    // Forward low layers, product and inverse low layers at byte 256.
slothy_zone10_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #256] // @slothy:reads=[ntt_work_256]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #288] // @slothy:reads=[ntt_work_288]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #256]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #288]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #256] // @slothy:writes=[ntt_work_256]
    stp q<sub_154>, q<sub_160>, [x3, #288] // @slothy:writes=[ntt_work_288]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #320] // @slothy:reads=[ntt_work_320]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #352] // @slothy:reads=[ntt_work_352]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #320]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #352]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #320] // @slothy:writes=[ntt_work_320]
    stp q<sub_300>, q<sub_304>, [x3, #352] // @slothy:writes=[ntt_work_352]
slothy_zone10_end:

    // Forward low layers, product and inverse low layers at byte 384.
slothy_zone11_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #384] // @slothy:reads=[ntt_work_384]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #416] // @slothy:reads=[ntt_work_416]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #384]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #416]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #384] // @slothy:writes=[ntt_work_384]
    stp q<sub_154>, q<sub_160>, [x3, #416] // @slothy:writes=[ntt_work_416]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #448] // @slothy:reads=[ntt_work_448]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #480] // @slothy:reads=[ntt_work_480]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #448]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #480]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #448] // @slothy:writes=[ntt_work_448]
    stp q<sub_300>, q<sub_304>, [x3, #480] // @slothy:writes=[ntt_work_480]
slothy_zone11_end:

    // Forward low layers, product and inverse low layers at byte 512.
slothy_zone12_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #512] // @slothy:reads=[ntt_work_512]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #544] // @slothy:reads=[ntt_work_544]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #512]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #544]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #512] // @slothy:writes=[ntt_work_512]
    stp q<sub_154>, q<sub_160>, [x3, #544] // @slothy:writes=[ntt_work_544]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #576] // @slothy:reads=[ntt_work_576]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #608] // @slothy:reads=[ntt_work_608]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #576]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #608]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #576] // @slothy:writes=[ntt_work_576]
    stp q<sub_300>, q<sub_304>, [x3, #608] // @slothy:writes=[ntt_work_608]
slothy_zone12_end:

    // Forward low layers, product and inverse low layers at byte 640.
slothy_zone13_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #640] // @slothy:reads=[ntt_work_640]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #672] // @slothy:reads=[ntt_work_672]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #640]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #672]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #640] // @slothy:writes=[ntt_work_640]
    stp q<sub_154>, q<sub_160>, [x3, #672] // @slothy:writes=[ntt_work_672]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #704] // @slothy:reads=[ntt_work_704]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #736] // @slothy:reads=[ntt_work_736]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #704]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #736]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #704] // @slothy:writes=[ntt_work_704]
    stp q<sub_300>, q<sub_304>, [x3, #736] // @slothy:writes=[ntt_work_736]
slothy_zone13_end:

    // Forward low layers, product and inverse low layers at byte 768.
slothy_zone14_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #768] // @slothy:reads=[ntt_work_768]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #800] // @slothy:reads=[ntt_work_800]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #768]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #800]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #768] // @slothy:writes=[ntt_work_768]
    stp q<sub_154>, q<sub_160>, [x3, #800] // @slothy:writes=[ntt_work_800]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #832] // @slothy:reads=[ntt_work_832]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #864] // @slothy:reads=[ntt_work_864]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #832]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #864]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #832] // @slothy:writes=[ntt_work_832]
    stp q<sub_300>, q<sub_304>, [x3, #864] // @slothy:writes=[ntt_work_864]
slothy_zone14_end:

    // Forward low layers, product and inverse low layers at byte 896.
slothy_zone15_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #896] // @slothy:reads=[ntt_work_896]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #928] // @slothy:reads=[ntt_work_928]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #896]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #928]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #896]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    ldp q<load_lo_15>, q<load_hi_16>, [x5, #928]
    add v<add_17>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_18>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    mul v<mul_19>.4s, v<sub_18>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_20>.4s, v<sub_18>.4s, v<load_hi_16>.4s
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    ldp q<load_lo_21>, q<load_hi_22>, [x5, #960]
    add v<add_23>.4s, v<add_11>.4s, v<add_17>.4s
    sub v<sub_24>.4s, v<add_11>.4s, v<add_17>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<load_hi_22>.4s
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<mul_13>.4s, v<mul_19>.4s
    sub v<sub_28>.4s, v<mul_13>.4s, v<mul_19>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<load_hi_22>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #992]
    zip1 v<zip1_33>.2d, v<add_23>.2d, v<mul_25>.2d
    zip2 v<zip2_34>.2d, v<add_23>.2d, v<mul_25>.2d
    add v<add_35>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    sub v<sub_36>.4s, v<zip1_33>.4s, v<zip2_34>.4s
    mul v<mul_37>.4s, v<sub_36>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_38>.4s, v<sub_36>.4s, v<load_hi_32>.4s
    mls v<mul_37>.4s, v<sqrdmulh_38>.4s, v28.4s
    uzp1 v<uzp1_39>.4s, v<add_35>.4s, v<mul_37>.4s
    uzp2 v<uzp2_40>.4s, v<add_35>.4s, v<mul_37>.4s
    add v<add_41>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    sub v<sub_42>.4s, v<uzp1_39>.4s, v<uzp2_40>.4s
    zip1 v<zip1_43>.2d, v<add_27>.2d, v<mul_29>.2d
    zip2 v<zip2_44>.2d, v<add_27>.2d, v<mul_29>.2d
    add v<add_45>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    sub v<sub_46>.4s, v<zip1_43>.4s, v<zip2_44>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<load_hi_32>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    uzp1 v<uzp1_49>.4s, v<add_45>.4s, v<mul_47>.4s
    uzp2 v<uzp2_50>.4s, v<add_45>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    sub v<sub_52>.4s, v<uzp1_49>.4s, v<uzp2_50>.4s
    add v<add_53>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_54>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    mul v<mul_55>.4s, v<sub_54>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_56>.4s, v<sub_54>.4s, v<load_hi_10>.4s
    mls v<mul_55>.4s, v<sqrdmulh_56>.4s, v28.4s
    add v<add_57>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_58>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    mul v<mul_59>.4s, v<sub_58>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_60>.4s, v<sub_58>.4s, v<load_hi_16>.4s
    mls v<mul_59>.4s, v<sqrdmulh_60>.4s, v28.4s
    add v<add_61>.4s, v<add_53>.4s, v<add_57>.4s
    sub v<sub_62>.4s, v<add_53>.4s, v<add_57>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_22>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_55>.4s, v<mul_59>.4s
    sub v<sub_66>.4s, v<mul_55>.4s, v<mul_59>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_22>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    zip1 v<zip1_69>.2d, v<add_61>.2d, v<mul_63>.2d
    zip2 v<zip2_70>.2d, v<add_61>.2d, v<mul_63>.2d
    add v<add_71>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    sub v<sub_72>.4s, v<zip1_69>.4s, v<zip2_70>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_32>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    uzp1 v<uzp1_75>.4s, v<add_71>.4s, v<mul_73>.4s
    uzp2 v<uzp2_76>.4s, v<add_71>.4s, v<mul_73>.4s
    add v<add_77>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    sub v<sub_78>.4s, v<uzp1_75>.4s, v<uzp2_76>.4s
    zip1 v<zip1_79>.2d, v<add_65>.2d, v<mul_67>.2d
    zip2 v<zip2_80>.2d, v<add_65>.2d, v<mul_67>.2d
    add v<add_81>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    sub v<sub_82>.4s, v<zip1_79>.4s, v<zip2_80>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_32>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    uzp1 v<uzp1_85>.4s, v<add_81>.4s, v<mul_83>.4s
    uzp2 v<uzp2_86>.4s, v<add_81>.4s, v<mul_83>.4s
    add v<add_87>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    sub v<sub_88>.4s, v<uzp1_85>.4s, v<uzp2_86>.4s
    srshr v<center_quotient_89>.4s, v<add_77>.4s, #23
    mls v<add_77>.4s, v<center_quotient_89>.4s, v28.4s
    sqdmulh v<sqdmulh_90>.4s, v<add_41>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<add_77>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    srshr v<center_quotient_96>.4s, v<sub_78>.4s, #23
    mls v<sub_78>.4s, v<center_quotient_96>.4s, v28.4s
    sqdmulh v<sqdmulh_97>.4s, v<sub_42>.4s, v<sub_78>.4s
    mul v<mul_98>.4s, v<sub_78>.4s, v29.4s
    mul v<mul_99>.4s, v<mul_98>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_100>.4s, v<mul_99>.4s, v28.4s
    sub v<sub_101>.4s, v<sqdmulh_97>.4s, v<sqdmulh_100>.4s
    sshr v<montgomery_product_102>.4s, v<sub_101>.4s, #1
    srshr v<center_quotient_103>.4s, v<add_87>.4s, #23
    mls v<add_87>.4s, v<center_quotient_103>.4s, v28.4s
    sqdmulh v<sqdmulh_104>.4s, v<add_51>.4s, v<add_87>.4s
    mul v<mul_105>.4s, v<add_87>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<add_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    srshr v<center_quotient_110>.4s, v<sub_88>.4s, #23
    mls v<sub_88>.4s, v<center_quotient_110>.4s, v28.4s
    sqdmulh v<sqdmulh_111>.4s, v<sub_52>.4s, v<sub_88>.4s
    mul v<mul_112>.4s, v<sub_88>.4s, v29.4s
    mul v<mul_113>.4s, v<mul_112>.4s, v<sub_52>.4s
    sqdmulh v<sqdmulh_114>.4s, v<mul_113>.4s, v28.4s
    sub v<sub_115>.4s, v<sqdmulh_111>.4s, v<sqdmulh_114>.4s
    sshr v<montgomery_product_116>.4s, v<sub_115>.4s, #1
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #992]
    add v<add_119>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    sub v<sub_120>.4s, v<montgomery_product_95>.4s, v<montgomery_product_102>.4s
    zip1 v<zip1_121>.4s, v<add_119>.4s, v<sub_120>.4s
    zip2 v<zip2_122>.4s, v<add_119>.4s, v<sub_120>.4s
    mul v<mul_123>.4s, v<zip2_122>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<zip2_122>.4s, v<load_hi_118>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<zip1_121>.4s, v<mul_123>.4s
    sub v<sub_126>.4s, v<zip1_121>.4s, v<mul_123>.4s
    zip1 v<zip1_127>.2d, v<add_125>.2d, v<sub_126>.2d
    zip2 v<zip2_128>.2d, v<add_125>.2d, v<sub_126>.2d
    add v<add_129>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    sub v<sub_130>.4s, v<montgomery_product_109>.4s, v<montgomery_product_116>.4s
    zip1 v<zip1_131>.4s, v<add_129>.4s, v<sub_130>.4s
    zip2 v<zip2_132>.4s, v<add_129>.4s, v<sub_130>.4s
    mul v<mul_133>.4s, v<zip2_132>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<zip2_132>.4s, v<load_hi_118>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<zip1_131>.4s, v<mul_133>.4s
    sub v<sub_136>.4s, v<zip1_131>.4s, v<mul_133>.4s
    zip1 v<zip1_137>.2d, v<add_135>.2d, v<sub_136>.2d
    zip2 v<zip2_138>.2d, v<add_135>.2d, v<sub_136>.2d
    ldp q<load_lo_139>, q<load_hi_140>, [x7, #960]
    mul v<mul_141>.4s, v<zip2_128>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<zip2_128>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<zip1_127>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<zip1_127>.4s, v<mul_141>.4s
    mul v<mul_145>.4s, v<zip2_138>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<zip2_138>.4s, v<load_hi_140>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<zip1_137>.4s, v<mul_145>.4s
    sub v<sub_148>.4s, v<zip1_137>.4s, v<mul_145>.4s
    ldp q<load_lo_149>, q<load_hi_150>, [x7, #896]
    mul v<mul_151>.4s, v<add_147>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_152>.4s, v<add_147>.4s, v<load_hi_150>.4s
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    add v<add_153>.4s, v<add_143>.4s, v<mul_151>.4s
    sub v<sub_154>.4s, v<add_143>.4s, v<mul_151>.4s
    ldp q<load_lo_155>, q<load_hi_156>, [x7, #928]
    mul v<mul_157>.4s, v<sub_148>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_148>.4s, v<load_hi_156>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    add v<add_159>.4s, v<sub_144>.4s, v<mul_157>.4s
    sub v<sub_160>.4s, v<sub_144>.4s, v<mul_157>.4s
    stp q<add_153>, q<add_159>, [x3, #896] // @slothy:writes=[ntt_work_896]
    stp q<sub_154>, q<sub_160>, [x3, #928] // @slothy:writes=[ntt_work_928]
    ldp q<load_lo_161>, q<load_hi_162>, [x3, #960] // @slothy:reads=[ntt_work_960]
    ldp q<load_lo_163>, q<load_hi_164>, [x3, #992] // @slothy:reads=[ntt_work_992]
    ldp q<load_lo_165>, q<load_hi_166>, [x8, #960]
    ldp q<load_lo_167>, q<load_hi_168>, [x8, #992]
    add v<add_169>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    sub v<sub_170>.4s, v<load_lo_161>.4s, v<load_lo_163>.4s
    mul v<mul_171>.4s, v<sub_170>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_170>.4s, v<load_hi_10>.4s
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    sub v<sub_174>.4s, v<load_hi_162>.4s, v<load_hi_164>.4s
    mul v<mul_175>.4s, v<sub_174>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_176>.4s, v<sub_174>.4s, v<load_hi_16>.4s
    mls v<mul_175>.4s, v<sqrdmulh_176>.4s, v28.4s
    add v<add_177>.4s, v<add_169>.4s, v<add_173>.4s
    sub v<sub_178>.4s, v<add_169>.4s, v<add_173>.4s
    mul v<mul_179>.4s, v<sub_178>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_180>.4s, v<sub_178>.4s, v<load_hi_22>.4s
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<mul_171>.4s, v<mul_175>.4s
    sub v<sub_182>.4s, v<mul_171>.4s, v<mul_175>.4s
    mul v<mul_183>.4s, v<sub_182>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<sub_182>.4s, v<load_hi_22>.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    zip1 v<zip1_185>.2d, v<add_177>.2d, v<mul_179>.2d
    zip2 v<zip2_186>.2d, v<add_177>.2d, v<mul_179>.2d
    add v<add_187>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    sub v<sub_188>.4s, v<zip1_185>.4s, v<zip2_186>.4s
    mul v<mul_189>.4s, v<sub_188>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<sub_188>.4s, v<load_hi_32>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    uzp1 v<uzp1_191>.4s, v<add_187>.4s, v<mul_189>.4s
    uzp2 v<uzp2_192>.4s, v<add_187>.4s, v<mul_189>.4s
    add v<add_193>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    sub v<sub_194>.4s, v<uzp1_191>.4s, v<uzp2_192>.4s
    zip1 v<zip1_195>.2d, v<add_181>.2d, v<mul_183>.2d
    zip2 v<zip2_196>.2d, v<add_181>.2d, v<mul_183>.2d
    add v<add_197>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    sub v<sub_198>.4s, v<zip1_195>.4s, v<zip2_196>.4s
    mul v<mul_199>.4s, v<sub_198>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_200>.4s, v<sub_198>.4s, v<load_hi_32>.4s
    mls v<mul_199>.4s, v<sqrdmulh_200>.4s, v28.4s
    uzp1 v<uzp1_201>.4s, v<add_197>.4s, v<mul_199>.4s
    uzp2 v<uzp2_202>.4s, v<add_197>.4s, v<mul_199>.4s
    add v<add_203>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    sub v<sub_204>.4s, v<uzp1_201>.4s, v<uzp2_202>.4s
    add v<add_205>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    sub v<sub_206>.4s, v<load_lo_165>.4s, v<load_lo_167>.4s
    mul v<mul_207>.4s, v<sub_206>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_208>.4s, v<sub_206>.4s, v<load_hi_10>.4s
    mls v<mul_207>.4s, v<sqrdmulh_208>.4s, v28.4s
    add v<add_209>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    sub v<sub_210>.4s, v<load_hi_166>.4s, v<load_hi_168>.4s
    mul v<mul_211>.4s, v<sub_210>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_212>.4s, v<sub_210>.4s, v<load_hi_16>.4s
    mls v<mul_211>.4s, v<sqrdmulh_212>.4s, v28.4s
    add v<add_213>.4s, v<add_205>.4s, v<add_209>.4s
    sub v<sub_214>.4s, v<add_205>.4s, v<add_209>.4s
    mul v<mul_215>.4s, v<sub_214>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_214>.4s, v<load_hi_22>.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    add v<add_217>.4s, v<mul_207>.4s, v<mul_211>.4s
    sub v<sub_218>.4s, v<mul_207>.4s, v<mul_211>.4s
    mul v<mul_219>.4s, v<sub_218>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_220>.4s, v<sub_218>.4s, v<load_hi_22>.4s
    mls v<mul_219>.4s, v<sqrdmulh_220>.4s, v28.4s
    zip1 v<zip1_221>.2d, v<add_213>.2d, v<mul_215>.2d
    zip2 v<zip2_222>.2d, v<add_213>.2d, v<mul_215>.2d
    add v<add_223>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    sub v<sub_224>.4s, v<zip1_221>.4s, v<zip2_222>.4s
    mul v<mul_225>.4s, v<sub_224>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_224>.4s, v<load_hi_32>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    uzp1 v<uzp1_227>.4s, v<add_223>.4s, v<mul_225>.4s
    uzp2 v<uzp2_228>.4s, v<add_223>.4s, v<mul_225>.4s
    add v<add_229>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    sub v<sub_230>.4s, v<uzp1_227>.4s, v<uzp2_228>.4s
    zip1 v<zip1_231>.2d, v<add_217>.2d, v<mul_219>.2d
    zip2 v<zip2_232>.2d, v<add_217>.2d, v<mul_219>.2d
    add v<add_233>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    sub v<sub_234>.4s, v<zip1_231>.4s, v<zip2_232>.4s
    mul v<mul_235>.4s, v<sub_234>.4s, v<load_lo_31>.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_234>.4s, v<load_hi_32>.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    uzp1 v<uzp1_237>.4s, v<add_233>.4s, v<mul_235>.4s
    uzp2 v<uzp2_238>.4s, v<add_233>.4s, v<mul_235>.4s
    add v<add_239>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    sub v<sub_240>.4s, v<uzp1_237>.4s, v<uzp2_238>.4s
    srshr v<center_quotient_241>.4s, v<add_229>.4s, #23
    mls v<add_229>.4s, v<center_quotient_241>.4s, v28.4s
    sqdmulh v<sqdmulh_242>.4s, v<add_193>.4s, v<add_229>.4s
    mul v<mul_243>.4s, v<add_229>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<add_193>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    srshr v<center_quotient_248>.4s, v<sub_230>.4s, #23
    mls v<sub_230>.4s, v<center_quotient_248>.4s, v28.4s
    sqdmulh v<sqdmulh_249>.4s, v<sub_194>.4s, v<sub_230>.4s
    mul v<mul_250>.4s, v<sub_230>.4s, v29.4s
    mul v<mul_251>.4s, v<mul_250>.4s, v<sub_194>.4s
    sqdmulh v<sqdmulh_252>.4s, v<mul_251>.4s, v28.4s
    sub v<sub_253>.4s, v<sqdmulh_249>.4s, v<sqdmulh_252>.4s
    sshr v<montgomery_product_254>.4s, v<sub_253>.4s, #1
    srshr v<center_quotient_255>.4s, v<add_239>.4s, #23
    mls v<add_239>.4s, v<center_quotient_255>.4s, v28.4s
    sqdmulh v<sqdmulh_256>.4s, v<add_203>.4s, v<add_239>.4s
    mul v<mul_257>.4s, v<add_239>.4s, v29.4s
    mul v<mul_258>.4s, v<mul_257>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_259>.4s, v<mul_258>.4s, v28.4s
    sub v<sub_260>.4s, v<sqdmulh_256>.4s, v<sqdmulh_259>.4s
    sshr v<montgomery_product_261>.4s, v<sub_260>.4s, #1
    srshr v<center_quotient_262>.4s, v<sub_240>.4s, #23
    mls v<sub_240>.4s, v<center_quotient_262>.4s, v28.4s
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_240>.4s
    mul v<mul_264>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    add v<add_269>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    sub v<sub_270>.4s, v<montgomery_product_247>.4s, v<montgomery_product_254>.4s
    zip1 v<zip1_271>.4s, v<add_269>.4s, v<sub_270>.4s
    zip2 v<zip2_272>.4s, v<add_269>.4s, v<sub_270>.4s
    mul v<mul_273>.4s, v<zip2_272>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<zip2_272>.4s, v<load_hi_118>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    add v<add_275>.4s, v<zip1_271>.4s, v<mul_273>.4s
    sub v<sub_276>.4s, v<zip1_271>.4s, v<mul_273>.4s
    zip1 v<zip1_277>.2d, v<add_275>.2d, v<sub_276>.2d
    zip2 v<zip2_278>.2d, v<add_275>.2d, v<sub_276>.2d
    add v<add_279>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    sub v<sub_280>.4s, v<montgomery_product_261>.4s, v<montgomery_product_268>.4s
    zip1 v<zip1_281>.4s, v<add_279>.4s, v<sub_280>.4s
    zip2 v<zip2_282>.4s, v<add_279>.4s, v<sub_280>.4s
    mul v<mul_283>.4s, v<zip2_282>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_284>.4s, v<zip2_282>.4s, v<load_hi_118>.4s
    mls v<mul_283>.4s, v<sqrdmulh_284>.4s, v28.4s
    add v<add_285>.4s, v<zip1_281>.4s, v<mul_283>.4s
    sub v<sub_286>.4s, v<zip1_281>.4s, v<mul_283>.4s
    zip1 v<zip1_287>.2d, v<add_285>.2d, v<sub_286>.2d
    zip2 v<zip2_288>.2d, v<add_285>.2d, v<sub_286>.2d
    mul v<mul_289>.4s, v<zip2_278>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<zip2_278>.4s, v<load_hi_140>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    add v<add_291>.4s, v<zip1_277>.4s, v<mul_289>.4s
    sub v<sub_292>.4s, v<zip1_277>.4s, v<mul_289>.4s
    mul v<mul_293>.4s, v<zip2_288>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_294>.4s, v<zip2_288>.4s, v<load_hi_140>.4s
    mls v<mul_293>.4s, v<sqrdmulh_294>.4s, v28.4s
    add v<add_295>.4s, v<zip1_287>.4s, v<mul_293>.4s
    sub v<sub_296>.4s, v<zip1_287>.4s, v<mul_293>.4s
    mul v<mul_297>.4s, v<add_295>.4s, v<load_lo_149>.4s
    sqrdmulh v<sqrdmulh_298>.4s, v<add_295>.4s, v<load_hi_150>.4s
    mls v<mul_297>.4s, v<sqrdmulh_298>.4s, v28.4s
    add v<add_299>.4s, v<add_291>.4s, v<mul_297>.4s
    sub v<sub_300>.4s, v<add_291>.4s, v<mul_297>.4s
    mul v<mul_301>.4s, v<sub_296>.4s, v<load_lo_155>.4s
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_296>.4s, v<load_hi_156>.4s
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    add v<add_303>.4s, v<sub_292>.4s, v<mul_301>.4s
    sub v<sub_304>.4s, v<sub_292>.4s, v<mul_301>.4s
    stp q<add_299>, q<add_303>, [x3, #960] // @slothy:writes=[ntt_work_960]
    stp q<sub_300>, q<sub_304>, [x3, #992] // @slothy:writes=[ntt_work_992]
slothy_zone15_end:

    // Inverse high layers and coefficient recovery, column 0.
slothy_zone16_begin:
    ldr q<inverse_input_1>, [x3, #0]
    ldr q<inverse_input_2>, [x3, #64]
    ldr q<inverse_input_3>, [x3, #128]
    ldr q<inverse_input_4>, [x3, #192]
    ldr q<inverse_input_5>, [x3, #256]
    ldr q<inverse_input_6>, [x3, #320]
    ldr q<inverse_input_7>, [x3, #384]
    ldr q<inverse_input_8>, [x3, #448]
    ldr q<inverse_input_9>, [x3, #512]
    ldr q<inverse_input_10>, [x3, #576]
    ldr q<inverse_input_11>, [x3, #640]
    ldr q<inverse_input_12>, [x3, #704]
    ldr q<inverse_input_13>, [x3, #768]
    ldr q<inverse_input_14>, [x3, #832]
    ldr q<inverse_input_15>, [x3, #896]
    ldr q<inverse_input_16>, [x3, #960]
    ldp q<load_lo_17>, q<load_hi_18>, [x7, #768]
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
    ldp q<load_lo_51>, q<load_hi_52>, [x7, #512]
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
    ldp q<load_lo_69>, q<load_hi_70>, [x7, #640]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x7, #0]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x7, #128]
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
    ldp q<load_lo_107>, q<load_hi_108>, [x7, #256]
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
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #384]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #128]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #256]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #384]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #512]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #640]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #768]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #896]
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
    str q<add_184>, [x8, #64]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #128]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #192]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #256]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #320]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #384]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #448]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #512]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #576]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #640]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #704]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #768]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #832]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #896]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #960]
slothy_zone16_end:

    // Inverse high layers and coefficient recovery, column 4.
slothy_zone17_begin:
    ldr q<inverse_input_1>, [x3, #16]
    ldr q<inverse_input_2>, [x3, #80]
    ldr q<inverse_input_3>, [x3, #144]
    ldr q<inverse_input_4>, [x3, #208]
    ldr q<inverse_input_5>, [x3, #272]
    ldr q<inverse_input_6>, [x3, #336]
    ldr q<inverse_input_7>, [x3, #400]
    ldr q<inverse_input_8>, [x3, #464]
    ldr q<inverse_input_9>, [x3, #528]
    ldr q<inverse_input_10>, [x3, #592]
    ldr q<inverse_input_11>, [x3, #656]
    ldr q<inverse_input_12>, [x3, #720]
    ldr q<inverse_input_13>, [x3, #784]
    ldr q<inverse_input_14>, [x3, #848]
    ldr q<inverse_input_15>, [x3, #912]
    ldr q<inverse_input_16>, [x3, #976]
    ldp q<load_lo_17>, q<load_hi_18>, [x7, #800]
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
    ldp q<load_lo_51>, q<load_hi_52>, [x7, #544]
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
    ldp q<load_lo_69>, q<load_hi_70>, [x7, #672]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x7, #32]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x7, #160]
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
    ldp q<load_lo_107>, q<load_hi_108>, [x7, #288]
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
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #416]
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
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #160]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #288]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #416]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #544]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #672]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #800]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #928]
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
    str q<add_184>, [x8, #80]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #144]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #208]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #272]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #336]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #400]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #464]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #528]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #592]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #656]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #720]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #784]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #848]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #912]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #976]
slothy_zone17_end:

    // Inverse high layers and coefficient recovery, column 8.
slothy_zone18_begin:
    ldr q<inverse_input_1>, [x3, #32]
    ldr q<inverse_input_2>, [x3, #96]
    ldr q<inverse_input_3>, [x3, #160]
    ldr q<inverse_input_4>, [x3, #224]
    ldr q<inverse_input_5>, [x3, #288]
    ldr q<inverse_input_6>, [x3, #352]
    ldr q<inverse_input_7>, [x3, #416]
    ldr q<inverse_input_8>, [x3, #480]
    ldr q<inverse_input_9>, [x3, #544]
    ldr q<inverse_input_10>, [x3, #608]
    ldr q<inverse_input_11>, [x3, #672]
    ldr q<inverse_input_12>, [x3, #736]
    ldr q<inverse_input_13>, [x3, #800]
    ldr q<inverse_input_14>, [x3, #864]
    ldr q<inverse_input_15>, [x3, #928]
    ldr q<inverse_input_16>, [x3, #992]
    ldp q<load_lo_17>, q<load_hi_18>, [x7, #832]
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
    ldp q<load_lo_51>, q<load_hi_52>, [x7, #576]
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
    ldp q<load_lo_69>, q<load_hi_70>, [x7, #704]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x7, #64]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x7, #192]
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
    ldp q<load_lo_107>, q<load_hi_108>, [x7, #320]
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
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #448]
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
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #64]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #192]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #320]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #448]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #576]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #704]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #832]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #960]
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
    str q<add_179>, [x8, #32]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x8, #96]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #160]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #224]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #288]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #352]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #416]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #480]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #544]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #608]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #672]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #736]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #800]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #864]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #928]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #992]
slothy_zone18_end:

    // Inverse high layers and coefficient recovery, column 12.
slothy_zone19_begin:
    ldr q<inverse_input_1>, [x3, #48]
    ldr q<inverse_input_2>, [x3, #112]
    ldr q<inverse_input_3>, [x3, #176]
    ldr q<inverse_input_4>, [x3, #240]
    ldr q<inverse_input_5>, [x3, #304]
    ldr q<inverse_input_6>, [x3, #368]
    ldr q<inverse_input_7>, [x3, #432]
    ldr q<inverse_input_8>, [x3, #496]
    ldr q<inverse_input_9>, [x3, #560]
    ldr q<inverse_input_10>, [x3, #624]
    ldr q<inverse_input_11>, [x3, #688]
    ldr q<inverse_input_12>, [x3, #752]
    ldr q<inverse_input_13>, [x3, #816]
    ldr q<inverse_input_14>, [x3, #880]
    ldr q<inverse_input_15>, [x3, #944]
    ldr q<inverse_input_16>, [x3, #1008]
    ldp q<load_lo_17>, q<load_hi_18>, [x7, #864]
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
    ldp q<load_lo_51>, q<load_hi_52>, [x7, #608]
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
    ldp q<load_lo_69>, q<load_hi_70>, [x7, #736]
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
    ldp q<load_lo_87>, q<load_hi_88>, [x7, #96]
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
    ldp q<load_lo_97>, q<load_hi_98>, [x7, #224]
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
    ldp q<load_lo_107>, q<load_hi_108>, [x7, #352]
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
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #480]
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
    ldp q<load_lo_127>, q<load_hi_128>, [x6, #96]
    mul v<mul_129>.4s, v<add_95>.4s, v<load_lo_127>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<add_95>.4s, v<load_hi_128>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<add_91>.4s, v<mul_129>.4s
    sub v<sub_132>.4s, v<add_91>.4s, v<mul_129>.4s
    ldp q<load_lo_133>, q<load_hi_134>, [x6, #224]
    mul v<mul_135>.4s, v<add_105>.4s, v<load_lo_133>.4s
    sqrdmulh v<sqrdmulh_136>.4s, v<add_105>.4s, v<load_hi_134>.4s
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<add_101>.4s, v<mul_135>.4s
    sub v<sub_138>.4s, v<add_101>.4s, v<mul_135>.4s
    ldp q<load_lo_139>, q<load_hi_140>, [x6, #352]
    mul v<mul_141>.4s, v<add_115>.4s, v<load_lo_139>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<add_115>.4s, v<load_hi_140>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_111>.4s, v<mul_141>.4s
    sub v<sub_144>.4s, v<add_111>.4s, v<mul_141>.4s
    ldp q<load_lo_145>, q<load_hi_146>, [x6, #480]
    mul v<mul_147>.4s, v<add_125>.4s, v<load_lo_145>.4s
    sqrdmulh v<sqrdmulh_148>.4s, v<add_125>.4s, v<load_hi_146>.4s
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<add_121>.4s, v<mul_147>.4s
    sub v<sub_150>.4s, v<add_121>.4s, v<mul_147>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #608]
    mul v<mul_153>.4s, v<sub_96>.4s, v<load_lo_151>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_96>.4s, v<load_hi_152>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<sub_92>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<sub_92>.4s, v<mul_153>.4s
    ldp q<load_lo_157>, q<load_hi_158>, [x6, #736]
    mul v<mul_159>.4s, v<sub_106>.4s, v<load_lo_157>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_106>.4s, v<load_hi_158>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    add v<add_161>.4s, v<sub_102>.4s, v<mul_159>.4s
    sub v<sub_162>.4s, v<sub_102>.4s, v<mul_159>.4s
    ldp q<load_lo_163>, q<load_hi_164>, [x6, #864]
    mul v<mul_165>.4s, v<sub_116>.4s, v<load_lo_163>.4s
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_116>.4s, v<load_hi_164>.4s
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<sub_112>.4s, v<mul_165>.4s
    sub v<sub_168>.4s, v<sub_112>.4s, v<mul_165>.4s
    ldp q<load_lo_169>, q<load_hi_170>, [x6, #992]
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
    str q<add_179>, [x8, #48]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x8, #112]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x8, #176]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x8, #240]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x8, #304]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x8, #368]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x8, #432]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x8, #496]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x8, #560]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x8, #624]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x8, #688]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x8, #752]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x8, #816]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x8, #880]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x8, #944]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x8, #1008]
slothy_zone19_end:

    // Normalize four coefficients per carry step and write the full result.
slothy_zone20_begin:
    ldr q<byte_weights_1>, [x5, #1088]
    mov x<carry_2>, #0
    ldp q<load_lo_3>, q<load_hi_4>, [x8, #0]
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
    ldp q<load_lo_10>, q<load_hi_11>, [x8, #32]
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
    ldp q<load_lo_17>, q<load_hi_18>, [x8, #64]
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
    ldp q<load_lo_24>, q<load_hi_25>, [x8, #96]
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
    ldp q<load_lo_31>, q<load_hi_32>, [x8, #128]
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
    ldp q<load_lo_38>, q<load_hi_39>, [x8, #160]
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
    ldp q<load_lo_45>, q<load_hi_46>, [x8, #192]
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
    ldp q<load_lo_52>, q<load_hi_53>, [x8, #224]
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
    ldp q<load_lo_59>, q<load_hi_60>, [x8, #256]
    umull v<weighted_bytes_61>.2d, v<load_lo_59>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_61>.2d, v<load_lo_59>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_62>.2d, v<load_hi_60>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_62>.2d, v<load_hi_60>.4s, v<byte_weights_1>.4s
    addp v<addp_63>.2d, v<weighted_bytes_61>.2d, v<weighted_bytes_62>.2d
    umov x<low_group_64>, v<addp_63>.d[0]
    umov x<high_group_65>, v<addp_63>.d[1]
    add x<low_group_64>, x<low_group_64>, x<carry_2>
    add x<high_group_65>, x<high_group_65>, x<low_group_64>, lsr #32
    lsr x<carry_2>, x<high_group_65>, #32
    and x<low_group_64>, x<low_group_64>, #0xffffffff
    orr x<low_group_64>, x<low_group_64>, x<high_group_65>, lsl #32
    str x<low_group_64>, [x0, #64]
    ldp q<load_lo_66>, q<load_hi_67>, [x8, #288]
    umull v<weighted_bytes_68>.2d, v<load_lo_66>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_68>.2d, v<load_lo_66>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_69>.2d, v<load_hi_67>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_69>.2d, v<load_hi_67>.4s, v<byte_weights_1>.4s
    addp v<addp_70>.2d, v<weighted_bytes_68>.2d, v<weighted_bytes_69>.2d
    umov x<low_group_71>, v<addp_70>.d[0]
    umov x<high_group_72>, v<addp_70>.d[1]
    add x<low_group_71>, x<low_group_71>, x<carry_2>
    add x<high_group_72>, x<high_group_72>, x<low_group_71>, lsr #32
    lsr x<carry_2>, x<high_group_72>, #32
    and x<low_group_71>, x<low_group_71>, #0xffffffff
    orr x<low_group_71>, x<low_group_71>, x<high_group_72>, lsl #32
    str x<low_group_71>, [x0, #72]
    ldp q<load_lo_73>, q<load_hi_74>, [x8, #320]
    umull v<weighted_bytes_75>.2d, v<load_lo_73>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_75>.2d, v<load_lo_73>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_76>.2d, v<load_hi_74>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_76>.2d, v<load_hi_74>.4s, v<byte_weights_1>.4s
    addp v<addp_77>.2d, v<weighted_bytes_75>.2d, v<weighted_bytes_76>.2d
    umov x<low_group_78>, v<addp_77>.d[0]
    umov x<high_group_79>, v<addp_77>.d[1]
    add x<low_group_78>, x<low_group_78>, x<carry_2>
    add x<high_group_79>, x<high_group_79>, x<low_group_78>, lsr #32
    lsr x<carry_2>, x<high_group_79>, #32
    and x<low_group_78>, x<low_group_78>, #0xffffffff
    orr x<low_group_78>, x<low_group_78>, x<high_group_79>, lsl #32
    str x<low_group_78>, [x0, #80]
    ldp q<load_lo_80>, q<load_hi_81>, [x8, #352]
    umull v<weighted_bytes_82>.2d, v<load_lo_80>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_82>.2d, v<load_lo_80>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_83>.2d, v<load_hi_81>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_83>.2d, v<load_hi_81>.4s, v<byte_weights_1>.4s
    addp v<addp_84>.2d, v<weighted_bytes_82>.2d, v<weighted_bytes_83>.2d
    umov x<low_group_85>, v<addp_84>.d[0]
    umov x<high_group_86>, v<addp_84>.d[1]
    add x<low_group_85>, x<low_group_85>, x<carry_2>
    add x<high_group_86>, x<high_group_86>, x<low_group_85>, lsr #32
    lsr x<carry_2>, x<high_group_86>, #32
    and x<low_group_85>, x<low_group_85>, #0xffffffff
    orr x<low_group_85>, x<low_group_85>, x<high_group_86>, lsl #32
    str x<low_group_85>, [x0, #88]
    ldp q<load_lo_87>, q<load_hi_88>, [x8, #384]
    umull v<weighted_bytes_89>.2d, v<load_lo_87>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_89>.2d, v<load_lo_87>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_90>.2d, v<load_hi_88>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_90>.2d, v<load_hi_88>.4s, v<byte_weights_1>.4s
    addp v<addp_91>.2d, v<weighted_bytes_89>.2d, v<weighted_bytes_90>.2d
    umov x<low_group_92>, v<addp_91>.d[0]
    umov x<high_group_93>, v<addp_91>.d[1]
    add x<low_group_92>, x<low_group_92>, x<carry_2>
    add x<high_group_93>, x<high_group_93>, x<low_group_92>, lsr #32
    lsr x<carry_2>, x<high_group_93>, #32
    and x<low_group_92>, x<low_group_92>, #0xffffffff
    orr x<low_group_92>, x<low_group_92>, x<high_group_93>, lsl #32
    str x<low_group_92>, [x0, #96]
    ldp q<load_lo_94>, q<load_hi_95>, [x8, #416]
    umull v<weighted_bytes_96>.2d, v<load_lo_94>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_96>.2d, v<load_lo_94>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_97>.2d, v<load_hi_95>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_97>.2d, v<load_hi_95>.4s, v<byte_weights_1>.4s
    addp v<addp_98>.2d, v<weighted_bytes_96>.2d, v<weighted_bytes_97>.2d
    umov x<low_group_99>, v<addp_98>.d[0]
    umov x<high_group_100>, v<addp_98>.d[1]
    add x<low_group_99>, x<low_group_99>, x<carry_2>
    add x<high_group_100>, x<high_group_100>, x<low_group_99>, lsr #32
    lsr x<carry_2>, x<high_group_100>, #32
    and x<low_group_99>, x<low_group_99>, #0xffffffff
    orr x<low_group_99>, x<low_group_99>, x<high_group_100>, lsl #32
    str x<low_group_99>, [x0, #104]
    ldp q<load_lo_101>, q<load_hi_102>, [x8, #448]
    umull v<weighted_bytes_103>.2d, v<load_lo_101>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_103>.2d, v<load_lo_101>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_104>.2d, v<load_hi_102>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_104>.2d, v<load_hi_102>.4s, v<byte_weights_1>.4s
    addp v<addp_105>.2d, v<weighted_bytes_103>.2d, v<weighted_bytes_104>.2d
    umov x<low_group_106>, v<addp_105>.d[0]
    umov x<high_group_107>, v<addp_105>.d[1]
    add x<low_group_106>, x<low_group_106>, x<carry_2>
    add x<high_group_107>, x<high_group_107>, x<low_group_106>, lsr #32
    lsr x<carry_2>, x<high_group_107>, #32
    and x<low_group_106>, x<low_group_106>, #0xffffffff
    orr x<low_group_106>, x<low_group_106>, x<high_group_107>, lsl #32
    str x<low_group_106>, [x0, #112]
    ldp q<load_lo_108>, q<load_hi_109>, [x8, #480]
    umull v<weighted_bytes_110>.2d, v<load_lo_108>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_110>.2d, v<load_lo_108>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_111>.2d, v<load_hi_109>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_111>.2d, v<load_hi_109>.4s, v<byte_weights_1>.4s
    addp v<addp_112>.2d, v<weighted_bytes_110>.2d, v<weighted_bytes_111>.2d
    umov x<low_group_113>, v<addp_112>.d[0]
    umov x<high_group_114>, v<addp_112>.d[1]
    add x<low_group_113>, x<low_group_113>, x<carry_2>
    add x<high_group_114>, x<high_group_114>, x<low_group_113>, lsr #32
    lsr x<carry_2>, x<high_group_114>, #32
    and x<low_group_113>, x<low_group_113>, #0xffffffff
    orr x<low_group_113>, x<low_group_113>, x<high_group_114>, lsl #32
    str x<low_group_113>, [x0, #120]
    ldp q<load_lo_115>, q<load_hi_116>, [x8, #512]
    umull v<weighted_bytes_117>.2d, v<load_lo_115>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_117>.2d, v<load_lo_115>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_118>.2d, v<load_hi_116>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_118>.2d, v<load_hi_116>.4s, v<byte_weights_1>.4s
    addp v<addp_119>.2d, v<weighted_bytes_117>.2d, v<weighted_bytes_118>.2d
    umov x<low_group_120>, v<addp_119>.d[0]
    umov x<high_group_121>, v<addp_119>.d[1]
    add x<low_group_120>, x<low_group_120>, x<carry_2>
    add x<high_group_121>, x<high_group_121>, x<low_group_120>, lsr #32
    lsr x<carry_2>, x<high_group_121>, #32
    and x<low_group_120>, x<low_group_120>, #0xffffffff
    orr x<low_group_120>, x<low_group_120>, x<high_group_121>, lsl #32
    str x<low_group_120>, [x0, #128]
    ldp q<load_lo_122>, q<load_hi_123>, [x8, #544]
    umull v<weighted_bytes_124>.2d, v<load_lo_122>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_124>.2d, v<load_lo_122>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_125>.2d, v<load_hi_123>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_125>.2d, v<load_hi_123>.4s, v<byte_weights_1>.4s
    addp v<addp_126>.2d, v<weighted_bytes_124>.2d, v<weighted_bytes_125>.2d
    umov x<low_group_127>, v<addp_126>.d[0]
    umov x<high_group_128>, v<addp_126>.d[1]
    add x<low_group_127>, x<low_group_127>, x<carry_2>
    add x<high_group_128>, x<high_group_128>, x<low_group_127>, lsr #32
    lsr x<carry_2>, x<high_group_128>, #32
    and x<low_group_127>, x<low_group_127>, #0xffffffff
    orr x<low_group_127>, x<low_group_127>, x<high_group_128>, lsl #32
    str x<low_group_127>, [x0, #136]
    ldp q<load_lo_129>, q<load_hi_130>, [x8, #576]
    umull v<weighted_bytes_131>.2d, v<load_lo_129>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_131>.2d, v<load_lo_129>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_132>.2d, v<load_hi_130>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_132>.2d, v<load_hi_130>.4s, v<byte_weights_1>.4s
    addp v<addp_133>.2d, v<weighted_bytes_131>.2d, v<weighted_bytes_132>.2d
    umov x<low_group_134>, v<addp_133>.d[0]
    umov x<high_group_135>, v<addp_133>.d[1]
    add x<low_group_134>, x<low_group_134>, x<carry_2>
    add x<high_group_135>, x<high_group_135>, x<low_group_134>, lsr #32
    lsr x<carry_2>, x<high_group_135>, #32
    and x<low_group_134>, x<low_group_134>, #0xffffffff
    orr x<low_group_134>, x<low_group_134>, x<high_group_135>, lsl #32
    str x<low_group_134>, [x0, #144]
    ldp q<load_lo_136>, q<load_hi_137>, [x8, #608]
    umull v<weighted_bytes_138>.2d, v<load_lo_136>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_138>.2d, v<load_lo_136>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_139>.2d, v<load_hi_137>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_139>.2d, v<load_hi_137>.4s, v<byte_weights_1>.4s
    addp v<addp_140>.2d, v<weighted_bytes_138>.2d, v<weighted_bytes_139>.2d
    umov x<low_group_141>, v<addp_140>.d[0]
    umov x<high_group_142>, v<addp_140>.d[1]
    add x<low_group_141>, x<low_group_141>, x<carry_2>
    add x<high_group_142>, x<high_group_142>, x<low_group_141>, lsr #32
    lsr x<carry_2>, x<high_group_142>, #32
    and x<low_group_141>, x<low_group_141>, #0xffffffff
    orr x<low_group_141>, x<low_group_141>, x<high_group_142>, lsl #32
    str x<low_group_141>, [x0, #152]
    ldp q<load_lo_143>, q<load_hi_144>, [x8, #640]
    umull v<weighted_bytes_145>.2d, v<load_lo_143>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_145>.2d, v<load_lo_143>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_146>.2d, v<load_hi_144>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_146>.2d, v<load_hi_144>.4s, v<byte_weights_1>.4s
    addp v<addp_147>.2d, v<weighted_bytes_145>.2d, v<weighted_bytes_146>.2d
    umov x<low_group_148>, v<addp_147>.d[0]
    umov x<high_group_149>, v<addp_147>.d[1]
    add x<low_group_148>, x<low_group_148>, x<carry_2>
    add x<high_group_149>, x<high_group_149>, x<low_group_148>, lsr #32
    lsr x<carry_2>, x<high_group_149>, #32
    and x<low_group_148>, x<low_group_148>, #0xffffffff
    orr x<low_group_148>, x<low_group_148>, x<high_group_149>, lsl #32
    str x<low_group_148>, [x0, #160]
    ldp q<load_lo_150>, q<load_hi_151>, [x8, #672]
    umull v<weighted_bytes_152>.2d, v<load_lo_150>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_152>.2d, v<load_lo_150>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_153>.2d, v<load_hi_151>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_153>.2d, v<load_hi_151>.4s, v<byte_weights_1>.4s
    addp v<addp_154>.2d, v<weighted_bytes_152>.2d, v<weighted_bytes_153>.2d
    umov x<low_group_155>, v<addp_154>.d[0]
    umov x<high_group_156>, v<addp_154>.d[1]
    add x<low_group_155>, x<low_group_155>, x<carry_2>
    add x<high_group_156>, x<high_group_156>, x<low_group_155>, lsr #32
    lsr x<carry_2>, x<high_group_156>, #32
    and x<low_group_155>, x<low_group_155>, #0xffffffff
    orr x<low_group_155>, x<low_group_155>, x<high_group_156>, lsl #32
    str x<low_group_155>, [x0, #168]
    ldp q<load_lo_157>, q<load_hi_158>, [x8, #704]
    umull v<weighted_bytes_159>.2d, v<load_lo_157>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_159>.2d, v<load_lo_157>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_160>.2d, v<load_hi_158>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_160>.2d, v<load_hi_158>.4s, v<byte_weights_1>.4s
    addp v<addp_161>.2d, v<weighted_bytes_159>.2d, v<weighted_bytes_160>.2d
    umov x<low_group_162>, v<addp_161>.d[0]
    umov x<high_group_163>, v<addp_161>.d[1]
    add x<low_group_162>, x<low_group_162>, x<carry_2>
    add x<high_group_163>, x<high_group_163>, x<low_group_162>, lsr #32
    lsr x<carry_2>, x<high_group_163>, #32
    and x<low_group_162>, x<low_group_162>, #0xffffffff
    orr x<low_group_162>, x<low_group_162>, x<high_group_163>, lsl #32
    str x<low_group_162>, [x0, #176]
    ldp q<load_lo_164>, q<load_hi_165>, [x8, #736]
    umull v<weighted_bytes_166>.2d, v<load_lo_164>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_166>.2d, v<load_lo_164>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_167>.2d, v<load_hi_165>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_167>.2d, v<load_hi_165>.4s, v<byte_weights_1>.4s
    addp v<addp_168>.2d, v<weighted_bytes_166>.2d, v<weighted_bytes_167>.2d
    umov x<low_group_169>, v<addp_168>.d[0]
    umov x<high_group_170>, v<addp_168>.d[1]
    add x<low_group_169>, x<low_group_169>, x<carry_2>
    add x<high_group_170>, x<high_group_170>, x<low_group_169>, lsr #32
    lsr x<carry_2>, x<high_group_170>, #32
    and x<low_group_169>, x<low_group_169>, #0xffffffff
    orr x<low_group_169>, x<low_group_169>, x<high_group_170>, lsl #32
    str x<low_group_169>, [x0, #184]
    ldp q<load_lo_171>, q<load_hi_172>, [x8, #768]
    umull v<weighted_bytes_173>.2d, v<load_lo_171>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_173>.2d, v<load_lo_171>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_174>.2d, v<load_hi_172>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_174>.2d, v<load_hi_172>.4s, v<byte_weights_1>.4s
    addp v<addp_175>.2d, v<weighted_bytes_173>.2d, v<weighted_bytes_174>.2d
    umov x<low_group_176>, v<addp_175>.d[0]
    umov x<high_group_177>, v<addp_175>.d[1]
    add x<low_group_176>, x<low_group_176>, x<carry_2>
    add x<high_group_177>, x<high_group_177>, x<low_group_176>, lsr #32
    lsr x<carry_2>, x<high_group_177>, #32
    and x<low_group_176>, x<low_group_176>, #0xffffffff
    orr x<low_group_176>, x<low_group_176>, x<high_group_177>, lsl #32
    str x<low_group_176>, [x0, #192]
    ldp q<load_lo_178>, q<load_hi_179>, [x8, #800]
    umull v<weighted_bytes_180>.2d, v<load_lo_178>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_180>.2d, v<load_lo_178>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_181>.2d, v<load_hi_179>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_181>.2d, v<load_hi_179>.4s, v<byte_weights_1>.4s
    addp v<addp_182>.2d, v<weighted_bytes_180>.2d, v<weighted_bytes_181>.2d
    umov x<low_group_183>, v<addp_182>.d[0]
    umov x<high_group_184>, v<addp_182>.d[1]
    add x<low_group_183>, x<low_group_183>, x<carry_2>
    add x<high_group_184>, x<high_group_184>, x<low_group_183>, lsr #32
    lsr x<carry_2>, x<high_group_184>, #32
    and x<low_group_183>, x<low_group_183>, #0xffffffff
    orr x<low_group_183>, x<low_group_183>, x<high_group_184>, lsl #32
    str x<low_group_183>, [x0, #200]
    ldp q<load_lo_185>, q<load_hi_186>, [x8, #832]
    umull v<weighted_bytes_187>.2d, v<load_lo_185>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_187>.2d, v<load_lo_185>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_188>.2d, v<load_hi_186>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_188>.2d, v<load_hi_186>.4s, v<byte_weights_1>.4s
    addp v<addp_189>.2d, v<weighted_bytes_187>.2d, v<weighted_bytes_188>.2d
    umov x<low_group_190>, v<addp_189>.d[0]
    umov x<high_group_191>, v<addp_189>.d[1]
    add x<low_group_190>, x<low_group_190>, x<carry_2>
    add x<high_group_191>, x<high_group_191>, x<low_group_190>, lsr #32
    lsr x<carry_2>, x<high_group_191>, #32
    and x<low_group_190>, x<low_group_190>, #0xffffffff
    orr x<low_group_190>, x<low_group_190>, x<high_group_191>, lsl #32
    str x<low_group_190>, [x0, #208]
    ldp q<load_lo_192>, q<load_hi_193>, [x8, #864]
    umull v<weighted_bytes_194>.2d, v<load_lo_192>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_194>.2d, v<load_lo_192>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_195>.2d, v<load_hi_193>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_195>.2d, v<load_hi_193>.4s, v<byte_weights_1>.4s
    addp v<addp_196>.2d, v<weighted_bytes_194>.2d, v<weighted_bytes_195>.2d
    umov x<low_group_197>, v<addp_196>.d[0]
    umov x<high_group_198>, v<addp_196>.d[1]
    add x<low_group_197>, x<low_group_197>, x<carry_2>
    add x<high_group_198>, x<high_group_198>, x<low_group_197>, lsr #32
    lsr x<carry_2>, x<high_group_198>, #32
    and x<low_group_197>, x<low_group_197>, #0xffffffff
    orr x<low_group_197>, x<low_group_197>, x<high_group_198>, lsl #32
    str x<low_group_197>, [x0, #216]
    ldp q<load_lo_199>, q<load_hi_200>, [x8, #896]
    umull v<weighted_bytes_201>.2d, v<load_lo_199>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_201>.2d, v<load_lo_199>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_202>.2d, v<load_hi_200>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_202>.2d, v<load_hi_200>.4s, v<byte_weights_1>.4s
    addp v<addp_203>.2d, v<weighted_bytes_201>.2d, v<weighted_bytes_202>.2d
    umov x<low_group_204>, v<addp_203>.d[0]
    umov x<high_group_205>, v<addp_203>.d[1]
    add x<low_group_204>, x<low_group_204>, x<carry_2>
    add x<high_group_205>, x<high_group_205>, x<low_group_204>, lsr #32
    lsr x<carry_2>, x<high_group_205>, #32
    and x<low_group_204>, x<low_group_204>, #0xffffffff
    orr x<low_group_204>, x<low_group_204>, x<high_group_205>, lsl #32
    str x<low_group_204>, [x0, #224]
    ldp q<load_lo_206>, q<load_hi_207>, [x8, #928]
    umull v<weighted_bytes_208>.2d, v<load_lo_206>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_208>.2d, v<load_lo_206>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_209>.2d, v<load_hi_207>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_209>.2d, v<load_hi_207>.4s, v<byte_weights_1>.4s
    addp v<addp_210>.2d, v<weighted_bytes_208>.2d, v<weighted_bytes_209>.2d
    umov x<low_group_211>, v<addp_210>.d[0]
    umov x<high_group_212>, v<addp_210>.d[1]
    add x<low_group_211>, x<low_group_211>, x<carry_2>
    add x<high_group_212>, x<high_group_212>, x<low_group_211>, lsr #32
    lsr x<carry_2>, x<high_group_212>, #32
    and x<low_group_211>, x<low_group_211>, #0xffffffff
    orr x<low_group_211>, x<low_group_211>, x<high_group_212>, lsl #32
    str x<low_group_211>, [x0, #232]
    ldp q<load_lo_213>, q<load_hi_214>, [x8, #960]
    umull v<weighted_bytes_215>.2d, v<load_lo_213>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_215>.2d, v<load_lo_213>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_216>.2d, v<load_hi_214>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_216>.2d, v<load_hi_214>.4s, v<byte_weights_1>.4s
    addp v<addp_217>.2d, v<weighted_bytes_215>.2d, v<weighted_bytes_216>.2d
    umov x<low_group_218>, v<addp_217>.d[0]
    umov x<high_group_219>, v<addp_217>.d[1]
    add x<low_group_218>, x<low_group_218>, x<carry_2>
    add x<high_group_219>, x<high_group_219>, x<low_group_218>, lsr #32
    lsr x<carry_2>, x<high_group_219>, #32
    and x<low_group_218>, x<low_group_218>, #0xffffffff
    orr x<low_group_218>, x<low_group_218>, x<high_group_219>, lsl #32
    str x<low_group_218>, [x0, #240]
    ldp q<load_lo_220>, q<load_hi_221>, [x8, #992]
    umull v<weighted_bytes_222>.2d, v<load_lo_220>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_222>.2d, v<load_lo_220>.4s, v<byte_weights_1>.4s
    umull v<weighted_bytes_223>.2d, v<load_hi_221>.2s, v<byte_weights_1>.2s
    umlal2 v<weighted_bytes_223>.2d, v<load_hi_221>.4s, v<byte_weights_1>.4s
    addp v<addp_224>.2d, v<weighted_bytes_222>.2d, v<weighted_bytes_223>.2d
    umov x<low_group_225>, v<addp_224>.d[0]
    umov x<high_group_226>, v<addp_224>.d[1]
    add x<low_group_225>, x<low_group_225>, x<carry_2>
    add x<high_group_226>, x<high_group_226>, x<low_group_225>, lsr #32
    lsr x<carry_2>, x<high_group_226>, #32
    and x<low_group_225>, x<low_group_225>, #0xffffffff
    orr x<low_group_225>, x<low_group_225>, x<high_group_226>, lsl #32
    str x<low_group_225>, [x0, #248]
slothy_zone20_end:
    add sp, sp, #2048
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul1024, .-mul1024

.section .rodata
.p2align 4
.Lmul1024_ntt_forward256:
    .word 1, 3073009, 3602218, -2579253
    .word 256, 787459213, 923069133, -660934133
    .word -3370349, 1528066, 3415069, 1356448
    .word -863652652, 391567239, 875112161, 347590090
    .word -601683, 2508980, 394148, -1317678
    .word -154181397, 642926661, 101000509, -337655269
    .word -3227876, -4166425, -2897314, 348812
    .word -827143915, -1067647297, -742437332, 89383150
    .word -3201494, 4183372, -3110818, 3482206
    .word -820383522, 1071989969, -797147778, 892316032
    .word -3524442, -565603, 3756790, -3467665
    .word -903139016, -144935890, 962678241, -888589898
    .word 3764867, 2811291, 2071829, 3901472
    .word 964747974, 720393920, 530906624, 999753034
    .word -642628, 1736313, 2917338, -3818627
    .word -164673562, 444930577, 747568486, -978523985
    .word 3765607, -2635473, 2740543, -2391089
    .word 964937599, -675340520, 702264730, -612717067
    .word 2663378, 1148858, -817536, 2683270
    .word 682491182, 294395108, -209493775, 687588511
    .word 2682288, 1937570, 1095468, 3035980
    .word 687336873, 496502727, 280713909, 777970524
    .word 2453983, 1987814, 556856, 1011223
    .word 628833668, 509377762, 142694469, 259126110
    .word -3145678, -3121440, 3704823, -1300016
    .word -806080660, -799869667, 949361686, -333129378
    .word 676590, 2462444, -1716988, -653275
    .word 173376332, 631001801, -439978542, -167401858
    .word 557458, -1109516, 3241972, 2925816
    .word 142848732, -284313712, 830756018, 749740976
    .word 2815639, -3250154, 3345963, -2236726
    .word 721508096, -832852657, 857403734, -573161516
    .word -3572223, 1277625, 3182878, 1787943
    .word -915382907, 327391679, 815613168, 458160776
    .word -4063053, 482649, 1759347, -2775755
    .word -1041158200, 123678909, 450833045, -711287812
    .word 3542485, 2028118, 928749, 2461387
    .word 907762539, 519705671, 237992130, 630730945
    .word 1714295, -3488383, 3192354, -327848
    .word 439288460, -893898890, 818041395, -84011120
    .word -2883726, -3222807, 2101410, -4182915
    .word -738955404, -825844983, 538486762, -1071872863
    .word -434125, 169688, -1935799, 2312838
    .word -111244624, 43482586, -496048908, 592665232
    .word -1005239, -2983781, -4018989, -1226661
    .word -257592709, -764594519, -1029866791, -314332144
    .word -3585098, 235407, 1853806, -1922253
    .word -918682129, 60323094, 475038184, -492577742
    .word 3761513, 3852015, -3586446, -2254727
    .word 963888510, 987079667, -919027554, -577774276
    .word -1674615, -2962264, -3574466, -2778788
    .word -429120452, -759080783, -915957677, -712065019
    .word 2129892, -3815725, -3506380, 621164
    .word 545785280, -977780347, -898510625, 159173408
    .word 1460718, -3197248, 3870317, -2354215
    .word 374309300, -819295484, 991769559, -603268097
    .word -3201430, -274060, 1159875, -2362063
    .word -820367122, -70227934, 297218217, -605279149
    .word -1335936, -3334383, -3950053, -459163
    .word -342333886, -854436357, -1012201926, -117660617
    .word -1221177, 4158088, 2156050, 3374250
    .word -312926867, 1065510939, 552488273, 864652284
    .word 2283733, 3258457, 1858416, 1744507
    .word 585207070, 834980303, 476219497, 447030292
.Lmul1024_ntt_forward_small:
    .word 1, 3602218, -3370349, 3415069
    .word 256, 923069133, -863652652, 875112161
    .word -601683, 394148, -3227876, -2897314
    .word -154181397, 101000509, -827143915, -742437332
    .word -3201494, -3110818, -3524442, 3756790
    .word -820383522, -797147778, -903139016, 962678241
    .word 3764867, 2071829, -642628, 2917338
    .word 964747974, 530906624, -164673562, 747568486
    .word 3765607, 2740543, 2663378, -817536
    .word 964937599, 702264730, 682491182, -209493775
    .word 2682288, 1095468, 2453983, 556856
    .word 687336873, 280713909, 628833668, 142694469
    .word -3145678, 3704823, 676590, -1716988
    .word -806080660, 949361686, 173376332, -439978542
    .word 557458, 3241972, 2815639, 3345963
    .word 142848732, 830756018, 721508096, 857403734
    .word -3572223, 3182878, -4063053, 1759347
    .word -915382907, 815613168, -1041158200, 450833045
    .word 3542485, 928749, 1714295, 3192354
    .word 907762539, 237992130, 439288460, 818041395
    .word -2883726, 2101410, -434125, -1935799
    .word -738955404, 538486762, -111244624, -496048908
    .word -1005239, -4018989, -3585098, 1853806
    .word -257592709, -1029866791, -918682129, 475038184
    .word 3761513, -3586446, -1674615, -3574466
    .word 963888510, -919027554, -429120452, -915957677
    .word 2129892, -3506380, 1460718, 3870317
    .word 545785280, -898510625, 374309300, 991769559
    .word -3201430, 1159875, -1335936, -3950053
    .word -820367122, 297218217, -342333886, -1012201926
    .word -1221177, 2156050, 2283733, 1858416
    .word -312926867, 552488273, 585207070, 476219497
    .word 1, -3370349, -601683, -3227876
    .word 256, -863652652, -154181397, -827143915
    .word -3201494, -3524442, 3764867, -642628
    .word -820383522, -903139016, 964747974, -164673562
    .word 3765607, 2663378, 2682288, 2453983
    .word 964937599, 682491182, 687336873, 628833668
    .word -3145678, 676590, 557458, 2815639
    .word -806080660, 173376332, 142848732, 721508096
    .word -3572223, -4063053, 3542485, 1714295
    .word -915382907, -1041158200, 907762539, 439288460
    .word -2883726, -434125, -1005239, -3585098
    .word -738955404, -111244624, -257592709, -918682129
    .word 3761513, -1674615, 2129892, 1460718
    .word 963888510, -429120452, 545785280, 374309300
    .word -3201430, -1335936, -1221177, 2283733
    .word -820367122, -342333886, -312926867, 585207070
    .word 1, -601683, -3201494, 3764867
    .word 256, -154181397, -820383522, 964747974
    .word 3765607, 2682288, -3145678, 557458
    .word 964937599, 687336873, -806080660, 142848732
    .word -3572223, 3542485, -2883726, -1005239
    .word -915382907, 907762539, -738955404, -257592709
    .word 3761513, 2129892, -3201430, -1221177
    .word 963888510, 545785280, -820367122, -312926867
    .word 1, -3201494, 3765607, -3145678
    .word 256, -820383522, 964937599, -806080660
    .word -3572223, -2883726, 3761513, -3201430
    .word -915382907, -738955404, 963888510, -820367122
    .word 1, 3765607, -3572223, 3761513
    .word 256, 964937599, -915382907, 963888510
    .word 1, -3572223, 1, -3572223
    .word 256, -915382907, 256, -915382907
    .word 8380417, 8380417, 8380417, 8380417
    .word 58728449, 58728449, 58728449, 58728449
    .word 16382, 16382, 16382, 16382
    .word 4197891, 4197891, 4197891, 4197891
    .word 1, 256, 65536, 16777216
.Lmul1024_ntt_inverse256:
    .word 1, -1744507, -1858416, -3258457
    .word 256, -447030292, -476219497, -834980303
    .word -2283733, -3374250, -2156050, -4158088
    .word -585207070, -864652284, -552488273, -1065510939
    .word 1221177, 459163, 3950053, 3334383
    .word 312926867, 117660617, 1012201926, 854436357
    .word 1335936, 2362063, -1159875, 274060
    .word 342333886, 605279149, -297218217, 70227934
    .word 3201430, 2354215, -3870317, 3197248
    .word 820367122, 603268097, -991769559, 819295484
    .word -1460718, -621164, 3506380, 3815725
    .word -374309300, -159173408, 898510625, 977780347
    .word -2129892, 2778788, 3574466, 2962264
    .word -545785280, 712065019, 915957677, 759080783
    .word 1674615, 2254727, 3586446, -3852015
    .word 429120452, 577774276, 919027554, -987079667
    .word -3761513, 1922253, -1853806, -235407
    .word -963888510, 492577742, -475038184, -60323094
    .word 3585098, 1226661, 4018989, 2983781
    .word 918682129, 314332144, 1029866791, 764594519
    .word 1005239, -2312838, 1935799, -169688
    .word 257592709, -592665232, 496048908, -43482586
    .word 434125, 4182915, -2101410, 3222807
    .word 111244624, 1071872863, -538486762, 825844983
    .word 2883726, 327848, -3192354, 3488383
    .word 738955404, 84011120, -818041395, 893898890
    .word -1714295, -2461387, -928749, -2028118
    .word -439288460, -630730945, -237992130, -519705671
    .word -3542485, 2775755, -1759347, -482649
    .word -907762539, 711287812, -450833045, -123678909
    .word 4063053, -1787943, -3182878, -1277625
    .word 1041158200, -458160776, -815613168, -327391679
    .word 3572223, 2236726, -3345963, 3250154
    .word 915382907, 573161516, -857403734, 832852657
    .word -2815639, -2925816, -3241972, 1109516
    .word -721508096, -749740976, -830756018, 284313712
    .word -557458, 653275, 1716988, -2462444
    .word -142848732, 167401858, 439978542, -631001801
    .word -676590, 1300016, -3704823, 3121440
    .word -173376332, 333129378, -949361686, 799869667
    .word 3145678, -1011223, -556856, -1987814
    .word 806080660, -259126110, -142694469, -509377762
    .word -2453983, -3035980, -1095468, -1937570
    .word -628833668, -777970524, -280713909, -496502727
    .word -2682288, -2683270, 817536, -1148858
    .word -687336873, -687588511, 209493775, -294395108
    .word -2663378, 2391089, -2740543, 2635473
    .word -682491182, 612717067, -702264730, 675340520
    .word -3765607, 3818627, -2917338, -1736313
    .word -964937599, 978523985, -747568486, -444930577
    .word 642628, -3901472, -2071829, -2811291
    .word 164673562, -999753034, -530906624, -720393920
    .word -3764867, 3467665, -3756790, 565603
    .word -964747974, 888589898, -962678241, 144935890
    .word 3524442, -3482206, 3110818, -4183372
    .word 903139016, -892316032, 797147778, -1071989969
    .word 3201494, -348812, 2897314, 4166425
    .word 820383522, -89383150, 742437332, 1067647297
    .word 3227876, 1317678, -394148, -2508980
    .word 827143915, 337655269, -101000509, -642926661
    .word 601683, -1356448, -3415069, -1528066
    .word 154181397, -347590090, -875112161, -391567239
    .word 3370349, 2579253, -3602218, -3073009
    .word 863652652, 660934133, -923069133, -787459213
.Lmul1024_ntt_inverse_small:
    .word 1, -1858416, -2283733, -2156050
    .word 256, -476219497, -585207070, -552488273
    .word 1221177, 3950053, 1335936, -1159875
    .word 312926867, 1012201926, 342333886, -297218217
    .word 3201430, -3870317, -1460718, 3506380
    .word 820367122, -991769559, -374309300, 898510625
    .word -2129892, 3574466, 1674615, 3586446
    .word -545785280, 915957677, 429120452, 919027554
    .word -3761513, -1853806, 3585098, 4018989
    .word -963888510, -475038184, 918682129, 1029866791
    .word 1005239, 1935799, 434125, -2101410
    .word 257592709, 496048908, 111244624, -538486762
    .word 2883726, -3192354, -1714295, -928749
    .word 738955404, -818041395, -439288460, -237992130
    .word -3542485, -1759347, 4063053, -3182878
    .word -907762539, -450833045, 1041158200, -815613168
    .word 3572223, -3345963, -2815639, -3241972
    .word 915382907, -857403734, -721508096, -830756018
    .word -557458, 1716988, -676590, -3704823
    .word -142848732, 439978542, -173376332, -949361686
    .word 3145678, -556856, -2453983, -1095468
    .word 806080660, -142694469, -628833668, -280713909
    .word -2682288, 817536, -2663378, -2740543
    .word -687336873, 209493775, -682491182, -702264730
    .word -3765607, -2917338, 642628, -2071829
    .word -964937599, -747568486, 164673562, -530906624
    .word -3764867, -3756790, 3524442, 3110818
    .word -964747974, -962678241, 903139016, 797147778
    .word 3201494, 2897314, 3227876, -394148
    .word 820383522, 742437332, 827143915, -101000509
    .word 601683, -3415069, 3370349, -3602218
    .word 154181397, -875112161, 863652652, -923069133
    .word 1, -2283733, 1221177, 1335936
    .word 256, -585207070, 312926867, 342333886
    .word 3201430, -1460718, -2129892, 1674615
    .word 820367122, -374309300, -545785280, 429120452
    .word -3761513, 3585098, 1005239, 434125
    .word -963888510, 918682129, 257592709, 111244624
    .word 2883726, -1714295, -3542485, 4063053
    .word 738955404, -439288460, -907762539, 1041158200
    .word 3572223, -2815639, -557458, -676590
    .word 915382907, -721508096, -142848732, -173376332
    .word 3145678, -2453983, -2682288, -2663378
    .word 806080660, -628833668, -687336873, -682491182
    .word -3765607, 642628, -3764867, 3524442
    .word -964937599, 164673562, -964747974, 903139016
    .word 3201494, 3227876, 601683, 3370349
    .word 820383522, 827143915, 154181397, 863652652
    .word 1, 1221177, 3201430, -2129892
    .word 256, 312926867, 820367122, -545785280
    .word -3761513, 1005239, 2883726, -3542485
    .word -963888510, 257592709, 738955404, -907762539
    .word 3572223, -557458, 3145678, -2682288
    .word 915382907, -142848732, 806080660, -687336873
    .word -3765607, -3764867, 3201494, 601683
    .word -964937599, -964747974, 820383522, 154181397
    .word 1, 3201430, -3761513, 2883726
    .word 256, 820367122, -963888510, 738955404
    .word 3572223, 3145678, -3765607, 3201494
    .word 915382907, 806080660, -964937599, 820383522
    .word 1, -3761513, 3572223, -3765607
    .word 256, -963888510, 915382907, -964937599
    .word 1, 3572223, 1, 3572223
    .word 256, 915382907, 256, 915382907
.section .note.GNU-stack,"",%progbits
