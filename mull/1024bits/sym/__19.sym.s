// @id: mull_1024bits__19
// @tags: ntt, crt, radix65536, neon, narrow-lanes
// @parent: mull_1024bits__17
// @note: Three 13-bit moduli, eight 16-bit lanes, and bound-driven lazy reductions.
// @region-live-gprs: x3, x4, x5, x6, x7, x8

// The coefficient bound is 274869518400 < 444855015809.
// The degree is at most 126; point count 128 prevents wraparound.
// Two banks contain 256-byte spectra and 256-byte residue arrays.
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

    adr x4, .Lmul1024_ntt_p0_forward
    adr x5, .Lmul1024_ntt_p0_constants
    adr x6, .Lmul1024_ntt_p0_inverse
    ldr q28, [x5, #0]
    ldr q29, [x5, #16]
    ldr q30, [x5, #32]
    ldr q31, [x5, #48]

    // Forward transform of x1 modulo 7297.
slothy_zone0_begin:
    ldr q<radix16_input_1>, [x1, #0]
    ushr v<quotient_2>.8h, v<radix16_input_1>.8h, #13
    mls v<radix16_input_1>.8h, v<quotient_2>.8h, v28.8h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.8h, v<radix16_input_1>.8h, v<load_lo_3>.8h
    sqrdmulh v<sqrdmulh_6>.8h, v<radix16_input_1>.8h, v<load_hi_4>.8h
    mls v<mul_5>.8h, v<sqrdmulh_6>.8h, v28.8h
    ldr q<radix16_input_7>, [x1, #16]
    ushr v<quotient_8>.8h, v<radix16_input_7>.8h, #13
    mls v<radix16_input_7>.8h, v<quotient_8>.8h, v28.8h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #32]
    mul v<mul_11>.8h, v<radix16_input_7>.8h, v<load_lo_9>.8h
    sqrdmulh v<sqrdmulh_12>.8h, v<radix16_input_7>.8h, v<load_hi_10>.8h
    mls v<mul_11>.8h, v<sqrdmulh_12>.8h, v28.8h
    ldr q<radix16_input_13>, [x1, #32]
    ushr v<quotient_14>.8h, v<radix16_input_13>.8h, #13
    mls v<radix16_input_13>.8h, v<quotient_14>.8h, v28.8h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #64]
    mul v<mul_17>.8h, v<radix16_input_13>.8h, v<load_lo_15>.8h
    sqrdmulh v<sqrdmulh_18>.8h, v<radix16_input_13>.8h, v<load_hi_16>.8h
    mls v<mul_17>.8h, v<sqrdmulh_18>.8h, v28.8h
    ldr q<radix16_input_19>, [x1, #48]
    ushr v<quotient_20>.8h, v<radix16_input_19>.8h, #13
    mls v<radix16_input_19>.8h, v<quotient_20>.8h, v28.8h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #96]
    mul v<mul_23>.8h, v<radix16_input_19>.8h, v<load_lo_21>.8h
    sqrdmulh v<sqrdmulh_24>.8h, v<radix16_input_19>.8h, v<load_hi_22>.8h
    mls v<mul_23>.8h, v<sqrdmulh_24>.8h, v28.8h
    ldr q<radix16_input_25>, [x1, #64]
    ushr v<quotient_26>.8h, v<radix16_input_25>.8h, #13
    mls v<radix16_input_25>.8h, v<quotient_26>.8h, v28.8h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #128]
    mul v<mul_29>.8h, v<radix16_input_25>.8h, v<load_lo_27>.8h
    sqrdmulh v<sqrdmulh_30>.8h, v<radix16_input_25>.8h, v<load_hi_28>.8h
    mls v<mul_29>.8h, v<sqrdmulh_30>.8h, v28.8h
    ldr q<radix16_input_31>, [x1, #80]
    ushr v<quotient_32>.8h, v<radix16_input_31>.8h, #13
    mls v<radix16_input_31>.8h, v<quotient_32>.8h, v28.8h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #160]
    mul v<mul_35>.8h, v<radix16_input_31>.8h, v<load_lo_33>.8h
    sqrdmulh v<sqrdmulh_36>.8h, v<radix16_input_31>.8h, v<load_hi_34>.8h
    mls v<mul_35>.8h, v<sqrdmulh_36>.8h, v28.8h
    ldr q<radix16_input_37>, [x1, #96]
    ushr v<quotient_38>.8h, v<radix16_input_37>.8h, #13
    mls v<radix16_input_37>.8h, v<quotient_38>.8h, v28.8h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #192]
    mul v<mul_41>.8h, v<radix16_input_37>.8h, v<load_lo_39>.8h
    sqrdmulh v<sqrdmulh_42>.8h, v<radix16_input_37>.8h, v<load_hi_40>.8h
    mls v<mul_41>.8h, v<sqrdmulh_42>.8h, v28.8h
    ldr q<radix16_input_43>, [x1, #112]
    ushr v<quotient_44>.8h, v<radix16_input_43>.8h, #13
    mls v<radix16_input_43>.8h, v<quotient_44>.8h, v28.8h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #224]
    mul v<mul_47>.8h, v<radix16_input_43>.8h, v<load_lo_45>.8h
    sqrdmulh v<sqrdmulh_48>.8h, v<radix16_input_43>.8h, v<load_hi_46>.8h
    mls v<mul_47>.8h, v<sqrdmulh_48>.8h, v28.8h
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #256]
    add v<add_51>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    sub v<sub_52>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    mul v<mul_53>.8h, v<sub_52>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_54>.8h, v<sub_52>.8h, v<load_hi_50>.8h
    mls v<mul_53>.8h, v<sqrdmulh_54>.8h, v28.8h
    add v<add_55>.8h, v<mul_5>.8h, v<mul_29>.8h
    sub v<sub_56>.8h, v<mul_5>.8h, v<mul_29>.8h
    mul v<mul_57>.8h, v<sub_56>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_58>.8h, v<sub_56>.8h, v<load_hi_50>.8h
    mls v<mul_57>.8h, v<sqrdmulh_58>.8h, v28.8h
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #288]
    add v<add_61>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    sub v<sub_62>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    mul v<mul_63>.8h, v<sub_62>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_64>.8h, v<sub_62>.8h, v<load_hi_60>.8h
    mls v<mul_63>.8h, v<sqrdmulh_64>.8h, v28.8h
    add v<add_65>.8h, v<mul_11>.8h, v<mul_35>.8h
    sub v<sub_66>.8h, v<mul_11>.8h, v<mul_35>.8h
    mul v<mul_67>.8h, v<sub_66>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_68>.8h, v<sub_66>.8h, v<load_hi_60>.8h
    mls v<mul_67>.8h, v<sqrdmulh_68>.8h, v28.8h
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #320]
    add v<add_71>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    sub v<sub_72>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    mul v<mul_73>.8h, v<sub_72>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_74>.8h, v<sub_72>.8h, v<load_hi_70>.8h
    mls v<mul_73>.8h, v<sqrdmulh_74>.8h, v28.8h
    add v<add_75>.8h, v<mul_17>.8h, v<mul_41>.8h
    sub v<sub_76>.8h, v<mul_17>.8h, v<mul_41>.8h
    mul v<mul_77>.8h, v<sub_76>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_78>.8h, v<sub_76>.8h, v<load_hi_70>.8h
    mls v<mul_77>.8h, v<sqrdmulh_78>.8h, v28.8h
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #352]
    add v<add_81>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    sub v<sub_82>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    mul v<mul_83>.8h, v<sub_82>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_84>.8h, v<sub_82>.8h, v<load_hi_80>.8h
    mls v<mul_83>.8h, v<sqrdmulh_84>.8h, v28.8h
    add v<add_85>.8h, v<mul_23>.8h, v<mul_47>.8h
    sub v<sub_86>.8h, v<mul_23>.8h, v<mul_47>.8h
    mul v<mul_87>.8h, v<sub_86>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_88>.8h, v<sub_86>.8h, v<load_hi_80>.8h
    mls v<mul_87>.8h, v<sqrdmulh_88>.8h, v28.8h
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #384]
    srshr v<quotient_91>.8h, v<add_51>.8h, #13
    mls v<add_51>.8h, v<quotient_91>.8h, v28.8h
    srshr v<quotient_92>.8h, v<add_71>.8h, #13
    mls v<add_71>.8h, v<quotient_92>.8h, v28.8h
    add v<add_93>.8h, v<add_51>.8h, v<add_71>.8h
    sub v<sub_94>.8h, v<add_51>.8h, v<add_71>.8h
    mul v<mul_95>.8h, v<sub_94>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_96>.8h, v<sub_94>.8h, v<load_hi_90>.8h
    mls v<mul_95>.8h, v<sqrdmulh_96>.8h, v28.8h
    add v<add_97>.8h, v<mul_53>.8h, v<mul_73>.8h
    sub v<sub_98>.8h, v<mul_53>.8h, v<mul_73>.8h
    mul v<mul_99>.8h, v<sub_98>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_100>.8h, v<sub_98>.8h, v<load_hi_90>.8h
    mls v<mul_99>.8h, v<sqrdmulh_100>.8h, v28.8h
    add v<add_101>.8h, v<add_55>.8h, v<add_75>.8h
    sub v<sub_102>.8h, v<add_55>.8h, v<add_75>.8h
    mul v<mul_103>.8h, v<sub_102>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_104>.8h, v<sub_102>.8h, v<load_hi_90>.8h
    mls v<mul_103>.8h, v<sqrdmulh_104>.8h, v28.8h
    add v<add_105>.8h, v<mul_57>.8h, v<mul_77>.8h
    sub v<sub_106>.8h, v<mul_57>.8h, v<mul_77>.8h
    mul v<mul_107>.8h, v<sub_106>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_108>.8h, v<sub_106>.8h, v<load_hi_90>.8h
    mls v<mul_107>.8h, v<sqrdmulh_108>.8h, v28.8h
    ldp q<load_lo_109>, q<load_hi_110>, [x4, #416]
    srshr v<quotient_111>.8h, v<add_61>.8h, #13
    mls v<add_61>.8h, v<quotient_111>.8h, v28.8h
    srshr v<quotient_112>.8h, v<add_81>.8h, #13
    mls v<add_81>.8h, v<quotient_112>.8h, v28.8h
    add v<add_113>.8h, v<add_61>.8h, v<add_81>.8h
    sub v<sub_114>.8h, v<add_61>.8h, v<add_81>.8h
    mul v<mul_115>.8h, v<sub_114>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_116>.8h, v<sub_114>.8h, v<load_hi_110>.8h
    mls v<mul_115>.8h, v<sqrdmulh_116>.8h, v28.8h
    add v<add_117>.8h, v<mul_63>.8h, v<mul_83>.8h
    sub v<sub_118>.8h, v<mul_63>.8h, v<mul_83>.8h
    mul v<mul_119>.8h, v<sub_118>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_120>.8h, v<sub_118>.8h, v<load_hi_110>.8h
    mls v<mul_119>.8h, v<sqrdmulh_120>.8h, v28.8h
    add v<add_121>.8h, v<add_65>.8h, v<add_85>.8h
    sub v<sub_122>.8h, v<add_65>.8h, v<add_85>.8h
    mul v<mul_123>.8h, v<sub_122>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_124>.8h, v<sub_122>.8h, v<load_hi_110>.8h
    mls v<mul_123>.8h, v<sqrdmulh_124>.8h, v28.8h
    add v<add_125>.8h, v<mul_67>.8h, v<mul_87>.8h
    sub v<sub_126>.8h, v<mul_67>.8h, v<mul_87>.8h
    mul v<mul_127>.8h, v<sub_126>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_128>.8h, v<sub_126>.8h, v<load_hi_110>.8h
    mls v<mul_127>.8h, v<sqrdmulh_128>.8h, v28.8h
    ldp q<load_lo_129>, q<load_hi_130>, [x4, #448]
    add v<add_131>.8h, v<add_93>.8h, v<add_113>.8h
    sub v<sub_132>.8h, v<add_93>.8h, v<add_113>.8h
    mul v<mul_133>.8h, v<sub_132>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_134>.8h, v<sub_132>.8h, v<load_hi_130>.8h
    mls v<mul_133>.8h, v<sqrdmulh_134>.8h, v28.8h
    add v<add_135>.8h, v<mul_95>.8h, v<mul_115>.8h
    sub v<sub_136>.8h, v<mul_95>.8h, v<mul_115>.8h
    mul v<mul_137>.8h, v<sub_136>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_138>.8h, v<sub_136>.8h, v<load_hi_130>.8h
    mls v<mul_137>.8h, v<sqrdmulh_138>.8h, v28.8h
    add v<add_139>.8h, v<add_97>.8h, v<add_117>.8h
    sub v<sub_140>.8h, v<add_97>.8h, v<add_117>.8h
    mul v<mul_141>.8h, v<sub_140>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_142>.8h, v<sub_140>.8h, v<load_hi_130>.8h
    mls v<mul_141>.8h, v<sqrdmulh_142>.8h, v28.8h
    add v<add_143>.8h, v<mul_99>.8h, v<mul_119>.8h
    sub v<sub_144>.8h, v<mul_99>.8h, v<mul_119>.8h
    mul v<mul_145>.8h, v<sub_144>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_146>.8h, v<sub_144>.8h, v<load_hi_130>.8h
    mls v<mul_145>.8h, v<sqrdmulh_146>.8h, v28.8h
    srshr v<quotient_147>.8h, v<add_101>.8h, #13
    mls v<add_101>.8h, v<quotient_147>.8h, v28.8h
    add v<add_148>.8h, v<add_101>.8h, v<add_121>.8h
    sub v<sub_149>.8h, v<add_101>.8h, v<add_121>.8h
    mul v<mul_150>.8h, v<sub_149>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_151>.8h, v<sub_149>.8h, v<load_hi_130>.8h
    mls v<mul_150>.8h, v<sqrdmulh_151>.8h, v28.8h
    add v<add_152>.8h, v<mul_103>.8h, v<mul_123>.8h
    sub v<sub_153>.8h, v<mul_103>.8h, v<mul_123>.8h
    mul v<mul_154>.8h, v<sub_153>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_155>.8h, v<sub_153>.8h, v<load_hi_130>.8h
    mls v<mul_154>.8h, v<sqrdmulh_155>.8h, v28.8h
    add v<add_156>.8h, v<add_105>.8h, v<add_125>.8h
    sub v<sub_157>.8h, v<add_105>.8h, v<add_125>.8h
    mul v<mul_158>.8h, v<sub_157>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_159>.8h, v<sub_157>.8h, v<load_hi_130>.8h
    mls v<mul_158>.8h, v<sqrdmulh_159>.8h, v28.8h
    add v<add_160>.8h, v<mul_107>.8h, v<mul_127>.8h
    sub v<sub_161>.8h, v<mul_107>.8h, v<mul_127>.8h
    mul v<mul_162>.8h, v<sub_161>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_163>.8h, v<sub_161>.8h, v<load_hi_130>.8h
    mls v<mul_162>.8h, v<sqrdmulh_163>.8h, v28.8h
    zip1 v<zip1_164>.2d, v<add_131>.2d, v<mul_133>.2d
    zip2 v<zip2_165>.2d, v<add_131>.2d, v<mul_133>.2d
    ldp q<load_lo_166>, q<load_hi_167>, [x4, #480]
    srshr v<quotient_168>.8h, v<zip1_164>.8h, #13
    mls v<zip1_164>.8h, v<quotient_168>.8h, v28.8h
    srshr v<quotient_169>.8h, v<zip2_165>.8h, #13
    mls v<zip2_165>.8h, v<quotient_169>.8h, v28.8h
    add v<add_170>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    sub v<sub_171>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    mul v<mul_172>.8h, v<sub_171>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_173>.8h, v<sub_171>.8h, v<load_hi_167>.8h
    mls v<mul_172>.8h, v<sqrdmulh_173>.8h, v28.8h
    uzp1 v<uzp1_174>.4s, v<add_170>.4s, v<mul_172>.4s
    uzp2 v<uzp2_175>.4s, v<add_170>.4s, v<mul_172>.4s
    ldp q<load_lo_176>, q<load_hi_177>, [x4, #512]
    add v<add_178>.8h, v<uzp1_174>.8h, v<uzp2_175>.8h
    sub v<sub_179>.8h, v<uzp1_174>.8h, v<uzp2_175>.8h
    mul v<mul_180>.8h, v<sub_179>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_181>.8h, v<sub_179>.8h, v<load_hi_177>.8h
    mls v<mul_180>.8h, v<sqrdmulh_181>.8h, v28.8h
    uzp1 v<uzp1_182>.8h, v<add_178>.8h, v<mul_180>.8h
    uzp2 v<uzp2_183>.8h, v<add_178>.8h, v<mul_180>.8h
    srshr v<quotient_184>.8h, v<uzp1_182>.8h, #13
    mls v<uzp1_182>.8h, v<quotient_184>.8h, v28.8h
    srshr v<quotient_185>.8h, v<uzp2_183>.8h, #13
    mls v<uzp2_183>.8h, v<quotient_185>.8h, v28.8h
    add v<add_186>.8h, v<uzp1_182>.8h, v<uzp2_183>.8h
    sub v<sub_187>.8h, v<uzp1_182>.8h, v<uzp2_183>.8h
    stp q<add_186>, q<sub_187>, [x3, #0]
    zip1 v<zip1_188>.2d, v<add_135>.2d, v<mul_137>.2d
    zip2 v<zip2_189>.2d, v<add_135>.2d, v<mul_137>.2d
    add v<add_190>.8h, v<zip1_188>.8h, v<zip2_189>.8h
    sub v<sub_191>.8h, v<zip1_188>.8h, v<zip2_189>.8h
    mul v<mul_192>.8h, v<sub_191>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_193>.8h, v<sub_191>.8h, v<load_hi_167>.8h
    mls v<mul_192>.8h, v<sqrdmulh_193>.8h, v28.8h
    uzp1 v<uzp1_194>.4s, v<add_190>.4s, v<mul_192>.4s
    uzp2 v<uzp2_195>.4s, v<add_190>.4s, v<mul_192>.4s
    srshr v<quotient_196>.8h, v<uzp1_194>.8h, #13
    mls v<uzp1_194>.8h, v<quotient_196>.8h, v28.8h
    add v<add_197>.8h, v<uzp1_194>.8h, v<uzp2_195>.8h
    sub v<sub_198>.8h, v<uzp1_194>.8h, v<uzp2_195>.8h
    mul v<mul_199>.8h, v<sub_198>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_200>.8h, v<sub_198>.8h, v<load_hi_177>.8h
    mls v<mul_199>.8h, v<sqrdmulh_200>.8h, v28.8h
    uzp1 v<uzp1_201>.8h, v<add_197>.8h, v<mul_199>.8h
    uzp2 v<uzp2_202>.8h, v<add_197>.8h, v<mul_199>.8h
    srshr v<quotient_203>.8h, v<uzp1_201>.8h, #13
    mls v<uzp1_201>.8h, v<quotient_203>.8h, v28.8h
    srshr v<quotient_204>.8h, v<uzp2_202>.8h, #13
    mls v<uzp2_202>.8h, v<quotient_204>.8h, v28.8h
    add v<add_205>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    sub v<sub_206>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    stp q<add_205>, q<sub_206>, [x3, #32]
    zip1 v<zip1_207>.2d, v<add_139>.2d, v<mul_141>.2d
    zip2 v<zip2_208>.2d, v<add_139>.2d, v<mul_141>.2d
    srshr v<quotient_209>.8h, v<zip1_207>.8h, #13
    mls v<zip1_207>.8h, v<quotient_209>.8h, v28.8h
    srshr v<quotient_210>.8h, v<zip2_208>.8h, #13
    mls v<zip2_208>.8h, v<quotient_210>.8h, v28.8h
    add v<add_211>.8h, v<zip1_207>.8h, v<zip2_208>.8h
    sub v<sub_212>.8h, v<zip1_207>.8h, v<zip2_208>.8h
    mul v<mul_213>.8h, v<sub_212>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_214>.8h, v<sub_212>.8h, v<load_hi_167>.8h
    mls v<mul_213>.8h, v<sqrdmulh_214>.8h, v28.8h
    uzp1 v<uzp1_215>.4s, v<add_211>.4s, v<mul_213>.4s
    uzp2 v<uzp2_216>.4s, v<add_211>.4s, v<mul_213>.4s
    add v<add_217>.8h, v<uzp1_215>.8h, v<uzp2_216>.8h
    sub v<sub_218>.8h, v<uzp1_215>.8h, v<uzp2_216>.8h
    mul v<mul_219>.8h, v<sub_218>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_220>.8h, v<sub_218>.8h, v<load_hi_177>.8h
    mls v<mul_219>.8h, v<sqrdmulh_220>.8h, v28.8h
    uzp1 v<uzp1_221>.8h, v<add_217>.8h, v<mul_219>.8h
    uzp2 v<uzp2_222>.8h, v<add_217>.8h, v<mul_219>.8h
    srshr v<quotient_223>.8h, v<uzp1_221>.8h, #13
    mls v<uzp1_221>.8h, v<quotient_223>.8h, v28.8h
    srshr v<quotient_224>.8h, v<uzp2_222>.8h, #13
    mls v<uzp2_222>.8h, v<quotient_224>.8h, v28.8h
    add v<add_225>.8h, v<uzp1_221>.8h, v<uzp2_222>.8h
    sub v<sub_226>.8h, v<uzp1_221>.8h, v<uzp2_222>.8h
    stp q<add_225>, q<sub_226>, [x3, #64]
    zip1 v<zip1_227>.2d, v<add_143>.2d, v<mul_145>.2d
    zip2 v<zip2_228>.2d, v<add_143>.2d, v<mul_145>.2d
    add v<add_229>.8h, v<zip1_227>.8h, v<zip2_228>.8h
    sub v<sub_230>.8h, v<zip1_227>.8h, v<zip2_228>.8h
    mul v<mul_231>.8h, v<sub_230>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_232>.8h, v<sub_230>.8h, v<load_hi_167>.8h
    mls v<mul_231>.8h, v<sqrdmulh_232>.8h, v28.8h
    uzp1 v<uzp1_233>.4s, v<add_229>.4s, v<mul_231>.4s
    uzp2 v<uzp2_234>.4s, v<add_229>.4s, v<mul_231>.4s
    srshr v<quotient_235>.8h, v<uzp1_233>.8h, #13
    mls v<uzp1_233>.8h, v<quotient_235>.8h, v28.8h
    add v<add_236>.8h, v<uzp1_233>.8h, v<uzp2_234>.8h
    sub v<sub_237>.8h, v<uzp1_233>.8h, v<uzp2_234>.8h
    mul v<mul_238>.8h, v<sub_237>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_239>.8h, v<sub_237>.8h, v<load_hi_177>.8h
    mls v<mul_238>.8h, v<sqrdmulh_239>.8h, v28.8h
    uzp1 v<uzp1_240>.8h, v<add_236>.8h, v<mul_238>.8h
    uzp2 v<uzp2_241>.8h, v<add_236>.8h, v<mul_238>.8h
    srshr v<quotient_242>.8h, v<uzp1_240>.8h, #13
    mls v<uzp1_240>.8h, v<quotient_242>.8h, v28.8h
    srshr v<quotient_243>.8h, v<uzp2_241>.8h, #13
    mls v<uzp2_241>.8h, v<quotient_243>.8h, v28.8h
    add v<add_244>.8h, v<uzp1_240>.8h, v<uzp2_241>.8h
    sub v<sub_245>.8h, v<uzp1_240>.8h, v<uzp2_241>.8h
    stp q<add_244>, q<sub_245>, [x3, #96]
    zip1 v<zip1_246>.2d, v<add_148>.2d, v<mul_150>.2d
    zip2 v<zip2_247>.2d, v<add_148>.2d, v<mul_150>.2d
    srshr v<quotient_248>.8h, v<zip1_246>.8h, #13
    mls v<zip1_246>.8h, v<quotient_248>.8h, v28.8h
    srshr v<quotient_249>.8h, v<zip2_247>.8h, #13
    mls v<zip2_247>.8h, v<quotient_249>.8h, v28.8h
    add v<add_250>.8h, v<zip1_246>.8h, v<zip2_247>.8h
    sub v<sub_251>.8h, v<zip1_246>.8h, v<zip2_247>.8h
    mul v<mul_252>.8h, v<sub_251>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_253>.8h, v<sub_251>.8h, v<load_hi_167>.8h
    mls v<mul_252>.8h, v<sqrdmulh_253>.8h, v28.8h
    uzp1 v<uzp1_254>.4s, v<add_250>.4s, v<mul_252>.4s
    uzp2 v<uzp2_255>.4s, v<add_250>.4s, v<mul_252>.4s
    add v<add_256>.8h, v<uzp1_254>.8h, v<uzp2_255>.8h
    sub v<sub_257>.8h, v<uzp1_254>.8h, v<uzp2_255>.8h
    mul v<mul_258>.8h, v<sub_257>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_259>.8h, v<sub_257>.8h, v<load_hi_177>.8h
    mls v<mul_258>.8h, v<sqrdmulh_259>.8h, v28.8h
    uzp1 v<uzp1_260>.8h, v<add_256>.8h, v<mul_258>.8h
    uzp2 v<uzp2_261>.8h, v<add_256>.8h, v<mul_258>.8h
    srshr v<quotient_262>.8h, v<uzp1_260>.8h, #13
    mls v<uzp1_260>.8h, v<quotient_262>.8h, v28.8h
    srshr v<quotient_263>.8h, v<uzp2_261>.8h, #13
    mls v<uzp2_261>.8h, v<quotient_263>.8h, v28.8h
    add v<add_264>.8h, v<uzp1_260>.8h, v<uzp2_261>.8h
    sub v<sub_265>.8h, v<uzp1_260>.8h, v<uzp2_261>.8h
    stp q<add_264>, q<sub_265>, [x3, #128]
    zip1 v<zip1_266>.2d, v<add_152>.2d, v<mul_154>.2d
    zip2 v<zip2_267>.2d, v<add_152>.2d, v<mul_154>.2d
    add v<add_268>.8h, v<zip1_266>.8h, v<zip2_267>.8h
    sub v<sub_269>.8h, v<zip1_266>.8h, v<zip2_267>.8h
    mul v<mul_270>.8h, v<sub_269>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_271>.8h, v<sub_269>.8h, v<load_hi_167>.8h
    mls v<mul_270>.8h, v<sqrdmulh_271>.8h, v28.8h
    uzp1 v<uzp1_272>.4s, v<add_268>.4s, v<mul_270>.4s
    uzp2 v<uzp2_273>.4s, v<add_268>.4s, v<mul_270>.4s
    srshr v<quotient_274>.8h, v<uzp1_272>.8h, #13
    mls v<uzp1_272>.8h, v<quotient_274>.8h, v28.8h
    add v<add_275>.8h, v<uzp1_272>.8h, v<uzp2_273>.8h
    sub v<sub_276>.8h, v<uzp1_272>.8h, v<uzp2_273>.8h
    mul v<mul_277>.8h, v<sub_276>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_278>.8h, v<sub_276>.8h, v<load_hi_177>.8h
    mls v<mul_277>.8h, v<sqrdmulh_278>.8h, v28.8h
    uzp1 v<uzp1_279>.8h, v<add_275>.8h, v<mul_277>.8h
    uzp2 v<uzp2_280>.8h, v<add_275>.8h, v<mul_277>.8h
    srshr v<quotient_281>.8h, v<uzp1_279>.8h, #13
    mls v<uzp1_279>.8h, v<quotient_281>.8h, v28.8h
    srshr v<quotient_282>.8h, v<uzp2_280>.8h, #13
    mls v<uzp2_280>.8h, v<quotient_282>.8h, v28.8h
    add v<add_283>.8h, v<uzp1_279>.8h, v<uzp2_280>.8h
    sub v<sub_284>.8h, v<uzp1_279>.8h, v<uzp2_280>.8h
    stp q<add_283>, q<sub_284>, [x3, #160]
    zip1 v<zip1_285>.2d, v<add_156>.2d, v<mul_158>.2d
    zip2 v<zip2_286>.2d, v<add_156>.2d, v<mul_158>.2d
    srshr v<quotient_287>.8h, v<zip1_285>.8h, #13
    mls v<zip1_285>.8h, v<quotient_287>.8h, v28.8h
    add v<add_288>.8h, v<zip1_285>.8h, v<zip2_286>.8h
    sub v<sub_289>.8h, v<zip1_285>.8h, v<zip2_286>.8h
    mul v<mul_290>.8h, v<sub_289>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_291>.8h, v<sub_289>.8h, v<load_hi_167>.8h
    mls v<mul_290>.8h, v<sqrdmulh_291>.8h, v28.8h
    uzp1 v<uzp1_292>.4s, v<add_288>.4s, v<mul_290>.4s
    uzp2 v<uzp2_293>.4s, v<add_288>.4s, v<mul_290>.4s
    srshr v<quotient_294>.8h, v<uzp1_292>.8h, #13
    mls v<uzp1_292>.8h, v<quotient_294>.8h, v28.8h
    add v<add_295>.8h, v<uzp1_292>.8h, v<uzp2_293>.8h
    sub v<sub_296>.8h, v<uzp1_292>.8h, v<uzp2_293>.8h
    mul v<mul_297>.8h, v<sub_296>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_298>.8h, v<sub_296>.8h, v<load_hi_177>.8h
    mls v<mul_297>.8h, v<sqrdmulh_298>.8h, v28.8h
    uzp1 v<uzp1_299>.8h, v<add_295>.8h, v<mul_297>.8h
    uzp2 v<uzp2_300>.8h, v<add_295>.8h, v<mul_297>.8h
    srshr v<quotient_301>.8h, v<uzp1_299>.8h, #13
    mls v<uzp1_299>.8h, v<quotient_301>.8h, v28.8h
    srshr v<quotient_302>.8h, v<uzp2_300>.8h, #13
    mls v<uzp2_300>.8h, v<quotient_302>.8h, v28.8h
    add v<add_303>.8h, v<uzp1_299>.8h, v<uzp2_300>.8h
    sub v<sub_304>.8h, v<uzp1_299>.8h, v<uzp2_300>.8h
    stp q<add_303>, q<sub_304>, [x3, #192]
    zip1 v<zip1_305>.2d, v<add_160>.2d, v<mul_162>.2d
    zip2 v<zip2_306>.2d, v<add_160>.2d, v<mul_162>.2d
    add v<add_307>.8h, v<zip1_305>.8h, v<zip2_306>.8h
    sub v<sub_308>.8h, v<zip1_305>.8h, v<zip2_306>.8h
    mul v<mul_309>.8h, v<sub_308>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_310>.8h, v<sub_308>.8h, v<load_hi_167>.8h
    mls v<mul_309>.8h, v<sqrdmulh_310>.8h, v28.8h
    uzp1 v<uzp1_311>.4s, v<add_307>.4s, v<mul_309>.4s
    uzp2 v<uzp2_312>.4s, v<add_307>.4s, v<mul_309>.4s
    srshr v<quotient_313>.8h, v<uzp1_311>.8h, #13
    mls v<uzp1_311>.8h, v<quotient_313>.8h, v28.8h
    add v<add_314>.8h, v<uzp1_311>.8h, v<uzp2_312>.8h
    sub v<sub_315>.8h, v<uzp1_311>.8h, v<uzp2_312>.8h
    mul v<mul_316>.8h, v<sub_315>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_317>.8h, v<sub_315>.8h, v<load_hi_177>.8h
    mls v<mul_316>.8h, v<sqrdmulh_317>.8h, v28.8h
    uzp1 v<uzp1_318>.8h, v<add_314>.8h, v<mul_316>.8h
    uzp2 v<uzp2_319>.8h, v<add_314>.8h, v<mul_316>.8h
    srshr v<quotient_320>.8h, v<uzp1_318>.8h, #13
    mls v<uzp1_318>.8h, v<quotient_320>.8h, v28.8h
    add v<add_321>.8h, v<uzp1_318>.8h, v<uzp2_319>.8h
    sub v<sub_322>.8h, v<uzp1_318>.8h, v<uzp2_319>.8h
    stp q<add_321>, q<sub_322>, [x3, #224]
slothy_zone0_end:

    // Forward transform of x2 modulo 7297.
slothy_zone1_begin:
    ldr q<radix16_input_1>, [x2, #0]
    ushr v<quotient_2>.8h, v<radix16_input_1>.8h, #13
    mls v<radix16_input_1>.8h, v<quotient_2>.8h, v28.8h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.8h, v<radix16_input_1>.8h, v<load_lo_3>.8h
    sqrdmulh v<sqrdmulh_6>.8h, v<radix16_input_1>.8h, v<load_hi_4>.8h
    mls v<mul_5>.8h, v<sqrdmulh_6>.8h, v28.8h
    ldr q<radix16_input_7>, [x2, #16]
    ushr v<quotient_8>.8h, v<radix16_input_7>.8h, #13
    mls v<radix16_input_7>.8h, v<quotient_8>.8h, v28.8h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #32]
    mul v<mul_11>.8h, v<radix16_input_7>.8h, v<load_lo_9>.8h
    sqrdmulh v<sqrdmulh_12>.8h, v<radix16_input_7>.8h, v<load_hi_10>.8h
    mls v<mul_11>.8h, v<sqrdmulh_12>.8h, v28.8h
    ldr q<radix16_input_13>, [x2, #32]
    ushr v<quotient_14>.8h, v<radix16_input_13>.8h, #13
    mls v<radix16_input_13>.8h, v<quotient_14>.8h, v28.8h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #64]
    mul v<mul_17>.8h, v<radix16_input_13>.8h, v<load_lo_15>.8h
    sqrdmulh v<sqrdmulh_18>.8h, v<radix16_input_13>.8h, v<load_hi_16>.8h
    mls v<mul_17>.8h, v<sqrdmulh_18>.8h, v28.8h
    ldr q<radix16_input_19>, [x2, #48]
    ushr v<quotient_20>.8h, v<radix16_input_19>.8h, #13
    mls v<radix16_input_19>.8h, v<quotient_20>.8h, v28.8h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #96]
    mul v<mul_23>.8h, v<radix16_input_19>.8h, v<load_lo_21>.8h
    sqrdmulh v<sqrdmulh_24>.8h, v<radix16_input_19>.8h, v<load_hi_22>.8h
    mls v<mul_23>.8h, v<sqrdmulh_24>.8h, v28.8h
    ldr q<radix16_input_25>, [x2, #64]
    ushr v<quotient_26>.8h, v<radix16_input_25>.8h, #13
    mls v<radix16_input_25>.8h, v<quotient_26>.8h, v28.8h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #128]
    mul v<mul_29>.8h, v<radix16_input_25>.8h, v<load_lo_27>.8h
    sqrdmulh v<sqrdmulh_30>.8h, v<radix16_input_25>.8h, v<load_hi_28>.8h
    mls v<mul_29>.8h, v<sqrdmulh_30>.8h, v28.8h
    ldr q<radix16_input_31>, [x2, #80]
    ushr v<quotient_32>.8h, v<radix16_input_31>.8h, #13
    mls v<radix16_input_31>.8h, v<quotient_32>.8h, v28.8h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #160]
    mul v<mul_35>.8h, v<radix16_input_31>.8h, v<load_lo_33>.8h
    sqrdmulh v<sqrdmulh_36>.8h, v<radix16_input_31>.8h, v<load_hi_34>.8h
    mls v<mul_35>.8h, v<sqrdmulh_36>.8h, v28.8h
    ldr q<radix16_input_37>, [x2, #96]
    ushr v<quotient_38>.8h, v<radix16_input_37>.8h, #13
    mls v<radix16_input_37>.8h, v<quotient_38>.8h, v28.8h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #192]
    mul v<mul_41>.8h, v<radix16_input_37>.8h, v<load_lo_39>.8h
    sqrdmulh v<sqrdmulh_42>.8h, v<radix16_input_37>.8h, v<load_hi_40>.8h
    mls v<mul_41>.8h, v<sqrdmulh_42>.8h, v28.8h
    ldr q<radix16_input_43>, [x2, #112]
    ushr v<quotient_44>.8h, v<radix16_input_43>.8h, #13
    mls v<radix16_input_43>.8h, v<quotient_44>.8h, v28.8h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #224]
    mul v<mul_47>.8h, v<radix16_input_43>.8h, v<load_lo_45>.8h
    sqrdmulh v<sqrdmulh_48>.8h, v<radix16_input_43>.8h, v<load_hi_46>.8h
    mls v<mul_47>.8h, v<sqrdmulh_48>.8h, v28.8h
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #256]
    add v<add_51>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    sub v<sub_52>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    mul v<mul_53>.8h, v<sub_52>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_54>.8h, v<sub_52>.8h, v<load_hi_50>.8h
    mls v<mul_53>.8h, v<sqrdmulh_54>.8h, v28.8h
    add v<add_55>.8h, v<mul_5>.8h, v<mul_29>.8h
    sub v<sub_56>.8h, v<mul_5>.8h, v<mul_29>.8h
    mul v<mul_57>.8h, v<sub_56>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_58>.8h, v<sub_56>.8h, v<load_hi_50>.8h
    mls v<mul_57>.8h, v<sqrdmulh_58>.8h, v28.8h
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #288]
    add v<add_61>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    sub v<sub_62>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    mul v<mul_63>.8h, v<sub_62>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_64>.8h, v<sub_62>.8h, v<load_hi_60>.8h
    mls v<mul_63>.8h, v<sqrdmulh_64>.8h, v28.8h
    add v<add_65>.8h, v<mul_11>.8h, v<mul_35>.8h
    sub v<sub_66>.8h, v<mul_11>.8h, v<mul_35>.8h
    mul v<mul_67>.8h, v<sub_66>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_68>.8h, v<sub_66>.8h, v<load_hi_60>.8h
    mls v<mul_67>.8h, v<sqrdmulh_68>.8h, v28.8h
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #320]
    add v<add_71>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    sub v<sub_72>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    mul v<mul_73>.8h, v<sub_72>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_74>.8h, v<sub_72>.8h, v<load_hi_70>.8h
    mls v<mul_73>.8h, v<sqrdmulh_74>.8h, v28.8h
    add v<add_75>.8h, v<mul_17>.8h, v<mul_41>.8h
    sub v<sub_76>.8h, v<mul_17>.8h, v<mul_41>.8h
    mul v<mul_77>.8h, v<sub_76>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_78>.8h, v<sub_76>.8h, v<load_hi_70>.8h
    mls v<mul_77>.8h, v<sqrdmulh_78>.8h, v28.8h
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #352]
    add v<add_81>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    sub v<sub_82>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    mul v<mul_83>.8h, v<sub_82>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_84>.8h, v<sub_82>.8h, v<load_hi_80>.8h
    mls v<mul_83>.8h, v<sqrdmulh_84>.8h, v28.8h
    add v<add_85>.8h, v<mul_23>.8h, v<mul_47>.8h
    sub v<sub_86>.8h, v<mul_23>.8h, v<mul_47>.8h
    mul v<mul_87>.8h, v<sub_86>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_88>.8h, v<sub_86>.8h, v<load_hi_80>.8h
    mls v<mul_87>.8h, v<sqrdmulh_88>.8h, v28.8h
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #384]
    srshr v<quotient_91>.8h, v<add_51>.8h, #13
    mls v<add_51>.8h, v<quotient_91>.8h, v28.8h
    srshr v<quotient_92>.8h, v<add_71>.8h, #13
    mls v<add_71>.8h, v<quotient_92>.8h, v28.8h
    add v<add_93>.8h, v<add_51>.8h, v<add_71>.8h
    sub v<sub_94>.8h, v<add_51>.8h, v<add_71>.8h
    mul v<mul_95>.8h, v<sub_94>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_96>.8h, v<sub_94>.8h, v<load_hi_90>.8h
    mls v<mul_95>.8h, v<sqrdmulh_96>.8h, v28.8h
    add v<add_97>.8h, v<mul_53>.8h, v<mul_73>.8h
    sub v<sub_98>.8h, v<mul_53>.8h, v<mul_73>.8h
    mul v<mul_99>.8h, v<sub_98>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_100>.8h, v<sub_98>.8h, v<load_hi_90>.8h
    mls v<mul_99>.8h, v<sqrdmulh_100>.8h, v28.8h
    add v<add_101>.8h, v<add_55>.8h, v<add_75>.8h
    sub v<sub_102>.8h, v<add_55>.8h, v<add_75>.8h
    mul v<mul_103>.8h, v<sub_102>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_104>.8h, v<sub_102>.8h, v<load_hi_90>.8h
    mls v<mul_103>.8h, v<sqrdmulh_104>.8h, v28.8h
    add v<add_105>.8h, v<mul_57>.8h, v<mul_77>.8h
    sub v<sub_106>.8h, v<mul_57>.8h, v<mul_77>.8h
    mul v<mul_107>.8h, v<sub_106>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_108>.8h, v<sub_106>.8h, v<load_hi_90>.8h
    mls v<mul_107>.8h, v<sqrdmulh_108>.8h, v28.8h
    ldp q<load_lo_109>, q<load_hi_110>, [x4, #416]
    srshr v<quotient_111>.8h, v<add_61>.8h, #13
    mls v<add_61>.8h, v<quotient_111>.8h, v28.8h
    srshr v<quotient_112>.8h, v<add_81>.8h, #13
    mls v<add_81>.8h, v<quotient_112>.8h, v28.8h
    add v<add_113>.8h, v<add_61>.8h, v<add_81>.8h
    sub v<sub_114>.8h, v<add_61>.8h, v<add_81>.8h
    mul v<mul_115>.8h, v<sub_114>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_116>.8h, v<sub_114>.8h, v<load_hi_110>.8h
    mls v<mul_115>.8h, v<sqrdmulh_116>.8h, v28.8h
    add v<add_117>.8h, v<mul_63>.8h, v<mul_83>.8h
    sub v<sub_118>.8h, v<mul_63>.8h, v<mul_83>.8h
    mul v<mul_119>.8h, v<sub_118>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_120>.8h, v<sub_118>.8h, v<load_hi_110>.8h
    mls v<mul_119>.8h, v<sqrdmulh_120>.8h, v28.8h
    add v<add_121>.8h, v<add_65>.8h, v<add_85>.8h
    sub v<sub_122>.8h, v<add_65>.8h, v<add_85>.8h
    mul v<mul_123>.8h, v<sub_122>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_124>.8h, v<sub_122>.8h, v<load_hi_110>.8h
    mls v<mul_123>.8h, v<sqrdmulh_124>.8h, v28.8h
    add v<add_125>.8h, v<mul_67>.8h, v<mul_87>.8h
    sub v<sub_126>.8h, v<mul_67>.8h, v<mul_87>.8h
    mul v<mul_127>.8h, v<sub_126>.8h, v<load_lo_109>.8h
    sqrdmulh v<sqrdmulh_128>.8h, v<sub_126>.8h, v<load_hi_110>.8h
    mls v<mul_127>.8h, v<sqrdmulh_128>.8h, v28.8h
    ldp q<load_lo_129>, q<load_hi_130>, [x4, #448]
    add v<add_131>.8h, v<add_93>.8h, v<add_113>.8h
    sub v<sub_132>.8h, v<add_93>.8h, v<add_113>.8h
    mul v<mul_133>.8h, v<sub_132>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_134>.8h, v<sub_132>.8h, v<load_hi_130>.8h
    mls v<mul_133>.8h, v<sqrdmulh_134>.8h, v28.8h
    add v<add_135>.8h, v<mul_95>.8h, v<mul_115>.8h
    sub v<sub_136>.8h, v<mul_95>.8h, v<mul_115>.8h
    mul v<mul_137>.8h, v<sub_136>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_138>.8h, v<sub_136>.8h, v<load_hi_130>.8h
    mls v<mul_137>.8h, v<sqrdmulh_138>.8h, v28.8h
    add v<add_139>.8h, v<add_97>.8h, v<add_117>.8h
    sub v<sub_140>.8h, v<add_97>.8h, v<add_117>.8h
    mul v<mul_141>.8h, v<sub_140>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_142>.8h, v<sub_140>.8h, v<load_hi_130>.8h
    mls v<mul_141>.8h, v<sqrdmulh_142>.8h, v28.8h
    add v<add_143>.8h, v<mul_99>.8h, v<mul_119>.8h
    sub v<sub_144>.8h, v<mul_99>.8h, v<mul_119>.8h
    mul v<mul_145>.8h, v<sub_144>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_146>.8h, v<sub_144>.8h, v<load_hi_130>.8h
    mls v<mul_145>.8h, v<sqrdmulh_146>.8h, v28.8h
    srshr v<quotient_147>.8h, v<add_101>.8h, #13
    mls v<add_101>.8h, v<quotient_147>.8h, v28.8h
    add v<add_148>.8h, v<add_101>.8h, v<add_121>.8h
    sub v<sub_149>.8h, v<add_101>.8h, v<add_121>.8h
    mul v<mul_150>.8h, v<sub_149>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_151>.8h, v<sub_149>.8h, v<load_hi_130>.8h
    mls v<mul_150>.8h, v<sqrdmulh_151>.8h, v28.8h
    add v<add_152>.8h, v<mul_103>.8h, v<mul_123>.8h
    sub v<sub_153>.8h, v<mul_103>.8h, v<mul_123>.8h
    mul v<mul_154>.8h, v<sub_153>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_155>.8h, v<sub_153>.8h, v<load_hi_130>.8h
    mls v<mul_154>.8h, v<sqrdmulh_155>.8h, v28.8h
    add v<add_156>.8h, v<add_105>.8h, v<add_125>.8h
    sub v<sub_157>.8h, v<add_105>.8h, v<add_125>.8h
    mul v<mul_158>.8h, v<sub_157>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_159>.8h, v<sub_157>.8h, v<load_hi_130>.8h
    mls v<mul_158>.8h, v<sqrdmulh_159>.8h, v28.8h
    add v<add_160>.8h, v<mul_107>.8h, v<mul_127>.8h
    sub v<sub_161>.8h, v<mul_107>.8h, v<mul_127>.8h
    mul v<mul_162>.8h, v<sub_161>.8h, v<load_lo_129>.8h
    sqrdmulh v<sqrdmulh_163>.8h, v<sub_161>.8h, v<load_hi_130>.8h
    mls v<mul_162>.8h, v<sqrdmulh_163>.8h, v28.8h
    zip1 v<zip1_164>.2d, v<add_131>.2d, v<mul_133>.2d
    zip2 v<zip2_165>.2d, v<add_131>.2d, v<mul_133>.2d
    ldp q<load_lo_166>, q<load_hi_167>, [x4, #480]
    srshr v<quotient_168>.8h, v<zip1_164>.8h, #13
    mls v<zip1_164>.8h, v<quotient_168>.8h, v28.8h
    srshr v<quotient_169>.8h, v<zip2_165>.8h, #13
    mls v<zip2_165>.8h, v<quotient_169>.8h, v28.8h
    add v<add_170>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    sub v<sub_171>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    mul v<mul_172>.8h, v<sub_171>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_173>.8h, v<sub_171>.8h, v<load_hi_167>.8h
    mls v<mul_172>.8h, v<sqrdmulh_173>.8h, v28.8h
    uzp1 v<uzp1_174>.4s, v<add_170>.4s, v<mul_172>.4s
    uzp2 v<uzp2_175>.4s, v<add_170>.4s, v<mul_172>.4s
    ldp q<load_lo_176>, q<load_hi_177>, [x4, #512]
    add v<add_178>.8h, v<uzp1_174>.8h, v<uzp2_175>.8h
    sub v<sub_179>.8h, v<uzp1_174>.8h, v<uzp2_175>.8h
    mul v<mul_180>.8h, v<sub_179>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_181>.8h, v<sub_179>.8h, v<load_hi_177>.8h
    mls v<mul_180>.8h, v<sqrdmulh_181>.8h, v28.8h
    uzp1 v<uzp1_182>.8h, v<add_178>.8h, v<mul_180>.8h
    uzp2 v<uzp2_183>.8h, v<add_178>.8h, v<mul_180>.8h
    srshr v<quotient_184>.8h, v<uzp1_182>.8h, #13
    mls v<uzp1_182>.8h, v<quotient_184>.8h, v28.8h
    srshr v<quotient_185>.8h, v<uzp2_183>.8h, #13
    mls v<uzp2_183>.8h, v<quotient_185>.8h, v28.8h
    add v<add_186>.8h, v<uzp1_182>.8h, v<uzp2_183>.8h
    sub v<sub_187>.8h, v<uzp1_182>.8h, v<uzp2_183>.8h
    stp q<add_186>, q<sub_187>, [x8, #0]
    zip1 v<zip1_188>.2d, v<add_135>.2d, v<mul_137>.2d
    zip2 v<zip2_189>.2d, v<add_135>.2d, v<mul_137>.2d
    add v<add_190>.8h, v<zip1_188>.8h, v<zip2_189>.8h
    sub v<sub_191>.8h, v<zip1_188>.8h, v<zip2_189>.8h
    mul v<mul_192>.8h, v<sub_191>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_193>.8h, v<sub_191>.8h, v<load_hi_167>.8h
    mls v<mul_192>.8h, v<sqrdmulh_193>.8h, v28.8h
    uzp1 v<uzp1_194>.4s, v<add_190>.4s, v<mul_192>.4s
    uzp2 v<uzp2_195>.4s, v<add_190>.4s, v<mul_192>.4s
    srshr v<quotient_196>.8h, v<uzp1_194>.8h, #13
    mls v<uzp1_194>.8h, v<quotient_196>.8h, v28.8h
    add v<add_197>.8h, v<uzp1_194>.8h, v<uzp2_195>.8h
    sub v<sub_198>.8h, v<uzp1_194>.8h, v<uzp2_195>.8h
    mul v<mul_199>.8h, v<sub_198>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_200>.8h, v<sub_198>.8h, v<load_hi_177>.8h
    mls v<mul_199>.8h, v<sqrdmulh_200>.8h, v28.8h
    uzp1 v<uzp1_201>.8h, v<add_197>.8h, v<mul_199>.8h
    uzp2 v<uzp2_202>.8h, v<add_197>.8h, v<mul_199>.8h
    srshr v<quotient_203>.8h, v<uzp1_201>.8h, #13
    mls v<uzp1_201>.8h, v<quotient_203>.8h, v28.8h
    srshr v<quotient_204>.8h, v<uzp2_202>.8h, #13
    mls v<uzp2_202>.8h, v<quotient_204>.8h, v28.8h
    add v<add_205>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    sub v<sub_206>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    stp q<add_205>, q<sub_206>, [x8, #32]
    zip1 v<zip1_207>.2d, v<add_139>.2d, v<mul_141>.2d
    zip2 v<zip2_208>.2d, v<add_139>.2d, v<mul_141>.2d
    srshr v<quotient_209>.8h, v<zip1_207>.8h, #13
    mls v<zip1_207>.8h, v<quotient_209>.8h, v28.8h
    srshr v<quotient_210>.8h, v<zip2_208>.8h, #13
    mls v<zip2_208>.8h, v<quotient_210>.8h, v28.8h
    add v<add_211>.8h, v<zip1_207>.8h, v<zip2_208>.8h
    sub v<sub_212>.8h, v<zip1_207>.8h, v<zip2_208>.8h
    mul v<mul_213>.8h, v<sub_212>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_214>.8h, v<sub_212>.8h, v<load_hi_167>.8h
    mls v<mul_213>.8h, v<sqrdmulh_214>.8h, v28.8h
    uzp1 v<uzp1_215>.4s, v<add_211>.4s, v<mul_213>.4s
    uzp2 v<uzp2_216>.4s, v<add_211>.4s, v<mul_213>.4s
    add v<add_217>.8h, v<uzp1_215>.8h, v<uzp2_216>.8h
    sub v<sub_218>.8h, v<uzp1_215>.8h, v<uzp2_216>.8h
    mul v<mul_219>.8h, v<sub_218>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_220>.8h, v<sub_218>.8h, v<load_hi_177>.8h
    mls v<mul_219>.8h, v<sqrdmulh_220>.8h, v28.8h
    uzp1 v<uzp1_221>.8h, v<add_217>.8h, v<mul_219>.8h
    uzp2 v<uzp2_222>.8h, v<add_217>.8h, v<mul_219>.8h
    srshr v<quotient_223>.8h, v<uzp1_221>.8h, #13
    mls v<uzp1_221>.8h, v<quotient_223>.8h, v28.8h
    srshr v<quotient_224>.8h, v<uzp2_222>.8h, #13
    mls v<uzp2_222>.8h, v<quotient_224>.8h, v28.8h
    add v<add_225>.8h, v<uzp1_221>.8h, v<uzp2_222>.8h
    sub v<sub_226>.8h, v<uzp1_221>.8h, v<uzp2_222>.8h
    stp q<add_225>, q<sub_226>, [x8, #64]
    zip1 v<zip1_227>.2d, v<add_143>.2d, v<mul_145>.2d
    zip2 v<zip2_228>.2d, v<add_143>.2d, v<mul_145>.2d
    add v<add_229>.8h, v<zip1_227>.8h, v<zip2_228>.8h
    sub v<sub_230>.8h, v<zip1_227>.8h, v<zip2_228>.8h
    mul v<mul_231>.8h, v<sub_230>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_232>.8h, v<sub_230>.8h, v<load_hi_167>.8h
    mls v<mul_231>.8h, v<sqrdmulh_232>.8h, v28.8h
    uzp1 v<uzp1_233>.4s, v<add_229>.4s, v<mul_231>.4s
    uzp2 v<uzp2_234>.4s, v<add_229>.4s, v<mul_231>.4s
    srshr v<quotient_235>.8h, v<uzp1_233>.8h, #13
    mls v<uzp1_233>.8h, v<quotient_235>.8h, v28.8h
    add v<add_236>.8h, v<uzp1_233>.8h, v<uzp2_234>.8h
    sub v<sub_237>.8h, v<uzp1_233>.8h, v<uzp2_234>.8h
    mul v<mul_238>.8h, v<sub_237>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_239>.8h, v<sub_237>.8h, v<load_hi_177>.8h
    mls v<mul_238>.8h, v<sqrdmulh_239>.8h, v28.8h
    uzp1 v<uzp1_240>.8h, v<add_236>.8h, v<mul_238>.8h
    uzp2 v<uzp2_241>.8h, v<add_236>.8h, v<mul_238>.8h
    srshr v<quotient_242>.8h, v<uzp1_240>.8h, #13
    mls v<uzp1_240>.8h, v<quotient_242>.8h, v28.8h
    srshr v<quotient_243>.8h, v<uzp2_241>.8h, #13
    mls v<uzp2_241>.8h, v<quotient_243>.8h, v28.8h
    add v<add_244>.8h, v<uzp1_240>.8h, v<uzp2_241>.8h
    sub v<sub_245>.8h, v<uzp1_240>.8h, v<uzp2_241>.8h
    stp q<add_244>, q<sub_245>, [x8, #96]
    zip1 v<zip1_246>.2d, v<add_148>.2d, v<mul_150>.2d
    zip2 v<zip2_247>.2d, v<add_148>.2d, v<mul_150>.2d
    srshr v<quotient_248>.8h, v<zip1_246>.8h, #13
    mls v<zip1_246>.8h, v<quotient_248>.8h, v28.8h
    srshr v<quotient_249>.8h, v<zip2_247>.8h, #13
    mls v<zip2_247>.8h, v<quotient_249>.8h, v28.8h
    add v<add_250>.8h, v<zip1_246>.8h, v<zip2_247>.8h
    sub v<sub_251>.8h, v<zip1_246>.8h, v<zip2_247>.8h
    mul v<mul_252>.8h, v<sub_251>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_253>.8h, v<sub_251>.8h, v<load_hi_167>.8h
    mls v<mul_252>.8h, v<sqrdmulh_253>.8h, v28.8h
    uzp1 v<uzp1_254>.4s, v<add_250>.4s, v<mul_252>.4s
    uzp2 v<uzp2_255>.4s, v<add_250>.4s, v<mul_252>.4s
    add v<add_256>.8h, v<uzp1_254>.8h, v<uzp2_255>.8h
    sub v<sub_257>.8h, v<uzp1_254>.8h, v<uzp2_255>.8h
    mul v<mul_258>.8h, v<sub_257>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_259>.8h, v<sub_257>.8h, v<load_hi_177>.8h
    mls v<mul_258>.8h, v<sqrdmulh_259>.8h, v28.8h
    uzp1 v<uzp1_260>.8h, v<add_256>.8h, v<mul_258>.8h
    uzp2 v<uzp2_261>.8h, v<add_256>.8h, v<mul_258>.8h
    srshr v<quotient_262>.8h, v<uzp1_260>.8h, #13
    mls v<uzp1_260>.8h, v<quotient_262>.8h, v28.8h
    srshr v<quotient_263>.8h, v<uzp2_261>.8h, #13
    mls v<uzp2_261>.8h, v<quotient_263>.8h, v28.8h
    add v<add_264>.8h, v<uzp1_260>.8h, v<uzp2_261>.8h
    sub v<sub_265>.8h, v<uzp1_260>.8h, v<uzp2_261>.8h
    stp q<add_264>, q<sub_265>, [x8, #128]
    zip1 v<zip1_266>.2d, v<add_152>.2d, v<mul_154>.2d
    zip2 v<zip2_267>.2d, v<add_152>.2d, v<mul_154>.2d
    add v<add_268>.8h, v<zip1_266>.8h, v<zip2_267>.8h
    sub v<sub_269>.8h, v<zip1_266>.8h, v<zip2_267>.8h
    mul v<mul_270>.8h, v<sub_269>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_271>.8h, v<sub_269>.8h, v<load_hi_167>.8h
    mls v<mul_270>.8h, v<sqrdmulh_271>.8h, v28.8h
    uzp1 v<uzp1_272>.4s, v<add_268>.4s, v<mul_270>.4s
    uzp2 v<uzp2_273>.4s, v<add_268>.4s, v<mul_270>.4s
    srshr v<quotient_274>.8h, v<uzp1_272>.8h, #13
    mls v<uzp1_272>.8h, v<quotient_274>.8h, v28.8h
    add v<add_275>.8h, v<uzp1_272>.8h, v<uzp2_273>.8h
    sub v<sub_276>.8h, v<uzp1_272>.8h, v<uzp2_273>.8h
    mul v<mul_277>.8h, v<sub_276>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_278>.8h, v<sub_276>.8h, v<load_hi_177>.8h
    mls v<mul_277>.8h, v<sqrdmulh_278>.8h, v28.8h
    uzp1 v<uzp1_279>.8h, v<add_275>.8h, v<mul_277>.8h
    uzp2 v<uzp2_280>.8h, v<add_275>.8h, v<mul_277>.8h
    srshr v<quotient_281>.8h, v<uzp1_279>.8h, #13
    mls v<uzp1_279>.8h, v<quotient_281>.8h, v28.8h
    srshr v<quotient_282>.8h, v<uzp2_280>.8h, #13
    mls v<uzp2_280>.8h, v<quotient_282>.8h, v28.8h
    add v<add_283>.8h, v<uzp1_279>.8h, v<uzp2_280>.8h
    sub v<sub_284>.8h, v<uzp1_279>.8h, v<uzp2_280>.8h
    stp q<add_283>, q<sub_284>, [x8, #160]
    zip1 v<zip1_285>.2d, v<add_156>.2d, v<mul_158>.2d
    zip2 v<zip2_286>.2d, v<add_156>.2d, v<mul_158>.2d
    srshr v<quotient_287>.8h, v<zip1_285>.8h, #13
    mls v<zip1_285>.8h, v<quotient_287>.8h, v28.8h
    add v<add_288>.8h, v<zip1_285>.8h, v<zip2_286>.8h
    sub v<sub_289>.8h, v<zip1_285>.8h, v<zip2_286>.8h
    mul v<mul_290>.8h, v<sub_289>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_291>.8h, v<sub_289>.8h, v<load_hi_167>.8h
    mls v<mul_290>.8h, v<sqrdmulh_291>.8h, v28.8h
    uzp1 v<uzp1_292>.4s, v<add_288>.4s, v<mul_290>.4s
    uzp2 v<uzp2_293>.4s, v<add_288>.4s, v<mul_290>.4s
    srshr v<quotient_294>.8h, v<uzp1_292>.8h, #13
    mls v<uzp1_292>.8h, v<quotient_294>.8h, v28.8h
    add v<add_295>.8h, v<uzp1_292>.8h, v<uzp2_293>.8h
    sub v<sub_296>.8h, v<uzp1_292>.8h, v<uzp2_293>.8h
    mul v<mul_297>.8h, v<sub_296>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_298>.8h, v<sub_296>.8h, v<load_hi_177>.8h
    mls v<mul_297>.8h, v<sqrdmulh_298>.8h, v28.8h
    uzp1 v<uzp1_299>.8h, v<add_295>.8h, v<mul_297>.8h
    uzp2 v<uzp2_300>.8h, v<add_295>.8h, v<mul_297>.8h
    srshr v<quotient_301>.8h, v<uzp1_299>.8h, #13
    mls v<uzp1_299>.8h, v<quotient_301>.8h, v28.8h
    srshr v<quotient_302>.8h, v<uzp2_300>.8h, #13
    mls v<uzp2_300>.8h, v<quotient_302>.8h, v28.8h
    add v<add_303>.8h, v<uzp1_299>.8h, v<uzp2_300>.8h
    sub v<sub_304>.8h, v<uzp1_299>.8h, v<uzp2_300>.8h
    stp q<add_303>, q<sub_304>, [x8, #192]
    zip1 v<zip1_305>.2d, v<add_160>.2d, v<mul_162>.2d
    zip2 v<zip2_306>.2d, v<add_160>.2d, v<mul_162>.2d
    add v<add_307>.8h, v<zip1_305>.8h, v<zip2_306>.8h
    sub v<sub_308>.8h, v<zip1_305>.8h, v<zip2_306>.8h
    mul v<mul_309>.8h, v<sub_308>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_310>.8h, v<sub_308>.8h, v<load_hi_167>.8h
    mls v<mul_309>.8h, v<sqrdmulh_310>.8h, v28.8h
    uzp1 v<uzp1_311>.4s, v<add_307>.4s, v<mul_309>.4s
    uzp2 v<uzp2_312>.4s, v<add_307>.4s, v<mul_309>.4s
    srshr v<quotient_313>.8h, v<uzp1_311>.8h, #13
    mls v<uzp1_311>.8h, v<quotient_313>.8h, v28.8h
    add v<add_314>.8h, v<uzp1_311>.8h, v<uzp2_312>.8h
    sub v<sub_315>.8h, v<uzp1_311>.8h, v<uzp2_312>.8h
    mul v<mul_316>.8h, v<sub_315>.8h, v<load_lo_176>.8h
    sqrdmulh v<sqrdmulh_317>.8h, v<sub_315>.8h, v<load_hi_177>.8h
    mls v<mul_316>.8h, v<sqrdmulh_317>.8h, v28.8h
    uzp1 v<uzp1_318>.8h, v<add_314>.8h, v<mul_316>.8h
    uzp2 v<uzp2_319>.8h, v<add_314>.8h, v<mul_316>.8h
    srshr v<quotient_320>.8h, v<uzp1_318>.8h, #13
    mls v<uzp1_318>.8h, v<quotient_320>.8h, v28.8h
    add v<add_321>.8h, v<uzp1_318>.8h, v<uzp2_319>.8h
    sub v<sub_322>.8h, v<uzp1_318>.8h, v<uzp2_319>.8h
    stp q<add_321>, q<sub_322>, [x8, #224]
slothy_zone1_end:

    // Pointwise products and inverse modulo 7297.
slothy_zone2_begin:
    ldr q<left_point_1>, [x3, #0]
    ldr q<right_point_2>, [x8, #0]
    sqdmulh v<sqdmulh_3>.8h, v<left_point_1>.8h, v<right_point_2>.8h
    mul v<mul_4>.8h, v<right_point_2>.8h, v29.8h
    mul v<mul_5>.8h, v<mul_4>.8h, v<left_point_1>.8h
    sqdmulh v<sqdmulh_6>.8h, v<mul_5>.8h, v28.8h
    sub v<sub_7>.8h, v<sqdmulh_3>.8h, v<sqdmulh_6>.8h
    sshr v<point_product_8>.8h, v<sub_7>.8h, #1
    ldr q<left_point_9>, [x3, #16]
    ldr q<right_point_10>, [x8, #16]
    sqdmulh v<sqdmulh_11>.8h, v<left_point_9>.8h, v<right_point_10>.8h
    mul v<mul_12>.8h, v<right_point_10>.8h, v29.8h
    mul v<mul_13>.8h, v<mul_12>.8h, v<left_point_9>.8h
    sqdmulh v<sqdmulh_14>.8h, v<mul_13>.8h, v28.8h
    sub v<sub_15>.8h, v<sqdmulh_11>.8h, v<sqdmulh_14>.8h
    sshr v<point_product_16>.8h, v<sub_15>.8h, #1
    ldr q<left_point_17>, [x3, #32]
    ldr q<right_point_18>, [x8, #32]
    sqdmulh v<sqdmulh_19>.8h, v<left_point_17>.8h, v<right_point_18>.8h
    mul v<mul_20>.8h, v<right_point_18>.8h, v29.8h
    mul v<mul_21>.8h, v<mul_20>.8h, v<left_point_17>.8h
    sqdmulh v<sqdmulh_22>.8h, v<mul_21>.8h, v28.8h
    sub v<sub_23>.8h, v<sqdmulh_19>.8h, v<sqdmulh_22>.8h
    sshr v<point_product_24>.8h, v<sub_23>.8h, #1
    ldr q<left_point_25>, [x3, #48]
    ldr q<right_point_26>, [x8, #48]
    sqdmulh v<sqdmulh_27>.8h, v<left_point_25>.8h, v<right_point_26>.8h
    mul v<mul_28>.8h, v<right_point_26>.8h, v29.8h
    mul v<mul_29>.8h, v<mul_28>.8h, v<left_point_25>.8h
    sqdmulh v<sqdmulh_30>.8h, v<mul_29>.8h, v28.8h
    sub v<sub_31>.8h, v<sqdmulh_27>.8h, v<sqdmulh_30>.8h
    sshr v<point_product_32>.8h, v<sub_31>.8h, #1
    ldr q<left_point_33>, [x3, #64]
    ldr q<right_point_34>, [x8, #64]
    sqdmulh v<sqdmulh_35>.8h, v<left_point_33>.8h, v<right_point_34>.8h
    mul v<mul_36>.8h, v<right_point_34>.8h, v29.8h
    mul v<mul_37>.8h, v<mul_36>.8h, v<left_point_33>.8h
    sqdmulh v<sqdmulh_38>.8h, v<mul_37>.8h, v28.8h
    sub v<sub_39>.8h, v<sqdmulh_35>.8h, v<sqdmulh_38>.8h
    sshr v<point_product_40>.8h, v<sub_39>.8h, #1
    ldr q<left_point_41>, [x3, #80]
    ldr q<right_point_42>, [x8, #80]
    sqdmulh v<sqdmulh_43>.8h, v<left_point_41>.8h, v<right_point_42>.8h
    mul v<mul_44>.8h, v<right_point_42>.8h, v29.8h
    mul v<mul_45>.8h, v<mul_44>.8h, v<left_point_41>.8h
    sqdmulh v<sqdmulh_46>.8h, v<mul_45>.8h, v28.8h
    sub v<sub_47>.8h, v<sqdmulh_43>.8h, v<sqdmulh_46>.8h
    sshr v<point_product_48>.8h, v<sub_47>.8h, #1
    ldr q<left_point_49>, [x3, #96]
    ldr q<right_point_50>, [x8, #96]
    sqdmulh v<sqdmulh_51>.8h, v<left_point_49>.8h, v<right_point_50>.8h
    mul v<mul_52>.8h, v<right_point_50>.8h, v29.8h
    mul v<mul_53>.8h, v<mul_52>.8h, v<left_point_49>.8h
    sqdmulh v<sqdmulh_54>.8h, v<mul_53>.8h, v28.8h
    sub v<sub_55>.8h, v<sqdmulh_51>.8h, v<sqdmulh_54>.8h
    sshr v<point_product_56>.8h, v<sub_55>.8h, #1
    ldr q<left_point_57>, [x3, #112]
    ldr q<right_point_58>, [x8, #112]
    sqdmulh v<sqdmulh_59>.8h, v<left_point_57>.8h, v<right_point_58>.8h
    mul v<mul_60>.8h, v<right_point_58>.8h, v29.8h
    mul v<mul_61>.8h, v<mul_60>.8h, v<left_point_57>.8h
    sqdmulh v<sqdmulh_62>.8h, v<mul_61>.8h, v28.8h
    sub v<sub_63>.8h, v<sqdmulh_59>.8h, v<sqdmulh_62>.8h
    sshr v<point_product_64>.8h, v<sub_63>.8h, #1
    ldr q<left_point_65>, [x3, #128]
    ldr q<right_point_66>, [x8, #128]
    sqdmulh v<sqdmulh_67>.8h, v<left_point_65>.8h, v<right_point_66>.8h
    mul v<mul_68>.8h, v<right_point_66>.8h, v29.8h
    mul v<mul_69>.8h, v<mul_68>.8h, v<left_point_65>.8h
    sqdmulh v<sqdmulh_70>.8h, v<mul_69>.8h, v28.8h
    sub v<sub_71>.8h, v<sqdmulh_67>.8h, v<sqdmulh_70>.8h
    sshr v<point_product_72>.8h, v<sub_71>.8h, #1
    ldr q<left_point_73>, [x3, #144]
    ldr q<right_point_74>, [x8, #144]
    sqdmulh v<sqdmulh_75>.8h, v<left_point_73>.8h, v<right_point_74>.8h
    mul v<mul_76>.8h, v<right_point_74>.8h, v29.8h
    mul v<mul_77>.8h, v<mul_76>.8h, v<left_point_73>.8h
    sqdmulh v<sqdmulh_78>.8h, v<mul_77>.8h, v28.8h
    sub v<sub_79>.8h, v<sqdmulh_75>.8h, v<sqdmulh_78>.8h
    sshr v<point_product_80>.8h, v<sub_79>.8h, #1
    ldr q<left_point_81>, [x3, #160]
    ldr q<right_point_82>, [x8, #160]
    sqdmulh v<sqdmulh_83>.8h, v<left_point_81>.8h, v<right_point_82>.8h
    mul v<mul_84>.8h, v<right_point_82>.8h, v29.8h
    mul v<mul_85>.8h, v<mul_84>.8h, v<left_point_81>.8h
    sqdmulh v<sqdmulh_86>.8h, v<mul_85>.8h, v28.8h
    sub v<sub_87>.8h, v<sqdmulh_83>.8h, v<sqdmulh_86>.8h
    sshr v<point_product_88>.8h, v<sub_87>.8h, #1
    ldr q<left_point_89>, [x3, #176]
    ldr q<right_point_90>, [x8, #176]
    sqdmulh v<sqdmulh_91>.8h, v<left_point_89>.8h, v<right_point_90>.8h
    mul v<mul_92>.8h, v<right_point_90>.8h, v29.8h
    mul v<mul_93>.8h, v<mul_92>.8h, v<left_point_89>.8h
    sqdmulh v<sqdmulh_94>.8h, v<mul_93>.8h, v28.8h
    sub v<sub_95>.8h, v<sqdmulh_91>.8h, v<sqdmulh_94>.8h
    sshr v<point_product_96>.8h, v<sub_95>.8h, #1
    ldr q<left_point_97>, [x3, #192]
    ldr q<right_point_98>, [x8, #192]
    sqdmulh v<sqdmulh_99>.8h, v<left_point_97>.8h, v<right_point_98>.8h
    mul v<mul_100>.8h, v<right_point_98>.8h, v29.8h
    mul v<mul_101>.8h, v<mul_100>.8h, v<left_point_97>.8h
    sqdmulh v<sqdmulh_102>.8h, v<mul_101>.8h, v28.8h
    sub v<sub_103>.8h, v<sqdmulh_99>.8h, v<sqdmulh_102>.8h
    sshr v<point_product_104>.8h, v<sub_103>.8h, #1
    ldr q<left_point_105>, [x3, #208]
    ldr q<right_point_106>, [x8, #208]
    sqdmulh v<sqdmulh_107>.8h, v<left_point_105>.8h, v<right_point_106>.8h
    mul v<mul_108>.8h, v<right_point_106>.8h, v29.8h
    mul v<mul_109>.8h, v<mul_108>.8h, v<left_point_105>.8h
    sqdmulh v<sqdmulh_110>.8h, v<mul_109>.8h, v28.8h
    sub v<sub_111>.8h, v<sqdmulh_107>.8h, v<sqdmulh_110>.8h
    sshr v<point_product_112>.8h, v<sub_111>.8h, #1
    ldr q<left_point_113>, [x3, #224]
    ldr q<right_point_114>, [x8, #224]
    srshr v<quotient_115>.8h, v<right_point_114>.8h, #13
    mls v<right_point_114>.8h, v<quotient_115>.8h, v28.8h
    sqdmulh v<sqdmulh_116>.8h, v<left_point_113>.8h, v<right_point_114>.8h
    mul v<mul_117>.8h, v<right_point_114>.8h, v29.8h
    mul v<mul_118>.8h, v<mul_117>.8h, v<left_point_113>.8h
    sqdmulh v<sqdmulh_119>.8h, v<mul_118>.8h, v28.8h
    sub v<sub_120>.8h, v<sqdmulh_116>.8h, v<sqdmulh_119>.8h
    sshr v<point_product_121>.8h, v<sub_120>.8h, #1
    ldr q<left_point_122>, [x3, #240]
    ldr q<right_point_123>, [x8, #240]
    srshr v<quotient_124>.8h, v<right_point_123>.8h, #13
    mls v<right_point_123>.8h, v<quotient_124>.8h, v28.8h
    sqdmulh v<sqdmulh_125>.8h, v<left_point_122>.8h, v<right_point_123>.8h
    mul v<mul_126>.8h, v<right_point_123>.8h, v29.8h
    mul v<mul_127>.8h, v<mul_126>.8h, v<left_point_122>.8h
    sqdmulh v<sqdmulh_128>.8h, v<mul_127>.8h, v28.8h
    sub v<sub_129>.8h, v<sqdmulh_125>.8h, v<sqdmulh_128>.8h
    sshr v<point_product_130>.8h, v<sub_129>.8h, #1
    add v<add_131>.8h, v<point_product_8>.8h, v<point_product_16>.8h
    sub v<sub_132>.8h, v<point_product_8>.8h, v<point_product_16>.8h
    zip1 v<zip1_133>.8h, v<add_131>.8h, v<sub_132>.8h
    zip2 v<zip2_134>.8h, v<add_131>.8h, v<sub_132>.8h
    ldp q<load_lo_135>, q<load_hi_136>, [x6, #512]
    mul v<mul_137>.8h, v<zip2_134>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_138>.8h, v<zip2_134>.8h, v<load_hi_136>.8h
    mls v<mul_137>.8h, v<sqrdmulh_138>.8h, v28.8h
    add v<add_139>.8h, v<zip1_133>.8h, v<mul_137>.8h
    sub v<sub_140>.8h, v<zip1_133>.8h, v<mul_137>.8h
    zip1 v<zip1_141>.4s, v<add_139>.4s, v<sub_140>.4s
    zip2 v<zip2_142>.4s, v<add_139>.4s, v<sub_140>.4s
    ldp q<load_lo_143>, q<load_hi_144>, [x6, #480]
    mul v<mul_145>.8h, v<zip2_142>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_146>.8h, v<zip2_142>.8h, v<load_hi_144>.8h
    mls v<mul_145>.8h, v<sqrdmulh_146>.8h, v28.8h
    add v<add_147>.8h, v<zip1_141>.8h, v<mul_145>.8h
    sub v<sub_148>.8h, v<zip1_141>.8h, v<mul_145>.8h
    zip1 v<zip1_149>.2d, v<add_147>.2d, v<sub_148>.2d
    zip2 v<zip2_150>.2d, v<add_147>.2d, v<sub_148>.2d
    add v<add_151>.8h, v<point_product_24>.8h, v<point_product_32>.8h
    sub v<sub_152>.8h, v<point_product_24>.8h, v<point_product_32>.8h
    zip1 v<zip1_153>.8h, v<add_151>.8h, v<sub_152>.8h
    zip2 v<zip2_154>.8h, v<add_151>.8h, v<sub_152>.8h
    mul v<mul_155>.8h, v<zip2_154>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_156>.8h, v<zip2_154>.8h, v<load_hi_136>.8h
    mls v<mul_155>.8h, v<sqrdmulh_156>.8h, v28.8h
    add v<add_157>.8h, v<zip1_153>.8h, v<mul_155>.8h
    sub v<sub_158>.8h, v<zip1_153>.8h, v<mul_155>.8h
    zip1 v<zip1_159>.4s, v<add_157>.4s, v<sub_158>.4s
    zip2 v<zip2_160>.4s, v<add_157>.4s, v<sub_158>.4s
    mul v<mul_161>.8h, v<zip2_160>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_162>.8h, v<zip2_160>.8h, v<load_hi_144>.8h
    mls v<mul_161>.8h, v<sqrdmulh_162>.8h, v28.8h
    add v<add_163>.8h, v<zip1_159>.8h, v<mul_161>.8h
    sub v<sub_164>.8h, v<zip1_159>.8h, v<mul_161>.8h
    zip1 v<zip1_165>.2d, v<add_163>.2d, v<sub_164>.2d
    zip2 v<zip2_166>.2d, v<add_163>.2d, v<sub_164>.2d
    add v<add_167>.8h, v<point_product_40>.8h, v<point_product_48>.8h
    sub v<sub_168>.8h, v<point_product_40>.8h, v<point_product_48>.8h
    zip1 v<zip1_169>.8h, v<add_167>.8h, v<sub_168>.8h
    zip2 v<zip2_170>.8h, v<add_167>.8h, v<sub_168>.8h
    mul v<mul_171>.8h, v<zip2_170>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_172>.8h, v<zip2_170>.8h, v<load_hi_136>.8h
    mls v<mul_171>.8h, v<sqrdmulh_172>.8h, v28.8h
    add v<add_173>.8h, v<zip1_169>.8h, v<mul_171>.8h
    sub v<sub_174>.8h, v<zip1_169>.8h, v<mul_171>.8h
    zip1 v<zip1_175>.4s, v<add_173>.4s, v<sub_174>.4s
    zip2 v<zip2_176>.4s, v<add_173>.4s, v<sub_174>.4s
    mul v<mul_177>.8h, v<zip2_176>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_178>.8h, v<zip2_176>.8h, v<load_hi_144>.8h
    mls v<mul_177>.8h, v<sqrdmulh_178>.8h, v28.8h
    add v<add_179>.8h, v<zip1_175>.8h, v<mul_177>.8h
    sub v<sub_180>.8h, v<zip1_175>.8h, v<mul_177>.8h
    zip1 v<zip1_181>.2d, v<add_179>.2d, v<sub_180>.2d
    zip2 v<zip2_182>.2d, v<add_179>.2d, v<sub_180>.2d
    add v<add_183>.8h, v<point_product_56>.8h, v<point_product_64>.8h
    sub v<sub_184>.8h, v<point_product_56>.8h, v<point_product_64>.8h
    zip1 v<zip1_185>.8h, v<add_183>.8h, v<sub_184>.8h
    zip2 v<zip2_186>.8h, v<add_183>.8h, v<sub_184>.8h
    mul v<mul_187>.8h, v<zip2_186>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_188>.8h, v<zip2_186>.8h, v<load_hi_136>.8h
    mls v<mul_187>.8h, v<sqrdmulh_188>.8h, v28.8h
    add v<add_189>.8h, v<zip1_185>.8h, v<mul_187>.8h
    sub v<sub_190>.8h, v<zip1_185>.8h, v<mul_187>.8h
    zip1 v<zip1_191>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_192>.4s, v<add_189>.4s, v<sub_190>.4s
    mul v<mul_193>.8h, v<zip2_192>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_194>.8h, v<zip2_192>.8h, v<load_hi_144>.8h
    mls v<mul_193>.8h, v<sqrdmulh_194>.8h, v28.8h
    add v<add_195>.8h, v<zip1_191>.8h, v<mul_193>.8h
    sub v<sub_196>.8h, v<zip1_191>.8h, v<mul_193>.8h
    zip1 v<zip1_197>.2d, v<add_195>.2d, v<sub_196>.2d
    zip2 v<zip2_198>.2d, v<add_195>.2d, v<sub_196>.2d
    add v<add_199>.8h, v<point_product_72>.8h, v<point_product_80>.8h
    sub v<sub_200>.8h, v<point_product_72>.8h, v<point_product_80>.8h
    zip1 v<zip1_201>.8h, v<add_199>.8h, v<sub_200>.8h
    zip2 v<zip2_202>.8h, v<add_199>.8h, v<sub_200>.8h
    mul v<mul_203>.8h, v<zip2_202>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_204>.8h, v<zip2_202>.8h, v<load_hi_136>.8h
    mls v<mul_203>.8h, v<sqrdmulh_204>.8h, v28.8h
    add v<add_205>.8h, v<zip1_201>.8h, v<mul_203>.8h
    sub v<sub_206>.8h, v<zip1_201>.8h, v<mul_203>.8h
    zip1 v<zip1_207>.4s, v<add_205>.4s, v<sub_206>.4s
    zip2 v<zip2_208>.4s, v<add_205>.4s, v<sub_206>.4s
    mul v<mul_209>.8h, v<zip2_208>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_210>.8h, v<zip2_208>.8h, v<load_hi_144>.8h
    mls v<mul_209>.8h, v<sqrdmulh_210>.8h, v28.8h
    add v<add_211>.8h, v<zip1_207>.8h, v<mul_209>.8h
    sub v<sub_212>.8h, v<zip1_207>.8h, v<mul_209>.8h
    zip1 v<zip1_213>.2d, v<add_211>.2d, v<sub_212>.2d
    zip2 v<zip2_214>.2d, v<add_211>.2d, v<sub_212>.2d
    add v<add_215>.8h, v<point_product_88>.8h, v<point_product_96>.8h
    sub v<sub_216>.8h, v<point_product_88>.8h, v<point_product_96>.8h
    zip1 v<zip1_217>.8h, v<add_215>.8h, v<sub_216>.8h
    zip2 v<zip2_218>.8h, v<add_215>.8h, v<sub_216>.8h
    mul v<mul_219>.8h, v<zip2_218>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_220>.8h, v<zip2_218>.8h, v<load_hi_136>.8h
    mls v<mul_219>.8h, v<sqrdmulh_220>.8h, v28.8h
    add v<add_221>.8h, v<zip1_217>.8h, v<mul_219>.8h
    sub v<sub_222>.8h, v<zip1_217>.8h, v<mul_219>.8h
    zip1 v<zip1_223>.4s, v<add_221>.4s, v<sub_222>.4s
    zip2 v<zip2_224>.4s, v<add_221>.4s, v<sub_222>.4s
    mul v<mul_225>.8h, v<zip2_224>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_226>.8h, v<zip2_224>.8h, v<load_hi_144>.8h
    mls v<mul_225>.8h, v<sqrdmulh_226>.8h, v28.8h
    add v<add_227>.8h, v<zip1_223>.8h, v<mul_225>.8h
    sub v<sub_228>.8h, v<zip1_223>.8h, v<mul_225>.8h
    zip1 v<zip1_229>.2d, v<add_227>.2d, v<sub_228>.2d
    zip2 v<zip2_230>.2d, v<add_227>.2d, v<sub_228>.2d
    add v<add_231>.8h, v<point_product_104>.8h, v<point_product_112>.8h
    sub v<sub_232>.8h, v<point_product_104>.8h, v<point_product_112>.8h
    zip1 v<zip1_233>.8h, v<add_231>.8h, v<sub_232>.8h
    zip2 v<zip2_234>.8h, v<add_231>.8h, v<sub_232>.8h
    mul v<mul_235>.8h, v<zip2_234>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_236>.8h, v<zip2_234>.8h, v<load_hi_136>.8h
    mls v<mul_235>.8h, v<sqrdmulh_236>.8h, v28.8h
    add v<add_237>.8h, v<zip1_233>.8h, v<mul_235>.8h
    sub v<sub_238>.8h, v<zip1_233>.8h, v<mul_235>.8h
    zip1 v<zip1_239>.4s, v<add_237>.4s, v<sub_238>.4s
    zip2 v<zip2_240>.4s, v<add_237>.4s, v<sub_238>.4s
    mul v<mul_241>.8h, v<zip2_240>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_242>.8h, v<zip2_240>.8h, v<load_hi_144>.8h
    mls v<mul_241>.8h, v<sqrdmulh_242>.8h, v28.8h
    add v<add_243>.8h, v<zip1_239>.8h, v<mul_241>.8h
    sub v<sub_244>.8h, v<zip1_239>.8h, v<mul_241>.8h
    zip1 v<zip1_245>.2d, v<add_243>.2d, v<sub_244>.2d
    zip2 v<zip2_246>.2d, v<add_243>.2d, v<sub_244>.2d
    add v<add_247>.8h, v<point_product_121>.8h, v<point_product_130>.8h
    sub v<sub_248>.8h, v<point_product_121>.8h, v<point_product_130>.8h
    zip1 v<zip1_249>.8h, v<add_247>.8h, v<sub_248>.8h
    zip2 v<zip2_250>.8h, v<add_247>.8h, v<sub_248>.8h
    mul v<mul_251>.8h, v<zip2_250>.8h, v<load_lo_135>.8h
    sqrdmulh v<sqrdmulh_252>.8h, v<zip2_250>.8h, v<load_hi_136>.8h
    mls v<mul_251>.8h, v<sqrdmulh_252>.8h, v28.8h
    add v<add_253>.8h, v<zip1_249>.8h, v<mul_251>.8h
    sub v<sub_254>.8h, v<zip1_249>.8h, v<mul_251>.8h
    zip1 v<zip1_255>.4s, v<add_253>.4s, v<sub_254>.4s
    zip2 v<zip2_256>.4s, v<add_253>.4s, v<sub_254>.4s
    mul v<mul_257>.8h, v<zip2_256>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_258>.8h, v<zip2_256>.8h, v<load_hi_144>.8h
    mls v<mul_257>.8h, v<sqrdmulh_258>.8h, v28.8h
    add v<add_259>.8h, v<zip1_255>.8h, v<mul_257>.8h
    sub v<sub_260>.8h, v<zip1_255>.8h, v<mul_257>.8h
    zip1 v<zip1_261>.2d, v<add_259>.2d, v<sub_260>.2d
    zip2 v<zip2_262>.2d, v<add_259>.2d, v<sub_260>.2d
    ldp q<load_lo_263>, q<load_hi_264>, [x6, #448]
    mul v<mul_265>.8h, v<zip2_150>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_266>.8h, v<zip2_150>.8h, v<load_hi_264>.8h
    mls v<mul_265>.8h, v<sqrdmulh_266>.8h, v28.8h
    add v<add_267>.8h, v<zip1_149>.8h, v<mul_265>.8h
    sub v<sub_268>.8h, v<zip1_149>.8h, v<mul_265>.8h
    mul v<mul_269>.8h, v<zip2_166>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_270>.8h, v<zip2_166>.8h, v<load_hi_264>.8h
    mls v<mul_269>.8h, v<sqrdmulh_270>.8h, v28.8h
    add v<add_271>.8h, v<zip1_165>.8h, v<mul_269>.8h
    sub v<sub_272>.8h, v<zip1_165>.8h, v<mul_269>.8h
    mul v<mul_273>.8h, v<zip2_182>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_274>.8h, v<zip2_182>.8h, v<load_hi_264>.8h
    mls v<mul_273>.8h, v<sqrdmulh_274>.8h, v28.8h
    add v<add_275>.8h, v<zip1_181>.8h, v<mul_273>.8h
    sub v<sub_276>.8h, v<zip1_181>.8h, v<mul_273>.8h
    mul v<mul_277>.8h, v<zip2_198>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_278>.8h, v<zip2_198>.8h, v<load_hi_264>.8h
    mls v<mul_277>.8h, v<sqrdmulh_278>.8h, v28.8h
    add v<add_279>.8h, v<zip1_197>.8h, v<mul_277>.8h
    sub v<sub_280>.8h, v<zip1_197>.8h, v<mul_277>.8h
    mul v<mul_281>.8h, v<zip2_214>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_282>.8h, v<zip2_214>.8h, v<load_hi_264>.8h
    mls v<mul_281>.8h, v<sqrdmulh_282>.8h, v28.8h
    add v<add_283>.8h, v<zip1_213>.8h, v<mul_281>.8h
    sub v<sub_284>.8h, v<zip1_213>.8h, v<mul_281>.8h
    mul v<mul_285>.8h, v<zip2_230>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_286>.8h, v<zip2_230>.8h, v<load_hi_264>.8h
    mls v<mul_285>.8h, v<sqrdmulh_286>.8h, v28.8h
    add v<add_287>.8h, v<zip1_229>.8h, v<mul_285>.8h
    sub v<sub_288>.8h, v<zip1_229>.8h, v<mul_285>.8h
    mul v<mul_289>.8h, v<zip2_246>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_290>.8h, v<zip2_246>.8h, v<load_hi_264>.8h
    mls v<mul_289>.8h, v<sqrdmulh_290>.8h, v28.8h
    add v<add_291>.8h, v<zip1_245>.8h, v<mul_289>.8h
    sub v<sub_292>.8h, v<zip1_245>.8h, v<mul_289>.8h
    mul v<mul_293>.8h, v<zip2_262>.8h, v<load_lo_263>.8h
    sqrdmulh v<sqrdmulh_294>.8h, v<zip2_262>.8h, v<load_hi_264>.8h
    mls v<mul_293>.8h, v<sqrdmulh_294>.8h, v28.8h
    add v<add_295>.8h, v<zip1_261>.8h, v<mul_293>.8h
    sub v<sub_296>.8h, v<zip1_261>.8h, v<mul_293>.8h
    ldp q<load_lo_297>, q<load_hi_298>, [x6, #384]
    mul v<mul_299>.8h, v<add_271>.8h, v<load_lo_297>.8h
    sqrdmulh v<sqrdmulh_300>.8h, v<add_271>.8h, v<load_hi_298>.8h
    mls v<mul_299>.8h, v<sqrdmulh_300>.8h, v28.8h
    srshr v<quotient_301>.8h, v<add_267>.8h, #13
    mls v<add_267>.8h, v<quotient_301>.8h, v28.8h
    add v<add_302>.8h, v<add_267>.8h, v<mul_299>.8h
    sub v<sub_303>.8h, v<add_267>.8h, v<mul_299>.8h
    mul v<mul_304>.8h, v<add_279>.8h, v<load_lo_297>.8h
    sqrdmulh v<sqrdmulh_305>.8h, v<add_279>.8h, v<load_hi_298>.8h
    mls v<mul_304>.8h, v<sqrdmulh_305>.8h, v28.8h
    srshr v<quotient_306>.8h, v<add_275>.8h, #13
    mls v<add_275>.8h, v<quotient_306>.8h, v28.8h
    add v<add_307>.8h, v<add_275>.8h, v<mul_304>.8h
    sub v<sub_308>.8h, v<add_275>.8h, v<mul_304>.8h
    mul v<mul_309>.8h, v<add_287>.8h, v<load_lo_297>.8h
    sqrdmulh v<sqrdmulh_310>.8h, v<add_287>.8h, v<load_hi_298>.8h
    mls v<mul_309>.8h, v<sqrdmulh_310>.8h, v28.8h
    srshr v<quotient_311>.8h, v<add_283>.8h, #13
    mls v<add_283>.8h, v<quotient_311>.8h, v28.8h
    add v<add_312>.8h, v<add_283>.8h, v<mul_309>.8h
    sub v<sub_313>.8h, v<add_283>.8h, v<mul_309>.8h
    mul v<mul_314>.8h, v<add_295>.8h, v<load_lo_297>.8h
    sqrdmulh v<sqrdmulh_315>.8h, v<add_295>.8h, v<load_hi_298>.8h
    mls v<mul_314>.8h, v<sqrdmulh_315>.8h, v28.8h
    srshr v<quotient_316>.8h, v<add_291>.8h, #13
    mls v<add_291>.8h, v<quotient_316>.8h, v28.8h
    add v<add_317>.8h, v<add_291>.8h, v<mul_314>.8h
    sub v<sub_318>.8h, v<add_291>.8h, v<mul_314>.8h
    ldp q<load_lo_319>, q<load_hi_320>, [x6, #416]
    mul v<mul_321>.8h, v<sub_272>.8h, v<load_lo_319>.8h
    sqrdmulh v<sqrdmulh_322>.8h, v<sub_272>.8h, v<load_hi_320>.8h
    mls v<mul_321>.8h, v<sqrdmulh_322>.8h, v28.8h
    srshr v<quotient_323>.8h, v<sub_268>.8h, #13
    mls v<sub_268>.8h, v<quotient_323>.8h, v28.8h
    add v<add_324>.8h, v<sub_268>.8h, v<mul_321>.8h
    sub v<sub_325>.8h, v<sub_268>.8h, v<mul_321>.8h
    mul v<mul_326>.8h, v<sub_280>.8h, v<load_lo_319>.8h
    sqrdmulh v<sqrdmulh_327>.8h, v<sub_280>.8h, v<load_hi_320>.8h
    mls v<mul_326>.8h, v<sqrdmulh_327>.8h, v28.8h
    srshr v<quotient_328>.8h, v<sub_276>.8h, #13
    mls v<sub_276>.8h, v<quotient_328>.8h, v28.8h
    add v<add_329>.8h, v<sub_276>.8h, v<mul_326>.8h
    sub v<sub_330>.8h, v<sub_276>.8h, v<mul_326>.8h
    mul v<mul_331>.8h, v<sub_288>.8h, v<load_lo_319>.8h
    sqrdmulh v<sqrdmulh_332>.8h, v<sub_288>.8h, v<load_hi_320>.8h
    mls v<mul_331>.8h, v<sqrdmulh_332>.8h, v28.8h
    srshr v<quotient_333>.8h, v<sub_284>.8h, #13
    mls v<sub_284>.8h, v<quotient_333>.8h, v28.8h
    add v<add_334>.8h, v<sub_284>.8h, v<mul_331>.8h
    sub v<sub_335>.8h, v<sub_284>.8h, v<mul_331>.8h
    mul v<mul_336>.8h, v<sub_296>.8h, v<load_lo_319>.8h
    sqrdmulh v<sqrdmulh_337>.8h, v<sub_296>.8h, v<load_hi_320>.8h
    mls v<mul_336>.8h, v<sqrdmulh_337>.8h, v28.8h
    srshr v<quotient_338>.8h, v<sub_292>.8h, #13
    mls v<sub_292>.8h, v<quotient_338>.8h, v28.8h
    add v<add_339>.8h, v<sub_292>.8h, v<mul_336>.8h
    sub v<sub_340>.8h, v<sub_292>.8h, v<mul_336>.8h
    ldp q<load_lo_341>, q<load_hi_342>, [x6, #256]
    mul v<mul_343>.8h, v<add_307>.8h, v<load_lo_341>.8h
    sqrdmulh v<sqrdmulh_344>.8h, v<add_307>.8h, v<load_hi_342>.8h
    mls v<mul_343>.8h, v<sqrdmulh_344>.8h, v28.8h
    add v<add_345>.8h, v<add_302>.8h, v<mul_343>.8h
    sub v<sub_346>.8h, v<add_302>.8h, v<mul_343>.8h
    mul v<mul_347>.8h, v<add_317>.8h, v<load_lo_341>.8h
    sqrdmulh v<sqrdmulh_348>.8h, v<add_317>.8h, v<load_hi_342>.8h
    mls v<mul_347>.8h, v<sqrdmulh_348>.8h, v28.8h
    add v<add_349>.8h, v<add_312>.8h, v<mul_347>.8h
    sub v<sub_350>.8h, v<add_312>.8h, v<mul_347>.8h
    ldp q<load_lo_351>, q<load_hi_352>, [x6, #288]
    mul v<mul_353>.8h, v<add_329>.8h, v<load_lo_351>.8h
    sqrdmulh v<sqrdmulh_354>.8h, v<add_329>.8h, v<load_hi_352>.8h
    mls v<mul_353>.8h, v<sqrdmulh_354>.8h, v28.8h
    add v<add_355>.8h, v<add_324>.8h, v<mul_353>.8h
    sub v<sub_356>.8h, v<add_324>.8h, v<mul_353>.8h
    mul v<mul_357>.8h, v<add_339>.8h, v<load_lo_351>.8h
    sqrdmulh v<sqrdmulh_358>.8h, v<add_339>.8h, v<load_hi_352>.8h
    mls v<mul_357>.8h, v<sqrdmulh_358>.8h, v28.8h
    add v<add_359>.8h, v<add_334>.8h, v<mul_357>.8h
    sub v<sub_360>.8h, v<add_334>.8h, v<mul_357>.8h
    ldp q<load_lo_361>, q<load_hi_362>, [x6, #320]
    mul v<mul_363>.8h, v<sub_308>.8h, v<load_lo_361>.8h
    sqrdmulh v<sqrdmulh_364>.8h, v<sub_308>.8h, v<load_hi_362>.8h
    mls v<mul_363>.8h, v<sqrdmulh_364>.8h, v28.8h
    add v<add_365>.8h, v<sub_303>.8h, v<mul_363>.8h
    sub v<sub_366>.8h, v<sub_303>.8h, v<mul_363>.8h
    mul v<mul_367>.8h, v<sub_318>.8h, v<load_lo_361>.8h
    sqrdmulh v<sqrdmulh_368>.8h, v<sub_318>.8h, v<load_hi_362>.8h
    mls v<mul_367>.8h, v<sqrdmulh_368>.8h, v28.8h
    add v<add_369>.8h, v<sub_313>.8h, v<mul_367>.8h
    sub v<sub_370>.8h, v<sub_313>.8h, v<mul_367>.8h
    ldp q<load_lo_371>, q<load_hi_372>, [x6, #352]
    mul v<mul_373>.8h, v<sub_330>.8h, v<load_lo_371>.8h
    sqrdmulh v<sqrdmulh_374>.8h, v<sub_330>.8h, v<load_hi_372>.8h
    mls v<mul_373>.8h, v<sqrdmulh_374>.8h, v28.8h
    add v<add_375>.8h, v<sub_325>.8h, v<mul_373>.8h
    sub v<sub_376>.8h, v<sub_325>.8h, v<mul_373>.8h
    mul v<mul_377>.8h, v<sub_340>.8h, v<load_lo_371>.8h
    sqrdmulh v<sqrdmulh_378>.8h, v<sub_340>.8h, v<load_hi_372>.8h
    mls v<mul_377>.8h, v<sqrdmulh_378>.8h, v28.8h
    add v<add_379>.8h, v<sub_335>.8h, v<mul_377>.8h
    sub v<sub_380>.8h, v<sub_335>.8h, v<mul_377>.8h
    ldp q<load_lo_381>, q<load_hi_382>, [x6, #0]
    mul v<mul_383>.8h, v<add_349>.8h, v<load_lo_381>.8h
    sqrdmulh v<sqrdmulh_384>.8h, v<add_349>.8h, v<load_hi_382>.8h
    mls v<mul_383>.8h, v<sqrdmulh_384>.8h, v28.8h
    add v<add_385>.8h, v<add_345>.8h, v<mul_383>.8h
    sub v<sub_386>.8h, v<add_345>.8h, v<mul_383>.8h
    ldp q<load_lo_387>, q<load_hi_388>, [x6, #32]
    mul v<mul_389>.8h, v<add_359>.8h, v<load_lo_387>.8h
    sqrdmulh v<sqrdmulh_390>.8h, v<add_359>.8h, v<load_hi_388>.8h
    mls v<mul_389>.8h, v<sqrdmulh_390>.8h, v28.8h
    add v<add_391>.8h, v<add_355>.8h, v<mul_389>.8h
    sub v<sub_392>.8h, v<add_355>.8h, v<mul_389>.8h
    ldp q<load_lo_393>, q<load_hi_394>, [x6, #64]
    mul v<mul_395>.8h, v<add_369>.8h, v<load_lo_393>.8h
    sqrdmulh v<sqrdmulh_396>.8h, v<add_369>.8h, v<load_hi_394>.8h
    mls v<mul_395>.8h, v<sqrdmulh_396>.8h, v28.8h
    add v<add_397>.8h, v<add_365>.8h, v<mul_395>.8h
    sub v<sub_398>.8h, v<add_365>.8h, v<mul_395>.8h
    ldp q<load_lo_399>, q<load_hi_400>, [x6, #96]
    mul v<mul_401>.8h, v<add_379>.8h, v<load_lo_399>.8h
    sqrdmulh v<sqrdmulh_402>.8h, v<add_379>.8h, v<load_hi_400>.8h
    mls v<mul_401>.8h, v<sqrdmulh_402>.8h, v28.8h
    add v<add_403>.8h, v<add_375>.8h, v<mul_401>.8h
    sub v<sub_404>.8h, v<add_375>.8h, v<mul_401>.8h
    ldp q<load_lo_405>, q<load_hi_406>, [x6, #128]
    mul v<mul_407>.8h, v<sub_350>.8h, v<load_lo_405>.8h
    sqrdmulh v<sqrdmulh_408>.8h, v<sub_350>.8h, v<load_hi_406>.8h
    mls v<mul_407>.8h, v<sqrdmulh_408>.8h, v28.8h
    add v<add_409>.8h, v<sub_346>.8h, v<mul_407>.8h
    sub v<sub_410>.8h, v<sub_346>.8h, v<mul_407>.8h
    ldp q<load_lo_411>, q<load_hi_412>, [x6, #160]
    mul v<mul_413>.8h, v<sub_360>.8h, v<load_lo_411>.8h
    sqrdmulh v<sqrdmulh_414>.8h, v<sub_360>.8h, v<load_hi_412>.8h
    mls v<mul_413>.8h, v<sqrdmulh_414>.8h, v28.8h
    add v<add_415>.8h, v<sub_356>.8h, v<mul_413>.8h
    sub v<sub_416>.8h, v<sub_356>.8h, v<mul_413>.8h
    ldp q<load_lo_417>, q<load_hi_418>, [x6, #192]
    mul v<mul_419>.8h, v<sub_370>.8h, v<load_lo_417>.8h
    sqrdmulh v<sqrdmulh_420>.8h, v<sub_370>.8h, v<load_hi_418>.8h
    mls v<mul_419>.8h, v<sqrdmulh_420>.8h, v28.8h
    add v<add_421>.8h, v<sub_366>.8h, v<mul_419>.8h
    sub v<sub_422>.8h, v<sub_366>.8h, v<mul_419>.8h
    ldp q<load_lo_423>, q<load_hi_424>, [x6, #224]
    mul v<mul_425>.8h, v<sub_380>.8h, v<load_lo_423>.8h
    sqrdmulh v<sqrdmulh_426>.8h, v<sub_380>.8h, v<load_hi_424>.8h
    mls v<mul_425>.8h, v<sqrdmulh_426>.8h, v28.8h
    add v<add_427>.8h, v<sub_376>.8h, v<mul_425>.8h
    sub v<sub_428>.8h, v<sub_376>.8h, v<mul_425>.8h
    mul v<mul_429>.8h, v<add_385>.8h, v30.8h
    sqrdmulh v<sqrdmulh_430>.8h, v<add_385>.8h, v31.8h
    mls v<mul_429>.8h, v<sqrdmulh_430>.8h, v28.8h
    sshr v<sign_431>.8h, v<mul_429>.8h, #15
    and v<and_432>.16b, v<sign_431>.16b, v28.16b
    add v<add_433>.8h, v<mul_429>.8h, v<and_432>.8h
    str q<add_433>, [x3, #256]
    mul v<mul_434>.8h, v<add_391>.8h, v30.8h
    sqrdmulh v<sqrdmulh_435>.8h, v<add_391>.8h, v31.8h
    mls v<mul_434>.8h, v<sqrdmulh_435>.8h, v28.8h
    sshr v<sign_436>.8h, v<mul_434>.8h, #15
    and v<and_437>.16b, v<sign_436>.16b, v28.16b
    add v<add_438>.8h, v<mul_434>.8h, v<and_437>.8h
    str q<add_438>, [x3, #272]
    mul v<mul_439>.8h, v<add_397>.8h, v30.8h
    sqrdmulh v<sqrdmulh_440>.8h, v<add_397>.8h, v31.8h
    mls v<mul_439>.8h, v<sqrdmulh_440>.8h, v28.8h
    sshr v<sign_441>.8h, v<mul_439>.8h, #15
    and v<and_442>.16b, v<sign_441>.16b, v28.16b
    add v<add_443>.8h, v<mul_439>.8h, v<and_442>.8h
    str q<add_443>, [x3, #288]
    mul v<mul_444>.8h, v<add_403>.8h, v30.8h
    sqrdmulh v<sqrdmulh_445>.8h, v<add_403>.8h, v31.8h
    mls v<mul_444>.8h, v<sqrdmulh_445>.8h, v28.8h
    sshr v<sign_446>.8h, v<mul_444>.8h, #15
    and v<and_447>.16b, v<sign_446>.16b, v28.16b
    add v<add_448>.8h, v<mul_444>.8h, v<and_447>.8h
    str q<add_448>, [x3, #304]
    mul v<mul_449>.8h, v<add_409>.8h, v30.8h
    sqrdmulh v<sqrdmulh_450>.8h, v<add_409>.8h, v31.8h
    mls v<mul_449>.8h, v<sqrdmulh_450>.8h, v28.8h
    sshr v<sign_451>.8h, v<mul_449>.8h, #15
    and v<and_452>.16b, v<sign_451>.16b, v28.16b
    add v<add_453>.8h, v<mul_449>.8h, v<and_452>.8h
    str q<add_453>, [x3, #320]
    mul v<mul_454>.8h, v<add_415>.8h, v30.8h
    sqrdmulh v<sqrdmulh_455>.8h, v<add_415>.8h, v31.8h
    mls v<mul_454>.8h, v<sqrdmulh_455>.8h, v28.8h
    sshr v<sign_456>.8h, v<mul_454>.8h, #15
    and v<and_457>.16b, v<sign_456>.16b, v28.16b
    add v<add_458>.8h, v<mul_454>.8h, v<and_457>.8h
    str q<add_458>, [x3, #336]
    mul v<mul_459>.8h, v<add_421>.8h, v30.8h
    sqrdmulh v<sqrdmulh_460>.8h, v<add_421>.8h, v31.8h
    mls v<mul_459>.8h, v<sqrdmulh_460>.8h, v28.8h
    sshr v<sign_461>.8h, v<mul_459>.8h, #15
    and v<and_462>.16b, v<sign_461>.16b, v28.16b
    add v<add_463>.8h, v<mul_459>.8h, v<and_462>.8h
    str q<add_463>, [x3, #352]
    mul v<mul_464>.8h, v<add_427>.8h, v30.8h
    sqrdmulh v<sqrdmulh_465>.8h, v<add_427>.8h, v31.8h
    mls v<mul_464>.8h, v<sqrdmulh_465>.8h, v28.8h
    sshr v<sign_466>.8h, v<mul_464>.8h, #15
    and v<and_467>.16b, v<sign_466>.16b, v28.16b
    add v<add_468>.8h, v<mul_464>.8h, v<and_467>.8h
    str q<add_468>, [x3, #368]
    mul v<mul_469>.8h, v<sub_386>.8h, v30.8h
    sqrdmulh v<sqrdmulh_470>.8h, v<sub_386>.8h, v31.8h
    mls v<mul_469>.8h, v<sqrdmulh_470>.8h, v28.8h
    sshr v<sign_471>.8h, v<mul_469>.8h, #15
    and v<and_472>.16b, v<sign_471>.16b, v28.16b
    add v<add_473>.8h, v<mul_469>.8h, v<and_472>.8h
    str q<add_473>, [x3, #384]
    mul v<mul_474>.8h, v<sub_392>.8h, v30.8h
    sqrdmulh v<sqrdmulh_475>.8h, v<sub_392>.8h, v31.8h
    mls v<mul_474>.8h, v<sqrdmulh_475>.8h, v28.8h
    sshr v<sign_476>.8h, v<mul_474>.8h, #15
    and v<and_477>.16b, v<sign_476>.16b, v28.16b
    add v<add_478>.8h, v<mul_474>.8h, v<and_477>.8h
    str q<add_478>, [x3, #400]
    mul v<mul_479>.8h, v<sub_398>.8h, v30.8h
    sqrdmulh v<sqrdmulh_480>.8h, v<sub_398>.8h, v31.8h
    mls v<mul_479>.8h, v<sqrdmulh_480>.8h, v28.8h
    sshr v<sign_481>.8h, v<mul_479>.8h, #15
    and v<and_482>.16b, v<sign_481>.16b, v28.16b
    add v<add_483>.8h, v<mul_479>.8h, v<and_482>.8h
    str q<add_483>, [x3, #416]
    mul v<mul_484>.8h, v<sub_404>.8h, v30.8h
    sqrdmulh v<sqrdmulh_485>.8h, v<sub_404>.8h, v31.8h
    mls v<mul_484>.8h, v<sqrdmulh_485>.8h, v28.8h
    sshr v<sign_486>.8h, v<mul_484>.8h, #15
    and v<and_487>.16b, v<sign_486>.16b, v28.16b
    add v<add_488>.8h, v<mul_484>.8h, v<and_487>.8h
    str q<add_488>, [x3, #432]
    mul v<mul_489>.8h, v<sub_410>.8h, v30.8h
    sqrdmulh v<sqrdmulh_490>.8h, v<sub_410>.8h, v31.8h
    mls v<mul_489>.8h, v<sqrdmulh_490>.8h, v28.8h
    sshr v<sign_491>.8h, v<mul_489>.8h, #15
    and v<and_492>.16b, v<sign_491>.16b, v28.16b
    add v<add_493>.8h, v<mul_489>.8h, v<and_492>.8h
    str q<add_493>, [x3, #448]
    mul v<mul_494>.8h, v<sub_416>.8h, v30.8h
    sqrdmulh v<sqrdmulh_495>.8h, v<sub_416>.8h, v31.8h
    mls v<mul_494>.8h, v<sqrdmulh_495>.8h, v28.8h
    sshr v<sign_496>.8h, v<mul_494>.8h, #15
    and v<and_497>.16b, v<sign_496>.16b, v28.16b
    add v<add_498>.8h, v<mul_494>.8h, v<and_497>.8h
    str q<add_498>, [x3, #464]
    mul v<mul_499>.8h, v<sub_422>.8h, v30.8h
    sqrdmulh v<sqrdmulh_500>.8h, v<sub_422>.8h, v31.8h
    mls v<mul_499>.8h, v<sqrdmulh_500>.8h, v28.8h
    sshr v<sign_501>.8h, v<mul_499>.8h, #15
    and v<and_502>.16b, v<sign_501>.16b, v28.16b
    add v<add_503>.8h, v<mul_499>.8h, v<and_502>.8h
    str q<add_503>, [x3, #480]
    mul v<mul_504>.8h, v<sub_428>.8h, v30.8h
    sqrdmulh v<sqrdmulh_505>.8h, v<sub_428>.8h, v31.8h
    mls v<mul_504>.8h, v<sqrdmulh_505>.8h, v28.8h
    sshr v<sign_506>.8h, v<mul_504>.8h, #15
    and v<and_507>.16b, v<sign_506>.16b, v28.16b
    add v<add_508>.8h, v<mul_504>.8h, v<and_507>.8h
    str q<add_508>, [x3, #496]
slothy_zone2_end:

    adr x4, .Lmul1024_ntt_p1_forward
    adr x5, .Lmul1024_ntt_p1_constants
    adr x6, .Lmul1024_ntt_p1_inverse
    ldr q28, [x5, #0]
    ldr q29, [x5, #16]
    ldr q30, [x5, #32]
    ldr q31, [x5, #48]

    // Forward transform of x1 modulo 7681.
slothy_zone3_begin:
    ldr q<radix16_input_1>, [x1, #0]
    ushr v<quotient_2>.8h, v<radix16_input_1>.8h, #13
    mls v<radix16_input_1>.8h, v<quotient_2>.8h, v28.8h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.8h, v<radix16_input_1>.8h, v<load_lo_3>.8h
    sqrdmulh v<sqrdmulh_6>.8h, v<radix16_input_1>.8h, v<load_hi_4>.8h
    mls v<mul_5>.8h, v<sqrdmulh_6>.8h, v28.8h
    ldr q<radix16_input_7>, [x1, #16]
    ushr v<quotient_8>.8h, v<radix16_input_7>.8h, #13
    mls v<radix16_input_7>.8h, v<quotient_8>.8h, v28.8h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #32]
    mul v<mul_11>.8h, v<radix16_input_7>.8h, v<load_lo_9>.8h
    sqrdmulh v<sqrdmulh_12>.8h, v<radix16_input_7>.8h, v<load_hi_10>.8h
    mls v<mul_11>.8h, v<sqrdmulh_12>.8h, v28.8h
    ldr q<radix16_input_13>, [x1, #32]
    ushr v<quotient_14>.8h, v<radix16_input_13>.8h, #13
    mls v<radix16_input_13>.8h, v<quotient_14>.8h, v28.8h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #64]
    mul v<mul_17>.8h, v<radix16_input_13>.8h, v<load_lo_15>.8h
    sqrdmulh v<sqrdmulh_18>.8h, v<radix16_input_13>.8h, v<load_hi_16>.8h
    mls v<mul_17>.8h, v<sqrdmulh_18>.8h, v28.8h
    ldr q<radix16_input_19>, [x1, #48]
    ushr v<quotient_20>.8h, v<radix16_input_19>.8h, #13
    mls v<radix16_input_19>.8h, v<quotient_20>.8h, v28.8h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #96]
    mul v<mul_23>.8h, v<radix16_input_19>.8h, v<load_lo_21>.8h
    sqrdmulh v<sqrdmulh_24>.8h, v<radix16_input_19>.8h, v<load_hi_22>.8h
    mls v<mul_23>.8h, v<sqrdmulh_24>.8h, v28.8h
    ldr q<radix16_input_25>, [x1, #64]
    ushr v<quotient_26>.8h, v<radix16_input_25>.8h, #13
    mls v<radix16_input_25>.8h, v<quotient_26>.8h, v28.8h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #128]
    mul v<mul_29>.8h, v<radix16_input_25>.8h, v<load_lo_27>.8h
    sqrdmulh v<sqrdmulh_30>.8h, v<radix16_input_25>.8h, v<load_hi_28>.8h
    mls v<mul_29>.8h, v<sqrdmulh_30>.8h, v28.8h
    ldr q<radix16_input_31>, [x1, #80]
    ushr v<quotient_32>.8h, v<radix16_input_31>.8h, #13
    mls v<radix16_input_31>.8h, v<quotient_32>.8h, v28.8h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #160]
    mul v<mul_35>.8h, v<radix16_input_31>.8h, v<load_lo_33>.8h
    sqrdmulh v<sqrdmulh_36>.8h, v<radix16_input_31>.8h, v<load_hi_34>.8h
    mls v<mul_35>.8h, v<sqrdmulh_36>.8h, v28.8h
    ldr q<radix16_input_37>, [x1, #96]
    ushr v<quotient_38>.8h, v<radix16_input_37>.8h, #13
    mls v<radix16_input_37>.8h, v<quotient_38>.8h, v28.8h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #192]
    mul v<mul_41>.8h, v<radix16_input_37>.8h, v<load_lo_39>.8h
    sqrdmulh v<sqrdmulh_42>.8h, v<radix16_input_37>.8h, v<load_hi_40>.8h
    mls v<mul_41>.8h, v<sqrdmulh_42>.8h, v28.8h
    ldr q<radix16_input_43>, [x1, #112]
    ushr v<quotient_44>.8h, v<radix16_input_43>.8h, #13
    mls v<radix16_input_43>.8h, v<quotient_44>.8h, v28.8h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #224]
    mul v<mul_47>.8h, v<radix16_input_43>.8h, v<load_lo_45>.8h
    sqrdmulh v<sqrdmulh_48>.8h, v<radix16_input_43>.8h, v<load_hi_46>.8h
    mls v<mul_47>.8h, v<sqrdmulh_48>.8h, v28.8h
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #256]
    add v<add_51>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    sub v<sub_52>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    mul v<mul_53>.8h, v<sub_52>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_54>.8h, v<sub_52>.8h, v<load_hi_50>.8h
    mls v<mul_53>.8h, v<sqrdmulh_54>.8h, v28.8h
    add v<add_55>.8h, v<mul_5>.8h, v<mul_29>.8h
    sub v<sub_56>.8h, v<mul_5>.8h, v<mul_29>.8h
    mul v<mul_57>.8h, v<sub_56>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_58>.8h, v<sub_56>.8h, v<load_hi_50>.8h
    mls v<mul_57>.8h, v<sqrdmulh_58>.8h, v28.8h
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #288]
    add v<add_61>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    sub v<sub_62>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    mul v<mul_63>.8h, v<sub_62>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_64>.8h, v<sub_62>.8h, v<load_hi_60>.8h
    mls v<mul_63>.8h, v<sqrdmulh_64>.8h, v28.8h
    add v<add_65>.8h, v<mul_11>.8h, v<mul_35>.8h
    sub v<sub_66>.8h, v<mul_11>.8h, v<mul_35>.8h
    mul v<mul_67>.8h, v<sub_66>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_68>.8h, v<sub_66>.8h, v<load_hi_60>.8h
    mls v<mul_67>.8h, v<sqrdmulh_68>.8h, v28.8h
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #320]
    add v<add_71>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    sub v<sub_72>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    mul v<mul_73>.8h, v<sub_72>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_74>.8h, v<sub_72>.8h, v<load_hi_70>.8h
    mls v<mul_73>.8h, v<sqrdmulh_74>.8h, v28.8h
    add v<add_75>.8h, v<mul_17>.8h, v<mul_41>.8h
    sub v<sub_76>.8h, v<mul_17>.8h, v<mul_41>.8h
    mul v<mul_77>.8h, v<sub_76>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_78>.8h, v<sub_76>.8h, v<load_hi_70>.8h
    mls v<mul_77>.8h, v<sqrdmulh_78>.8h, v28.8h
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #352]
    add v<add_81>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    sub v<sub_82>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    mul v<mul_83>.8h, v<sub_82>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_84>.8h, v<sub_82>.8h, v<load_hi_80>.8h
    mls v<mul_83>.8h, v<sqrdmulh_84>.8h, v28.8h
    add v<add_85>.8h, v<mul_23>.8h, v<mul_47>.8h
    sub v<sub_86>.8h, v<mul_23>.8h, v<mul_47>.8h
    mul v<mul_87>.8h, v<sub_86>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_88>.8h, v<sub_86>.8h, v<load_hi_80>.8h
    mls v<mul_87>.8h, v<sqrdmulh_88>.8h, v28.8h
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #384]
    srshr v<quotient_91>.8h, v<add_51>.8h, #13
    mls v<add_51>.8h, v<quotient_91>.8h, v28.8h
    add v<add_92>.8h, v<add_51>.8h, v<add_71>.8h
    sub v<sub_93>.8h, v<add_51>.8h, v<add_71>.8h
    mul v<mul_94>.8h, v<sub_93>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_95>.8h, v<sub_93>.8h, v<load_hi_90>.8h
    mls v<mul_94>.8h, v<sqrdmulh_95>.8h, v28.8h
    add v<add_96>.8h, v<mul_53>.8h, v<mul_73>.8h
    sub v<sub_97>.8h, v<mul_53>.8h, v<mul_73>.8h
    mul v<mul_98>.8h, v<sub_97>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_99>.8h, v<sub_97>.8h, v<load_hi_90>.8h
    mls v<mul_98>.8h, v<sqrdmulh_99>.8h, v28.8h
    add v<add_100>.8h, v<add_55>.8h, v<add_75>.8h
    sub v<sub_101>.8h, v<add_55>.8h, v<add_75>.8h
    mul v<mul_102>.8h, v<sub_101>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_103>.8h, v<sub_101>.8h, v<load_hi_90>.8h
    mls v<mul_102>.8h, v<sqrdmulh_103>.8h, v28.8h
    add v<add_104>.8h, v<mul_57>.8h, v<mul_77>.8h
    sub v<sub_105>.8h, v<mul_57>.8h, v<mul_77>.8h
    mul v<mul_106>.8h, v<sub_105>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_107>.8h, v<sub_105>.8h, v<load_hi_90>.8h
    mls v<mul_106>.8h, v<sqrdmulh_107>.8h, v28.8h
    ldp q<load_lo_108>, q<load_hi_109>, [x4, #416]
    srshr v<quotient_110>.8h, v<add_61>.8h, #13
    mls v<add_61>.8h, v<quotient_110>.8h, v28.8h
    add v<add_111>.8h, v<add_61>.8h, v<add_81>.8h
    sub v<sub_112>.8h, v<add_61>.8h, v<add_81>.8h
    mul v<mul_113>.8h, v<sub_112>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_114>.8h, v<sub_112>.8h, v<load_hi_109>.8h
    mls v<mul_113>.8h, v<sqrdmulh_114>.8h, v28.8h
    add v<add_115>.8h, v<mul_63>.8h, v<mul_83>.8h
    sub v<sub_116>.8h, v<mul_63>.8h, v<mul_83>.8h
    mul v<mul_117>.8h, v<sub_116>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_118>.8h, v<sub_116>.8h, v<load_hi_109>.8h
    mls v<mul_117>.8h, v<sqrdmulh_118>.8h, v28.8h
    add v<add_119>.8h, v<add_65>.8h, v<add_85>.8h
    sub v<sub_120>.8h, v<add_65>.8h, v<add_85>.8h
    mul v<mul_121>.8h, v<sub_120>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_122>.8h, v<sub_120>.8h, v<load_hi_109>.8h
    mls v<mul_121>.8h, v<sqrdmulh_122>.8h, v28.8h
    add v<add_123>.8h, v<mul_67>.8h, v<mul_87>.8h
    sub v<sub_124>.8h, v<mul_67>.8h, v<mul_87>.8h
    mul v<mul_125>.8h, v<sub_124>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_126>.8h, v<sub_124>.8h, v<load_hi_109>.8h
    mls v<mul_125>.8h, v<sqrdmulh_126>.8h, v28.8h
    ldp q<load_lo_127>, q<load_hi_128>, [x4, #448]
    srshr v<quotient_129>.8h, v<add_92>.8h, #13
    mls v<add_92>.8h, v<quotient_129>.8h, v28.8h
    srshr v<quotient_130>.8h, v<add_111>.8h, #13
    mls v<add_111>.8h, v<quotient_130>.8h, v28.8h
    add v<add_131>.8h, v<add_92>.8h, v<add_111>.8h
    sub v<sub_132>.8h, v<add_92>.8h, v<add_111>.8h
    mul v<mul_133>.8h, v<sub_132>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_134>.8h, v<sub_132>.8h, v<load_hi_128>.8h
    mls v<mul_133>.8h, v<sqrdmulh_134>.8h, v28.8h
    add v<add_135>.8h, v<mul_94>.8h, v<mul_113>.8h
    sub v<sub_136>.8h, v<mul_94>.8h, v<mul_113>.8h
    mul v<mul_137>.8h, v<sub_136>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_138>.8h, v<sub_136>.8h, v<load_hi_128>.8h
    mls v<mul_137>.8h, v<sqrdmulh_138>.8h, v28.8h
    add v<add_139>.8h, v<add_96>.8h, v<add_115>.8h
    sub v<sub_140>.8h, v<add_96>.8h, v<add_115>.8h
    mul v<mul_141>.8h, v<sub_140>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_142>.8h, v<sub_140>.8h, v<load_hi_128>.8h
    mls v<mul_141>.8h, v<sqrdmulh_142>.8h, v28.8h
    add v<add_143>.8h, v<mul_98>.8h, v<mul_117>.8h
    sub v<sub_144>.8h, v<mul_98>.8h, v<mul_117>.8h
    mul v<mul_145>.8h, v<sub_144>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_146>.8h, v<sub_144>.8h, v<load_hi_128>.8h
    mls v<mul_145>.8h, v<sqrdmulh_146>.8h, v28.8h
    srshr v<quotient_147>.8h, v<add_100>.8h, #13
    mls v<add_100>.8h, v<quotient_147>.8h, v28.8h
    add v<add_148>.8h, v<add_100>.8h, v<add_119>.8h
    sub v<sub_149>.8h, v<add_100>.8h, v<add_119>.8h
    mul v<mul_150>.8h, v<sub_149>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_151>.8h, v<sub_149>.8h, v<load_hi_128>.8h
    mls v<mul_150>.8h, v<sqrdmulh_151>.8h, v28.8h
    add v<add_152>.8h, v<mul_102>.8h, v<mul_121>.8h
    sub v<sub_153>.8h, v<mul_102>.8h, v<mul_121>.8h
    mul v<mul_154>.8h, v<sub_153>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_155>.8h, v<sub_153>.8h, v<load_hi_128>.8h
    mls v<mul_154>.8h, v<sqrdmulh_155>.8h, v28.8h
    add v<add_156>.8h, v<add_104>.8h, v<add_123>.8h
    sub v<sub_157>.8h, v<add_104>.8h, v<add_123>.8h
    mul v<mul_158>.8h, v<sub_157>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_159>.8h, v<sub_157>.8h, v<load_hi_128>.8h
    mls v<mul_158>.8h, v<sqrdmulh_159>.8h, v28.8h
    add v<add_160>.8h, v<mul_106>.8h, v<mul_125>.8h
    sub v<sub_161>.8h, v<mul_106>.8h, v<mul_125>.8h
    mul v<mul_162>.8h, v<sub_161>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_163>.8h, v<sub_161>.8h, v<load_hi_128>.8h
    mls v<mul_162>.8h, v<sqrdmulh_163>.8h, v28.8h
    zip1 v<zip1_164>.2d, v<add_131>.2d, v<mul_133>.2d
    zip2 v<zip2_165>.2d, v<add_131>.2d, v<mul_133>.2d
    ldp q<load_lo_166>, q<load_hi_167>, [x4, #480]
    add v<add_168>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    sub v<sub_169>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    mul v<mul_170>.8h, v<sub_169>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_171>.8h, v<sub_169>.8h, v<load_hi_167>.8h
    mls v<mul_170>.8h, v<sqrdmulh_171>.8h, v28.8h
    uzp1 v<uzp1_172>.4s, v<add_168>.4s, v<mul_170>.4s
    uzp2 v<uzp2_173>.4s, v<add_168>.4s, v<mul_170>.4s
    ldp q<load_lo_174>, q<load_hi_175>, [x4, #512]
    srshr v<quotient_176>.8h, v<uzp1_172>.8h, #13
    mls v<uzp1_172>.8h, v<quotient_176>.8h, v28.8h
    add v<add_177>.8h, v<uzp1_172>.8h, v<uzp2_173>.8h
    sub v<sub_178>.8h, v<uzp1_172>.8h, v<uzp2_173>.8h
    mul v<mul_179>.8h, v<sub_178>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_180>.8h, v<sub_178>.8h, v<load_hi_175>.8h
    mls v<mul_179>.8h, v<sqrdmulh_180>.8h, v28.8h
    uzp1 v<uzp1_181>.8h, v<add_177>.8h, v<mul_179>.8h
    uzp2 v<uzp2_182>.8h, v<add_177>.8h, v<mul_179>.8h
    srshr v<quotient_183>.8h, v<uzp1_181>.8h, #13
    mls v<uzp1_181>.8h, v<quotient_183>.8h, v28.8h
    srshr v<quotient_184>.8h, v<uzp2_182>.8h, #13
    mls v<uzp2_182>.8h, v<quotient_184>.8h, v28.8h
    add v<add_185>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    sub v<sub_186>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    stp q<add_185>, q<sub_186>, [x3, #0]
    zip1 v<zip1_187>.2d, v<add_135>.2d, v<mul_137>.2d
    zip2 v<zip2_188>.2d, v<add_135>.2d, v<mul_137>.2d
    add v<add_189>.8h, v<zip1_187>.8h, v<zip2_188>.8h
    sub v<sub_190>.8h, v<zip1_187>.8h, v<zip2_188>.8h
    mul v<mul_191>.8h, v<sub_190>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_192>.8h, v<sub_190>.8h, v<load_hi_167>.8h
    mls v<mul_191>.8h, v<sqrdmulh_192>.8h, v28.8h
    uzp1 v<uzp1_193>.4s, v<add_189>.4s, v<mul_191>.4s
    uzp2 v<uzp2_194>.4s, v<add_189>.4s, v<mul_191>.4s
    srshr v<quotient_195>.8h, v<uzp1_193>.8h, #13
    mls v<uzp1_193>.8h, v<quotient_195>.8h, v28.8h
    srshr v<quotient_196>.8h, v<uzp2_194>.8h, #13
    mls v<uzp2_194>.8h, v<quotient_196>.8h, v28.8h
    add v<add_197>.8h, v<uzp1_193>.8h, v<uzp2_194>.8h
    sub v<sub_198>.8h, v<uzp1_193>.8h, v<uzp2_194>.8h
    mul v<mul_199>.8h, v<sub_198>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_200>.8h, v<sub_198>.8h, v<load_hi_175>.8h
    mls v<mul_199>.8h, v<sqrdmulh_200>.8h, v28.8h
    uzp1 v<uzp1_201>.8h, v<add_197>.8h, v<mul_199>.8h
    uzp2 v<uzp2_202>.8h, v<add_197>.8h, v<mul_199>.8h
    add v<add_203>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    sub v<sub_204>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    stp q<add_203>, q<sub_204>, [x3, #32]
    zip1 v<zip1_205>.2d, v<add_139>.2d, v<mul_141>.2d
    zip2 v<zip2_206>.2d, v<add_139>.2d, v<mul_141>.2d
    srshr v<quotient_207>.8h, v<zip1_205>.8h, #13
    mls v<zip1_205>.8h, v<quotient_207>.8h, v28.8h
    add v<add_208>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    sub v<sub_209>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    mul v<mul_210>.8h, v<sub_209>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_211>.8h, v<sub_209>.8h, v<load_hi_167>.8h
    mls v<mul_210>.8h, v<sqrdmulh_211>.8h, v28.8h
    uzp1 v<uzp1_212>.4s, v<add_208>.4s, v<mul_210>.4s
    uzp2 v<uzp2_213>.4s, v<add_208>.4s, v<mul_210>.4s
    srshr v<quotient_214>.8h, v<uzp1_212>.8h, #13
    mls v<uzp1_212>.8h, v<quotient_214>.8h, v28.8h
    srshr v<quotient_215>.8h, v<uzp2_213>.8h, #13
    mls v<uzp2_213>.8h, v<quotient_215>.8h, v28.8h
    add v<add_216>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    sub v<sub_217>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    mul v<mul_218>.8h, v<sub_217>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_219>.8h, v<sub_217>.8h, v<load_hi_175>.8h
    mls v<mul_218>.8h, v<sqrdmulh_219>.8h, v28.8h
    uzp1 v<uzp1_220>.8h, v<add_216>.8h, v<mul_218>.8h
    uzp2 v<uzp2_221>.8h, v<add_216>.8h, v<mul_218>.8h
    add v<add_222>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    sub v<sub_223>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    stp q<add_222>, q<sub_223>, [x3, #64]
    zip1 v<zip1_224>.2d, v<add_143>.2d, v<mul_145>.2d
    zip2 v<zip2_225>.2d, v<add_143>.2d, v<mul_145>.2d
    add v<add_226>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    sub v<sub_227>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    mul v<mul_228>.8h, v<sub_227>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_229>.8h, v<sub_227>.8h, v<load_hi_167>.8h
    mls v<mul_228>.8h, v<sqrdmulh_229>.8h, v28.8h
    uzp1 v<uzp1_230>.4s, v<add_226>.4s, v<mul_228>.4s
    uzp2 v<uzp2_231>.4s, v<add_226>.4s, v<mul_228>.4s
    srshr v<quotient_232>.8h, v<uzp1_230>.8h, #13
    mls v<uzp1_230>.8h, v<quotient_232>.8h, v28.8h
    add v<add_233>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    sub v<sub_234>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    mul v<mul_235>.8h, v<sub_234>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_236>.8h, v<sub_234>.8h, v<load_hi_175>.8h
    mls v<mul_235>.8h, v<sqrdmulh_236>.8h, v28.8h
    uzp1 v<uzp1_237>.8h, v<add_233>.8h, v<mul_235>.8h
    uzp2 v<uzp2_238>.8h, v<add_233>.8h, v<mul_235>.8h
    srshr v<quotient_239>.8h, v<uzp1_237>.8h, #13
    mls v<uzp1_237>.8h, v<quotient_239>.8h, v28.8h
    add v<add_240>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    sub v<sub_241>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    stp q<add_240>, q<sub_241>, [x3, #96]
    zip1 v<zip1_242>.2d, v<add_148>.2d, v<mul_150>.2d
    zip2 v<zip2_243>.2d, v<add_148>.2d, v<mul_150>.2d
    srshr v<quotient_244>.8h, v<zip1_242>.8h, #13
    mls v<zip1_242>.8h, v<quotient_244>.8h, v28.8h
    add v<add_245>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    sub v<sub_246>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    mul v<mul_247>.8h, v<sub_246>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_248>.8h, v<sub_246>.8h, v<load_hi_167>.8h
    mls v<mul_247>.8h, v<sqrdmulh_248>.8h, v28.8h
    uzp1 v<uzp1_249>.4s, v<add_245>.4s, v<mul_247>.4s
    uzp2 v<uzp2_250>.4s, v<add_245>.4s, v<mul_247>.4s
    srshr v<quotient_251>.8h, v<uzp1_249>.8h, #13
    mls v<uzp1_249>.8h, v<quotient_251>.8h, v28.8h
    srshr v<quotient_252>.8h, v<uzp2_250>.8h, #13
    mls v<uzp2_250>.8h, v<quotient_252>.8h, v28.8h
    add v<add_253>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    sub v<sub_254>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    mul v<mul_255>.8h, v<sub_254>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_256>.8h, v<sub_254>.8h, v<load_hi_175>.8h
    mls v<mul_255>.8h, v<sqrdmulh_256>.8h, v28.8h
    uzp1 v<uzp1_257>.8h, v<add_253>.8h, v<mul_255>.8h
    uzp2 v<uzp2_258>.8h, v<add_253>.8h, v<mul_255>.8h
    add v<add_259>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    sub v<sub_260>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    stp q<add_259>, q<sub_260>, [x3, #128]
    zip1 v<zip1_261>.2d, v<add_152>.2d, v<mul_154>.2d
    zip2 v<zip2_262>.2d, v<add_152>.2d, v<mul_154>.2d
    add v<add_263>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    sub v<sub_264>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    mul v<mul_265>.8h, v<sub_264>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_266>.8h, v<sub_264>.8h, v<load_hi_167>.8h
    mls v<mul_265>.8h, v<sqrdmulh_266>.8h, v28.8h
    uzp1 v<uzp1_267>.4s, v<add_263>.4s, v<mul_265>.4s
    uzp2 v<uzp2_268>.4s, v<add_263>.4s, v<mul_265>.4s
    srshr v<quotient_269>.8h, v<uzp1_267>.8h, #13
    mls v<uzp1_267>.8h, v<quotient_269>.8h, v28.8h
    add v<add_270>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    sub v<sub_271>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    mul v<mul_272>.8h, v<sub_271>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_273>.8h, v<sub_271>.8h, v<load_hi_175>.8h
    mls v<mul_272>.8h, v<sqrdmulh_273>.8h, v28.8h
    uzp1 v<uzp1_274>.8h, v<add_270>.8h, v<mul_272>.8h
    uzp2 v<uzp2_275>.8h, v<add_270>.8h, v<mul_272>.8h
    srshr v<quotient_276>.8h, v<uzp1_274>.8h, #13
    mls v<uzp1_274>.8h, v<quotient_276>.8h, v28.8h
    srshr v<quotient_277>.8h, v<uzp2_275>.8h, #13
    mls v<uzp2_275>.8h, v<quotient_277>.8h, v28.8h
    add v<add_278>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    sub v<sub_279>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    stp q<add_278>, q<sub_279>, [x3, #160]
    zip1 v<zip1_280>.2d, v<add_156>.2d, v<mul_158>.2d
    zip2 v<zip2_281>.2d, v<add_156>.2d, v<mul_158>.2d
    srshr v<quotient_282>.8h, v<zip1_280>.8h, #13
    mls v<zip1_280>.8h, v<quotient_282>.8h, v28.8h
    add v<add_283>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    sub v<sub_284>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    mul v<mul_285>.8h, v<sub_284>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_286>.8h, v<sub_284>.8h, v<load_hi_167>.8h
    mls v<mul_285>.8h, v<sqrdmulh_286>.8h, v28.8h
    uzp1 v<uzp1_287>.4s, v<add_283>.4s, v<mul_285>.4s
    uzp2 v<uzp2_288>.4s, v<add_283>.4s, v<mul_285>.4s
    srshr v<quotient_289>.8h, v<uzp1_287>.8h, #13
    mls v<uzp1_287>.8h, v<quotient_289>.8h, v28.8h
    add v<add_290>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    sub v<sub_291>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    mul v<mul_292>.8h, v<sub_291>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_293>.8h, v<sub_291>.8h, v<load_hi_175>.8h
    mls v<mul_292>.8h, v<sqrdmulh_293>.8h, v28.8h
    uzp1 v<uzp1_294>.8h, v<add_290>.8h, v<mul_292>.8h
    uzp2 v<uzp2_295>.8h, v<add_290>.8h, v<mul_292>.8h
    srshr v<quotient_296>.8h, v<uzp1_294>.8h, #13
    mls v<uzp1_294>.8h, v<quotient_296>.8h, v28.8h
    srshr v<quotient_297>.8h, v<uzp2_295>.8h, #13
    mls v<uzp2_295>.8h, v<quotient_297>.8h, v28.8h
    add v<add_298>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    sub v<sub_299>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    stp q<add_298>, q<sub_299>, [x3, #192]
    zip1 v<zip1_300>.2d, v<add_160>.2d, v<mul_162>.2d
    zip2 v<zip2_301>.2d, v<add_160>.2d, v<mul_162>.2d
    add v<add_302>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    sub v<sub_303>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    mul v<mul_304>.8h, v<sub_303>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_305>.8h, v<sub_303>.8h, v<load_hi_167>.8h
    mls v<mul_304>.8h, v<sqrdmulh_305>.8h, v28.8h
    uzp1 v<uzp1_306>.4s, v<add_302>.4s, v<mul_304>.4s
    uzp2 v<uzp2_307>.4s, v<add_302>.4s, v<mul_304>.4s
    srshr v<quotient_308>.8h, v<uzp1_306>.8h, #13
    mls v<uzp1_306>.8h, v<quotient_308>.8h, v28.8h
    add v<add_309>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    sub v<sub_310>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    mul v<mul_311>.8h, v<sub_310>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_312>.8h, v<sub_310>.8h, v<load_hi_175>.8h
    mls v<mul_311>.8h, v<sqrdmulh_312>.8h, v28.8h
    uzp1 v<uzp1_313>.8h, v<add_309>.8h, v<mul_311>.8h
    uzp2 v<uzp2_314>.8h, v<add_309>.8h, v<mul_311>.8h
    srshr v<quotient_315>.8h, v<uzp1_313>.8h, #13
    mls v<uzp1_313>.8h, v<quotient_315>.8h, v28.8h
    add v<add_316>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    sub v<sub_317>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    stp q<add_316>, q<sub_317>, [x3, #224]
slothy_zone3_end:

    // Forward transform of x2 modulo 7681.
slothy_zone4_begin:
    ldr q<radix16_input_1>, [x2, #0]
    ushr v<quotient_2>.8h, v<radix16_input_1>.8h, #13
    mls v<radix16_input_1>.8h, v<quotient_2>.8h, v28.8h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.8h, v<radix16_input_1>.8h, v<load_lo_3>.8h
    sqrdmulh v<sqrdmulh_6>.8h, v<radix16_input_1>.8h, v<load_hi_4>.8h
    mls v<mul_5>.8h, v<sqrdmulh_6>.8h, v28.8h
    ldr q<radix16_input_7>, [x2, #16]
    ushr v<quotient_8>.8h, v<radix16_input_7>.8h, #13
    mls v<radix16_input_7>.8h, v<quotient_8>.8h, v28.8h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #32]
    mul v<mul_11>.8h, v<radix16_input_7>.8h, v<load_lo_9>.8h
    sqrdmulh v<sqrdmulh_12>.8h, v<radix16_input_7>.8h, v<load_hi_10>.8h
    mls v<mul_11>.8h, v<sqrdmulh_12>.8h, v28.8h
    ldr q<radix16_input_13>, [x2, #32]
    ushr v<quotient_14>.8h, v<radix16_input_13>.8h, #13
    mls v<radix16_input_13>.8h, v<quotient_14>.8h, v28.8h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #64]
    mul v<mul_17>.8h, v<radix16_input_13>.8h, v<load_lo_15>.8h
    sqrdmulh v<sqrdmulh_18>.8h, v<radix16_input_13>.8h, v<load_hi_16>.8h
    mls v<mul_17>.8h, v<sqrdmulh_18>.8h, v28.8h
    ldr q<radix16_input_19>, [x2, #48]
    ushr v<quotient_20>.8h, v<radix16_input_19>.8h, #13
    mls v<radix16_input_19>.8h, v<quotient_20>.8h, v28.8h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #96]
    mul v<mul_23>.8h, v<radix16_input_19>.8h, v<load_lo_21>.8h
    sqrdmulh v<sqrdmulh_24>.8h, v<radix16_input_19>.8h, v<load_hi_22>.8h
    mls v<mul_23>.8h, v<sqrdmulh_24>.8h, v28.8h
    ldr q<radix16_input_25>, [x2, #64]
    ushr v<quotient_26>.8h, v<radix16_input_25>.8h, #13
    mls v<radix16_input_25>.8h, v<quotient_26>.8h, v28.8h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #128]
    mul v<mul_29>.8h, v<radix16_input_25>.8h, v<load_lo_27>.8h
    sqrdmulh v<sqrdmulh_30>.8h, v<radix16_input_25>.8h, v<load_hi_28>.8h
    mls v<mul_29>.8h, v<sqrdmulh_30>.8h, v28.8h
    ldr q<radix16_input_31>, [x2, #80]
    ushr v<quotient_32>.8h, v<radix16_input_31>.8h, #13
    mls v<radix16_input_31>.8h, v<quotient_32>.8h, v28.8h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #160]
    mul v<mul_35>.8h, v<radix16_input_31>.8h, v<load_lo_33>.8h
    sqrdmulh v<sqrdmulh_36>.8h, v<radix16_input_31>.8h, v<load_hi_34>.8h
    mls v<mul_35>.8h, v<sqrdmulh_36>.8h, v28.8h
    ldr q<radix16_input_37>, [x2, #96]
    ushr v<quotient_38>.8h, v<radix16_input_37>.8h, #13
    mls v<radix16_input_37>.8h, v<quotient_38>.8h, v28.8h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #192]
    mul v<mul_41>.8h, v<radix16_input_37>.8h, v<load_lo_39>.8h
    sqrdmulh v<sqrdmulh_42>.8h, v<radix16_input_37>.8h, v<load_hi_40>.8h
    mls v<mul_41>.8h, v<sqrdmulh_42>.8h, v28.8h
    ldr q<radix16_input_43>, [x2, #112]
    ushr v<quotient_44>.8h, v<radix16_input_43>.8h, #13
    mls v<radix16_input_43>.8h, v<quotient_44>.8h, v28.8h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #224]
    mul v<mul_47>.8h, v<radix16_input_43>.8h, v<load_lo_45>.8h
    sqrdmulh v<sqrdmulh_48>.8h, v<radix16_input_43>.8h, v<load_hi_46>.8h
    mls v<mul_47>.8h, v<sqrdmulh_48>.8h, v28.8h
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #256]
    add v<add_51>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    sub v<sub_52>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    mul v<mul_53>.8h, v<sub_52>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_54>.8h, v<sub_52>.8h, v<load_hi_50>.8h
    mls v<mul_53>.8h, v<sqrdmulh_54>.8h, v28.8h
    add v<add_55>.8h, v<mul_5>.8h, v<mul_29>.8h
    sub v<sub_56>.8h, v<mul_5>.8h, v<mul_29>.8h
    mul v<mul_57>.8h, v<sub_56>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_58>.8h, v<sub_56>.8h, v<load_hi_50>.8h
    mls v<mul_57>.8h, v<sqrdmulh_58>.8h, v28.8h
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #288]
    add v<add_61>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    sub v<sub_62>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    mul v<mul_63>.8h, v<sub_62>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_64>.8h, v<sub_62>.8h, v<load_hi_60>.8h
    mls v<mul_63>.8h, v<sqrdmulh_64>.8h, v28.8h
    add v<add_65>.8h, v<mul_11>.8h, v<mul_35>.8h
    sub v<sub_66>.8h, v<mul_11>.8h, v<mul_35>.8h
    mul v<mul_67>.8h, v<sub_66>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_68>.8h, v<sub_66>.8h, v<load_hi_60>.8h
    mls v<mul_67>.8h, v<sqrdmulh_68>.8h, v28.8h
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #320]
    add v<add_71>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    sub v<sub_72>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    mul v<mul_73>.8h, v<sub_72>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_74>.8h, v<sub_72>.8h, v<load_hi_70>.8h
    mls v<mul_73>.8h, v<sqrdmulh_74>.8h, v28.8h
    add v<add_75>.8h, v<mul_17>.8h, v<mul_41>.8h
    sub v<sub_76>.8h, v<mul_17>.8h, v<mul_41>.8h
    mul v<mul_77>.8h, v<sub_76>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_78>.8h, v<sub_76>.8h, v<load_hi_70>.8h
    mls v<mul_77>.8h, v<sqrdmulh_78>.8h, v28.8h
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #352]
    add v<add_81>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    sub v<sub_82>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    mul v<mul_83>.8h, v<sub_82>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_84>.8h, v<sub_82>.8h, v<load_hi_80>.8h
    mls v<mul_83>.8h, v<sqrdmulh_84>.8h, v28.8h
    add v<add_85>.8h, v<mul_23>.8h, v<mul_47>.8h
    sub v<sub_86>.8h, v<mul_23>.8h, v<mul_47>.8h
    mul v<mul_87>.8h, v<sub_86>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_88>.8h, v<sub_86>.8h, v<load_hi_80>.8h
    mls v<mul_87>.8h, v<sqrdmulh_88>.8h, v28.8h
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #384]
    srshr v<quotient_91>.8h, v<add_51>.8h, #13
    mls v<add_51>.8h, v<quotient_91>.8h, v28.8h
    add v<add_92>.8h, v<add_51>.8h, v<add_71>.8h
    sub v<sub_93>.8h, v<add_51>.8h, v<add_71>.8h
    mul v<mul_94>.8h, v<sub_93>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_95>.8h, v<sub_93>.8h, v<load_hi_90>.8h
    mls v<mul_94>.8h, v<sqrdmulh_95>.8h, v28.8h
    add v<add_96>.8h, v<mul_53>.8h, v<mul_73>.8h
    sub v<sub_97>.8h, v<mul_53>.8h, v<mul_73>.8h
    mul v<mul_98>.8h, v<sub_97>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_99>.8h, v<sub_97>.8h, v<load_hi_90>.8h
    mls v<mul_98>.8h, v<sqrdmulh_99>.8h, v28.8h
    add v<add_100>.8h, v<add_55>.8h, v<add_75>.8h
    sub v<sub_101>.8h, v<add_55>.8h, v<add_75>.8h
    mul v<mul_102>.8h, v<sub_101>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_103>.8h, v<sub_101>.8h, v<load_hi_90>.8h
    mls v<mul_102>.8h, v<sqrdmulh_103>.8h, v28.8h
    add v<add_104>.8h, v<mul_57>.8h, v<mul_77>.8h
    sub v<sub_105>.8h, v<mul_57>.8h, v<mul_77>.8h
    mul v<mul_106>.8h, v<sub_105>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_107>.8h, v<sub_105>.8h, v<load_hi_90>.8h
    mls v<mul_106>.8h, v<sqrdmulh_107>.8h, v28.8h
    ldp q<load_lo_108>, q<load_hi_109>, [x4, #416]
    srshr v<quotient_110>.8h, v<add_61>.8h, #13
    mls v<add_61>.8h, v<quotient_110>.8h, v28.8h
    add v<add_111>.8h, v<add_61>.8h, v<add_81>.8h
    sub v<sub_112>.8h, v<add_61>.8h, v<add_81>.8h
    mul v<mul_113>.8h, v<sub_112>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_114>.8h, v<sub_112>.8h, v<load_hi_109>.8h
    mls v<mul_113>.8h, v<sqrdmulh_114>.8h, v28.8h
    add v<add_115>.8h, v<mul_63>.8h, v<mul_83>.8h
    sub v<sub_116>.8h, v<mul_63>.8h, v<mul_83>.8h
    mul v<mul_117>.8h, v<sub_116>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_118>.8h, v<sub_116>.8h, v<load_hi_109>.8h
    mls v<mul_117>.8h, v<sqrdmulh_118>.8h, v28.8h
    add v<add_119>.8h, v<add_65>.8h, v<add_85>.8h
    sub v<sub_120>.8h, v<add_65>.8h, v<add_85>.8h
    mul v<mul_121>.8h, v<sub_120>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_122>.8h, v<sub_120>.8h, v<load_hi_109>.8h
    mls v<mul_121>.8h, v<sqrdmulh_122>.8h, v28.8h
    add v<add_123>.8h, v<mul_67>.8h, v<mul_87>.8h
    sub v<sub_124>.8h, v<mul_67>.8h, v<mul_87>.8h
    mul v<mul_125>.8h, v<sub_124>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_126>.8h, v<sub_124>.8h, v<load_hi_109>.8h
    mls v<mul_125>.8h, v<sqrdmulh_126>.8h, v28.8h
    ldp q<load_lo_127>, q<load_hi_128>, [x4, #448]
    srshr v<quotient_129>.8h, v<add_92>.8h, #13
    mls v<add_92>.8h, v<quotient_129>.8h, v28.8h
    srshr v<quotient_130>.8h, v<add_111>.8h, #13
    mls v<add_111>.8h, v<quotient_130>.8h, v28.8h
    add v<add_131>.8h, v<add_92>.8h, v<add_111>.8h
    sub v<sub_132>.8h, v<add_92>.8h, v<add_111>.8h
    mul v<mul_133>.8h, v<sub_132>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_134>.8h, v<sub_132>.8h, v<load_hi_128>.8h
    mls v<mul_133>.8h, v<sqrdmulh_134>.8h, v28.8h
    add v<add_135>.8h, v<mul_94>.8h, v<mul_113>.8h
    sub v<sub_136>.8h, v<mul_94>.8h, v<mul_113>.8h
    mul v<mul_137>.8h, v<sub_136>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_138>.8h, v<sub_136>.8h, v<load_hi_128>.8h
    mls v<mul_137>.8h, v<sqrdmulh_138>.8h, v28.8h
    add v<add_139>.8h, v<add_96>.8h, v<add_115>.8h
    sub v<sub_140>.8h, v<add_96>.8h, v<add_115>.8h
    mul v<mul_141>.8h, v<sub_140>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_142>.8h, v<sub_140>.8h, v<load_hi_128>.8h
    mls v<mul_141>.8h, v<sqrdmulh_142>.8h, v28.8h
    add v<add_143>.8h, v<mul_98>.8h, v<mul_117>.8h
    sub v<sub_144>.8h, v<mul_98>.8h, v<mul_117>.8h
    mul v<mul_145>.8h, v<sub_144>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_146>.8h, v<sub_144>.8h, v<load_hi_128>.8h
    mls v<mul_145>.8h, v<sqrdmulh_146>.8h, v28.8h
    srshr v<quotient_147>.8h, v<add_100>.8h, #13
    mls v<add_100>.8h, v<quotient_147>.8h, v28.8h
    add v<add_148>.8h, v<add_100>.8h, v<add_119>.8h
    sub v<sub_149>.8h, v<add_100>.8h, v<add_119>.8h
    mul v<mul_150>.8h, v<sub_149>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_151>.8h, v<sub_149>.8h, v<load_hi_128>.8h
    mls v<mul_150>.8h, v<sqrdmulh_151>.8h, v28.8h
    add v<add_152>.8h, v<mul_102>.8h, v<mul_121>.8h
    sub v<sub_153>.8h, v<mul_102>.8h, v<mul_121>.8h
    mul v<mul_154>.8h, v<sub_153>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_155>.8h, v<sub_153>.8h, v<load_hi_128>.8h
    mls v<mul_154>.8h, v<sqrdmulh_155>.8h, v28.8h
    add v<add_156>.8h, v<add_104>.8h, v<add_123>.8h
    sub v<sub_157>.8h, v<add_104>.8h, v<add_123>.8h
    mul v<mul_158>.8h, v<sub_157>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_159>.8h, v<sub_157>.8h, v<load_hi_128>.8h
    mls v<mul_158>.8h, v<sqrdmulh_159>.8h, v28.8h
    add v<add_160>.8h, v<mul_106>.8h, v<mul_125>.8h
    sub v<sub_161>.8h, v<mul_106>.8h, v<mul_125>.8h
    mul v<mul_162>.8h, v<sub_161>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_163>.8h, v<sub_161>.8h, v<load_hi_128>.8h
    mls v<mul_162>.8h, v<sqrdmulh_163>.8h, v28.8h
    zip1 v<zip1_164>.2d, v<add_131>.2d, v<mul_133>.2d
    zip2 v<zip2_165>.2d, v<add_131>.2d, v<mul_133>.2d
    ldp q<load_lo_166>, q<load_hi_167>, [x4, #480]
    add v<add_168>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    sub v<sub_169>.8h, v<zip1_164>.8h, v<zip2_165>.8h
    mul v<mul_170>.8h, v<sub_169>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_171>.8h, v<sub_169>.8h, v<load_hi_167>.8h
    mls v<mul_170>.8h, v<sqrdmulh_171>.8h, v28.8h
    uzp1 v<uzp1_172>.4s, v<add_168>.4s, v<mul_170>.4s
    uzp2 v<uzp2_173>.4s, v<add_168>.4s, v<mul_170>.4s
    ldp q<load_lo_174>, q<load_hi_175>, [x4, #512]
    srshr v<quotient_176>.8h, v<uzp1_172>.8h, #13
    mls v<uzp1_172>.8h, v<quotient_176>.8h, v28.8h
    add v<add_177>.8h, v<uzp1_172>.8h, v<uzp2_173>.8h
    sub v<sub_178>.8h, v<uzp1_172>.8h, v<uzp2_173>.8h
    mul v<mul_179>.8h, v<sub_178>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_180>.8h, v<sub_178>.8h, v<load_hi_175>.8h
    mls v<mul_179>.8h, v<sqrdmulh_180>.8h, v28.8h
    uzp1 v<uzp1_181>.8h, v<add_177>.8h, v<mul_179>.8h
    uzp2 v<uzp2_182>.8h, v<add_177>.8h, v<mul_179>.8h
    srshr v<quotient_183>.8h, v<uzp1_181>.8h, #13
    mls v<uzp1_181>.8h, v<quotient_183>.8h, v28.8h
    srshr v<quotient_184>.8h, v<uzp2_182>.8h, #13
    mls v<uzp2_182>.8h, v<quotient_184>.8h, v28.8h
    add v<add_185>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    sub v<sub_186>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    stp q<add_185>, q<sub_186>, [x8, #0]
    zip1 v<zip1_187>.2d, v<add_135>.2d, v<mul_137>.2d
    zip2 v<zip2_188>.2d, v<add_135>.2d, v<mul_137>.2d
    add v<add_189>.8h, v<zip1_187>.8h, v<zip2_188>.8h
    sub v<sub_190>.8h, v<zip1_187>.8h, v<zip2_188>.8h
    mul v<mul_191>.8h, v<sub_190>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_192>.8h, v<sub_190>.8h, v<load_hi_167>.8h
    mls v<mul_191>.8h, v<sqrdmulh_192>.8h, v28.8h
    uzp1 v<uzp1_193>.4s, v<add_189>.4s, v<mul_191>.4s
    uzp2 v<uzp2_194>.4s, v<add_189>.4s, v<mul_191>.4s
    srshr v<quotient_195>.8h, v<uzp1_193>.8h, #13
    mls v<uzp1_193>.8h, v<quotient_195>.8h, v28.8h
    srshr v<quotient_196>.8h, v<uzp2_194>.8h, #13
    mls v<uzp2_194>.8h, v<quotient_196>.8h, v28.8h
    add v<add_197>.8h, v<uzp1_193>.8h, v<uzp2_194>.8h
    sub v<sub_198>.8h, v<uzp1_193>.8h, v<uzp2_194>.8h
    mul v<mul_199>.8h, v<sub_198>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_200>.8h, v<sub_198>.8h, v<load_hi_175>.8h
    mls v<mul_199>.8h, v<sqrdmulh_200>.8h, v28.8h
    uzp1 v<uzp1_201>.8h, v<add_197>.8h, v<mul_199>.8h
    uzp2 v<uzp2_202>.8h, v<add_197>.8h, v<mul_199>.8h
    add v<add_203>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    sub v<sub_204>.8h, v<uzp1_201>.8h, v<uzp2_202>.8h
    stp q<add_203>, q<sub_204>, [x8, #32]
    zip1 v<zip1_205>.2d, v<add_139>.2d, v<mul_141>.2d
    zip2 v<zip2_206>.2d, v<add_139>.2d, v<mul_141>.2d
    srshr v<quotient_207>.8h, v<zip1_205>.8h, #13
    mls v<zip1_205>.8h, v<quotient_207>.8h, v28.8h
    add v<add_208>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    sub v<sub_209>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    mul v<mul_210>.8h, v<sub_209>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_211>.8h, v<sub_209>.8h, v<load_hi_167>.8h
    mls v<mul_210>.8h, v<sqrdmulh_211>.8h, v28.8h
    uzp1 v<uzp1_212>.4s, v<add_208>.4s, v<mul_210>.4s
    uzp2 v<uzp2_213>.4s, v<add_208>.4s, v<mul_210>.4s
    srshr v<quotient_214>.8h, v<uzp1_212>.8h, #13
    mls v<uzp1_212>.8h, v<quotient_214>.8h, v28.8h
    srshr v<quotient_215>.8h, v<uzp2_213>.8h, #13
    mls v<uzp2_213>.8h, v<quotient_215>.8h, v28.8h
    add v<add_216>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    sub v<sub_217>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    mul v<mul_218>.8h, v<sub_217>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_219>.8h, v<sub_217>.8h, v<load_hi_175>.8h
    mls v<mul_218>.8h, v<sqrdmulh_219>.8h, v28.8h
    uzp1 v<uzp1_220>.8h, v<add_216>.8h, v<mul_218>.8h
    uzp2 v<uzp2_221>.8h, v<add_216>.8h, v<mul_218>.8h
    add v<add_222>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    sub v<sub_223>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    stp q<add_222>, q<sub_223>, [x8, #64]
    zip1 v<zip1_224>.2d, v<add_143>.2d, v<mul_145>.2d
    zip2 v<zip2_225>.2d, v<add_143>.2d, v<mul_145>.2d
    add v<add_226>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    sub v<sub_227>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    mul v<mul_228>.8h, v<sub_227>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_229>.8h, v<sub_227>.8h, v<load_hi_167>.8h
    mls v<mul_228>.8h, v<sqrdmulh_229>.8h, v28.8h
    uzp1 v<uzp1_230>.4s, v<add_226>.4s, v<mul_228>.4s
    uzp2 v<uzp2_231>.4s, v<add_226>.4s, v<mul_228>.4s
    srshr v<quotient_232>.8h, v<uzp1_230>.8h, #13
    mls v<uzp1_230>.8h, v<quotient_232>.8h, v28.8h
    add v<add_233>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    sub v<sub_234>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    mul v<mul_235>.8h, v<sub_234>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_236>.8h, v<sub_234>.8h, v<load_hi_175>.8h
    mls v<mul_235>.8h, v<sqrdmulh_236>.8h, v28.8h
    uzp1 v<uzp1_237>.8h, v<add_233>.8h, v<mul_235>.8h
    uzp2 v<uzp2_238>.8h, v<add_233>.8h, v<mul_235>.8h
    srshr v<quotient_239>.8h, v<uzp1_237>.8h, #13
    mls v<uzp1_237>.8h, v<quotient_239>.8h, v28.8h
    add v<add_240>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    sub v<sub_241>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    stp q<add_240>, q<sub_241>, [x8, #96]
    zip1 v<zip1_242>.2d, v<add_148>.2d, v<mul_150>.2d
    zip2 v<zip2_243>.2d, v<add_148>.2d, v<mul_150>.2d
    srshr v<quotient_244>.8h, v<zip1_242>.8h, #13
    mls v<zip1_242>.8h, v<quotient_244>.8h, v28.8h
    add v<add_245>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    sub v<sub_246>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    mul v<mul_247>.8h, v<sub_246>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_248>.8h, v<sub_246>.8h, v<load_hi_167>.8h
    mls v<mul_247>.8h, v<sqrdmulh_248>.8h, v28.8h
    uzp1 v<uzp1_249>.4s, v<add_245>.4s, v<mul_247>.4s
    uzp2 v<uzp2_250>.4s, v<add_245>.4s, v<mul_247>.4s
    srshr v<quotient_251>.8h, v<uzp1_249>.8h, #13
    mls v<uzp1_249>.8h, v<quotient_251>.8h, v28.8h
    srshr v<quotient_252>.8h, v<uzp2_250>.8h, #13
    mls v<uzp2_250>.8h, v<quotient_252>.8h, v28.8h
    add v<add_253>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    sub v<sub_254>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    mul v<mul_255>.8h, v<sub_254>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_256>.8h, v<sub_254>.8h, v<load_hi_175>.8h
    mls v<mul_255>.8h, v<sqrdmulh_256>.8h, v28.8h
    uzp1 v<uzp1_257>.8h, v<add_253>.8h, v<mul_255>.8h
    uzp2 v<uzp2_258>.8h, v<add_253>.8h, v<mul_255>.8h
    add v<add_259>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    sub v<sub_260>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    stp q<add_259>, q<sub_260>, [x8, #128]
    zip1 v<zip1_261>.2d, v<add_152>.2d, v<mul_154>.2d
    zip2 v<zip2_262>.2d, v<add_152>.2d, v<mul_154>.2d
    add v<add_263>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    sub v<sub_264>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    mul v<mul_265>.8h, v<sub_264>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_266>.8h, v<sub_264>.8h, v<load_hi_167>.8h
    mls v<mul_265>.8h, v<sqrdmulh_266>.8h, v28.8h
    uzp1 v<uzp1_267>.4s, v<add_263>.4s, v<mul_265>.4s
    uzp2 v<uzp2_268>.4s, v<add_263>.4s, v<mul_265>.4s
    srshr v<quotient_269>.8h, v<uzp1_267>.8h, #13
    mls v<uzp1_267>.8h, v<quotient_269>.8h, v28.8h
    add v<add_270>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    sub v<sub_271>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    mul v<mul_272>.8h, v<sub_271>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_273>.8h, v<sub_271>.8h, v<load_hi_175>.8h
    mls v<mul_272>.8h, v<sqrdmulh_273>.8h, v28.8h
    uzp1 v<uzp1_274>.8h, v<add_270>.8h, v<mul_272>.8h
    uzp2 v<uzp2_275>.8h, v<add_270>.8h, v<mul_272>.8h
    srshr v<quotient_276>.8h, v<uzp1_274>.8h, #13
    mls v<uzp1_274>.8h, v<quotient_276>.8h, v28.8h
    srshr v<quotient_277>.8h, v<uzp2_275>.8h, #13
    mls v<uzp2_275>.8h, v<quotient_277>.8h, v28.8h
    add v<add_278>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    sub v<sub_279>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    stp q<add_278>, q<sub_279>, [x8, #160]
    zip1 v<zip1_280>.2d, v<add_156>.2d, v<mul_158>.2d
    zip2 v<zip2_281>.2d, v<add_156>.2d, v<mul_158>.2d
    srshr v<quotient_282>.8h, v<zip1_280>.8h, #13
    mls v<zip1_280>.8h, v<quotient_282>.8h, v28.8h
    add v<add_283>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    sub v<sub_284>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    mul v<mul_285>.8h, v<sub_284>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_286>.8h, v<sub_284>.8h, v<load_hi_167>.8h
    mls v<mul_285>.8h, v<sqrdmulh_286>.8h, v28.8h
    uzp1 v<uzp1_287>.4s, v<add_283>.4s, v<mul_285>.4s
    uzp2 v<uzp2_288>.4s, v<add_283>.4s, v<mul_285>.4s
    srshr v<quotient_289>.8h, v<uzp1_287>.8h, #13
    mls v<uzp1_287>.8h, v<quotient_289>.8h, v28.8h
    add v<add_290>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    sub v<sub_291>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    mul v<mul_292>.8h, v<sub_291>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_293>.8h, v<sub_291>.8h, v<load_hi_175>.8h
    mls v<mul_292>.8h, v<sqrdmulh_293>.8h, v28.8h
    uzp1 v<uzp1_294>.8h, v<add_290>.8h, v<mul_292>.8h
    uzp2 v<uzp2_295>.8h, v<add_290>.8h, v<mul_292>.8h
    srshr v<quotient_296>.8h, v<uzp1_294>.8h, #13
    mls v<uzp1_294>.8h, v<quotient_296>.8h, v28.8h
    srshr v<quotient_297>.8h, v<uzp2_295>.8h, #13
    mls v<uzp2_295>.8h, v<quotient_297>.8h, v28.8h
    add v<add_298>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    sub v<sub_299>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    stp q<add_298>, q<sub_299>, [x8, #192]
    zip1 v<zip1_300>.2d, v<add_160>.2d, v<mul_162>.2d
    zip2 v<zip2_301>.2d, v<add_160>.2d, v<mul_162>.2d
    add v<add_302>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    sub v<sub_303>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    mul v<mul_304>.8h, v<sub_303>.8h, v<load_lo_166>.8h
    sqrdmulh v<sqrdmulh_305>.8h, v<sub_303>.8h, v<load_hi_167>.8h
    mls v<mul_304>.8h, v<sqrdmulh_305>.8h, v28.8h
    uzp1 v<uzp1_306>.4s, v<add_302>.4s, v<mul_304>.4s
    uzp2 v<uzp2_307>.4s, v<add_302>.4s, v<mul_304>.4s
    srshr v<quotient_308>.8h, v<uzp1_306>.8h, #13
    mls v<uzp1_306>.8h, v<quotient_308>.8h, v28.8h
    add v<add_309>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    sub v<sub_310>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    mul v<mul_311>.8h, v<sub_310>.8h, v<load_lo_174>.8h
    sqrdmulh v<sqrdmulh_312>.8h, v<sub_310>.8h, v<load_hi_175>.8h
    mls v<mul_311>.8h, v<sqrdmulh_312>.8h, v28.8h
    uzp1 v<uzp1_313>.8h, v<add_309>.8h, v<mul_311>.8h
    uzp2 v<uzp2_314>.8h, v<add_309>.8h, v<mul_311>.8h
    srshr v<quotient_315>.8h, v<uzp1_313>.8h, #13
    mls v<uzp1_313>.8h, v<quotient_315>.8h, v28.8h
    add v<add_316>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    sub v<sub_317>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    stp q<add_316>, q<sub_317>, [x8, #224]
slothy_zone4_end:

    // Pointwise products and inverse modulo 7681.
slothy_zone5_begin:
    ldr q<left_point_1>, [x3, #0]
    ldr q<right_point_2>, [x8, #0]
    sqdmulh v<sqdmulh_3>.8h, v<left_point_1>.8h, v<right_point_2>.8h
    mul v<mul_4>.8h, v<right_point_2>.8h, v29.8h
    mul v<mul_5>.8h, v<mul_4>.8h, v<left_point_1>.8h
    sqdmulh v<sqdmulh_6>.8h, v<mul_5>.8h, v28.8h
    sub v<sub_7>.8h, v<sqdmulh_3>.8h, v<sqdmulh_6>.8h
    sshr v<point_product_8>.8h, v<sub_7>.8h, #1
    ldr q<left_point_9>, [x3, #16]
    ldr q<right_point_10>, [x8, #16]
    sqdmulh v<sqdmulh_11>.8h, v<left_point_9>.8h, v<right_point_10>.8h
    mul v<mul_12>.8h, v<right_point_10>.8h, v29.8h
    mul v<mul_13>.8h, v<mul_12>.8h, v<left_point_9>.8h
    sqdmulh v<sqdmulh_14>.8h, v<mul_13>.8h, v28.8h
    sub v<sub_15>.8h, v<sqdmulh_11>.8h, v<sqdmulh_14>.8h
    sshr v<point_product_16>.8h, v<sub_15>.8h, #1
    ldr q<left_point_17>, [x3, #32]
    ldr q<right_point_18>, [x8, #32]
    srshr v<quotient_19>.8h, v<right_point_18>.8h, #13
    mls v<right_point_18>.8h, v<quotient_19>.8h, v28.8h
    sqdmulh v<sqdmulh_20>.8h, v<left_point_17>.8h, v<right_point_18>.8h
    mul v<mul_21>.8h, v<right_point_18>.8h, v29.8h
    mul v<mul_22>.8h, v<mul_21>.8h, v<left_point_17>.8h
    sqdmulh v<sqdmulh_23>.8h, v<mul_22>.8h, v28.8h
    sub v<sub_24>.8h, v<sqdmulh_20>.8h, v<sqdmulh_23>.8h
    sshr v<point_product_25>.8h, v<sub_24>.8h, #1
    ldr q<left_point_26>, [x3, #48]
    ldr q<right_point_27>, [x8, #48]
    srshr v<quotient_28>.8h, v<right_point_27>.8h, #13
    mls v<right_point_27>.8h, v<quotient_28>.8h, v28.8h
    sqdmulh v<sqdmulh_29>.8h, v<left_point_26>.8h, v<right_point_27>.8h
    mul v<mul_30>.8h, v<right_point_27>.8h, v29.8h
    mul v<mul_31>.8h, v<mul_30>.8h, v<left_point_26>.8h
    sqdmulh v<sqdmulh_32>.8h, v<mul_31>.8h, v28.8h
    sub v<sub_33>.8h, v<sqdmulh_29>.8h, v<sqdmulh_32>.8h
    sshr v<point_product_34>.8h, v<sub_33>.8h, #1
    ldr q<left_point_35>, [x3, #64]
    ldr q<right_point_36>, [x8, #64]
    srshr v<quotient_37>.8h, v<right_point_36>.8h, #13
    mls v<right_point_36>.8h, v<quotient_37>.8h, v28.8h
    sqdmulh v<sqdmulh_38>.8h, v<left_point_35>.8h, v<right_point_36>.8h
    mul v<mul_39>.8h, v<right_point_36>.8h, v29.8h
    mul v<mul_40>.8h, v<mul_39>.8h, v<left_point_35>.8h
    sqdmulh v<sqdmulh_41>.8h, v<mul_40>.8h, v28.8h
    sub v<sub_42>.8h, v<sqdmulh_38>.8h, v<sqdmulh_41>.8h
    sshr v<point_product_43>.8h, v<sub_42>.8h, #1
    ldr q<left_point_44>, [x3, #80]
    ldr q<right_point_45>, [x8, #80]
    srshr v<quotient_46>.8h, v<right_point_45>.8h, #13
    mls v<right_point_45>.8h, v<quotient_46>.8h, v28.8h
    sqdmulh v<sqdmulh_47>.8h, v<left_point_44>.8h, v<right_point_45>.8h
    mul v<mul_48>.8h, v<right_point_45>.8h, v29.8h
    mul v<mul_49>.8h, v<mul_48>.8h, v<left_point_44>.8h
    sqdmulh v<sqdmulh_50>.8h, v<mul_49>.8h, v28.8h
    sub v<sub_51>.8h, v<sqdmulh_47>.8h, v<sqdmulh_50>.8h
    sshr v<point_product_52>.8h, v<sub_51>.8h, #1
    ldr q<left_point_53>, [x3, #96]
    ldr q<right_point_54>, [x8, #96]
    srshr v<quotient_55>.8h, v<right_point_54>.8h, #13
    mls v<right_point_54>.8h, v<quotient_55>.8h, v28.8h
    sqdmulh v<sqdmulh_56>.8h, v<left_point_53>.8h, v<right_point_54>.8h
    mul v<mul_57>.8h, v<right_point_54>.8h, v29.8h
    mul v<mul_58>.8h, v<mul_57>.8h, v<left_point_53>.8h
    sqdmulh v<sqdmulh_59>.8h, v<mul_58>.8h, v28.8h
    sub v<sub_60>.8h, v<sqdmulh_56>.8h, v<sqdmulh_59>.8h
    sshr v<point_product_61>.8h, v<sub_60>.8h, #1
    ldr q<left_point_62>, [x3, #112]
    ldr q<right_point_63>, [x8, #112]
    srshr v<quotient_64>.8h, v<right_point_63>.8h, #13
    mls v<right_point_63>.8h, v<quotient_64>.8h, v28.8h
    sqdmulh v<sqdmulh_65>.8h, v<left_point_62>.8h, v<right_point_63>.8h
    mul v<mul_66>.8h, v<right_point_63>.8h, v29.8h
    mul v<mul_67>.8h, v<mul_66>.8h, v<left_point_62>.8h
    sqdmulh v<sqdmulh_68>.8h, v<mul_67>.8h, v28.8h
    sub v<sub_69>.8h, v<sqdmulh_65>.8h, v<sqdmulh_68>.8h
    sshr v<point_product_70>.8h, v<sub_69>.8h, #1
    ldr q<left_point_71>, [x3, #128]
    ldr q<right_point_72>, [x8, #128]
    srshr v<quotient_73>.8h, v<right_point_72>.8h, #13
    mls v<right_point_72>.8h, v<quotient_73>.8h, v28.8h
    sqdmulh v<sqdmulh_74>.8h, v<left_point_71>.8h, v<right_point_72>.8h
    mul v<mul_75>.8h, v<right_point_72>.8h, v29.8h
    mul v<mul_76>.8h, v<mul_75>.8h, v<left_point_71>.8h
    sqdmulh v<sqdmulh_77>.8h, v<mul_76>.8h, v28.8h
    sub v<sub_78>.8h, v<sqdmulh_74>.8h, v<sqdmulh_77>.8h
    sshr v<point_product_79>.8h, v<sub_78>.8h, #1
    ldr q<left_point_80>, [x3, #144]
    ldr q<right_point_81>, [x8, #144]
    srshr v<quotient_82>.8h, v<right_point_81>.8h, #13
    mls v<right_point_81>.8h, v<quotient_82>.8h, v28.8h
    sqdmulh v<sqdmulh_83>.8h, v<left_point_80>.8h, v<right_point_81>.8h
    mul v<mul_84>.8h, v<right_point_81>.8h, v29.8h
    mul v<mul_85>.8h, v<mul_84>.8h, v<left_point_80>.8h
    sqdmulh v<sqdmulh_86>.8h, v<mul_85>.8h, v28.8h
    sub v<sub_87>.8h, v<sqdmulh_83>.8h, v<sqdmulh_86>.8h
    sshr v<point_product_88>.8h, v<sub_87>.8h, #1
    ldr q<left_point_89>, [x3, #160]
    ldr q<right_point_90>, [x8, #160]
    sqdmulh v<sqdmulh_91>.8h, v<left_point_89>.8h, v<right_point_90>.8h
    mul v<mul_92>.8h, v<right_point_90>.8h, v29.8h
    mul v<mul_93>.8h, v<mul_92>.8h, v<left_point_89>.8h
    sqdmulh v<sqdmulh_94>.8h, v<mul_93>.8h, v28.8h
    sub v<sub_95>.8h, v<sqdmulh_91>.8h, v<sqdmulh_94>.8h
    sshr v<point_product_96>.8h, v<sub_95>.8h, #1
    ldr q<left_point_97>, [x3, #176]
    ldr q<right_point_98>, [x8, #176]
    sqdmulh v<sqdmulh_99>.8h, v<left_point_97>.8h, v<right_point_98>.8h
    mul v<mul_100>.8h, v<right_point_98>.8h, v29.8h
    mul v<mul_101>.8h, v<mul_100>.8h, v<left_point_97>.8h
    sqdmulh v<sqdmulh_102>.8h, v<mul_101>.8h, v28.8h
    sub v<sub_103>.8h, v<sqdmulh_99>.8h, v<sqdmulh_102>.8h
    sshr v<point_product_104>.8h, v<sub_103>.8h, #1
    ldr q<left_point_105>, [x3, #192]
    ldr q<right_point_106>, [x8, #192]
    sqdmulh v<sqdmulh_107>.8h, v<left_point_105>.8h, v<right_point_106>.8h
    mul v<mul_108>.8h, v<right_point_106>.8h, v29.8h
    mul v<mul_109>.8h, v<mul_108>.8h, v<left_point_105>.8h
    sqdmulh v<sqdmulh_110>.8h, v<mul_109>.8h, v28.8h
    sub v<sub_111>.8h, v<sqdmulh_107>.8h, v<sqdmulh_110>.8h
    sshr v<point_product_112>.8h, v<sub_111>.8h, #1
    ldr q<left_point_113>, [x3, #208]
    ldr q<right_point_114>, [x8, #208]
    sqdmulh v<sqdmulh_115>.8h, v<left_point_113>.8h, v<right_point_114>.8h
    mul v<mul_116>.8h, v<right_point_114>.8h, v29.8h
    mul v<mul_117>.8h, v<mul_116>.8h, v<left_point_113>.8h
    sqdmulh v<sqdmulh_118>.8h, v<mul_117>.8h, v28.8h
    sub v<sub_119>.8h, v<sqdmulh_115>.8h, v<sqdmulh_118>.8h
    sshr v<point_product_120>.8h, v<sub_119>.8h, #1
    ldr q<left_point_121>, [x3, #224]
    ldr q<right_point_122>, [x8, #224]
    srshr v<quotient_123>.8h, v<right_point_122>.8h, #13
    mls v<right_point_122>.8h, v<quotient_123>.8h, v28.8h
    sqdmulh v<sqdmulh_124>.8h, v<left_point_121>.8h, v<right_point_122>.8h
    mul v<mul_125>.8h, v<right_point_122>.8h, v29.8h
    mul v<mul_126>.8h, v<mul_125>.8h, v<left_point_121>.8h
    sqdmulh v<sqdmulh_127>.8h, v<mul_126>.8h, v28.8h
    sub v<sub_128>.8h, v<sqdmulh_124>.8h, v<sqdmulh_127>.8h
    sshr v<point_product_129>.8h, v<sub_128>.8h, #1
    ldr q<left_point_130>, [x3, #240]
    ldr q<right_point_131>, [x8, #240]
    srshr v<quotient_132>.8h, v<right_point_131>.8h, #13
    mls v<right_point_131>.8h, v<quotient_132>.8h, v28.8h
    sqdmulh v<sqdmulh_133>.8h, v<left_point_130>.8h, v<right_point_131>.8h
    mul v<mul_134>.8h, v<right_point_131>.8h, v29.8h
    mul v<mul_135>.8h, v<mul_134>.8h, v<left_point_130>.8h
    sqdmulh v<sqdmulh_136>.8h, v<mul_135>.8h, v28.8h
    sub v<sub_137>.8h, v<sqdmulh_133>.8h, v<sqdmulh_136>.8h
    sshr v<point_product_138>.8h, v<sub_137>.8h, #1
    add v<add_139>.8h, v<point_product_8>.8h, v<point_product_16>.8h
    sub v<sub_140>.8h, v<point_product_8>.8h, v<point_product_16>.8h
    zip1 v<zip1_141>.8h, v<add_139>.8h, v<sub_140>.8h
    zip2 v<zip2_142>.8h, v<add_139>.8h, v<sub_140>.8h
    ldp q<load_lo_143>, q<load_hi_144>, [x6, #512]
    mul v<mul_145>.8h, v<zip2_142>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_146>.8h, v<zip2_142>.8h, v<load_hi_144>.8h
    mls v<mul_145>.8h, v<sqrdmulh_146>.8h, v28.8h
    add v<add_147>.8h, v<zip1_141>.8h, v<mul_145>.8h
    sub v<sub_148>.8h, v<zip1_141>.8h, v<mul_145>.8h
    zip1 v<zip1_149>.4s, v<add_147>.4s, v<sub_148>.4s
    zip2 v<zip2_150>.4s, v<add_147>.4s, v<sub_148>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #480]
    mul v<mul_153>.8h, v<zip2_150>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_154>.8h, v<zip2_150>.8h, v<load_hi_152>.8h
    mls v<mul_153>.8h, v<sqrdmulh_154>.8h, v28.8h
    add v<add_155>.8h, v<zip1_149>.8h, v<mul_153>.8h
    sub v<sub_156>.8h, v<zip1_149>.8h, v<mul_153>.8h
    zip1 v<zip1_157>.2d, v<add_155>.2d, v<sub_156>.2d
    zip2 v<zip2_158>.2d, v<add_155>.2d, v<sub_156>.2d
    add v<add_159>.8h, v<point_product_25>.8h, v<point_product_34>.8h
    sub v<sub_160>.8h, v<point_product_25>.8h, v<point_product_34>.8h
    zip1 v<zip1_161>.8h, v<add_159>.8h, v<sub_160>.8h
    zip2 v<zip2_162>.8h, v<add_159>.8h, v<sub_160>.8h
    mul v<mul_163>.8h, v<zip2_162>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_164>.8h, v<zip2_162>.8h, v<load_hi_144>.8h
    mls v<mul_163>.8h, v<sqrdmulh_164>.8h, v28.8h
    add v<add_165>.8h, v<zip1_161>.8h, v<mul_163>.8h
    sub v<sub_166>.8h, v<zip1_161>.8h, v<mul_163>.8h
    zip1 v<zip1_167>.4s, v<add_165>.4s, v<sub_166>.4s
    zip2 v<zip2_168>.4s, v<add_165>.4s, v<sub_166>.4s
    mul v<mul_169>.8h, v<zip2_168>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_170>.8h, v<zip2_168>.8h, v<load_hi_152>.8h
    mls v<mul_169>.8h, v<sqrdmulh_170>.8h, v28.8h
    add v<add_171>.8h, v<zip1_167>.8h, v<mul_169>.8h
    sub v<sub_172>.8h, v<zip1_167>.8h, v<mul_169>.8h
    zip1 v<zip1_173>.2d, v<add_171>.2d, v<sub_172>.2d
    zip2 v<zip2_174>.2d, v<add_171>.2d, v<sub_172>.2d
    add v<add_175>.8h, v<point_product_43>.8h, v<point_product_52>.8h
    sub v<sub_176>.8h, v<point_product_43>.8h, v<point_product_52>.8h
    zip1 v<zip1_177>.8h, v<add_175>.8h, v<sub_176>.8h
    zip2 v<zip2_178>.8h, v<add_175>.8h, v<sub_176>.8h
    mul v<mul_179>.8h, v<zip2_178>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_180>.8h, v<zip2_178>.8h, v<load_hi_144>.8h
    mls v<mul_179>.8h, v<sqrdmulh_180>.8h, v28.8h
    add v<add_181>.8h, v<zip1_177>.8h, v<mul_179>.8h
    sub v<sub_182>.8h, v<zip1_177>.8h, v<mul_179>.8h
    zip1 v<zip1_183>.4s, v<add_181>.4s, v<sub_182>.4s
    zip2 v<zip2_184>.4s, v<add_181>.4s, v<sub_182>.4s
    mul v<mul_185>.8h, v<zip2_184>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_186>.8h, v<zip2_184>.8h, v<load_hi_152>.8h
    mls v<mul_185>.8h, v<sqrdmulh_186>.8h, v28.8h
    add v<add_187>.8h, v<zip1_183>.8h, v<mul_185>.8h
    sub v<sub_188>.8h, v<zip1_183>.8h, v<mul_185>.8h
    zip1 v<zip1_189>.2d, v<add_187>.2d, v<sub_188>.2d
    zip2 v<zip2_190>.2d, v<add_187>.2d, v<sub_188>.2d
    add v<add_191>.8h, v<point_product_61>.8h, v<point_product_70>.8h
    sub v<sub_192>.8h, v<point_product_61>.8h, v<point_product_70>.8h
    zip1 v<zip1_193>.8h, v<add_191>.8h, v<sub_192>.8h
    zip2 v<zip2_194>.8h, v<add_191>.8h, v<sub_192>.8h
    mul v<mul_195>.8h, v<zip2_194>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_196>.8h, v<zip2_194>.8h, v<load_hi_144>.8h
    mls v<mul_195>.8h, v<sqrdmulh_196>.8h, v28.8h
    add v<add_197>.8h, v<zip1_193>.8h, v<mul_195>.8h
    sub v<sub_198>.8h, v<zip1_193>.8h, v<mul_195>.8h
    zip1 v<zip1_199>.4s, v<add_197>.4s, v<sub_198>.4s
    zip2 v<zip2_200>.4s, v<add_197>.4s, v<sub_198>.4s
    mul v<mul_201>.8h, v<zip2_200>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_202>.8h, v<zip2_200>.8h, v<load_hi_152>.8h
    mls v<mul_201>.8h, v<sqrdmulh_202>.8h, v28.8h
    add v<add_203>.8h, v<zip1_199>.8h, v<mul_201>.8h
    sub v<sub_204>.8h, v<zip1_199>.8h, v<mul_201>.8h
    zip1 v<zip1_205>.2d, v<add_203>.2d, v<sub_204>.2d
    zip2 v<zip2_206>.2d, v<add_203>.2d, v<sub_204>.2d
    add v<add_207>.8h, v<point_product_79>.8h, v<point_product_88>.8h
    sub v<sub_208>.8h, v<point_product_79>.8h, v<point_product_88>.8h
    zip1 v<zip1_209>.8h, v<add_207>.8h, v<sub_208>.8h
    zip2 v<zip2_210>.8h, v<add_207>.8h, v<sub_208>.8h
    mul v<mul_211>.8h, v<zip2_210>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_212>.8h, v<zip2_210>.8h, v<load_hi_144>.8h
    mls v<mul_211>.8h, v<sqrdmulh_212>.8h, v28.8h
    add v<add_213>.8h, v<zip1_209>.8h, v<mul_211>.8h
    sub v<sub_214>.8h, v<zip1_209>.8h, v<mul_211>.8h
    zip1 v<zip1_215>.4s, v<add_213>.4s, v<sub_214>.4s
    zip2 v<zip2_216>.4s, v<add_213>.4s, v<sub_214>.4s
    mul v<mul_217>.8h, v<zip2_216>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_218>.8h, v<zip2_216>.8h, v<load_hi_152>.8h
    mls v<mul_217>.8h, v<sqrdmulh_218>.8h, v28.8h
    add v<add_219>.8h, v<zip1_215>.8h, v<mul_217>.8h
    sub v<sub_220>.8h, v<zip1_215>.8h, v<mul_217>.8h
    zip1 v<zip1_221>.2d, v<add_219>.2d, v<sub_220>.2d
    zip2 v<zip2_222>.2d, v<add_219>.2d, v<sub_220>.2d
    add v<add_223>.8h, v<point_product_96>.8h, v<point_product_104>.8h
    sub v<sub_224>.8h, v<point_product_96>.8h, v<point_product_104>.8h
    zip1 v<zip1_225>.8h, v<add_223>.8h, v<sub_224>.8h
    zip2 v<zip2_226>.8h, v<add_223>.8h, v<sub_224>.8h
    mul v<mul_227>.8h, v<zip2_226>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_228>.8h, v<zip2_226>.8h, v<load_hi_144>.8h
    mls v<mul_227>.8h, v<sqrdmulh_228>.8h, v28.8h
    add v<add_229>.8h, v<zip1_225>.8h, v<mul_227>.8h
    sub v<sub_230>.8h, v<zip1_225>.8h, v<mul_227>.8h
    zip1 v<zip1_231>.4s, v<add_229>.4s, v<sub_230>.4s
    zip2 v<zip2_232>.4s, v<add_229>.4s, v<sub_230>.4s
    mul v<mul_233>.8h, v<zip2_232>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_234>.8h, v<zip2_232>.8h, v<load_hi_152>.8h
    mls v<mul_233>.8h, v<sqrdmulh_234>.8h, v28.8h
    add v<add_235>.8h, v<zip1_231>.8h, v<mul_233>.8h
    sub v<sub_236>.8h, v<zip1_231>.8h, v<mul_233>.8h
    zip1 v<zip1_237>.2d, v<add_235>.2d, v<sub_236>.2d
    zip2 v<zip2_238>.2d, v<add_235>.2d, v<sub_236>.2d
    add v<add_239>.8h, v<point_product_112>.8h, v<point_product_120>.8h
    sub v<sub_240>.8h, v<point_product_112>.8h, v<point_product_120>.8h
    zip1 v<zip1_241>.8h, v<add_239>.8h, v<sub_240>.8h
    zip2 v<zip2_242>.8h, v<add_239>.8h, v<sub_240>.8h
    mul v<mul_243>.8h, v<zip2_242>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_244>.8h, v<zip2_242>.8h, v<load_hi_144>.8h
    mls v<mul_243>.8h, v<sqrdmulh_244>.8h, v28.8h
    add v<add_245>.8h, v<zip1_241>.8h, v<mul_243>.8h
    sub v<sub_246>.8h, v<zip1_241>.8h, v<mul_243>.8h
    zip1 v<zip1_247>.4s, v<add_245>.4s, v<sub_246>.4s
    zip2 v<zip2_248>.4s, v<add_245>.4s, v<sub_246>.4s
    mul v<mul_249>.8h, v<zip2_248>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_250>.8h, v<zip2_248>.8h, v<load_hi_152>.8h
    mls v<mul_249>.8h, v<sqrdmulh_250>.8h, v28.8h
    add v<add_251>.8h, v<zip1_247>.8h, v<mul_249>.8h
    sub v<sub_252>.8h, v<zip1_247>.8h, v<mul_249>.8h
    zip1 v<zip1_253>.2d, v<add_251>.2d, v<sub_252>.2d
    zip2 v<zip2_254>.2d, v<add_251>.2d, v<sub_252>.2d
    add v<add_255>.8h, v<point_product_129>.8h, v<point_product_138>.8h
    sub v<sub_256>.8h, v<point_product_129>.8h, v<point_product_138>.8h
    zip1 v<zip1_257>.8h, v<add_255>.8h, v<sub_256>.8h
    zip2 v<zip2_258>.8h, v<add_255>.8h, v<sub_256>.8h
    mul v<mul_259>.8h, v<zip2_258>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_260>.8h, v<zip2_258>.8h, v<load_hi_144>.8h
    mls v<mul_259>.8h, v<sqrdmulh_260>.8h, v28.8h
    add v<add_261>.8h, v<zip1_257>.8h, v<mul_259>.8h
    sub v<sub_262>.8h, v<zip1_257>.8h, v<mul_259>.8h
    zip1 v<zip1_263>.4s, v<add_261>.4s, v<sub_262>.4s
    zip2 v<zip2_264>.4s, v<add_261>.4s, v<sub_262>.4s
    mul v<mul_265>.8h, v<zip2_264>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_266>.8h, v<zip2_264>.8h, v<load_hi_152>.8h
    mls v<mul_265>.8h, v<sqrdmulh_266>.8h, v28.8h
    add v<add_267>.8h, v<zip1_263>.8h, v<mul_265>.8h
    sub v<sub_268>.8h, v<zip1_263>.8h, v<mul_265>.8h
    zip1 v<zip1_269>.2d, v<add_267>.2d, v<sub_268>.2d
    zip2 v<zip2_270>.2d, v<add_267>.2d, v<sub_268>.2d
    ldp q<load_lo_271>, q<load_hi_272>, [x6, #448]
    mul v<mul_273>.8h, v<zip2_158>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_274>.8h, v<zip2_158>.8h, v<load_hi_272>.8h
    mls v<mul_273>.8h, v<sqrdmulh_274>.8h, v28.8h
    add v<add_275>.8h, v<zip1_157>.8h, v<mul_273>.8h
    sub v<sub_276>.8h, v<zip1_157>.8h, v<mul_273>.8h
    mul v<mul_277>.8h, v<zip2_174>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_278>.8h, v<zip2_174>.8h, v<load_hi_272>.8h
    mls v<mul_277>.8h, v<sqrdmulh_278>.8h, v28.8h
    add v<add_279>.8h, v<zip1_173>.8h, v<mul_277>.8h
    sub v<sub_280>.8h, v<zip1_173>.8h, v<mul_277>.8h
    mul v<mul_281>.8h, v<zip2_190>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_282>.8h, v<zip2_190>.8h, v<load_hi_272>.8h
    mls v<mul_281>.8h, v<sqrdmulh_282>.8h, v28.8h
    add v<add_283>.8h, v<zip1_189>.8h, v<mul_281>.8h
    sub v<sub_284>.8h, v<zip1_189>.8h, v<mul_281>.8h
    mul v<mul_285>.8h, v<zip2_206>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_286>.8h, v<zip2_206>.8h, v<load_hi_272>.8h
    mls v<mul_285>.8h, v<sqrdmulh_286>.8h, v28.8h
    add v<add_287>.8h, v<zip1_205>.8h, v<mul_285>.8h
    sub v<sub_288>.8h, v<zip1_205>.8h, v<mul_285>.8h
    mul v<mul_289>.8h, v<zip2_222>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_290>.8h, v<zip2_222>.8h, v<load_hi_272>.8h
    mls v<mul_289>.8h, v<sqrdmulh_290>.8h, v28.8h
    add v<add_291>.8h, v<zip1_221>.8h, v<mul_289>.8h
    sub v<sub_292>.8h, v<zip1_221>.8h, v<mul_289>.8h
    mul v<mul_293>.8h, v<zip2_238>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_294>.8h, v<zip2_238>.8h, v<load_hi_272>.8h
    mls v<mul_293>.8h, v<sqrdmulh_294>.8h, v28.8h
    add v<add_295>.8h, v<zip1_237>.8h, v<mul_293>.8h
    sub v<sub_296>.8h, v<zip1_237>.8h, v<mul_293>.8h
    mul v<mul_297>.8h, v<zip2_254>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_298>.8h, v<zip2_254>.8h, v<load_hi_272>.8h
    mls v<mul_297>.8h, v<sqrdmulh_298>.8h, v28.8h
    add v<add_299>.8h, v<zip1_253>.8h, v<mul_297>.8h
    sub v<sub_300>.8h, v<zip1_253>.8h, v<mul_297>.8h
    mul v<mul_301>.8h, v<zip2_270>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_302>.8h, v<zip2_270>.8h, v<load_hi_272>.8h
    mls v<mul_301>.8h, v<sqrdmulh_302>.8h, v28.8h
    add v<add_303>.8h, v<zip1_269>.8h, v<mul_301>.8h
    sub v<sub_304>.8h, v<zip1_269>.8h, v<mul_301>.8h
    ldp q<load_lo_305>, q<load_hi_306>, [x6, #384]
    mul v<mul_307>.8h, v<add_279>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_308>.8h, v<add_279>.8h, v<load_hi_306>.8h
    mls v<mul_307>.8h, v<sqrdmulh_308>.8h, v28.8h
    srshr v<quotient_309>.8h, v<add_275>.8h, #13
    mls v<add_275>.8h, v<quotient_309>.8h, v28.8h
    add v<add_310>.8h, v<add_275>.8h, v<mul_307>.8h
    sub v<sub_311>.8h, v<add_275>.8h, v<mul_307>.8h
    mul v<mul_312>.8h, v<add_287>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_313>.8h, v<add_287>.8h, v<load_hi_306>.8h
    mls v<mul_312>.8h, v<sqrdmulh_313>.8h, v28.8h
    srshr v<quotient_314>.8h, v<add_283>.8h, #13
    mls v<add_283>.8h, v<quotient_314>.8h, v28.8h
    add v<add_315>.8h, v<add_283>.8h, v<mul_312>.8h
    sub v<sub_316>.8h, v<add_283>.8h, v<mul_312>.8h
    mul v<mul_317>.8h, v<add_295>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_318>.8h, v<add_295>.8h, v<load_hi_306>.8h
    mls v<mul_317>.8h, v<sqrdmulh_318>.8h, v28.8h
    srshr v<quotient_319>.8h, v<add_291>.8h, #13
    mls v<add_291>.8h, v<quotient_319>.8h, v28.8h
    add v<add_320>.8h, v<add_291>.8h, v<mul_317>.8h
    sub v<sub_321>.8h, v<add_291>.8h, v<mul_317>.8h
    mul v<mul_322>.8h, v<add_303>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_323>.8h, v<add_303>.8h, v<load_hi_306>.8h
    mls v<mul_322>.8h, v<sqrdmulh_323>.8h, v28.8h
    srshr v<quotient_324>.8h, v<add_299>.8h, #13
    mls v<add_299>.8h, v<quotient_324>.8h, v28.8h
    add v<add_325>.8h, v<add_299>.8h, v<mul_322>.8h
    sub v<sub_326>.8h, v<add_299>.8h, v<mul_322>.8h
    ldp q<load_lo_327>, q<load_hi_328>, [x6, #416]
    mul v<mul_329>.8h, v<sub_280>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_330>.8h, v<sub_280>.8h, v<load_hi_328>.8h
    mls v<mul_329>.8h, v<sqrdmulh_330>.8h, v28.8h
    srshr v<quotient_331>.8h, v<sub_276>.8h, #13
    mls v<sub_276>.8h, v<quotient_331>.8h, v28.8h
    add v<add_332>.8h, v<sub_276>.8h, v<mul_329>.8h
    sub v<sub_333>.8h, v<sub_276>.8h, v<mul_329>.8h
    mul v<mul_334>.8h, v<sub_288>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_335>.8h, v<sub_288>.8h, v<load_hi_328>.8h
    mls v<mul_334>.8h, v<sqrdmulh_335>.8h, v28.8h
    srshr v<quotient_336>.8h, v<sub_284>.8h, #13
    mls v<sub_284>.8h, v<quotient_336>.8h, v28.8h
    add v<add_337>.8h, v<sub_284>.8h, v<mul_334>.8h
    sub v<sub_338>.8h, v<sub_284>.8h, v<mul_334>.8h
    mul v<mul_339>.8h, v<sub_296>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_340>.8h, v<sub_296>.8h, v<load_hi_328>.8h
    mls v<mul_339>.8h, v<sqrdmulh_340>.8h, v28.8h
    srshr v<quotient_341>.8h, v<sub_292>.8h, #13
    mls v<sub_292>.8h, v<quotient_341>.8h, v28.8h
    add v<add_342>.8h, v<sub_292>.8h, v<mul_339>.8h
    sub v<sub_343>.8h, v<sub_292>.8h, v<mul_339>.8h
    mul v<mul_344>.8h, v<sub_304>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_345>.8h, v<sub_304>.8h, v<load_hi_328>.8h
    mls v<mul_344>.8h, v<sqrdmulh_345>.8h, v28.8h
    srshr v<quotient_346>.8h, v<sub_300>.8h, #13
    mls v<sub_300>.8h, v<quotient_346>.8h, v28.8h
    add v<add_347>.8h, v<sub_300>.8h, v<mul_344>.8h
    sub v<sub_348>.8h, v<sub_300>.8h, v<mul_344>.8h
    ldp q<load_lo_349>, q<load_hi_350>, [x6, #256]
    mul v<mul_351>.8h, v<add_315>.8h, v<load_lo_349>.8h
    sqrdmulh v<sqrdmulh_352>.8h, v<add_315>.8h, v<load_hi_350>.8h
    mls v<mul_351>.8h, v<sqrdmulh_352>.8h, v28.8h
    add v<add_353>.8h, v<add_310>.8h, v<mul_351>.8h
    sub v<sub_354>.8h, v<add_310>.8h, v<mul_351>.8h
    mul v<mul_355>.8h, v<add_325>.8h, v<load_lo_349>.8h
    sqrdmulh v<sqrdmulh_356>.8h, v<add_325>.8h, v<load_hi_350>.8h
    mls v<mul_355>.8h, v<sqrdmulh_356>.8h, v28.8h
    add v<add_357>.8h, v<add_320>.8h, v<mul_355>.8h
    sub v<sub_358>.8h, v<add_320>.8h, v<mul_355>.8h
    ldp q<load_lo_359>, q<load_hi_360>, [x6, #288]
    mul v<mul_361>.8h, v<add_337>.8h, v<load_lo_359>.8h
    sqrdmulh v<sqrdmulh_362>.8h, v<add_337>.8h, v<load_hi_360>.8h
    mls v<mul_361>.8h, v<sqrdmulh_362>.8h, v28.8h
    add v<add_363>.8h, v<add_332>.8h, v<mul_361>.8h
    sub v<sub_364>.8h, v<add_332>.8h, v<mul_361>.8h
    mul v<mul_365>.8h, v<add_347>.8h, v<load_lo_359>.8h
    sqrdmulh v<sqrdmulh_366>.8h, v<add_347>.8h, v<load_hi_360>.8h
    mls v<mul_365>.8h, v<sqrdmulh_366>.8h, v28.8h
    add v<add_367>.8h, v<add_342>.8h, v<mul_365>.8h
    sub v<sub_368>.8h, v<add_342>.8h, v<mul_365>.8h
    ldp q<load_lo_369>, q<load_hi_370>, [x6, #320]
    mul v<mul_371>.8h, v<sub_316>.8h, v<load_lo_369>.8h
    sqrdmulh v<sqrdmulh_372>.8h, v<sub_316>.8h, v<load_hi_370>.8h
    mls v<mul_371>.8h, v<sqrdmulh_372>.8h, v28.8h
    add v<add_373>.8h, v<sub_311>.8h, v<mul_371>.8h
    sub v<sub_374>.8h, v<sub_311>.8h, v<mul_371>.8h
    mul v<mul_375>.8h, v<sub_326>.8h, v<load_lo_369>.8h
    sqrdmulh v<sqrdmulh_376>.8h, v<sub_326>.8h, v<load_hi_370>.8h
    mls v<mul_375>.8h, v<sqrdmulh_376>.8h, v28.8h
    add v<add_377>.8h, v<sub_321>.8h, v<mul_375>.8h
    sub v<sub_378>.8h, v<sub_321>.8h, v<mul_375>.8h
    ldp q<load_lo_379>, q<load_hi_380>, [x6, #352]
    mul v<mul_381>.8h, v<sub_338>.8h, v<load_lo_379>.8h
    sqrdmulh v<sqrdmulh_382>.8h, v<sub_338>.8h, v<load_hi_380>.8h
    mls v<mul_381>.8h, v<sqrdmulh_382>.8h, v28.8h
    add v<add_383>.8h, v<sub_333>.8h, v<mul_381>.8h
    sub v<sub_384>.8h, v<sub_333>.8h, v<mul_381>.8h
    mul v<mul_385>.8h, v<sub_348>.8h, v<load_lo_379>.8h
    sqrdmulh v<sqrdmulh_386>.8h, v<sub_348>.8h, v<load_hi_380>.8h
    mls v<mul_385>.8h, v<sqrdmulh_386>.8h, v28.8h
    add v<add_387>.8h, v<sub_343>.8h, v<mul_385>.8h
    sub v<sub_388>.8h, v<sub_343>.8h, v<mul_385>.8h
    ldp q<load_lo_389>, q<load_hi_390>, [x6, #0]
    mul v<mul_391>.8h, v<add_357>.8h, v<load_lo_389>.8h
    sqrdmulh v<sqrdmulh_392>.8h, v<add_357>.8h, v<load_hi_390>.8h
    mls v<mul_391>.8h, v<sqrdmulh_392>.8h, v28.8h
    add v<add_393>.8h, v<add_353>.8h, v<mul_391>.8h
    sub v<sub_394>.8h, v<add_353>.8h, v<mul_391>.8h
    ldp q<load_lo_395>, q<load_hi_396>, [x6, #32]
    mul v<mul_397>.8h, v<add_367>.8h, v<load_lo_395>.8h
    sqrdmulh v<sqrdmulh_398>.8h, v<add_367>.8h, v<load_hi_396>.8h
    mls v<mul_397>.8h, v<sqrdmulh_398>.8h, v28.8h
    add v<add_399>.8h, v<add_363>.8h, v<mul_397>.8h
    sub v<sub_400>.8h, v<add_363>.8h, v<mul_397>.8h
    ldp q<load_lo_401>, q<load_hi_402>, [x6, #64]
    mul v<mul_403>.8h, v<add_377>.8h, v<load_lo_401>.8h
    sqrdmulh v<sqrdmulh_404>.8h, v<add_377>.8h, v<load_hi_402>.8h
    mls v<mul_403>.8h, v<sqrdmulh_404>.8h, v28.8h
    add v<add_405>.8h, v<add_373>.8h, v<mul_403>.8h
    sub v<sub_406>.8h, v<add_373>.8h, v<mul_403>.8h
    ldp q<load_lo_407>, q<load_hi_408>, [x6, #96]
    mul v<mul_409>.8h, v<add_387>.8h, v<load_lo_407>.8h
    sqrdmulh v<sqrdmulh_410>.8h, v<add_387>.8h, v<load_hi_408>.8h
    mls v<mul_409>.8h, v<sqrdmulh_410>.8h, v28.8h
    add v<add_411>.8h, v<add_383>.8h, v<mul_409>.8h
    sub v<sub_412>.8h, v<add_383>.8h, v<mul_409>.8h
    ldp q<load_lo_413>, q<load_hi_414>, [x6, #128]
    mul v<mul_415>.8h, v<sub_358>.8h, v<load_lo_413>.8h
    sqrdmulh v<sqrdmulh_416>.8h, v<sub_358>.8h, v<load_hi_414>.8h
    mls v<mul_415>.8h, v<sqrdmulh_416>.8h, v28.8h
    add v<add_417>.8h, v<sub_354>.8h, v<mul_415>.8h
    sub v<sub_418>.8h, v<sub_354>.8h, v<mul_415>.8h
    ldp q<load_lo_419>, q<load_hi_420>, [x6, #160]
    mul v<mul_421>.8h, v<sub_368>.8h, v<load_lo_419>.8h
    sqrdmulh v<sqrdmulh_422>.8h, v<sub_368>.8h, v<load_hi_420>.8h
    mls v<mul_421>.8h, v<sqrdmulh_422>.8h, v28.8h
    add v<add_423>.8h, v<sub_364>.8h, v<mul_421>.8h
    sub v<sub_424>.8h, v<sub_364>.8h, v<mul_421>.8h
    ldp q<load_lo_425>, q<load_hi_426>, [x6, #192]
    mul v<mul_427>.8h, v<sub_378>.8h, v<load_lo_425>.8h
    sqrdmulh v<sqrdmulh_428>.8h, v<sub_378>.8h, v<load_hi_426>.8h
    mls v<mul_427>.8h, v<sqrdmulh_428>.8h, v28.8h
    add v<add_429>.8h, v<sub_374>.8h, v<mul_427>.8h
    sub v<sub_430>.8h, v<sub_374>.8h, v<mul_427>.8h
    ldp q<load_lo_431>, q<load_hi_432>, [x6, #224]
    mul v<mul_433>.8h, v<sub_388>.8h, v<load_lo_431>.8h
    sqrdmulh v<sqrdmulh_434>.8h, v<sub_388>.8h, v<load_hi_432>.8h
    mls v<mul_433>.8h, v<sqrdmulh_434>.8h, v28.8h
    add v<add_435>.8h, v<sub_384>.8h, v<mul_433>.8h
    sub v<sub_436>.8h, v<sub_384>.8h, v<mul_433>.8h
    mul v<mul_437>.8h, v<add_393>.8h, v30.8h
    sqrdmulh v<sqrdmulh_438>.8h, v<add_393>.8h, v31.8h
    mls v<mul_437>.8h, v<sqrdmulh_438>.8h, v28.8h
    sshr v<sign_439>.8h, v<mul_437>.8h, #15
    and v<and_440>.16b, v<sign_439>.16b, v28.16b
    add v<add_441>.8h, v<mul_437>.8h, v<and_440>.8h
    str q<add_441>, [x3, #512]
    mul v<mul_442>.8h, v<add_399>.8h, v30.8h
    sqrdmulh v<sqrdmulh_443>.8h, v<add_399>.8h, v31.8h
    mls v<mul_442>.8h, v<sqrdmulh_443>.8h, v28.8h
    sshr v<sign_444>.8h, v<mul_442>.8h, #15
    and v<and_445>.16b, v<sign_444>.16b, v28.16b
    add v<add_446>.8h, v<mul_442>.8h, v<and_445>.8h
    str q<add_446>, [x3, #528]
    mul v<mul_447>.8h, v<add_405>.8h, v30.8h
    sqrdmulh v<sqrdmulh_448>.8h, v<add_405>.8h, v31.8h
    mls v<mul_447>.8h, v<sqrdmulh_448>.8h, v28.8h
    sshr v<sign_449>.8h, v<mul_447>.8h, #15
    and v<and_450>.16b, v<sign_449>.16b, v28.16b
    add v<add_451>.8h, v<mul_447>.8h, v<and_450>.8h
    str q<add_451>, [x3, #544]
    mul v<mul_452>.8h, v<add_411>.8h, v30.8h
    sqrdmulh v<sqrdmulh_453>.8h, v<add_411>.8h, v31.8h
    mls v<mul_452>.8h, v<sqrdmulh_453>.8h, v28.8h
    sshr v<sign_454>.8h, v<mul_452>.8h, #15
    and v<and_455>.16b, v<sign_454>.16b, v28.16b
    add v<add_456>.8h, v<mul_452>.8h, v<and_455>.8h
    str q<add_456>, [x3, #560]
    mul v<mul_457>.8h, v<add_417>.8h, v30.8h
    sqrdmulh v<sqrdmulh_458>.8h, v<add_417>.8h, v31.8h
    mls v<mul_457>.8h, v<sqrdmulh_458>.8h, v28.8h
    sshr v<sign_459>.8h, v<mul_457>.8h, #15
    and v<and_460>.16b, v<sign_459>.16b, v28.16b
    add v<add_461>.8h, v<mul_457>.8h, v<and_460>.8h
    str q<add_461>, [x3, #576]
    mul v<mul_462>.8h, v<add_423>.8h, v30.8h
    sqrdmulh v<sqrdmulh_463>.8h, v<add_423>.8h, v31.8h
    mls v<mul_462>.8h, v<sqrdmulh_463>.8h, v28.8h
    sshr v<sign_464>.8h, v<mul_462>.8h, #15
    and v<and_465>.16b, v<sign_464>.16b, v28.16b
    add v<add_466>.8h, v<mul_462>.8h, v<and_465>.8h
    str q<add_466>, [x3, #592]
    mul v<mul_467>.8h, v<add_429>.8h, v30.8h
    sqrdmulh v<sqrdmulh_468>.8h, v<add_429>.8h, v31.8h
    mls v<mul_467>.8h, v<sqrdmulh_468>.8h, v28.8h
    sshr v<sign_469>.8h, v<mul_467>.8h, #15
    and v<and_470>.16b, v<sign_469>.16b, v28.16b
    add v<add_471>.8h, v<mul_467>.8h, v<and_470>.8h
    str q<add_471>, [x3, #608]
    mul v<mul_472>.8h, v<add_435>.8h, v30.8h
    sqrdmulh v<sqrdmulh_473>.8h, v<add_435>.8h, v31.8h
    mls v<mul_472>.8h, v<sqrdmulh_473>.8h, v28.8h
    sshr v<sign_474>.8h, v<mul_472>.8h, #15
    and v<and_475>.16b, v<sign_474>.16b, v28.16b
    add v<add_476>.8h, v<mul_472>.8h, v<and_475>.8h
    str q<add_476>, [x3, #624]
    mul v<mul_477>.8h, v<sub_394>.8h, v30.8h
    sqrdmulh v<sqrdmulh_478>.8h, v<sub_394>.8h, v31.8h
    mls v<mul_477>.8h, v<sqrdmulh_478>.8h, v28.8h
    sshr v<sign_479>.8h, v<mul_477>.8h, #15
    and v<and_480>.16b, v<sign_479>.16b, v28.16b
    add v<add_481>.8h, v<mul_477>.8h, v<and_480>.8h
    str q<add_481>, [x3, #640]
    mul v<mul_482>.8h, v<sub_400>.8h, v30.8h
    sqrdmulh v<sqrdmulh_483>.8h, v<sub_400>.8h, v31.8h
    mls v<mul_482>.8h, v<sqrdmulh_483>.8h, v28.8h
    sshr v<sign_484>.8h, v<mul_482>.8h, #15
    and v<and_485>.16b, v<sign_484>.16b, v28.16b
    add v<add_486>.8h, v<mul_482>.8h, v<and_485>.8h
    str q<add_486>, [x3, #656]
    mul v<mul_487>.8h, v<sub_406>.8h, v30.8h
    sqrdmulh v<sqrdmulh_488>.8h, v<sub_406>.8h, v31.8h
    mls v<mul_487>.8h, v<sqrdmulh_488>.8h, v28.8h
    sshr v<sign_489>.8h, v<mul_487>.8h, #15
    and v<and_490>.16b, v<sign_489>.16b, v28.16b
    add v<add_491>.8h, v<mul_487>.8h, v<and_490>.8h
    str q<add_491>, [x3, #672]
    mul v<mul_492>.8h, v<sub_412>.8h, v30.8h
    sqrdmulh v<sqrdmulh_493>.8h, v<sub_412>.8h, v31.8h
    mls v<mul_492>.8h, v<sqrdmulh_493>.8h, v28.8h
    sshr v<sign_494>.8h, v<mul_492>.8h, #15
    and v<and_495>.16b, v<sign_494>.16b, v28.16b
    add v<add_496>.8h, v<mul_492>.8h, v<and_495>.8h
    str q<add_496>, [x3, #688]
    mul v<mul_497>.8h, v<sub_418>.8h, v30.8h
    sqrdmulh v<sqrdmulh_498>.8h, v<sub_418>.8h, v31.8h
    mls v<mul_497>.8h, v<sqrdmulh_498>.8h, v28.8h
    sshr v<sign_499>.8h, v<mul_497>.8h, #15
    and v<and_500>.16b, v<sign_499>.16b, v28.16b
    add v<add_501>.8h, v<mul_497>.8h, v<and_500>.8h
    str q<add_501>, [x3, #704]
    mul v<mul_502>.8h, v<sub_424>.8h, v30.8h
    sqrdmulh v<sqrdmulh_503>.8h, v<sub_424>.8h, v31.8h
    mls v<mul_502>.8h, v<sqrdmulh_503>.8h, v28.8h
    sshr v<sign_504>.8h, v<mul_502>.8h, #15
    and v<and_505>.16b, v<sign_504>.16b, v28.16b
    add v<add_506>.8h, v<mul_502>.8h, v<and_505>.8h
    str q<add_506>, [x3, #720]
    mul v<mul_507>.8h, v<sub_430>.8h, v30.8h
    sqrdmulh v<sqrdmulh_508>.8h, v<sub_430>.8h, v31.8h
    mls v<mul_507>.8h, v<sqrdmulh_508>.8h, v28.8h
    sshr v<sign_509>.8h, v<mul_507>.8h, #15
    and v<and_510>.16b, v<sign_509>.16b, v28.16b
    add v<add_511>.8h, v<mul_507>.8h, v<and_510>.8h
    str q<add_511>, [x3, #736]
    mul v<mul_512>.8h, v<sub_436>.8h, v30.8h
    sqrdmulh v<sqrdmulh_513>.8h, v<sub_436>.8h, v31.8h
    mls v<mul_512>.8h, v<sqrdmulh_513>.8h, v28.8h
    sshr v<sign_514>.8h, v<mul_512>.8h, #15
    and v<and_515>.16b, v<sign_514>.16b, v28.16b
    add v<add_516>.8h, v<mul_512>.8h, v<and_515>.8h
    str q<add_516>, [x3, #752]
slothy_zone5_end:

    adr x4, .Lmul1024_ntt_p2_forward
    adr x5, .Lmul1024_ntt_p2_constants
    adr x6, .Lmul1024_ntt_p2_inverse
    ldr q28, [x5, #0]
    ldr q29, [x5, #16]
    ldr q30, [x5, #32]
    ldr q31, [x5, #48]

    // Forward transform of x1 modulo 7937.
slothy_zone6_begin:
    ldr q<radix16_input_1>, [x1, #0]
    ushr v<quotient_2>.8h, v<radix16_input_1>.8h, #13
    mls v<radix16_input_1>.8h, v<quotient_2>.8h, v28.8h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.8h, v<radix16_input_1>.8h, v<load_lo_3>.8h
    sqrdmulh v<sqrdmulh_6>.8h, v<radix16_input_1>.8h, v<load_hi_4>.8h
    mls v<mul_5>.8h, v<sqrdmulh_6>.8h, v28.8h
    ldr q<radix16_input_7>, [x1, #16]
    ushr v<quotient_8>.8h, v<radix16_input_7>.8h, #13
    mls v<radix16_input_7>.8h, v<quotient_8>.8h, v28.8h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #32]
    mul v<mul_11>.8h, v<radix16_input_7>.8h, v<load_lo_9>.8h
    sqrdmulh v<sqrdmulh_12>.8h, v<radix16_input_7>.8h, v<load_hi_10>.8h
    mls v<mul_11>.8h, v<sqrdmulh_12>.8h, v28.8h
    ldr q<radix16_input_13>, [x1, #32]
    ushr v<quotient_14>.8h, v<radix16_input_13>.8h, #13
    mls v<radix16_input_13>.8h, v<quotient_14>.8h, v28.8h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #64]
    mul v<mul_17>.8h, v<radix16_input_13>.8h, v<load_lo_15>.8h
    sqrdmulh v<sqrdmulh_18>.8h, v<radix16_input_13>.8h, v<load_hi_16>.8h
    mls v<mul_17>.8h, v<sqrdmulh_18>.8h, v28.8h
    ldr q<radix16_input_19>, [x1, #48]
    ushr v<quotient_20>.8h, v<radix16_input_19>.8h, #13
    mls v<radix16_input_19>.8h, v<quotient_20>.8h, v28.8h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #96]
    mul v<mul_23>.8h, v<radix16_input_19>.8h, v<load_lo_21>.8h
    sqrdmulh v<sqrdmulh_24>.8h, v<radix16_input_19>.8h, v<load_hi_22>.8h
    mls v<mul_23>.8h, v<sqrdmulh_24>.8h, v28.8h
    ldr q<radix16_input_25>, [x1, #64]
    ushr v<quotient_26>.8h, v<radix16_input_25>.8h, #13
    mls v<radix16_input_25>.8h, v<quotient_26>.8h, v28.8h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #128]
    mul v<mul_29>.8h, v<radix16_input_25>.8h, v<load_lo_27>.8h
    sqrdmulh v<sqrdmulh_30>.8h, v<radix16_input_25>.8h, v<load_hi_28>.8h
    mls v<mul_29>.8h, v<sqrdmulh_30>.8h, v28.8h
    ldr q<radix16_input_31>, [x1, #80]
    ushr v<quotient_32>.8h, v<radix16_input_31>.8h, #13
    mls v<radix16_input_31>.8h, v<quotient_32>.8h, v28.8h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #160]
    mul v<mul_35>.8h, v<radix16_input_31>.8h, v<load_lo_33>.8h
    sqrdmulh v<sqrdmulh_36>.8h, v<radix16_input_31>.8h, v<load_hi_34>.8h
    mls v<mul_35>.8h, v<sqrdmulh_36>.8h, v28.8h
    ldr q<radix16_input_37>, [x1, #96]
    ushr v<quotient_38>.8h, v<radix16_input_37>.8h, #13
    mls v<radix16_input_37>.8h, v<quotient_38>.8h, v28.8h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #192]
    mul v<mul_41>.8h, v<radix16_input_37>.8h, v<load_lo_39>.8h
    sqrdmulh v<sqrdmulh_42>.8h, v<radix16_input_37>.8h, v<load_hi_40>.8h
    mls v<mul_41>.8h, v<sqrdmulh_42>.8h, v28.8h
    ldr q<radix16_input_43>, [x1, #112]
    ushr v<quotient_44>.8h, v<radix16_input_43>.8h, #13
    mls v<radix16_input_43>.8h, v<quotient_44>.8h, v28.8h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #224]
    mul v<mul_47>.8h, v<radix16_input_43>.8h, v<load_lo_45>.8h
    sqrdmulh v<sqrdmulh_48>.8h, v<radix16_input_43>.8h, v<load_hi_46>.8h
    mls v<mul_47>.8h, v<sqrdmulh_48>.8h, v28.8h
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #256]
    add v<add_51>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    sub v<sub_52>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    mul v<mul_53>.8h, v<sub_52>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_54>.8h, v<sub_52>.8h, v<load_hi_50>.8h
    mls v<mul_53>.8h, v<sqrdmulh_54>.8h, v28.8h
    add v<add_55>.8h, v<mul_5>.8h, v<mul_29>.8h
    sub v<sub_56>.8h, v<mul_5>.8h, v<mul_29>.8h
    mul v<mul_57>.8h, v<sub_56>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_58>.8h, v<sub_56>.8h, v<load_hi_50>.8h
    mls v<mul_57>.8h, v<sqrdmulh_58>.8h, v28.8h
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #288]
    add v<add_61>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    sub v<sub_62>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    mul v<mul_63>.8h, v<sub_62>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_64>.8h, v<sub_62>.8h, v<load_hi_60>.8h
    mls v<mul_63>.8h, v<sqrdmulh_64>.8h, v28.8h
    add v<add_65>.8h, v<mul_11>.8h, v<mul_35>.8h
    sub v<sub_66>.8h, v<mul_11>.8h, v<mul_35>.8h
    mul v<mul_67>.8h, v<sub_66>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_68>.8h, v<sub_66>.8h, v<load_hi_60>.8h
    mls v<mul_67>.8h, v<sqrdmulh_68>.8h, v28.8h
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #320]
    add v<add_71>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    sub v<sub_72>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    mul v<mul_73>.8h, v<sub_72>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_74>.8h, v<sub_72>.8h, v<load_hi_70>.8h
    mls v<mul_73>.8h, v<sqrdmulh_74>.8h, v28.8h
    add v<add_75>.8h, v<mul_17>.8h, v<mul_41>.8h
    sub v<sub_76>.8h, v<mul_17>.8h, v<mul_41>.8h
    mul v<mul_77>.8h, v<sub_76>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_78>.8h, v<sub_76>.8h, v<load_hi_70>.8h
    mls v<mul_77>.8h, v<sqrdmulh_78>.8h, v28.8h
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #352]
    add v<add_81>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    sub v<sub_82>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    mul v<mul_83>.8h, v<sub_82>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_84>.8h, v<sub_82>.8h, v<load_hi_80>.8h
    mls v<mul_83>.8h, v<sqrdmulh_84>.8h, v28.8h
    add v<add_85>.8h, v<mul_23>.8h, v<mul_47>.8h
    sub v<sub_86>.8h, v<mul_23>.8h, v<mul_47>.8h
    mul v<mul_87>.8h, v<sub_86>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_88>.8h, v<sub_86>.8h, v<load_hi_80>.8h
    mls v<mul_87>.8h, v<sqrdmulh_88>.8h, v28.8h
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #384]
    srshr v<quotient_91>.8h, v<add_51>.8h, #13
    mls v<add_51>.8h, v<quotient_91>.8h, v28.8h
    add v<add_92>.8h, v<add_51>.8h, v<add_71>.8h
    sub v<sub_93>.8h, v<add_51>.8h, v<add_71>.8h
    mul v<mul_94>.8h, v<sub_93>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_95>.8h, v<sub_93>.8h, v<load_hi_90>.8h
    mls v<mul_94>.8h, v<sqrdmulh_95>.8h, v28.8h
    add v<add_96>.8h, v<mul_53>.8h, v<mul_73>.8h
    sub v<sub_97>.8h, v<mul_53>.8h, v<mul_73>.8h
    mul v<mul_98>.8h, v<sub_97>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_99>.8h, v<sub_97>.8h, v<load_hi_90>.8h
    mls v<mul_98>.8h, v<sqrdmulh_99>.8h, v28.8h
    add v<add_100>.8h, v<add_55>.8h, v<add_75>.8h
    sub v<sub_101>.8h, v<add_55>.8h, v<add_75>.8h
    mul v<mul_102>.8h, v<sub_101>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_103>.8h, v<sub_101>.8h, v<load_hi_90>.8h
    mls v<mul_102>.8h, v<sqrdmulh_103>.8h, v28.8h
    add v<add_104>.8h, v<mul_57>.8h, v<mul_77>.8h
    sub v<sub_105>.8h, v<mul_57>.8h, v<mul_77>.8h
    mul v<mul_106>.8h, v<sub_105>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_107>.8h, v<sub_105>.8h, v<load_hi_90>.8h
    mls v<mul_106>.8h, v<sqrdmulh_107>.8h, v28.8h
    ldp q<load_lo_108>, q<load_hi_109>, [x4, #416]
    srshr v<quotient_110>.8h, v<add_61>.8h, #13
    mls v<add_61>.8h, v<quotient_110>.8h, v28.8h
    add v<add_111>.8h, v<add_61>.8h, v<add_81>.8h
    sub v<sub_112>.8h, v<add_61>.8h, v<add_81>.8h
    mul v<mul_113>.8h, v<sub_112>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_114>.8h, v<sub_112>.8h, v<load_hi_109>.8h
    mls v<mul_113>.8h, v<sqrdmulh_114>.8h, v28.8h
    add v<add_115>.8h, v<mul_63>.8h, v<mul_83>.8h
    sub v<sub_116>.8h, v<mul_63>.8h, v<mul_83>.8h
    mul v<mul_117>.8h, v<sub_116>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_118>.8h, v<sub_116>.8h, v<load_hi_109>.8h
    mls v<mul_117>.8h, v<sqrdmulh_118>.8h, v28.8h
    add v<add_119>.8h, v<add_65>.8h, v<add_85>.8h
    sub v<sub_120>.8h, v<add_65>.8h, v<add_85>.8h
    mul v<mul_121>.8h, v<sub_120>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_122>.8h, v<sub_120>.8h, v<load_hi_109>.8h
    mls v<mul_121>.8h, v<sqrdmulh_122>.8h, v28.8h
    add v<add_123>.8h, v<mul_67>.8h, v<mul_87>.8h
    sub v<sub_124>.8h, v<mul_67>.8h, v<mul_87>.8h
    mul v<mul_125>.8h, v<sub_124>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_126>.8h, v<sub_124>.8h, v<load_hi_109>.8h
    mls v<mul_125>.8h, v<sqrdmulh_126>.8h, v28.8h
    ldp q<load_lo_127>, q<load_hi_128>, [x4, #448]
    srshr v<quotient_129>.8h, v<add_92>.8h, #13
    mls v<add_92>.8h, v<quotient_129>.8h, v28.8h
    add v<add_130>.8h, v<add_92>.8h, v<add_111>.8h
    sub v<sub_131>.8h, v<add_92>.8h, v<add_111>.8h
    mul v<mul_132>.8h, v<sub_131>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_133>.8h, v<sub_131>.8h, v<load_hi_128>.8h
    mls v<mul_132>.8h, v<sqrdmulh_133>.8h, v28.8h
    add v<add_134>.8h, v<mul_94>.8h, v<mul_113>.8h
    sub v<sub_135>.8h, v<mul_94>.8h, v<mul_113>.8h
    mul v<mul_136>.8h, v<sub_135>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_137>.8h, v<sub_135>.8h, v<load_hi_128>.8h
    mls v<mul_136>.8h, v<sqrdmulh_137>.8h, v28.8h
    add v<add_138>.8h, v<add_96>.8h, v<add_115>.8h
    sub v<sub_139>.8h, v<add_96>.8h, v<add_115>.8h
    mul v<mul_140>.8h, v<sub_139>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_141>.8h, v<sub_139>.8h, v<load_hi_128>.8h
    mls v<mul_140>.8h, v<sqrdmulh_141>.8h, v28.8h
    add v<add_142>.8h, v<mul_98>.8h, v<mul_117>.8h
    sub v<sub_143>.8h, v<mul_98>.8h, v<mul_117>.8h
    mul v<mul_144>.8h, v<sub_143>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_145>.8h, v<sub_143>.8h, v<load_hi_128>.8h
    mls v<mul_144>.8h, v<sqrdmulh_145>.8h, v28.8h
    srshr v<quotient_146>.8h, v<add_100>.8h, #13
    mls v<add_100>.8h, v<quotient_146>.8h, v28.8h
    add v<add_147>.8h, v<add_100>.8h, v<add_119>.8h
    sub v<sub_148>.8h, v<add_100>.8h, v<add_119>.8h
    mul v<mul_149>.8h, v<sub_148>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_150>.8h, v<sub_148>.8h, v<load_hi_128>.8h
    mls v<mul_149>.8h, v<sqrdmulh_150>.8h, v28.8h
    add v<add_151>.8h, v<mul_102>.8h, v<mul_121>.8h
    sub v<sub_152>.8h, v<mul_102>.8h, v<mul_121>.8h
    mul v<mul_153>.8h, v<sub_152>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_154>.8h, v<sub_152>.8h, v<load_hi_128>.8h
    mls v<mul_153>.8h, v<sqrdmulh_154>.8h, v28.8h
    add v<add_155>.8h, v<add_104>.8h, v<add_123>.8h
    sub v<sub_156>.8h, v<add_104>.8h, v<add_123>.8h
    mul v<mul_157>.8h, v<sub_156>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_158>.8h, v<sub_156>.8h, v<load_hi_128>.8h
    mls v<mul_157>.8h, v<sqrdmulh_158>.8h, v28.8h
    add v<add_159>.8h, v<mul_106>.8h, v<mul_125>.8h
    sub v<sub_160>.8h, v<mul_106>.8h, v<mul_125>.8h
    mul v<mul_161>.8h, v<sub_160>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_162>.8h, v<sub_160>.8h, v<load_hi_128>.8h
    mls v<mul_161>.8h, v<sqrdmulh_162>.8h, v28.8h
    zip1 v<zip1_163>.2d, v<add_130>.2d, v<mul_132>.2d
    zip2 v<zip2_164>.2d, v<add_130>.2d, v<mul_132>.2d
    ldp q<load_lo_165>, q<load_hi_166>, [x4, #480]
    srshr v<quotient_167>.8h, v<zip1_163>.8h, #13
    mls v<zip1_163>.8h, v<quotient_167>.8h, v28.8h
    srshr v<quotient_168>.8h, v<zip2_164>.8h, #13
    mls v<zip2_164>.8h, v<quotient_168>.8h, v28.8h
    add v<add_169>.8h, v<zip1_163>.8h, v<zip2_164>.8h
    sub v<sub_170>.8h, v<zip1_163>.8h, v<zip2_164>.8h
    mul v<mul_171>.8h, v<sub_170>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_172>.8h, v<sub_170>.8h, v<load_hi_166>.8h
    mls v<mul_171>.8h, v<sqrdmulh_172>.8h, v28.8h
    uzp1 v<uzp1_173>.4s, v<add_169>.4s, v<mul_171>.4s
    uzp2 v<uzp2_174>.4s, v<add_169>.4s, v<mul_171>.4s
    ldp q<load_lo_175>, q<load_hi_176>, [x4, #512]
    add v<add_177>.8h, v<uzp1_173>.8h, v<uzp2_174>.8h
    sub v<sub_178>.8h, v<uzp1_173>.8h, v<uzp2_174>.8h
    mul v<mul_179>.8h, v<sub_178>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_180>.8h, v<sub_178>.8h, v<load_hi_176>.8h
    mls v<mul_179>.8h, v<sqrdmulh_180>.8h, v28.8h
    uzp1 v<uzp1_181>.8h, v<add_177>.8h, v<mul_179>.8h
    uzp2 v<uzp2_182>.8h, v<add_177>.8h, v<mul_179>.8h
    srshr v<quotient_183>.8h, v<uzp1_181>.8h, #13
    mls v<uzp1_181>.8h, v<quotient_183>.8h, v28.8h
    add v<add_184>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    sub v<sub_185>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    stp q<add_184>, q<sub_185>, [x3, #0]
    zip1 v<zip1_186>.2d, v<add_134>.2d, v<mul_136>.2d
    zip2 v<zip2_187>.2d, v<add_134>.2d, v<mul_136>.2d
    add v<add_188>.8h, v<zip1_186>.8h, v<zip2_187>.8h
    sub v<sub_189>.8h, v<zip1_186>.8h, v<zip2_187>.8h
    mul v<mul_190>.8h, v<sub_189>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_191>.8h, v<sub_189>.8h, v<load_hi_166>.8h
    mls v<mul_190>.8h, v<sqrdmulh_191>.8h, v28.8h
    uzp1 v<uzp1_192>.4s, v<add_188>.4s, v<mul_190>.4s
    uzp2 v<uzp2_193>.4s, v<add_188>.4s, v<mul_190>.4s
    srshr v<quotient_194>.8h, v<uzp1_192>.8h, #13
    mls v<uzp1_192>.8h, v<quotient_194>.8h, v28.8h
    add v<add_195>.8h, v<uzp1_192>.8h, v<uzp2_193>.8h
    sub v<sub_196>.8h, v<uzp1_192>.8h, v<uzp2_193>.8h
    mul v<mul_197>.8h, v<sub_196>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_198>.8h, v<sub_196>.8h, v<load_hi_176>.8h
    mls v<mul_197>.8h, v<sqrdmulh_198>.8h, v28.8h
    uzp1 v<uzp1_199>.8h, v<add_195>.8h, v<mul_197>.8h
    uzp2 v<uzp2_200>.8h, v<add_195>.8h, v<mul_197>.8h
    srshr v<quotient_201>.8h, v<uzp1_199>.8h, #13
    mls v<uzp1_199>.8h, v<quotient_201>.8h, v28.8h
    srshr v<quotient_202>.8h, v<uzp2_200>.8h, #13
    mls v<uzp2_200>.8h, v<quotient_202>.8h, v28.8h
    add v<add_203>.8h, v<uzp1_199>.8h, v<uzp2_200>.8h
    sub v<sub_204>.8h, v<uzp1_199>.8h, v<uzp2_200>.8h
    stp q<add_203>, q<sub_204>, [x3, #32]
    zip1 v<zip1_205>.2d, v<add_138>.2d, v<mul_140>.2d
    zip2 v<zip2_206>.2d, v<add_138>.2d, v<mul_140>.2d
    srshr v<quotient_207>.8h, v<zip1_205>.8h, #13
    mls v<zip1_205>.8h, v<quotient_207>.8h, v28.8h
    add v<add_208>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    sub v<sub_209>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    mul v<mul_210>.8h, v<sub_209>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_211>.8h, v<sub_209>.8h, v<load_hi_166>.8h
    mls v<mul_210>.8h, v<sqrdmulh_211>.8h, v28.8h
    uzp1 v<uzp1_212>.4s, v<add_208>.4s, v<mul_210>.4s
    uzp2 v<uzp2_213>.4s, v<add_208>.4s, v<mul_210>.4s
    srshr v<quotient_214>.8h, v<uzp1_212>.8h, #13
    mls v<uzp1_212>.8h, v<quotient_214>.8h, v28.8h
    srshr v<quotient_215>.8h, v<uzp2_213>.8h, #13
    mls v<uzp2_213>.8h, v<quotient_215>.8h, v28.8h
    add v<add_216>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    sub v<sub_217>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    mul v<mul_218>.8h, v<sub_217>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_219>.8h, v<sub_217>.8h, v<load_hi_176>.8h
    mls v<mul_218>.8h, v<sqrdmulh_219>.8h, v28.8h
    uzp1 v<uzp1_220>.8h, v<add_216>.8h, v<mul_218>.8h
    uzp2 v<uzp2_221>.8h, v<add_216>.8h, v<mul_218>.8h
    add v<add_222>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    sub v<sub_223>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    stp q<add_222>, q<sub_223>, [x3, #64]
    zip1 v<zip1_224>.2d, v<add_142>.2d, v<mul_144>.2d
    zip2 v<zip2_225>.2d, v<add_142>.2d, v<mul_144>.2d
    add v<add_226>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    sub v<sub_227>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    mul v<mul_228>.8h, v<sub_227>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_229>.8h, v<sub_227>.8h, v<load_hi_166>.8h
    mls v<mul_228>.8h, v<sqrdmulh_229>.8h, v28.8h
    uzp1 v<uzp1_230>.4s, v<add_226>.4s, v<mul_228>.4s
    uzp2 v<uzp2_231>.4s, v<add_226>.4s, v<mul_228>.4s
    srshr v<quotient_232>.8h, v<uzp1_230>.8h, #13
    mls v<uzp1_230>.8h, v<quotient_232>.8h, v28.8h
    add v<add_233>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    sub v<sub_234>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    mul v<mul_235>.8h, v<sub_234>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_236>.8h, v<sub_234>.8h, v<load_hi_176>.8h
    mls v<mul_235>.8h, v<sqrdmulh_236>.8h, v28.8h
    uzp1 v<uzp1_237>.8h, v<add_233>.8h, v<mul_235>.8h
    uzp2 v<uzp2_238>.8h, v<add_233>.8h, v<mul_235>.8h
    srshr v<quotient_239>.8h, v<uzp1_237>.8h, #13
    mls v<uzp1_237>.8h, v<quotient_239>.8h, v28.8h
    add v<add_240>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    sub v<sub_241>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    stp q<add_240>, q<sub_241>, [x3, #96]
    zip1 v<zip1_242>.2d, v<add_147>.2d, v<mul_149>.2d
    zip2 v<zip2_243>.2d, v<add_147>.2d, v<mul_149>.2d
    srshr v<quotient_244>.8h, v<zip1_242>.8h, #13
    mls v<zip1_242>.8h, v<quotient_244>.8h, v28.8h
    add v<add_245>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    sub v<sub_246>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    mul v<mul_247>.8h, v<sub_246>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_248>.8h, v<sub_246>.8h, v<load_hi_166>.8h
    mls v<mul_247>.8h, v<sqrdmulh_248>.8h, v28.8h
    uzp1 v<uzp1_249>.4s, v<add_245>.4s, v<mul_247>.4s
    uzp2 v<uzp2_250>.4s, v<add_245>.4s, v<mul_247>.4s
    srshr v<quotient_251>.8h, v<uzp1_249>.8h, #13
    mls v<uzp1_249>.8h, v<quotient_251>.8h, v28.8h
    srshr v<quotient_252>.8h, v<uzp2_250>.8h, #13
    mls v<uzp2_250>.8h, v<quotient_252>.8h, v28.8h
    add v<add_253>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    sub v<sub_254>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    mul v<mul_255>.8h, v<sub_254>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_256>.8h, v<sub_254>.8h, v<load_hi_176>.8h
    mls v<mul_255>.8h, v<sqrdmulh_256>.8h, v28.8h
    uzp1 v<uzp1_257>.8h, v<add_253>.8h, v<mul_255>.8h
    uzp2 v<uzp2_258>.8h, v<add_253>.8h, v<mul_255>.8h
    add v<add_259>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    sub v<sub_260>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    stp q<add_259>, q<sub_260>, [x3, #128]
    zip1 v<zip1_261>.2d, v<add_151>.2d, v<mul_153>.2d
    zip2 v<zip2_262>.2d, v<add_151>.2d, v<mul_153>.2d
    add v<add_263>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    sub v<sub_264>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    mul v<mul_265>.8h, v<sub_264>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_266>.8h, v<sub_264>.8h, v<load_hi_166>.8h
    mls v<mul_265>.8h, v<sqrdmulh_266>.8h, v28.8h
    uzp1 v<uzp1_267>.4s, v<add_263>.4s, v<mul_265>.4s
    uzp2 v<uzp2_268>.4s, v<add_263>.4s, v<mul_265>.4s
    srshr v<quotient_269>.8h, v<uzp1_267>.8h, #13
    mls v<uzp1_267>.8h, v<quotient_269>.8h, v28.8h
    add v<add_270>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    sub v<sub_271>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    mul v<mul_272>.8h, v<sub_271>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_273>.8h, v<sub_271>.8h, v<load_hi_176>.8h
    mls v<mul_272>.8h, v<sqrdmulh_273>.8h, v28.8h
    uzp1 v<uzp1_274>.8h, v<add_270>.8h, v<mul_272>.8h
    uzp2 v<uzp2_275>.8h, v<add_270>.8h, v<mul_272>.8h
    srshr v<quotient_276>.8h, v<uzp1_274>.8h, #13
    mls v<uzp1_274>.8h, v<quotient_276>.8h, v28.8h
    srshr v<quotient_277>.8h, v<uzp2_275>.8h, #13
    mls v<uzp2_275>.8h, v<quotient_277>.8h, v28.8h
    add v<add_278>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    sub v<sub_279>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    stp q<add_278>, q<sub_279>, [x3, #160]
    zip1 v<zip1_280>.2d, v<add_155>.2d, v<mul_157>.2d
    zip2 v<zip2_281>.2d, v<add_155>.2d, v<mul_157>.2d
    srshr v<quotient_282>.8h, v<zip1_280>.8h, #13
    mls v<zip1_280>.8h, v<quotient_282>.8h, v28.8h
    add v<add_283>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    sub v<sub_284>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    mul v<mul_285>.8h, v<sub_284>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_286>.8h, v<sub_284>.8h, v<load_hi_166>.8h
    mls v<mul_285>.8h, v<sqrdmulh_286>.8h, v28.8h
    uzp1 v<uzp1_287>.4s, v<add_283>.4s, v<mul_285>.4s
    uzp2 v<uzp2_288>.4s, v<add_283>.4s, v<mul_285>.4s
    srshr v<quotient_289>.8h, v<uzp1_287>.8h, #13
    mls v<uzp1_287>.8h, v<quotient_289>.8h, v28.8h
    add v<add_290>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    sub v<sub_291>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    mul v<mul_292>.8h, v<sub_291>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_293>.8h, v<sub_291>.8h, v<load_hi_176>.8h
    mls v<mul_292>.8h, v<sqrdmulh_293>.8h, v28.8h
    uzp1 v<uzp1_294>.8h, v<add_290>.8h, v<mul_292>.8h
    uzp2 v<uzp2_295>.8h, v<add_290>.8h, v<mul_292>.8h
    srshr v<quotient_296>.8h, v<uzp1_294>.8h, #13
    mls v<uzp1_294>.8h, v<quotient_296>.8h, v28.8h
    srshr v<quotient_297>.8h, v<uzp2_295>.8h, #13
    mls v<uzp2_295>.8h, v<quotient_297>.8h, v28.8h
    add v<add_298>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    sub v<sub_299>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    stp q<add_298>, q<sub_299>, [x3, #192]
    zip1 v<zip1_300>.2d, v<add_159>.2d, v<mul_161>.2d
    zip2 v<zip2_301>.2d, v<add_159>.2d, v<mul_161>.2d
    add v<add_302>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    sub v<sub_303>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    mul v<mul_304>.8h, v<sub_303>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_305>.8h, v<sub_303>.8h, v<load_hi_166>.8h
    mls v<mul_304>.8h, v<sqrdmulh_305>.8h, v28.8h
    uzp1 v<uzp1_306>.4s, v<add_302>.4s, v<mul_304>.4s
    uzp2 v<uzp2_307>.4s, v<add_302>.4s, v<mul_304>.4s
    srshr v<quotient_308>.8h, v<uzp1_306>.8h, #13
    mls v<uzp1_306>.8h, v<quotient_308>.8h, v28.8h
    add v<add_309>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    sub v<sub_310>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    mul v<mul_311>.8h, v<sub_310>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_312>.8h, v<sub_310>.8h, v<load_hi_176>.8h
    mls v<mul_311>.8h, v<sqrdmulh_312>.8h, v28.8h
    uzp1 v<uzp1_313>.8h, v<add_309>.8h, v<mul_311>.8h
    uzp2 v<uzp2_314>.8h, v<add_309>.8h, v<mul_311>.8h
    srshr v<quotient_315>.8h, v<uzp1_313>.8h, #13
    mls v<uzp1_313>.8h, v<quotient_315>.8h, v28.8h
    add v<add_316>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    sub v<sub_317>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    stp q<add_316>, q<sub_317>, [x3, #224]
slothy_zone6_end:

    // Forward transform of x2 modulo 7937.
slothy_zone7_begin:
    ldr q<radix16_input_1>, [x2, #0]
    ushr v<quotient_2>.8h, v<radix16_input_1>.8h, #13
    mls v<radix16_input_1>.8h, v<quotient_2>.8h, v28.8h
    ldp q<load_lo_3>, q<load_hi_4>, [x4, #0]
    mul v<mul_5>.8h, v<radix16_input_1>.8h, v<load_lo_3>.8h
    sqrdmulh v<sqrdmulh_6>.8h, v<radix16_input_1>.8h, v<load_hi_4>.8h
    mls v<mul_5>.8h, v<sqrdmulh_6>.8h, v28.8h
    ldr q<radix16_input_7>, [x2, #16]
    ushr v<quotient_8>.8h, v<radix16_input_7>.8h, #13
    mls v<radix16_input_7>.8h, v<quotient_8>.8h, v28.8h
    ldp q<load_lo_9>, q<load_hi_10>, [x4, #32]
    mul v<mul_11>.8h, v<radix16_input_7>.8h, v<load_lo_9>.8h
    sqrdmulh v<sqrdmulh_12>.8h, v<radix16_input_7>.8h, v<load_hi_10>.8h
    mls v<mul_11>.8h, v<sqrdmulh_12>.8h, v28.8h
    ldr q<radix16_input_13>, [x2, #32]
    ushr v<quotient_14>.8h, v<radix16_input_13>.8h, #13
    mls v<radix16_input_13>.8h, v<quotient_14>.8h, v28.8h
    ldp q<load_lo_15>, q<load_hi_16>, [x4, #64]
    mul v<mul_17>.8h, v<radix16_input_13>.8h, v<load_lo_15>.8h
    sqrdmulh v<sqrdmulh_18>.8h, v<radix16_input_13>.8h, v<load_hi_16>.8h
    mls v<mul_17>.8h, v<sqrdmulh_18>.8h, v28.8h
    ldr q<radix16_input_19>, [x2, #48]
    ushr v<quotient_20>.8h, v<radix16_input_19>.8h, #13
    mls v<radix16_input_19>.8h, v<quotient_20>.8h, v28.8h
    ldp q<load_lo_21>, q<load_hi_22>, [x4, #96]
    mul v<mul_23>.8h, v<radix16_input_19>.8h, v<load_lo_21>.8h
    sqrdmulh v<sqrdmulh_24>.8h, v<radix16_input_19>.8h, v<load_hi_22>.8h
    mls v<mul_23>.8h, v<sqrdmulh_24>.8h, v28.8h
    ldr q<radix16_input_25>, [x2, #64]
    ushr v<quotient_26>.8h, v<radix16_input_25>.8h, #13
    mls v<radix16_input_25>.8h, v<quotient_26>.8h, v28.8h
    ldp q<load_lo_27>, q<load_hi_28>, [x4, #128]
    mul v<mul_29>.8h, v<radix16_input_25>.8h, v<load_lo_27>.8h
    sqrdmulh v<sqrdmulh_30>.8h, v<radix16_input_25>.8h, v<load_hi_28>.8h
    mls v<mul_29>.8h, v<sqrdmulh_30>.8h, v28.8h
    ldr q<radix16_input_31>, [x2, #80]
    ushr v<quotient_32>.8h, v<radix16_input_31>.8h, #13
    mls v<radix16_input_31>.8h, v<quotient_32>.8h, v28.8h
    ldp q<load_lo_33>, q<load_hi_34>, [x4, #160]
    mul v<mul_35>.8h, v<radix16_input_31>.8h, v<load_lo_33>.8h
    sqrdmulh v<sqrdmulh_36>.8h, v<radix16_input_31>.8h, v<load_hi_34>.8h
    mls v<mul_35>.8h, v<sqrdmulh_36>.8h, v28.8h
    ldr q<radix16_input_37>, [x2, #96]
    ushr v<quotient_38>.8h, v<radix16_input_37>.8h, #13
    mls v<radix16_input_37>.8h, v<quotient_38>.8h, v28.8h
    ldp q<load_lo_39>, q<load_hi_40>, [x4, #192]
    mul v<mul_41>.8h, v<radix16_input_37>.8h, v<load_lo_39>.8h
    sqrdmulh v<sqrdmulh_42>.8h, v<radix16_input_37>.8h, v<load_hi_40>.8h
    mls v<mul_41>.8h, v<sqrdmulh_42>.8h, v28.8h
    ldr q<radix16_input_43>, [x2, #112]
    ushr v<quotient_44>.8h, v<radix16_input_43>.8h, #13
    mls v<radix16_input_43>.8h, v<quotient_44>.8h, v28.8h
    ldp q<load_lo_45>, q<load_hi_46>, [x4, #224]
    mul v<mul_47>.8h, v<radix16_input_43>.8h, v<load_lo_45>.8h
    sqrdmulh v<sqrdmulh_48>.8h, v<radix16_input_43>.8h, v<load_hi_46>.8h
    mls v<mul_47>.8h, v<sqrdmulh_48>.8h, v28.8h
    ldp q<load_lo_49>, q<load_hi_50>, [x4, #256]
    add v<add_51>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    sub v<sub_52>.8h, v<radix16_input_1>.8h, v<radix16_input_25>.8h
    mul v<mul_53>.8h, v<sub_52>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_54>.8h, v<sub_52>.8h, v<load_hi_50>.8h
    mls v<mul_53>.8h, v<sqrdmulh_54>.8h, v28.8h
    add v<add_55>.8h, v<mul_5>.8h, v<mul_29>.8h
    sub v<sub_56>.8h, v<mul_5>.8h, v<mul_29>.8h
    mul v<mul_57>.8h, v<sub_56>.8h, v<load_lo_49>.8h
    sqrdmulh v<sqrdmulh_58>.8h, v<sub_56>.8h, v<load_hi_50>.8h
    mls v<mul_57>.8h, v<sqrdmulh_58>.8h, v28.8h
    ldp q<load_lo_59>, q<load_hi_60>, [x4, #288]
    add v<add_61>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    sub v<sub_62>.8h, v<radix16_input_7>.8h, v<radix16_input_31>.8h
    mul v<mul_63>.8h, v<sub_62>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_64>.8h, v<sub_62>.8h, v<load_hi_60>.8h
    mls v<mul_63>.8h, v<sqrdmulh_64>.8h, v28.8h
    add v<add_65>.8h, v<mul_11>.8h, v<mul_35>.8h
    sub v<sub_66>.8h, v<mul_11>.8h, v<mul_35>.8h
    mul v<mul_67>.8h, v<sub_66>.8h, v<load_lo_59>.8h
    sqrdmulh v<sqrdmulh_68>.8h, v<sub_66>.8h, v<load_hi_60>.8h
    mls v<mul_67>.8h, v<sqrdmulh_68>.8h, v28.8h
    ldp q<load_lo_69>, q<load_hi_70>, [x4, #320]
    add v<add_71>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    sub v<sub_72>.8h, v<radix16_input_13>.8h, v<radix16_input_37>.8h
    mul v<mul_73>.8h, v<sub_72>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_74>.8h, v<sub_72>.8h, v<load_hi_70>.8h
    mls v<mul_73>.8h, v<sqrdmulh_74>.8h, v28.8h
    add v<add_75>.8h, v<mul_17>.8h, v<mul_41>.8h
    sub v<sub_76>.8h, v<mul_17>.8h, v<mul_41>.8h
    mul v<mul_77>.8h, v<sub_76>.8h, v<load_lo_69>.8h
    sqrdmulh v<sqrdmulh_78>.8h, v<sub_76>.8h, v<load_hi_70>.8h
    mls v<mul_77>.8h, v<sqrdmulh_78>.8h, v28.8h
    ldp q<load_lo_79>, q<load_hi_80>, [x4, #352]
    add v<add_81>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    sub v<sub_82>.8h, v<radix16_input_19>.8h, v<radix16_input_43>.8h
    mul v<mul_83>.8h, v<sub_82>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_84>.8h, v<sub_82>.8h, v<load_hi_80>.8h
    mls v<mul_83>.8h, v<sqrdmulh_84>.8h, v28.8h
    add v<add_85>.8h, v<mul_23>.8h, v<mul_47>.8h
    sub v<sub_86>.8h, v<mul_23>.8h, v<mul_47>.8h
    mul v<mul_87>.8h, v<sub_86>.8h, v<load_lo_79>.8h
    sqrdmulh v<sqrdmulh_88>.8h, v<sub_86>.8h, v<load_hi_80>.8h
    mls v<mul_87>.8h, v<sqrdmulh_88>.8h, v28.8h
    ldp q<load_lo_89>, q<load_hi_90>, [x4, #384]
    srshr v<quotient_91>.8h, v<add_51>.8h, #13
    mls v<add_51>.8h, v<quotient_91>.8h, v28.8h
    add v<add_92>.8h, v<add_51>.8h, v<add_71>.8h
    sub v<sub_93>.8h, v<add_51>.8h, v<add_71>.8h
    mul v<mul_94>.8h, v<sub_93>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_95>.8h, v<sub_93>.8h, v<load_hi_90>.8h
    mls v<mul_94>.8h, v<sqrdmulh_95>.8h, v28.8h
    add v<add_96>.8h, v<mul_53>.8h, v<mul_73>.8h
    sub v<sub_97>.8h, v<mul_53>.8h, v<mul_73>.8h
    mul v<mul_98>.8h, v<sub_97>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_99>.8h, v<sub_97>.8h, v<load_hi_90>.8h
    mls v<mul_98>.8h, v<sqrdmulh_99>.8h, v28.8h
    add v<add_100>.8h, v<add_55>.8h, v<add_75>.8h
    sub v<sub_101>.8h, v<add_55>.8h, v<add_75>.8h
    mul v<mul_102>.8h, v<sub_101>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_103>.8h, v<sub_101>.8h, v<load_hi_90>.8h
    mls v<mul_102>.8h, v<sqrdmulh_103>.8h, v28.8h
    add v<add_104>.8h, v<mul_57>.8h, v<mul_77>.8h
    sub v<sub_105>.8h, v<mul_57>.8h, v<mul_77>.8h
    mul v<mul_106>.8h, v<sub_105>.8h, v<load_lo_89>.8h
    sqrdmulh v<sqrdmulh_107>.8h, v<sub_105>.8h, v<load_hi_90>.8h
    mls v<mul_106>.8h, v<sqrdmulh_107>.8h, v28.8h
    ldp q<load_lo_108>, q<load_hi_109>, [x4, #416]
    srshr v<quotient_110>.8h, v<add_61>.8h, #13
    mls v<add_61>.8h, v<quotient_110>.8h, v28.8h
    add v<add_111>.8h, v<add_61>.8h, v<add_81>.8h
    sub v<sub_112>.8h, v<add_61>.8h, v<add_81>.8h
    mul v<mul_113>.8h, v<sub_112>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_114>.8h, v<sub_112>.8h, v<load_hi_109>.8h
    mls v<mul_113>.8h, v<sqrdmulh_114>.8h, v28.8h
    add v<add_115>.8h, v<mul_63>.8h, v<mul_83>.8h
    sub v<sub_116>.8h, v<mul_63>.8h, v<mul_83>.8h
    mul v<mul_117>.8h, v<sub_116>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_118>.8h, v<sub_116>.8h, v<load_hi_109>.8h
    mls v<mul_117>.8h, v<sqrdmulh_118>.8h, v28.8h
    add v<add_119>.8h, v<add_65>.8h, v<add_85>.8h
    sub v<sub_120>.8h, v<add_65>.8h, v<add_85>.8h
    mul v<mul_121>.8h, v<sub_120>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_122>.8h, v<sub_120>.8h, v<load_hi_109>.8h
    mls v<mul_121>.8h, v<sqrdmulh_122>.8h, v28.8h
    add v<add_123>.8h, v<mul_67>.8h, v<mul_87>.8h
    sub v<sub_124>.8h, v<mul_67>.8h, v<mul_87>.8h
    mul v<mul_125>.8h, v<sub_124>.8h, v<load_lo_108>.8h
    sqrdmulh v<sqrdmulh_126>.8h, v<sub_124>.8h, v<load_hi_109>.8h
    mls v<mul_125>.8h, v<sqrdmulh_126>.8h, v28.8h
    ldp q<load_lo_127>, q<load_hi_128>, [x4, #448]
    srshr v<quotient_129>.8h, v<add_92>.8h, #13
    mls v<add_92>.8h, v<quotient_129>.8h, v28.8h
    add v<add_130>.8h, v<add_92>.8h, v<add_111>.8h
    sub v<sub_131>.8h, v<add_92>.8h, v<add_111>.8h
    mul v<mul_132>.8h, v<sub_131>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_133>.8h, v<sub_131>.8h, v<load_hi_128>.8h
    mls v<mul_132>.8h, v<sqrdmulh_133>.8h, v28.8h
    add v<add_134>.8h, v<mul_94>.8h, v<mul_113>.8h
    sub v<sub_135>.8h, v<mul_94>.8h, v<mul_113>.8h
    mul v<mul_136>.8h, v<sub_135>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_137>.8h, v<sub_135>.8h, v<load_hi_128>.8h
    mls v<mul_136>.8h, v<sqrdmulh_137>.8h, v28.8h
    add v<add_138>.8h, v<add_96>.8h, v<add_115>.8h
    sub v<sub_139>.8h, v<add_96>.8h, v<add_115>.8h
    mul v<mul_140>.8h, v<sub_139>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_141>.8h, v<sub_139>.8h, v<load_hi_128>.8h
    mls v<mul_140>.8h, v<sqrdmulh_141>.8h, v28.8h
    add v<add_142>.8h, v<mul_98>.8h, v<mul_117>.8h
    sub v<sub_143>.8h, v<mul_98>.8h, v<mul_117>.8h
    mul v<mul_144>.8h, v<sub_143>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_145>.8h, v<sub_143>.8h, v<load_hi_128>.8h
    mls v<mul_144>.8h, v<sqrdmulh_145>.8h, v28.8h
    srshr v<quotient_146>.8h, v<add_100>.8h, #13
    mls v<add_100>.8h, v<quotient_146>.8h, v28.8h
    add v<add_147>.8h, v<add_100>.8h, v<add_119>.8h
    sub v<sub_148>.8h, v<add_100>.8h, v<add_119>.8h
    mul v<mul_149>.8h, v<sub_148>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_150>.8h, v<sub_148>.8h, v<load_hi_128>.8h
    mls v<mul_149>.8h, v<sqrdmulh_150>.8h, v28.8h
    add v<add_151>.8h, v<mul_102>.8h, v<mul_121>.8h
    sub v<sub_152>.8h, v<mul_102>.8h, v<mul_121>.8h
    mul v<mul_153>.8h, v<sub_152>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_154>.8h, v<sub_152>.8h, v<load_hi_128>.8h
    mls v<mul_153>.8h, v<sqrdmulh_154>.8h, v28.8h
    add v<add_155>.8h, v<add_104>.8h, v<add_123>.8h
    sub v<sub_156>.8h, v<add_104>.8h, v<add_123>.8h
    mul v<mul_157>.8h, v<sub_156>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_158>.8h, v<sub_156>.8h, v<load_hi_128>.8h
    mls v<mul_157>.8h, v<sqrdmulh_158>.8h, v28.8h
    add v<add_159>.8h, v<mul_106>.8h, v<mul_125>.8h
    sub v<sub_160>.8h, v<mul_106>.8h, v<mul_125>.8h
    mul v<mul_161>.8h, v<sub_160>.8h, v<load_lo_127>.8h
    sqrdmulh v<sqrdmulh_162>.8h, v<sub_160>.8h, v<load_hi_128>.8h
    mls v<mul_161>.8h, v<sqrdmulh_162>.8h, v28.8h
    zip1 v<zip1_163>.2d, v<add_130>.2d, v<mul_132>.2d
    zip2 v<zip2_164>.2d, v<add_130>.2d, v<mul_132>.2d
    ldp q<load_lo_165>, q<load_hi_166>, [x4, #480]
    srshr v<quotient_167>.8h, v<zip1_163>.8h, #13
    mls v<zip1_163>.8h, v<quotient_167>.8h, v28.8h
    srshr v<quotient_168>.8h, v<zip2_164>.8h, #13
    mls v<zip2_164>.8h, v<quotient_168>.8h, v28.8h
    add v<add_169>.8h, v<zip1_163>.8h, v<zip2_164>.8h
    sub v<sub_170>.8h, v<zip1_163>.8h, v<zip2_164>.8h
    mul v<mul_171>.8h, v<sub_170>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_172>.8h, v<sub_170>.8h, v<load_hi_166>.8h
    mls v<mul_171>.8h, v<sqrdmulh_172>.8h, v28.8h
    uzp1 v<uzp1_173>.4s, v<add_169>.4s, v<mul_171>.4s
    uzp2 v<uzp2_174>.4s, v<add_169>.4s, v<mul_171>.4s
    ldp q<load_lo_175>, q<load_hi_176>, [x4, #512]
    add v<add_177>.8h, v<uzp1_173>.8h, v<uzp2_174>.8h
    sub v<sub_178>.8h, v<uzp1_173>.8h, v<uzp2_174>.8h
    mul v<mul_179>.8h, v<sub_178>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_180>.8h, v<sub_178>.8h, v<load_hi_176>.8h
    mls v<mul_179>.8h, v<sqrdmulh_180>.8h, v28.8h
    uzp1 v<uzp1_181>.8h, v<add_177>.8h, v<mul_179>.8h
    uzp2 v<uzp2_182>.8h, v<add_177>.8h, v<mul_179>.8h
    srshr v<quotient_183>.8h, v<uzp1_181>.8h, #13
    mls v<uzp1_181>.8h, v<quotient_183>.8h, v28.8h
    add v<add_184>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    sub v<sub_185>.8h, v<uzp1_181>.8h, v<uzp2_182>.8h
    stp q<add_184>, q<sub_185>, [x8, #0]
    zip1 v<zip1_186>.2d, v<add_134>.2d, v<mul_136>.2d
    zip2 v<zip2_187>.2d, v<add_134>.2d, v<mul_136>.2d
    add v<add_188>.8h, v<zip1_186>.8h, v<zip2_187>.8h
    sub v<sub_189>.8h, v<zip1_186>.8h, v<zip2_187>.8h
    mul v<mul_190>.8h, v<sub_189>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_191>.8h, v<sub_189>.8h, v<load_hi_166>.8h
    mls v<mul_190>.8h, v<sqrdmulh_191>.8h, v28.8h
    uzp1 v<uzp1_192>.4s, v<add_188>.4s, v<mul_190>.4s
    uzp2 v<uzp2_193>.4s, v<add_188>.4s, v<mul_190>.4s
    srshr v<quotient_194>.8h, v<uzp1_192>.8h, #13
    mls v<uzp1_192>.8h, v<quotient_194>.8h, v28.8h
    add v<add_195>.8h, v<uzp1_192>.8h, v<uzp2_193>.8h
    sub v<sub_196>.8h, v<uzp1_192>.8h, v<uzp2_193>.8h
    mul v<mul_197>.8h, v<sub_196>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_198>.8h, v<sub_196>.8h, v<load_hi_176>.8h
    mls v<mul_197>.8h, v<sqrdmulh_198>.8h, v28.8h
    uzp1 v<uzp1_199>.8h, v<add_195>.8h, v<mul_197>.8h
    uzp2 v<uzp2_200>.8h, v<add_195>.8h, v<mul_197>.8h
    srshr v<quotient_201>.8h, v<uzp1_199>.8h, #13
    mls v<uzp1_199>.8h, v<quotient_201>.8h, v28.8h
    srshr v<quotient_202>.8h, v<uzp2_200>.8h, #13
    mls v<uzp2_200>.8h, v<quotient_202>.8h, v28.8h
    add v<add_203>.8h, v<uzp1_199>.8h, v<uzp2_200>.8h
    sub v<sub_204>.8h, v<uzp1_199>.8h, v<uzp2_200>.8h
    stp q<add_203>, q<sub_204>, [x8, #32]
    zip1 v<zip1_205>.2d, v<add_138>.2d, v<mul_140>.2d
    zip2 v<zip2_206>.2d, v<add_138>.2d, v<mul_140>.2d
    srshr v<quotient_207>.8h, v<zip1_205>.8h, #13
    mls v<zip1_205>.8h, v<quotient_207>.8h, v28.8h
    add v<add_208>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    sub v<sub_209>.8h, v<zip1_205>.8h, v<zip2_206>.8h
    mul v<mul_210>.8h, v<sub_209>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_211>.8h, v<sub_209>.8h, v<load_hi_166>.8h
    mls v<mul_210>.8h, v<sqrdmulh_211>.8h, v28.8h
    uzp1 v<uzp1_212>.4s, v<add_208>.4s, v<mul_210>.4s
    uzp2 v<uzp2_213>.4s, v<add_208>.4s, v<mul_210>.4s
    srshr v<quotient_214>.8h, v<uzp1_212>.8h, #13
    mls v<uzp1_212>.8h, v<quotient_214>.8h, v28.8h
    srshr v<quotient_215>.8h, v<uzp2_213>.8h, #13
    mls v<uzp2_213>.8h, v<quotient_215>.8h, v28.8h
    add v<add_216>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    sub v<sub_217>.8h, v<uzp1_212>.8h, v<uzp2_213>.8h
    mul v<mul_218>.8h, v<sub_217>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_219>.8h, v<sub_217>.8h, v<load_hi_176>.8h
    mls v<mul_218>.8h, v<sqrdmulh_219>.8h, v28.8h
    uzp1 v<uzp1_220>.8h, v<add_216>.8h, v<mul_218>.8h
    uzp2 v<uzp2_221>.8h, v<add_216>.8h, v<mul_218>.8h
    add v<add_222>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    sub v<sub_223>.8h, v<uzp1_220>.8h, v<uzp2_221>.8h
    stp q<add_222>, q<sub_223>, [x8, #64]
    zip1 v<zip1_224>.2d, v<add_142>.2d, v<mul_144>.2d
    zip2 v<zip2_225>.2d, v<add_142>.2d, v<mul_144>.2d
    add v<add_226>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    sub v<sub_227>.8h, v<zip1_224>.8h, v<zip2_225>.8h
    mul v<mul_228>.8h, v<sub_227>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_229>.8h, v<sub_227>.8h, v<load_hi_166>.8h
    mls v<mul_228>.8h, v<sqrdmulh_229>.8h, v28.8h
    uzp1 v<uzp1_230>.4s, v<add_226>.4s, v<mul_228>.4s
    uzp2 v<uzp2_231>.4s, v<add_226>.4s, v<mul_228>.4s
    srshr v<quotient_232>.8h, v<uzp1_230>.8h, #13
    mls v<uzp1_230>.8h, v<quotient_232>.8h, v28.8h
    add v<add_233>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    sub v<sub_234>.8h, v<uzp1_230>.8h, v<uzp2_231>.8h
    mul v<mul_235>.8h, v<sub_234>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_236>.8h, v<sub_234>.8h, v<load_hi_176>.8h
    mls v<mul_235>.8h, v<sqrdmulh_236>.8h, v28.8h
    uzp1 v<uzp1_237>.8h, v<add_233>.8h, v<mul_235>.8h
    uzp2 v<uzp2_238>.8h, v<add_233>.8h, v<mul_235>.8h
    srshr v<quotient_239>.8h, v<uzp1_237>.8h, #13
    mls v<uzp1_237>.8h, v<quotient_239>.8h, v28.8h
    add v<add_240>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    sub v<sub_241>.8h, v<uzp1_237>.8h, v<uzp2_238>.8h
    stp q<add_240>, q<sub_241>, [x8, #96]
    zip1 v<zip1_242>.2d, v<add_147>.2d, v<mul_149>.2d
    zip2 v<zip2_243>.2d, v<add_147>.2d, v<mul_149>.2d
    srshr v<quotient_244>.8h, v<zip1_242>.8h, #13
    mls v<zip1_242>.8h, v<quotient_244>.8h, v28.8h
    add v<add_245>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    sub v<sub_246>.8h, v<zip1_242>.8h, v<zip2_243>.8h
    mul v<mul_247>.8h, v<sub_246>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_248>.8h, v<sub_246>.8h, v<load_hi_166>.8h
    mls v<mul_247>.8h, v<sqrdmulh_248>.8h, v28.8h
    uzp1 v<uzp1_249>.4s, v<add_245>.4s, v<mul_247>.4s
    uzp2 v<uzp2_250>.4s, v<add_245>.4s, v<mul_247>.4s
    srshr v<quotient_251>.8h, v<uzp1_249>.8h, #13
    mls v<uzp1_249>.8h, v<quotient_251>.8h, v28.8h
    srshr v<quotient_252>.8h, v<uzp2_250>.8h, #13
    mls v<uzp2_250>.8h, v<quotient_252>.8h, v28.8h
    add v<add_253>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    sub v<sub_254>.8h, v<uzp1_249>.8h, v<uzp2_250>.8h
    mul v<mul_255>.8h, v<sub_254>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_256>.8h, v<sub_254>.8h, v<load_hi_176>.8h
    mls v<mul_255>.8h, v<sqrdmulh_256>.8h, v28.8h
    uzp1 v<uzp1_257>.8h, v<add_253>.8h, v<mul_255>.8h
    uzp2 v<uzp2_258>.8h, v<add_253>.8h, v<mul_255>.8h
    add v<add_259>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    sub v<sub_260>.8h, v<uzp1_257>.8h, v<uzp2_258>.8h
    stp q<add_259>, q<sub_260>, [x8, #128]
    zip1 v<zip1_261>.2d, v<add_151>.2d, v<mul_153>.2d
    zip2 v<zip2_262>.2d, v<add_151>.2d, v<mul_153>.2d
    add v<add_263>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    sub v<sub_264>.8h, v<zip1_261>.8h, v<zip2_262>.8h
    mul v<mul_265>.8h, v<sub_264>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_266>.8h, v<sub_264>.8h, v<load_hi_166>.8h
    mls v<mul_265>.8h, v<sqrdmulh_266>.8h, v28.8h
    uzp1 v<uzp1_267>.4s, v<add_263>.4s, v<mul_265>.4s
    uzp2 v<uzp2_268>.4s, v<add_263>.4s, v<mul_265>.4s
    srshr v<quotient_269>.8h, v<uzp1_267>.8h, #13
    mls v<uzp1_267>.8h, v<quotient_269>.8h, v28.8h
    add v<add_270>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    sub v<sub_271>.8h, v<uzp1_267>.8h, v<uzp2_268>.8h
    mul v<mul_272>.8h, v<sub_271>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_273>.8h, v<sub_271>.8h, v<load_hi_176>.8h
    mls v<mul_272>.8h, v<sqrdmulh_273>.8h, v28.8h
    uzp1 v<uzp1_274>.8h, v<add_270>.8h, v<mul_272>.8h
    uzp2 v<uzp2_275>.8h, v<add_270>.8h, v<mul_272>.8h
    srshr v<quotient_276>.8h, v<uzp1_274>.8h, #13
    mls v<uzp1_274>.8h, v<quotient_276>.8h, v28.8h
    srshr v<quotient_277>.8h, v<uzp2_275>.8h, #13
    mls v<uzp2_275>.8h, v<quotient_277>.8h, v28.8h
    add v<add_278>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    sub v<sub_279>.8h, v<uzp1_274>.8h, v<uzp2_275>.8h
    stp q<add_278>, q<sub_279>, [x8, #160]
    zip1 v<zip1_280>.2d, v<add_155>.2d, v<mul_157>.2d
    zip2 v<zip2_281>.2d, v<add_155>.2d, v<mul_157>.2d
    srshr v<quotient_282>.8h, v<zip1_280>.8h, #13
    mls v<zip1_280>.8h, v<quotient_282>.8h, v28.8h
    add v<add_283>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    sub v<sub_284>.8h, v<zip1_280>.8h, v<zip2_281>.8h
    mul v<mul_285>.8h, v<sub_284>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_286>.8h, v<sub_284>.8h, v<load_hi_166>.8h
    mls v<mul_285>.8h, v<sqrdmulh_286>.8h, v28.8h
    uzp1 v<uzp1_287>.4s, v<add_283>.4s, v<mul_285>.4s
    uzp2 v<uzp2_288>.4s, v<add_283>.4s, v<mul_285>.4s
    srshr v<quotient_289>.8h, v<uzp1_287>.8h, #13
    mls v<uzp1_287>.8h, v<quotient_289>.8h, v28.8h
    add v<add_290>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    sub v<sub_291>.8h, v<uzp1_287>.8h, v<uzp2_288>.8h
    mul v<mul_292>.8h, v<sub_291>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_293>.8h, v<sub_291>.8h, v<load_hi_176>.8h
    mls v<mul_292>.8h, v<sqrdmulh_293>.8h, v28.8h
    uzp1 v<uzp1_294>.8h, v<add_290>.8h, v<mul_292>.8h
    uzp2 v<uzp2_295>.8h, v<add_290>.8h, v<mul_292>.8h
    srshr v<quotient_296>.8h, v<uzp1_294>.8h, #13
    mls v<uzp1_294>.8h, v<quotient_296>.8h, v28.8h
    srshr v<quotient_297>.8h, v<uzp2_295>.8h, #13
    mls v<uzp2_295>.8h, v<quotient_297>.8h, v28.8h
    add v<add_298>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    sub v<sub_299>.8h, v<uzp1_294>.8h, v<uzp2_295>.8h
    stp q<add_298>, q<sub_299>, [x8, #192]
    zip1 v<zip1_300>.2d, v<add_159>.2d, v<mul_161>.2d
    zip2 v<zip2_301>.2d, v<add_159>.2d, v<mul_161>.2d
    add v<add_302>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    sub v<sub_303>.8h, v<zip1_300>.8h, v<zip2_301>.8h
    mul v<mul_304>.8h, v<sub_303>.8h, v<load_lo_165>.8h
    sqrdmulh v<sqrdmulh_305>.8h, v<sub_303>.8h, v<load_hi_166>.8h
    mls v<mul_304>.8h, v<sqrdmulh_305>.8h, v28.8h
    uzp1 v<uzp1_306>.4s, v<add_302>.4s, v<mul_304>.4s
    uzp2 v<uzp2_307>.4s, v<add_302>.4s, v<mul_304>.4s
    srshr v<quotient_308>.8h, v<uzp1_306>.8h, #13
    mls v<uzp1_306>.8h, v<quotient_308>.8h, v28.8h
    add v<add_309>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    sub v<sub_310>.8h, v<uzp1_306>.8h, v<uzp2_307>.8h
    mul v<mul_311>.8h, v<sub_310>.8h, v<load_lo_175>.8h
    sqrdmulh v<sqrdmulh_312>.8h, v<sub_310>.8h, v<load_hi_176>.8h
    mls v<mul_311>.8h, v<sqrdmulh_312>.8h, v28.8h
    uzp1 v<uzp1_313>.8h, v<add_309>.8h, v<mul_311>.8h
    uzp2 v<uzp2_314>.8h, v<add_309>.8h, v<mul_311>.8h
    srshr v<quotient_315>.8h, v<uzp1_313>.8h, #13
    mls v<uzp1_313>.8h, v<quotient_315>.8h, v28.8h
    add v<add_316>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    sub v<sub_317>.8h, v<uzp1_313>.8h, v<uzp2_314>.8h
    stp q<add_316>, q<sub_317>, [x8, #224]
slothy_zone7_end:

    // Pointwise products and inverse modulo 7937.
slothy_zone8_begin:
    ldr q<left_point_1>, [x3, #0]
    ldr q<right_point_2>, [x8, #0]
    srshr v<quotient_3>.8h, v<right_point_2>.8h, #13
    mls v<right_point_2>.8h, v<quotient_3>.8h, v28.8h
    sqdmulh v<sqdmulh_4>.8h, v<left_point_1>.8h, v<right_point_2>.8h
    mul v<mul_5>.8h, v<right_point_2>.8h, v29.8h
    mul v<mul_6>.8h, v<mul_5>.8h, v<left_point_1>.8h
    sqdmulh v<sqdmulh_7>.8h, v<mul_6>.8h, v28.8h
    sub v<sub_8>.8h, v<sqdmulh_4>.8h, v<sqdmulh_7>.8h
    sshr v<point_product_9>.8h, v<sub_8>.8h, #1
    ldr q<left_point_10>, [x3, #16]
    ldr q<right_point_11>, [x8, #16]
    srshr v<quotient_12>.8h, v<right_point_11>.8h, #13
    mls v<right_point_11>.8h, v<quotient_12>.8h, v28.8h
    sqdmulh v<sqdmulh_13>.8h, v<left_point_10>.8h, v<right_point_11>.8h
    mul v<mul_14>.8h, v<right_point_11>.8h, v29.8h
    mul v<mul_15>.8h, v<mul_14>.8h, v<left_point_10>.8h
    sqdmulh v<sqdmulh_16>.8h, v<mul_15>.8h, v28.8h
    sub v<sub_17>.8h, v<sqdmulh_13>.8h, v<sqdmulh_16>.8h
    sshr v<point_product_18>.8h, v<sub_17>.8h, #1
    ldr q<left_point_19>, [x3, #32]
    ldr q<right_point_20>, [x8, #32]
    sqdmulh v<sqdmulh_21>.8h, v<left_point_19>.8h, v<right_point_20>.8h
    mul v<mul_22>.8h, v<right_point_20>.8h, v29.8h
    mul v<mul_23>.8h, v<mul_22>.8h, v<left_point_19>.8h
    sqdmulh v<sqdmulh_24>.8h, v<mul_23>.8h, v28.8h
    sub v<sub_25>.8h, v<sqdmulh_21>.8h, v<sqdmulh_24>.8h
    sshr v<point_product_26>.8h, v<sub_25>.8h, #1
    ldr q<left_point_27>, [x3, #48]
    ldr q<right_point_28>, [x8, #48]
    sqdmulh v<sqdmulh_29>.8h, v<left_point_27>.8h, v<right_point_28>.8h
    mul v<mul_30>.8h, v<right_point_28>.8h, v29.8h
    mul v<mul_31>.8h, v<mul_30>.8h, v<left_point_27>.8h
    sqdmulh v<sqdmulh_32>.8h, v<mul_31>.8h, v28.8h
    sub v<sub_33>.8h, v<sqdmulh_29>.8h, v<sqdmulh_32>.8h
    sshr v<point_product_34>.8h, v<sub_33>.8h, #1
    ldr q<left_point_35>, [x3, #64]
    ldr q<right_point_36>, [x8, #64]
    srshr v<quotient_37>.8h, v<right_point_36>.8h, #13
    mls v<right_point_36>.8h, v<quotient_37>.8h, v28.8h
    sqdmulh v<sqdmulh_38>.8h, v<left_point_35>.8h, v<right_point_36>.8h
    mul v<mul_39>.8h, v<right_point_36>.8h, v29.8h
    mul v<mul_40>.8h, v<mul_39>.8h, v<left_point_35>.8h
    sqdmulh v<sqdmulh_41>.8h, v<mul_40>.8h, v28.8h
    sub v<sub_42>.8h, v<sqdmulh_38>.8h, v<sqdmulh_41>.8h
    sshr v<point_product_43>.8h, v<sub_42>.8h, #1
    ldr q<left_point_44>, [x3, #80]
    ldr q<right_point_45>, [x8, #80]
    srshr v<quotient_46>.8h, v<right_point_45>.8h, #13
    mls v<right_point_45>.8h, v<quotient_46>.8h, v28.8h
    sqdmulh v<sqdmulh_47>.8h, v<left_point_44>.8h, v<right_point_45>.8h
    mul v<mul_48>.8h, v<right_point_45>.8h, v29.8h
    mul v<mul_49>.8h, v<mul_48>.8h, v<left_point_44>.8h
    sqdmulh v<sqdmulh_50>.8h, v<mul_49>.8h, v28.8h
    sub v<sub_51>.8h, v<sqdmulh_47>.8h, v<sqdmulh_50>.8h
    sshr v<point_product_52>.8h, v<sub_51>.8h, #1
    ldr q<left_point_53>, [x3, #96]
    ldr q<right_point_54>, [x8, #96]
    srshr v<quotient_55>.8h, v<right_point_54>.8h, #13
    mls v<right_point_54>.8h, v<quotient_55>.8h, v28.8h
    sqdmulh v<sqdmulh_56>.8h, v<left_point_53>.8h, v<right_point_54>.8h
    mul v<mul_57>.8h, v<right_point_54>.8h, v29.8h
    mul v<mul_58>.8h, v<mul_57>.8h, v<left_point_53>.8h
    sqdmulh v<sqdmulh_59>.8h, v<mul_58>.8h, v28.8h
    sub v<sub_60>.8h, v<sqdmulh_56>.8h, v<sqdmulh_59>.8h
    sshr v<point_product_61>.8h, v<sub_60>.8h, #1
    ldr q<left_point_62>, [x3, #112]
    ldr q<right_point_63>, [x8, #112]
    srshr v<quotient_64>.8h, v<right_point_63>.8h, #13
    mls v<right_point_63>.8h, v<quotient_64>.8h, v28.8h
    sqdmulh v<sqdmulh_65>.8h, v<left_point_62>.8h, v<right_point_63>.8h
    mul v<mul_66>.8h, v<right_point_63>.8h, v29.8h
    mul v<mul_67>.8h, v<mul_66>.8h, v<left_point_62>.8h
    sqdmulh v<sqdmulh_68>.8h, v<mul_67>.8h, v28.8h
    sub v<sub_69>.8h, v<sqdmulh_65>.8h, v<sqdmulh_68>.8h
    sshr v<point_product_70>.8h, v<sub_69>.8h, #1
    ldr q<left_point_71>, [x3, #128]
    ldr q<right_point_72>, [x8, #128]
    srshr v<quotient_73>.8h, v<right_point_72>.8h, #13
    mls v<right_point_72>.8h, v<quotient_73>.8h, v28.8h
    sqdmulh v<sqdmulh_74>.8h, v<left_point_71>.8h, v<right_point_72>.8h
    mul v<mul_75>.8h, v<right_point_72>.8h, v29.8h
    mul v<mul_76>.8h, v<mul_75>.8h, v<left_point_71>.8h
    sqdmulh v<sqdmulh_77>.8h, v<mul_76>.8h, v28.8h
    sub v<sub_78>.8h, v<sqdmulh_74>.8h, v<sqdmulh_77>.8h
    sshr v<point_product_79>.8h, v<sub_78>.8h, #1
    ldr q<left_point_80>, [x3, #144]
    ldr q<right_point_81>, [x8, #144]
    srshr v<quotient_82>.8h, v<right_point_81>.8h, #13
    mls v<right_point_81>.8h, v<quotient_82>.8h, v28.8h
    sqdmulh v<sqdmulh_83>.8h, v<left_point_80>.8h, v<right_point_81>.8h
    mul v<mul_84>.8h, v<right_point_81>.8h, v29.8h
    mul v<mul_85>.8h, v<mul_84>.8h, v<left_point_80>.8h
    sqdmulh v<sqdmulh_86>.8h, v<mul_85>.8h, v28.8h
    sub v<sub_87>.8h, v<sqdmulh_83>.8h, v<sqdmulh_86>.8h
    sshr v<point_product_88>.8h, v<sub_87>.8h, #1
    ldr q<left_point_89>, [x3, #160]
    ldr q<right_point_90>, [x8, #160]
    sqdmulh v<sqdmulh_91>.8h, v<left_point_89>.8h, v<right_point_90>.8h
    mul v<mul_92>.8h, v<right_point_90>.8h, v29.8h
    mul v<mul_93>.8h, v<mul_92>.8h, v<left_point_89>.8h
    sqdmulh v<sqdmulh_94>.8h, v<mul_93>.8h, v28.8h
    sub v<sub_95>.8h, v<sqdmulh_91>.8h, v<sqdmulh_94>.8h
    sshr v<point_product_96>.8h, v<sub_95>.8h, #1
    ldr q<left_point_97>, [x3, #176]
    ldr q<right_point_98>, [x8, #176]
    sqdmulh v<sqdmulh_99>.8h, v<left_point_97>.8h, v<right_point_98>.8h
    mul v<mul_100>.8h, v<right_point_98>.8h, v29.8h
    mul v<mul_101>.8h, v<mul_100>.8h, v<left_point_97>.8h
    sqdmulh v<sqdmulh_102>.8h, v<mul_101>.8h, v28.8h
    sub v<sub_103>.8h, v<sqdmulh_99>.8h, v<sqdmulh_102>.8h
    sshr v<point_product_104>.8h, v<sub_103>.8h, #1
    ldr q<left_point_105>, [x3, #192]
    ldr q<right_point_106>, [x8, #192]
    sqdmulh v<sqdmulh_107>.8h, v<left_point_105>.8h, v<right_point_106>.8h
    mul v<mul_108>.8h, v<right_point_106>.8h, v29.8h
    mul v<mul_109>.8h, v<mul_108>.8h, v<left_point_105>.8h
    sqdmulh v<sqdmulh_110>.8h, v<mul_109>.8h, v28.8h
    sub v<sub_111>.8h, v<sqdmulh_107>.8h, v<sqdmulh_110>.8h
    sshr v<point_product_112>.8h, v<sub_111>.8h, #1
    ldr q<left_point_113>, [x3, #208]
    ldr q<right_point_114>, [x8, #208]
    sqdmulh v<sqdmulh_115>.8h, v<left_point_113>.8h, v<right_point_114>.8h
    mul v<mul_116>.8h, v<right_point_114>.8h, v29.8h
    mul v<mul_117>.8h, v<mul_116>.8h, v<left_point_113>.8h
    sqdmulh v<sqdmulh_118>.8h, v<mul_117>.8h, v28.8h
    sub v<sub_119>.8h, v<sqdmulh_115>.8h, v<sqdmulh_118>.8h
    sshr v<point_product_120>.8h, v<sub_119>.8h, #1
    ldr q<left_point_121>, [x3, #224]
    ldr q<right_point_122>, [x8, #224]
    srshr v<quotient_123>.8h, v<right_point_122>.8h, #13
    mls v<right_point_122>.8h, v<quotient_123>.8h, v28.8h
    sqdmulh v<sqdmulh_124>.8h, v<left_point_121>.8h, v<right_point_122>.8h
    mul v<mul_125>.8h, v<right_point_122>.8h, v29.8h
    mul v<mul_126>.8h, v<mul_125>.8h, v<left_point_121>.8h
    sqdmulh v<sqdmulh_127>.8h, v<mul_126>.8h, v28.8h
    sub v<sub_128>.8h, v<sqdmulh_124>.8h, v<sqdmulh_127>.8h
    sshr v<point_product_129>.8h, v<sub_128>.8h, #1
    ldr q<left_point_130>, [x3, #240]
    ldr q<right_point_131>, [x8, #240]
    srshr v<quotient_132>.8h, v<right_point_131>.8h, #13
    mls v<right_point_131>.8h, v<quotient_132>.8h, v28.8h
    sqdmulh v<sqdmulh_133>.8h, v<left_point_130>.8h, v<right_point_131>.8h
    mul v<mul_134>.8h, v<right_point_131>.8h, v29.8h
    mul v<mul_135>.8h, v<mul_134>.8h, v<left_point_130>.8h
    sqdmulh v<sqdmulh_136>.8h, v<mul_135>.8h, v28.8h
    sub v<sub_137>.8h, v<sqdmulh_133>.8h, v<sqdmulh_136>.8h
    sshr v<point_product_138>.8h, v<sub_137>.8h, #1
    add v<add_139>.8h, v<point_product_9>.8h, v<point_product_18>.8h
    sub v<sub_140>.8h, v<point_product_9>.8h, v<point_product_18>.8h
    zip1 v<zip1_141>.8h, v<add_139>.8h, v<sub_140>.8h
    zip2 v<zip2_142>.8h, v<add_139>.8h, v<sub_140>.8h
    ldp q<load_lo_143>, q<load_hi_144>, [x6, #512]
    mul v<mul_145>.8h, v<zip2_142>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_146>.8h, v<zip2_142>.8h, v<load_hi_144>.8h
    mls v<mul_145>.8h, v<sqrdmulh_146>.8h, v28.8h
    add v<add_147>.8h, v<zip1_141>.8h, v<mul_145>.8h
    sub v<sub_148>.8h, v<zip1_141>.8h, v<mul_145>.8h
    zip1 v<zip1_149>.4s, v<add_147>.4s, v<sub_148>.4s
    zip2 v<zip2_150>.4s, v<add_147>.4s, v<sub_148>.4s
    ldp q<load_lo_151>, q<load_hi_152>, [x6, #480]
    mul v<mul_153>.8h, v<zip2_150>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_154>.8h, v<zip2_150>.8h, v<load_hi_152>.8h
    mls v<mul_153>.8h, v<sqrdmulh_154>.8h, v28.8h
    add v<add_155>.8h, v<zip1_149>.8h, v<mul_153>.8h
    sub v<sub_156>.8h, v<zip1_149>.8h, v<mul_153>.8h
    zip1 v<zip1_157>.2d, v<add_155>.2d, v<sub_156>.2d
    zip2 v<zip2_158>.2d, v<add_155>.2d, v<sub_156>.2d
    add v<add_159>.8h, v<point_product_26>.8h, v<point_product_34>.8h
    sub v<sub_160>.8h, v<point_product_26>.8h, v<point_product_34>.8h
    zip1 v<zip1_161>.8h, v<add_159>.8h, v<sub_160>.8h
    zip2 v<zip2_162>.8h, v<add_159>.8h, v<sub_160>.8h
    mul v<mul_163>.8h, v<zip2_162>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_164>.8h, v<zip2_162>.8h, v<load_hi_144>.8h
    mls v<mul_163>.8h, v<sqrdmulh_164>.8h, v28.8h
    add v<add_165>.8h, v<zip1_161>.8h, v<mul_163>.8h
    sub v<sub_166>.8h, v<zip1_161>.8h, v<mul_163>.8h
    zip1 v<zip1_167>.4s, v<add_165>.4s, v<sub_166>.4s
    zip2 v<zip2_168>.4s, v<add_165>.4s, v<sub_166>.4s
    mul v<mul_169>.8h, v<zip2_168>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_170>.8h, v<zip2_168>.8h, v<load_hi_152>.8h
    mls v<mul_169>.8h, v<sqrdmulh_170>.8h, v28.8h
    add v<add_171>.8h, v<zip1_167>.8h, v<mul_169>.8h
    sub v<sub_172>.8h, v<zip1_167>.8h, v<mul_169>.8h
    zip1 v<zip1_173>.2d, v<add_171>.2d, v<sub_172>.2d
    zip2 v<zip2_174>.2d, v<add_171>.2d, v<sub_172>.2d
    add v<add_175>.8h, v<point_product_43>.8h, v<point_product_52>.8h
    sub v<sub_176>.8h, v<point_product_43>.8h, v<point_product_52>.8h
    zip1 v<zip1_177>.8h, v<add_175>.8h, v<sub_176>.8h
    zip2 v<zip2_178>.8h, v<add_175>.8h, v<sub_176>.8h
    mul v<mul_179>.8h, v<zip2_178>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_180>.8h, v<zip2_178>.8h, v<load_hi_144>.8h
    mls v<mul_179>.8h, v<sqrdmulh_180>.8h, v28.8h
    add v<add_181>.8h, v<zip1_177>.8h, v<mul_179>.8h
    sub v<sub_182>.8h, v<zip1_177>.8h, v<mul_179>.8h
    zip1 v<zip1_183>.4s, v<add_181>.4s, v<sub_182>.4s
    zip2 v<zip2_184>.4s, v<add_181>.4s, v<sub_182>.4s
    mul v<mul_185>.8h, v<zip2_184>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_186>.8h, v<zip2_184>.8h, v<load_hi_152>.8h
    mls v<mul_185>.8h, v<sqrdmulh_186>.8h, v28.8h
    add v<add_187>.8h, v<zip1_183>.8h, v<mul_185>.8h
    sub v<sub_188>.8h, v<zip1_183>.8h, v<mul_185>.8h
    zip1 v<zip1_189>.2d, v<add_187>.2d, v<sub_188>.2d
    zip2 v<zip2_190>.2d, v<add_187>.2d, v<sub_188>.2d
    add v<add_191>.8h, v<point_product_61>.8h, v<point_product_70>.8h
    sub v<sub_192>.8h, v<point_product_61>.8h, v<point_product_70>.8h
    zip1 v<zip1_193>.8h, v<add_191>.8h, v<sub_192>.8h
    zip2 v<zip2_194>.8h, v<add_191>.8h, v<sub_192>.8h
    mul v<mul_195>.8h, v<zip2_194>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_196>.8h, v<zip2_194>.8h, v<load_hi_144>.8h
    mls v<mul_195>.8h, v<sqrdmulh_196>.8h, v28.8h
    add v<add_197>.8h, v<zip1_193>.8h, v<mul_195>.8h
    sub v<sub_198>.8h, v<zip1_193>.8h, v<mul_195>.8h
    zip1 v<zip1_199>.4s, v<add_197>.4s, v<sub_198>.4s
    zip2 v<zip2_200>.4s, v<add_197>.4s, v<sub_198>.4s
    mul v<mul_201>.8h, v<zip2_200>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_202>.8h, v<zip2_200>.8h, v<load_hi_152>.8h
    mls v<mul_201>.8h, v<sqrdmulh_202>.8h, v28.8h
    add v<add_203>.8h, v<zip1_199>.8h, v<mul_201>.8h
    sub v<sub_204>.8h, v<zip1_199>.8h, v<mul_201>.8h
    zip1 v<zip1_205>.2d, v<add_203>.2d, v<sub_204>.2d
    zip2 v<zip2_206>.2d, v<add_203>.2d, v<sub_204>.2d
    add v<add_207>.8h, v<point_product_79>.8h, v<point_product_88>.8h
    sub v<sub_208>.8h, v<point_product_79>.8h, v<point_product_88>.8h
    zip1 v<zip1_209>.8h, v<add_207>.8h, v<sub_208>.8h
    zip2 v<zip2_210>.8h, v<add_207>.8h, v<sub_208>.8h
    mul v<mul_211>.8h, v<zip2_210>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_212>.8h, v<zip2_210>.8h, v<load_hi_144>.8h
    mls v<mul_211>.8h, v<sqrdmulh_212>.8h, v28.8h
    add v<add_213>.8h, v<zip1_209>.8h, v<mul_211>.8h
    sub v<sub_214>.8h, v<zip1_209>.8h, v<mul_211>.8h
    zip1 v<zip1_215>.4s, v<add_213>.4s, v<sub_214>.4s
    zip2 v<zip2_216>.4s, v<add_213>.4s, v<sub_214>.4s
    mul v<mul_217>.8h, v<zip2_216>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_218>.8h, v<zip2_216>.8h, v<load_hi_152>.8h
    mls v<mul_217>.8h, v<sqrdmulh_218>.8h, v28.8h
    add v<add_219>.8h, v<zip1_215>.8h, v<mul_217>.8h
    sub v<sub_220>.8h, v<zip1_215>.8h, v<mul_217>.8h
    zip1 v<zip1_221>.2d, v<add_219>.2d, v<sub_220>.2d
    zip2 v<zip2_222>.2d, v<add_219>.2d, v<sub_220>.2d
    add v<add_223>.8h, v<point_product_96>.8h, v<point_product_104>.8h
    sub v<sub_224>.8h, v<point_product_96>.8h, v<point_product_104>.8h
    zip1 v<zip1_225>.8h, v<add_223>.8h, v<sub_224>.8h
    zip2 v<zip2_226>.8h, v<add_223>.8h, v<sub_224>.8h
    mul v<mul_227>.8h, v<zip2_226>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_228>.8h, v<zip2_226>.8h, v<load_hi_144>.8h
    mls v<mul_227>.8h, v<sqrdmulh_228>.8h, v28.8h
    add v<add_229>.8h, v<zip1_225>.8h, v<mul_227>.8h
    sub v<sub_230>.8h, v<zip1_225>.8h, v<mul_227>.8h
    zip1 v<zip1_231>.4s, v<add_229>.4s, v<sub_230>.4s
    zip2 v<zip2_232>.4s, v<add_229>.4s, v<sub_230>.4s
    mul v<mul_233>.8h, v<zip2_232>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_234>.8h, v<zip2_232>.8h, v<load_hi_152>.8h
    mls v<mul_233>.8h, v<sqrdmulh_234>.8h, v28.8h
    add v<add_235>.8h, v<zip1_231>.8h, v<mul_233>.8h
    sub v<sub_236>.8h, v<zip1_231>.8h, v<mul_233>.8h
    zip1 v<zip1_237>.2d, v<add_235>.2d, v<sub_236>.2d
    zip2 v<zip2_238>.2d, v<add_235>.2d, v<sub_236>.2d
    add v<add_239>.8h, v<point_product_112>.8h, v<point_product_120>.8h
    sub v<sub_240>.8h, v<point_product_112>.8h, v<point_product_120>.8h
    zip1 v<zip1_241>.8h, v<add_239>.8h, v<sub_240>.8h
    zip2 v<zip2_242>.8h, v<add_239>.8h, v<sub_240>.8h
    mul v<mul_243>.8h, v<zip2_242>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_244>.8h, v<zip2_242>.8h, v<load_hi_144>.8h
    mls v<mul_243>.8h, v<sqrdmulh_244>.8h, v28.8h
    add v<add_245>.8h, v<zip1_241>.8h, v<mul_243>.8h
    sub v<sub_246>.8h, v<zip1_241>.8h, v<mul_243>.8h
    zip1 v<zip1_247>.4s, v<add_245>.4s, v<sub_246>.4s
    zip2 v<zip2_248>.4s, v<add_245>.4s, v<sub_246>.4s
    mul v<mul_249>.8h, v<zip2_248>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_250>.8h, v<zip2_248>.8h, v<load_hi_152>.8h
    mls v<mul_249>.8h, v<sqrdmulh_250>.8h, v28.8h
    add v<add_251>.8h, v<zip1_247>.8h, v<mul_249>.8h
    sub v<sub_252>.8h, v<zip1_247>.8h, v<mul_249>.8h
    zip1 v<zip1_253>.2d, v<add_251>.2d, v<sub_252>.2d
    zip2 v<zip2_254>.2d, v<add_251>.2d, v<sub_252>.2d
    add v<add_255>.8h, v<point_product_129>.8h, v<point_product_138>.8h
    sub v<sub_256>.8h, v<point_product_129>.8h, v<point_product_138>.8h
    zip1 v<zip1_257>.8h, v<add_255>.8h, v<sub_256>.8h
    zip2 v<zip2_258>.8h, v<add_255>.8h, v<sub_256>.8h
    mul v<mul_259>.8h, v<zip2_258>.8h, v<load_lo_143>.8h
    sqrdmulh v<sqrdmulh_260>.8h, v<zip2_258>.8h, v<load_hi_144>.8h
    mls v<mul_259>.8h, v<sqrdmulh_260>.8h, v28.8h
    add v<add_261>.8h, v<zip1_257>.8h, v<mul_259>.8h
    sub v<sub_262>.8h, v<zip1_257>.8h, v<mul_259>.8h
    zip1 v<zip1_263>.4s, v<add_261>.4s, v<sub_262>.4s
    zip2 v<zip2_264>.4s, v<add_261>.4s, v<sub_262>.4s
    mul v<mul_265>.8h, v<zip2_264>.8h, v<load_lo_151>.8h
    sqrdmulh v<sqrdmulh_266>.8h, v<zip2_264>.8h, v<load_hi_152>.8h
    mls v<mul_265>.8h, v<sqrdmulh_266>.8h, v28.8h
    add v<add_267>.8h, v<zip1_263>.8h, v<mul_265>.8h
    sub v<sub_268>.8h, v<zip1_263>.8h, v<mul_265>.8h
    zip1 v<zip1_269>.2d, v<add_267>.2d, v<sub_268>.2d
    zip2 v<zip2_270>.2d, v<add_267>.2d, v<sub_268>.2d
    ldp q<load_lo_271>, q<load_hi_272>, [x6, #448]
    mul v<mul_273>.8h, v<zip2_158>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_274>.8h, v<zip2_158>.8h, v<load_hi_272>.8h
    mls v<mul_273>.8h, v<sqrdmulh_274>.8h, v28.8h
    add v<add_275>.8h, v<zip1_157>.8h, v<mul_273>.8h
    sub v<sub_276>.8h, v<zip1_157>.8h, v<mul_273>.8h
    mul v<mul_277>.8h, v<zip2_174>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_278>.8h, v<zip2_174>.8h, v<load_hi_272>.8h
    mls v<mul_277>.8h, v<sqrdmulh_278>.8h, v28.8h
    add v<add_279>.8h, v<zip1_173>.8h, v<mul_277>.8h
    sub v<sub_280>.8h, v<zip1_173>.8h, v<mul_277>.8h
    mul v<mul_281>.8h, v<zip2_190>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_282>.8h, v<zip2_190>.8h, v<load_hi_272>.8h
    mls v<mul_281>.8h, v<sqrdmulh_282>.8h, v28.8h
    add v<add_283>.8h, v<zip1_189>.8h, v<mul_281>.8h
    sub v<sub_284>.8h, v<zip1_189>.8h, v<mul_281>.8h
    mul v<mul_285>.8h, v<zip2_206>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_286>.8h, v<zip2_206>.8h, v<load_hi_272>.8h
    mls v<mul_285>.8h, v<sqrdmulh_286>.8h, v28.8h
    add v<add_287>.8h, v<zip1_205>.8h, v<mul_285>.8h
    sub v<sub_288>.8h, v<zip1_205>.8h, v<mul_285>.8h
    mul v<mul_289>.8h, v<zip2_222>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_290>.8h, v<zip2_222>.8h, v<load_hi_272>.8h
    mls v<mul_289>.8h, v<sqrdmulh_290>.8h, v28.8h
    add v<add_291>.8h, v<zip1_221>.8h, v<mul_289>.8h
    sub v<sub_292>.8h, v<zip1_221>.8h, v<mul_289>.8h
    mul v<mul_293>.8h, v<zip2_238>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_294>.8h, v<zip2_238>.8h, v<load_hi_272>.8h
    mls v<mul_293>.8h, v<sqrdmulh_294>.8h, v28.8h
    add v<add_295>.8h, v<zip1_237>.8h, v<mul_293>.8h
    sub v<sub_296>.8h, v<zip1_237>.8h, v<mul_293>.8h
    mul v<mul_297>.8h, v<zip2_254>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_298>.8h, v<zip2_254>.8h, v<load_hi_272>.8h
    mls v<mul_297>.8h, v<sqrdmulh_298>.8h, v28.8h
    add v<add_299>.8h, v<zip1_253>.8h, v<mul_297>.8h
    sub v<sub_300>.8h, v<zip1_253>.8h, v<mul_297>.8h
    mul v<mul_301>.8h, v<zip2_270>.8h, v<load_lo_271>.8h
    sqrdmulh v<sqrdmulh_302>.8h, v<zip2_270>.8h, v<load_hi_272>.8h
    mls v<mul_301>.8h, v<sqrdmulh_302>.8h, v28.8h
    add v<add_303>.8h, v<zip1_269>.8h, v<mul_301>.8h
    sub v<sub_304>.8h, v<zip1_269>.8h, v<mul_301>.8h
    ldp q<load_lo_305>, q<load_hi_306>, [x6, #384]
    mul v<mul_307>.8h, v<add_279>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_308>.8h, v<add_279>.8h, v<load_hi_306>.8h
    mls v<mul_307>.8h, v<sqrdmulh_308>.8h, v28.8h
    srshr v<quotient_309>.8h, v<add_275>.8h, #13
    mls v<add_275>.8h, v<quotient_309>.8h, v28.8h
    add v<add_310>.8h, v<add_275>.8h, v<mul_307>.8h
    sub v<sub_311>.8h, v<add_275>.8h, v<mul_307>.8h
    mul v<mul_312>.8h, v<add_287>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_313>.8h, v<add_287>.8h, v<load_hi_306>.8h
    mls v<mul_312>.8h, v<sqrdmulh_313>.8h, v28.8h
    srshr v<quotient_314>.8h, v<add_283>.8h, #13
    mls v<add_283>.8h, v<quotient_314>.8h, v28.8h
    add v<add_315>.8h, v<add_283>.8h, v<mul_312>.8h
    sub v<sub_316>.8h, v<add_283>.8h, v<mul_312>.8h
    mul v<mul_317>.8h, v<add_295>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_318>.8h, v<add_295>.8h, v<load_hi_306>.8h
    mls v<mul_317>.8h, v<sqrdmulh_318>.8h, v28.8h
    srshr v<quotient_319>.8h, v<add_291>.8h, #13
    mls v<add_291>.8h, v<quotient_319>.8h, v28.8h
    add v<add_320>.8h, v<add_291>.8h, v<mul_317>.8h
    sub v<sub_321>.8h, v<add_291>.8h, v<mul_317>.8h
    mul v<mul_322>.8h, v<add_303>.8h, v<load_lo_305>.8h
    sqrdmulh v<sqrdmulh_323>.8h, v<add_303>.8h, v<load_hi_306>.8h
    mls v<mul_322>.8h, v<sqrdmulh_323>.8h, v28.8h
    srshr v<quotient_324>.8h, v<add_299>.8h, #13
    mls v<add_299>.8h, v<quotient_324>.8h, v28.8h
    add v<add_325>.8h, v<add_299>.8h, v<mul_322>.8h
    sub v<sub_326>.8h, v<add_299>.8h, v<mul_322>.8h
    ldp q<load_lo_327>, q<load_hi_328>, [x6, #416]
    mul v<mul_329>.8h, v<sub_280>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_330>.8h, v<sub_280>.8h, v<load_hi_328>.8h
    mls v<mul_329>.8h, v<sqrdmulh_330>.8h, v28.8h
    srshr v<quotient_331>.8h, v<sub_276>.8h, #13
    mls v<sub_276>.8h, v<quotient_331>.8h, v28.8h
    add v<add_332>.8h, v<sub_276>.8h, v<mul_329>.8h
    sub v<sub_333>.8h, v<sub_276>.8h, v<mul_329>.8h
    mul v<mul_334>.8h, v<sub_288>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_335>.8h, v<sub_288>.8h, v<load_hi_328>.8h
    mls v<mul_334>.8h, v<sqrdmulh_335>.8h, v28.8h
    srshr v<quotient_336>.8h, v<sub_284>.8h, #13
    mls v<sub_284>.8h, v<quotient_336>.8h, v28.8h
    add v<add_337>.8h, v<sub_284>.8h, v<mul_334>.8h
    sub v<sub_338>.8h, v<sub_284>.8h, v<mul_334>.8h
    mul v<mul_339>.8h, v<sub_296>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_340>.8h, v<sub_296>.8h, v<load_hi_328>.8h
    mls v<mul_339>.8h, v<sqrdmulh_340>.8h, v28.8h
    srshr v<quotient_341>.8h, v<sub_292>.8h, #13
    mls v<sub_292>.8h, v<quotient_341>.8h, v28.8h
    add v<add_342>.8h, v<sub_292>.8h, v<mul_339>.8h
    sub v<sub_343>.8h, v<sub_292>.8h, v<mul_339>.8h
    mul v<mul_344>.8h, v<sub_304>.8h, v<load_lo_327>.8h
    sqrdmulh v<sqrdmulh_345>.8h, v<sub_304>.8h, v<load_hi_328>.8h
    mls v<mul_344>.8h, v<sqrdmulh_345>.8h, v28.8h
    srshr v<quotient_346>.8h, v<sub_300>.8h, #13
    mls v<sub_300>.8h, v<quotient_346>.8h, v28.8h
    add v<add_347>.8h, v<sub_300>.8h, v<mul_344>.8h
    sub v<sub_348>.8h, v<sub_300>.8h, v<mul_344>.8h
    ldp q<load_lo_349>, q<load_hi_350>, [x6, #256]
    mul v<mul_351>.8h, v<add_315>.8h, v<load_lo_349>.8h
    sqrdmulh v<sqrdmulh_352>.8h, v<add_315>.8h, v<load_hi_350>.8h
    mls v<mul_351>.8h, v<sqrdmulh_352>.8h, v28.8h
    add v<add_353>.8h, v<add_310>.8h, v<mul_351>.8h
    sub v<sub_354>.8h, v<add_310>.8h, v<mul_351>.8h
    mul v<mul_355>.8h, v<add_325>.8h, v<load_lo_349>.8h
    sqrdmulh v<sqrdmulh_356>.8h, v<add_325>.8h, v<load_hi_350>.8h
    mls v<mul_355>.8h, v<sqrdmulh_356>.8h, v28.8h
    add v<add_357>.8h, v<add_320>.8h, v<mul_355>.8h
    sub v<sub_358>.8h, v<add_320>.8h, v<mul_355>.8h
    ldp q<load_lo_359>, q<load_hi_360>, [x6, #288]
    mul v<mul_361>.8h, v<add_337>.8h, v<load_lo_359>.8h
    sqrdmulh v<sqrdmulh_362>.8h, v<add_337>.8h, v<load_hi_360>.8h
    mls v<mul_361>.8h, v<sqrdmulh_362>.8h, v28.8h
    add v<add_363>.8h, v<add_332>.8h, v<mul_361>.8h
    sub v<sub_364>.8h, v<add_332>.8h, v<mul_361>.8h
    mul v<mul_365>.8h, v<add_347>.8h, v<load_lo_359>.8h
    sqrdmulh v<sqrdmulh_366>.8h, v<add_347>.8h, v<load_hi_360>.8h
    mls v<mul_365>.8h, v<sqrdmulh_366>.8h, v28.8h
    add v<add_367>.8h, v<add_342>.8h, v<mul_365>.8h
    sub v<sub_368>.8h, v<add_342>.8h, v<mul_365>.8h
    ldp q<load_lo_369>, q<load_hi_370>, [x6, #320]
    mul v<mul_371>.8h, v<sub_316>.8h, v<load_lo_369>.8h
    sqrdmulh v<sqrdmulh_372>.8h, v<sub_316>.8h, v<load_hi_370>.8h
    mls v<mul_371>.8h, v<sqrdmulh_372>.8h, v28.8h
    add v<add_373>.8h, v<sub_311>.8h, v<mul_371>.8h
    sub v<sub_374>.8h, v<sub_311>.8h, v<mul_371>.8h
    mul v<mul_375>.8h, v<sub_326>.8h, v<load_lo_369>.8h
    sqrdmulh v<sqrdmulh_376>.8h, v<sub_326>.8h, v<load_hi_370>.8h
    mls v<mul_375>.8h, v<sqrdmulh_376>.8h, v28.8h
    add v<add_377>.8h, v<sub_321>.8h, v<mul_375>.8h
    sub v<sub_378>.8h, v<sub_321>.8h, v<mul_375>.8h
    ldp q<load_lo_379>, q<load_hi_380>, [x6, #352]
    mul v<mul_381>.8h, v<sub_338>.8h, v<load_lo_379>.8h
    sqrdmulh v<sqrdmulh_382>.8h, v<sub_338>.8h, v<load_hi_380>.8h
    mls v<mul_381>.8h, v<sqrdmulh_382>.8h, v28.8h
    add v<add_383>.8h, v<sub_333>.8h, v<mul_381>.8h
    sub v<sub_384>.8h, v<sub_333>.8h, v<mul_381>.8h
    mul v<mul_385>.8h, v<sub_348>.8h, v<load_lo_379>.8h
    sqrdmulh v<sqrdmulh_386>.8h, v<sub_348>.8h, v<load_hi_380>.8h
    mls v<mul_385>.8h, v<sqrdmulh_386>.8h, v28.8h
    add v<add_387>.8h, v<sub_343>.8h, v<mul_385>.8h
    sub v<sub_388>.8h, v<sub_343>.8h, v<mul_385>.8h
    ldp q<load_lo_389>, q<load_hi_390>, [x6, #0]
    mul v<mul_391>.8h, v<add_357>.8h, v<load_lo_389>.8h
    sqrdmulh v<sqrdmulh_392>.8h, v<add_357>.8h, v<load_hi_390>.8h
    mls v<mul_391>.8h, v<sqrdmulh_392>.8h, v28.8h
    add v<add_393>.8h, v<add_353>.8h, v<mul_391>.8h
    sub v<sub_394>.8h, v<add_353>.8h, v<mul_391>.8h
    ldp q<load_lo_395>, q<load_hi_396>, [x6, #32]
    mul v<mul_397>.8h, v<add_367>.8h, v<load_lo_395>.8h
    sqrdmulh v<sqrdmulh_398>.8h, v<add_367>.8h, v<load_hi_396>.8h
    mls v<mul_397>.8h, v<sqrdmulh_398>.8h, v28.8h
    add v<add_399>.8h, v<add_363>.8h, v<mul_397>.8h
    sub v<sub_400>.8h, v<add_363>.8h, v<mul_397>.8h
    ldp q<load_lo_401>, q<load_hi_402>, [x6, #64]
    mul v<mul_403>.8h, v<add_377>.8h, v<load_lo_401>.8h
    sqrdmulh v<sqrdmulh_404>.8h, v<add_377>.8h, v<load_hi_402>.8h
    mls v<mul_403>.8h, v<sqrdmulh_404>.8h, v28.8h
    add v<add_405>.8h, v<add_373>.8h, v<mul_403>.8h
    sub v<sub_406>.8h, v<add_373>.8h, v<mul_403>.8h
    ldp q<load_lo_407>, q<load_hi_408>, [x6, #96]
    mul v<mul_409>.8h, v<add_387>.8h, v<load_lo_407>.8h
    sqrdmulh v<sqrdmulh_410>.8h, v<add_387>.8h, v<load_hi_408>.8h
    mls v<mul_409>.8h, v<sqrdmulh_410>.8h, v28.8h
    add v<add_411>.8h, v<add_383>.8h, v<mul_409>.8h
    sub v<sub_412>.8h, v<add_383>.8h, v<mul_409>.8h
    ldp q<load_lo_413>, q<load_hi_414>, [x6, #128]
    mul v<mul_415>.8h, v<sub_358>.8h, v<load_lo_413>.8h
    sqrdmulh v<sqrdmulh_416>.8h, v<sub_358>.8h, v<load_hi_414>.8h
    mls v<mul_415>.8h, v<sqrdmulh_416>.8h, v28.8h
    add v<add_417>.8h, v<sub_354>.8h, v<mul_415>.8h
    sub v<sub_418>.8h, v<sub_354>.8h, v<mul_415>.8h
    ldp q<load_lo_419>, q<load_hi_420>, [x6, #160]
    mul v<mul_421>.8h, v<sub_368>.8h, v<load_lo_419>.8h
    sqrdmulh v<sqrdmulh_422>.8h, v<sub_368>.8h, v<load_hi_420>.8h
    mls v<mul_421>.8h, v<sqrdmulh_422>.8h, v28.8h
    add v<add_423>.8h, v<sub_364>.8h, v<mul_421>.8h
    sub v<sub_424>.8h, v<sub_364>.8h, v<mul_421>.8h
    ldp q<load_lo_425>, q<load_hi_426>, [x6, #192]
    mul v<mul_427>.8h, v<sub_378>.8h, v<load_lo_425>.8h
    sqrdmulh v<sqrdmulh_428>.8h, v<sub_378>.8h, v<load_hi_426>.8h
    mls v<mul_427>.8h, v<sqrdmulh_428>.8h, v28.8h
    add v<add_429>.8h, v<sub_374>.8h, v<mul_427>.8h
    sub v<sub_430>.8h, v<sub_374>.8h, v<mul_427>.8h
    ldp q<load_lo_431>, q<load_hi_432>, [x6, #224]
    mul v<mul_433>.8h, v<sub_388>.8h, v<load_lo_431>.8h
    sqrdmulh v<sqrdmulh_434>.8h, v<sub_388>.8h, v<load_hi_432>.8h
    mls v<mul_433>.8h, v<sqrdmulh_434>.8h, v28.8h
    add v<add_435>.8h, v<sub_384>.8h, v<mul_433>.8h
    sub v<sub_436>.8h, v<sub_384>.8h, v<mul_433>.8h
    mul v<mul_437>.8h, v<add_393>.8h, v30.8h
    sqrdmulh v<sqrdmulh_438>.8h, v<add_393>.8h, v31.8h
    mls v<mul_437>.8h, v<sqrdmulh_438>.8h, v28.8h
    sshr v<sign_439>.8h, v<mul_437>.8h, #15
    and v<and_440>.16b, v<sign_439>.16b, v28.16b
    add v<add_441>.8h, v<mul_437>.8h, v<and_440>.8h
    str q<add_441>, [x3, #768]
    mul v<mul_442>.8h, v<add_399>.8h, v30.8h
    sqrdmulh v<sqrdmulh_443>.8h, v<add_399>.8h, v31.8h
    mls v<mul_442>.8h, v<sqrdmulh_443>.8h, v28.8h
    sshr v<sign_444>.8h, v<mul_442>.8h, #15
    and v<and_445>.16b, v<sign_444>.16b, v28.16b
    add v<add_446>.8h, v<mul_442>.8h, v<and_445>.8h
    str q<add_446>, [x3, #784]
    mul v<mul_447>.8h, v<add_405>.8h, v30.8h
    sqrdmulh v<sqrdmulh_448>.8h, v<add_405>.8h, v31.8h
    mls v<mul_447>.8h, v<sqrdmulh_448>.8h, v28.8h
    sshr v<sign_449>.8h, v<mul_447>.8h, #15
    and v<and_450>.16b, v<sign_449>.16b, v28.16b
    add v<add_451>.8h, v<mul_447>.8h, v<and_450>.8h
    str q<add_451>, [x3, #800]
    mul v<mul_452>.8h, v<add_411>.8h, v30.8h
    sqrdmulh v<sqrdmulh_453>.8h, v<add_411>.8h, v31.8h
    mls v<mul_452>.8h, v<sqrdmulh_453>.8h, v28.8h
    sshr v<sign_454>.8h, v<mul_452>.8h, #15
    and v<and_455>.16b, v<sign_454>.16b, v28.16b
    add v<add_456>.8h, v<mul_452>.8h, v<and_455>.8h
    str q<add_456>, [x3, #816]
    mul v<mul_457>.8h, v<add_417>.8h, v30.8h
    sqrdmulh v<sqrdmulh_458>.8h, v<add_417>.8h, v31.8h
    mls v<mul_457>.8h, v<sqrdmulh_458>.8h, v28.8h
    sshr v<sign_459>.8h, v<mul_457>.8h, #15
    and v<and_460>.16b, v<sign_459>.16b, v28.16b
    add v<add_461>.8h, v<mul_457>.8h, v<and_460>.8h
    str q<add_461>, [x3, #832]
    mul v<mul_462>.8h, v<add_423>.8h, v30.8h
    sqrdmulh v<sqrdmulh_463>.8h, v<add_423>.8h, v31.8h
    mls v<mul_462>.8h, v<sqrdmulh_463>.8h, v28.8h
    sshr v<sign_464>.8h, v<mul_462>.8h, #15
    and v<and_465>.16b, v<sign_464>.16b, v28.16b
    add v<add_466>.8h, v<mul_462>.8h, v<and_465>.8h
    str q<add_466>, [x3, #848]
    mul v<mul_467>.8h, v<add_429>.8h, v30.8h
    sqrdmulh v<sqrdmulh_468>.8h, v<add_429>.8h, v31.8h
    mls v<mul_467>.8h, v<sqrdmulh_468>.8h, v28.8h
    sshr v<sign_469>.8h, v<mul_467>.8h, #15
    and v<and_470>.16b, v<sign_469>.16b, v28.16b
    add v<add_471>.8h, v<mul_467>.8h, v<and_470>.8h
    str q<add_471>, [x3, #864]
    mul v<mul_472>.8h, v<add_435>.8h, v30.8h
    sqrdmulh v<sqrdmulh_473>.8h, v<add_435>.8h, v31.8h
    mls v<mul_472>.8h, v<sqrdmulh_473>.8h, v28.8h
    sshr v<sign_474>.8h, v<mul_472>.8h, #15
    and v<and_475>.16b, v<sign_474>.16b, v28.16b
    add v<add_476>.8h, v<mul_472>.8h, v<and_475>.8h
    str q<add_476>, [x3, #880]
    mul v<mul_477>.8h, v<sub_394>.8h, v30.8h
    sqrdmulh v<sqrdmulh_478>.8h, v<sub_394>.8h, v31.8h
    mls v<mul_477>.8h, v<sqrdmulh_478>.8h, v28.8h
    sshr v<sign_479>.8h, v<mul_477>.8h, #15
    and v<and_480>.16b, v<sign_479>.16b, v28.16b
    add v<add_481>.8h, v<mul_477>.8h, v<and_480>.8h
    str q<add_481>, [x3, #896]
    mul v<mul_482>.8h, v<sub_400>.8h, v30.8h
    sqrdmulh v<sqrdmulh_483>.8h, v<sub_400>.8h, v31.8h
    mls v<mul_482>.8h, v<sqrdmulh_483>.8h, v28.8h
    sshr v<sign_484>.8h, v<mul_482>.8h, #15
    and v<and_485>.16b, v<sign_484>.16b, v28.16b
    add v<add_486>.8h, v<mul_482>.8h, v<and_485>.8h
    str q<add_486>, [x3, #912]
    mul v<mul_487>.8h, v<sub_406>.8h, v30.8h
    sqrdmulh v<sqrdmulh_488>.8h, v<sub_406>.8h, v31.8h
    mls v<mul_487>.8h, v<sqrdmulh_488>.8h, v28.8h
    sshr v<sign_489>.8h, v<mul_487>.8h, #15
    and v<and_490>.16b, v<sign_489>.16b, v28.16b
    add v<add_491>.8h, v<mul_487>.8h, v<and_490>.8h
    str q<add_491>, [x3, #928]
    mul v<mul_492>.8h, v<sub_412>.8h, v30.8h
    sqrdmulh v<sqrdmulh_493>.8h, v<sub_412>.8h, v31.8h
    mls v<mul_492>.8h, v<sqrdmulh_493>.8h, v28.8h
    sshr v<sign_494>.8h, v<mul_492>.8h, #15
    and v<and_495>.16b, v<sign_494>.16b, v28.16b
    add v<add_496>.8h, v<mul_492>.8h, v<and_495>.8h
    str q<add_496>, [x3, #944]
    mul v<mul_497>.8h, v<sub_418>.8h, v30.8h
    sqrdmulh v<sqrdmulh_498>.8h, v<sub_418>.8h, v31.8h
    mls v<mul_497>.8h, v<sqrdmulh_498>.8h, v28.8h
    sshr v<sign_499>.8h, v<mul_497>.8h, #15
    and v<and_500>.16b, v<sign_499>.16b, v28.16b
    add v<add_501>.8h, v<mul_497>.8h, v<and_500>.8h
    str q<add_501>, [x3, #960]
    mul v<mul_502>.8h, v<sub_424>.8h, v30.8h
    sqrdmulh v<sqrdmulh_503>.8h, v<sub_424>.8h, v31.8h
    mls v<mul_502>.8h, v<sqrdmulh_503>.8h, v28.8h
    sshr v<sign_504>.8h, v<mul_502>.8h, #15
    and v<and_505>.16b, v<sign_504>.16b, v28.16b
    add v<add_506>.8h, v<mul_502>.8h, v<and_505>.8h
    str q<add_506>, [x3, #976]
    mul v<mul_507>.8h, v<sub_430>.8h, v30.8h
    sqrdmulh v<sqrdmulh_508>.8h, v<sub_430>.8h, v31.8h
    mls v<mul_507>.8h, v<sqrdmulh_508>.8h, v28.8h
    sshr v<sign_509>.8h, v<mul_507>.8h, #15
    and v<and_510>.16b, v<sign_509>.16b, v28.16b
    add v<add_511>.8h, v<mul_507>.8h, v<and_510>.8h
    str q<add_511>, [x3, #992]
    mul v<mul_512>.8h, v<sub_436>.8h, v30.8h
    sqrdmulh v<sqrdmulh_513>.8h, v<sub_436>.8h, v31.8h
    mls v<mul_512>.8h, v<sqrdmulh_513>.8h, v28.8h
    sshr v<sign_514>.8h, v<mul_512>.8h, #15
    and v<and_515>.16b, v<sign_514>.16b, v28.16b
    add v<add_516>.8h, v<mul_512>.8h, v<and_515>.8h
    str q<add_516>, [x3, #1008]
slothy_zone8_end:

    adr x4, .Lmul1024_ntt_crt

    // Reconstruct three narrow residues with two Garner steps.
slothy_zone9_begin:
    ldr q<q0_1>, [x4, #0]
    ldr q<q1_2>, [x4, #16]
    ldr q<q2_3>, [x4, #32]
    ldr q<alpha1_4>, [x4, #48]
    ldr q<reciprocal1_5>, [x4, #64]
    ldr q<alpha2_6>, [x4, #80]
    ldr q<reciprocal2_7>, [x4, #96]
    ldr q<q01_8>, [x4, #112]
    ldr q<pair_shifts_9>, [x4, #128]
    mov x<carry_10>, #0
    ldr d<narrow_residue_11>, [x3, #256]
    uxtl v<wide_residue_12>.4s, v<narrow_residue_11>.4h
    ldr d<narrow_residue_13>, [x3, #512]
    uxtl v<wide_residue_14>.4s, v<narrow_residue_13>.4h
    ldr d<narrow_residue_15>, [x3, #768]
    uxtl v<wide_residue_16>.4s, v<narrow_residue_15>.4h
    sub v<sub_17>.4s, v<wide_residue_14>.4s, v<wide_residue_12>.4s
    mul v<mul_18>.4s, v<sub_17>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_19>.4s, v<sub_17>.4s, v<reciprocal1_5>.4s
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v<q1_2>.4s
    sshr v<sign_20>.4s, v<mul_18>.4s, #31
    and v<and_21>.16b, v<sign_20>.16b, v<q1_2>.16b
    add v<add_22>.4s, v<mul_18>.4s, v<and_21>.4s
    mla v<wide_residue_12>.4s, v<add_22>.4s, v<q0_1>.4s
    sub v<sub_23>.4s, v<wide_residue_16>.4s, v<wide_residue_12>.4s
    mul v<mul_24>.4s, v<sub_23>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_23>.4s, v<reciprocal2_7>.4s
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v<q2_3>.4s
    sshr v<sign_26>.4s, v<mul_24>.4s, #31
    and v<and_27>.16b, v<sign_26>.16b, v<q2_3>.16b
    add v<add_28>.4s, v<mul_24>.4s, v<and_27>.4s
    ext v<residue_high_29>.16b, v<wide_residue_12>.16b, v<wide_residue_12>.16b, #8
    uxtl v<low_coefficients_30>.2d, v<wide_residue_12>.2s
    uxtl v<high_coefficients_31>.2d, v<residue_high_29>.2s
    umlal v<low_coefficients_30>.2d, v<add_28>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_31>.2d, v<add_28>.4s, v<q01_8>.4s
    ushl v<ushl_32>.2d, v<low_coefficients_30>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_33>.2d, v<high_coefficients_31>.2d, v<pair_shifts_9>.2d
    addp v<addp_34>.2d, v<ushl_32>.2d, v<ushl_33>.2d
    umov x<low_group_35>, v<addp_34>.d[0]
    umov x<high_group_36>, v<addp_34>.d[1]
    add x<low_group_35>, x<low_group_35>, x<carry_10>
    add x<high_group_36>, x<high_group_36>, x<low_group_35>, lsr #32
    lsr x<carry_10>, x<high_group_36>, #32
    and x<low_group_35>, x<low_group_35>, #0xffffffff
    orr x<low_group_35>, x<low_group_35>, x<high_group_36>, lsl #32
    str x<low_group_35>, [x0, #0]
    ldr d<narrow_residue_37>, [x3, #264]
    uxtl v<wide_residue_38>.4s, v<narrow_residue_37>.4h
    ldr d<narrow_residue_39>, [x3, #520]
    uxtl v<wide_residue_40>.4s, v<narrow_residue_39>.4h
    ldr d<narrow_residue_41>, [x3, #776]
    uxtl v<wide_residue_42>.4s, v<narrow_residue_41>.4h
    sub v<sub_43>.4s, v<wide_residue_40>.4s, v<wide_residue_38>.4s
    mul v<mul_44>.4s, v<sub_43>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_45>.4s, v<sub_43>.4s, v<reciprocal1_5>.4s
    mls v<mul_44>.4s, v<sqrdmulh_45>.4s, v<q1_2>.4s
    sshr v<sign_46>.4s, v<mul_44>.4s, #31
    and v<and_47>.16b, v<sign_46>.16b, v<q1_2>.16b
    add v<add_48>.4s, v<mul_44>.4s, v<and_47>.4s
    mla v<wide_residue_38>.4s, v<add_48>.4s, v<q0_1>.4s
    sub v<sub_49>.4s, v<wide_residue_42>.4s, v<wide_residue_38>.4s
    mul v<mul_50>.4s, v<sub_49>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_51>.4s, v<sub_49>.4s, v<reciprocal2_7>.4s
    mls v<mul_50>.4s, v<sqrdmulh_51>.4s, v<q2_3>.4s
    sshr v<sign_52>.4s, v<mul_50>.4s, #31
    and v<and_53>.16b, v<sign_52>.16b, v<q2_3>.16b
    add v<add_54>.4s, v<mul_50>.4s, v<and_53>.4s
    ext v<residue_high_55>.16b, v<wide_residue_38>.16b, v<wide_residue_38>.16b, #8
    uxtl v<low_coefficients_56>.2d, v<wide_residue_38>.2s
    uxtl v<high_coefficients_57>.2d, v<residue_high_55>.2s
    umlal v<low_coefficients_56>.2d, v<add_54>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_57>.2d, v<add_54>.4s, v<q01_8>.4s
    ushl v<ushl_58>.2d, v<low_coefficients_56>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_59>.2d, v<high_coefficients_57>.2d, v<pair_shifts_9>.2d
    addp v<addp_60>.2d, v<ushl_58>.2d, v<ushl_59>.2d
    umov x<low_group_61>, v<addp_60>.d[0]
    umov x<high_group_62>, v<addp_60>.d[1]
    add x<low_group_61>, x<low_group_61>, x<carry_10>
    add x<high_group_62>, x<high_group_62>, x<low_group_61>, lsr #32
    lsr x<carry_10>, x<high_group_62>, #32
    and x<low_group_61>, x<low_group_61>, #0xffffffff
    orr x<low_group_61>, x<low_group_61>, x<high_group_62>, lsl #32
    str x<low_group_61>, [x0, #8]
    ldr d<narrow_residue_63>, [x3, #272]
    uxtl v<wide_residue_64>.4s, v<narrow_residue_63>.4h
    ldr d<narrow_residue_65>, [x3, #528]
    uxtl v<wide_residue_66>.4s, v<narrow_residue_65>.4h
    ldr d<narrow_residue_67>, [x3, #784]
    uxtl v<wide_residue_68>.4s, v<narrow_residue_67>.4h
    sub v<sub_69>.4s, v<wide_residue_66>.4s, v<wide_residue_64>.4s
    mul v<mul_70>.4s, v<sub_69>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_69>.4s, v<reciprocal1_5>.4s
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v<q1_2>.4s
    sshr v<sign_72>.4s, v<mul_70>.4s, #31
    and v<and_73>.16b, v<sign_72>.16b, v<q1_2>.16b
    add v<add_74>.4s, v<mul_70>.4s, v<and_73>.4s
    mla v<wide_residue_64>.4s, v<add_74>.4s, v<q0_1>.4s
    sub v<sub_75>.4s, v<wide_residue_68>.4s, v<wide_residue_64>.4s
    mul v<mul_76>.4s, v<sub_75>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_77>.4s, v<sub_75>.4s, v<reciprocal2_7>.4s
    mls v<mul_76>.4s, v<sqrdmulh_77>.4s, v<q2_3>.4s
    sshr v<sign_78>.4s, v<mul_76>.4s, #31
    and v<and_79>.16b, v<sign_78>.16b, v<q2_3>.16b
    add v<add_80>.4s, v<mul_76>.4s, v<and_79>.4s
    ext v<residue_high_81>.16b, v<wide_residue_64>.16b, v<wide_residue_64>.16b, #8
    uxtl v<low_coefficients_82>.2d, v<wide_residue_64>.2s
    uxtl v<high_coefficients_83>.2d, v<residue_high_81>.2s
    umlal v<low_coefficients_82>.2d, v<add_80>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_83>.2d, v<add_80>.4s, v<q01_8>.4s
    ushl v<ushl_84>.2d, v<low_coefficients_82>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_85>.2d, v<high_coefficients_83>.2d, v<pair_shifts_9>.2d
    addp v<addp_86>.2d, v<ushl_84>.2d, v<ushl_85>.2d
    umov x<low_group_87>, v<addp_86>.d[0]
    umov x<high_group_88>, v<addp_86>.d[1]
    add x<low_group_87>, x<low_group_87>, x<carry_10>
    add x<high_group_88>, x<high_group_88>, x<low_group_87>, lsr #32
    lsr x<carry_10>, x<high_group_88>, #32
    and x<low_group_87>, x<low_group_87>, #0xffffffff
    orr x<low_group_87>, x<low_group_87>, x<high_group_88>, lsl #32
    str x<low_group_87>, [x0, #16]
    ldr d<narrow_residue_89>, [x3, #280]
    uxtl v<wide_residue_90>.4s, v<narrow_residue_89>.4h
    ldr d<narrow_residue_91>, [x3, #536]
    uxtl v<wide_residue_92>.4s, v<narrow_residue_91>.4h
    ldr d<narrow_residue_93>, [x3, #792]
    uxtl v<wide_residue_94>.4s, v<narrow_residue_93>.4h
    sub v<sub_95>.4s, v<wide_residue_92>.4s, v<wide_residue_90>.4s
    mul v<mul_96>.4s, v<sub_95>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_97>.4s, v<sub_95>.4s, v<reciprocal1_5>.4s
    mls v<mul_96>.4s, v<sqrdmulh_97>.4s, v<q1_2>.4s
    sshr v<sign_98>.4s, v<mul_96>.4s, #31
    and v<and_99>.16b, v<sign_98>.16b, v<q1_2>.16b
    add v<add_100>.4s, v<mul_96>.4s, v<and_99>.4s
    mla v<wide_residue_90>.4s, v<add_100>.4s, v<q0_1>.4s
    sub v<sub_101>.4s, v<wide_residue_94>.4s, v<wide_residue_90>.4s
    mul v<mul_102>.4s, v<sub_101>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_103>.4s, v<sub_101>.4s, v<reciprocal2_7>.4s
    mls v<mul_102>.4s, v<sqrdmulh_103>.4s, v<q2_3>.4s
    sshr v<sign_104>.4s, v<mul_102>.4s, #31
    and v<and_105>.16b, v<sign_104>.16b, v<q2_3>.16b
    add v<add_106>.4s, v<mul_102>.4s, v<and_105>.4s
    ext v<residue_high_107>.16b, v<wide_residue_90>.16b, v<wide_residue_90>.16b, #8
    uxtl v<low_coefficients_108>.2d, v<wide_residue_90>.2s
    uxtl v<high_coefficients_109>.2d, v<residue_high_107>.2s
    umlal v<low_coefficients_108>.2d, v<add_106>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_109>.2d, v<add_106>.4s, v<q01_8>.4s
    ushl v<ushl_110>.2d, v<low_coefficients_108>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_111>.2d, v<high_coefficients_109>.2d, v<pair_shifts_9>.2d
    addp v<addp_112>.2d, v<ushl_110>.2d, v<ushl_111>.2d
    umov x<low_group_113>, v<addp_112>.d[0]
    umov x<high_group_114>, v<addp_112>.d[1]
    add x<low_group_113>, x<low_group_113>, x<carry_10>
    add x<high_group_114>, x<high_group_114>, x<low_group_113>, lsr #32
    lsr x<carry_10>, x<high_group_114>, #32
    and x<low_group_113>, x<low_group_113>, #0xffffffff
    orr x<low_group_113>, x<low_group_113>, x<high_group_114>, lsl #32
    str x<low_group_113>, [x0, #24]
    ldr d<narrow_residue_115>, [x3, #288]
    uxtl v<wide_residue_116>.4s, v<narrow_residue_115>.4h
    ldr d<narrow_residue_117>, [x3, #544]
    uxtl v<wide_residue_118>.4s, v<narrow_residue_117>.4h
    ldr d<narrow_residue_119>, [x3, #800]
    uxtl v<wide_residue_120>.4s, v<narrow_residue_119>.4h
    sub v<sub_121>.4s, v<wide_residue_118>.4s, v<wide_residue_116>.4s
    mul v<mul_122>.4s, v<sub_121>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_123>.4s, v<sub_121>.4s, v<reciprocal1_5>.4s
    mls v<mul_122>.4s, v<sqrdmulh_123>.4s, v<q1_2>.4s
    sshr v<sign_124>.4s, v<mul_122>.4s, #31
    and v<and_125>.16b, v<sign_124>.16b, v<q1_2>.16b
    add v<add_126>.4s, v<mul_122>.4s, v<and_125>.4s
    mla v<wide_residue_116>.4s, v<add_126>.4s, v<q0_1>.4s
    sub v<sub_127>.4s, v<wide_residue_120>.4s, v<wide_residue_116>.4s
    mul v<mul_128>.4s, v<sub_127>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_129>.4s, v<sub_127>.4s, v<reciprocal2_7>.4s
    mls v<mul_128>.4s, v<sqrdmulh_129>.4s, v<q2_3>.4s
    sshr v<sign_130>.4s, v<mul_128>.4s, #31
    and v<and_131>.16b, v<sign_130>.16b, v<q2_3>.16b
    add v<add_132>.4s, v<mul_128>.4s, v<and_131>.4s
    ext v<residue_high_133>.16b, v<wide_residue_116>.16b, v<wide_residue_116>.16b, #8
    uxtl v<low_coefficients_134>.2d, v<wide_residue_116>.2s
    uxtl v<high_coefficients_135>.2d, v<residue_high_133>.2s
    umlal v<low_coefficients_134>.2d, v<add_132>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_135>.2d, v<add_132>.4s, v<q01_8>.4s
    ushl v<ushl_136>.2d, v<low_coefficients_134>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_137>.2d, v<high_coefficients_135>.2d, v<pair_shifts_9>.2d
    addp v<addp_138>.2d, v<ushl_136>.2d, v<ushl_137>.2d
    umov x<low_group_139>, v<addp_138>.d[0]
    umov x<high_group_140>, v<addp_138>.d[1]
    add x<low_group_139>, x<low_group_139>, x<carry_10>
    add x<high_group_140>, x<high_group_140>, x<low_group_139>, lsr #32
    lsr x<carry_10>, x<high_group_140>, #32
    and x<low_group_139>, x<low_group_139>, #0xffffffff
    orr x<low_group_139>, x<low_group_139>, x<high_group_140>, lsl #32
    str x<low_group_139>, [x0, #32]
    ldr d<narrow_residue_141>, [x3, #296]
    uxtl v<wide_residue_142>.4s, v<narrow_residue_141>.4h
    ldr d<narrow_residue_143>, [x3, #552]
    uxtl v<wide_residue_144>.4s, v<narrow_residue_143>.4h
    ldr d<narrow_residue_145>, [x3, #808]
    uxtl v<wide_residue_146>.4s, v<narrow_residue_145>.4h
    sub v<sub_147>.4s, v<wide_residue_144>.4s, v<wide_residue_142>.4s
    mul v<mul_148>.4s, v<sub_147>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_149>.4s, v<sub_147>.4s, v<reciprocal1_5>.4s
    mls v<mul_148>.4s, v<sqrdmulh_149>.4s, v<q1_2>.4s
    sshr v<sign_150>.4s, v<mul_148>.4s, #31
    and v<and_151>.16b, v<sign_150>.16b, v<q1_2>.16b
    add v<add_152>.4s, v<mul_148>.4s, v<and_151>.4s
    mla v<wide_residue_142>.4s, v<add_152>.4s, v<q0_1>.4s
    sub v<sub_153>.4s, v<wide_residue_146>.4s, v<wide_residue_142>.4s
    mul v<mul_154>.4s, v<sub_153>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_155>.4s, v<sub_153>.4s, v<reciprocal2_7>.4s
    mls v<mul_154>.4s, v<sqrdmulh_155>.4s, v<q2_3>.4s
    sshr v<sign_156>.4s, v<mul_154>.4s, #31
    and v<and_157>.16b, v<sign_156>.16b, v<q2_3>.16b
    add v<add_158>.4s, v<mul_154>.4s, v<and_157>.4s
    ext v<residue_high_159>.16b, v<wide_residue_142>.16b, v<wide_residue_142>.16b, #8
    uxtl v<low_coefficients_160>.2d, v<wide_residue_142>.2s
    uxtl v<high_coefficients_161>.2d, v<residue_high_159>.2s
    umlal v<low_coefficients_160>.2d, v<add_158>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_161>.2d, v<add_158>.4s, v<q01_8>.4s
    ushl v<ushl_162>.2d, v<low_coefficients_160>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_163>.2d, v<high_coefficients_161>.2d, v<pair_shifts_9>.2d
    addp v<addp_164>.2d, v<ushl_162>.2d, v<ushl_163>.2d
    umov x<low_group_165>, v<addp_164>.d[0]
    umov x<high_group_166>, v<addp_164>.d[1]
    add x<low_group_165>, x<low_group_165>, x<carry_10>
    add x<high_group_166>, x<high_group_166>, x<low_group_165>, lsr #32
    lsr x<carry_10>, x<high_group_166>, #32
    and x<low_group_165>, x<low_group_165>, #0xffffffff
    orr x<low_group_165>, x<low_group_165>, x<high_group_166>, lsl #32
    str x<low_group_165>, [x0, #40]
    ldr d<narrow_residue_167>, [x3, #304]
    uxtl v<wide_residue_168>.4s, v<narrow_residue_167>.4h
    ldr d<narrow_residue_169>, [x3, #560]
    uxtl v<wide_residue_170>.4s, v<narrow_residue_169>.4h
    ldr d<narrow_residue_171>, [x3, #816]
    uxtl v<wide_residue_172>.4s, v<narrow_residue_171>.4h
    sub v<sub_173>.4s, v<wide_residue_170>.4s, v<wide_residue_168>.4s
    mul v<mul_174>.4s, v<sub_173>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_175>.4s, v<sub_173>.4s, v<reciprocal1_5>.4s
    mls v<mul_174>.4s, v<sqrdmulh_175>.4s, v<q1_2>.4s
    sshr v<sign_176>.4s, v<mul_174>.4s, #31
    and v<and_177>.16b, v<sign_176>.16b, v<q1_2>.16b
    add v<add_178>.4s, v<mul_174>.4s, v<and_177>.4s
    mla v<wide_residue_168>.4s, v<add_178>.4s, v<q0_1>.4s
    sub v<sub_179>.4s, v<wide_residue_172>.4s, v<wide_residue_168>.4s
    mul v<mul_180>.4s, v<sub_179>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_181>.4s, v<sub_179>.4s, v<reciprocal2_7>.4s
    mls v<mul_180>.4s, v<sqrdmulh_181>.4s, v<q2_3>.4s
    sshr v<sign_182>.4s, v<mul_180>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v<q2_3>.16b
    add v<add_184>.4s, v<mul_180>.4s, v<and_183>.4s
    ext v<residue_high_185>.16b, v<wide_residue_168>.16b, v<wide_residue_168>.16b, #8
    uxtl v<low_coefficients_186>.2d, v<wide_residue_168>.2s
    uxtl v<high_coefficients_187>.2d, v<residue_high_185>.2s
    umlal v<low_coefficients_186>.2d, v<add_184>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_187>.2d, v<add_184>.4s, v<q01_8>.4s
    ushl v<ushl_188>.2d, v<low_coefficients_186>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_189>.2d, v<high_coefficients_187>.2d, v<pair_shifts_9>.2d
    addp v<addp_190>.2d, v<ushl_188>.2d, v<ushl_189>.2d
    umov x<low_group_191>, v<addp_190>.d[0]
    umov x<high_group_192>, v<addp_190>.d[1]
    add x<low_group_191>, x<low_group_191>, x<carry_10>
    add x<high_group_192>, x<high_group_192>, x<low_group_191>, lsr #32
    lsr x<carry_10>, x<high_group_192>, #32
    and x<low_group_191>, x<low_group_191>, #0xffffffff
    orr x<low_group_191>, x<low_group_191>, x<high_group_192>, lsl #32
    str x<low_group_191>, [x0, #48]
    ldr d<narrow_residue_193>, [x3, #312]
    uxtl v<wide_residue_194>.4s, v<narrow_residue_193>.4h
    ldr d<narrow_residue_195>, [x3, #568]
    uxtl v<wide_residue_196>.4s, v<narrow_residue_195>.4h
    ldr d<narrow_residue_197>, [x3, #824]
    uxtl v<wide_residue_198>.4s, v<narrow_residue_197>.4h
    sub v<sub_199>.4s, v<wide_residue_196>.4s, v<wide_residue_194>.4s
    mul v<mul_200>.4s, v<sub_199>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_201>.4s, v<sub_199>.4s, v<reciprocal1_5>.4s
    mls v<mul_200>.4s, v<sqrdmulh_201>.4s, v<q1_2>.4s
    sshr v<sign_202>.4s, v<mul_200>.4s, #31
    and v<and_203>.16b, v<sign_202>.16b, v<q1_2>.16b
    add v<add_204>.4s, v<mul_200>.4s, v<and_203>.4s
    mla v<wide_residue_194>.4s, v<add_204>.4s, v<q0_1>.4s
    sub v<sub_205>.4s, v<wide_residue_198>.4s, v<wide_residue_194>.4s
    mul v<mul_206>.4s, v<sub_205>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<sub_205>.4s, v<reciprocal2_7>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v<q2_3>.4s
    sshr v<sign_208>.4s, v<mul_206>.4s, #31
    and v<and_209>.16b, v<sign_208>.16b, v<q2_3>.16b
    add v<add_210>.4s, v<mul_206>.4s, v<and_209>.4s
    ext v<residue_high_211>.16b, v<wide_residue_194>.16b, v<wide_residue_194>.16b, #8
    uxtl v<low_coefficients_212>.2d, v<wide_residue_194>.2s
    uxtl v<high_coefficients_213>.2d, v<residue_high_211>.2s
    umlal v<low_coefficients_212>.2d, v<add_210>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_213>.2d, v<add_210>.4s, v<q01_8>.4s
    ushl v<ushl_214>.2d, v<low_coefficients_212>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_215>.2d, v<high_coefficients_213>.2d, v<pair_shifts_9>.2d
    addp v<addp_216>.2d, v<ushl_214>.2d, v<ushl_215>.2d
    umov x<low_group_217>, v<addp_216>.d[0]
    umov x<high_group_218>, v<addp_216>.d[1]
    add x<low_group_217>, x<low_group_217>, x<carry_10>
    add x<high_group_218>, x<high_group_218>, x<low_group_217>, lsr #32
    lsr x<carry_10>, x<high_group_218>, #32
    and x<low_group_217>, x<low_group_217>, #0xffffffff
    orr x<low_group_217>, x<low_group_217>, x<high_group_218>, lsl #32
    str x<low_group_217>, [x0, #56]
    ldr d<narrow_residue_219>, [x3, #320]
    uxtl v<wide_residue_220>.4s, v<narrow_residue_219>.4h
    ldr d<narrow_residue_221>, [x3, #576]
    uxtl v<wide_residue_222>.4s, v<narrow_residue_221>.4h
    ldr d<narrow_residue_223>, [x3, #832]
    uxtl v<wide_residue_224>.4s, v<narrow_residue_223>.4h
    sub v<sub_225>.4s, v<wide_residue_222>.4s, v<wide_residue_220>.4s
    mul v<mul_226>.4s, v<sub_225>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_227>.4s, v<sub_225>.4s, v<reciprocal1_5>.4s
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v<q1_2>.4s
    sshr v<sign_228>.4s, v<mul_226>.4s, #31
    and v<and_229>.16b, v<sign_228>.16b, v<q1_2>.16b
    add v<add_230>.4s, v<mul_226>.4s, v<and_229>.4s
    mla v<wide_residue_220>.4s, v<add_230>.4s, v<q0_1>.4s
    sub v<sub_231>.4s, v<wide_residue_224>.4s, v<wide_residue_220>.4s
    mul v<mul_232>.4s, v<sub_231>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_233>.4s, v<sub_231>.4s, v<reciprocal2_7>.4s
    mls v<mul_232>.4s, v<sqrdmulh_233>.4s, v<q2_3>.4s
    sshr v<sign_234>.4s, v<mul_232>.4s, #31
    and v<and_235>.16b, v<sign_234>.16b, v<q2_3>.16b
    add v<add_236>.4s, v<mul_232>.4s, v<and_235>.4s
    ext v<residue_high_237>.16b, v<wide_residue_220>.16b, v<wide_residue_220>.16b, #8
    uxtl v<low_coefficients_238>.2d, v<wide_residue_220>.2s
    uxtl v<high_coefficients_239>.2d, v<residue_high_237>.2s
    umlal v<low_coefficients_238>.2d, v<add_236>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_239>.2d, v<add_236>.4s, v<q01_8>.4s
    ushl v<ushl_240>.2d, v<low_coefficients_238>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_241>.2d, v<high_coefficients_239>.2d, v<pair_shifts_9>.2d
    addp v<addp_242>.2d, v<ushl_240>.2d, v<ushl_241>.2d
    umov x<low_group_243>, v<addp_242>.d[0]
    umov x<high_group_244>, v<addp_242>.d[1]
    add x<low_group_243>, x<low_group_243>, x<carry_10>
    add x<high_group_244>, x<high_group_244>, x<low_group_243>, lsr #32
    lsr x<carry_10>, x<high_group_244>, #32
    and x<low_group_243>, x<low_group_243>, #0xffffffff
    orr x<low_group_243>, x<low_group_243>, x<high_group_244>, lsl #32
    str x<low_group_243>, [x0, #64]
    ldr d<narrow_residue_245>, [x3, #328]
    uxtl v<wide_residue_246>.4s, v<narrow_residue_245>.4h
    ldr d<narrow_residue_247>, [x3, #584]
    uxtl v<wide_residue_248>.4s, v<narrow_residue_247>.4h
    ldr d<narrow_residue_249>, [x3, #840]
    uxtl v<wide_residue_250>.4s, v<narrow_residue_249>.4h
    sub v<sub_251>.4s, v<wide_residue_248>.4s, v<wide_residue_246>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<reciprocal1_5>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v<q1_2>.4s
    sshr v<sign_254>.4s, v<mul_252>.4s, #31
    and v<and_255>.16b, v<sign_254>.16b, v<q1_2>.16b
    add v<add_256>.4s, v<mul_252>.4s, v<and_255>.4s
    mla v<wide_residue_246>.4s, v<add_256>.4s, v<q0_1>.4s
    sub v<sub_257>.4s, v<wide_residue_250>.4s, v<wide_residue_246>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<reciprocal2_7>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v<q2_3>.4s
    sshr v<sign_260>.4s, v<mul_258>.4s, #31
    and v<and_261>.16b, v<sign_260>.16b, v<q2_3>.16b
    add v<add_262>.4s, v<mul_258>.4s, v<and_261>.4s
    ext v<residue_high_263>.16b, v<wide_residue_246>.16b, v<wide_residue_246>.16b, #8
    uxtl v<low_coefficients_264>.2d, v<wide_residue_246>.2s
    uxtl v<high_coefficients_265>.2d, v<residue_high_263>.2s
    umlal v<low_coefficients_264>.2d, v<add_262>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_265>.2d, v<add_262>.4s, v<q01_8>.4s
    ushl v<ushl_266>.2d, v<low_coefficients_264>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_267>.2d, v<high_coefficients_265>.2d, v<pair_shifts_9>.2d
    addp v<addp_268>.2d, v<ushl_266>.2d, v<ushl_267>.2d
    umov x<low_group_269>, v<addp_268>.d[0]
    umov x<high_group_270>, v<addp_268>.d[1]
    add x<low_group_269>, x<low_group_269>, x<carry_10>
    add x<high_group_270>, x<high_group_270>, x<low_group_269>, lsr #32
    lsr x<carry_10>, x<high_group_270>, #32
    and x<low_group_269>, x<low_group_269>, #0xffffffff
    orr x<low_group_269>, x<low_group_269>, x<high_group_270>, lsl #32
    str x<low_group_269>, [x0, #72]
    ldr d<narrow_residue_271>, [x3, #336]
    uxtl v<wide_residue_272>.4s, v<narrow_residue_271>.4h
    ldr d<narrow_residue_273>, [x3, #592]
    uxtl v<wide_residue_274>.4s, v<narrow_residue_273>.4h
    ldr d<narrow_residue_275>, [x3, #848]
    uxtl v<wide_residue_276>.4s, v<narrow_residue_275>.4h
    sub v<sub_277>.4s, v<wide_residue_274>.4s, v<wide_residue_272>.4s
    mul v<mul_278>.4s, v<sub_277>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_279>.4s, v<sub_277>.4s, v<reciprocal1_5>.4s
    mls v<mul_278>.4s, v<sqrdmulh_279>.4s, v<q1_2>.4s
    sshr v<sign_280>.4s, v<mul_278>.4s, #31
    and v<and_281>.16b, v<sign_280>.16b, v<q1_2>.16b
    add v<add_282>.4s, v<mul_278>.4s, v<and_281>.4s
    mla v<wide_residue_272>.4s, v<add_282>.4s, v<q0_1>.4s
    sub v<sub_283>.4s, v<wide_residue_276>.4s, v<wide_residue_272>.4s
    mul v<mul_284>.4s, v<sub_283>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_285>.4s, v<sub_283>.4s, v<reciprocal2_7>.4s
    mls v<mul_284>.4s, v<sqrdmulh_285>.4s, v<q2_3>.4s
    sshr v<sign_286>.4s, v<mul_284>.4s, #31
    and v<and_287>.16b, v<sign_286>.16b, v<q2_3>.16b
    add v<add_288>.4s, v<mul_284>.4s, v<and_287>.4s
    ext v<residue_high_289>.16b, v<wide_residue_272>.16b, v<wide_residue_272>.16b, #8
    uxtl v<low_coefficients_290>.2d, v<wide_residue_272>.2s
    uxtl v<high_coefficients_291>.2d, v<residue_high_289>.2s
    umlal v<low_coefficients_290>.2d, v<add_288>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_291>.2d, v<add_288>.4s, v<q01_8>.4s
    ushl v<ushl_292>.2d, v<low_coefficients_290>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_293>.2d, v<high_coefficients_291>.2d, v<pair_shifts_9>.2d
    addp v<addp_294>.2d, v<ushl_292>.2d, v<ushl_293>.2d
    umov x<low_group_295>, v<addp_294>.d[0]
    umov x<high_group_296>, v<addp_294>.d[1]
    add x<low_group_295>, x<low_group_295>, x<carry_10>
    add x<high_group_296>, x<high_group_296>, x<low_group_295>, lsr #32
    lsr x<carry_10>, x<high_group_296>, #32
    and x<low_group_295>, x<low_group_295>, #0xffffffff
    orr x<low_group_295>, x<low_group_295>, x<high_group_296>, lsl #32
    str x<low_group_295>, [x0, #80]
    ldr d<narrow_residue_297>, [x3, #344]
    uxtl v<wide_residue_298>.4s, v<narrow_residue_297>.4h
    ldr d<narrow_residue_299>, [x3, #600]
    uxtl v<wide_residue_300>.4s, v<narrow_residue_299>.4h
    ldr d<narrow_residue_301>, [x3, #856]
    uxtl v<wide_residue_302>.4s, v<narrow_residue_301>.4h
    sub v<sub_303>.4s, v<wide_residue_300>.4s, v<wide_residue_298>.4s
    mul v<mul_304>.4s, v<sub_303>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_305>.4s, v<sub_303>.4s, v<reciprocal1_5>.4s
    mls v<mul_304>.4s, v<sqrdmulh_305>.4s, v<q1_2>.4s
    sshr v<sign_306>.4s, v<mul_304>.4s, #31
    and v<and_307>.16b, v<sign_306>.16b, v<q1_2>.16b
    add v<add_308>.4s, v<mul_304>.4s, v<and_307>.4s
    mla v<wide_residue_298>.4s, v<add_308>.4s, v<q0_1>.4s
    sub v<sub_309>.4s, v<wide_residue_302>.4s, v<wide_residue_298>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<reciprocal2_7>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v<q2_3>.4s
    sshr v<sign_312>.4s, v<mul_310>.4s, #31
    and v<and_313>.16b, v<sign_312>.16b, v<q2_3>.16b
    add v<add_314>.4s, v<mul_310>.4s, v<and_313>.4s
    ext v<residue_high_315>.16b, v<wide_residue_298>.16b, v<wide_residue_298>.16b, #8
    uxtl v<low_coefficients_316>.2d, v<wide_residue_298>.2s
    uxtl v<high_coefficients_317>.2d, v<residue_high_315>.2s
    umlal v<low_coefficients_316>.2d, v<add_314>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_317>.2d, v<add_314>.4s, v<q01_8>.4s
    ushl v<ushl_318>.2d, v<low_coefficients_316>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_319>.2d, v<high_coefficients_317>.2d, v<pair_shifts_9>.2d
    addp v<addp_320>.2d, v<ushl_318>.2d, v<ushl_319>.2d
    umov x<low_group_321>, v<addp_320>.d[0]
    umov x<high_group_322>, v<addp_320>.d[1]
    add x<low_group_321>, x<low_group_321>, x<carry_10>
    add x<high_group_322>, x<high_group_322>, x<low_group_321>, lsr #32
    lsr x<carry_10>, x<high_group_322>, #32
    and x<low_group_321>, x<low_group_321>, #0xffffffff
    orr x<low_group_321>, x<low_group_321>, x<high_group_322>, lsl #32
    str x<low_group_321>, [x0, #88]
    ldr d<narrow_residue_323>, [x3, #352]
    uxtl v<wide_residue_324>.4s, v<narrow_residue_323>.4h
    ldr d<narrow_residue_325>, [x3, #608]
    uxtl v<wide_residue_326>.4s, v<narrow_residue_325>.4h
    ldr d<narrow_residue_327>, [x3, #864]
    uxtl v<wide_residue_328>.4s, v<narrow_residue_327>.4h
    sub v<sub_329>.4s, v<wide_residue_326>.4s, v<wide_residue_324>.4s
    mul v<mul_330>.4s, v<sub_329>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_331>.4s, v<sub_329>.4s, v<reciprocal1_5>.4s
    mls v<mul_330>.4s, v<sqrdmulh_331>.4s, v<q1_2>.4s
    sshr v<sign_332>.4s, v<mul_330>.4s, #31
    and v<and_333>.16b, v<sign_332>.16b, v<q1_2>.16b
    add v<add_334>.4s, v<mul_330>.4s, v<and_333>.4s
    mla v<wide_residue_324>.4s, v<add_334>.4s, v<q0_1>.4s
    sub v<sub_335>.4s, v<wide_residue_328>.4s, v<wide_residue_324>.4s
    mul v<mul_336>.4s, v<sub_335>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_337>.4s, v<sub_335>.4s, v<reciprocal2_7>.4s
    mls v<mul_336>.4s, v<sqrdmulh_337>.4s, v<q2_3>.4s
    sshr v<sign_338>.4s, v<mul_336>.4s, #31
    and v<and_339>.16b, v<sign_338>.16b, v<q2_3>.16b
    add v<add_340>.4s, v<mul_336>.4s, v<and_339>.4s
    ext v<residue_high_341>.16b, v<wide_residue_324>.16b, v<wide_residue_324>.16b, #8
    uxtl v<low_coefficients_342>.2d, v<wide_residue_324>.2s
    uxtl v<high_coefficients_343>.2d, v<residue_high_341>.2s
    umlal v<low_coefficients_342>.2d, v<add_340>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_343>.2d, v<add_340>.4s, v<q01_8>.4s
    ushl v<ushl_344>.2d, v<low_coefficients_342>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_345>.2d, v<high_coefficients_343>.2d, v<pair_shifts_9>.2d
    addp v<addp_346>.2d, v<ushl_344>.2d, v<ushl_345>.2d
    umov x<low_group_347>, v<addp_346>.d[0]
    umov x<high_group_348>, v<addp_346>.d[1]
    add x<low_group_347>, x<low_group_347>, x<carry_10>
    add x<high_group_348>, x<high_group_348>, x<low_group_347>, lsr #32
    lsr x<carry_10>, x<high_group_348>, #32
    and x<low_group_347>, x<low_group_347>, #0xffffffff
    orr x<low_group_347>, x<low_group_347>, x<high_group_348>, lsl #32
    str x<low_group_347>, [x0, #96]
    ldr d<narrow_residue_349>, [x3, #360]
    uxtl v<wide_residue_350>.4s, v<narrow_residue_349>.4h
    ldr d<narrow_residue_351>, [x3, #616]
    uxtl v<wide_residue_352>.4s, v<narrow_residue_351>.4h
    ldr d<narrow_residue_353>, [x3, #872]
    uxtl v<wide_residue_354>.4s, v<narrow_residue_353>.4h
    sub v<sub_355>.4s, v<wide_residue_352>.4s, v<wide_residue_350>.4s
    mul v<mul_356>.4s, v<sub_355>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_357>.4s, v<sub_355>.4s, v<reciprocal1_5>.4s
    mls v<mul_356>.4s, v<sqrdmulh_357>.4s, v<q1_2>.4s
    sshr v<sign_358>.4s, v<mul_356>.4s, #31
    and v<and_359>.16b, v<sign_358>.16b, v<q1_2>.16b
    add v<add_360>.4s, v<mul_356>.4s, v<and_359>.4s
    mla v<wide_residue_350>.4s, v<add_360>.4s, v<q0_1>.4s
    sub v<sub_361>.4s, v<wide_residue_354>.4s, v<wide_residue_350>.4s
    mul v<mul_362>.4s, v<sub_361>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_363>.4s, v<sub_361>.4s, v<reciprocal2_7>.4s
    mls v<mul_362>.4s, v<sqrdmulh_363>.4s, v<q2_3>.4s
    sshr v<sign_364>.4s, v<mul_362>.4s, #31
    and v<and_365>.16b, v<sign_364>.16b, v<q2_3>.16b
    add v<add_366>.4s, v<mul_362>.4s, v<and_365>.4s
    ext v<residue_high_367>.16b, v<wide_residue_350>.16b, v<wide_residue_350>.16b, #8
    uxtl v<low_coefficients_368>.2d, v<wide_residue_350>.2s
    uxtl v<high_coefficients_369>.2d, v<residue_high_367>.2s
    umlal v<low_coefficients_368>.2d, v<add_366>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_369>.2d, v<add_366>.4s, v<q01_8>.4s
    ushl v<ushl_370>.2d, v<low_coefficients_368>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_371>.2d, v<high_coefficients_369>.2d, v<pair_shifts_9>.2d
    addp v<addp_372>.2d, v<ushl_370>.2d, v<ushl_371>.2d
    umov x<low_group_373>, v<addp_372>.d[0]
    umov x<high_group_374>, v<addp_372>.d[1]
    add x<low_group_373>, x<low_group_373>, x<carry_10>
    add x<high_group_374>, x<high_group_374>, x<low_group_373>, lsr #32
    lsr x<carry_10>, x<high_group_374>, #32
    and x<low_group_373>, x<low_group_373>, #0xffffffff
    orr x<low_group_373>, x<low_group_373>, x<high_group_374>, lsl #32
    str x<low_group_373>, [x0, #104]
    ldr d<narrow_residue_375>, [x3, #368]
    uxtl v<wide_residue_376>.4s, v<narrow_residue_375>.4h
    ldr d<narrow_residue_377>, [x3, #624]
    uxtl v<wide_residue_378>.4s, v<narrow_residue_377>.4h
    ldr d<narrow_residue_379>, [x3, #880]
    uxtl v<wide_residue_380>.4s, v<narrow_residue_379>.4h
    sub v<sub_381>.4s, v<wide_residue_378>.4s, v<wide_residue_376>.4s
    mul v<mul_382>.4s, v<sub_381>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_383>.4s, v<sub_381>.4s, v<reciprocal1_5>.4s
    mls v<mul_382>.4s, v<sqrdmulh_383>.4s, v<q1_2>.4s
    sshr v<sign_384>.4s, v<mul_382>.4s, #31
    and v<and_385>.16b, v<sign_384>.16b, v<q1_2>.16b
    add v<add_386>.4s, v<mul_382>.4s, v<and_385>.4s
    mla v<wide_residue_376>.4s, v<add_386>.4s, v<q0_1>.4s
    sub v<sub_387>.4s, v<wide_residue_380>.4s, v<wide_residue_376>.4s
    mul v<mul_388>.4s, v<sub_387>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_389>.4s, v<sub_387>.4s, v<reciprocal2_7>.4s
    mls v<mul_388>.4s, v<sqrdmulh_389>.4s, v<q2_3>.4s
    sshr v<sign_390>.4s, v<mul_388>.4s, #31
    and v<and_391>.16b, v<sign_390>.16b, v<q2_3>.16b
    add v<add_392>.4s, v<mul_388>.4s, v<and_391>.4s
    ext v<residue_high_393>.16b, v<wide_residue_376>.16b, v<wide_residue_376>.16b, #8
    uxtl v<low_coefficients_394>.2d, v<wide_residue_376>.2s
    uxtl v<high_coefficients_395>.2d, v<residue_high_393>.2s
    umlal v<low_coefficients_394>.2d, v<add_392>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_395>.2d, v<add_392>.4s, v<q01_8>.4s
    ushl v<ushl_396>.2d, v<low_coefficients_394>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_397>.2d, v<high_coefficients_395>.2d, v<pair_shifts_9>.2d
    addp v<addp_398>.2d, v<ushl_396>.2d, v<ushl_397>.2d
    umov x<low_group_399>, v<addp_398>.d[0]
    umov x<high_group_400>, v<addp_398>.d[1]
    add x<low_group_399>, x<low_group_399>, x<carry_10>
    add x<high_group_400>, x<high_group_400>, x<low_group_399>, lsr #32
    lsr x<carry_10>, x<high_group_400>, #32
    and x<low_group_399>, x<low_group_399>, #0xffffffff
    orr x<low_group_399>, x<low_group_399>, x<high_group_400>, lsl #32
    str x<low_group_399>, [x0, #112]
    ldr d<narrow_residue_401>, [x3, #376]
    uxtl v<wide_residue_402>.4s, v<narrow_residue_401>.4h
    ldr d<narrow_residue_403>, [x3, #632]
    uxtl v<wide_residue_404>.4s, v<narrow_residue_403>.4h
    ldr d<narrow_residue_405>, [x3, #888]
    uxtl v<wide_residue_406>.4s, v<narrow_residue_405>.4h
    sub v<sub_407>.4s, v<wide_residue_404>.4s, v<wide_residue_402>.4s
    mul v<mul_408>.4s, v<sub_407>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_409>.4s, v<sub_407>.4s, v<reciprocal1_5>.4s
    mls v<mul_408>.4s, v<sqrdmulh_409>.4s, v<q1_2>.4s
    sshr v<sign_410>.4s, v<mul_408>.4s, #31
    and v<and_411>.16b, v<sign_410>.16b, v<q1_2>.16b
    add v<add_412>.4s, v<mul_408>.4s, v<and_411>.4s
    mla v<wide_residue_402>.4s, v<add_412>.4s, v<q0_1>.4s
    sub v<sub_413>.4s, v<wide_residue_406>.4s, v<wide_residue_402>.4s
    mul v<mul_414>.4s, v<sub_413>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_415>.4s, v<sub_413>.4s, v<reciprocal2_7>.4s
    mls v<mul_414>.4s, v<sqrdmulh_415>.4s, v<q2_3>.4s
    sshr v<sign_416>.4s, v<mul_414>.4s, #31
    and v<and_417>.16b, v<sign_416>.16b, v<q2_3>.16b
    add v<add_418>.4s, v<mul_414>.4s, v<and_417>.4s
    ext v<residue_high_419>.16b, v<wide_residue_402>.16b, v<wide_residue_402>.16b, #8
    uxtl v<low_coefficients_420>.2d, v<wide_residue_402>.2s
    uxtl v<high_coefficients_421>.2d, v<residue_high_419>.2s
    umlal v<low_coefficients_420>.2d, v<add_418>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_421>.2d, v<add_418>.4s, v<q01_8>.4s
    ushl v<ushl_422>.2d, v<low_coefficients_420>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_423>.2d, v<high_coefficients_421>.2d, v<pair_shifts_9>.2d
    addp v<addp_424>.2d, v<ushl_422>.2d, v<ushl_423>.2d
    umov x<low_group_425>, v<addp_424>.d[0]
    umov x<high_group_426>, v<addp_424>.d[1]
    add x<low_group_425>, x<low_group_425>, x<carry_10>
    add x<high_group_426>, x<high_group_426>, x<low_group_425>, lsr #32
    lsr x<carry_10>, x<high_group_426>, #32
    and x<low_group_425>, x<low_group_425>, #0xffffffff
    orr x<low_group_425>, x<low_group_425>, x<high_group_426>, lsl #32
    str x<low_group_425>, [x0, #120]
    ldr d<narrow_residue_427>, [x3, #384]
    uxtl v<wide_residue_428>.4s, v<narrow_residue_427>.4h
    ldr d<narrow_residue_429>, [x3, #640]
    uxtl v<wide_residue_430>.4s, v<narrow_residue_429>.4h
    ldr d<narrow_residue_431>, [x3, #896]
    uxtl v<wide_residue_432>.4s, v<narrow_residue_431>.4h
    sub v<sub_433>.4s, v<wide_residue_430>.4s, v<wide_residue_428>.4s
    mul v<mul_434>.4s, v<sub_433>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_435>.4s, v<sub_433>.4s, v<reciprocal1_5>.4s
    mls v<mul_434>.4s, v<sqrdmulh_435>.4s, v<q1_2>.4s
    sshr v<sign_436>.4s, v<mul_434>.4s, #31
    and v<and_437>.16b, v<sign_436>.16b, v<q1_2>.16b
    add v<add_438>.4s, v<mul_434>.4s, v<and_437>.4s
    mla v<wide_residue_428>.4s, v<add_438>.4s, v<q0_1>.4s
    sub v<sub_439>.4s, v<wide_residue_432>.4s, v<wide_residue_428>.4s
    mul v<mul_440>.4s, v<sub_439>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_441>.4s, v<sub_439>.4s, v<reciprocal2_7>.4s
    mls v<mul_440>.4s, v<sqrdmulh_441>.4s, v<q2_3>.4s
    sshr v<sign_442>.4s, v<mul_440>.4s, #31
    and v<and_443>.16b, v<sign_442>.16b, v<q2_3>.16b
    add v<add_444>.4s, v<mul_440>.4s, v<and_443>.4s
    ext v<residue_high_445>.16b, v<wide_residue_428>.16b, v<wide_residue_428>.16b, #8
    uxtl v<low_coefficients_446>.2d, v<wide_residue_428>.2s
    uxtl v<high_coefficients_447>.2d, v<residue_high_445>.2s
    umlal v<low_coefficients_446>.2d, v<add_444>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_447>.2d, v<add_444>.4s, v<q01_8>.4s
    ushl v<ushl_448>.2d, v<low_coefficients_446>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_449>.2d, v<high_coefficients_447>.2d, v<pair_shifts_9>.2d
    addp v<addp_450>.2d, v<ushl_448>.2d, v<ushl_449>.2d
    umov x<low_group_451>, v<addp_450>.d[0]
    umov x<high_group_452>, v<addp_450>.d[1]
    add x<low_group_451>, x<low_group_451>, x<carry_10>
    add x<high_group_452>, x<high_group_452>, x<low_group_451>, lsr #32
    lsr x<carry_10>, x<high_group_452>, #32
    and x<low_group_451>, x<low_group_451>, #0xffffffff
    orr x<low_group_451>, x<low_group_451>, x<high_group_452>, lsl #32
    str x<low_group_451>, [x0, #128]
    ldr d<narrow_residue_453>, [x3, #392]
    uxtl v<wide_residue_454>.4s, v<narrow_residue_453>.4h
    ldr d<narrow_residue_455>, [x3, #648]
    uxtl v<wide_residue_456>.4s, v<narrow_residue_455>.4h
    ldr d<narrow_residue_457>, [x3, #904]
    uxtl v<wide_residue_458>.4s, v<narrow_residue_457>.4h
    sub v<sub_459>.4s, v<wide_residue_456>.4s, v<wide_residue_454>.4s
    mul v<mul_460>.4s, v<sub_459>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_461>.4s, v<sub_459>.4s, v<reciprocal1_5>.4s
    mls v<mul_460>.4s, v<sqrdmulh_461>.4s, v<q1_2>.4s
    sshr v<sign_462>.4s, v<mul_460>.4s, #31
    and v<and_463>.16b, v<sign_462>.16b, v<q1_2>.16b
    add v<add_464>.4s, v<mul_460>.4s, v<and_463>.4s
    mla v<wide_residue_454>.4s, v<add_464>.4s, v<q0_1>.4s
    sub v<sub_465>.4s, v<wide_residue_458>.4s, v<wide_residue_454>.4s
    mul v<mul_466>.4s, v<sub_465>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_467>.4s, v<sub_465>.4s, v<reciprocal2_7>.4s
    mls v<mul_466>.4s, v<sqrdmulh_467>.4s, v<q2_3>.4s
    sshr v<sign_468>.4s, v<mul_466>.4s, #31
    and v<and_469>.16b, v<sign_468>.16b, v<q2_3>.16b
    add v<add_470>.4s, v<mul_466>.4s, v<and_469>.4s
    ext v<residue_high_471>.16b, v<wide_residue_454>.16b, v<wide_residue_454>.16b, #8
    uxtl v<low_coefficients_472>.2d, v<wide_residue_454>.2s
    uxtl v<high_coefficients_473>.2d, v<residue_high_471>.2s
    umlal v<low_coefficients_472>.2d, v<add_470>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_473>.2d, v<add_470>.4s, v<q01_8>.4s
    ushl v<ushl_474>.2d, v<low_coefficients_472>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_475>.2d, v<high_coefficients_473>.2d, v<pair_shifts_9>.2d
    addp v<addp_476>.2d, v<ushl_474>.2d, v<ushl_475>.2d
    umov x<low_group_477>, v<addp_476>.d[0]
    umov x<high_group_478>, v<addp_476>.d[1]
    add x<low_group_477>, x<low_group_477>, x<carry_10>
    add x<high_group_478>, x<high_group_478>, x<low_group_477>, lsr #32
    lsr x<carry_10>, x<high_group_478>, #32
    and x<low_group_477>, x<low_group_477>, #0xffffffff
    orr x<low_group_477>, x<low_group_477>, x<high_group_478>, lsl #32
    str x<low_group_477>, [x0, #136]
    ldr d<narrow_residue_479>, [x3, #400]
    uxtl v<wide_residue_480>.4s, v<narrow_residue_479>.4h
    ldr d<narrow_residue_481>, [x3, #656]
    uxtl v<wide_residue_482>.4s, v<narrow_residue_481>.4h
    ldr d<narrow_residue_483>, [x3, #912]
    uxtl v<wide_residue_484>.4s, v<narrow_residue_483>.4h
    sub v<sub_485>.4s, v<wide_residue_482>.4s, v<wide_residue_480>.4s
    mul v<mul_486>.4s, v<sub_485>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_487>.4s, v<sub_485>.4s, v<reciprocal1_5>.4s
    mls v<mul_486>.4s, v<sqrdmulh_487>.4s, v<q1_2>.4s
    sshr v<sign_488>.4s, v<mul_486>.4s, #31
    and v<and_489>.16b, v<sign_488>.16b, v<q1_2>.16b
    add v<add_490>.4s, v<mul_486>.4s, v<and_489>.4s
    mla v<wide_residue_480>.4s, v<add_490>.4s, v<q0_1>.4s
    sub v<sub_491>.4s, v<wide_residue_484>.4s, v<wide_residue_480>.4s
    mul v<mul_492>.4s, v<sub_491>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_493>.4s, v<sub_491>.4s, v<reciprocal2_7>.4s
    mls v<mul_492>.4s, v<sqrdmulh_493>.4s, v<q2_3>.4s
    sshr v<sign_494>.4s, v<mul_492>.4s, #31
    and v<and_495>.16b, v<sign_494>.16b, v<q2_3>.16b
    add v<add_496>.4s, v<mul_492>.4s, v<and_495>.4s
    ext v<residue_high_497>.16b, v<wide_residue_480>.16b, v<wide_residue_480>.16b, #8
    uxtl v<low_coefficients_498>.2d, v<wide_residue_480>.2s
    uxtl v<high_coefficients_499>.2d, v<residue_high_497>.2s
    umlal v<low_coefficients_498>.2d, v<add_496>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_499>.2d, v<add_496>.4s, v<q01_8>.4s
    ushl v<ushl_500>.2d, v<low_coefficients_498>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_501>.2d, v<high_coefficients_499>.2d, v<pair_shifts_9>.2d
    addp v<addp_502>.2d, v<ushl_500>.2d, v<ushl_501>.2d
    umov x<low_group_503>, v<addp_502>.d[0]
    umov x<high_group_504>, v<addp_502>.d[1]
    add x<low_group_503>, x<low_group_503>, x<carry_10>
    add x<high_group_504>, x<high_group_504>, x<low_group_503>, lsr #32
    lsr x<carry_10>, x<high_group_504>, #32
    and x<low_group_503>, x<low_group_503>, #0xffffffff
    orr x<low_group_503>, x<low_group_503>, x<high_group_504>, lsl #32
    str x<low_group_503>, [x0, #144]
    ldr d<narrow_residue_505>, [x3, #408]
    uxtl v<wide_residue_506>.4s, v<narrow_residue_505>.4h
    ldr d<narrow_residue_507>, [x3, #664]
    uxtl v<wide_residue_508>.4s, v<narrow_residue_507>.4h
    ldr d<narrow_residue_509>, [x3, #920]
    uxtl v<wide_residue_510>.4s, v<narrow_residue_509>.4h
    sub v<sub_511>.4s, v<wide_residue_508>.4s, v<wide_residue_506>.4s
    mul v<mul_512>.4s, v<sub_511>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_513>.4s, v<sub_511>.4s, v<reciprocal1_5>.4s
    mls v<mul_512>.4s, v<sqrdmulh_513>.4s, v<q1_2>.4s
    sshr v<sign_514>.4s, v<mul_512>.4s, #31
    and v<and_515>.16b, v<sign_514>.16b, v<q1_2>.16b
    add v<add_516>.4s, v<mul_512>.4s, v<and_515>.4s
    mla v<wide_residue_506>.4s, v<add_516>.4s, v<q0_1>.4s
    sub v<sub_517>.4s, v<wide_residue_510>.4s, v<wide_residue_506>.4s
    mul v<mul_518>.4s, v<sub_517>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_519>.4s, v<sub_517>.4s, v<reciprocal2_7>.4s
    mls v<mul_518>.4s, v<sqrdmulh_519>.4s, v<q2_3>.4s
    sshr v<sign_520>.4s, v<mul_518>.4s, #31
    and v<and_521>.16b, v<sign_520>.16b, v<q2_3>.16b
    add v<add_522>.4s, v<mul_518>.4s, v<and_521>.4s
    ext v<residue_high_523>.16b, v<wide_residue_506>.16b, v<wide_residue_506>.16b, #8
    uxtl v<low_coefficients_524>.2d, v<wide_residue_506>.2s
    uxtl v<high_coefficients_525>.2d, v<residue_high_523>.2s
    umlal v<low_coefficients_524>.2d, v<add_522>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_525>.2d, v<add_522>.4s, v<q01_8>.4s
    ushl v<ushl_526>.2d, v<low_coefficients_524>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_527>.2d, v<high_coefficients_525>.2d, v<pair_shifts_9>.2d
    addp v<addp_528>.2d, v<ushl_526>.2d, v<ushl_527>.2d
    umov x<low_group_529>, v<addp_528>.d[0]
    umov x<high_group_530>, v<addp_528>.d[1]
    add x<low_group_529>, x<low_group_529>, x<carry_10>
    add x<high_group_530>, x<high_group_530>, x<low_group_529>, lsr #32
    lsr x<carry_10>, x<high_group_530>, #32
    and x<low_group_529>, x<low_group_529>, #0xffffffff
    orr x<low_group_529>, x<low_group_529>, x<high_group_530>, lsl #32
    str x<low_group_529>, [x0, #152]
    ldr d<narrow_residue_531>, [x3, #416]
    uxtl v<wide_residue_532>.4s, v<narrow_residue_531>.4h
    ldr d<narrow_residue_533>, [x3, #672]
    uxtl v<wide_residue_534>.4s, v<narrow_residue_533>.4h
    ldr d<narrow_residue_535>, [x3, #928]
    uxtl v<wide_residue_536>.4s, v<narrow_residue_535>.4h
    sub v<sub_537>.4s, v<wide_residue_534>.4s, v<wide_residue_532>.4s
    mul v<mul_538>.4s, v<sub_537>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_539>.4s, v<sub_537>.4s, v<reciprocal1_5>.4s
    mls v<mul_538>.4s, v<sqrdmulh_539>.4s, v<q1_2>.4s
    sshr v<sign_540>.4s, v<mul_538>.4s, #31
    and v<and_541>.16b, v<sign_540>.16b, v<q1_2>.16b
    add v<add_542>.4s, v<mul_538>.4s, v<and_541>.4s
    mla v<wide_residue_532>.4s, v<add_542>.4s, v<q0_1>.4s
    sub v<sub_543>.4s, v<wide_residue_536>.4s, v<wide_residue_532>.4s
    mul v<mul_544>.4s, v<sub_543>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_545>.4s, v<sub_543>.4s, v<reciprocal2_7>.4s
    mls v<mul_544>.4s, v<sqrdmulh_545>.4s, v<q2_3>.4s
    sshr v<sign_546>.4s, v<mul_544>.4s, #31
    and v<and_547>.16b, v<sign_546>.16b, v<q2_3>.16b
    add v<add_548>.4s, v<mul_544>.4s, v<and_547>.4s
    ext v<residue_high_549>.16b, v<wide_residue_532>.16b, v<wide_residue_532>.16b, #8
    uxtl v<low_coefficients_550>.2d, v<wide_residue_532>.2s
    uxtl v<high_coefficients_551>.2d, v<residue_high_549>.2s
    umlal v<low_coefficients_550>.2d, v<add_548>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_551>.2d, v<add_548>.4s, v<q01_8>.4s
    ushl v<ushl_552>.2d, v<low_coefficients_550>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_553>.2d, v<high_coefficients_551>.2d, v<pair_shifts_9>.2d
    addp v<addp_554>.2d, v<ushl_552>.2d, v<ushl_553>.2d
    umov x<low_group_555>, v<addp_554>.d[0]
    umov x<high_group_556>, v<addp_554>.d[1]
    add x<low_group_555>, x<low_group_555>, x<carry_10>
    add x<high_group_556>, x<high_group_556>, x<low_group_555>, lsr #32
    lsr x<carry_10>, x<high_group_556>, #32
    and x<low_group_555>, x<low_group_555>, #0xffffffff
    orr x<low_group_555>, x<low_group_555>, x<high_group_556>, lsl #32
    str x<low_group_555>, [x0, #160]
    ldr d<narrow_residue_557>, [x3, #424]
    uxtl v<wide_residue_558>.4s, v<narrow_residue_557>.4h
    ldr d<narrow_residue_559>, [x3, #680]
    uxtl v<wide_residue_560>.4s, v<narrow_residue_559>.4h
    ldr d<narrow_residue_561>, [x3, #936]
    uxtl v<wide_residue_562>.4s, v<narrow_residue_561>.4h
    sub v<sub_563>.4s, v<wide_residue_560>.4s, v<wide_residue_558>.4s
    mul v<mul_564>.4s, v<sub_563>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_565>.4s, v<sub_563>.4s, v<reciprocal1_5>.4s
    mls v<mul_564>.4s, v<sqrdmulh_565>.4s, v<q1_2>.4s
    sshr v<sign_566>.4s, v<mul_564>.4s, #31
    and v<and_567>.16b, v<sign_566>.16b, v<q1_2>.16b
    add v<add_568>.4s, v<mul_564>.4s, v<and_567>.4s
    mla v<wide_residue_558>.4s, v<add_568>.4s, v<q0_1>.4s
    sub v<sub_569>.4s, v<wide_residue_562>.4s, v<wide_residue_558>.4s
    mul v<mul_570>.4s, v<sub_569>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_571>.4s, v<sub_569>.4s, v<reciprocal2_7>.4s
    mls v<mul_570>.4s, v<sqrdmulh_571>.4s, v<q2_3>.4s
    sshr v<sign_572>.4s, v<mul_570>.4s, #31
    and v<and_573>.16b, v<sign_572>.16b, v<q2_3>.16b
    add v<add_574>.4s, v<mul_570>.4s, v<and_573>.4s
    ext v<residue_high_575>.16b, v<wide_residue_558>.16b, v<wide_residue_558>.16b, #8
    uxtl v<low_coefficients_576>.2d, v<wide_residue_558>.2s
    uxtl v<high_coefficients_577>.2d, v<residue_high_575>.2s
    umlal v<low_coefficients_576>.2d, v<add_574>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_577>.2d, v<add_574>.4s, v<q01_8>.4s
    ushl v<ushl_578>.2d, v<low_coefficients_576>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_579>.2d, v<high_coefficients_577>.2d, v<pair_shifts_9>.2d
    addp v<addp_580>.2d, v<ushl_578>.2d, v<ushl_579>.2d
    umov x<low_group_581>, v<addp_580>.d[0]
    umov x<high_group_582>, v<addp_580>.d[1]
    add x<low_group_581>, x<low_group_581>, x<carry_10>
    add x<high_group_582>, x<high_group_582>, x<low_group_581>, lsr #32
    lsr x<carry_10>, x<high_group_582>, #32
    and x<low_group_581>, x<low_group_581>, #0xffffffff
    orr x<low_group_581>, x<low_group_581>, x<high_group_582>, lsl #32
    str x<low_group_581>, [x0, #168]
    ldr d<narrow_residue_583>, [x3, #432]
    uxtl v<wide_residue_584>.4s, v<narrow_residue_583>.4h
    ldr d<narrow_residue_585>, [x3, #688]
    uxtl v<wide_residue_586>.4s, v<narrow_residue_585>.4h
    ldr d<narrow_residue_587>, [x3, #944]
    uxtl v<wide_residue_588>.4s, v<narrow_residue_587>.4h
    sub v<sub_589>.4s, v<wide_residue_586>.4s, v<wide_residue_584>.4s
    mul v<mul_590>.4s, v<sub_589>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_591>.4s, v<sub_589>.4s, v<reciprocal1_5>.4s
    mls v<mul_590>.4s, v<sqrdmulh_591>.4s, v<q1_2>.4s
    sshr v<sign_592>.4s, v<mul_590>.4s, #31
    and v<and_593>.16b, v<sign_592>.16b, v<q1_2>.16b
    add v<add_594>.4s, v<mul_590>.4s, v<and_593>.4s
    mla v<wide_residue_584>.4s, v<add_594>.4s, v<q0_1>.4s
    sub v<sub_595>.4s, v<wide_residue_588>.4s, v<wide_residue_584>.4s
    mul v<mul_596>.4s, v<sub_595>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_597>.4s, v<sub_595>.4s, v<reciprocal2_7>.4s
    mls v<mul_596>.4s, v<sqrdmulh_597>.4s, v<q2_3>.4s
    sshr v<sign_598>.4s, v<mul_596>.4s, #31
    and v<and_599>.16b, v<sign_598>.16b, v<q2_3>.16b
    add v<add_600>.4s, v<mul_596>.4s, v<and_599>.4s
    ext v<residue_high_601>.16b, v<wide_residue_584>.16b, v<wide_residue_584>.16b, #8
    uxtl v<low_coefficients_602>.2d, v<wide_residue_584>.2s
    uxtl v<high_coefficients_603>.2d, v<residue_high_601>.2s
    umlal v<low_coefficients_602>.2d, v<add_600>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_603>.2d, v<add_600>.4s, v<q01_8>.4s
    ushl v<ushl_604>.2d, v<low_coefficients_602>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_605>.2d, v<high_coefficients_603>.2d, v<pair_shifts_9>.2d
    addp v<addp_606>.2d, v<ushl_604>.2d, v<ushl_605>.2d
    umov x<low_group_607>, v<addp_606>.d[0]
    umov x<high_group_608>, v<addp_606>.d[1]
    add x<low_group_607>, x<low_group_607>, x<carry_10>
    add x<high_group_608>, x<high_group_608>, x<low_group_607>, lsr #32
    lsr x<carry_10>, x<high_group_608>, #32
    and x<low_group_607>, x<low_group_607>, #0xffffffff
    orr x<low_group_607>, x<low_group_607>, x<high_group_608>, lsl #32
    str x<low_group_607>, [x0, #176]
    ldr d<narrow_residue_609>, [x3, #440]
    uxtl v<wide_residue_610>.4s, v<narrow_residue_609>.4h
    ldr d<narrow_residue_611>, [x3, #696]
    uxtl v<wide_residue_612>.4s, v<narrow_residue_611>.4h
    ldr d<narrow_residue_613>, [x3, #952]
    uxtl v<wide_residue_614>.4s, v<narrow_residue_613>.4h
    sub v<sub_615>.4s, v<wide_residue_612>.4s, v<wide_residue_610>.4s
    mul v<mul_616>.4s, v<sub_615>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_617>.4s, v<sub_615>.4s, v<reciprocal1_5>.4s
    mls v<mul_616>.4s, v<sqrdmulh_617>.4s, v<q1_2>.4s
    sshr v<sign_618>.4s, v<mul_616>.4s, #31
    and v<and_619>.16b, v<sign_618>.16b, v<q1_2>.16b
    add v<add_620>.4s, v<mul_616>.4s, v<and_619>.4s
    mla v<wide_residue_610>.4s, v<add_620>.4s, v<q0_1>.4s
    sub v<sub_621>.4s, v<wide_residue_614>.4s, v<wide_residue_610>.4s
    mul v<mul_622>.4s, v<sub_621>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_623>.4s, v<sub_621>.4s, v<reciprocal2_7>.4s
    mls v<mul_622>.4s, v<sqrdmulh_623>.4s, v<q2_3>.4s
    sshr v<sign_624>.4s, v<mul_622>.4s, #31
    and v<and_625>.16b, v<sign_624>.16b, v<q2_3>.16b
    add v<add_626>.4s, v<mul_622>.4s, v<and_625>.4s
    ext v<residue_high_627>.16b, v<wide_residue_610>.16b, v<wide_residue_610>.16b, #8
    uxtl v<low_coefficients_628>.2d, v<wide_residue_610>.2s
    uxtl v<high_coefficients_629>.2d, v<residue_high_627>.2s
    umlal v<low_coefficients_628>.2d, v<add_626>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_629>.2d, v<add_626>.4s, v<q01_8>.4s
    ushl v<ushl_630>.2d, v<low_coefficients_628>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_631>.2d, v<high_coefficients_629>.2d, v<pair_shifts_9>.2d
    addp v<addp_632>.2d, v<ushl_630>.2d, v<ushl_631>.2d
    umov x<low_group_633>, v<addp_632>.d[0]
    umov x<high_group_634>, v<addp_632>.d[1]
    add x<low_group_633>, x<low_group_633>, x<carry_10>
    add x<high_group_634>, x<high_group_634>, x<low_group_633>, lsr #32
    lsr x<carry_10>, x<high_group_634>, #32
    and x<low_group_633>, x<low_group_633>, #0xffffffff
    orr x<low_group_633>, x<low_group_633>, x<high_group_634>, lsl #32
    str x<low_group_633>, [x0, #184]
    ldr d<narrow_residue_635>, [x3, #448]
    uxtl v<wide_residue_636>.4s, v<narrow_residue_635>.4h
    ldr d<narrow_residue_637>, [x3, #704]
    uxtl v<wide_residue_638>.4s, v<narrow_residue_637>.4h
    ldr d<narrow_residue_639>, [x3, #960]
    uxtl v<wide_residue_640>.4s, v<narrow_residue_639>.4h
    sub v<sub_641>.4s, v<wide_residue_638>.4s, v<wide_residue_636>.4s
    mul v<mul_642>.4s, v<sub_641>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_643>.4s, v<sub_641>.4s, v<reciprocal1_5>.4s
    mls v<mul_642>.4s, v<sqrdmulh_643>.4s, v<q1_2>.4s
    sshr v<sign_644>.4s, v<mul_642>.4s, #31
    and v<and_645>.16b, v<sign_644>.16b, v<q1_2>.16b
    add v<add_646>.4s, v<mul_642>.4s, v<and_645>.4s
    mla v<wide_residue_636>.4s, v<add_646>.4s, v<q0_1>.4s
    sub v<sub_647>.4s, v<wide_residue_640>.4s, v<wide_residue_636>.4s
    mul v<mul_648>.4s, v<sub_647>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_649>.4s, v<sub_647>.4s, v<reciprocal2_7>.4s
    mls v<mul_648>.4s, v<sqrdmulh_649>.4s, v<q2_3>.4s
    sshr v<sign_650>.4s, v<mul_648>.4s, #31
    and v<and_651>.16b, v<sign_650>.16b, v<q2_3>.16b
    add v<add_652>.4s, v<mul_648>.4s, v<and_651>.4s
    ext v<residue_high_653>.16b, v<wide_residue_636>.16b, v<wide_residue_636>.16b, #8
    uxtl v<low_coefficients_654>.2d, v<wide_residue_636>.2s
    uxtl v<high_coefficients_655>.2d, v<residue_high_653>.2s
    umlal v<low_coefficients_654>.2d, v<add_652>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_655>.2d, v<add_652>.4s, v<q01_8>.4s
    ushl v<ushl_656>.2d, v<low_coefficients_654>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_657>.2d, v<high_coefficients_655>.2d, v<pair_shifts_9>.2d
    addp v<addp_658>.2d, v<ushl_656>.2d, v<ushl_657>.2d
    umov x<low_group_659>, v<addp_658>.d[0]
    umov x<high_group_660>, v<addp_658>.d[1]
    add x<low_group_659>, x<low_group_659>, x<carry_10>
    add x<high_group_660>, x<high_group_660>, x<low_group_659>, lsr #32
    lsr x<carry_10>, x<high_group_660>, #32
    and x<low_group_659>, x<low_group_659>, #0xffffffff
    orr x<low_group_659>, x<low_group_659>, x<high_group_660>, lsl #32
    str x<low_group_659>, [x0, #192]
    ldr d<narrow_residue_661>, [x3, #456]
    uxtl v<wide_residue_662>.4s, v<narrow_residue_661>.4h
    ldr d<narrow_residue_663>, [x3, #712]
    uxtl v<wide_residue_664>.4s, v<narrow_residue_663>.4h
    ldr d<narrow_residue_665>, [x3, #968]
    uxtl v<wide_residue_666>.4s, v<narrow_residue_665>.4h
    sub v<sub_667>.4s, v<wide_residue_664>.4s, v<wide_residue_662>.4s
    mul v<mul_668>.4s, v<sub_667>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_669>.4s, v<sub_667>.4s, v<reciprocal1_5>.4s
    mls v<mul_668>.4s, v<sqrdmulh_669>.4s, v<q1_2>.4s
    sshr v<sign_670>.4s, v<mul_668>.4s, #31
    and v<and_671>.16b, v<sign_670>.16b, v<q1_2>.16b
    add v<add_672>.4s, v<mul_668>.4s, v<and_671>.4s
    mla v<wide_residue_662>.4s, v<add_672>.4s, v<q0_1>.4s
    sub v<sub_673>.4s, v<wide_residue_666>.4s, v<wide_residue_662>.4s
    mul v<mul_674>.4s, v<sub_673>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_675>.4s, v<sub_673>.4s, v<reciprocal2_7>.4s
    mls v<mul_674>.4s, v<sqrdmulh_675>.4s, v<q2_3>.4s
    sshr v<sign_676>.4s, v<mul_674>.4s, #31
    and v<and_677>.16b, v<sign_676>.16b, v<q2_3>.16b
    add v<add_678>.4s, v<mul_674>.4s, v<and_677>.4s
    ext v<residue_high_679>.16b, v<wide_residue_662>.16b, v<wide_residue_662>.16b, #8
    uxtl v<low_coefficients_680>.2d, v<wide_residue_662>.2s
    uxtl v<high_coefficients_681>.2d, v<residue_high_679>.2s
    umlal v<low_coefficients_680>.2d, v<add_678>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_681>.2d, v<add_678>.4s, v<q01_8>.4s
    ushl v<ushl_682>.2d, v<low_coefficients_680>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_683>.2d, v<high_coefficients_681>.2d, v<pair_shifts_9>.2d
    addp v<addp_684>.2d, v<ushl_682>.2d, v<ushl_683>.2d
    umov x<low_group_685>, v<addp_684>.d[0]
    umov x<high_group_686>, v<addp_684>.d[1]
    add x<low_group_685>, x<low_group_685>, x<carry_10>
    add x<high_group_686>, x<high_group_686>, x<low_group_685>, lsr #32
    lsr x<carry_10>, x<high_group_686>, #32
    and x<low_group_685>, x<low_group_685>, #0xffffffff
    orr x<low_group_685>, x<low_group_685>, x<high_group_686>, lsl #32
    str x<low_group_685>, [x0, #200]
    ldr d<narrow_residue_687>, [x3, #464]
    uxtl v<wide_residue_688>.4s, v<narrow_residue_687>.4h
    ldr d<narrow_residue_689>, [x3, #720]
    uxtl v<wide_residue_690>.4s, v<narrow_residue_689>.4h
    ldr d<narrow_residue_691>, [x3, #976]
    uxtl v<wide_residue_692>.4s, v<narrow_residue_691>.4h
    sub v<sub_693>.4s, v<wide_residue_690>.4s, v<wide_residue_688>.4s
    mul v<mul_694>.4s, v<sub_693>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_695>.4s, v<sub_693>.4s, v<reciprocal1_5>.4s
    mls v<mul_694>.4s, v<sqrdmulh_695>.4s, v<q1_2>.4s
    sshr v<sign_696>.4s, v<mul_694>.4s, #31
    and v<and_697>.16b, v<sign_696>.16b, v<q1_2>.16b
    add v<add_698>.4s, v<mul_694>.4s, v<and_697>.4s
    mla v<wide_residue_688>.4s, v<add_698>.4s, v<q0_1>.4s
    sub v<sub_699>.4s, v<wide_residue_692>.4s, v<wide_residue_688>.4s
    mul v<mul_700>.4s, v<sub_699>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_701>.4s, v<sub_699>.4s, v<reciprocal2_7>.4s
    mls v<mul_700>.4s, v<sqrdmulh_701>.4s, v<q2_3>.4s
    sshr v<sign_702>.4s, v<mul_700>.4s, #31
    and v<and_703>.16b, v<sign_702>.16b, v<q2_3>.16b
    add v<add_704>.4s, v<mul_700>.4s, v<and_703>.4s
    ext v<residue_high_705>.16b, v<wide_residue_688>.16b, v<wide_residue_688>.16b, #8
    uxtl v<low_coefficients_706>.2d, v<wide_residue_688>.2s
    uxtl v<high_coefficients_707>.2d, v<residue_high_705>.2s
    umlal v<low_coefficients_706>.2d, v<add_704>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_707>.2d, v<add_704>.4s, v<q01_8>.4s
    ushl v<ushl_708>.2d, v<low_coefficients_706>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_709>.2d, v<high_coefficients_707>.2d, v<pair_shifts_9>.2d
    addp v<addp_710>.2d, v<ushl_708>.2d, v<ushl_709>.2d
    umov x<low_group_711>, v<addp_710>.d[0]
    umov x<high_group_712>, v<addp_710>.d[1]
    add x<low_group_711>, x<low_group_711>, x<carry_10>
    add x<high_group_712>, x<high_group_712>, x<low_group_711>, lsr #32
    lsr x<carry_10>, x<high_group_712>, #32
    and x<low_group_711>, x<low_group_711>, #0xffffffff
    orr x<low_group_711>, x<low_group_711>, x<high_group_712>, lsl #32
    str x<low_group_711>, [x0, #208]
    ldr d<narrow_residue_713>, [x3, #472]
    uxtl v<wide_residue_714>.4s, v<narrow_residue_713>.4h
    ldr d<narrow_residue_715>, [x3, #728]
    uxtl v<wide_residue_716>.4s, v<narrow_residue_715>.4h
    ldr d<narrow_residue_717>, [x3, #984]
    uxtl v<wide_residue_718>.4s, v<narrow_residue_717>.4h
    sub v<sub_719>.4s, v<wide_residue_716>.4s, v<wide_residue_714>.4s
    mul v<mul_720>.4s, v<sub_719>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_721>.4s, v<sub_719>.4s, v<reciprocal1_5>.4s
    mls v<mul_720>.4s, v<sqrdmulh_721>.4s, v<q1_2>.4s
    sshr v<sign_722>.4s, v<mul_720>.4s, #31
    and v<and_723>.16b, v<sign_722>.16b, v<q1_2>.16b
    add v<add_724>.4s, v<mul_720>.4s, v<and_723>.4s
    mla v<wide_residue_714>.4s, v<add_724>.4s, v<q0_1>.4s
    sub v<sub_725>.4s, v<wide_residue_718>.4s, v<wide_residue_714>.4s
    mul v<mul_726>.4s, v<sub_725>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_727>.4s, v<sub_725>.4s, v<reciprocal2_7>.4s
    mls v<mul_726>.4s, v<sqrdmulh_727>.4s, v<q2_3>.4s
    sshr v<sign_728>.4s, v<mul_726>.4s, #31
    and v<and_729>.16b, v<sign_728>.16b, v<q2_3>.16b
    add v<add_730>.4s, v<mul_726>.4s, v<and_729>.4s
    ext v<residue_high_731>.16b, v<wide_residue_714>.16b, v<wide_residue_714>.16b, #8
    uxtl v<low_coefficients_732>.2d, v<wide_residue_714>.2s
    uxtl v<high_coefficients_733>.2d, v<residue_high_731>.2s
    umlal v<low_coefficients_732>.2d, v<add_730>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_733>.2d, v<add_730>.4s, v<q01_8>.4s
    ushl v<ushl_734>.2d, v<low_coefficients_732>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_735>.2d, v<high_coefficients_733>.2d, v<pair_shifts_9>.2d
    addp v<addp_736>.2d, v<ushl_734>.2d, v<ushl_735>.2d
    umov x<low_group_737>, v<addp_736>.d[0]
    umov x<high_group_738>, v<addp_736>.d[1]
    add x<low_group_737>, x<low_group_737>, x<carry_10>
    add x<high_group_738>, x<high_group_738>, x<low_group_737>, lsr #32
    lsr x<carry_10>, x<high_group_738>, #32
    and x<low_group_737>, x<low_group_737>, #0xffffffff
    orr x<low_group_737>, x<low_group_737>, x<high_group_738>, lsl #32
    str x<low_group_737>, [x0, #216]
    ldr d<narrow_residue_739>, [x3, #480]
    uxtl v<wide_residue_740>.4s, v<narrow_residue_739>.4h
    ldr d<narrow_residue_741>, [x3, #736]
    uxtl v<wide_residue_742>.4s, v<narrow_residue_741>.4h
    ldr d<narrow_residue_743>, [x3, #992]
    uxtl v<wide_residue_744>.4s, v<narrow_residue_743>.4h
    sub v<sub_745>.4s, v<wide_residue_742>.4s, v<wide_residue_740>.4s
    mul v<mul_746>.4s, v<sub_745>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_747>.4s, v<sub_745>.4s, v<reciprocal1_5>.4s
    mls v<mul_746>.4s, v<sqrdmulh_747>.4s, v<q1_2>.4s
    sshr v<sign_748>.4s, v<mul_746>.4s, #31
    and v<and_749>.16b, v<sign_748>.16b, v<q1_2>.16b
    add v<add_750>.4s, v<mul_746>.4s, v<and_749>.4s
    mla v<wide_residue_740>.4s, v<add_750>.4s, v<q0_1>.4s
    sub v<sub_751>.4s, v<wide_residue_744>.4s, v<wide_residue_740>.4s
    mul v<mul_752>.4s, v<sub_751>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_753>.4s, v<sub_751>.4s, v<reciprocal2_7>.4s
    mls v<mul_752>.4s, v<sqrdmulh_753>.4s, v<q2_3>.4s
    sshr v<sign_754>.4s, v<mul_752>.4s, #31
    and v<and_755>.16b, v<sign_754>.16b, v<q2_3>.16b
    add v<add_756>.4s, v<mul_752>.4s, v<and_755>.4s
    ext v<residue_high_757>.16b, v<wide_residue_740>.16b, v<wide_residue_740>.16b, #8
    uxtl v<low_coefficients_758>.2d, v<wide_residue_740>.2s
    uxtl v<high_coefficients_759>.2d, v<residue_high_757>.2s
    umlal v<low_coefficients_758>.2d, v<add_756>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_759>.2d, v<add_756>.4s, v<q01_8>.4s
    ushl v<ushl_760>.2d, v<low_coefficients_758>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_761>.2d, v<high_coefficients_759>.2d, v<pair_shifts_9>.2d
    addp v<addp_762>.2d, v<ushl_760>.2d, v<ushl_761>.2d
    umov x<low_group_763>, v<addp_762>.d[0]
    umov x<high_group_764>, v<addp_762>.d[1]
    add x<low_group_763>, x<low_group_763>, x<carry_10>
    add x<high_group_764>, x<high_group_764>, x<low_group_763>, lsr #32
    lsr x<carry_10>, x<high_group_764>, #32
    and x<low_group_763>, x<low_group_763>, #0xffffffff
    orr x<low_group_763>, x<low_group_763>, x<high_group_764>, lsl #32
    str x<low_group_763>, [x0, #224]
    ldr d<narrow_residue_765>, [x3, #488]
    uxtl v<wide_residue_766>.4s, v<narrow_residue_765>.4h
    ldr d<narrow_residue_767>, [x3, #744]
    uxtl v<wide_residue_768>.4s, v<narrow_residue_767>.4h
    ldr d<narrow_residue_769>, [x3, #1000]
    uxtl v<wide_residue_770>.4s, v<narrow_residue_769>.4h
    sub v<sub_771>.4s, v<wide_residue_768>.4s, v<wide_residue_766>.4s
    mul v<mul_772>.4s, v<sub_771>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_773>.4s, v<sub_771>.4s, v<reciprocal1_5>.4s
    mls v<mul_772>.4s, v<sqrdmulh_773>.4s, v<q1_2>.4s
    sshr v<sign_774>.4s, v<mul_772>.4s, #31
    and v<and_775>.16b, v<sign_774>.16b, v<q1_2>.16b
    add v<add_776>.4s, v<mul_772>.4s, v<and_775>.4s
    mla v<wide_residue_766>.4s, v<add_776>.4s, v<q0_1>.4s
    sub v<sub_777>.4s, v<wide_residue_770>.4s, v<wide_residue_766>.4s
    mul v<mul_778>.4s, v<sub_777>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_779>.4s, v<sub_777>.4s, v<reciprocal2_7>.4s
    mls v<mul_778>.4s, v<sqrdmulh_779>.4s, v<q2_3>.4s
    sshr v<sign_780>.4s, v<mul_778>.4s, #31
    and v<and_781>.16b, v<sign_780>.16b, v<q2_3>.16b
    add v<add_782>.4s, v<mul_778>.4s, v<and_781>.4s
    ext v<residue_high_783>.16b, v<wide_residue_766>.16b, v<wide_residue_766>.16b, #8
    uxtl v<low_coefficients_784>.2d, v<wide_residue_766>.2s
    uxtl v<high_coefficients_785>.2d, v<residue_high_783>.2s
    umlal v<low_coefficients_784>.2d, v<add_782>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_785>.2d, v<add_782>.4s, v<q01_8>.4s
    ushl v<ushl_786>.2d, v<low_coefficients_784>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_787>.2d, v<high_coefficients_785>.2d, v<pair_shifts_9>.2d
    addp v<addp_788>.2d, v<ushl_786>.2d, v<ushl_787>.2d
    umov x<low_group_789>, v<addp_788>.d[0]
    umov x<high_group_790>, v<addp_788>.d[1]
    add x<low_group_789>, x<low_group_789>, x<carry_10>
    add x<high_group_790>, x<high_group_790>, x<low_group_789>, lsr #32
    lsr x<carry_10>, x<high_group_790>, #32
    and x<low_group_789>, x<low_group_789>, #0xffffffff
    orr x<low_group_789>, x<low_group_789>, x<high_group_790>, lsl #32
    str x<low_group_789>, [x0, #232]
    ldr d<narrow_residue_791>, [x3, #496]
    uxtl v<wide_residue_792>.4s, v<narrow_residue_791>.4h
    ldr d<narrow_residue_793>, [x3, #752]
    uxtl v<wide_residue_794>.4s, v<narrow_residue_793>.4h
    ldr d<narrow_residue_795>, [x3, #1008]
    uxtl v<wide_residue_796>.4s, v<narrow_residue_795>.4h
    sub v<sub_797>.4s, v<wide_residue_794>.4s, v<wide_residue_792>.4s
    mul v<mul_798>.4s, v<sub_797>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_799>.4s, v<sub_797>.4s, v<reciprocal1_5>.4s
    mls v<mul_798>.4s, v<sqrdmulh_799>.4s, v<q1_2>.4s
    sshr v<sign_800>.4s, v<mul_798>.4s, #31
    and v<and_801>.16b, v<sign_800>.16b, v<q1_2>.16b
    add v<add_802>.4s, v<mul_798>.4s, v<and_801>.4s
    mla v<wide_residue_792>.4s, v<add_802>.4s, v<q0_1>.4s
    sub v<sub_803>.4s, v<wide_residue_796>.4s, v<wide_residue_792>.4s
    mul v<mul_804>.4s, v<sub_803>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_805>.4s, v<sub_803>.4s, v<reciprocal2_7>.4s
    mls v<mul_804>.4s, v<sqrdmulh_805>.4s, v<q2_3>.4s
    sshr v<sign_806>.4s, v<mul_804>.4s, #31
    and v<and_807>.16b, v<sign_806>.16b, v<q2_3>.16b
    add v<add_808>.4s, v<mul_804>.4s, v<and_807>.4s
    ext v<residue_high_809>.16b, v<wide_residue_792>.16b, v<wide_residue_792>.16b, #8
    uxtl v<low_coefficients_810>.2d, v<wide_residue_792>.2s
    uxtl v<high_coefficients_811>.2d, v<residue_high_809>.2s
    umlal v<low_coefficients_810>.2d, v<add_808>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_811>.2d, v<add_808>.4s, v<q01_8>.4s
    ushl v<ushl_812>.2d, v<low_coefficients_810>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_813>.2d, v<high_coefficients_811>.2d, v<pair_shifts_9>.2d
    addp v<addp_814>.2d, v<ushl_812>.2d, v<ushl_813>.2d
    umov x<low_group_815>, v<addp_814>.d[0]
    umov x<high_group_816>, v<addp_814>.d[1]
    add x<low_group_815>, x<low_group_815>, x<carry_10>
    add x<high_group_816>, x<high_group_816>, x<low_group_815>, lsr #32
    lsr x<carry_10>, x<high_group_816>, #32
    and x<low_group_815>, x<low_group_815>, #0xffffffff
    orr x<low_group_815>, x<low_group_815>, x<high_group_816>, lsl #32
    str x<low_group_815>, [x0, #240]
    ldr d<narrow_residue_817>, [x3, #504]
    uxtl v<wide_residue_818>.4s, v<narrow_residue_817>.4h
    ldr d<narrow_residue_819>, [x3, #760]
    uxtl v<wide_residue_820>.4s, v<narrow_residue_819>.4h
    ldr d<narrow_residue_821>, [x3, #1016]
    uxtl v<wide_residue_822>.4s, v<narrow_residue_821>.4h
    sub v<sub_823>.4s, v<wide_residue_820>.4s, v<wide_residue_818>.4s
    mul v<mul_824>.4s, v<sub_823>.4s, v<alpha1_4>.4s
    sqrdmulh v<sqrdmulh_825>.4s, v<sub_823>.4s, v<reciprocal1_5>.4s
    mls v<mul_824>.4s, v<sqrdmulh_825>.4s, v<q1_2>.4s
    sshr v<sign_826>.4s, v<mul_824>.4s, #31
    and v<and_827>.16b, v<sign_826>.16b, v<q1_2>.16b
    add v<add_828>.4s, v<mul_824>.4s, v<and_827>.4s
    mla v<wide_residue_818>.4s, v<add_828>.4s, v<q0_1>.4s
    sub v<sub_829>.4s, v<wide_residue_822>.4s, v<wide_residue_818>.4s
    mul v<mul_830>.4s, v<sub_829>.4s, v<alpha2_6>.4s
    sqrdmulh v<sqrdmulh_831>.4s, v<sub_829>.4s, v<reciprocal2_7>.4s
    mls v<mul_830>.4s, v<sqrdmulh_831>.4s, v<q2_3>.4s
    sshr v<sign_832>.4s, v<mul_830>.4s, #31
    and v<and_833>.16b, v<sign_832>.16b, v<q2_3>.16b
    add v<add_834>.4s, v<mul_830>.4s, v<and_833>.4s
    ext v<residue_high_835>.16b, v<wide_residue_818>.16b, v<wide_residue_818>.16b, #8
    uxtl v<low_coefficients_836>.2d, v<wide_residue_818>.2s
    uxtl v<high_coefficients_837>.2d, v<residue_high_835>.2s
    umlal v<low_coefficients_836>.2d, v<add_834>.2s, v<q01_8>.2s
    umlal2 v<high_coefficients_837>.2d, v<add_834>.4s, v<q01_8>.4s
    ushl v<ushl_838>.2d, v<low_coefficients_836>.2d, v<pair_shifts_9>.2d
    ushl v<ushl_839>.2d, v<high_coefficients_837>.2d, v<pair_shifts_9>.2d
    addp v<addp_840>.2d, v<ushl_838>.2d, v<ushl_839>.2d
    umov x<low_group_841>, v<addp_840>.d[0]
    umov x<high_group_842>, v<addp_840>.d[1]
    add x<low_group_841>, x<low_group_841>, x<carry_10>
    add x<high_group_842>, x<high_group_842>, x<low_group_841>, lsr #32
    lsr x<carry_10>, x<high_group_842>, #32
    and x<low_group_841>, x<low_group_841>, #0xffffffff
    orr x<low_group_841>, x<low_group_841>, x<high_group_842>, lsl #32
    str x<low_group_841>, [x0, #248]
slothy_zone9_end:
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
    .word 25100289, 149684973, 210959516, 148962629
    .word 112721924, 672206115, 947122374, 668726205
    .word 100075305, 4170056761, 171638486, 4163177405
    .word 449388583, 3734049526, 770505414, 3703125174
    .word 4094627013, 102626065, 4122477585, 4217830354
    .word 3395303768, 460637676, 3520401987, 3948342587
    .word 40305880, 60557305, 4220325428, 41813551
    .word 181016000, 271918029, 3959766984, 187767749
    .word 233115105, 51705696, 4239592003, 126809593
    .word 1046822483, 231987525, 4046269973, 569234169
    .word 4063228428, 4268624395, 4169137447, 4208461030
    .word 3254108504, 4176686361, 3729716022, 3906475519
    .word 4060084205, 8649533, 213580918, 199491611
    .word 3239959486, 38595230, 958853148, 895811705
    .word 215808380, 4250597879, 194513866, 4127717836
    .word 968876734, 4095468774, 873477361, 3543655461
    .word 49086465, 4249222300, 70846249, 197000918
    .word 220397572, 4089311430, 318119975, 884406982
    .word 4077980869, 4224844817, 133760216, 103747124
    .word 3320592728, 3980071491, 600643008, 465911752
    .word 4150267361, 4126739011, 168555020, 82246951
    .word 3645193811, 3539545621, 756662616, 369095478
    .word 4215142381, 1834102, 4193778044, 4190899146
    .word 3936279486, 7991324, 3840336574, 3827643633
    .word 4238082049, 4275439401, 68226245, 238290136
    .word 4039507972, 4207288359, 306395480, 1070077376
    .word 172166625, 4247253516, 4235655149, 197851516
    .word 773144147, 4080451928, 4028423102, 888267454
    .word 120127489, 81267909, 4060876257, 4185716717
    .word 539426820, 364919128, 3243785811, 3804158910
    .word 214237185, 4159507937, 214237185, 4159507937
    .word 962068484, 3686678099, 962068484, 3686678099
    .word 232849409, 232849409, 232849409, 232849409
    .word 1045626884, 1045626884, 1045626884, 1045626884
.Lmul1024_ntt_p0_inverse:
    .word 167313409, 4100458036, 44495926, 4079224329
    .word 751370244, 3421510619, 199609103, 3326155546
    .word 4095477380, 4081516517, 4286382986, 234947779
    .word 3399163202, 3336241031, 4256436196, 1055069538
    .word 86509587, 125958938, 26346201, 231863797
    .word 388506690, 565373441, 118295754, 1040962279
    .word 4168224244, 55380487, 4243387837, 4061857952
    .word 3725803176, 248720647, 4063089131, 3248170683
    .word 4253217311, 74709457, 4234473932, 4254726151
    .word 4107256237, 335275067, 4023107640, 4114013235
    .word 77265704, 172491822, 4192467951, 200346863
    .word 346745408, 774574789, 3834441149, 899693076
    .word 131855163, 4123456579, 124911914, 4194958279
    .word 591906472, 3524578122, 560923962, 3845647626
    .word 4146133207, 4084073147, 4145283940, 4269931795
    .word 3626360793, 3347909699, 3622768442, 4182307549
    .word 104071169, 101315638, 4293199492, 79889290
    .word 467337220, 454740751, 4287044930, 358748132
    .word 4212787219, 4126474969, 168234484, 144766397
    .word 3925943362, 3538357450, 755449512, 649843179
    .word 4191285791, 4161270220, 70187816, 217054191
    .word 3829121453, 3694379064, 314960448, 974450109
    .word 4098093883, 4224123178, 45873367, 4245881700
    .word 3410675368, 3976856890, 205774809, 4074573626
    .word 4097179649, 59377284, 47777811, 4122807796
    .word 3406757892, 266607938, 214574146, 3521855144
    .word 4056740383, 4226808616, 19591995, 56948951
    .word 3224945069, 3988646464, 87738024, 255516633
    .word 109314049, 234096659, 4213764639, 4174902075
    .word 490864644, 1051206722, 3930112429, 3755591336
    .word 135462913, 4080792095, 135462913, 4080792095
    .word 608305156, 3332948397, 608305156, 3332948397
    .word 4062117889, 4062117889, 4062117889, 4062117889
    .word 3249340420, 3249340420, 3249340420, 3249340420
.Lmul1024_ntt_p0_constants:
    .word 478223489, 478223489, 478223489, 478223489
    .word 595665793, 595665793, 595665793, 595665793
    .word 33554944, 33554944, 33554944, 33554944
    .word 150669563, 150669563, 150669563, 150669563
.Lmul1024_ntt_p1_forward:
    .word 4136173569, 4106160725, 4249615018, 181859400
    .word 3617521668, 3489475604, 4101302588, 775605762
    .word 122945009, 4127846842, 4067162028, 4130667258
    .word 524285752, 3581788956, 3322928249, 3593857682
    .word 178521277, 13301535, 4073457754, 38274818
    .word 761599031, 56547871, 3350012833, 163257829
    .word 52427072, 70844051, 4246997325, 4260429149
    .word 223470388, 301988331, 4090308526, 4147377344
    .word 90632905, 4244767050, 112391456, 114035039
    .word 386451360, 4080797056, 479252891, 486483962
    .word 90506065, 4071426753, 201850977, 4102229012
    .word 386076198, 3341299169, 861143454, 3472700295
    .word 125106299, 15926126, 4133161560, 4186569640
    .word 533520364, 67964578, 3604687905, 3832343928
    .word 45548103, 164952266, 201460110, 4068935900
    .word 194316727, 703521085, 859449539, 3330680268
    .word 173342721, 4098423466, 4055563761, 4210751404
    .word 739508228, 3456297276, 3273455416, 3935493241
    .word 4146005181, 117573722, 4271110464, 4250732877
    .word 3659469879, 501556129, 4192985908, 4106233774
    .word 21689033, 157283616, 180421457, 202637409
    .word 92325792, 670749083, 769723942, 864485790
    .word 57604219, 4222093912, 4173988423, 148638094
    .word 245555180, 3984075809, 3778873783, 634136771
    .word 4205445121, 4155309553, 140117181, 156105024
    .word 3913023492, 3698980664, 597759031, 665772852
    .word 4112577225, 6357841, 173602939, 160301639
    .word 3516647328, 27135526, 740417516, 683870647
    .word 4260429825, 4181722301, 55702217, 38271099
    .word 4147642372, 3811841079, 237422496, 163045356
    .word 79495169, 4168872649, 79495169, 4168872649
    .word 339148804, 3756836768, 339148804, 3756836768
    .word 4073259009, 4073259009, 4073259009, 4073259009
    .word 3349151748, 3349151748, 3349151748, 3349151748
.Lmul1024_ntt_p1_inverse:
    .word 226033665, 4093572900, 4130141810, 4249421622
    .word 964296708, 3435584052, 3591558973, 4100660931
    .word 108527033, 161809496, 4279104936, 4169989266
    .word 462747209, 690295432, 4227060703, 3761566046
    .word 192743301, 4093178860, 223608735, 4204524863
    .word 822288404, 3433876601, 953744994, 3908948511
    .word 4180999343, 4182701729, 50203360, 4204461750
    .word 3808555482, 3815823366, 214183525, 3908631168
    .word 34606391, 47973027, 4224251571, 4242604397
    .word 147667040, 204671808, 3993098322, 4071556629
    .word 4256696000, 221575422, 4281792422, 4116449505
    .word 4131724492, 945021467, 4238531679, 3533383137
    .word 164428611, 227869958, 167184468, 4172090950
    .word 701230025, 972100974, 713237383, 3770760420
    .word 4113170959, 45419448, 188810582, 158856619
    .word 3519416520, 193737214, 805508804, 677499884
    .word 4146331649, 121042546, 72940985, 4237489576
    .word 3660840964, 516151101, 310965833, 4049523679
    .word 4092331909, 4114612127, 4137811119, 4273343200
    .word 3430490132, 3525312098, 3624333786, 4202704485
    .word 44240183, 23983795, 4177397440, 149026726
    .word 188758112, 102094930, 3793427660, 635559007
    .word 84343619, 239470676, 196608527, 4121625942
    .word 359590857, 1021584263, 838731976, 3555464900
    .word 4134666241, 4121492921, 4288612229, 182516911
    .word 3611099140, 3554670153, 4267843604, 778432986
    .word 4138929463, 4154853056, 139787075, 89522703
    .word 3629267040, 3697220812, 596110281, 381946056
    .word 4256759809, 4239329157, 113249591, 34601795
    .word 4131979268, 4057604116, 483145824, 147385289
    .word 126156801, 4215475511, 126156801, 4215475511
    .word 538181636, 3955832928, 538181636, 3955832928
    .word 221708289, 221708289, 221708289, 221708289
    .word 945815556, 945815556, 945815556, 945815556
.Lmul1024_ntt_p1_constants:
    .word 503389697, 503389697, 503389697, 503389697
    .word 3791774209, 3791774209, 3791774209, 3791774209
    .word 33554944, 33554944, 33554944, 33554944
    .word 143132808, 143132808, 143132808, 143132808
.Lmul1024_ntt_p2_forward:
    .word 161087489, 4107077291, 207094730, 4095800349
    .word 665059332, 3519290247, 854986661, 3472477933
    .word 99545581, 246678358, 4044551610, 3935092
    .word 410764773, 1018432966, 3260929430, 16265033
    .word 4245156613, 173083170, 4293131400, 4171694231
    .word 4089105001, 714549717, 4287164846, 3786015343
    .word 237113021, 61607444, 85590869, 4232384016
    .word 978926809, 254360095, 353373634, 4036573711
    .word 4091807658, 149421800, 73660724, 4046453042
    .word 3456245668, 616692604, 303883248, 3268797416
    .word 127208157, 233177929, 111541262, 4207540531
    .word 525151449, 962661776, 460320694, 3933791212
    .word 4234343047, 4215080723, 4207218476, 11995681
    .word 4044474465, 3965132085, 3932700323, 49555921
    .word 186054109, 189856973, 4211211167, 4257152294
    .word 767940135, 783610571, 3948998124, 4138660922
    .word 111869953, 4095542218, 56029677, 192214458
    .word 461832196, 3471642533, 231130597, 793367958
    .word 170062597, 9960584, 236195517, 235930453
    .word 701876841, 40890798, 975125721, 974065090
    .word 4276619178, 4180867380, 55118557, 4180933646
    .word 4219215780, 3823690736, 227552473, 3823955894
    .word 118747783, 169938732, 4241356253, 4247190431
    .word 490063969, 701578915, 4073444903, 4097502700
    .word 63569921, 4122669549, 4236833541, 55905981
    .word 262471684, 3583428069, 4054764137, 230833369
    .word 4180936618, 4228778717, 254603911, 4221564381
    .word 3824164772, 4021693657, 1050921057, 3991721511
    .word 4058841089, 247329541, 182257578, 4124963463
    .word 3320119300, 1020906089, 752426916, 3592931425
    .word 4077191169, 4068935594, 4077191169, 4068935594
    .word 3395878916, 3361808292, 3395878916, 3361808292
    .word 128581633, 128581633, 128581633, 128581633
    .word 530841604, 530841604, 530841604, 530841604
.Lmul1024_ntt_p2_inverse:
    .word 37879809, 83821274, 4105176161, 4108976947
    .word 156368900, 346033094, 3511423508, 3527085365
    .word 4282976803, 87815647, 79950036, 60750061
    .word 4245432793, 362337839, 329892189, 250602187
    .word 87494009, 4183492301, 4061791218, 4167826615
    .word 361248671, 3834715156, 3332313162, 3769889392
    .word 248640803, 4221372110, 4145612492, 203161880
    .word 1026282279, 3991149592, 3678346256, 838730884
    .word 62650454, 4209439216, 4233428139, 4057919980
    .word 258465884, 3941647857, 4040684094, 3316106721
    .word 123334979, 1965929, 4121887608, 49935838
    .word 509002535, 7929233, 3580431954, 205968939
    .word 4291038459, 250541196, 4048292422, 4195548330
    .word 4278728087, 1034145975, 3276548714, 3884315194
    .word 199233043, 4087876579, 187956278, 4133943637
    .word 822557211, 3439997203, 775745627, 3629966457
    .word 47841281, 53675105, 4125035043, 4176343252
    .word 197525508, 221581844, 3593415129, 3805004125
    .word 114101625, 4239852530, 114226467, 18351820
    .word 471087007, 4067430474, 471388967, 75766800
    .word 4059101270, 4058840235, 4285133123, 4124967800
    .word 3320963164, 3319919166, 4254188327, 3593145938
    .word 4102819067, 4239002182, 199429651, 4183161910
    .word 3501667735, 4063898218, 823343643, 3833196635
    .word 73465857, 4040428067, 66194809, 114095395
    .word 303300612, 3244108249, 273299359, 470864679
    .word 4239128662, 58257731, 172363003, 4231400979
    .word 4064206940, 240304935, 711603607, 4032510491
    .word 170065921, 4112715129, 4047763542, 236129531
    .word 702087172, 3542562719, 3274170460, 974861719
    .word 226033665, 217839702, 226033665, 217839702
    .word 933167108, 899145820, 933167108, 899145820
    .word 4166385665, 4166385665, 4166385665, 4166385665
    .word 3764125700, 3764125700, 3764125700, 3764125700
.Lmul1024_ntt_p2_constants:
    .word 520167169, 520167169, 520167169, 520167169
    .word 3774996737, 3774996737, 3774996737, 3774996737
    .word 33554944, 33554944, 33554944, 33554944
    .word 138545218, 138545218, 138545218, 138545218
.Lmul1024_ntt_crt:
    .word 7297, 7297, 7297, 7297
    .word 7681, 7681, 7681, 7681
    .word 7937, 7937, 7937, 7937
    .word 20, 20, 20, 20
    .word 5591677, 5591677, 5591677, 5591677
    .word -1203, -1203, -1203, -1203
    .word -325491096, -325491096, -325491096, -325491096
    .word 56048257, 56048257, 56048257, 56048257
    .word 0, 0, 16, 0
.section .note.GNU-stack,"",%progbits
