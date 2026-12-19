// @id: mull_1024bits__17
// @tags: ntt, crt, radix65536, neon, cyclic, lazy-pointwise
// @parent: mull_1024bits__16
// @note: Exact 128-point cyclic NTT with two near-2^19 primes and CRT. Pointwise products consume the lazy spectra directly.
// @region-live-gprs: x3, x4, x5, x6, x7, x8

// The largest integer coefficient is 274869518400. It fits the CRT range.
// The degree is at most 126, so either quotient leaves the linear convolution intact.
// Two 1024-byte stack banks hold 512-byte transform arrays and saved residues.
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

    // Transform and reconstruct modulo 523777.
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
    ldr d<halfwords_1>, [x1, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x1, #16]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #64]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x1, #32]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #128]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x1, #48]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #192]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x1, #64]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #256]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x1, #80]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #320]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x1, #96]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #384]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x1, #112]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #448]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #512]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #576]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #640]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #704]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #768]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #832]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #896]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x3, #0]
    str q<mul_129>, [x3, #32]
    str q<add_131>, [x3, #64]
    str q<mul_133>, [x3, #96]
    str q<add_135>, [x3, #128]
    str q<mul_137>, [x3, #160]
    str q<add_139>, [x3, #192]
    str q<mul_141>, [x3, #224]
    str q<add_143>, [x3, #256]
    str q<mul_145>, [x3, #288]
    str q<add_147>, [x3, #320]
    str q<mul_149>, [x3, #352]
    str q<add_151>, [x3, #384]
    str q<mul_153>, [x3, #416]
    str q<add_155>, [x3, #448]
    str q<mul_157>, [x3, #480]
slothy_zone0_end:

    // Forward high layers, x1, column 4.
slothy_zone1_begin:
    ldr d<halfwords_1>, [x1, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #32]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x1, #24]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #96]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x1, #40]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #160]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x1, #56]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #224]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x1, #72]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #288]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x1, #88]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #352]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x1, #104]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #416]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x1, #120]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #480]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #544]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #608]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #672]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #736]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #800]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #864]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #928]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x3, #16]
    str q<mul_129>, [x3, #48]
    str q<add_131>, [x3, #80]
    str q<mul_133>, [x3, #112]
    str q<add_135>, [x3, #144]
    str q<mul_137>, [x3, #176]
    str q<add_139>, [x3, #208]
    str q<mul_141>, [x3, #240]
    str q<add_143>, [x3, #272]
    str q<mul_145>, [x3, #304]
    str q<add_147>, [x3, #336]
    str q<mul_149>, [x3, #368]
    str q<add_151>, [x3, #400]
    str q<mul_153>, [x3, #432]
    str q<add_155>, [x3, #464]
    str q<mul_157>, [x3, #496]
slothy_zone1_end:

    // Forward high layers, x2, column 0.
slothy_zone2_begin:
    ldr d<halfwords_1>, [x2, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x2, #16]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #64]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x2, #32]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #128]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x2, #48]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #192]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x2, #64]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #256]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x2, #80]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #320]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x2, #96]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #384]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x2, #112]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #448]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #512]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #576]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #640]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #704]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #768]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #832]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #896]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x8, #0]
    str q<mul_129>, [x8, #32]
    str q<add_131>, [x8, #64]
    str q<mul_133>, [x8, #96]
    str q<add_135>, [x8, #128]
    str q<mul_137>, [x8, #160]
    str q<add_139>, [x8, #192]
    str q<mul_141>, [x8, #224]
    str q<add_143>, [x8, #256]
    str q<mul_145>, [x8, #288]
    str q<add_147>, [x8, #320]
    str q<mul_149>, [x8, #352]
    str q<add_151>, [x8, #384]
    str q<mul_153>, [x8, #416]
    str q<add_155>, [x8, #448]
    str q<mul_157>, [x8, #480]
slothy_zone2_end:

    // Forward high layers, x2, column 4.
slothy_zone3_begin:
    ldr d<halfwords_1>, [x2, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #32]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x2, #24]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #96]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x2, #40]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #160]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x2, #56]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #224]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x2, #72]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #288]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x2, #88]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #352]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x2, #104]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #416]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x2, #120]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #480]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #544]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #608]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #672]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #736]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #800]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #864]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #928]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x8, #16]
    str q<mul_129>, [x8, #48]
    str q<add_131>, [x8, #80]
    str q<mul_133>, [x8, #112]
    str q<add_135>, [x8, #144]
    str q<mul_137>, [x8, #176]
    str q<add_139>, [x8, #208]
    str q<mul_141>, [x8, #240]
    str q<add_143>, [x8, #272]
    str q<mul_145>, [x8, #304]
    str q<add_147>, [x8, #336]
    str q<mul_149>, [x8, #368]
    str q<add_151>, [x8, #400]
    str q<mul_153>, [x8, #432]
    str q<add_155>, [x8, #464]
    str q<mul_157>, [x8, #496]
slothy_zone3_end:

    // Fused low layers and products at byte 0.
slothy_zone4_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_work_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_work_32]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #32]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #0] // @slothy:writes=[ntt_work_0]
    stp q<add_117>, q<sub_118>, [x3, #32] // @slothy:writes=[ntt_work_32]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #64] // @slothy:reads=[ntt_work_64]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #96] // @slothy:reads=[ntt_work_96]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #64]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #96]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #64] // @slothy:writes=[ntt_work_64]
    stp q<add_227>, q<sub_228>, [x3, #96] // @slothy:writes=[ntt_work_96]
slothy_zone4_end:

    // Fused low layers and products at byte 128.
slothy_zone5_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_work_128]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_work_160]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #128]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #160]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #128] // @slothy:writes=[ntt_work_128]
    stp q<add_117>, q<sub_118>, [x3, #160] // @slothy:writes=[ntt_work_160]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #192] // @slothy:reads=[ntt_work_192]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #224] // @slothy:reads=[ntt_work_224]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #192]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #224]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #192] // @slothy:writes=[ntt_work_192]
    stp q<add_227>, q<sub_228>, [x3, #224] // @slothy:writes=[ntt_work_224]
slothy_zone5_end:

    // Fused low layers and products at byte 256.
slothy_zone6_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #256] // @slothy:reads=[ntt_work_256]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #288] // @slothy:reads=[ntt_work_288]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #256]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #288]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #256] // @slothy:writes=[ntt_work_256]
    stp q<add_117>, q<sub_118>, [x3, #288] // @slothy:writes=[ntt_work_288]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #320] // @slothy:reads=[ntt_work_320]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #352] // @slothy:reads=[ntt_work_352]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #320]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #352]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #320] // @slothy:writes=[ntt_work_320]
    stp q<add_227>, q<sub_228>, [x3, #352] // @slothy:writes=[ntt_work_352]
slothy_zone6_end:

    // Fused low layers and products at byte 384.
slothy_zone7_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #384] // @slothy:reads=[ntt_work_384]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #416] // @slothy:reads=[ntt_work_416]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #384]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #416]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #384] // @slothy:writes=[ntt_work_384]
    stp q<add_117>, q<sub_118>, [x3, #416] // @slothy:writes=[ntt_work_416]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #448] // @slothy:reads=[ntt_work_448]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #480] // @slothy:reads=[ntt_work_480]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #448]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #480]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #448] // @slothy:writes=[ntt_work_448]
    stp q<add_227>, q<sub_228>, [x3, #480] // @slothy:writes=[ntt_work_480]
slothy_zone7_end:

    // Inverse high layers, column 0.
slothy_zone8_begin:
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
    str q<add_179>, [x3, #512]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x3, #544]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x3, #576]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x3, #608]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x3, #640]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x3, #672]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x3, #704]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x3, #736]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x3, #768]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x3, #800]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x3, #832]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x3, #864]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x3, #896]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x3, #928]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x3, #960]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x3, #992]
slothy_zone8_end:

    // Inverse high layers, column 4.
slothy_zone9_begin:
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
    str q<add_179>, [x3, #528]
    mul v<mul_180>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<add_137>.4s, v31.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    str q<add_184>, [x3, #560]
    mul v<mul_185>.4s, v<add_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<add_143>.4s, v31.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    sshr v<sign_187>.4s, v<mul_185>.4s, #31
    and v<and_188>.16b, v<sign_187>.16b, v28.16b
    add v<add_189>.4s, v<mul_185>.4s, v<and_188>.4s
    str q<add_189>, [x3, #592]
    mul v<mul_190>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_191>.4s, v<add_149>.4s, v31.4s
    mls v<mul_190>.4s, v<sqrdmulh_191>.4s, v28.4s
    sshr v<sign_192>.4s, v<mul_190>.4s, #31
    and v<and_193>.16b, v<sign_192>.16b, v28.16b
    add v<add_194>.4s, v<mul_190>.4s, v<and_193>.4s
    str q<add_194>, [x3, #624]
    mul v<mul_195>.4s, v<add_155>.4s, v30.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_155>.4s, v31.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    sshr v<sign_197>.4s, v<mul_195>.4s, #31
    and v<and_198>.16b, v<sign_197>.16b, v28.16b
    add v<add_199>.4s, v<mul_195>.4s, v<and_198>.4s
    str q<add_199>, [x3, #656]
    mul v<mul_200>.4s, v<add_161>.4s, v30.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<add_161>.4s, v31.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v28.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v28.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    str q<add_204>, [x3, #688]
    mul v<mul_205>.4s, v<add_167>.4s, v30.4s
    sqrdmulh v<sqrdmulh_206>.4s, v<add_167>.4s, v31.4s
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    sshr v<sign_207>.4s, v<mul_205>.4s, #31
    and v<and_208>.16b, v<sign_207>.16b, v28.16b
    add v<add_209>.4s, v<mul_205>.4s, v<and_208>.4s
    str q<add_209>, [x3, #720]
    mul v<mul_210>.4s, v<add_173>.4s, v30.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<add_173>.4s, v31.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    sshr v<sign_212>.4s, v<mul_210>.4s, #31
    and v<and_213>.16b, v<sign_212>.16b, v28.16b
    add v<add_214>.4s, v<mul_210>.4s, v<and_213>.4s
    str q<add_214>, [x3, #752]
    mul v<mul_215>.4s, v<sub_132>.4s, v30.4s
    sqrdmulh v<sqrdmulh_216>.4s, v<sub_132>.4s, v31.4s
    mls v<mul_215>.4s, v<sqrdmulh_216>.4s, v28.4s
    sshr v<sign_217>.4s, v<mul_215>.4s, #31
    and v<and_218>.16b, v<sign_217>.16b, v28.16b
    add v<add_219>.4s, v<mul_215>.4s, v<and_218>.4s
    str q<add_219>, [x3, #784]
    mul v<mul_220>.4s, v<sub_138>.4s, v30.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_138>.4s, v31.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    sshr v<sign_222>.4s, v<mul_220>.4s, #31
    and v<and_223>.16b, v<sign_222>.16b, v28.16b
    add v<add_224>.4s, v<mul_220>.4s, v<and_223>.4s
    str q<add_224>, [x3, #816]
    mul v<mul_225>.4s, v<sub_144>.4s, v30.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<sub_144>.4s, v31.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    sshr v<sign_227>.4s, v<mul_225>.4s, #31
    and v<and_228>.16b, v<sign_227>.16b, v28.16b
    add v<add_229>.4s, v<mul_225>.4s, v<and_228>.4s
    str q<add_229>, [x3, #848]
    mul v<mul_230>.4s, v<sub_150>.4s, v30.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_150>.4s, v31.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    str q<add_234>, [x3, #880]
    mul v<mul_235>.4s, v<sub_156>.4s, v30.4s
    sqrdmulh v<sqrdmulh_236>.4s, v<sub_156>.4s, v31.4s
    mls v<mul_235>.4s, v<sqrdmulh_236>.4s, v28.4s
    sshr v<sign_237>.4s, v<mul_235>.4s, #31
    and v<and_238>.16b, v<sign_237>.16b, v28.16b
    add v<add_239>.4s, v<mul_235>.4s, v<and_238>.4s
    str q<add_239>, [x3, #912]
    mul v<mul_240>.4s, v<sub_162>.4s, v30.4s
    sqrdmulh v<sqrdmulh_241>.4s, v<sub_162>.4s, v31.4s
    mls v<mul_240>.4s, v<sqrdmulh_241>.4s, v28.4s
    sshr v<sign_242>.4s, v<mul_240>.4s, #31
    and v<and_243>.16b, v<sign_242>.16b, v28.16b
    add v<add_244>.4s, v<mul_240>.4s, v<and_243>.4s
    str q<add_244>, [x3, #944]
    mul v<mul_245>.4s, v<sub_168>.4s, v30.4s
    sqrdmulh v<sqrdmulh_246>.4s, v<sub_168>.4s, v31.4s
    mls v<mul_245>.4s, v<sqrdmulh_246>.4s, v28.4s
    sshr v<sign_247>.4s, v<mul_245>.4s, #31
    and v<and_248>.16b, v<sign_247>.16b, v28.16b
    add v<add_249>.4s, v<mul_245>.4s, v<and_248>.4s
    str q<add_249>, [x3, #976]
    mul v<mul_250>.4s, v<sub_174>.4s, v30.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<sub_174>.4s, v31.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    sshr v<sign_252>.4s, v<mul_250>.4s, #31
    and v<and_253>.16b, v<sign_252>.16b, v28.16b
    add v<add_254>.4s, v<mul_250>.4s, v<and_253>.4s
    str q<add_254>, [x3, #1008]
slothy_zone9_end:

    // Transform and reconstruct modulo 524801.
    adr x4, .Lmul1024_ntt_p1_forward
    adr x5, .Lmul1024_ntt_p1_forward_small
    adr x6, .Lmul1024_ntt_p1_inverse
    adr x7, .Lmul1024_ntt_p1_inverse_small
    ldr q28, [x5, #64]
    ldr q29, [x5, #80]
    ldr q30, [x5, #96]
    ldr q31, [x5, #112]

    // Forward high layers, x1, column 0.
slothy_zone10_begin:
    ldr d<halfwords_1>, [x1, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x1, #16]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #64]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x1, #32]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #128]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x1, #48]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #192]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x1, #64]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #256]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x1, #80]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #320]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x1, #96]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #384]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x1, #112]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #448]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #512]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #576]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #640]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #704]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #768]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #832]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #896]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x3, #0]
    str q<mul_129>, [x3, #32]
    str q<add_131>, [x3, #64]
    str q<mul_133>, [x3, #96]
    str q<add_135>, [x3, #128]
    str q<mul_137>, [x3, #160]
    str q<add_139>, [x3, #192]
    str q<mul_141>, [x3, #224]
    str q<add_143>, [x3, #256]
    str q<mul_145>, [x3, #288]
    str q<add_147>, [x3, #320]
    str q<mul_149>, [x3, #352]
    str q<add_151>, [x3, #384]
    str q<mul_153>, [x3, #416]
    str q<add_155>, [x3, #448]
    str q<mul_157>, [x3, #480]
slothy_zone10_end:

    // Forward high layers, x1, column 4.
slothy_zone11_begin:
    ldr d<halfwords_1>, [x1, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #32]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x1, #24]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #96]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x1, #40]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #160]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x1, #56]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #224]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x1, #72]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #288]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x1, #88]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #352]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x1, #104]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #416]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x1, #120]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #480]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #544]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #608]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #672]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #736]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #800]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #864]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #928]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x3, #16]
    str q<mul_129>, [x3, #48]
    str q<add_131>, [x3, #80]
    str q<mul_133>, [x3, #112]
    str q<add_135>, [x3, #144]
    str q<mul_137>, [x3, #176]
    str q<add_139>, [x3, #208]
    str q<mul_141>, [x3, #240]
    str q<add_143>, [x3, #272]
    str q<mul_145>, [x3, #304]
    str q<add_147>, [x3, #336]
    str q<mul_149>, [x3, #368]
    str q<add_151>, [x3, #400]
    str q<mul_153>, [x3, #432]
    str q<add_155>, [x3, #464]
    str q<mul_157>, [x3, #496]
slothy_zone11_end:

    // Forward high layers, x2, column 0.
slothy_zone12_begin:
    ldr d<halfwords_1>, [x2, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x2, #16]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #64]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x2, #32]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #128]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x2, #48]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #192]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x2, #64]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #256]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x2, #80]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #320]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x2, #96]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #384]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x2, #112]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #448]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #512]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #576]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #640]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #704]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #768]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #832]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #896]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x8, #0]
    str q<mul_129>, [x8, #32]
    str q<add_131>, [x8, #64]
    str q<mul_133>, [x8, #96]
    str q<add_135>, [x8, #128]
    str q<mul_137>, [x8, #160]
    str q<add_139>, [x8, #192]
    str q<mul_141>, [x8, #224]
    str q<add_143>, [x8, #256]
    str q<mul_145>, [x8, #288]
    str q<add_147>, [x8, #320]
    str q<mul_149>, [x8, #352]
    str q<add_151>, [x8, #384]
    str q<mul_153>, [x8, #416]
    str q<add_155>, [x8, #448]
    str q<mul_157>, [x8, #480]
slothy_zone12_end:

    // Forward high layers, x2, column 4.
slothy_zone13_begin:
    ldr d<halfwords_1>, [x2, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #32]
    mul v<mul_5>.4s, v<digits_2>.4s, v<load_lo_3>.4s
    sqrdmulh v<sqrdmulh_6>.4s, v<digits_2>.4s, v<load_hi_4>.4s
    mls v<mul_5>.4s, v<sqrdmulh_6>.4s, v28.4s
    ldr d<halfwords_7>, [x2, #24]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #96]
    mul v<mul_11>.4s, v<digits_8>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_12>.4s, v<digits_8>.4s, v<load_hi_10>.4s
    mls v<mul_11>.4s, v<sqrdmulh_12>.4s, v28.4s
    ldr d<halfwords_13>, [x2, #40]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #160]
    mul v<mul_17>.4s, v<digits_14>.4s, v<load_lo_15>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<digits_14>.4s, v<load_hi_16>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    ldr d<halfwords_19>, [x2, #56]
    uxtl v<digits_20>.4s, v<halfwords_19>.4h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #224]
    mul v<mul_23>.4s, v<digits_20>.4s, v<load_lo_21>.4s
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_20>.4s, v<load_hi_22>.4s
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    ldr d<halfwords_25>, [x2, #72]
    uxtl v<digits_26>.4s, v<halfwords_25>.4h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #288]
    mul v<mul_29>.4s, v<digits_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_26>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr d<halfwords_31>, [x2, #88]
    uxtl v<digits_32>.4s, v<halfwords_31>.4h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #352]
    mul v<mul_35>.4s, v<digits_32>.4s, v<load_lo_33>.4s
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_32>.4s, v<load_hi_34>.4s
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr d<halfwords_37>, [x2, #104]
    uxtl v<digits_38>.4s, v<halfwords_37>.4h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #416]
    mul v<mul_41>.4s, v<digits_38>.4s, v<load_lo_39>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_38>.4s, v<load_hi_40>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    ldr d<halfwords_43>, [x2, #120]
    uxtl v<digits_44>.4s, v<halfwords_43>.4h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #480]
    mul v<mul_47>.4s, v<digits_44>.4s, v<load_lo_45>.4s
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_44>.4s, v<load_hi_46>.4s
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #544]
    add v<add_51>.4s, v<digits_2>.4s, v<digits_26>.4s
    sub v<sub_52>.4s, v<digits_2>.4s, v<digits_26>.4s
    mul v<mul_53>.4s, v<sub_52>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_52>.4s, v<load_hi_50>.4s
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<mul_5>.4s, v<mul_29>.4s
    sub v<sub_56>.4s, v<mul_5>.4s, v<mul_29>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<load_lo_49>.4s
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<load_hi_50>.4s
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #608]
    add v<add_61>.4s, v<digits_8>.4s, v<digits_32>.4s
    sub v<sub_62>.4s, v<digits_8>.4s, v<digits_32>.4s
    mul v<mul_63>.4s, v<sub_62>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_64>.4s, v<sub_62>.4s, v<load_hi_60>.4s
    mls v<mul_63>.4s, v<sqrdmulh_64>.4s, v28.4s
    add v<add_65>.4s, v<mul_11>.4s, v<mul_35>.4s
    sub v<sub_66>.4s, v<mul_11>.4s, v<mul_35>.4s
    mul v<mul_67>.4s, v<sub_66>.4s, v<load_lo_59>.4s
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_66>.4s, v<load_hi_60>.4s
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #672]
    add v<add_71>.4s, v<digits_14>.4s, v<digits_38>.4s
    sub v<sub_72>.4s, v<digits_14>.4s, v<digits_38>.4s
    mul v<mul_73>.4s, v<sub_72>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_72>.4s, v<load_hi_70>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<mul_17>.4s, v<mul_41>.4s
    sub v<sub_76>.4s, v<mul_17>.4s, v<mul_41>.4s
    mul v<mul_77>.4s, v<sub_76>.4s, v<load_lo_69>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_76>.4s, v<load_hi_70>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #736]
    add v<add_81>.4s, v<digits_20>.4s, v<digits_44>.4s
    sub v<sub_82>.4s, v<digits_20>.4s, v<digits_44>.4s
    mul v<mul_83>.4s, v<sub_82>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_82>.4s, v<load_hi_80>.4s
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<mul_23>.4s, v<mul_47>.4s
    sub v<sub_86>.4s, v<mul_23>.4s, v<mul_47>.4s
    mul v<mul_87>.4s, v<sub_86>.4s, v<load_lo_79>.4s
    sqrdmulh v<sqrdmulh_88>.4s, v<sub_86>.4s, v<load_hi_80>.4s
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #800]
    add v<add_91>.4s, v<add_51>.4s, v<add_71>.4s
    sub v<sub_92>.4s, v<add_51>.4s, v<add_71>.4s
    mul v<mul_93>.4s, v<sub_92>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_94>.4s, v<sub_92>.4s, v<load_hi_90>.4s
    mls v<mul_93>.4s, v<sqrdmulh_94>.4s, v28.4s
    add v<add_95>.4s, v<mul_53>.4s, v<mul_73>.4s
    sub v<sub_96>.4s, v<mul_53>.4s, v<mul_73>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<load_hi_90>.4s
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<add_55>.4s, v<add_75>.4s
    sub v<sub_100>.4s, v<add_55>.4s, v<add_75>.4s
    mul v<mul_101>.4s, v<sub_100>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_100>.4s, v<load_hi_90>.4s
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<mul_57>.4s, v<mul_77>.4s
    sub v<sub_104>.4s, v<mul_57>.4s, v<mul_77>.4s
    mul v<mul_105>.4s, v<sub_104>.4s, v<load_lo_89>.4s
    sqrdmulh v<sqrdmulh_106>.4s, v<sub_104>.4s, v<load_hi_90>.4s
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    ldp q<load_lo_107>, q<load_hi_108>, [x4, #864]
    add v<add_109>.4s, v<add_61>.4s, v<add_81>.4s
    sub v<sub_110>.4s, v<add_61>.4s, v<add_81>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<load_hi_108>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_63>.4s, v<mul_83>.4s
    sub v<sub_114>.4s, v<mul_63>.4s, v<mul_83>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_108>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<add_65>.4s, v<add_85>.4s
    sub v<sub_118>.4s, v<add_65>.4s, v<add_85>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<load_hi_108>.4s
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<mul_67>.4s, v<mul_87>.4s
    sub v<sub_122>.4s, v<mul_67>.4s, v<mul_87>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<load_lo_107>.4s
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<load_hi_108>.4s
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    ldp q<load_lo_125>, q<load_hi_126>, [x4, #928]
    add v<add_127>.4s, v<add_91>.4s, v<add_109>.4s
    sub v<sub_128>.4s, v<add_91>.4s, v<add_109>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_126>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<mul_93>.4s, v<mul_111>.4s
    sub v<sub_132>.4s, v<mul_93>.4s, v<mul_111>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_126>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    add v<add_135>.4s, v<add_95>.4s, v<add_113>.4s
    sub v<sub_136>.4s, v<add_95>.4s, v<add_113>.4s
    mul v<mul_137>.4s, v<sub_136>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_138>.4s, v<sub_136>.4s, v<load_hi_126>.4s
    mls v<mul_137>.4s, v<sqrdmulh_138>.4s, v28.4s
    add v<add_139>.4s, v<mul_97>.4s, v<mul_115>.4s
    sub v<sub_140>.4s, v<mul_97>.4s, v<mul_115>.4s
    mul v<mul_141>.4s, v<sub_140>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_142>.4s, v<sub_140>.4s, v<load_hi_126>.4s
    mls v<mul_141>.4s, v<sqrdmulh_142>.4s, v28.4s
    add v<add_143>.4s, v<add_99>.4s, v<add_117>.4s
    sub v<sub_144>.4s, v<add_99>.4s, v<add_117>.4s
    mul v<mul_145>.4s, v<sub_144>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_146>.4s, v<sub_144>.4s, v<load_hi_126>.4s
    mls v<mul_145>.4s, v<sqrdmulh_146>.4s, v28.4s
    add v<add_147>.4s, v<mul_101>.4s, v<mul_119>.4s
    sub v<sub_148>.4s, v<mul_101>.4s, v<mul_119>.4s
    mul v<mul_149>.4s, v<sub_148>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_150>.4s, v<sub_148>.4s, v<load_hi_126>.4s
    mls v<mul_149>.4s, v<sqrdmulh_150>.4s, v28.4s
    add v<add_151>.4s, v<add_103>.4s, v<add_121>.4s
    sub v<sub_152>.4s, v<add_103>.4s, v<add_121>.4s
    mul v<mul_153>.4s, v<sub_152>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<sub_152>.4s, v<load_hi_126>.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<mul_105>.4s, v<mul_123>.4s
    sub v<sub_156>.4s, v<mul_105>.4s, v<mul_123>.4s
    mul v<mul_157>.4s, v<sub_156>.4s, v<load_lo_125>.4s
    sqrdmulh v<sqrdmulh_158>.4s, v<sub_156>.4s, v<load_hi_126>.4s
    mls v<mul_157>.4s, v<sqrdmulh_158>.4s, v28.4s
    str q<add_127>, [x8, #16]
    str q<mul_129>, [x8, #48]
    str q<add_131>, [x8, #80]
    str q<mul_133>, [x8, #112]
    str q<add_135>, [x8, #144]
    str q<mul_137>, [x8, #176]
    str q<add_139>, [x8, #208]
    str q<mul_141>, [x8, #240]
    str q<add_143>, [x8, #272]
    str q<mul_145>, [x8, #304]
    str q<add_147>, [x8, #336]
    str q<mul_149>, [x8, #368]
    str q<add_151>, [x8, #400]
    str q<mul_153>, [x8, #432]
    str q<add_155>, [x8, #464]
    str q<mul_157>, [x8, #496]
slothy_zone13_end:

    // Fused low layers and products at byte 0.
slothy_zone14_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_work_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_work_32]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #32]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #0] // @slothy:writes=[ntt_work_0]
    stp q<add_117>, q<sub_118>, [x3, #32] // @slothy:writes=[ntt_work_32]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #64] // @slothy:reads=[ntt_work_64]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #96] // @slothy:reads=[ntt_work_96]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #64]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #96]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #64] // @slothy:writes=[ntt_work_64]
    stp q<add_227>, q<sub_228>, [x3, #96] // @slothy:writes=[ntt_work_96]
slothy_zone14_end:

    // Fused low layers and products at byte 128.
slothy_zone15_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_work_128]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_work_160]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #128]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #160]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #128] // @slothy:writes=[ntt_work_128]
    stp q<add_117>, q<sub_118>, [x3, #160] // @slothy:writes=[ntt_work_160]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #192] // @slothy:reads=[ntt_work_192]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #224] // @slothy:reads=[ntt_work_224]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #192]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #224]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #192] // @slothy:writes=[ntt_work_192]
    stp q<add_227>, q<sub_228>, [x3, #224] // @slothy:writes=[ntt_work_224]
slothy_zone15_end:

    // Fused low layers and products at byte 256.
slothy_zone16_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #256] // @slothy:reads=[ntt_work_256]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #288] // @slothy:reads=[ntt_work_288]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #256]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #288]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #256] // @slothy:writes=[ntt_work_256]
    stp q<add_117>, q<sub_118>, [x3, #288] // @slothy:writes=[ntt_work_288]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #320] // @slothy:reads=[ntt_work_320]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #352] // @slothy:reads=[ntt_work_352]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #320]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #352]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #320] // @slothy:writes=[ntt_work_320]
    stp q<add_227>, q<sub_228>, [x3, #352] // @slothy:writes=[ntt_work_352]
slothy_zone16_end:

    // Fused low layers and products at byte 384.
slothy_zone17_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #384] // @slothy:reads=[ntt_work_384]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #416] // @slothy:reads=[ntt_work_416]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #384]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #416]
    ldp q<load_lo_9>, q<load_hi_10>, [x5, #0]
    add v<add_11>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    sub v<sub_12>.4s, v<load_lo_1>.4s, v<load_hi_2>.4s
    mul v<mul_13>.4s, v<sub_12>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_14>.4s, v<sub_12>.4s, v<load_hi_10>.4s
    mls v<mul_13>.4s, v<sqrdmulh_14>.4s, v28.4s
    add v<add_15>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    sub v<sub_16>.4s, v<load_lo_3>.4s, v<load_hi_4>.4s
    mul v<mul_17>.4s, v<sub_16>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_18>.4s, v<sub_16>.4s, v<load_hi_10>.4s
    mls v<mul_17>.4s, v<sqrdmulh_18>.4s, v28.4s
    zip1 v<zip1_19>.4s, v<add_11>.4s, v<mul_13>.4s
    zip2 v<zip2_20>.4s, v<add_11>.4s, v<mul_13>.4s
    zip1 v<zip1_21>.4s, v<add_15>.4s, v<mul_17>.4s
    zip2 v<zip2_22>.4s, v<add_15>.4s, v<mul_17>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    add v<add_27>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    add v<add_28>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    sub v<sub_29>.4s, v<zip1_23>.4s, v<zip1_25>.4s
    sub v<sub_30>.4s, v<zip2_24>.4s, v<zip2_26>.4s
    ldp q<load_lo_31>, q<load_hi_32>, [x5, #32]
    mul v<root4_product_33>.4s, v<sub_30>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_34>.4s, v<sub_30>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_33>.4s, v<root4_quotient_34>.4s, v28.4s
    add v<add_35>.4s, v<add_27>.4s, v<add_28>.4s
    sub v<sub_36>.4s, v<add_27>.4s, v<add_28>.4s
    add v<add_37>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    sub v<sub_38>.4s, v<sub_29>.4s, v<root4_product_33>.4s
    add v<add_39>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    sub v<sub_40>.4s, v<load_lo_5>.4s, v<load_hi_6>.4s
    mul v<mul_41>.4s, v<sub_40>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_42>.4s, v<sub_40>.4s, v<load_hi_10>.4s
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    sub v<sub_44>.4s, v<load_lo_7>.4s, v<load_hi_8>.4s
    mul v<mul_45>.4s, v<sub_44>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_44>.4s, v<load_hi_10>.4s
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
    mul v<root4_product_59>.4s, v<sub_58>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_60>.4s, v<sub_58>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_59>.4s, v<root4_quotient_60>.4s, v28.4s
    add v<add_61>.4s, v<add_55>.4s, v<add_56>.4s
    sub v<sub_62>.4s, v<add_55>.4s, v<add_56>.4s
    add v<add_63>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sub v<sub_64>.4s, v<sub_57>.4s, v<root4_product_59>.4s
    sqdmulh v<sqdmulh_65>.4s, v<add_35>.4s, v<add_61>.4s
    mul v<mul_66>.4s, v<add_61>.4s, v29.4s
    mul v<mul_67>.4s, v<mul_66>.4s, v<add_35>.4s
    sqdmulh v<sqdmulh_68>.4s, v<mul_67>.4s, v28.4s
    sub v<sub_69>.4s, v<sqdmulh_65>.4s, v<sqdmulh_68>.4s
    sshr v<montgomery_product_70>.4s, v<sub_69>.4s, #1
    sqdmulh v<sqdmulh_71>.4s, v<sub_36>.4s, v<sub_62>.4s
    mul v<mul_72>.4s, v<sub_62>.4s, v29.4s
    mul v<mul_73>.4s, v<mul_72>.4s, v<sub_36>.4s
    sqdmulh v<sqdmulh_74>.4s, v<mul_73>.4s, v28.4s
    sub v<sub_75>.4s, v<sqdmulh_71>.4s, v<sqdmulh_74>.4s
    sshr v<montgomery_product_76>.4s, v<sub_75>.4s, #1
    sqdmulh v<sqdmulh_77>.4s, v<add_37>.4s, v<add_63>.4s
    mul v<mul_78>.4s, v<add_63>.4s, v29.4s
    mul v<mul_79>.4s, v<mul_78>.4s, v<add_37>.4s
    sqdmulh v<sqdmulh_80>.4s, v<mul_79>.4s, v28.4s
    sub v<sub_81>.4s, v<sqdmulh_77>.4s, v<sqdmulh_80>.4s
    sshr v<montgomery_product_82>.4s, v<sub_81>.4s, #1
    sqdmulh v<sqdmulh_83>.4s, v<sub_38>.4s, v<sub_64>.4s
    mul v<mul_84>.4s, v<sub_64>.4s, v29.4s
    mul v<mul_85>.4s, v<mul_84>.4s, v<sub_38>.4s
    sqdmulh v<sqdmulh_86>.4s, v<mul_85>.4s, v28.4s
    sub v<sub_87>.4s, v<sqdmulh_83>.4s, v<sqdmulh_86>.4s
    sshr v<montgomery_product_88>.4s, v<sub_87>.4s, #1
    add v<add_89>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    sub v<sub_90>.4s, v<montgomery_product_70>.4s, v<montgomery_product_76>.4s
    add v<add_91>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    sub v<sub_92>.4s, v<montgomery_product_82>.4s, v<montgomery_product_88>.4s
    ldp q<load_lo_93>, q<load_hi_94>, [x7, #32]
    mul v<root4_product_95>.4s, v<sub_92>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_96>.4s, v<sub_92>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_95>.4s, v<root4_quotient_96>.4s, v28.4s
    add v<add_97>.4s, v<add_89>.4s, v<add_91>.4s
    add v<add_98>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    sub v<sub_99>.4s, v<add_89>.4s, v<add_91>.4s
    sub v<sub_100>.4s, v<sub_90>.4s, v<root4_product_95>.4s
    zip1 v<zip1_101>.4s, v<add_97>.4s, v<add_98>.4s
    zip2 v<zip2_102>.4s, v<add_97>.4s, v<add_98>.4s
    zip1 v<zip1_103>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip2 v<zip2_104>.4s, v<sub_99>.4s, v<sub_100>.4s
    zip1 v<zip1_105>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip2 v<zip2_106>.2d, v<zip1_101>.2d, v<zip1_103>.2d
    zip1 v<zip1_107>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    zip2 v<zip2_108>.2d, v<zip2_102>.2d, v<zip2_104>.2d
    ldp q<load_lo_109>, q<load_hi_110>, [x7, #0]
    mul v<mul_111>.4s, v<zip2_106>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_112>.4s, v<zip2_106>.4s, v<load_hi_110>.4s
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<zip1_105>.4s, v<mul_111>.4s
    sub v<sub_114>.4s, v<zip1_105>.4s, v<mul_111>.4s
    mul v<mul_115>.4s, v<zip2_108>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<zip2_108>.4s, v<load_hi_110>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<zip1_107>.4s, v<mul_115>.4s
    sub v<sub_118>.4s, v<zip1_107>.4s, v<mul_115>.4s
    stp q<add_113>, q<sub_114>, [x3, #384] // @slothy:writes=[ntt_work_384]
    stp q<add_117>, q<sub_118>, [x3, #416] // @slothy:writes=[ntt_work_416]
    ldp q<load_lo_119>, q<load_hi_120>, [x3, #448] // @slothy:reads=[ntt_work_448]
    ldp q<load_lo_121>, q<load_hi_122>, [x3, #480] // @slothy:reads=[ntt_work_480]
    ldp q<load_lo_123>, q<load_hi_124>, [x8, #448]
    ldp q<load_lo_125>, q<load_hi_126>, [x8, #480]
    add v<add_127>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    sub v<sub_128>.4s, v<load_lo_119>.4s, v<load_hi_120>.4s
    mul v<mul_129>.4s, v<sub_128>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_130>.4s, v<sub_128>.4s, v<load_hi_10>.4s
    mls v<mul_129>.4s, v<sqrdmulh_130>.4s, v28.4s
    add v<add_131>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    sub v<sub_132>.4s, v<load_lo_121>.4s, v<load_hi_122>.4s
    mul v<mul_133>.4s, v<sub_132>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_134>.4s, v<sub_132>.4s, v<load_hi_10>.4s
    mls v<mul_133>.4s, v<sqrdmulh_134>.4s, v28.4s
    zip1 v<zip1_135>.4s, v<add_127>.4s, v<mul_129>.4s
    zip2 v<zip2_136>.4s, v<add_127>.4s, v<mul_129>.4s
    zip1 v<zip1_137>.4s, v<add_131>.4s, v<mul_133>.4s
    zip2 v<zip2_138>.4s, v<add_131>.4s, v<mul_133>.4s
    zip1 v<zip1_139>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip2 v<zip2_140>.2d, v<zip1_135>.2d, v<zip1_137>.2d
    zip1 v<zip1_141>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    zip2 v<zip2_142>.2d, v<zip2_136>.2d, v<zip2_138>.2d
    add v<add_143>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    add v<add_144>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    sub v<sub_145>.4s, v<zip1_139>.4s, v<zip1_141>.4s
    sub v<sub_146>.4s, v<zip2_140>.4s, v<zip2_142>.4s
    mul v<root4_product_147>.4s, v<sub_146>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_148>.4s, v<sub_146>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_147>.4s, v<root4_quotient_148>.4s, v28.4s
    add v<add_149>.4s, v<add_143>.4s, v<add_144>.4s
    sub v<sub_150>.4s, v<add_143>.4s, v<add_144>.4s
    add v<add_151>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    sub v<sub_152>.4s, v<sub_145>.4s, v<root4_product_147>.4s
    add v<add_153>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    sub v<sub_154>.4s, v<load_lo_123>.4s, v<load_hi_124>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<load_hi_10>.4s
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    add v<add_157>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    sub v<sub_158>.4s, v<load_lo_125>.4s, v<load_hi_126>.4s
    mul v<mul_159>.4s, v<sub_158>.4s, v<load_lo_9>.4s
    sqrdmulh v<sqrdmulh_160>.4s, v<sub_158>.4s, v<load_hi_10>.4s
    mls v<mul_159>.4s, v<sqrdmulh_160>.4s, v28.4s
    zip1 v<zip1_161>.4s, v<add_153>.4s, v<mul_155>.4s
    zip2 v<zip2_162>.4s, v<add_153>.4s, v<mul_155>.4s
    zip1 v<zip1_163>.4s, v<add_157>.4s, v<mul_159>.4s
    zip2 v<zip2_164>.4s, v<add_157>.4s, v<mul_159>.4s
    zip1 v<zip1_165>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip2 v<zip2_166>.2d, v<zip1_161>.2d, v<zip1_163>.2d
    zip1 v<zip1_167>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    zip2 v<zip2_168>.2d, v<zip2_162>.2d, v<zip2_164>.2d
    add v<add_169>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    add v<add_170>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    sub v<sub_171>.4s, v<zip1_165>.4s, v<zip1_167>.4s
    sub v<sub_172>.4s, v<zip2_166>.4s, v<zip2_168>.4s
    mul v<root4_product_173>.4s, v<sub_172>.4s, v<load_lo_31>.s[1]
    sqrdmulh v<root4_quotient_174>.4s, v<sub_172>.4s, v<load_hi_32>.s[1]
    mls v<root4_product_173>.4s, v<root4_quotient_174>.4s, v28.4s
    add v<add_175>.4s, v<add_169>.4s, v<add_170>.4s
    sub v<sub_176>.4s, v<add_169>.4s, v<add_170>.4s
    add v<add_177>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sub v<sub_178>.4s, v<sub_171>.4s, v<root4_product_173>.4s
    sqdmulh v<sqdmulh_179>.4s, v<add_149>.4s, v<add_175>.4s
    mul v<mul_180>.4s, v<add_175>.4s, v29.4s
    mul v<mul_181>.4s, v<mul_180>.4s, v<add_149>.4s
    sqdmulh v<sqdmulh_182>.4s, v<mul_181>.4s, v28.4s
    sub v<sub_183>.4s, v<sqdmulh_179>.4s, v<sqdmulh_182>.4s
    sshr v<montgomery_product_184>.4s, v<sub_183>.4s, #1
    sqdmulh v<sqdmulh_185>.4s, v<sub_150>.4s, v<sub_176>.4s
    mul v<mul_186>.4s, v<sub_176>.4s, v29.4s
    mul v<mul_187>.4s, v<mul_186>.4s, v<sub_150>.4s
    sqdmulh v<sqdmulh_188>.4s, v<mul_187>.4s, v28.4s
    sub v<sub_189>.4s, v<sqdmulh_185>.4s, v<sqdmulh_188>.4s
    sshr v<montgomery_product_190>.4s, v<sub_189>.4s, #1
    sqdmulh v<sqdmulh_191>.4s, v<add_151>.4s, v<add_177>.4s
    mul v<mul_192>.4s, v<add_177>.4s, v29.4s
    mul v<mul_193>.4s, v<mul_192>.4s, v<add_151>.4s
    sqdmulh v<sqdmulh_194>.4s, v<mul_193>.4s, v28.4s
    sub v<sub_195>.4s, v<sqdmulh_191>.4s, v<sqdmulh_194>.4s
    sshr v<montgomery_product_196>.4s, v<sub_195>.4s, #1
    sqdmulh v<sqdmulh_197>.4s, v<sub_152>.4s, v<sub_178>.4s
    mul v<mul_198>.4s, v<sub_178>.4s, v29.4s
    mul v<mul_199>.4s, v<mul_198>.4s, v<sub_152>.4s
    sqdmulh v<sqdmulh_200>.4s, v<mul_199>.4s, v28.4s
    sub v<sub_201>.4s, v<sqdmulh_197>.4s, v<sqdmulh_200>.4s
    sshr v<montgomery_product_202>.4s, v<sub_201>.4s, #1
    add v<add_203>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    sub v<sub_204>.4s, v<montgomery_product_184>.4s, v<montgomery_product_190>.4s
    add v<add_205>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    sub v<sub_206>.4s, v<montgomery_product_196>.4s, v<montgomery_product_202>.4s
    mul v<root4_product_207>.4s, v<sub_206>.4s, v<load_lo_93>.s[1]
    sqrdmulh v<root4_quotient_208>.4s, v<sub_206>.4s, v<load_hi_94>.s[1]
    mls v<root4_product_207>.4s, v<root4_quotient_208>.4s, v28.4s
    add v<add_209>.4s, v<add_203>.4s, v<add_205>.4s
    add v<add_210>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    sub v<sub_211>.4s, v<add_203>.4s, v<add_205>.4s
    sub v<sub_212>.4s, v<sub_204>.4s, v<root4_product_207>.4s
    zip1 v<zip1_213>.4s, v<add_209>.4s, v<add_210>.4s
    zip2 v<zip2_214>.4s, v<add_209>.4s, v<add_210>.4s
    zip1 v<zip1_215>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip2 v<zip2_216>.4s, v<sub_211>.4s, v<sub_212>.4s
    zip1 v<zip1_217>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip2 v<zip2_218>.2d, v<zip1_213>.2d, v<zip1_215>.2d
    zip1 v<zip1_219>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    zip2 v<zip2_220>.2d, v<zip2_214>.2d, v<zip2_216>.2d
    mul v<mul_221>.4s, v<zip2_218>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_222>.4s, v<zip2_218>.4s, v<load_hi_110>.4s
    mls v<mul_221>.4s, v<sqrdmulh_222>.4s, v28.4s
    add v<add_223>.4s, v<zip1_217>.4s, v<mul_221>.4s
    sub v<sub_224>.4s, v<zip1_217>.4s, v<mul_221>.4s
    mul v<mul_225>.4s, v<zip2_220>.4s, v<load_lo_109>.4s
    sqrdmulh v<sqrdmulh_226>.4s, v<zip2_220>.4s, v<load_hi_110>.4s
    mls v<mul_225>.4s, v<sqrdmulh_226>.4s, v28.4s
    add v<add_227>.4s, v<zip1_219>.4s, v<mul_225>.4s
    sub v<sub_228>.4s, v<zip1_219>.4s, v<mul_225>.4s
    stp q<add_223>, q<sub_224>, [x3, #448] // @slothy:writes=[ntt_work_448]
    stp q<add_227>, q<sub_228>, [x3, #480] // @slothy:writes=[ntt_work_480]
slothy_zone17_end:

    // Inverse high layers, column 0.
slothy_zone18_begin:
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
slothy_zone18_end:

    // Inverse high layers, column 4.
slothy_zone19_begin:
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
slothy_zone19_end:

    adr x4, .Lmul1024_ntt_crt
    ldr q28, [x4, #0]
    ldr q29, [x4, #16]
    ldr q30, [x4, #32]
    ldr q31, [x4, #48]

    // Recover the exact coefficients by CRT and normalize the full product.
slothy_zone20_begin:
    ldr q<pair_shifts_1>, [x4, #64]
    mov x<carry_2>, #0
    ldr q<residue0_3>, [x3, #512]
    ldr q<residue1_4>, [x8, #512]
    sub v<sub_5>.4s, v<residue1_4>.4s, v<residue0_3>.4s
    mul v<mul_6>.4s, v<sub_5>.4s, v29.4s
    sqrdmulh v<sqrdmulh_7>.4s, v<sub_5>.4s, v30.4s
    mls v<mul_6>.4s, v<sqrdmulh_7>.4s, v28.4s
    sshr v<sign_8>.4s, v<mul_6>.4s, #31
    and v<and_9>.16b, v<sign_8>.16b, v28.16b
    add v<add_10>.4s, v<mul_6>.4s, v<and_9>.4s
    ext v<residue_high_11>.16b, v<residue0_3>.16b, v<residue0_3>.16b, #8
    uxtl v<low_coefficients_12>.2d, v<residue0_3>.2s
    uxtl v<high_coefficients_13>.2d, v<residue_high_11>.2s
    umlal v<low_coefficients_12>.2d, v<add_10>.2s, v31.2s
    umlal2 v<high_coefficients_13>.2d, v<add_10>.4s, v31.4s
    ushl v<ushl_14>.2d, v<low_coefficients_12>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_15>.2d, v<high_coefficients_13>.2d, v<pair_shifts_1>.2d
    addp v<addp_16>.2d, v<ushl_14>.2d, v<ushl_15>.2d
    umov x<low_group_17>, v<addp_16>.d[0]
    umov x<high_group_18>, v<addp_16>.d[1]
    add x<low_group_17>, x<low_group_17>, x<carry_2>
    add x<high_group_18>, x<high_group_18>, x<low_group_17>, lsr #32
    lsr x<carry_2>, x<high_group_18>, #32
    and x<low_group_17>, x<low_group_17>, #0xffffffff
    orr x<low_group_17>, x<low_group_17>, x<high_group_18>, lsl #32
    str x<low_group_17>, [x0, #0]
    ldr q<residue0_19>, [x3, #528]
    ldr q<residue1_20>, [x8, #528]
    sub v<sub_21>.4s, v<residue1_20>.4s, v<residue0_19>.4s
    mul v<mul_22>.4s, v<sub_21>.4s, v29.4s
    sqrdmulh v<sqrdmulh_23>.4s, v<sub_21>.4s, v30.4s
    mls v<mul_22>.4s, v<sqrdmulh_23>.4s, v28.4s
    sshr v<sign_24>.4s, v<mul_22>.4s, #31
    and v<and_25>.16b, v<sign_24>.16b, v28.16b
    add v<add_26>.4s, v<mul_22>.4s, v<and_25>.4s
    ext v<residue_high_27>.16b, v<residue0_19>.16b, v<residue0_19>.16b, #8
    uxtl v<low_coefficients_28>.2d, v<residue0_19>.2s
    uxtl v<high_coefficients_29>.2d, v<residue_high_27>.2s
    umlal v<low_coefficients_28>.2d, v<add_26>.2s, v31.2s
    umlal2 v<high_coefficients_29>.2d, v<add_26>.4s, v31.4s
    ushl v<ushl_30>.2d, v<low_coefficients_28>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_31>.2d, v<high_coefficients_29>.2d, v<pair_shifts_1>.2d
    addp v<addp_32>.2d, v<ushl_30>.2d, v<ushl_31>.2d
    umov x<low_group_33>, v<addp_32>.d[0]
    umov x<high_group_34>, v<addp_32>.d[1]
    add x<low_group_33>, x<low_group_33>, x<carry_2>
    add x<high_group_34>, x<high_group_34>, x<low_group_33>, lsr #32
    lsr x<carry_2>, x<high_group_34>, #32
    and x<low_group_33>, x<low_group_33>, #0xffffffff
    orr x<low_group_33>, x<low_group_33>, x<high_group_34>, lsl #32
    str x<low_group_33>, [x0, #8]
    ldr q<residue0_35>, [x3, #544]
    ldr q<residue1_36>, [x8, #544]
    sub v<sub_37>.4s, v<residue1_36>.4s, v<residue0_35>.4s
    mul v<mul_38>.4s, v<sub_37>.4s, v29.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<sub_37>.4s, v30.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    sshr v<sign_40>.4s, v<mul_38>.4s, #31
    and v<and_41>.16b, v<sign_40>.16b, v28.16b
    add v<add_42>.4s, v<mul_38>.4s, v<and_41>.4s
    ext v<residue_high_43>.16b, v<residue0_35>.16b, v<residue0_35>.16b, #8
    uxtl v<low_coefficients_44>.2d, v<residue0_35>.2s
    uxtl v<high_coefficients_45>.2d, v<residue_high_43>.2s
    umlal v<low_coefficients_44>.2d, v<add_42>.2s, v31.2s
    umlal2 v<high_coefficients_45>.2d, v<add_42>.4s, v31.4s
    ushl v<ushl_46>.2d, v<low_coefficients_44>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_47>.2d, v<high_coefficients_45>.2d, v<pair_shifts_1>.2d
    addp v<addp_48>.2d, v<ushl_46>.2d, v<ushl_47>.2d
    umov x<low_group_49>, v<addp_48>.d[0]
    umov x<high_group_50>, v<addp_48>.d[1]
    add x<low_group_49>, x<low_group_49>, x<carry_2>
    add x<high_group_50>, x<high_group_50>, x<low_group_49>, lsr #32
    lsr x<carry_2>, x<high_group_50>, #32
    and x<low_group_49>, x<low_group_49>, #0xffffffff
    orr x<low_group_49>, x<low_group_49>, x<high_group_50>, lsl #32
    str x<low_group_49>, [x0, #16]
    ldr q<residue0_51>, [x3, #560]
    ldr q<residue1_52>, [x8, #560]
    sub v<sub_53>.4s, v<residue1_52>.4s, v<residue0_51>.4s
    mul v<mul_54>.4s, v<sub_53>.4s, v29.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_53>.4s, v30.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    sshr v<sign_56>.4s, v<mul_54>.4s, #31
    and v<and_57>.16b, v<sign_56>.16b, v28.16b
    add v<add_58>.4s, v<mul_54>.4s, v<and_57>.4s
    ext v<residue_high_59>.16b, v<residue0_51>.16b, v<residue0_51>.16b, #8
    uxtl v<low_coefficients_60>.2d, v<residue0_51>.2s
    uxtl v<high_coefficients_61>.2d, v<residue_high_59>.2s
    umlal v<low_coefficients_60>.2d, v<add_58>.2s, v31.2s
    umlal2 v<high_coefficients_61>.2d, v<add_58>.4s, v31.4s
    ushl v<ushl_62>.2d, v<low_coefficients_60>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_63>.2d, v<high_coefficients_61>.2d, v<pair_shifts_1>.2d
    addp v<addp_64>.2d, v<ushl_62>.2d, v<ushl_63>.2d
    umov x<low_group_65>, v<addp_64>.d[0]
    umov x<high_group_66>, v<addp_64>.d[1]
    add x<low_group_65>, x<low_group_65>, x<carry_2>
    add x<high_group_66>, x<high_group_66>, x<low_group_65>, lsr #32
    lsr x<carry_2>, x<high_group_66>, #32
    and x<low_group_65>, x<low_group_65>, #0xffffffff
    orr x<low_group_65>, x<low_group_65>, x<high_group_66>, lsl #32
    str x<low_group_65>, [x0, #24]
    ldr q<residue0_67>, [x3, #576]
    ldr q<residue1_68>, [x8, #576]
    sub v<sub_69>.4s, v<residue1_68>.4s, v<residue0_67>.4s
    mul v<mul_70>.4s, v<sub_69>.4s, v29.4s
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_69>.4s, v30.4s
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    sshr v<sign_72>.4s, v<mul_70>.4s, #31
    and v<and_73>.16b, v<sign_72>.16b, v28.16b
    add v<add_74>.4s, v<mul_70>.4s, v<and_73>.4s
    ext v<residue_high_75>.16b, v<residue0_67>.16b, v<residue0_67>.16b, #8
    uxtl v<low_coefficients_76>.2d, v<residue0_67>.2s
    uxtl v<high_coefficients_77>.2d, v<residue_high_75>.2s
    umlal v<low_coefficients_76>.2d, v<add_74>.2s, v31.2s
    umlal2 v<high_coefficients_77>.2d, v<add_74>.4s, v31.4s
    ushl v<ushl_78>.2d, v<low_coefficients_76>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_79>.2d, v<high_coefficients_77>.2d, v<pair_shifts_1>.2d
    addp v<addp_80>.2d, v<ushl_78>.2d, v<ushl_79>.2d
    umov x<low_group_81>, v<addp_80>.d[0]
    umov x<high_group_82>, v<addp_80>.d[1]
    add x<low_group_81>, x<low_group_81>, x<carry_2>
    add x<high_group_82>, x<high_group_82>, x<low_group_81>, lsr #32
    lsr x<carry_2>, x<high_group_82>, #32
    and x<low_group_81>, x<low_group_81>, #0xffffffff
    orr x<low_group_81>, x<low_group_81>, x<high_group_82>, lsl #32
    str x<low_group_81>, [x0, #32]
    ldr q<residue0_83>, [x3, #592]
    ldr q<residue1_84>, [x8, #592]
    sub v<sub_85>.4s, v<residue1_84>.4s, v<residue0_83>.4s
    mul v<mul_86>.4s, v<sub_85>.4s, v29.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<sub_85>.4s, v30.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    sshr v<sign_88>.4s, v<mul_86>.4s, #31
    and v<and_89>.16b, v<sign_88>.16b, v28.16b
    add v<add_90>.4s, v<mul_86>.4s, v<and_89>.4s
    ext v<residue_high_91>.16b, v<residue0_83>.16b, v<residue0_83>.16b, #8
    uxtl v<low_coefficients_92>.2d, v<residue0_83>.2s
    uxtl v<high_coefficients_93>.2d, v<residue_high_91>.2s
    umlal v<low_coefficients_92>.2d, v<add_90>.2s, v31.2s
    umlal2 v<high_coefficients_93>.2d, v<add_90>.4s, v31.4s
    ushl v<ushl_94>.2d, v<low_coefficients_92>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_95>.2d, v<high_coefficients_93>.2d, v<pair_shifts_1>.2d
    addp v<addp_96>.2d, v<ushl_94>.2d, v<ushl_95>.2d
    umov x<low_group_97>, v<addp_96>.d[0]
    umov x<high_group_98>, v<addp_96>.d[1]
    add x<low_group_97>, x<low_group_97>, x<carry_2>
    add x<high_group_98>, x<high_group_98>, x<low_group_97>, lsr #32
    lsr x<carry_2>, x<high_group_98>, #32
    and x<low_group_97>, x<low_group_97>, #0xffffffff
    orr x<low_group_97>, x<low_group_97>, x<high_group_98>, lsl #32
    str x<low_group_97>, [x0, #40]
    ldr q<residue0_99>, [x3, #608]
    ldr q<residue1_100>, [x8, #608]
    sub v<sub_101>.4s, v<residue1_100>.4s, v<residue0_99>.4s
    mul v<mul_102>.4s, v<sub_101>.4s, v29.4s
    sqrdmulh v<sqrdmulh_103>.4s, v<sub_101>.4s, v30.4s
    mls v<mul_102>.4s, v<sqrdmulh_103>.4s, v28.4s
    sshr v<sign_104>.4s, v<mul_102>.4s, #31
    and v<and_105>.16b, v<sign_104>.16b, v28.16b
    add v<add_106>.4s, v<mul_102>.4s, v<and_105>.4s
    ext v<residue_high_107>.16b, v<residue0_99>.16b, v<residue0_99>.16b, #8
    uxtl v<low_coefficients_108>.2d, v<residue0_99>.2s
    uxtl v<high_coefficients_109>.2d, v<residue_high_107>.2s
    umlal v<low_coefficients_108>.2d, v<add_106>.2s, v31.2s
    umlal2 v<high_coefficients_109>.2d, v<add_106>.4s, v31.4s
    ushl v<ushl_110>.2d, v<low_coefficients_108>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_111>.2d, v<high_coefficients_109>.2d, v<pair_shifts_1>.2d
    addp v<addp_112>.2d, v<ushl_110>.2d, v<ushl_111>.2d
    umov x<low_group_113>, v<addp_112>.d[0]
    umov x<high_group_114>, v<addp_112>.d[1]
    add x<low_group_113>, x<low_group_113>, x<carry_2>
    add x<high_group_114>, x<high_group_114>, x<low_group_113>, lsr #32
    lsr x<carry_2>, x<high_group_114>, #32
    and x<low_group_113>, x<low_group_113>, #0xffffffff
    orr x<low_group_113>, x<low_group_113>, x<high_group_114>, lsl #32
    str x<low_group_113>, [x0, #48]
    ldr q<residue0_115>, [x3, #624]
    ldr q<residue1_116>, [x8, #624]
    sub v<sub_117>.4s, v<residue1_116>.4s, v<residue0_115>.4s
    mul v<mul_118>.4s, v<sub_117>.4s, v29.4s
    sqrdmulh v<sqrdmulh_119>.4s, v<sub_117>.4s, v30.4s
    mls v<mul_118>.4s, v<sqrdmulh_119>.4s, v28.4s
    sshr v<sign_120>.4s, v<mul_118>.4s, #31
    and v<and_121>.16b, v<sign_120>.16b, v28.16b
    add v<add_122>.4s, v<mul_118>.4s, v<and_121>.4s
    ext v<residue_high_123>.16b, v<residue0_115>.16b, v<residue0_115>.16b, #8
    uxtl v<low_coefficients_124>.2d, v<residue0_115>.2s
    uxtl v<high_coefficients_125>.2d, v<residue_high_123>.2s
    umlal v<low_coefficients_124>.2d, v<add_122>.2s, v31.2s
    umlal2 v<high_coefficients_125>.2d, v<add_122>.4s, v31.4s
    ushl v<ushl_126>.2d, v<low_coefficients_124>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_127>.2d, v<high_coefficients_125>.2d, v<pair_shifts_1>.2d
    addp v<addp_128>.2d, v<ushl_126>.2d, v<ushl_127>.2d
    umov x<low_group_129>, v<addp_128>.d[0]
    umov x<high_group_130>, v<addp_128>.d[1]
    add x<low_group_129>, x<low_group_129>, x<carry_2>
    add x<high_group_130>, x<high_group_130>, x<low_group_129>, lsr #32
    lsr x<carry_2>, x<high_group_130>, #32
    and x<low_group_129>, x<low_group_129>, #0xffffffff
    orr x<low_group_129>, x<low_group_129>, x<high_group_130>, lsl #32
    str x<low_group_129>, [x0, #56]
    ldr q<residue0_131>, [x3, #640]
    ldr q<residue1_132>, [x8, #640]
    sub v<sub_133>.4s, v<residue1_132>.4s, v<residue0_131>.4s
    mul v<mul_134>.4s, v<sub_133>.4s, v29.4s
    sqrdmulh v<sqrdmulh_135>.4s, v<sub_133>.4s, v30.4s
    mls v<mul_134>.4s, v<sqrdmulh_135>.4s, v28.4s
    sshr v<sign_136>.4s, v<mul_134>.4s, #31
    and v<and_137>.16b, v<sign_136>.16b, v28.16b
    add v<add_138>.4s, v<mul_134>.4s, v<and_137>.4s
    ext v<residue_high_139>.16b, v<residue0_131>.16b, v<residue0_131>.16b, #8
    uxtl v<low_coefficients_140>.2d, v<residue0_131>.2s
    uxtl v<high_coefficients_141>.2d, v<residue_high_139>.2s
    umlal v<low_coefficients_140>.2d, v<add_138>.2s, v31.2s
    umlal2 v<high_coefficients_141>.2d, v<add_138>.4s, v31.4s
    ushl v<ushl_142>.2d, v<low_coefficients_140>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_143>.2d, v<high_coefficients_141>.2d, v<pair_shifts_1>.2d
    addp v<addp_144>.2d, v<ushl_142>.2d, v<ushl_143>.2d
    umov x<low_group_145>, v<addp_144>.d[0]
    umov x<high_group_146>, v<addp_144>.d[1]
    add x<low_group_145>, x<low_group_145>, x<carry_2>
    add x<high_group_146>, x<high_group_146>, x<low_group_145>, lsr #32
    lsr x<carry_2>, x<high_group_146>, #32
    and x<low_group_145>, x<low_group_145>, #0xffffffff
    orr x<low_group_145>, x<low_group_145>, x<high_group_146>, lsl #32
    str x<low_group_145>, [x0, #64]
    ldr q<residue0_147>, [x3, #656]
    ldr q<residue1_148>, [x8, #656]
    sub v<sub_149>.4s, v<residue1_148>.4s, v<residue0_147>.4s
    mul v<mul_150>.4s, v<sub_149>.4s, v29.4s
    sqrdmulh v<sqrdmulh_151>.4s, v<sub_149>.4s, v30.4s
    mls v<mul_150>.4s, v<sqrdmulh_151>.4s, v28.4s
    sshr v<sign_152>.4s, v<mul_150>.4s, #31
    and v<and_153>.16b, v<sign_152>.16b, v28.16b
    add v<add_154>.4s, v<mul_150>.4s, v<and_153>.4s
    ext v<residue_high_155>.16b, v<residue0_147>.16b, v<residue0_147>.16b, #8
    uxtl v<low_coefficients_156>.2d, v<residue0_147>.2s
    uxtl v<high_coefficients_157>.2d, v<residue_high_155>.2s
    umlal v<low_coefficients_156>.2d, v<add_154>.2s, v31.2s
    umlal2 v<high_coefficients_157>.2d, v<add_154>.4s, v31.4s
    ushl v<ushl_158>.2d, v<low_coefficients_156>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_159>.2d, v<high_coefficients_157>.2d, v<pair_shifts_1>.2d
    addp v<addp_160>.2d, v<ushl_158>.2d, v<ushl_159>.2d
    umov x<low_group_161>, v<addp_160>.d[0]
    umov x<high_group_162>, v<addp_160>.d[1]
    add x<low_group_161>, x<low_group_161>, x<carry_2>
    add x<high_group_162>, x<high_group_162>, x<low_group_161>, lsr #32
    lsr x<carry_2>, x<high_group_162>, #32
    and x<low_group_161>, x<low_group_161>, #0xffffffff
    orr x<low_group_161>, x<low_group_161>, x<high_group_162>, lsl #32
    str x<low_group_161>, [x0, #72]
    ldr q<residue0_163>, [x3, #672]
    ldr q<residue1_164>, [x8, #672]
    sub v<sub_165>.4s, v<residue1_164>.4s, v<residue0_163>.4s
    mul v<mul_166>.4s, v<sub_165>.4s, v29.4s
    sqrdmulh v<sqrdmulh_167>.4s, v<sub_165>.4s, v30.4s
    mls v<mul_166>.4s, v<sqrdmulh_167>.4s, v28.4s
    sshr v<sign_168>.4s, v<mul_166>.4s, #31
    and v<and_169>.16b, v<sign_168>.16b, v28.16b
    add v<add_170>.4s, v<mul_166>.4s, v<and_169>.4s
    ext v<residue_high_171>.16b, v<residue0_163>.16b, v<residue0_163>.16b, #8
    uxtl v<low_coefficients_172>.2d, v<residue0_163>.2s
    uxtl v<high_coefficients_173>.2d, v<residue_high_171>.2s
    umlal v<low_coefficients_172>.2d, v<add_170>.2s, v31.2s
    umlal2 v<high_coefficients_173>.2d, v<add_170>.4s, v31.4s
    ushl v<ushl_174>.2d, v<low_coefficients_172>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_175>.2d, v<high_coefficients_173>.2d, v<pair_shifts_1>.2d
    addp v<addp_176>.2d, v<ushl_174>.2d, v<ushl_175>.2d
    umov x<low_group_177>, v<addp_176>.d[0]
    umov x<high_group_178>, v<addp_176>.d[1]
    add x<low_group_177>, x<low_group_177>, x<carry_2>
    add x<high_group_178>, x<high_group_178>, x<low_group_177>, lsr #32
    lsr x<carry_2>, x<high_group_178>, #32
    and x<low_group_177>, x<low_group_177>, #0xffffffff
    orr x<low_group_177>, x<low_group_177>, x<high_group_178>, lsl #32
    str x<low_group_177>, [x0, #80]
    ldr q<residue0_179>, [x3, #688]
    ldr q<residue1_180>, [x8, #688]
    sub v<sub_181>.4s, v<residue1_180>.4s, v<residue0_179>.4s
    mul v<mul_182>.4s, v<sub_181>.4s, v29.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<sub_181>.4s, v30.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    sshr v<sign_184>.4s, v<mul_182>.4s, #31
    and v<and_185>.16b, v<sign_184>.16b, v28.16b
    add v<add_186>.4s, v<mul_182>.4s, v<and_185>.4s
    ext v<residue_high_187>.16b, v<residue0_179>.16b, v<residue0_179>.16b, #8
    uxtl v<low_coefficients_188>.2d, v<residue0_179>.2s
    uxtl v<high_coefficients_189>.2d, v<residue_high_187>.2s
    umlal v<low_coefficients_188>.2d, v<add_186>.2s, v31.2s
    umlal2 v<high_coefficients_189>.2d, v<add_186>.4s, v31.4s
    ushl v<ushl_190>.2d, v<low_coefficients_188>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_191>.2d, v<high_coefficients_189>.2d, v<pair_shifts_1>.2d
    addp v<addp_192>.2d, v<ushl_190>.2d, v<ushl_191>.2d
    umov x<low_group_193>, v<addp_192>.d[0]
    umov x<high_group_194>, v<addp_192>.d[1]
    add x<low_group_193>, x<low_group_193>, x<carry_2>
    add x<high_group_194>, x<high_group_194>, x<low_group_193>, lsr #32
    lsr x<carry_2>, x<high_group_194>, #32
    and x<low_group_193>, x<low_group_193>, #0xffffffff
    orr x<low_group_193>, x<low_group_193>, x<high_group_194>, lsl #32
    str x<low_group_193>, [x0, #88]
    ldr q<residue0_195>, [x3, #704]
    ldr q<residue1_196>, [x8, #704]
    sub v<sub_197>.4s, v<residue1_196>.4s, v<residue0_195>.4s
    mul v<mul_198>.4s, v<sub_197>.4s, v29.4s
    sqrdmulh v<sqrdmulh_199>.4s, v<sub_197>.4s, v30.4s
    mls v<mul_198>.4s, v<sqrdmulh_199>.4s, v28.4s
    sshr v<sign_200>.4s, v<mul_198>.4s, #31
    and v<and_201>.16b, v<sign_200>.16b, v28.16b
    add v<add_202>.4s, v<mul_198>.4s, v<and_201>.4s
    ext v<residue_high_203>.16b, v<residue0_195>.16b, v<residue0_195>.16b, #8
    uxtl v<low_coefficients_204>.2d, v<residue0_195>.2s
    uxtl v<high_coefficients_205>.2d, v<residue_high_203>.2s
    umlal v<low_coefficients_204>.2d, v<add_202>.2s, v31.2s
    umlal2 v<high_coefficients_205>.2d, v<add_202>.4s, v31.4s
    ushl v<ushl_206>.2d, v<low_coefficients_204>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_207>.2d, v<high_coefficients_205>.2d, v<pair_shifts_1>.2d
    addp v<addp_208>.2d, v<ushl_206>.2d, v<ushl_207>.2d
    umov x<low_group_209>, v<addp_208>.d[0]
    umov x<high_group_210>, v<addp_208>.d[1]
    add x<low_group_209>, x<low_group_209>, x<carry_2>
    add x<high_group_210>, x<high_group_210>, x<low_group_209>, lsr #32
    lsr x<carry_2>, x<high_group_210>, #32
    and x<low_group_209>, x<low_group_209>, #0xffffffff
    orr x<low_group_209>, x<low_group_209>, x<high_group_210>, lsl #32
    str x<low_group_209>, [x0, #96]
    ldr q<residue0_211>, [x3, #720]
    ldr q<residue1_212>, [x8, #720]
    sub v<sub_213>.4s, v<residue1_212>.4s, v<residue0_211>.4s
    mul v<mul_214>.4s, v<sub_213>.4s, v29.4s
    sqrdmulh v<sqrdmulh_215>.4s, v<sub_213>.4s, v30.4s
    mls v<mul_214>.4s, v<sqrdmulh_215>.4s, v28.4s
    sshr v<sign_216>.4s, v<mul_214>.4s, #31
    and v<and_217>.16b, v<sign_216>.16b, v28.16b
    add v<add_218>.4s, v<mul_214>.4s, v<and_217>.4s
    ext v<residue_high_219>.16b, v<residue0_211>.16b, v<residue0_211>.16b, #8
    uxtl v<low_coefficients_220>.2d, v<residue0_211>.2s
    uxtl v<high_coefficients_221>.2d, v<residue_high_219>.2s
    umlal v<low_coefficients_220>.2d, v<add_218>.2s, v31.2s
    umlal2 v<high_coefficients_221>.2d, v<add_218>.4s, v31.4s
    ushl v<ushl_222>.2d, v<low_coefficients_220>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_223>.2d, v<high_coefficients_221>.2d, v<pair_shifts_1>.2d
    addp v<addp_224>.2d, v<ushl_222>.2d, v<ushl_223>.2d
    umov x<low_group_225>, v<addp_224>.d[0]
    umov x<high_group_226>, v<addp_224>.d[1]
    add x<low_group_225>, x<low_group_225>, x<carry_2>
    add x<high_group_226>, x<high_group_226>, x<low_group_225>, lsr #32
    lsr x<carry_2>, x<high_group_226>, #32
    and x<low_group_225>, x<low_group_225>, #0xffffffff
    orr x<low_group_225>, x<low_group_225>, x<high_group_226>, lsl #32
    str x<low_group_225>, [x0, #104]
    ldr q<residue0_227>, [x3, #736]
    ldr q<residue1_228>, [x8, #736]
    sub v<sub_229>.4s, v<residue1_228>.4s, v<residue0_227>.4s
    mul v<mul_230>.4s, v<sub_229>.4s, v29.4s
    sqrdmulh v<sqrdmulh_231>.4s, v<sub_229>.4s, v30.4s
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    sshr v<sign_232>.4s, v<mul_230>.4s, #31
    and v<and_233>.16b, v<sign_232>.16b, v28.16b
    add v<add_234>.4s, v<mul_230>.4s, v<and_233>.4s
    ext v<residue_high_235>.16b, v<residue0_227>.16b, v<residue0_227>.16b, #8
    uxtl v<low_coefficients_236>.2d, v<residue0_227>.2s
    uxtl v<high_coefficients_237>.2d, v<residue_high_235>.2s
    umlal v<low_coefficients_236>.2d, v<add_234>.2s, v31.2s
    umlal2 v<high_coefficients_237>.2d, v<add_234>.4s, v31.4s
    ushl v<ushl_238>.2d, v<low_coefficients_236>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_239>.2d, v<high_coefficients_237>.2d, v<pair_shifts_1>.2d
    addp v<addp_240>.2d, v<ushl_238>.2d, v<ushl_239>.2d
    umov x<low_group_241>, v<addp_240>.d[0]
    umov x<high_group_242>, v<addp_240>.d[1]
    add x<low_group_241>, x<low_group_241>, x<carry_2>
    add x<high_group_242>, x<high_group_242>, x<low_group_241>, lsr #32
    lsr x<carry_2>, x<high_group_242>, #32
    and x<low_group_241>, x<low_group_241>, #0xffffffff
    orr x<low_group_241>, x<low_group_241>, x<high_group_242>, lsl #32
    str x<low_group_241>, [x0, #112]
    ldr q<residue0_243>, [x3, #752]
    ldr q<residue1_244>, [x8, #752]
    sub v<sub_245>.4s, v<residue1_244>.4s, v<residue0_243>.4s
    mul v<mul_246>.4s, v<sub_245>.4s, v29.4s
    sqrdmulh v<sqrdmulh_247>.4s, v<sub_245>.4s, v30.4s
    mls v<mul_246>.4s, v<sqrdmulh_247>.4s, v28.4s
    sshr v<sign_248>.4s, v<mul_246>.4s, #31
    and v<and_249>.16b, v<sign_248>.16b, v28.16b
    add v<add_250>.4s, v<mul_246>.4s, v<and_249>.4s
    ext v<residue_high_251>.16b, v<residue0_243>.16b, v<residue0_243>.16b, #8
    uxtl v<low_coefficients_252>.2d, v<residue0_243>.2s
    uxtl v<high_coefficients_253>.2d, v<residue_high_251>.2s
    umlal v<low_coefficients_252>.2d, v<add_250>.2s, v31.2s
    umlal2 v<high_coefficients_253>.2d, v<add_250>.4s, v31.4s
    ushl v<ushl_254>.2d, v<low_coefficients_252>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_255>.2d, v<high_coefficients_253>.2d, v<pair_shifts_1>.2d
    addp v<addp_256>.2d, v<ushl_254>.2d, v<ushl_255>.2d
    umov x<low_group_257>, v<addp_256>.d[0]
    umov x<high_group_258>, v<addp_256>.d[1]
    add x<low_group_257>, x<low_group_257>, x<carry_2>
    add x<high_group_258>, x<high_group_258>, x<low_group_257>, lsr #32
    lsr x<carry_2>, x<high_group_258>, #32
    and x<low_group_257>, x<low_group_257>, #0xffffffff
    orr x<low_group_257>, x<low_group_257>, x<high_group_258>, lsl #32
    str x<low_group_257>, [x0, #120]
    ldr q<residue0_259>, [x3, #768]
    ldr q<residue1_260>, [x8, #768]
    sub v<sub_261>.4s, v<residue1_260>.4s, v<residue0_259>.4s
    mul v<mul_262>.4s, v<sub_261>.4s, v29.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_261>.4s, v30.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    sshr v<sign_264>.4s, v<mul_262>.4s, #31
    and v<and_265>.16b, v<sign_264>.16b, v28.16b
    add v<add_266>.4s, v<mul_262>.4s, v<and_265>.4s
    ext v<residue_high_267>.16b, v<residue0_259>.16b, v<residue0_259>.16b, #8
    uxtl v<low_coefficients_268>.2d, v<residue0_259>.2s
    uxtl v<high_coefficients_269>.2d, v<residue_high_267>.2s
    umlal v<low_coefficients_268>.2d, v<add_266>.2s, v31.2s
    umlal2 v<high_coefficients_269>.2d, v<add_266>.4s, v31.4s
    ushl v<ushl_270>.2d, v<low_coefficients_268>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_271>.2d, v<high_coefficients_269>.2d, v<pair_shifts_1>.2d
    addp v<addp_272>.2d, v<ushl_270>.2d, v<ushl_271>.2d
    umov x<low_group_273>, v<addp_272>.d[0]
    umov x<high_group_274>, v<addp_272>.d[1]
    add x<low_group_273>, x<low_group_273>, x<carry_2>
    add x<high_group_274>, x<high_group_274>, x<low_group_273>, lsr #32
    lsr x<carry_2>, x<high_group_274>, #32
    and x<low_group_273>, x<low_group_273>, #0xffffffff
    orr x<low_group_273>, x<low_group_273>, x<high_group_274>, lsl #32
    str x<low_group_273>, [x0, #128]
    ldr q<residue0_275>, [x3, #784]
    ldr q<residue1_276>, [x8, #784]
    sub v<sub_277>.4s, v<residue1_276>.4s, v<residue0_275>.4s
    mul v<mul_278>.4s, v<sub_277>.4s, v29.4s
    sqrdmulh v<sqrdmulh_279>.4s, v<sub_277>.4s, v30.4s
    mls v<mul_278>.4s, v<sqrdmulh_279>.4s, v28.4s
    sshr v<sign_280>.4s, v<mul_278>.4s, #31
    and v<and_281>.16b, v<sign_280>.16b, v28.16b
    add v<add_282>.4s, v<mul_278>.4s, v<and_281>.4s
    ext v<residue_high_283>.16b, v<residue0_275>.16b, v<residue0_275>.16b, #8
    uxtl v<low_coefficients_284>.2d, v<residue0_275>.2s
    uxtl v<high_coefficients_285>.2d, v<residue_high_283>.2s
    umlal v<low_coefficients_284>.2d, v<add_282>.2s, v31.2s
    umlal2 v<high_coefficients_285>.2d, v<add_282>.4s, v31.4s
    ushl v<ushl_286>.2d, v<low_coefficients_284>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_287>.2d, v<high_coefficients_285>.2d, v<pair_shifts_1>.2d
    addp v<addp_288>.2d, v<ushl_286>.2d, v<ushl_287>.2d
    umov x<low_group_289>, v<addp_288>.d[0]
    umov x<high_group_290>, v<addp_288>.d[1]
    add x<low_group_289>, x<low_group_289>, x<carry_2>
    add x<high_group_290>, x<high_group_290>, x<low_group_289>, lsr #32
    lsr x<carry_2>, x<high_group_290>, #32
    and x<low_group_289>, x<low_group_289>, #0xffffffff
    orr x<low_group_289>, x<low_group_289>, x<high_group_290>, lsl #32
    str x<low_group_289>, [x0, #136]
    ldr q<residue0_291>, [x3, #800]
    ldr q<residue1_292>, [x8, #800]
    sub v<sub_293>.4s, v<residue1_292>.4s, v<residue0_291>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v29.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v30.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    sshr v<sign_296>.4s, v<mul_294>.4s, #31
    and v<and_297>.16b, v<sign_296>.16b, v28.16b
    add v<add_298>.4s, v<mul_294>.4s, v<and_297>.4s
    ext v<residue_high_299>.16b, v<residue0_291>.16b, v<residue0_291>.16b, #8
    uxtl v<low_coefficients_300>.2d, v<residue0_291>.2s
    uxtl v<high_coefficients_301>.2d, v<residue_high_299>.2s
    umlal v<low_coefficients_300>.2d, v<add_298>.2s, v31.2s
    umlal2 v<high_coefficients_301>.2d, v<add_298>.4s, v31.4s
    ushl v<ushl_302>.2d, v<low_coefficients_300>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_303>.2d, v<high_coefficients_301>.2d, v<pair_shifts_1>.2d
    addp v<addp_304>.2d, v<ushl_302>.2d, v<ushl_303>.2d
    umov x<low_group_305>, v<addp_304>.d[0]
    umov x<high_group_306>, v<addp_304>.d[1]
    add x<low_group_305>, x<low_group_305>, x<carry_2>
    add x<high_group_306>, x<high_group_306>, x<low_group_305>, lsr #32
    lsr x<carry_2>, x<high_group_306>, #32
    and x<low_group_305>, x<low_group_305>, #0xffffffff
    orr x<low_group_305>, x<low_group_305>, x<high_group_306>, lsl #32
    str x<low_group_305>, [x0, #144]
    ldr q<residue0_307>, [x3, #816]
    ldr q<residue1_308>, [x8, #816]
    sub v<sub_309>.4s, v<residue1_308>.4s, v<residue0_307>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v29.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v30.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    sshr v<sign_312>.4s, v<mul_310>.4s, #31
    and v<and_313>.16b, v<sign_312>.16b, v28.16b
    add v<add_314>.4s, v<mul_310>.4s, v<and_313>.4s
    ext v<residue_high_315>.16b, v<residue0_307>.16b, v<residue0_307>.16b, #8
    uxtl v<low_coefficients_316>.2d, v<residue0_307>.2s
    uxtl v<high_coefficients_317>.2d, v<residue_high_315>.2s
    umlal v<low_coefficients_316>.2d, v<add_314>.2s, v31.2s
    umlal2 v<high_coefficients_317>.2d, v<add_314>.4s, v31.4s
    ushl v<ushl_318>.2d, v<low_coefficients_316>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_319>.2d, v<high_coefficients_317>.2d, v<pair_shifts_1>.2d
    addp v<addp_320>.2d, v<ushl_318>.2d, v<ushl_319>.2d
    umov x<low_group_321>, v<addp_320>.d[0]
    umov x<high_group_322>, v<addp_320>.d[1]
    add x<low_group_321>, x<low_group_321>, x<carry_2>
    add x<high_group_322>, x<high_group_322>, x<low_group_321>, lsr #32
    lsr x<carry_2>, x<high_group_322>, #32
    and x<low_group_321>, x<low_group_321>, #0xffffffff
    orr x<low_group_321>, x<low_group_321>, x<high_group_322>, lsl #32
    str x<low_group_321>, [x0, #152]
    ldr q<residue0_323>, [x3, #832]
    ldr q<residue1_324>, [x8, #832]
    sub v<sub_325>.4s, v<residue1_324>.4s, v<residue0_323>.4s
    mul v<mul_326>.4s, v<sub_325>.4s, v29.4s
    sqrdmulh v<sqrdmulh_327>.4s, v<sub_325>.4s, v30.4s
    mls v<mul_326>.4s, v<sqrdmulh_327>.4s, v28.4s
    sshr v<sign_328>.4s, v<mul_326>.4s, #31
    and v<and_329>.16b, v<sign_328>.16b, v28.16b
    add v<add_330>.4s, v<mul_326>.4s, v<and_329>.4s
    ext v<residue_high_331>.16b, v<residue0_323>.16b, v<residue0_323>.16b, #8
    uxtl v<low_coefficients_332>.2d, v<residue0_323>.2s
    uxtl v<high_coefficients_333>.2d, v<residue_high_331>.2s
    umlal v<low_coefficients_332>.2d, v<add_330>.2s, v31.2s
    umlal2 v<high_coefficients_333>.2d, v<add_330>.4s, v31.4s
    ushl v<ushl_334>.2d, v<low_coefficients_332>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_335>.2d, v<high_coefficients_333>.2d, v<pair_shifts_1>.2d
    addp v<addp_336>.2d, v<ushl_334>.2d, v<ushl_335>.2d
    umov x<low_group_337>, v<addp_336>.d[0]
    umov x<high_group_338>, v<addp_336>.d[1]
    add x<low_group_337>, x<low_group_337>, x<carry_2>
    add x<high_group_338>, x<high_group_338>, x<low_group_337>, lsr #32
    lsr x<carry_2>, x<high_group_338>, #32
    and x<low_group_337>, x<low_group_337>, #0xffffffff
    orr x<low_group_337>, x<low_group_337>, x<high_group_338>, lsl #32
    str x<low_group_337>, [x0, #160]
    ldr q<residue0_339>, [x3, #848]
    ldr q<residue1_340>, [x8, #848]
    sub v<sub_341>.4s, v<residue1_340>.4s, v<residue0_339>.4s
    mul v<mul_342>.4s, v<sub_341>.4s, v29.4s
    sqrdmulh v<sqrdmulh_343>.4s, v<sub_341>.4s, v30.4s
    mls v<mul_342>.4s, v<sqrdmulh_343>.4s, v28.4s
    sshr v<sign_344>.4s, v<mul_342>.4s, #31
    and v<and_345>.16b, v<sign_344>.16b, v28.16b
    add v<add_346>.4s, v<mul_342>.4s, v<and_345>.4s
    ext v<residue_high_347>.16b, v<residue0_339>.16b, v<residue0_339>.16b, #8
    uxtl v<low_coefficients_348>.2d, v<residue0_339>.2s
    uxtl v<high_coefficients_349>.2d, v<residue_high_347>.2s
    umlal v<low_coefficients_348>.2d, v<add_346>.2s, v31.2s
    umlal2 v<high_coefficients_349>.2d, v<add_346>.4s, v31.4s
    ushl v<ushl_350>.2d, v<low_coefficients_348>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_351>.2d, v<high_coefficients_349>.2d, v<pair_shifts_1>.2d
    addp v<addp_352>.2d, v<ushl_350>.2d, v<ushl_351>.2d
    umov x<low_group_353>, v<addp_352>.d[0]
    umov x<high_group_354>, v<addp_352>.d[1]
    add x<low_group_353>, x<low_group_353>, x<carry_2>
    add x<high_group_354>, x<high_group_354>, x<low_group_353>, lsr #32
    lsr x<carry_2>, x<high_group_354>, #32
    and x<low_group_353>, x<low_group_353>, #0xffffffff
    orr x<low_group_353>, x<low_group_353>, x<high_group_354>, lsl #32
    str x<low_group_353>, [x0, #168]
    ldr q<residue0_355>, [x3, #864]
    ldr q<residue1_356>, [x8, #864]
    sub v<sub_357>.4s, v<residue1_356>.4s, v<residue0_355>.4s
    mul v<mul_358>.4s, v<sub_357>.4s, v29.4s
    sqrdmulh v<sqrdmulh_359>.4s, v<sub_357>.4s, v30.4s
    mls v<mul_358>.4s, v<sqrdmulh_359>.4s, v28.4s
    sshr v<sign_360>.4s, v<mul_358>.4s, #31
    and v<and_361>.16b, v<sign_360>.16b, v28.16b
    add v<add_362>.4s, v<mul_358>.4s, v<and_361>.4s
    ext v<residue_high_363>.16b, v<residue0_355>.16b, v<residue0_355>.16b, #8
    uxtl v<low_coefficients_364>.2d, v<residue0_355>.2s
    uxtl v<high_coefficients_365>.2d, v<residue_high_363>.2s
    umlal v<low_coefficients_364>.2d, v<add_362>.2s, v31.2s
    umlal2 v<high_coefficients_365>.2d, v<add_362>.4s, v31.4s
    ushl v<ushl_366>.2d, v<low_coefficients_364>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_367>.2d, v<high_coefficients_365>.2d, v<pair_shifts_1>.2d
    addp v<addp_368>.2d, v<ushl_366>.2d, v<ushl_367>.2d
    umov x<low_group_369>, v<addp_368>.d[0]
    umov x<high_group_370>, v<addp_368>.d[1]
    add x<low_group_369>, x<low_group_369>, x<carry_2>
    add x<high_group_370>, x<high_group_370>, x<low_group_369>, lsr #32
    lsr x<carry_2>, x<high_group_370>, #32
    and x<low_group_369>, x<low_group_369>, #0xffffffff
    orr x<low_group_369>, x<low_group_369>, x<high_group_370>, lsl #32
    str x<low_group_369>, [x0, #176]
    ldr q<residue0_371>, [x3, #880]
    ldr q<residue1_372>, [x8, #880]
    sub v<sub_373>.4s, v<residue1_372>.4s, v<residue0_371>.4s
    mul v<mul_374>.4s, v<sub_373>.4s, v29.4s
    sqrdmulh v<sqrdmulh_375>.4s, v<sub_373>.4s, v30.4s
    mls v<mul_374>.4s, v<sqrdmulh_375>.4s, v28.4s
    sshr v<sign_376>.4s, v<mul_374>.4s, #31
    and v<and_377>.16b, v<sign_376>.16b, v28.16b
    add v<add_378>.4s, v<mul_374>.4s, v<and_377>.4s
    ext v<residue_high_379>.16b, v<residue0_371>.16b, v<residue0_371>.16b, #8
    uxtl v<low_coefficients_380>.2d, v<residue0_371>.2s
    uxtl v<high_coefficients_381>.2d, v<residue_high_379>.2s
    umlal v<low_coefficients_380>.2d, v<add_378>.2s, v31.2s
    umlal2 v<high_coefficients_381>.2d, v<add_378>.4s, v31.4s
    ushl v<ushl_382>.2d, v<low_coefficients_380>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_383>.2d, v<high_coefficients_381>.2d, v<pair_shifts_1>.2d
    addp v<addp_384>.2d, v<ushl_382>.2d, v<ushl_383>.2d
    umov x<low_group_385>, v<addp_384>.d[0]
    umov x<high_group_386>, v<addp_384>.d[1]
    add x<low_group_385>, x<low_group_385>, x<carry_2>
    add x<high_group_386>, x<high_group_386>, x<low_group_385>, lsr #32
    lsr x<carry_2>, x<high_group_386>, #32
    and x<low_group_385>, x<low_group_385>, #0xffffffff
    orr x<low_group_385>, x<low_group_385>, x<high_group_386>, lsl #32
    str x<low_group_385>, [x0, #184]
    ldr q<residue0_387>, [x3, #896]
    ldr q<residue1_388>, [x8, #896]
    sub v<sub_389>.4s, v<residue1_388>.4s, v<residue0_387>.4s
    mul v<mul_390>.4s, v<sub_389>.4s, v29.4s
    sqrdmulh v<sqrdmulh_391>.4s, v<sub_389>.4s, v30.4s
    mls v<mul_390>.4s, v<sqrdmulh_391>.4s, v28.4s
    sshr v<sign_392>.4s, v<mul_390>.4s, #31
    and v<and_393>.16b, v<sign_392>.16b, v28.16b
    add v<add_394>.4s, v<mul_390>.4s, v<and_393>.4s
    ext v<residue_high_395>.16b, v<residue0_387>.16b, v<residue0_387>.16b, #8
    uxtl v<low_coefficients_396>.2d, v<residue0_387>.2s
    uxtl v<high_coefficients_397>.2d, v<residue_high_395>.2s
    umlal v<low_coefficients_396>.2d, v<add_394>.2s, v31.2s
    umlal2 v<high_coefficients_397>.2d, v<add_394>.4s, v31.4s
    ushl v<ushl_398>.2d, v<low_coefficients_396>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_399>.2d, v<high_coefficients_397>.2d, v<pair_shifts_1>.2d
    addp v<addp_400>.2d, v<ushl_398>.2d, v<ushl_399>.2d
    umov x<low_group_401>, v<addp_400>.d[0]
    umov x<high_group_402>, v<addp_400>.d[1]
    add x<low_group_401>, x<low_group_401>, x<carry_2>
    add x<high_group_402>, x<high_group_402>, x<low_group_401>, lsr #32
    lsr x<carry_2>, x<high_group_402>, #32
    and x<low_group_401>, x<low_group_401>, #0xffffffff
    orr x<low_group_401>, x<low_group_401>, x<high_group_402>, lsl #32
    str x<low_group_401>, [x0, #192]
    ldr q<residue0_403>, [x3, #912]
    ldr q<residue1_404>, [x8, #912]
    sub v<sub_405>.4s, v<residue1_404>.4s, v<residue0_403>.4s
    mul v<mul_406>.4s, v<sub_405>.4s, v29.4s
    sqrdmulh v<sqrdmulh_407>.4s, v<sub_405>.4s, v30.4s
    mls v<mul_406>.4s, v<sqrdmulh_407>.4s, v28.4s
    sshr v<sign_408>.4s, v<mul_406>.4s, #31
    and v<and_409>.16b, v<sign_408>.16b, v28.16b
    add v<add_410>.4s, v<mul_406>.4s, v<and_409>.4s
    ext v<residue_high_411>.16b, v<residue0_403>.16b, v<residue0_403>.16b, #8
    uxtl v<low_coefficients_412>.2d, v<residue0_403>.2s
    uxtl v<high_coefficients_413>.2d, v<residue_high_411>.2s
    umlal v<low_coefficients_412>.2d, v<add_410>.2s, v31.2s
    umlal2 v<high_coefficients_413>.2d, v<add_410>.4s, v31.4s
    ushl v<ushl_414>.2d, v<low_coefficients_412>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_415>.2d, v<high_coefficients_413>.2d, v<pair_shifts_1>.2d
    addp v<addp_416>.2d, v<ushl_414>.2d, v<ushl_415>.2d
    umov x<low_group_417>, v<addp_416>.d[0]
    umov x<high_group_418>, v<addp_416>.d[1]
    add x<low_group_417>, x<low_group_417>, x<carry_2>
    add x<high_group_418>, x<high_group_418>, x<low_group_417>, lsr #32
    lsr x<carry_2>, x<high_group_418>, #32
    and x<low_group_417>, x<low_group_417>, #0xffffffff
    orr x<low_group_417>, x<low_group_417>, x<high_group_418>, lsl #32
    str x<low_group_417>, [x0, #200]
    ldr q<residue0_419>, [x3, #928]
    ldr q<residue1_420>, [x8, #928]
    sub v<sub_421>.4s, v<residue1_420>.4s, v<residue0_419>.4s
    mul v<mul_422>.4s, v<sub_421>.4s, v29.4s
    sqrdmulh v<sqrdmulh_423>.4s, v<sub_421>.4s, v30.4s
    mls v<mul_422>.4s, v<sqrdmulh_423>.4s, v28.4s
    sshr v<sign_424>.4s, v<mul_422>.4s, #31
    and v<and_425>.16b, v<sign_424>.16b, v28.16b
    add v<add_426>.4s, v<mul_422>.4s, v<and_425>.4s
    ext v<residue_high_427>.16b, v<residue0_419>.16b, v<residue0_419>.16b, #8
    uxtl v<low_coefficients_428>.2d, v<residue0_419>.2s
    uxtl v<high_coefficients_429>.2d, v<residue_high_427>.2s
    umlal v<low_coefficients_428>.2d, v<add_426>.2s, v31.2s
    umlal2 v<high_coefficients_429>.2d, v<add_426>.4s, v31.4s
    ushl v<ushl_430>.2d, v<low_coefficients_428>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_431>.2d, v<high_coefficients_429>.2d, v<pair_shifts_1>.2d
    addp v<addp_432>.2d, v<ushl_430>.2d, v<ushl_431>.2d
    umov x<low_group_433>, v<addp_432>.d[0]
    umov x<high_group_434>, v<addp_432>.d[1]
    add x<low_group_433>, x<low_group_433>, x<carry_2>
    add x<high_group_434>, x<high_group_434>, x<low_group_433>, lsr #32
    lsr x<carry_2>, x<high_group_434>, #32
    and x<low_group_433>, x<low_group_433>, #0xffffffff
    orr x<low_group_433>, x<low_group_433>, x<high_group_434>, lsl #32
    str x<low_group_433>, [x0, #208]
    ldr q<residue0_435>, [x3, #944]
    ldr q<residue1_436>, [x8, #944]
    sub v<sub_437>.4s, v<residue1_436>.4s, v<residue0_435>.4s
    mul v<mul_438>.4s, v<sub_437>.4s, v29.4s
    sqrdmulh v<sqrdmulh_439>.4s, v<sub_437>.4s, v30.4s
    mls v<mul_438>.4s, v<sqrdmulh_439>.4s, v28.4s
    sshr v<sign_440>.4s, v<mul_438>.4s, #31
    and v<and_441>.16b, v<sign_440>.16b, v28.16b
    add v<add_442>.4s, v<mul_438>.4s, v<and_441>.4s
    ext v<residue_high_443>.16b, v<residue0_435>.16b, v<residue0_435>.16b, #8
    uxtl v<low_coefficients_444>.2d, v<residue0_435>.2s
    uxtl v<high_coefficients_445>.2d, v<residue_high_443>.2s
    umlal v<low_coefficients_444>.2d, v<add_442>.2s, v31.2s
    umlal2 v<high_coefficients_445>.2d, v<add_442>.4s, v31.4s
    ushl v<ushl_446>.2d, v<low_coefficients_444>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_447>.2d, v<high_coefficients_445>.2d, v<pair_shifts_1>.2d
    addp v<addp_448>.2d, v<ushl_446>.2d, v<ushl_447>.2d
    umov x<low_group_449>, v<addp_448>.d[0]
    umov x<high_group_450>, v<addp_448>.d[1]
    add x<low_group_449>, x<low_group_449>, x<carry_2>
    add x<high_group_450>, x<high_group_450>, x<low_group_449>, lsr #32
    lsr x<carry_2>, x<high_group_450>, #32
    and x<low_group_449>, x<low_group_449>, #0xffffffff
    orr x<low_group_449>, x<low_group_449>, x<high_group_450>, lsl #32
    str x<low_group_449>, [x0, #216]
    ldr q<residue0_451>, [x3, #960]
    ldr q<residue1_452>, [x8, #960]
    sub v<sub_453>.4s, v<residue1_452>.4s, v<residue0_451>.4s
    mul v<mul_454>.4s, v<sub_453>.4s, v29.4s
    sqrdmulh v<sqrdmulh_455>.4s, v<sub_453>.4s, v30.4s
    mls v<mul_454>.4s, v<sqrdmulh_455>.4s, v28.4s
    sshr v<sign_456>.4s, v<mul_454>.4s, #31
    and v<and_457>.16b, v<sign_456>.16b, v28.16b
    add v<add_458>.4s, v<mul_454>.4s, v<and_457>.4s
    ext v<residue_high_459>.16b, v<residue0_451>.16b, v<residue0_451>.16b, #8
    uxtl v<low_coefficients_460>.2d, v<residue0_451>.2s
    uxtl v<high_coefficients_461>.2d, v<residue_high_459>.2s
    umlal v<low_coefficients_460>.2d, v<add_458>.2s, v31.2s
    umlal2 v<high_coefficients_461>.2d, v<add_458>.4s, v31.4s
    ushl v<ushl_462>.2d, v<low_coefficients_460>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_463>.2d, v<high_coefficients_461>.2d, v<pair_shifts_1>.2d
    addp v<addp_464>.2d, v<ushl_462>.2d, v<ushl_463>.2d
    umov x<low_group_465>, v<addp_464>.d[0]
    umov x<high_group_466>, v<addp_464>.d[1]
    add x<low_group_465>, x<low_group_465>, x<carry_2>
    add x<high_group_466>, x<high_group_466>, x<low_group_465>, lsr #32
    lsr x<carry_2>, x<high_group_466>, #32
    and x<low_group_465>, x<low_group_465>, #0xffffffff
    orr x<low_group_465>, x<low_group_465>, x<high_group_466>, lsl #32
    str x<low_group_465>, [x0, #224]
    ldr q<residue0_467>, [x3, #976]
    ldr q<residue1_468>, [x8, #976]
    sub v<sub_469>.4s, v<residue1_468>.4s, v<residue0_467>.4s
    mul v<mul_470>.4s, v<sub_469>.4s, v29.4s
    sqrdmulh v<sqrdmulh_471>.4s, v<sub_469>.4s, v30.4s
    mls v<mul_470>.4s, v<sqrdmulh_471>.4s, v28.4s
    sshr v<sign_472>.4s, v<mul_470>.4s, #31
    and v<and_473>.16b, v<sign_472>.16b, v28.16b
    add v<add_474>.4s, v<mul_470>.4s, v<and_473>.4s
    ext v<residue_high_475>.16b, v<residue0_467>.16b, v<residue0_467>.16b, #8
    uxtl v<low_coefficients_476>.2d, v<residue0_467>.2s
    uxtl v<high_coefficients_477>.2d, v<residue_high_475>.2s
    umlal v<low_coefficients_476>.2d, v<add_474>.2s, v31.2s
    umlal2 v<high_coefficients_477>.2d, v<add_474>.4s, v31.4s
    ushl v<ushl_478>.2d, v<low_coefficients_476>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_479>.2d, v<high_coefficients_477>.2d, v<pair_shifts_1>.2d
    addp v<addp_480>.2d, v<ushl_478>.2d, v<ushl_479>.2d
    umov x<low_group_481>, v<addp_480>.d[0]
    umov x<high_group_482>, v<addp_480>.d[1]
    add x<low_group_481>, x<low_group_481>, x<carry_2>
    add x<high_group_482>, x<high_group_482>, x<low_group_481>, lsr #32
    lsr x<carry_2>, x<high_group_482>, #32
    and x<low_group_481>, x<low_group_481>, #0xffffffff
    orr x<low_group_481>, x<low_group_481>, x<high_group_482>, lsl #32
    str x<low_group_481>, [x0, #232]
    ldr q<residue0_483>, [x3, #992]
    ldr q<residue1_484>, [x8, #992]
    sub v<sub_485>.4s, v<residue1_484>.4s, v<residue0_483>.4s
    mul v<mul_486>.4s, v<sub_485>.4s, v29.4s
    sqrdmulh v<sqrdmulh_487>.4s, v<sub_485>.4s, v30.4s
    mls v<mul_486>.4s, v<sqrdmulh_487>.4s, v28.4s
    sshr v<sign_488>.4s, v<mul_486>.4s, #31
    and v<and_489>.16b, v<sign_488>.16b, v28.16b
    add v<add_490>.4s, v<mul_486>.4s, v<and_489>.4s
    ext v<residue_high_491>.16b, v<residue0_483>.16b, v<residue0_483>.16b, #8
    uxtl v<low_coefficients_492>.2d, v<residue0_483>.2s
    uxtl v<high_coefficients_493>.2d, v<residue_high_491>.2s
    umlal v<low_coefficients_492>.2d, v<add_490>.2s, v31.2s
    umlal2 v<high_coefficients_493>.2d, v<add_490>.4s, v31.4s
    ushl v<ushl_494>.2d, v<low_coefficients_492>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_495>.2d, v<high_coefficients_493>.2d, v<pair_shifts_1>.2d
    addp v<addp_496>.2d, v<ushl_494>.2d, v<ushl_495>.2d
    umov x<low_group_497>, v<addp_496>.d[0]
    umov x<high_group_498>, v<addp_496>.d[1]
    add x<low_group_497>, x<low_group_497>, x<carry_2>
    add x<high_group_498>, x<high_group_498>, x<low_group_497>, lsr #32
    lsr x<carry_2>, x<high_group_498>, #32
    and x<low_group_497>, x<low_group_497>, #0xffffffff
    orr x<low_group_497>, x<low_group_497>, x<high_group_498>, lsl #32
    str x<low_group_497>, [x0, #240]
    ldr q<residue0_499>, [x3, #1008]
    ldr q<residue1_500>, [x8, #1008]
    sub v<sub_501>.4s, v<residue1_500>.4s, v<residue0_499>.4s
    mul v<mul_502>.4s, v<sub_501>.4s, v29.4s
    sqrdmulh v<sqrdmulh_503>.4s, v<sub_501>.4s, v30.4s
    mls v<mul_502>.4s, v<sqrdmulh_503>.4s, v28.4s
    sshr v<sign_504>.4s, v<mul_502>.4s, #31
    and v<and_505>.16b, v<sign_504>.16b, v28.16b
    add v<add_506>.4s, v<mul_502>.4s, v<and_505>.4s
    ext v<residue_high_507>.16b, v<residue0_499>.16b, v<residue0_499>.16b, #8
    uxtl v<low_coefficients_508>.2d, v<residue0_499>.2s
    uxtl v<high_coefficients_509>.2d, v<residue_high_507>.2s
    umlal v<low_coefficients_508>.2d, v<add_506>.2s, v31.2s
    umlal2 v<high_coefficients_509>.2d, v<add_506>.4s, v31.4s
    ushl v<ushl_510>.2d, v<low_coefficients_508>.2d, v<pair_shifts_1>.2d
    ushl v<ushl_511>.2d, v<high_coefficients_509>.2d, v<pair_shifts_1>.2d
    addp v<addp_512>.2d, v<ushl_510>.2d, v<ushl_511>.2d
    umov x<low_group_513>, v<addp_512>.d[0]
    umov x<high_group_514>, v<addp_512>.d[1]
    add x<low_group_513>, x<low_group_513>, x<carry_2>
    add x<high_group_514>, x<high_group_514>, x<low_group_513>, lsr #32
    lsr x<carry_2>, x<high_group_514>, #32
    and x<low_group_513>, x<low_group_513>, #0xffffffff
    orr x<low_group_513>, x<low_group_513>, x<high_group_514>, lsl #32
    str x<low_group_513>, [x0, #248]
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
.Lmul1024_ntt_p0_forward:
    .word 1, 181844, 150772, -123497
    .word 4100, 745559688, 618164609, -506337216
    .word -249593, -141111, 170323, 234048
    .word -1023330322, -578554547, 698323633, 959595883
    .word 200600, -18988, -115888, 106346
    .word 822459214, -77850726, -475140346, 436018183
    .word 11407, 137588, -227464, 229851
    .word 46768655, 564110261, -932601509, 942388200
    .word 144421, -86456, 185568, 94167
    .word 592125534, -354469261, 760828073, 386084331
    .word -137513, 247562, 78732, 21290
    .word -563802761, 1015003230, 322800892, 87288917
    .word 222953, 230424, 109410, -117305
    .word 914106427, 944737497, 448580571, -480950040
    .word 131682, 68499, 191319, -103658
    .word 539895684, 280845632, 784407150, -424997394
    .word 101324, 257927, -181631, -177498
    .word 415428003, 1057499690, -744686388, -727741105
    .word -236241, 133582, -120721, 152100
    .word -968587174, 547685677, -494955627, 623609404
    .word -95862, -107191, -202926, 261660
    .word -393033824, -439482680, -831995805, 1072804975
    .word -172971, 117880, 196995, 202196
    .word -709180422, 483307538, 807678728, 829002808
    .word 31578, 102581, -54714, 255276
    .word 129469676, 420581698, -224327186, 1046630600
    .word 148542, -232219, -206319, -249503
    .word 609021618, -952096990, -845907092, -1022961323
    .word -12238, 121601, 118635, 259641
    .word -50175752, 498563624, 486403035, 1064527083
    .word -148330, 23649, 219586, 256989
    .word -608152419, 96960807, 900301740, 1053653893
    .word 1, 150772, -249593, 170323
    .word 4100, 618164609, -1023330322, 698323633
    .word 200600, -115888, 11407, -227464
    .word 822459214, -475140346, 46768655, -932601509
    .word 144421, 185568, -137513, 78732
    .word 592125534, 760828073, -563802761, 322800892
    .word 222953, 109410, 131682, 191319
    .word 914106427, 448580571, 539895684, 784407150
    .word 101324, -181631, -236241, -120721
    .word 415428003, -744686388, -968587174, -494955627
    .word -95862, -202926, -172971, 196995
    .word -393033824, -831995805, -709180422, 807678728
    .word 31578, -54714, 148542, -206319
    .word 129469676, -224327186, 609021618, -845907092
    .word -12238, 118635, -148330, 219586
    .word -50175752, 486403035, -608152419, 900301740
    .word 1, -249593, 200600, 11407
    .word 4100, -1023330322, 822459214, 46768655
    .word 144421, -137513, 222953, 131682
    .word 592125534, -563802761, 914106427, 539895684
    .word 101324, -236241, -95862, -172971
    .word 415428003, -968587174, -393033824, -709180422
    .word 31578, 148542, -12238, -148330
    .word 129469676, 609021618, -50175752, -608152419
    .word 1, 200600, 144421, 222953
    .word 4100, 822459214, 592125534, 914106427
    .word 101324, -95862, 31578, -12238
    .word 415428003, -393033824, 129469676, -50175752
.Lmul1024_ntt_p0_forward_small:
    .word 1, 144421, 101324, 31578
    .word 4100, 592125534, 415428003, 129469676
    .word 1, 101324, 1, 101324
    .word 4100, 415428003, 4100, 415428003
    .word 523777, 523777, 523777, 523777
    .word 3892052481, 3892052481, 3892052481, 3892052481
    .word 32704, 32704, 32704, 32704
    .word 134086272, 134086272, 134086272, 134086272
.Lmul1024_ntt_p0_inverse:
    .word 1, -256989, -219586, -23649
    .word 4100, -1053653893, -900301740, -96960807
    .word 148330, -259641, -118635, -121601
    .word 608152419, -1064527083, -486403035, -498563624
    .word 12238, 249503, 206319, 232219
    .word 50175752, 1022961323, 845907092, 952096990
    .word -148542, -255276, 54714, -102581
    .word -609021618, -1046630600, 224327186, -420581698
    .word -31578, -202196, -196995, -117880
    .word -129469676, -829002808, -807678728, -483307538
    .word 172971, -261660, 202926, 107191
    .word 709180422, -1072804975, 831995805, 439482680
    .word 95862, -152100, 120721, -133582
    .word 393033824, -623609404, 494955627, -547685677
    .word 236241, 177498, 181631, -257927
    .word 968587174, 727741105, 744686388, -1057499690
    .word -101324, 103658, -191319, -68499
    .word -415428003, 424997394, -784407150, -280845632
    .word -131682, 117305, -109410, -230424
    .word -539895684, 480950040, -448580571, -944737497
    .word -222953, -21290, -78732, -247562
    .word -914106427, -87288917, -322800892, -1015003230
    .word 137513, -94167, -185568, 86456
    .word 563802761, -386084331, -760828073, 354469261
    .word -144421, -229851, 227464, -137588
    .word -592125534, -942388200, 932601509, -564110261
    .word -11407, -106346, 115888, 18988
    .word -46768655, -436018183, 475140346, 77850726
    .word -200600, -234048, -170323, 141111
    .word -822459214, -959595883, -698323633, 578554547
    .word 249593, 123497, -150772, -181844
    .word 1023330322, 506337216, -618164609, -745559688
    .word 1, -219586, 148330, -118635
    .word 4100, -900301740, 608152419, -486403035
    .word 12238, 206319, -148542, 54714
    .word 50175752, 845907092, -609021618, 224327186
    .word -31578, -196995, 172971, 202926
    .word -129469676, -807678728, 709180422, 831995805
    .word 95862, 120721, 236241, 181631
    .word 393033824, 494955627, 968587174, 744686388
    .word -101324, -191319, -131682, -109410
    .word -415428003, -784407150, -539895684, -448580571
    .word -222953, -78732, 137513, -185568
    .word -914106427, -322800892, 563802761, -760828073
    .word -144421, 227464, -11407, 115888
    .word -592125534, 932601509, -46768655, 475140346
    .word -200600, -170323, 249593, -150772
    .word -822459214, -698323633, 1023330322, -618164609
    .word 1, 148330, 12238, -148542
    .word 4100, 608152419, 50175752, -609021618
    .word -31578, 172971, 95862, 236241
    .word -129469676, 709180422, 393033824, 968587174
    .word -101324, -131682, -222953, 137513
    .word -415428003, -539895684, -914106427, 563802761
    .word -144421, -11407, -200600, 249593
    .word -592125534, -46768655, -822459214, 1023330322
    .word 1, 12238, -31578, 95862
    .word 4100, 50175752, -129469676, 393033824
    .word -101324, -222953, -144421, -200600
    .word -415428003, -914106427, -592125534, -822459214
.Lmul1024_ntt_p0_inverse_small:
    .word 1, -31578, -101324, -144421
    .word 4100, -129469676, -415428003, -592125534
    .word 1, -101324, 1, -101324
    .word 4100, -415428003, 4100, -415428003
.Lmul1024_ntt_p1_forward:
    .word 1, -174444, 123151, -224109
    .word 4092, -713824169, 503933412, -917053155
    .word -55298, 37131, -186222, 128668
    .word -226279201, 151939907, -762019699, 526508955
    .word -146623, -248526, 58934, 168894
    .word -599980745, -1016967424, 241157698, 691113590
    .word -216796, 26961, 81878, -141816
    .word -887128388, 110324307, 335044457, -580310520
    .word -168836, 70263, -231417, 39825
    .word -690876254, 287515922, -946957463, 162963745
    .word 83338, 223230, 149682, -177854
    .word 341018771, 913456291, 612498161, -727777875
    .word -147143, 196582, 46136, 199752
    .word -602108583, 804412778, 188788332, 817384406
    .word 198910, 136478, -170867, 125352
    .word 813938945, 558467444, -699187099, 512939896
    .word -21021, 202737, 86162, -143288
    .word -86017850, 829599014, 352574568, -586333938
    .word -14957, -151664, 82003, 94326
    .word -61203986, -620608497, 335555957, 385981625
    .word 5810, -128909, 203547, -42009
    .word 23774497, -527495126, 832913531, -171900664
    .word -103168, 37899, 189842, 244456
    .word -422163054, 155082560, 776832725, 1000313000
    .word -127607, -208509, 236288, -103730
    .word -522167347, -853218016, 966889576, -424462756
    .word -62360, 252712, 241474, -13390
    .word -255176877, 1034096520, 988110668, -54791828
    .word -84091, -67148, 7392, -53991
    .word -344100044, -274769354, 30248035, -220930962
    .word -197543, 183029, 57163, 1429
    .word -808345187, 748953955, 233910773, 5847462
    .word 1, 123151, -55298, -186222
    .word 4092, 503933412, -226279201, -762019699
    .word -146623, 58934, -216796, 81878
    .word -599980745, 241157698, -887128388, 335044457
    .word -168836, -231417, 83338, 149682
    .word -690876254, -946957463, 341018771, 612498161
    .word -147143, 46136, 198910, -170867
    .word -602108583, 188788332, 813938945, -699187099
    .word -21021, 86162, -14957, 82003
    .word -86017850, 352574568, -61203986, 335555957
    .word 5810, 203547, -103168, 189842
    .word 23774497, 832913531, -422163054, 776832725
    .word -127607, 236288, -62360, 241474
    .word -522167347, 966889576, -255176877, 988110668
    .word -84091, 7392, -197543, 57163
    .word -344100044, 30248035, -808345187, 233910773
    .word 1, -55298, -146623, -216796
    .word 4092, -226279201, -599980745, -887128388
    .word -168836, 83338, -147143, 198910
    .word -690876254, 341018771, -602108583, 813938945
    .word -21021, -14957, 5810, -103168
    .word -86017850, -61203986, 23774497, -422163054
    .word -127607, -62360, -84091, -197543
    .word -522167347, -255176877, -344100044, -808345187
    .word 1, -146623, -168836, -147143
    .word 4092, -599980745, -690876254, -602108583
    .word -21021, 5810, -127607, -84091
    .word -86017850, 23774497, -522167347, -344100044
.Lmul1024_ntt_p1_forward_small:
    .word 1, -168836, -21021, -127607
    .word 4092, -690876254, -86017850, -522167347
    .word 1, -21021, 1, -21021
    .word 4092, -86017850, 4092, -86017850
    .word 524801, 524801, 524801, 524801
    .word 402390529, 402390529, 402390529, 402390529
    .word 491969, 491969, 491969, 491969
    .word 2013135232, 2013135232, 2013135232, 2013135232
.Lmul1024_ntt_p1_inverse:
    .word 1, -1429, -57163, -183029
    .word 4092, -5847462, -233910773, -748953955
    .word 197543, 53991, -7392, 67148
    .word 808345187, 220930962, -30248035, 274769354
    .word 84091, 13390, -241474, -252712
    .word 344100044, 54791828, -988110668, -1034096520
    .word 62360, 103730, -236288, 208509
    .word 255176877, 424462756, -966889576, 853218016
    .word 127607, -244456, -189842, -37899
    .word 522167347, -1000313000, -776832725, -155082560
    .word 103168, 42009, -203547, 128909
    .word 422163054, 171900664, -832913531, 527495126
    .word -5810, -94326, -82003, 151664
    .word -23774497, -385981625, -335555957, 620608497
    .word 14957, 143288, -86162, -202737
    .word 61203986, 586333938, -352574568, -829599014
    .word 21021, -125352, 170867, -136478
    .word 86017850, -512939896, 699187099, -558467444
    .word -198910, -199752, -46136, -196582
    .word -813938945, -817384406, -188788332, -804412778
    .word 147143, 177854, -149682, -223230
    .word 602108583, 727777875, -612498161, -913456291
    .word -83338, -39825, 231417, -70263
    .word -341018771, -162963745, 946957463, -287515922
    .word 168836, 141816, -81878, -26961
    .word 690876254, 580310520, -335044457, -110324307
    .word 216796, -168894, -58934, 248526
    .word 887128388, -691113590, -241157698, 1016967424
    .word 146623, -128668, 186222, -37131
    .word 599980745, -526508955, 762019699, -151939907
    .word 55298, 224109, -123151, 174444
    .word 226279201, 917053155, -503933412, 713824169
    .word 1, -57163, 197543, -7392
    .word 4092, -233910773, 808345187, -30248035
    .word 84091, -241474, 62360, -236288
    .word 344100044, -988110668, 255176877, -966889576
    .word 127607, -189842, 103168, -203547
    .word 522167347, -776832725, 422163054, -832913531
    .word -5810, -82003, 14957, -86162
    .word -23774497, -335555957, 61203986, -352574568
    .word 21021, 170867, -198910, -46136
    .word 86017850, 699187099, -813938945, -188788332
    .word 147143, -149682, -83338, 231417
    .word 602108583, -612498161, -341018771, 946957463
    .word 168836, -81878, 216796, -58934
    .word 690876254, -335044457, 887128388, -241157698
    .word 146623, 186222, 55298, -123151
    .word 599980745, 762019699, 226279201, -503933412
    .word 1, 197543, 84091, 62360
    .word 4092, 808345187, 344100044, 255176877
    .word 127607, 103168, -5810, 14957
    .word 522167347, 422163054, -23774497, 61203986
    .word 21021, -198910, 147143, -83338
    .word 86017850, -813938945, 602108583, -341018771
    .word 168836, 216796, 146623, 55298
    .word 690876254, 887128388, 599980745, 226279201
    .word 1, 84091, 127607, -5810
    .word 4092, 344100044, 522167347, -23774497
    .word 21021, 147143, 168836, 146623
    .word 86017850, 602108583, 690876254, 599980745
.Lmul1024_ntt_p1_inverse_small:
    .word 1, 127607, 21021, 168836
    .word 4092, 522167347, 86017850, 690876254
    .word 1, 21021, 1, 21021
    .word 4092, 86017850, 4092, 86017850
.Lmul1024_ntt_crt:
    .word 524801, 524801, 524801, 524801
    .word -261888, -261888, -261888, -261888
    .word -1071644676, -1071644676, -1071644676, -1071644676
    .word 523777, 523777, 523777, 523777
    .word 0, 0, 16, 0
.section .note.GNU-stack,"",%progbits
