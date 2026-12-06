// @id: mull_1024bits__18
// @tags: ntt, crt, radix65536, neon, negacyclic, lazy-pointwise, packed-twiddles
// @parent: mull_1024bits__17
// @note: Exact 128-point negacyclic NTT with two near-2^19 primes and CRT. Pointwise products consume the lazy spectra directly. Uniform twiddles and reciprocals share table rows.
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
    ldr q28, [x5, #768]
    ldr q29, [x5, #784]
    ldr q30, [x5, #800]
    ldr q31, [x5, #816]

    // Forward high layers, x1, column 0.
slothy_zone0_begin:
    ldr d<halfwords_1>, [x1, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x1, #16]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x1, #32]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x1, #48]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x1, #64]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x1, #80]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x1, #96]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x1, #112]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x3, #0]
    str q<sub_88>, [x3, #32]
    str q<add_92>, [x3, #64]
    str q<sub_93>, [x3, #96]
    str q<add_96>, [x3, #128]
    str q<sub_97>, [x3, #160]
    str q<add_101>, [x3, #192]
    str q<sub_102>, [x3, #224]
    str q<add_105>, [x3, #256]
    str q<sub_106>, [x3, #288]
    str q<add_110>, [x3, #320]
    str q<sub_111>, [x3, #352]
    str q<add_114>, [x3, #384]
    str q<sub_115>, [x3, #416]
    str q<add_119>, [x3, #448]
    str q<sub_120>, [x3, #480]
slothy_zone0_end:

    // Forward high layers, x1, column 4.
slothy_zone1_begin:
    ldr d<halfwords_1>, [x1, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x1, #24]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x1, #40]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x1, #56]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x1, #72]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x1, #88]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x1, #104]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x1, #120]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x3, #16]
    str q<sub_88>, [x3, #48]
    str q<add_92>, [x3, #80]
    str q<sub_93>, [x3, #112]
    str q<add_96>, [x3, #144]
    str q<sub_97>, [x3, #176]
    str q<add_101>, [x3, #208]
    str q<sub_102>, [x3, #240]
    str q<add_105>, [x3, #272]
    str q<sub_106>, [x3, #304]
    str q<add_110>, [x3, #336]
    str q<sub_111>, [x3, #368]
    str q<add_114>, [x3, #400]
    str q<sub_115>, [x3, #432]
    str q<add_119>, [x3, #464]
    str q<sub_120>, [x3, #496]
slothy_zone1_end:

    // Forward high layers, x2, column 0.
slothy_zone2_begin:
    ldr d<halfwords_1>, [x2, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x2, #16]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x2, #32]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x2, #48]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x2, #64]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x2, #80]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x2, #96]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x2, #112]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x8, #0]
    str q<sub_88>, [x8, #32]
    str q<add_92>, [x8, #64]
    str q<sub_93>, [x8, #96]
    str q<add_96>, [x8, #128]
    str q<sub_97>, [x8, #160]
    str q<add_101>, [x8, #192]
    str q<sub_102>, [x8, #224]
    str q<add_105>, [x8, #256]
    str q<sub_106>, [x8, #288]
    str q<add_110>, [x8, #320]
    str q<sub_111>, [x8, #352]
    str q<add_114>, [x8, #384]
    str q<sub_115>, [x8, #416]
    str q<add_119>, [x8, #448]
    str q<sub_120>, [x8, #480]
slothy_zone2_end:

    // Forward high layers, x2, column 4.
slothy_zone3_begin:
    ldr d<halfwords_1>, [x2, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x2, #24]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x2, #40]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x2, #56]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x2, #72]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x2, #88]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x2, #104]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x2, #120]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x8, #16]
    str q<sub_88>, [x8, #48]
    str q<add_92>, [x8, #80]
    str q<sub_93>, [x8, #112]
    str q<add_96>, [x8, #144]
    str q<sub_97>, [x8, #176]
    str q<add_101>, [x8, #208]
    str q<sub_102>, [x8, #240]
    str q<add_105>, [x8, #272]
    str q<sub_106>, [x8, #304]
    str q<add_110>, [x8, #336]
    str q<sub_111>, [x8, #368]
    str q<add_114>, [x8, #400]
    str q<sub_115>, [x8, #432]
    str q<add_119>, [x8, #464]
    str q<sub_120>, [x8, #496]
slothy_zone3_end:

    // Fused low layers and products at byte 0.
slothy_zone4_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_work_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_work_32]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #32]
    ldr q<twiddle_pairs_9>, [x4, #112]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #128]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #0]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #256]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #288]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #256]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #288]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #0]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #112]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #128]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #0] // @slothy:writes=[ntt_work_0]
    stp q<add_141>, q<mul_143>, [x3, #32] // @slothy:writes=[ntt_work_32]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #64] // @slothy:reads=[ntt_work_64]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #96] // @slothy:reads=[ntt_work_96]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #64]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #96]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #144]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #32]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #320]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #352]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #320]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #352]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #32]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #144]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #64] // @slothy:writes=[ntt_work_64]
    stp q<add_283>, q<mul_285>, [x3, #96] // @slothy:writes=[ntt_work_96]
slothy_zone4_end:

    // Fused low layers and products at byte 128.
slothy_zone5_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_work_128]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_work_160]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #128]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #160]
    ldr q<twiddle_pairs_9>, [x4, #144]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #160]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #64]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #384]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #416]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #384]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #416]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #64]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #144]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #160]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #128] // @slothy:writes=[ntt_work_128]
    stp q<add_141>, q<mul_143>, [x3, #160] // @slothy:writes=[ntt_work_160]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #192] // @slothy:reads=[ntt_work_192]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #224] // @slothy:reads=[ntt_work_224]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #192]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #224]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #176]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #96]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #448]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #480]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #448]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #480]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #96]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #176]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #192] // @slothy:writes=[ntt_work_192]
    stp q<add_283>, q<mul_285>, [x3, #224] // @slothy:writes=[ntt_work_224]
slothy_zone5_end:

    // Fused low layers and products at byte 256.
slothy_zone6_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #256] // @slothy:reads=[ntt_work_256]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #288] // @slothy:reads=[ntt_work_288]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #256]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #288]
    ldr q<twiddle_pairs_9>, [x4, #176]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #192]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #128]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #512]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #544]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #512]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #544]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #128]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #176]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #192]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #256] // @slothy:writes=[ntt_work_256]
    stp q<add_141>, q<mul_143>, [x3, #288] // @slothy:writes=[ntt_work_288]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #320] // @slothy:reads=[ntt_work_320]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #352] // @slothy:reads=[ntt_work_352]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #320]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #352]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #208]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #160]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #576]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #608]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #576]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #608]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #160]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #208]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #320] // @slothy:writes=[ntt_work_320]
    stp q<add_283>, q<mul_285>, [x3, #352] // @slothy:writes=[ntt_work_352]
slothy_zone6_end:

    // Fused low layers and products at byte 384.
slothy_zone7_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #384] // @slothy:reads=[ntt_work_384]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #416] // @slothy:reads=[ntt_work_416]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #384]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #416]
    ldr q<twiddle_pairs_9>, [x4, #208]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #224]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #192]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #640]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #672]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #640]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #672]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #192]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #208]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #224]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #384] // @slothy:writes=[ntt_work_384]
    stp q<add_141>, q<mul_143>, [x3, #416] // @slothy:writes=[ntt_work_416]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #448] // @slothy:reads=[ntt_work_448]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #480] // @slothy:reads=[ntt_work_480]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #448]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #480]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #240]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #224]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #704]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #736]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #704]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #736]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #224]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #240]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #448] // @slothy:writes=[ntt_work_448]
    stp q<add_283>, q<mul_285>, [x3, #480] // @slothy:writes=[ntt_work_480]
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
    ldr q<twiddle_pairs_17>, [x6, #48]
    add v<add_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_19>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    mul v<mul_20>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_21>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr q<twiddle_pairs_22>, [x6, #64]
    add v<add_23>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_24>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_28>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr q<twiddle_pairs_31>, [x6, #80]
    add v<add_32>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_33>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_34>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_37>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_38>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[2]
    sqrdmulh v<sqrdmulh_39>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[3]
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    ldr q<twiddle_pairs_40>, [x6, #96]
    add v<add_41>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_43>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[0]
    sqrdmulh v<sqrdmulh_44>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[1]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[2]
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[3]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldr q<twiddle_pairs_49>, [x6, #112]
    add v<add_50>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_51>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_52>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[0]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[1]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    ldr q<twiddle_pairs_54>, [x6, #16]
    add v<add_55>.4s, v<add_18>.4s, v<add_23>.4s
    sub v<sub_56>.4s, v<add_18>.4s, v<add_23>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldr q<twiddle_pairs_59>, [x6, #32]
    add v<add_60>.4s, v<add_27>.4s, v<add_32>.4s
    sub v<sub_61>.4s, v<add_27>.4s, v<add_32>.4s
    mul v<mul_62>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<add_36>.4s, v<add_41>.4s
    sub v<sub_65>.4s, v<add_36>.4s, v<add_41>.4s
    mul v<mul_66>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_45>.4s, v<add_50>.4s
    sub v<sub_69>.4s, v<add_45>.4s, v<add_50>.4s
    mul v<mul_70>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<mul_20>.4s, v<mul_25>.4s
    sub v<sub_73>.4s, v<mul_20>.4s, v<mul_25>.4s
    mul v<mul_74>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_75>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_74>.4s, v<sqrdmulh_75>.4s, v28.4s
    add v<add_76>.4s, v<mul_29>.4s, v<mul_34>.4s
    sub v<sub_77>.4s, v<mul_29>.4s, v<mul_34>.4s
    mul v<mul_78>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_79>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_78>.4s, v<sqrdmulh_79>.4s, v28.4s
    add v<add_80>.4s, v<mul_38>.4s, v<mul_43>.4s
    sub v<sub_81>.4s, v<mul_38>.4s, v<mul_43>.4s
    mul v<mul_82>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<mul_47>.4s, v<mul_52>.4s
    sub v<sub_85>.4s, v<mul_47>.4s, v<mul_52>.4s
    mul v<mul_86>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_87>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    ldr q<twiddle_pairs_88>, [x6, #0]
    add v<add_89>.4s, v<add_55>.4s, v<add_60>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<add_60>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<add_64>.4s, v<add_68>.4s
    sub v<sub_94>.4s, v<add_64>.4s, v<add_68>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_72>.4s, v<add_76>.4s
    sub v<sub_98>.4s, v<add_72>.4s, v<add_76>.4s
    mul v<mul_99>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_80>.4s, v<add_84>.4s
    sub v<sub_102>.4s, v<add_80>.4s, v<add_84>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<mul_57>.4s, v<mul_62>.4s
    sub v<sub_106>.4s, v<mul_57>.4s, v<mul_62>.4s
    mul v<mul_107>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_108>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_107>.4s, v<sqrdmulh_108>.4s, v28.4s
    add v<add_109>.4s, v<mul_66>.4s, v<mul_70>.4s
    sub v<sub_110>.4s, v<mul_66>.4s, v<mul_70>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_74>.4s, v<mul_78>.4s
    sub v<sub_114>.4s, v<mul_74>.4s, v<mul_78>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<mul_82>.4s, v<mul_86>.4s
    sub v<sub_118>.4s, v<mul_82>.4s, v<mul_86>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<add_89>.4s, v<add_93>.4s
    sub v<sub_122>.4s, v<add_89>.4s, v<add_93>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_97>.4s, v<add_101>.4s
    sub v<sub_126>.4s, v<add_97>.4s, v<add_101>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<add_105>.4s, v<add_109>.4s
    sub v<sub_130>.4s, v<add_105>.4s, v<add_109>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    add v<add_133>.4s, v<add_113>.4s, v<add_117>.4s
    sub v<sub_134>.4s, v<add_113>.4s, v<add_117>.4s
    mul v<mul_135>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_136>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<mul_91>.4s, v<mul_95>.4s
    sub v<sub_138>.4s, v<mul_91>.4s, v<mul_95>.4s
    mul v<mul_139>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_140>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_139>.4s, v<sqrdmulh_140>.4s, v28.4s
    add v<add_141>.4s, v<mul_99>.4s, v<mul_103>.4s
    sub v<sub_142>.4s, v<mul_99>.4s, v<mul_103>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    add v<add_145>.4s, v<mul_107>.4s, v<mul_111>.4s
    sub v<sub_146>.4s, v<mul_107>.4s, v<mul_111>.4s
    mul v<mul_147>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_148>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<mul_115>.4s, v<mul_119>.4s
    sub v<sub_150>.4s, v<mul_115>.4s, v<mul_119>.4s
    mul v<mul_151>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_152>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    mul v<mul_153>.4s, v<add_121>.4s, v30.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<add_121>.4s, v31.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    sshr v<sign_155>.4s, v<mul_153>.4s, #31
    and v<and_156>.16b, v<sign_155>.16b, v28.16b
    add v<add_157>.4s, v<mul_153>.4s, v<and_156>.4s
    str q<add_157>, [x3, #512]
    mul v<mul_158>.4s, v<add_125>.4s, v30.4s
    sqrdmulh v<sqrdmulh_159>.4s, v<add_125>.4s, v31.4s
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    sshr v<sign_160>.4s, v<mul_158>.4s, #31
    and v<and_161>.16b, v<sign_160>.16b, v28.16b
    add v<add_162>.4s, v<mul_158>.4s, v<and_161>.4s
    str q<add_162>, [x3, #544]
    mul v<mul_163>.4s, v<add_129>.4s, v30.4s
    sqrdmulh v<sqrdmulh_164>.4s, v<add_129>.4s, v31.4s
    mls v<mul_163>.4s, v<sqrdmulh_164>.4s, v28.4s
    sshr v<sign_165>.4s, v<mul_163>.4s, #31
    and v<and_166>.16b, v<sign_165>.16b, v28.16b
    add v<add_167>.4s, v<mul_163>.4s, v<and_166>.4s
    str q<add_167>, [x3, #576]
    mul v<mul_168>.4s, v<add_133>.4s, v30.4s
    sqrdmulh v<sqrdmulh_169>.4s, v<add_133>.4s, v31.4s
    mls v<mul_168>.4s, v<sqrdmulh_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<mul_168>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<mul_168>.4s, v<and_171>.4s
    str q<add_172>, [x3, #608]
    mul v<mul_173>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_174>.4s, v<add_137>.4s, v31.4s
    mls v<mul_173>.4s, v<sqrdmulh_174>.4s, v28.4s
    sshr v<sign_175>.4s, v<mul_173>.4s, #31
    and v<and_176>.16b, v<sign_175>.16b, v28.16b
    add v<add_177>.4s, v<mul_173>.4s, v<and_176>.4s
    str q<add_177>, [x3, #640]
    mul v<mul_178>.4s, v<add_141>.4s, v30.4s
    sqrdmulh v<sqrdmulh_179>.4s, v<add_141>.4s, v31.4s
    mls v<mul_178>.4s, v<sqrdmulh_179>.4s, v28.4s
    sshr v<sign_180>.4s, v<mul_178>.4s, #31
    and v<and_181>.16b, v<sign_180>.16b, v28.16b
    add v<add_182>.4s, v<mul_178>.4s, v<and_181>.4s
    str q<add_182>, [x3, #672]
    mul v<mul_183>.4s, v<add_145>.4s, v30.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<add_145>.4s, v31.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    sshr v<sign_185>.4s, v<mul_183>.4s, #31
    and v<and_186>.16b, v<sign_185>.16b, v28.16b
    add v<add_187>.4s, v<mul_183>.4s, v<and_186>.4s
    str q<add_187>, [x3, #704]
    mul v<mul_188>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<add_149>.4s, v31.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    sshr v<sign_190>.4s, v<mul_188>.4s, #31
    and v<and_191>.16b, v<sign_190>.16b, v28.16b
    add v<add_192>.4s, v<mul_188>.4s, v<and_191>.4s
    str q<add_192>, [x3, #736]
    mul v<mul_193>.4s, v<mul_123>.4s, v30.4s
    sqrdmulh v<sqrdmulh_194>.4s, v<mul_123>.4s, v31.4s
    mls v<mul_193>.4s, v<sqrdmulh_194>.4s, v28.4s
    sshr v<sign_195>.4s, v<mul_193>.4s, #31
    and v<and_196>.16b, v<sign_195>.16b, v28.16b
    add v<add_197>.4s, v<mul_193>.4s, v<and_196>.4s
    str q<add_197>, [x3, #768]
    mul v<mul_198>.4s, v<mul_127>.4s, v30.4s
    sqrdmulh v<sqrdmulh_199>.4s, v<mul_127>.4s, v31.4s
    mls v<mul_198>.4s, v<sqrdmulh_199>.4s, v28.4s
    sshr v<sign_200>.4s, v<mul_198>.4s, #31
    and v<and_201>.16b, v<sign_200>.16b, v28.16b
    add v<add_202>.4s, v<mul_198>.4s, v<and_201>.4s
    str q<add_202>, [x3, #800]
    mul v<mul_203>.4s, v<mul_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_204>.4s, v<mul_131>.4s, v31.4s
    mls v<mul_203>.4s, v<sqrdmulh_204>.4s, v28.4s
    sshr v<sign_205>.4s, v<mul_203>.4s, #31
    and v<and_206>.16b, v<sign_205>.16b, v28.16b
    add v<add_207>.4s, v<mul_203>.4s, v<and_206>.4s
    str q<add_207>, [x3, #832]
    mul v<mul_208>.4s, v<mul_135>.4s, v30.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<mul_135>.4s, v31.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    sshr v<sign_210>.4s, v<mul_208>.4s, #31
    and v<and_211>.16b, v<sign_210>.16b, v28.16b
    add v<add_212>.4s, v<mul_208>.4s, v<and_211>.4s
    str q<add_212>, [x3, #864]
    mul v<mul_213>.4s, v<mul_139>.4s, v30.4s
    sqrdmulh v<sqrdmulh_214>.4s, v<mul_139>.4s, v31.4s
    mls v<mul_213>.4s, v<sqrdmulh_214>.4s, v28.4s
    sshr v<sign_215>.4s, v<mul_213>.4s, #31
    and v<and_216>.16b, v<sign_215>.16b, v28.16b
    add v<add_217>.4s, v<mul_213>.4s, v<and_216>.4s
    str q<add_217>, [x3, #896]
    mul v<mul_218>.4s, v<mul_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_219>.4s, v<mul_143>.4s, v31.4s
    mls v<mul_218>.4s, v<sqrdmulh_219>.4s, v28.4s
    sshr v<sign_220>.4s, v<mul_218>.4s, #31
    and v<and_221>.16b, v<sign_220>.16b, v28.16b
    add v<add_222>.4s, v<mul_218>.4s, v<and_221>.4s
    str q<add_222>, [x3, #928]
    mul v<mul_223>.4s, v<mul_147>.4s, v30.4s
    sqrdmulh v<sqrdmulh_224>.4s, v<mul_147>.4s, v31.4s
    mls v<mul_223>.4s, v<sqrdmulh_224>.4s, v28.4s
    sshr v<sign_225>.4s, v<mul_223>.4s, #31
    and v<and_226>.16b, v<sign_225>.16b, v28.16b
    add v<add_227>.4s, v<mul_223>.4s, v<and_226>.4s
    str q<add_227>, [x3, #960]
    mul v<mul_228>.4s, v<mul_151>.4s, v30.4s
    sqrdmulh v<sqrdmulh_229>.4s, v<mul_151>.4s, v31.4s
    mls v<mul_228>.4s, v<sqrdmulh_229>.4s, v28.4s
    sshr v<sign_230>.4s, v<mul_228>.4s, #31
    and v<and_231>.16b, v<sign_230>.16b, v28.16b
    add v<add_232>.4s, v<mul_228>.4s, v<and_231>.4s
    str q<add_232>, [x3, #992]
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
    ldr q<twiddle_pairs_17>, [x6, #48]
    add v<add_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_19>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    mul v<mul_20>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_21>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr q<twiddle_pairs_22>, [x6, #64]
    add v<add_23>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_24>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_28>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr q<twiddle_pairs_31>, [x6, #80]
    add v<add_32>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_33>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_34>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_37>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_38>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[2]
    sqrdmulh v<sqrdmulh_39>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[3]
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    ldr q<twiddle_pairs_40>, [x6, #96]
    add v<add_41>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_43>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[0]
    sqrdmulh v<sqrdmulh_44>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[1]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[2]
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[3]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldr q<twiddle_pairs_49>, [x6, #112]
    add v<add_50>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_51>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_52>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[0]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[1]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    ldr q<twiddle_pairs_54>, [x6, #16]
    add v<add_55>.4s, v<add_18>.4s, v<add_23>.4s
    sub v<sub_56>.4s, v<add_18>.4s, v<add_23>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldr q<twiddle_pairs_59>, [x6, #32]
    add v<add_60>.4s, v<add_27>.4s, v<add_32>.4s
    sub v<sub_61>.4s, v<add_27>.4s, v<add_32>.4s
    mul v<mul_62>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<add_36>.4s, v<add_41>.4s
    sub v<sub_65>.4s, v<add_36>.4s, v<add_41>.4s
    mul v<mul_66>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_45>.4s, v<add_50>.4s
    sub v<sub_69>.4s, v<add_45>.4s, v<add_50>.4s
    mul v<mul_70>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<mul_20>.4s, v<mul_25>.4s
    sub v<sub_73>.4s, v<mul_20>.4s, v<mul_25>.4s
    mul v<mul_74>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_75>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_74>.4s, v<sqrdmulh_75>.4s, v28.4s
    add v<add_76>.4s, v<mul_29>.4s, v<mul_34>.4s
    sub v<sub_77>.4s, v<mul_29>.4s, v<mul_34>.4s
    mul v<mul_78>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_79>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_78>.4s, v<sqrdmulh_79>.4s, v28.4s
    add v<add_80>.4s, v<mul_38>.4s, v<mul_43>.4s
    sub v<sub_81>.4s, v<mul_38>.4s, v<mul_43>.4s
    mul v<mul_82>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<mul_47>.4s, v<mul_52>.4s
    sub v<sub_85>.4s, v<mul_47>.4s, v<mul_52>.4s
    mul v<mul_86>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_87>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    ldr q<twiddle_pairs_88>, [x6, #0]
    add v<add_89>.4s, v<add_55>.4s, v<add_60>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<add_60>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<add_64>.4s, v<add_68>.4s
    sub v<sub_94>.4s, v<add_64>.4s, v<add_68>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_72>.4s, v<add_76>.4s
    sub v<sub_98>.4s, v<add_72>.4s, v<add_76>.4s
    mul v<mul_99>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_80>.4s, v<add_84>.4s
    sub v<sub_102>.4s, v<add_80>.4s, v<add_84>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<mul_57>.4s, v<mul_62>.4s
    sub v<sub_106>.4s, v<mul_57>.4s, v<mul_62>.4s
    mul v<mul_107>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_108>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_107>.4s, v<sqrdmulh_108>.4s, v28.4s
    add v<add_109>.4s, v<mul_66>.4s, v<mul_70>.4s
    sub v<sub_110>.4s, v<mul_66>.4s, v<mul_70>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_74>.4s, v<mul_78>.4s
    sub v<sub_114>.4s, v<mul_74>.4s, v<mul_78>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<mul_82>.4s, v<mul_86>.4s
    sub v<sub_118>.4s, v<mul_82>.4s, v<mul_86>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<add_89>.4s, v<add_93>.4s
    sub v<sub_122>.4s, v<add_89>.4s, v<add_93>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_97>.4s, v<add_101>.4s
    sub v<sub_126>.4s, v<add_97>.4s, v<add_101>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<add_105>.4s, v<add_109>.4s
    sub v<sub_130>.4s, v<add_105>.4s, v<add_109>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    add v<add_133>.4s, v<add_113>.4s, v<add_117>.4s
    sub v<sub_134>.4s, v<add_113>.4s, v<add_117>.4s
    mul v<mul_135>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_136>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<mul_91>.4s, v<mul_95>.4s
    sub v<sub_138>.4s, v<mul_91>.4s, v<mul_95>.4s
    mul v<mul_139>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_140>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_139>.4s, v<sqrdmulh_140>.4s, v28.4s
    add v<add_141>.4s, v<mul_99>.4s, v<mul_103>.4s
    sub v<sub_142>.4s, v<mul_99>.4s, v<mul_103>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    add v<add_145>.4s, v<mul_107>.4s, v<mul_111>.4s
    sub v<sub_146>.4s, v<mul_107>.4s, v<mul_111>.4s
    mul v<mul_147>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_148>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<mul_115>.4s, v<mul_119>.4s
    sub v<sub_150>.4s, v<mul_115>.4s, v<mul_119>.4s
    mul v<mul_151>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_152>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    mul v<mul_153>.4s, v<add_121>.4s, v30.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<add_121>.4s, v31.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    sshr v<sign_155>.4s, v<mul_153>.4s, #31
    and v<and_156>.16b, v<sign_155>.16b, v28.16b
    add v<add_157>.4s, v<mul_153>.4s, v<and_156>.4s
    str q<add_157>, [x3, #528]
    mul v<mul_158>.4s, v<add_125>.4s, v30.4s
    sqrdmulh v<sqrdmulh_159>.4s, v<add_125>.4s, v31.4s
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    sshr v<sign_160>.4s, v<mul_158>.4s, #31
    and v<and_161>.16b, v<sign_160>.16b, v28.16b
    add v<add_162>.4s, v<mul_158>.4s, v<and_161>.4s
    str q<add_162>, [x3, #560]
    mul v<mul_163>.4s, v<add_129>.4s, v30.4s
    sqrdmulh v<sqrdmulh_164>.4s, v<add_129>.4s, v31.4s
    mls v<mul_163>.4s, v<sqrdmulh_164>.4s, v28.4s
    sshr v<sign_165>.4s, v<mul_163>.4s, #31
    and v<and_166>.16b, v<sign_165>.16b, v28.16b
    add v<add_167>.4s, v<mul_163>.4s, v<and_166>.4s
    str q<add_167>, [x3, #592]
    mul v<mul_168>.4s, v<add_133>.4s, v30.4s
    sqrdmulh v<sqrdmulh_169>.4s, v<add_133>.4s, v31.4s
    mls v<mul_168>.4s, v<sqrdmulh_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<mul_168>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<mul_168>.4s, v<and_171>.4s
    str q<add_172>, [x3, #624]
    mul v<mul_173>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_174>.4s, v<add_137>.4s, v31.4s
    mls v<mul_173>.4s, v<sqrdmulh_174>.4s, v28.4s
    sshr v<sign_175>.4s, v<mul_173>.4s, #31
    and v<and_176>.16b, v<sign_175>.16b, v28.16b
    add v<add_177>.4s, v<mul_173>.4s, v<and_176>.4s
    str q<add_177>, [x3, #656]
    mul v<mul_178>.4s, v<add_141>.4s, v30.4s
    sqrdmulh v<sqrdmulh_179>.4s, v<add_141>.4s, v31.4s
    mls v<mul_178>.4s, v<sqrdmulh_179>.4s, v28.4s
    sshr v<sign_180>.4s, v<mul_178>.4s, #31
    and v<and_181>.16b, v<sign_180>.16b, v28.16b
    add v<add_182>.4s, v<mul_178>.4s, v<and_181>.4s
    str q<add_182>, [x3, #688]
    mul v<mul_183>.4s, v<add_145>.4s, v30.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<add_145>.4s, v31.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    sshr v<sign_185>.4s, v<mul_183>.4s, #31
    and v<and_186>.16b, v<sign_185>.16b, v28.16b
    add v<add_187>.4s, v<mul_183>.4s, v<and_186>.4s
    str q<add_187>, [x3, #720]
    mul v<mul_188>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<add_149>.4s, v31.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    sshr v<sign_190>.4s, v<mul_188>.4s, #31
    and v<and_191>.16b, v<sign_190>.16b, v28.16b
    add v<add_192>.4s, v<mul_188>.4s, v<and_191>.4s
    str q<add_192>, [x3, #752]
    mul v<mul_193>.4s, v<mul_123>.4s, v30.4s
    sqrdmulh v<sqrdmulh_194>.4s, v<mul_123>.4s, v31.4s
    mls v<mul_193>.4s, v<sqrdmulh_194>.4s, v28.4s
    sshr v<sign_195>.4s, v<mul_193>.4s, #31
    and v<and_196>.16b, v<sign_195>.16b, v28.16b
    add v<add_197>.4s, v<mul_193>.4s, v<and_196>.4s
    str q<add_197>, [x3, #784]
    mul v<mul_198>.4s, v<mul_127>.4s, v30.4s
    sqrdmulh v<sqrdmulh_199>.4s, v<mul_127>.4s, v31.4s
    mls v<mul_198>.4s, v<sqrdmulh_199>.4s, v28.4s
    sshr v<sign_200>.4s, v<mul_198>.4s, #31
    and v<and_201>.16b, v<sign_200>.16b, v28.16b
    add v<add_202>.4s, v<mul_198>.4s, v<and_201>.4s
    str q<add_202>, [x3, #816]
    mul v<mul_203>.4s, v<mul_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_204>.4s, v<mul_131>.4s, v31.4s
    mls v<mul_203>.4s, v<sqrdmulh_204>.4s, v28.4s
    sshr v<sign_205>.4s, v<mul_203>.4s, #31
    and v<and_206>.16b, v<sign_205>.16b, v28.16b
    add v<add_207>.4s, v<mul_203>.4s, v<and_206>.4s
    str q<add_207>, [x3, #848]
    mul v<mul_208>.4s, v<mul_135>.4s, v30.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<mul_135>.4s, v31.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    sshr v<sign_210>.4s, v<mul_208>.4s, #31
    and v<and_211>.16b, v<sign_210>.16b, v28.16b
    add v<add_212>.4s, v<mul_208>.4s, v<and_211>.4s
    str q<add_212>, [x3, #880]
    mul v<mul_213>.4s, v<mul_139>.4s, v30.4s
    sqrdmulh v<sqrdmulh_214>.4s, v<mul_139>.4s, v31.4s
    mls v<mul_213>.4s, v<sqrdmulh_214>.4s, v28.4s
    sshr v<sign_215>.4s, v<mul_213>.4s, #31
    and v<and_216>.16b, v<sign_215>.16b, v28.16b
    add v<add_217>.4s, v<mul_213>.4s, v<and_216>.4s
    str q<add_217>, [x3, #912]
    mul v<mul_218>.4s, v<mul_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_219>.4s, v<mul_143>.4s, v31.4s
    mls v<mul_218>.4s, v<sqrdmulh_219>.4s, v28.4s
    sshr v<sign_220>.4s, v<mul_218>.4s, #31
    and v<and_221>.16b, v<sign_220>.16b, v28.16b
    add v<add_222>.4s, v<mul_218>.4s, v<and_221>.4s
    str q<add_222>, [x3, #944]
    mul v<mul_223>.4s, v<mul_147>.4s, v30.4s
    sqrdmulh v<sqrdmulh_224>.4s, v<mul_147>.4s, v31.4s
    mls v<mul_223>.4s, v<sqrdmulh_224>.4s, v28.4s
    sshr v<sign_225>.4s, v<mul_223>.4s, #31
    and v<and_226>.16b, v<sign_225>.16b, v28.16b
    add v<add_227>.4s, v<mul_223>.4s, v<and_226>.4s
    str q<add_227>, [x3, #976]
    mul v<mul_228>.4s, v<mul_151>.4s, v30.4s
    sqrdmulh v<sqrdmulh_229>.4s, v<mul_151>.4s, v31.4s
    mls v<mul_228>.4s, v<sqrdmulh_229>.4s, v28.4s
    sshr v<sign_230>.4s, v<mul_228>.4s, #31
    and v<and_231>.16b, v<sign_230>.16b, v28.16b
    add v<add_232>.4s, v<mul_228>.4s, v<and_231>.4s
    str q<add_232>, [x3, #1008]
slothy_zone9_end:

    // Transform and reconstruct modulo 524801.
    adr x4, .Lmul1024_ntt_p1_forward
    adr x5, .Lmul1024_ntt_p1_forward_small
    adr x6, .Lmul1024_ntt_p1_inverse
    adr x7, .Lmul1024_ntt_p1_inverse_small
    ldr q28, [x5, #768]
    ldr q29, [x5, #784]
    ldr q30, [x5, #800]
    ldr q31, [x5, #816]

    // Forward high layers, x1, column 0.
slothy_zone10_begin:
    ldr d<halfwords_1>, [x1, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x1, #16]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x1, #32]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x1, #48]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x1, #64]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x1, #80]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x1, #96]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x1, #112]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x3, #0]
    str q<sub_88>, [x3, #32]
    str q<add_92>, [x3, #64]
    str q<sub_93>, [x3, #96]
    str q<add_96>, [x3, #128]
    str q<sub_97>, [x3, #160]
    str q<add_101>, [x3, #192]
    str q<sub_102>, [x3, #224]
    str q<add_105>, [x3, #256]
    str q<sub_106>, [x3, #288]
    str q<add_110>, [x3, #320]
    str q<sub_111>, [x3, #352]
    str q<add_114>, [x3, #384]
    str q<sub_115>, [x3, #416]
    str q<add_119>, [x3, #448]
    str q<sub_120>, [x3, #480]
slothy_zone10_end:

    // Forward high layers, x1, column 4.
slothy_zone11_begin:
    ldr d<halfwords_1>, [x1, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x1, #24]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x1, #40]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x1, #56]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x1, #72]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x1, #88]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x1, #104]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x1, #120]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x3, #16]
    str q<sub_88>, [x3, #48]
    str q<add_92>, [x3, #80]
    str q<sub_93>, [x3, #112]
    str q<add_96>, [x3, #144]
    str q<sub_97>, [x3, #176]
    str q<add_101>, [x3, #208]
    str q<sub_102>, [x3, #240]
    str q<add_105>, [x3, #272]
    str q<sub_106>, [x3, #304]
    str q<add_110>, [x3, #336]
    str q<sub_111>, [x3, #368]
    str q<add_114>, [x3, #400]
    str q<sub_115>, [x3, #432]
    str q<add_119>, [x3, #464]
    str q<sub_120>, [x3, #496]
slothy_zone11_end:

    // Forward high layers, x2, column 0.
slothy_zone12_begin:
    ldr d<halfwords_1>, [x2, #0]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x2, #16]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x2, #32]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x2, #48]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x2, #64]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x2, #80]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x2, #96]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x2, #112]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x8, #0]
    str q<sub_88>, [x8, #32]
    str q<add_92>, [x8, #64]
    str q<sub_93>, [x8, #96]
    str q<add_96>, [x8, #128]
    str q<sub_97>, [x8, #160]
    str q<add_101>, [x8, #192]
    str q<sub_102>, [x8, #224]
    str q<add_105>, [x8, #256]
    str q<sub_106>, [x8, #288]
    str q<add_110>, [x8, #320]
    str q<sub_111>, [x8, #352]
    str q<add_114>, [x8, #384]
    str q<sub_115>, [x8, #416]
    str q<add_119>, [x8, #448]
    str q<sub_120>, [x8, #480]
slothy_zone12_end:

    // Forward high layers, x2, column 4.
slothy_zone13_begin:
    ldr d<halfwords_1>, [x2, #8]
    uxtl v<digits_2>.4s, v<halfwords_1>.4h
    ldr d<halfwords_3>, [x2, #24]
    uxtl v<digits_4>.4s, v<halfwords_3>.4h
    ldr d<halfwords_5>, [x2, #40]
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr d<halfwords_7>, [x2, #56]
    uxtl v<digits_8>.4s, v<halfwords_7>.4h
    ldr d<halfwords_9>, [x2, #72]
    uxtl v<digits_10>.4s, v<halfwords_9>.4h
    ldr d<halfwords_11>, [x2, #88]
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr d<halfwords_13>, [x2, #104]
    uxtl v<digits_14>.4s, v<halfwords_13>.4h
    ldr d<halfwords_15>, [x2, #120]
    uxtl v<digits_16>.4s, v<halfwords_15>.4h
    ldr q<twiddle_pairs_17>, [x4, #0]
    mul v<mul_18>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_19>.4s, v<digits_10>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_18>.4s, v<sqrdmulh_19>.4s, v28.4s
    add v<add_20>.4s, v<digits_2>.4s, v<mul_18>.4s
    sub v<sub_21>.4s, v<digits_2>.4s, v<mul_18>.4s
    ldr q<twiddle_pairs_22>, [x4, #16]
    mul v<mul_23>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_24>.4s, v<digits_10>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_23>.4s, v<sqrdmulh_24>.4s, v28.4s
    add v<add_25>.4s, v<digits_2>.4s, v<mul_23>.4s
    sub v<sub_26>.4s, v<digits_2>.4s, v<mul_23>.4s
    mul v<mul_27>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_28>.4s, v<digits_12>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_27>.4s, v<sqrdmulh_28>.4s, v28.4s
    add v<add_29>.4s, v<digits_4>.4s, v<mul_27>.4s
    sub v<sub_30>.4s, v<digits_4>.4s, v<mul_27>.4s
    mul v<mul_31>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<digits_12>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<digits_4>.4s, v<mul_31>.4s
    sub v<sub_34>.4s, v<digits_4>.4s, v<mul_31>.4s
    mul v<mul_35>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_14>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_6>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_6>.4s, v<mul_35>.4s
    mul v<mul_39>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_40>.4s, v<digits_14>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<digits_6>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<digits_6>.4s, v<mul_39>.4s
    mul v<mul_43>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_44>.4s, v<digits_16>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<digits_8>.4s, v<mul_43>.4s
    sub v<sub_46>.4s, v<digits_8>.4s, v<mul_43>.4s
    mul v<mul_47>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_16>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_8>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_8>.4s, v<mul_47>.4s
    mul v<mul_51>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_52>.4s, v<add_37>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_51>.4s, v<sqrdmulh_52>.4s, v28.4s
    add v<add_53>.4s, v<add_20>.4s, v<mul_51>.4s
    sub v<sub_54>.4s, v<add_20>.4s, v<mul_51>.4s
    ldr q<twiddle_pairs_55>, [x4, #32]
    mul v<mul_56>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_38>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_21>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_21>.4s, v<mul_56>.4s
    mul v<mul_60>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_61>.4s, v<add_41>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_60>.4s, v<sqrdmulh_61>.4s, v28.4s
    add v<add_62>.4s, v<add_25>.4s, v<mul_60>.4s
    sub v<sub_63>.4s, v<add_25>.4s, v<mul_60>.4s
    ldr q<twiddle_pairs_64>, [x4, #48]
    mul v<mul_65>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_42>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_26>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<sub_26>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_70>.4s, v<add_45>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<add_29>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<add_29>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[0]
    sqrdmulh v<sqrdmulh_74>.4s, v<sub_46>.4s, v<twiddle_pairs_55>.s[1]
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<sub_30>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<sub_30>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[2]
    sqrdmulh v<sqrdmulh_78>.4s, v<add_49>.4s, v<twiddle_pairs_55>.s[3]
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<add_33>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<add_33>.4s, v<mul_77>.4s
    mul v<mul_81>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[0]
    sqrdmulh v<sqrdmulh_82>.4s, v<sub_50>.4s, v<twiddle_pairs_64>.s[1]
    mls v<mul_81>.4s, v<sqrdmulh_82>.4s, v28.4s
    add v<add_83>.4s, v<sub_34>.4s, v<mul_81>.4s
    sub v<sub_84>.4s, v<sub_34>.4s, v<mul_81>.4s
    mul v<mul_85>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[2]
    sqrdmulh v<sqrdmulh_86>.4s, v<add_71>.4s, v<twiddle_pairs_64>.s[3]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_53>.4s, v<mul_85>.4s
    sub v<sub_88>.4s, v<add_53>.4s, v<mul_85>.4s
    ldr q<twiddle_pairs_89>, [x4, #64]
    mul v<mul_90>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[0]
    sqrdmulh v<sqrdmulh_91>.4s, v<sub_72>.4s, v<twiddle_pairs_89>.s[1]
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<sub_54>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<sub_54>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[2]
    sqrdmulh v<sqrdmulh_95>.4s, v<add_75>.4s, v<twiddle_pairs_89>.s[3]
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<add_58>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<add_58>.4s, v<mul_94>.4s
    ldr q<twiddle_pairs_98>, [x4, #80]
    mul v<mul_99>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[0]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_76>.4s, v<twiddle_pairs_98>.s[1]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<sub_59>.4s, v<mul_99>.4s
    sub v<sub_102>.4s, v<sub_59>.4s, v<mul_99>.4s
    mul v<mul_103>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[2]
    sqrdmulh v<sqrdmulh_104>.4s, v<add_79>.4s, v<twiddle_pairs_98>.s[3]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_62>.4s, v<mul_103>.4s
    sub v<sub_106>.4s, v<add_62>.4s, v<mul_103>.4s
    ldr q<twiddle_pairs_107>, [x4, #96]
    mul v<mul_108>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[0]
    sqrdmulh v<sqrdmulh_109>.4s, v<sub_80>.4s, v<twiddle_pairs_107>.s[1]
    mls v<mul_108>.4s, v<sqrdmulh_109>.4s, v28.4s
    add v<add_110>.4s, v<sub_63>.4s, v<mul_108>.4s
    sub v<sub_111>.4s, v<sub_63>.4s, v<mul_108>.4s
    mul v<mul_112>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[2]
    sqrdmulh v<sqrdmulh_113>.4s, v<add_83>.4s, v<twiddle_pairs_107>.s[3]
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    add v<add_114>.4s, v<add_67>.4s, v<mul_112>.4s
    sub v<sub_115>.4s, v<add_67>.4s, v<mul_112>.4s
    ldr q<twiddle_pairs_116>, [x4, #112]
    mul v<mul_117>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[0]
    sqrdmulh v<sqrdmulh_118>.4s, v<sub_84>.4s, v<twiddle_pairs_116>.s[1]
    mls v<mul_117>.4s, v<sqrdmulh_118>.4s, v28.4s
    add v<add_119>.4s, v<sub_68>.4s, v<mul_117>.4s
    sub v<sub_120>.4s, v<sub_68>.4s, v<mul_117>.4s
    str q<add_87>, [x8, #16]
    str q<sub_88>, [x8, #48]
    str q<add_92>, [x8, #80]
    str q<sub_93>, [x8, #112]
    str q<add_96>, [x8, #144]
    str q<sub_97>, [x8, #176]
    str q<add_101>, [x8, #208]
    str q<sub_102>, [x8, #240]
    str q<add_105>, [x8, #272]
    str q<sub_106>, [x8, #304]
    str q<add_110>, [x8, #336]
    str q<sub_111>, [x8, #368]
    str q<add_114>, [x8, #400]
    str q<sub_115>, [x8, #432]
    str q<add_119>, [x8, #464]
    str q<sub_120>, [x8, #496]
slothy_zone13_end:

    // Fused low layers and products at byte 0.
slothy_zone14_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_work_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_work_32]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #32]
    ldr q<twiddle_pairs_9>, [x4, #112]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #128]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #0]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #256]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #288]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #256]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #288]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #0]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #112]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #128]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #0] // @slothy:writes=[ntt_work_0]
    stp q<add_141>, q<mul_143>, [x3, #32] // @slothy:writes=[ntt_work_32]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #64] // @slothy:reads=[ntt_work_64]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #96] // @slothy:reads=[ntt_work_96]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #64]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #96]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #144]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #32]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #320]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #352]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #320]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #352]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #32]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #144]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #64] // @slothy:writes=[ntt_work_64]
    stp q<add_283>, q<mul_285>, [x3, #96] // @slothy:writes=[ntt_work_96]
slothy_zone14_end:

    // Fused low layers and products at byte 128.
slothy_zone15_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_work_128]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_work_160]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #128]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #160]
    ldr q<twiddle_pairs_9>, [x4, #144]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #160]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #64]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #384]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #416]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #384]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #416]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #64]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #144]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #160]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #128] // @slothy:writes=[ntt_work_128]
    stp q<add_141>, q<mul_143>, [x3, #160] // @slothy:writes=[ntt_work_160]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #192] // @slothy:reads=[ntt_work_192]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #224] // @slothy:reads=[ntt_work_224]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #192]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #224]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #176]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #96]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #448]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #480]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #448]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #480]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #96]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #176]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #192] // @slothy:writes=[ntt_work_192]
    stp q<add_283>, q<mul_285>, [x3, #224] // @slothy:writes=[ntt_work_224]
slothy_zone15_end:

    // Fused low layers and products at byte 256.
slothy_zone16_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #256] // @slothy:reads=[ntt_work_256]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #288] // @slothy:reads=[ntt_work_288]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #256]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #288]
    ldr q<twiddle_pairs_9>, [x4, #176]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #192]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #128]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #512]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #544]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #512]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #544]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #128]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #176]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #192]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #256] // @slothy:writes=[ntt_work_256]
    stp q<add_141>, q<mul_143>, [x3, #288] // @slothy:writes=[ntt_work_288]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #320] // @slothy:reads=[ntt_work_320]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #352] // @slothy:reads=[ntt_work_352]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #320]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #352]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #208]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #160]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #576]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #608]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #576]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #608]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #160]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #208]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #320] // @slothy:writes=[ntt_work_320]
    stp q<add_283>, q<mul_285>, [x3, #352] // @slothy:writes=[ntt_work_352]
slothy_zone16_end:

    // Fused low layers and products at byte 384.
slothy_zone17_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #384] // @slothy:reads=[ntt_work_384]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #416] // @slothy:reads=[ntt_work_416]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #384]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #416]
    ldr q<twiddle_pairs_9>, [x4, #208]
    mul v<mul_10>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_hi_2>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    ldr q<twiddle_pairs_14>, [x4, #224]
    mul v<mul_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_16>.4s, v<load_hi_4>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_15>.4s, v<sqrdmulh_16>.4s, v28.4s
    add v<add_17>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    sub v<sub_18>.4s, v<load_lo_3>.4s, v<mul_15>.4s
    zip1 v<zip1_19>.4s, v<add_12>.4s, v<sub_13>.4s
    zip2 v<zip2_20>.4s, v<add_12>.4s, v<sub_13>.4s
    zip1 v<zip1_21>.4s, v<add_17>.4s, v<sub_18>.4s
    zip2 v<zip2_22>.4s, v<add_17>.4s, v<sub_18>.4s
    zip1 v<zip1_23>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip2 v<zip2_24>.2d, v<zip1_19>.2d, v<zip1_21>.2d
    zip1 v<zip1_25>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    zip2 v<zip2_26>.2d, v<zip2_20>.2d, v<zip2_22>.2d
    ldp q<load_lo_27>, q<load_hi_28>, [x5, #192]
    mul v<mul_29>.4s, v<zip1_25>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_30>.4s, v<zip1_25>.4s, v<load_hi_28>.4s
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<zip1_23>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<zip1_23>.4s, v<mul_29>.4s
    mul v<mul_33>.4s, v<zip2_26>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_34>.4s, v<zip2_26>.4s, v<load_hi_28>.4s
    mls v<mul_33>.4s, v<sqrdmulh_34>.4s, v28.4s
    add v<add_35>.4s, v<zip2_24>.4s, v<mul_33>.4s
    sub v<sub_36>.4s, v<zip2_24>.4s, v<mul_33>.4s
    ldp q<load_lo_37>, q<load_hi_38>, [x5, #640]
    mul v<mul_39>.4s, v<add_35>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_40>.4s, v<add_35>.4s, v<load_hi_38>.4s
    mls v<mul_39>.4s, v<sqrdmulh_40>.4s, v28.4s
    add v<add_41>.4s, v<add_31>.4s, v<mul_39>.4s
    sub v<sub_42>.4s, v<add_31>.4s, v<mul_39>.4s
    ldp q<load_lo_43>, q<load_hi_44>, [x5, #672]
    mul v<mul_45>.4s, v<sub_36>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_46>.4s, v<sub_36>.4s, v<load_hi_44>.4s
    mls v<mul_45>.4s, v<sqrdmulh_46>.4s, v28.4s
    add v<add_47>.4s, v<sub_32>.4s, v<mul_45>.4s
    sub v<sub_48>.4s, v<sub_32>.4s, v<mul_45>.4s
    mul v<mul_49>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_50>.4s, v<load_hi_6>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    sub v<sub_52>.4s, v<load_lo_5>.4s, v<mul_49>.4s
    mul v<mul_53>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[0]
    sqrdmulh v<sqrdmulh_54>.4s, v<load_hi_8>.4s, v<twiddle_pairs_14>.s[1]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<load_lo_7>.4s, v<mul_53>.4s
    zip1 v<zip1_57>.4s, v<add_51>.4s, v<sub_52>.4s
    zip2 v<zip2_58>.4s, v<add_51>.4s, v<sub_52>.4s
    zip1 v<zip1_59>.4s, v<add_55>.4s, v<sub_56>.4s
    zip2 v<zip2_60>.4s, v<add_55>.4s, v<sub_56>.4s
    zip1 v<zip1_61>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip2 v<zip2_62>.2d, v<zip1_57>.2d, v<zip1_59>.2d
    zip1 v<zip1_63>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    zip2 v<zip2_64>.2d, v<zip2_58>.2d, v<zip2_60>.2d
    mul v<mul_65>.4s, v<zip1_63>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_66>.4s, v<zip1_63>.4s, v<load_hi_28>.4s
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<zip1_61>.4s, v<mul_65>.4s
    sub v<sub_68>.4s, v<zip1_61>.4s, v<mul_65>.4s
    mul v<mul_69>.4s, v<zip2_64>.4s, v<load_lo_27>.4s
    sqrdmulh v<sqrdmulh_70>.4s, v<zip2_64>.4s, v<load_hi_28>.4s
    mls v<mul_69>.4s, v<sqrdmulh_70>.4s, v28.4s
    add v<add_71>.4s, v<zip2_62>.4s, v<mul_69>.4s
    sub v<sub_72>.4s, v<zip2_62>.4s, v<mul_69>.4s
    mul v<mul_73>.4s, v<add_71>.4s, v<load_lo_37>.4s
    sqrdmulh v<sqrdmulh_74>.4s, v<add_71>.4s, v<load_hi_38>.4s
    mls v<mul_73>.4s, v<sqrdmulh_74>.4s, v28.4s
    add v<add_75>.4s, v<add_67>.4s, v<mul_73>.4s
    sub v<sub_76>.4s, v<add_67>.4s, v<mul_73>.4s
    mul v<mul_77>.4s, v<sub_72>.4s, v<load_lo_43>.4s
    sqrdmulh v<sqrdmulh_78>.4s, v<sub_72>.4s, v<load_hi_44>.4s
    mls v<mul_77>.4s, v<sqrdmulh_78>.4s, v28.4s
    add v<add_79>.4s, v<sub_68>.4s, v<mul_77>.4s
    sub v<sub_80>.4s, v<sub_68>.4s, v<mul_77>.4s
    sqdmulh v<sqdmulh_81>.4s, v<add_41>.4s, v<add_75>.4s
    mul v<mul_82>.4s, v<add_75>.4s, v29.4s
    mul v<mul_83>.4s, v<mul_82>.4s, v<add_41>.4s
    sqdmulh v<sqdmulh_84>.4s, v<mul_83>.4s, v28.4s
    sub v<sub_85>.4s, v<sqdmulh_81>.4s, v<sqdmulh_84>.4s
    sshr v<montgomery_product_86>.4s, v<sub_85>.4s, #1
    sqdmulh v<sqdmulh_87>.4s, v<sub_42>.4s, v<sub_76>.4s
    mul v<mul_88>.4s, v<sub_76>.4s, v29.4s
    mul v<mul_89>.4s, v<mul_88>.4s, v<sub_42>.4s
    sqdmulh v<sqdmulh_90>.4s, v<mul_89>.4s, v28.4s
    sub v<sub_91>.4s, v<sqdmulh_87>.4s, v<sqdmulh_90>.4s
    sshr v<montgomery_product_92>.4s, v<sub_91>.4s, #1
    sqdmulh v<sqdmulh_93>.4s, v<add_47>.4s, v<add_79>.4s
    mul v<mul_94>.4s, v<add_79>.4s, v29.4s
    mul v<mul_95>.4s, v<mul_94>.4s, v<add_47>.4s
    sqdmulh v<sqdmulh_96>.4s, v<mul_95>.4s, v28.4s
    sub v<sub_97>.4s, v<sqdmulh_93>.4s, v<sqdmulh_96>.4s
    sshr v<montgomery_product_98>.4s, v<sub_97>.4s, #1
    sqdmulh v<sqdmulh_99>.4s, v<sub_48>.4s, v<sub_80>.4s
    mul v<mul_100>.4s, v<sub_80>.4s, v29.4s
    mul v<mul_101>.4s, v<mul_100>.4s, v<sub_48>.4s
    sqdmulh v<sqdmulh_102>.4s, v<mul_101>.4s, v28.4s
    sub v<sub_103>.4s, v<sqdmulh_99>.4s, v<sqdmulh_102>.4s
    sshr v<montgomery_product_104>.4s, v<sub_103>.4s, #1
    ldp q<load_lo_105>, q<load_hi_106>, [x7, #640]
    add v<add_107>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    sub v<sub_108>.4s, v<montgomery_product_86>.4s, v<montgomery_product_92>.4s
    mul v<mul_109>.4s, v<sub_108>.4s, v<load_lo_105>.4s
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_108>.4s, v<load_hi_106>.4s
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    ldp q<load_lo_111>, q<load_hi_112>, [x7, #672]
    add v<add_113>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    sub v<sub_114>.4s, v<montgomery_product_98>.4s, v<montgomery_product_104>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<load_lo_111>.4s
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<load_hi_112>.4s
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    ldp q<load_lo_117>, q<load_hi_118>, [x7, #192]
    add v<add_119>.4s, v<add_107>.4s, v<add_113>.4s
    sub v<sub_120>.4s, v<add_107>.4s, v<add_113>.4s
    mul v<mul_121>.4s, v<sub_120>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_122>.4s, v<sub_120>.4s, v<load_hi_118>.4s
    mls v<mul_121>.4s, v<sqrdmulh_122>.4s, v28.4s
    add v<add_123>.4s, v<mul_109>.4s, v<mul_115>.4s
    sub v<sub_124>.4s, v<mul_109>.4s, v<mul_115>.4s
    mul v<mul_125>.4s, v<sub_124>.4s, v<load_lo_117>.4s
    sqrdmulh v<sqrdmulh_126>.4s, v<sub_124>.4s, v<load_hi_118>.4s
    mls v<mul_125>.4s, v<sqrdmulh_126>.4s, v28.4s
    zip1 v<zip1_127>.4s, v<add_119>.4s, v<add_123>.4s
    zip2 v<zip2_128>.4s, v<add_119>.4s, v<add_123>.4s
    zip1 v<zip1_129>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip2 v<zip2_130>.4s, v<mul_121>.4s, v<mul_125>.4s
    zip1 v<zip1_131>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip2 v<zip2_132>.2d, v<zip1_127>.2d, v<zip1_129>.2d
    zip1 v<zip1_133>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    zip2 v<zip2_134>.2d, v<zip2_128>.2d, v<zip2_130>.2d
    ldr q<twiddle_pairs_135>, [x6, #208]
    add v<add_136>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    sub v<sub_137>.4s, v<zip1_131>.4s, v<zip2_132>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[2]
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<twiddle_pairs_135>.s[3]
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    ldr q<twiddle_pairs_140>, [x6, #224]
    add v<add_141>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    sub v<sub_142>.4s, v<zip1_133>.4s, v<zip2_134>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    stp q<add_136>, q<mul_138>, [x3, #384] // @slothy:writes=[ntt_work_384]
    stp q<add_141>, q<mul_143>, [x3, #416] // @slothy:writes=[ntt_work_416]
    ldp q<load_lo_145>, q<load_hi_146>, [x3, #448] // @slothy:reads=[ntt_work_448]
    ldp q<load_lo_147>, q<load_hi_148>, [x3, #480] // @slothy:reads=[ntt_work_480]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #448]
    ldp q<load_lo_151>, q<load_hi_152>, [x8, #480]
    mul v<mul_153>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_154>.4s, v<load_hi_146>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    add v<add_155>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    sub v<sub_156>.4s, v<load_lo_145>.4s, v<mul_153>.4s
    ldr q<twiddle_pairs_157>, [x4, #240]
    mul v<mul_158>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_hi_148>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_147>.4s, v<mul_158>.4s
    zip1 v<zip1_162>.4s, v<add_155>.4s, v<sub_156>.4s
    zip2 v<zip2_163>.4s, v<add_155>.4s, v<sub_156>.4s
    zip1 v<zip1_164>.4s, v<add_160>.4s, v<sub_161>.4s
    zip2 v<zip2_165>.4s, v<add_160>.4s, v<sub_161>.4s
    zip1 v<zip1_166>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip2 v<zip2_167>.2d, v<zip1_162>.2d, v<zip1_164>.2d
    zip1 v<zip1_168>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    zip2 v<zip2_169>.2d, v<zip2_163>.2d, v<zip2_165>.2d
    ldp q<load_lo_170>, q<load_hi_171>, [x5, #224]
    mul v<mul_172>.4s, v<zip1_168>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_173>.4s, v<zip1_168>.4s, v<load_hi_171>.4s
    mls v<mul_172>.4s, v<sqrdmulh_173>.4s, v28.4s
    add v<add_174>.4s, v<zip1_166>.4s, v<mul_172>.4s
    sub v<sub_175>.4s, v<zip1_166>.4s, v<mul_172>.4s
    mul v<mul_176>.4s, v<zip2_169>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_177>.4s, v<zip2_169>.4s, v<load_hi_171>.4s
    mls v<mul_176>.4s, v<sqrdmulh_177>.4s, v28.4s
    add v<add_178>.4s, v<zip2_167>.4s, v<mul_176>.4s
    sub v<sub_179>.4s, v<zip2_167>.4s, v<mul_176>.4s
    ldp q<load_lo_180>, q<load_hi_181>, [x5, #704]
    mul v<mul_182>.4s, v<add_178>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_183>.4s, v<add_178>.4s, v<load_hi_181>.4s
    mls v<mul_182>.4s, v<sqrdmulh_183>.4s, v28.4s
    add v<add_184>.4s, v<add_174>.4s, v<mul_182>.4s
    sub v<sub_185>.4s, v<add_174>.4s, v<mul_182>.4s
    ldp q<load_lo_186>, q<load_hi_187>, [x5, #736]
    mul v<mul_188>.4s, v<sub_179>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<sub_179>.4s, v<load_hi_187>.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    add v<add_190>.4s, v<sub_175>.4s, v<mul_188>.4s
    sub v<sub_191>.4s, v<sub_175>.4s, v<mul_188>.4s
    mul v<mul_192>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[2]
    sqrdmulh v<sqrdmulh_193>.4s, v<load_hi_150>.4s, v<twiddle_pairs_14>.s[3]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<load_lo_149>.4s, v<mul_192>.4s
    mul v<mul_196>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_197>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_196>.4s, v<sqrdmulh_197>.4s, v28.4s
    add v<add_198>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    sub v<sub_199>.4s, v<load_lo_151>.4s, v<mul_196>.4s
    zip1 v<zip1_200>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_201>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_202>.4s, v<add_198>.4s, v<sub_199>.4s
    zip2 v<zip2_203>.4s, v<add_198>.4s, v<sub_199>.4s
    zip1 v<zip1_204>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip2 v<zip2_205>.2d, v<zip1_200>.2d, v<zip1_202>.2d
    zip1 v<zip1_206>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    zip2 v<zip2_207>.2d, v<zip2_201>.2d, v<zip2_203>.2d
    mul v<mul_208>.4s, v<zip1_206>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<zip1_206>.4s, v<load_hi_171>.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    add v<add_210>.4s, v<zip1_204>.4s, v<mul_208>.4s
    sub v<sub_211>.4s, v<zip1_204>.4s, v<mul_208>.4s
    mul v<mul_212>.4s, v<zip2_207>.4s, v<load_lo_170>.4s
    sqrdmulh v<sqrdmulh_213>.4s, v<zip2_207>.4s, v<load_hi_171>.4s
    mls v<mul_212>.4s, v<sqrdmulh_213>.4s, v28.4s
    add v<add_214>.4s, v<zip2_205>.4s, v<mul_212>.4s
    sub v<sub_215>.4s, v<zip2_205>.4s, v<mul_212>.4s
    mul v<mul_216>.4s, v<add_214>.4s, v<load_lo_180>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_214>.4s, v<load_hi_181>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_210>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_210>.4s, v<mul_216>.4s
    mul v<mul_220>.4s, v<sub_215>.4s, v<load_lo_186>.4s
    sqrdmulh v<sqrdmulh_221>.4s, v<sub_215>.4s, v<load_hi_187>.4s
    mls v<mul_220>.4s, v<sqrdmulh_221>.4s, v28.4s
    add v<add_222>.4s, v<sub_211>.4s, v<mul_220>.4s
    sub v<sub_223>.4s, v<sub_211>.4s, v<mul_220>.4s
    sqdmulh v<sqdmulh_224>.4s, v<add_184>.4s, v<add_218>.4s
    mul v<mul_225>.4s, v<add_218>.4s, v29.4s
    mul v<mul_226>.4s, v<mul_225>.4s, v<add_184>.4s
    sqdmulh v<sqdmulh_227>.4s, v<mul_226>.4s, v28.4s
    sub v<sub_228>.4s, v<sqdmulh_224>.4s, v<sqdmulh_227>.4s
    sshr v<montgomery_product_229>.4s, v<sub_228>.4s, #1
    sqdmulh v<sqdmulh_230>.4s, v<sub_185>.4s, v<sub_219>.4s
    mul v<mul_231>.4s, v<sub_219>.4s, v29.4s
    mul v<mul_232>.4s, v<mul_231>.4s, v<sub_185>.4s
    sqdmulh v<sqdmulh_233>.4s, v<mul_232>.4s, v28.4s
    sub v<sub_234>.4s, v<sqdmulh_230>.4s, v<sqdmulh_233>.4s
    sshr v<montgomery_product_235>.4s, v<sub_234>.4s, #1
    sqdmulh v<sqdmulh_236>.4s, v<add_190>.4s, v<add_222>.4s
    mul v<mul_237>.4s, v<add_222>.4s, v29.4s
    mul v<mul_238>.4s, v<mul_237>.4s, v<add_190>.4s
    sqdmulh v<sqdmulh_239>.4s, v<mul_238>.4s, v28.4s
    sub v<sub_240>.4s, v<sqdmulh_236>.4s, v<sqdmulh_239>.4s
    sshr v<montgomery_product_241>.4s, v<sub_240>.4s, #1
    sqdmulh v<sqdmulh_242>.4s, v<sub_191>.4s, v<sub_223>.4s
    mul v<mul_243>.4s, v<sub_223>.4s, v29.4s
    mul v<mul_244>.4s, v<mul_243>.4s, v<sub_191>.4s
    sqdmulh v<sqdmulh_245>.4s, v<mul_244>.4s, v28.4s
    sub v<sub_246>.4s, v<sqdmulh_242>.4s, v<sqdmulh_245>.4s
    sshr v<montgomery_product_247>.4s, v<sub_246>.4s, #1
    ldp q<load_lo_248>, q<load_hi_249>, [x7, #704]
    add v<add_250>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    sub v<sub_251>.4s, v<montgomery_product_229>.4s, v<montgomery_product_235>.4s
    mul v<mul_252>.4s, v<sub_251>.4s, v<load_lo_248>.4s
    sqrdmulh v<sqrdmulh_253>.4s, v<sub_251>.4s, v<load_hi_249>.4s
    mls v<mul_252>.4s, v<sqrdmulh_253>.4s, v28.4s
    ldp q<load_lo_254>, q<load_hi_255>, [x7, #736]
    add v<add_256>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    sub v<sub_257>.4s, v<montgomery_product_241>.4s, v<montgomery_product_247>.4s
    mul v<mul_258>.4s, v<sub_257>.4s, v<load_lo_254>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<sub_257>.4s, v<load_hi_255>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    ldp q<load_lo_260>, q<load_hi_261>, [x7, #224]
    add v<add_262>.4s, v<add_250>.4s, v<add_256>.4s
    sub v<sub_263>.4s, v<add_250>.4s, v<add_256>.4s
    mul v<mul_264>.4s, v<sub_263>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_265>.4s, v<sub_263>.4s, v<load_hi_261>.4s
    mls v<mul_264>.4s, v<sqrdmulh_265>.4s, v28.4s
    add v<add_266>.4s, v<mul_252>.4s, v<mul_258>.4s
    sub v<sub_267>.4s, v<mul_252>.4s, v<mul_258>.4s
    mul v<mul_268>.4s, v<sub_267>.4s, v<load_lo_260>.4s
    sqrdmulh v<sqrdmulh_269>.4s, v<sub_267>.4s, v<load_hi_261>.4s
    mls v<mul_268>.4s, v<sqrdmulh_269>.4s, v28.4s
    zip1 v<zip1_270>.4s, v<add_262>.4s, v<add_266>.4s
    zip2 v<zip2_271>.4s, v<add_262>.4s, v<add_266>.4s
    zip1 v<zip1_272>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip2 v<zip2_273>.4s, v<mul_264>.4s, v<mul_268>.4s
    zip1 v<zip1_274>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip2 v<zip2_275>.2d, v<zip1_270>.2d, v<zip1_272>.2d
    zip1 v<zip1_276>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    zip2 v<zip2_277>.2d, v<zip2_271>.2d, v<zip2_273>.2d
    add v<add_278>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    sub v<sub_279>.4s, v<zip1_274>.4s, v<zip2_275>.4s
    mul v<mul_280>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_281>.4s, v<sub_279>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_280>.4s, v<sqrdmulh_281>.4s, v28.4s
    ldr q<twiddle_pairs_282>, [x6, #240]
    add v<add_283>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    sub v<sub_284>.4s, v<zip1_276>.4s, v<zip2_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[0]
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<twiddle_pairs_282>.s[1]
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    stp q<add_278>, q<mul_280>, [x3, #448] // @slothy:writes=[ntt_work_448]
    stp q<add_283>, q<mul_285>, [x3, #480] // @slothy:writes=[ntt_work_480]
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
    ldr q<twiddle_pairs_17>, [x6, #48]
    add v<add_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_19>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    mul v<mul_20>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_21>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr q<twiddle_pairs_22>, [x6, #64]
    add v<add_23>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_24>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_28>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr q<twiddle_pairs_31>, [x6, #80]
    add v<add_32>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_33>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_34>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_37>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_38>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[2]
    sqrdmulh v<sqrdmulh_39>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[3]
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    ldr q<twiddle_pairs_40>, [x6, #96]
    add v<add_41>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_43>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[0]
    sqrdmulh v<sqrdmulh_44>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[1]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[2]
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[3]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldr q<twiddle_pairs_49>, [x6, #112]
    add v<add_50>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_51>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_52>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[0]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[1]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    ldr q<twiddle_pairs_54>, [x6, #16]
    add v<add_55>.4s, v<add_18>.4s, v<add_23>.4s
    sub v<sub_56>.4s, v<add_18>.4s, v<add_23>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldr q<twiddle_pairs_59>, [x6, #32]
    add v<add_60>.4s, v<add_27>.4s, v<add_32>.4s
    sub v<sub_61>.4s, v<add_27>.4s, v<add_32>.4s
    mul v<mul_62>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<add_36>.4s, v<add_41>.4s
    sub v<sub_65>.4s, v<add_36>.4s, v<add_41>.4s
    mul v<mul_66>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_45>.4s, v<add_50>.4s
    sub v<sub_69>.4s, v<add_45>.4s, v<add_50>.4s
    mul v<mul_70>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<mul_20>.4s, v<mul_25>.4s
    sub v<sub_73>.4s, v<mul_20>.4s, v<mul_25>.4s
    mul v<mul_74>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_75>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_74>.4s, v<sqrdmulh_75>.4s, v28.4s
    add v<add_76>.4s, v<mul_29>.4s, v<mul_34>.4s
    sub v<sub_77>.4s, v<mul_29>.4s, v<mul_34>.4s
    mul v<mul_78>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_79>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_78>.4s, v<sqrdmulh_79>.4s, v28.4s
    add v<add_80>.4s, v<mul_38>.4s, v<mul_43>.4s
    sub v<sub_81>.4s, v<mul_38>.4s, v<mul_43>.4s
    mul v<mul_82>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<mul_47>.4s, v<mul_52>.4s
    sub v<sub_85>.4s, v<mul_47>.4s, v<mul_52>.4s
    mul v<mul_86>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_87>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    ldr q<twiddle_pairs_88>, [x6, #0]
    add v<add_89>.4s, v<add_55>.4s, v<add_60>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<add_60>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<add_64>.4s, v<add_68>.4s
    sub v<sub_94>.4s, v<add_64>.4s, v<add_68>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_72>.4s, v<add_76>.4s
    sub v<sub_98>.4s, v<add_72>.4s, v<add_76>.4s
    mul v<mul_99>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_80>.4s, v<add_84>.4s
    sub v<sub_102>.4s, v<add_80>.4s, v<add_84>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<mul_57>.4s, v<mul_62>.4s
    sub v<sub_106>.4s, v<mul_57>.4s, v<mul_62>.4s
    mul v<mul_107>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_108>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_107>.4s, v<sqrdmulh_108>.4s, v28.4s
    add v<add_109>.4s, v<mul_66>.4s, v<mul_70>.4s
    sub v<sub_110>.4s, v<mul_66>.4s, v<mul_70>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_74>.4s, v<mul_78>.4s
    sub v<sub_114>.4s, v<mul_74>.4s, v<mul_78>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<mul_82>.4s, v<mul_86>.4s
    sub v<sub_118>.4s, v<mul_82>.4s, v<mul_86>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<add_89>.4s, v<add_93>.4s
    sub v<sub_122>.4s, v<add_89>.4s, v<add_93>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_97>.4s, v<add_101>.4s
    sub v<sub_126>.4s, v<add_97>.4s, v<add_101>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<add_105>.4s, v<add_109>.4s
    sub v<sub_130>.4s, v<add_105>.4s, v<add_109>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    add v<add_133>.4s, v<add_113>.4s, v<add_117>.4s
    sub v<sub_134>.4s, v<add_113>.4s, v<add_117>.4s
    mul v<mul_135>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_136>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<mul_91>.4s, v<mul_95>.4s
    sub v<sub_138>.4s, v<mul_91>.4s, v<mul_95>.4s
    mul v<mul_139>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_140>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_139>.4s, v<sqrdmulh_140>.4s, v28.4s
    add v<add_141>.4s, v<mul_99>.4s, v<mul_103>.4s
    sub v<sub_142>.4s, v<mul_99>.4s, v<mul_103>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    add v<add_145>.4s, v<mul_107>.4s, v<mul_111>.4s
    sub v<sub_146>.4s, v<mul_107>.4s, v<mul_111>.4s
    mul v<mul_147>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_148>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<mul_115>.4s, v<mul_119>.4s
    sub v<sub_150>.4s, v<mul_115>.4s, v<mul_119>.4s
    mul v<mul_151>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_152>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    mul v<mul_153>.4s, v<add_121>.4s, v30.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<add_121>.4s, v31.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    sshr v<sign_155>.4s, v<mul_153>.4s, #31
    and v<and_156>.16b, v<sign_155>.16b, v28.16b
    add v<add_157>.4s, v<mul_153>.4s, v<and_156>.4s
    str q<add_157>, [x8, #512]
    mul v<mul_158>.4s, v<add_125>.4s, v30.4s
    sqrdmulh v<sqrdmulh_159>.4s, v<add_125>.4s, v31.4s
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    sshr v<sign_160>.4s, v<mul_158>.4s, #31
    and v<and_161>.16b, v<sign_160>.16b, v28.16b
    add v<add_162>.4s, v<mul_158>.4s, v<and_161>.4s
    str q<add_162>, [x8, #544]
    mul v<mul_163>.4s, v<add_129>.4s, v30.4s
    sqrdmulh v<sqrdmulh_164>.4s, v<add_129>.4s, v31.4s
    mls v<mul_163>.4s, v<sqrdmulh_164>.4s, v28.4s
    sshr v<sign_165>.4s, v<mul_163>.4s, #31
    and v<and_166>.16b, v<sign_165>.16b, v28.16b
    add v<add_167>.4s, v<mul_163>.4s, v<and_166>.4s
    str q<add_167>, [x8, #576]
    mul v<mul_168>.4s, v<add_133>.4s, v30.4s
    sqrdmulh v<sqrdmulh_169>.4s, v<add_133>.4s, v31.4s
    mls v<mul_168>.4s, v<sqrdmulh_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<mul_168>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<mul_168>.4s, v<and_171>.4s
    str q<add_172>, [x8, #608]
    mul v<mul_173>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_174>.4s, v<add_137>.4s, v31.4s
    mls v<mul_173>.4s, v<sqrdmulh_174>.4s, v28.4s
    sshr v<sign_175>.4s, v<mul_173>.4s, #31
    and v<and_176>.16b, v<sign_175>.16b, v28.16b
    add v<add_177>.4s, v<mul_173>.4s, v<and_176>.4s
    str q<add_177>, [x8, #640]
    mul v<mul_178>.4s, v<add_141>.4s, v30.4s
    sqrdmulh v<sqrdmulh_179>.4s, v<add_141>.4s, v31.4s
    mls v<mul_178>.4s, v<sqrdmulh_179>.4s, v28.4s
    sshr v<sign_180>.4s, v<mul_178>.4s, #31
    and v<and_181>.16b, v<sign_180>.16b, v28.16b
    add v<add_182>.4s, v<mul_178>.4s, v<and_181>.4s
    str q<add_182>, [x8, #672]
    mul v<mul_183>.4s, v<add_145>.4s, v30.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<add_145>.4s, v31.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    sshr v<sign_185>.4s, v<mul_183>.4s, #31
    and v<and_186>.16b, v<sign_185>.16b, v28.16b
    add v<add_187>.4s, v<mul_183>.4s, v<and_186>.4s
    str q<add_187>, [x8, #704]
    mul v<mul_188>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<add_149>.4s, v31.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    sshr v<sign_190>.4s, v<mul_188>.4s, #31
    and v<and_191>.16b, v<sign_190>.16b, v28.16b
    add v<add_192>.4s, v<mul_188>.4s, v<and_191>.4s
    str q<add_192>, [x8, #736]
    mul v<mul_193>.4s, v<mul_123>.4s, v30.4s
    sqrdmulh v<sqrdmulh_194>.4s, v<mul_123>.4s, v31.4s
    mls v<mul_193>.4s, v<sqrdmulh_194>.4s, v28.4s
    sshr v<sign_195>.4s, v<mul_193>.4s, #31
    and v<and_196>.16b, v<sign_195>.16b, v28.16b
    add v<add_197>.4s, v<mul_193>.4s, v<and_196>.4s
    str q<add_197>, [x8, #768]
    mul v<mul_198>.4s, v<mul_127>.4s, v30.4s
    sqrdmulh v<sqrdmulh_199>.4s, v<mul_127>.4s, v31.4s
    mls v<mul_198>.4s, v<sqrdmulh_199>.4s, v28.4s
    sshr v<sign_200>.4s, v<mul_198>.4s, #31
    and v<and_201>.16b, v<sign_200>.16b, v28.16b
    add v<add_202>.4s, v<mul_198>.4s, v<and_201>.4s
    str q<add_202>, [x8, #800]
    mul v<mul_203>.4s, v<mul_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_204>.4s, v<mul_131>.4s, v31.4s
    mls v<mul_203>.4s, v<sqrdmulh_204>.4s, v28.4s
    sshr v<sign_205>.4s, v<mul_203>.4s, #31
    and v<and_206>.16b, v<sign_205>.16b, v28.16b
    add v<add_207>.4s, v<mul_203>.4s, v<and_206>.4s
    str q<add_207>, [x8, #832]
    mul v<mul_208>.4s, v<mul_135>.4s, v30.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<mul_135>.4s, v31.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    sshr v<sign_210>.4s, v<mul_208>.4s, #31
    and v<and_211>.16b, v<sign_210>.16b, v28.16b
    add v<add_212>.4s, v<mul_208>.4s, v<and_211>.4s
    str q<add_212>, [x8, #864]
    mul v<mul_213>.4s, v<mul_139>.4s, v30.4s
    sqrdmulh v<sqrdmulh_214>.4s, v<mul_139>.4s, v31.4s
    mls v<mul_213>.4s, v<sqrdmulh_214>.4s, v28.4s
    sshr v<sign_215>.4s, v<mul_213>.4s, #31
    and v<and_216>.16b, v<sign_215>.16b, v28.16b
    add v<add_217>.4s, v<mul_213>.4s, v<and_216>.4s
    str q<add_217>, [x8, #896]
    mul v<mul_218>.4s, v<mul_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_219>.4s, v<mul_143>.4s, v31.4s
    mls v<mul_218>.4s, v<sqrdmulh_219>.4s, v28.4s
    sshr v<sign_220>.4s, v<mul_218>.4s, #31
    and v<and_221>.16b, v<sign_220>.16b, v28.16b
    add v<add_222>.4s, v<mul_218>.4s, v<and_221>.4s
    str q<add_222>, [x8, #928]
    mul v<mul_223>.4s, v<mul_147>.4s, v30.4s
    sqrdmulh v<sqrdmulh_224>.4s, v<mul_147>.4s, v31.4s
    mls v<mul_223>.4s, v<sqrdmulh_224>.4s, v28.4s
    sshr v<sign_225>.4s, v<mul_223>.4s, #31
    and v<and_226>.16b, v<sign_225>.16b, v28.16b
    add v<add_227>.4s, v<mul_223>.4s, v<and_226>.4s
    str q<add_227>, [x8, #960]
    mul v<mul_228>.4s, v<mul_151>.4s, v30.4s
    sqrdmulh v<sqrdmulh_229>.4s, v<mul_151>.4s, v31.4s
    mls v<mul_228>.4s, v<sqrdmulh_229>.4s, v28.4s
    sshr v<sign_230>.4s, v<mul_228>.4s, #31
    and v<and_231>.16b, v<sign_230>.16b, v28.16b
    add v<add_232>.4s, v<mul_228>.4s, v<and_231>.4s
    str q<add_232>, [x8, #992]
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
    ldr q<twiddle_pairs_17>, [x6, #48]
    add v<add_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_19>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    mul v<mul_20>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[2]
    sqrdmulh v<sqrdmulh_21>.4s, v<sub_19>.4s, v<twiddle_pairs_17>.s[3]
    mls v<mul_20>.4s, v<sqrdmulh_21>.4s, v28.4s
    ldr q<twiddle_pairs_22>, [x6, #64]
    add v<add_23>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_24>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_25>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[0]
    sqrdmulh v<sqrdmulh_26>.4s, v<sub_24>.4s, v<twiddle_pairs_22>.s[1]
    mls v<mul_25>.4s, v<sqrdmulh_26>.4s, v28.4s
    add v<add_27>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_28>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_29>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[2]
    sqrdmulh v<sqrdmulh_30>.4s, v<sub_28>.4s, v<twiddle_pairs_22>.s[3]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    ldr q<twiddle_pairs_31>, [x6, #80]
    add v<add_32>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_33>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_34>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<sub_33>.4s, v<twiddle_pairs_31>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_37>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_38>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[2]
    sqrdmulh v<sqrdmulh_39>.4s, v<sub_37>.4s, v<twiddle_pairs_31>.s[3]
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    ldr q<twiddle_pairs_40>, [x6, #96]
    add v<add_41>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_42>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_43>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[0]
    sqrdmulh v<sqrdmulh_44>.4s, v<sub_42>.4s, v<twiddle_pairs_40>.s[1]
    mls v<mul_43>.4s, v<sqrdmulh_44>.4s, v28.4s
    add v<add_45>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_46>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_47>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[2]
    sqrdmulh v<sqrdmulh_48>.4s, v<sub_46>.4s, v<twiddle_pairs_40>.s[3]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    ldr q<twiddle_pairs_49>, [x6, #112]
    add v<add_50>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_51>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_52>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[0]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_51>.4s, v<twiddle_pairs_49>.s[1]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    ldr q<twiddle_pairs_54>, [x6, #16]
    add v<add_55>.4s, v<add_18>.4s, v<add_23>.4s
    sub v<sub_56>.4s, v<add_18>.4s, v<add_23>.4s
    mul v<mul_57>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_58>.4s, v<sub_56>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    ldr q<twiddle_pairs_59>, [x6, #32]
    add v<add_60>.4s, v<add_27>.4s, v<add_32>.4s
    sub v<sub_61>.4s, v<add_27>.4s, v<add_32>.4s
    mul v<mul_62>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_61>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<add_36>.4s, v<add_41>.4s
    sub v<sub_65>.4s, v<add_36>.4s, v<add_41>.4s
    mul v<mul_66>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<sub_65>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_45>.4s, v<add_50>.4s
    sub v<sub_69>.4s, v<add_45>.4s, v<add_50>.4s
    mul v<mul_70>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_69>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<mul_20>.4s, v<mul_25>.4s
    sub v<sub_73>.4s, v<mul_20>.4s, v<mul_25>.4s
    mul v<mul_74>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[2]
    sqrdmulh v<sqrdmulh_75>.4s, v<sub_73>.4s, v<twiddle_pairs_54>.s[3]
    mls v<mul_74>.4s, v<sqrdmulh_75>.4s, v28.4s
    add v<add_76>.4s, v<mul_29>.4s, v<mul_34>.4s
    sub v<sub_77>.4s, v<mul_29>.4s, v<mul_34>.4s
    mul v<mul_78>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[0]
    sqrdmulh v<sqrdmulh_79>.4s, v<sub_77>.4s, v<twiddle_pairs_59>.s[1]
    mls v<mul_78>.4s, v<sqrdmulh_79>.4s, v28.4s
    add v<add_80>.4s, v<mul_38>.4s, v<mul_43>.4s
    sub v<sub_81>.4s, v<mul_38>.4s, v<mul_43>.4s
    mul v<mul_82>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[2]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_81>.4s, v<twiddle_pairs_59>.s[3]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<mul_47>.4s, v<mul_52>.4s
    sub v<sub_85>.4s, v<mul_47>.4s, v<mul_52>.4s
    mul v<mul_86>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[0]
    sqrdmulh v<sqrdmulh_87>.4s, v<sub_85>.4s, v<twiddle_pairs_17>.s[1]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    ldr q<twiddle_pairs_88>, [x6, #0]
    add v<add_89>.4s, v<add_55>.4s, v<add_60>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<add_60>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<add_64>.4s, v<add_68>.4s
    sub v<sub_94>.4s, v<add_64>.4s, v<add_68>.4s
    mul v<mul_95>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_96>.4s, v<sub_94>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_72>.4s, v<add_76>.4s
    sub v<sub_98>.4s, v<add_72>.4s, v<add_76>.4s
    mul v<mul_99>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_100>.4s, v<sub_98>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_99>.4s, v<sqrdmulh_100>.4s, v28.4s
    add v<add_101>.4s, v<add_80>.4s, v<add_84>.4s
    sub v<sub_102>.4s, v<add_80>.4s, v<add_84>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<mul_57>.4s, v<mul_62>.4s
    sub v<sub_106>.4s, v<mul_57>.4s, v<mul_62>.4s
    mul v<mul_107>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_108>.4s, v<sub_106>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_107>.4s, v<sqrdmulh_108>.4s, v28.4s
    add v<add_109>.4s, v<mul_66>.4s, v<mul_70>.4s
    sub v<sub_110>.4s, v<mul_66>.4s, v<mul_70>.4s
    mul v<mul_111>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_112>.4s, v<sub_110>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_111>.4s, v<sqrdmulh_112>.4s, v28.4s
    add v<add_113>.4s, v<mul_74>.4s, v<mul_78>.4s
    sub v<sub_114>.4s, v<mul_74>.4s, v<mul_78>.4s
    mul v<mul_115>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[2]
    sqrdmulh v<sqrdmulh_116>.4s, v<sub_114>.4s, v<twiddle_pairs_88>.s[3]
    mls v<mul_115>.4s, v<sqrdmulh_116>.4s, v28.4s
    add v<add_117>.4s, v<mul_82>.4s, v<mul_86>.4s
    sub v<sub_118>.4s, v<mul_82>.4s, v<mul_86>.4s
    mul v<mul_119>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[0]
    sqrdmulh v<sqrdmulh_120>.4s, v<sub_118>.4s, v<twiddle_pairs_54>.s[1]
    mls v<mul_119>.4s, v<sqrdmulh_120>.4s, v28.4s
    add v<add_121>.4s, v<add_89>.4s, v<add_93>.4s
    sub v<sub_122>.4s, v<add_89>.4s, v<add_93>.4s
    mul v<mul_123>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_124>.4s, v<sub_122>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_123>.4s, v<sqrdmulh_124>.4s, v28.4s
    add v<add_125>.4s, v<add_97>.4s, v<add_101>.4s
    sub v<sub_126>.4s, v<add_97>.4s, v<add_101>.4s
    mul v<mul_127>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_128>.4s, v<sub_126>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_127>.4s, v<sqrdmulh_128>.4s, v28.4s
    add v<add_129>.4s, v<add_105>.4s, v<add_109>.4s
    sub v<sub_130>.4s, v<add_105>.4s, v<add_109>.4s
    mul v<mul_131>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_132>.4s, v<sub_130>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_131>.4s, v<sqrdmulh_132>.4s, v28.4s
    add v<add_133>.4s, v<add_113>.4s, v<add_117>.4s
    sub v<sub_134>.4s, v<add_113>.4s, v<add_117>.4s
    mul v<mul_135>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_136>.4s, v<sub_134>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_135>.4s, v<sqrdmulh_136>.4s, v28.4s
    add v<add_137>.4s, v<mul_91>.4s, v<mul_95>.4s
    sub v<sub_138>.4s, v<mul_91>.4s, v<mul_95>.4s
    mul v<mul_139>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_140>.4s, v<sub_138>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_139>.4s, v<sqrdmulh_140>.4s, v28.4s
    add v<add_141>.4s, v<mul_99>.4s, v<mul_103>.4s
    sub v<sub_142>.4s, v<mul_99>.4s, v<mul_103>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    add v<add_145>.4s, v<mul_107>.4s, v<mul_111>.4s
    sub v<sub_146>.4s, v<mul_107>.4s, v<mul_111>.4s
    mul v<mul_147>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_148>.4s, v<sub_146>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_147>.4s, v<sqrdmulh_148>.4s, v28.4s
    add v<add_149>.4s, v<mul_115>.4s, v<mul_119>.4s
    sub v<sub_150>.4s, v<mul_115>.4s, v<mul_119>.4s
    mul v<mul_151>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[0]
    sqrdmulh v<sqrdmulh_152>.4s, v<sub_150>.4s, v<twiddle_pairs_88>.s[1]
    mls v<mul_151>.4s, v<sqrdmulh_152>.4s, v28.4s
    mul v<mul_153>.4s, v<add_121>.4s, v30.4s
    sqrdmulh v<sqrdmulh_154>.4s, v<add_121>.4s, v31.4s
    mls v<mul_153>.4s, v<sqrdmulh_154>.4s, v28.4s
    sshr v<sign_155>.4s, v<mul_153>.4s, #31
    and v<and_156>.16b, v<sign_155>.16b, v28.16b
    add v<add_157>.4s, v<mul_153>.4s, v<and_156>.4s
    str q<add_157>, [x8, #528]
    mul v<mul_158>.4s, v<add_125>.4s, v30.4s
    sqrdmulh v<sqrdmulh_159>.4s, v<add_125>.4s, v31.4s
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    sshr v<sign_160>.4s, v<mul_158>.4s, #31
    and v<and_161>.16b, v<sign_160>.16b, v28.16b
    add v<add_162>.4s, v<mul_158>.4s, v<and_161>.4s
    str q<add_162>, [x8, #560]
    mul v<mul_163>.4s, v<add_129>.4s, v30.4s
    sqrdmulh v<sqrdmulh_164>.4s, v<add_129>.4s, v31.4s
    mls v<mul_163>.4s, v<sqrdmulh_164>.4s, v28.4s
    sshr v<sign_165>.4s, v<mul_163>.4s, #31
    and v<and_166>.16b, v<sign_165>.16b, v28.16b
    add v<add_167>.4s, v<mul_163>.4s, v<and_166>.4s
    str q<add_167>, [x8, #592]
    mul v<mul_168>.4s, v<add_133>.4s, v30.4s
    sqrdmulh v<sqrdmulh_169>.4s, v<add_133>.4s, v31.4s
    mls v<mul_168>.4s, v<sqrdmulh_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<mul_168>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<mul_168>.4s, v<and_171>.4s
    str q<add_172>, [x8, #624]
    mul v<mul_173>.4s, v<add_137>.4s, v30.4s
    sqrdmulh v<sqrdmulh_174>.4s, v<add_137>.4s, v31.4s
    mls v<mul_173>.4s, v<sqrdmulh_174>.4s, v28.4s
    sshr v<sign_175>.4s, v<mul_173>.4s, #31
    and v<and_176>.16b, v<sign_175>.16b, v28.16b
    add v<add_177>.4s, v<mul_173>.4s, v<and_176>.4s
    str q<add_177>, [x8, #656]
    mul v<mul_178>.4s, v<add_141>.4s, v30.4s
    sqrdmulh v<sqrdmulh_179>.4s, v<add_141>.4s, v31.4s
    mls v<mul_178>.4s, v<sqrdmulh_179>.4s, v28.4s
    sshr v<sign_180>.4s, v<mul_178>.4s, #31
    and v<and_181>.16b, v<sign_180>.16b, v28.16b
    add v<add_182>.4s, v<mul_178>.4s, v<and_181>.4s
    str q<add_182>, [x8, #688]
    mul v<mul_183>.4s, v<add_145>.4s, v30.4s
    sqrdmulh v<sqrdmulh_184>.4s, v<add_145>.4s, v31.4s
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    sshr v<sign_185>.4s, v<mul_183>.4s, #31
    and v<and_186>.16b, v<sign_185>.16b, v28.16b
    add v<add_187>.4s, v<mul_183>.4s, v<and_186>.4s
    str q<add_187>, [x8, #720]
    mul v<mul_188>.4s, v<add_149>.4s, v30.4s
    sqrdmulh v<sqrdmulh_189>.4s, v<add_149>.4s, v31.4s
    mls v<mul_188>.4s, v<sqrdmulh_189>.4s, v28.4s
    sshr v<sign_190>.4s, v<mul_188>.4s, #31
    and v<and_191>.16b, v<sign_190>.16b, v28.16b
    add v<add_192>.4s, v<mul_188>.4s, v<and_191>.4s
    str q<add_192>, [x8, #752]
    mul v<mul_193>.4s, v<mul_123>.4s, v30.4s
    sqrdmulh v<sqrdmulh_194>.4s, v<mul_123>.4s, v31.4s
    mls v<mul_193>.4s, v<sqrdmulh_194>.4s, v28.4s
    sshr v<sign_195>.4s, v<mul_193>.4s, #31
    and v<and_196>.16b, v<sign_195>.16b, v28.16b
    add v<add_197>.4s, v<mul_193>.4s, v<and_196>.4s
    str q<add_197>, [x8, #784]
    mul v<mul_198>.4s, v<mul_127>.4s, v30.4s
    sqrdmulh v<sqrdmulh_199>.4s, v<mul_127>.4s, v31.4s
    mls v<mul_198>.4s, v<sqrdmulh_199>.4s, v28.4s
    sshr v<sign_200>.4s, v<mul_198>.4s, #31
    and v<and_201>.16b, v<sign_200>.16b, v28.16b
    add v<add_202>.4s, v<mul_198>.4s, v<and_201>.4s
    str q<add_202>, [x8, #816]
    mul v<mul_203>.4s, v<mul_131>.4s, v30.4s
    sqrdmulh v<sqrdmulh_204>.4s, v<mul_131>.4s, v31.4s
    mls v<mul_203>.4s, v<sqrdmulh_204>.4s, v28.4s
    sshr v<sign_205>.4s, v<mul_203>.4s, #31
    and v<and_206>.16b, v<sign_205>.16b, v28.16b
    add v<add_207>.4s, v<mul_203>.4s, v<and_206>.4s
    str q<add_207>, [x8, #848]
    mul v<mul_208>.4s, v<mul_135>.4s, v30.4s
    sqrdmulh v<sqrdmulh_209>.4s, v<mul_135>.4s, v31.4s
    mls v<mul_208>.4s, v<sqrdmulh_209>.4s, v28.4s
    sshr v<sign_210>.4s, v<mul_208>.4s, #31
    and v<and_211>.16b, v<sign_210>.16b, v28.16b
    add v<add_212>.4s, v<mul_208>.4s, v<and_211>.4s
    str q<add_212>, [x8, #880]
    mul v<mul_213>.4s, v<mul_139>.4s, v30.4s
    sqrdmulh v<sqrdmulh_214>.4s, v<mul_139>.4s, v31.4s
    mls v<mul_213>.4s, v<sqrdmulh_214>.4s, v28.4s
    sshr v<sign_215>.4s, v<mul_213>.4s, #31
    and v<and_216>.16b, v<sign_215>.16b, v28.16b
    add v<add_217>.4s, v<mul_213>.4s, v<and_216>.4s
    str q<add_217>, [x8, #912]
    mul v<mul_218>.4s, v<mul_143>.4s, v30.4s
    sqrdmulh v<sqrdmulh_219>.4s, v<mul_143>.4s, v31.4s
    mls v<mul_218>.4s, v<sqrdmulh_219>.4s, v28.4s
    sshr v<sign_220>.4s, v<mul_218>.4s, #31
    and v<and_221>.16b, v<sign_220>.16b, v28.16b
    add v<add_222>.4s, v<mul_218>.4s, v<and_221>.4s
    str q<add_222>, [x8, #944]
    mul v<mul_223>.4s, v<mul_147>.4s, v30.4s
    sqrdmulh v<sqrdmulh_224>.4s, v<mul_147>.4s, v31.4s
    mls v<mul_223>.4s, v<sqrdmulh_224>.4s, v28.4s
    sshr v<sign_225>.4s, v<mul_223>.4s, #31
    and v<and_226>.16b, v<sign_225>.16b, v28.16b
    add v<add_227>.4s, v<mul_223>.4s, v<and_226>.4s
    str q<add_227>, [x8, #976]
    mul v<mul_228>.4s, v<mul_151>.4s, v30.4s
    sqrdmulh v<sqrdmulh_229>.4s, v<mul_151>.4s, v31.4s
    mls v<mul_228>.4s, v<sqrdmulh_229>.4s, v28.4s
    sshr v<sign_230>.4s, v<mul_228>.4s, #31
    and v<and_231>.16b, v<sign_230>.16b, v28.16b
    add v<add_232>.4s, v<mul_228>.4s, v<and_231>.4s
    str q<add_232>, [x8, #1008]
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
    .word 101324, 415428003, 144421, 592125534
    .word 31578, 129469676, 200600, 822459214
    .word -95862, -393033824, 222953, 914106427
    .word -12238, -50175752, -249593, -1023330322
    .word -236241, -968587174, -137513, -563802761
    .word 148542, 609021618, 11407, 46768655
    .word -172971, -709180422, 131682, 539895684
    .word -148330, -608152419, 150772, 618164609
    .word -181631, -744686388, 185568, 760828073
    .word -54714, -224327186, -115888, -475140346
    .word -202926, -831995805, 109410, 448580571
    .word 118635, 486403035, 170323, 698323633
    .word -120721, -494955627, 78732, 322800892
    .word -206319, -845907092, -227464, -932601509
    .word 196995, 807678728, 191319, 784407150
    .word 219586, 900301740, 0, 0
.Lmul1024_ntt_p0_forward_small:
    .word 181844, 257927, -86456, 102581
    .word 745559688, 1057499690, -354469261, 420581698
    .word -18988, -107191, 230424, 121601
    .word -77850726, -439482680, 944737497, 498563624
    .word -141111, 133582, 247562, -232219
    .word -578554547, 547685677, 1015003230, -952096990
    .word 137588, 117880, 68499, 23649
    .word 564110261, 483307538, 280845632, 96960807
    .word -123497, -177498, 94167, 255276
    .word -506337216, -727741105, 386084331, 1046630600
    .word 106346, 261660, -117305, 259641
    .word 436018183, 1072804975, -480950040, 1064527083
    .word 234048, 152100, 21290, -249503
    .word 959595883, 623609404, 87288917, -1022961323
    .word 229851, 202196, -103658, 256989
    .word 942388200, 829002808, -424997394, 1053653893
    .word 119176, 204876, -48011, -36705
    .word 488621133, 839990797, -196844912, -150490356
    .word 234066, 1983, 174212, 243057
    .word 959669683, 8130292, 714268517, 996532748
    .word -199538, 209265, 239317, -72442
    .word -818105018, 857985680, 981198762, -297011916
    .word -196112, 26346, -224284, 97670
    .word -804058432, 108018497, -919563521, 400446617
    .word 233887, -184303, -116352, 141522
    .word 958935784, -755641578, -477042744, 580239646
    .word 76023, -95791, -77332, 132199
    .word 311694002, -392742725, -317060897, 542015382
    .word -40010, 23654, -171029, 96557
    .word -164040843, 96981307, -701218230, 395883322
    .word 60740, -85656, -180351, -89115
    .word 249033762, -351189264, -739438393, -365371151
    .word 167169, 260888, -197248, -93709
    .word 685392245, 1069639778, -808716027, -384206533
    .word -192647, 238076, -197363, 58740
    .word -789851945, 976110667, -809187527, 240833770
    .word -136397, 138056, -175274, -151498
    .word -559227166, 566029059, -718622713, -621141206
    .word 90294, -126195, 243963, -50813
    .word 370205046, -517399006, 1000247344, -208333101
    .word 255228, 390, 58827, 191227
    .word 1046433800, 1598998, 241190470, 784029951
    .word -243726, 233085, 4688, -198013
    .word -999275645, 955647587, 19220782, -811852524
    .word 207867, 81252, 233230, 258514
    .word 852253886, 333132882, 956242086, 1059906387
    .word -204816, 50762, 25834, 108543
    .word -839744798, 208124001, 105919299, 445025875
    .word 523777, 523777, 523777, 523777
    .word 3892052481, 3892052481, 3892052481, 3892052481
    .word 32704, 32704, 32704, 32704
    .word 134086272, 134086272, 134086272, 134086272
.Lmul1024_ntt_p0_inverse:
    .word -101324, -415428003, -31578, -129469676
    .word -144421, -592125534, 12238, 50175752
    .word -222953, -914106427, 95862, 393033824
    .word -200600, -822459214, 148330, 608152419
    .word -131682, -539895684, 172971, 709180422
    .word -11407, -46768655, -148542, -609021618
    .word 137513, 563802761, 236241, 968587174
    .word 249593, 1023330322, -219586, -900301740
    .word -191319, -784407150, -196995, -807678728
    .word 227464, 932601509, 206319, 845907092
    .word -78732, -322800892, 120721, 494955627
    .word -170323, -698323633, -118635, -486403035
    .word -109410, -448580571, 202926, 831995805
    .word 115888, 475140346, 54714, 224327186
    .word -185568, -760828073, 181631, 744686388
    .word -150772, -618164609, 0, 0
.Lmul1024_ntt_p0_inverse_small:
    .word -256989, 103658, -202196, -229851
    .word -1053653893, 424997394, -829002808, -942388200
    .word 249503, -21290, -152100, -234048
    .word 1022961323, -87288917, -623609404, -959595883
    .word -259641, 117305, -261660, -106346
    .word -1064527083, 480950040, -1072804975, -436018183
    .word -255276, -94167, 177498, 123497
    .word -1046630600, -386084331, 727741105, 506337216
    .word -23649, -68499, -117880, -137588
    .word -96960807, -280845632, -483307538, -564110261
    .word 232219, -247562, -133582, 141111
    .word 952096990, -1015003230, -547685677, 578554547
    .word -121601, -230424, 107191, 18988
    .word -498563624, -944737497, 439482680, 77850726
    .word -102581, 86456, -257927, -181844
    .word -420581698, 354469261, -1057499690, -745559688
    .word -108543, -25834, -50762, 204816
    .word -445025875, -105919299, -208124001, 839744798
    .word -258514, -233230, -81252, -207867
    .word -1059906387, -956242086, -333132882, -852253886
    .word 198013, -4688, -233085, 243726
    .word 811852524, -19220782, -955647587, 999275645
    .word -191227, -58827, -390, -255228
    .word -784029951, -241190470, -1598998, -1046433800
    .word 50813, -243963, 126195, -90294
    .word 208333101, -1000247344, 517399006, -370205046
    .word 151498, 175274, -138056, 136397
    .word 621141206, 718622713, -566029059, 559227166
    .word -58740, 197363, -238076, 192647
    .word -240833770, 809187527, -976110667, 789851945
    .word 93709, 197248, -260888, -167169
    .word 384206533, 808716027, -1069639778, -685392245
    .word 89115, 180351, 85656, -60740
    .word 365371151, 739438393, 351189264, -249033762
    .word -96557, 171029, -23654, 40010
    .word -395883322, 701218230, -96981307, 164040843
    .word -132199, 77332, 95791, -76023
    .word -542015382, 317060897, 392742725, -311694002
    .word -141522, 116352, 184303, -233887
    .word -580239646, 477042744, 755641578, -958935784
    .word -97670, 224284, -26346, 196112
    .word -400446617, 919563521, -108018497, 804058432
    .word 72442, -239317, -209265, 199538
    .word 297011916, -981198762, -857985680, 818105018
    .word -243057, -174212, -1983, -234066
    .word -996532748, -714268517, -8130292, -959669683
    .word 36705, 48011, -204876, -119176
    .word 150490356, 196844912, -839990797, -488621133
.Lmul1024_ntt_p1_forward:
    .word -21021, -86017850, -168836, -690876254
    .word -127607, -522167347, -146623, -599980745
    .word 5810, 23774497, -147143, -602108583
    .word -84091, -344100044, -55298, -226279201
    .word -14957, -61203986, 83338, 341018771
    .word -62360, -255176877, -216796, -887128388
    .word -103168, -422163054, 198910, 813938945
    .word -197543, -808345187, 123151, 503933412
    .word 86162, 352574568, -231417, -946957463
    .word 236288, 966889576, 58934, 241157698
    .word 203547, 832913531, 46136, 188788332
    .word 7392, 30248035, -186222, -762019699
    .word 82003, 335555957, 149682, 612498161
    .word 241474, 988110668, 81878, 335044457
    .word 189842, 776832725, -170867, -699187099
    .word 57163, 233910773, 0, 0
.Lmul1024_ntt_p1_forward_small:
    .word -174444, 202737, 70263, -208509
    .word -713824169, 829599014, 287515922, -853218016
    .word -248526, -128909, 196582, -67148
    .word -1016967424, -527495126, 804412778, -274769354
    .word 37131, -151664, 223230, 252712
    .word 151939907, -620608497, 913456291, 1034096520
    .word 26961, 37899, 136478, 183029
    .word 110324307, 155082560, 558467444, 748953955
    .word -224109, -143288, 39825, -103730
    .word -917053155, -586333938, 162963745, -424462756
    .word 168894, -42009, 199752, -53991
    .word 691113590, -171900664, 817384406, -220930962
    .word 128668, 94326, -177854, -13390
    .word 526508955, 385981625, -727777875, -54791828
    .word -141816, 244456, 125352, 1429
    .word -580310520, 1000313000, 512939896, 5847462
    .word 136892, -61672, 23330, 212426
    .word 560161531, -252361584, 95466269, 869246365
    .word -122849, 148642, -255796, 124763
    .word -502697630, 608242485, -1046716236, 510529710
    .word -124192, 181358, -141482, -112165
    .word -508193180, 742116230, -578943793, -458978743
    .word -244943, -172054, 45855, -110428
    .word -1002305802, -704044298, 187638481, -451870946
    .word 204169, -48400, -172645, 194078
    .word 835458753, -198052611, -706462668, 794166420
    .word -13971, -172739, 171630, 89336
    .word -57169278, -706847315, 702309292, 365562564
    .word -93449, -61900, -256582, 55206
    .word -382392944, -253294559, -1049932545, 225902737
    .word 61286, 218221, 230345, -150315
    .word 250782073, 892959482, 942570843, -615088395
    .word 31855, -110132, 53235, -242534
    .word 130350536, -450659715, 217837413, -992448183
    .word 22121, 187561, -177203, -134501
    .word 90519046, 767498881, -725113986, -550377568
    .word 239167, -236269, -180221, -169224
    .word 978670432, -966811828, -737463630, -692463949
    .word 64073, -106015, -112778, 156526
    .word 262186466, -433812967, -461487137, 640503782
    .word 87630, 91112, 129393, 219480
    .word 358581619, 372829949, 529475652, 898111305
    .word -18720, 258298, 73330, -163489
    .word -76602167, 1056954410, 300066074, -668996351
    .word 248694, -221776, -37280, -257114
    .word 1017654879, -907506528, -152549615, -1052109487
    .word -253813, 146013, 134987, -132105
    .word -1038601807, 597484627, 552366278, -540573145
    .word 524801, 524801, 524801, 524801
    .word 402390529, 402390529, 402390529, 402390529
    .word 491969, 491969, 491969, 491969
    .word 2013135232, 2013135232, 2013135232, 2013135232
.Lmul1024_ntt_p1_inverse:
    .word 21021, 86017850, 127607, 522167347
    .word 168836, 690876254, 84091, 344100044
    .word 147143, 602108583, -5810, -23774497
    .word 146623, 599980745, 197543, 808345187
    .word -198910, -813938945, 103168, 422163054
    .word 216796, 887128388, 62360, 255176877
    .word -83338, -341018771, 14957, 61203986
    .word 55298, 226279201, -57163, -233910773
    .word 170867, 699187099, -189842, -776832725
    .word -81878, -335044457, -241474, -988110668
    .word -149682, -612498161, -82003, -335555957
    .word 186222, 762019699, -7392, -30248035
    .word -46136, -188788332, -203547, -832913531
    .word -58934, -241157698, -236288, -966889576
    .word 231417, 946957463, -86162, -352574568
    .word -123151, -503933412, 0, 0
.Lmul1024_ntt_p1_inverse_small:
    .word -1429, -125352, -244456, 141816
    .word -5847462, -512939896, -1000313000, 580310520
    .word 13390, 177854, -94326, -128668
    .word 54791828, 727777875, -385981625, -526508955
    .word 53991, -199752, 42009, -168894
    .word 220930962, -817384406, 171900664, -691113590
    .word 103730, -39825, 143288, 224109
    .word 424462756, -162963745, 586333938, 917053155
    .word -183029, -136478, -37899, -26961
    .word -748953955, -558467444, -155082560, -110324307
    .word -252712, -223230, 151664, -37131
    .word -1034096520, -913456291, 620608497, -151939907
    .word 67148, -196582, 128909, 248526
    .word 274769354, -804412778, 527495126, 1016967424
    .word 208509, -70263, -202737, 174444
    .word 853218016, -287515922, -829599014, 713824169
    .word 132105, -134987, -146013, 253813
    .word 540573145, -552366278, -597484627, 1038601807
    .word 257114, 37280, 221776, -248694
    .word 1052109487, 152549615, 907506528, -1017654879
    .word 163489, -73330, -258298, 18720
    .word 668996351, -300066074, -1056954410, 76602167
    .word -219480, -129393, -91112, -87630
    .word -898111305, -529475652, -372829949, -358581619
    .word -156526, 112778, 106015, -64073
    .word -640503782, 461487137, 433812967, -262186466
    .word 169224, 180221, 236269, -239167
    .word 692463949, 737463630, 966811828, -978670432
    .word 134501, 177203, -187561, -22121
    .word 550377568, 725113986, -767498881, -90519046
    .word 242534, -53235, 110132, -31855
    .word 992448183, -217837413, 450659715, -130350536
    .word 150315, -230345, -218221, -61286
    .word 615088395, -942570843, -892959482, -250782073
    .word -55206, 256582, 61900, 93449
    .word -225902737, 1049932545, 253294559, 382392944
    .word -89336, -171630, 172739, 13971
    .word -365562564, -702309292, 706847315, 57169278
    .word -194078, 172645, 48400, -204169
    .word -794166420, 706462668, 198052611, -835458753
    .word 110428, -45855, 172054, 244943
    .word 451870946, -187638481, 704044298, 1002305802
    .word 112165, 141482, -181358, 124192
    .word 458978743, 578943793, -742116230, 508193180
    .word -124763, 255796, -148642, 122849
    .word -510529710, 1046716236, -608242485, 502697630
    .word -212426, -23330, 61672, -136892
    .word -869246365, -95466269, 252361584, -560161531
.Lmul1024_ntt_crt:
    .word 524801, 524801, 524801, 524801
    .word -261888, -261888, -261888, -261888
    .word -1071644676, -1071644676, -1071644676, -1071644676
    .word 523777, 523777, 523777, 523777
    .word 0, 0, 16, 0
.section .note.GNU-stack,"",%progbits
