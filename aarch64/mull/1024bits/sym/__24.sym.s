// @id: mull_1024bits__24
// @tags: ntt, radix256, single-prime, cyclic, factor-split, packed-twiddles, prescaled-input
// @parent: mull_1024bits__16
// @note: Evaluate at the powers of the root by recursive factor splits with a zero upper input. Uniform twiddles and reciprocals share table rows. Input widening absorbs the Montgomery and inverse factors.
// @region-live-gprs: x3, x4, x5, x6, x7, x8

// The product degree is at most 254; X^256-1 leaves it unchanged.
// The largest integer coefficient is 8323200 < 8380417.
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
    ldr q28, [x5, #1536]
    ldr q29, [x5, #1552]
    ldr q30, [x5, #1568]
    ldr q31, [x5, #1584]

    // Forward high layers, x1, column 0.
slothy_zone0_begin:
    ldr s<bytes_1>, [x1, #0]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldr s<bytes_4>, [x1, #16]
    uxtl v<halfwords_5>.8h, v<bytes_4>.8b
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr s<bytes_7>, [x1, #32]
    uxtl v<halfwords_8>.8h, v<bytes_7>.8b
    uxtl v<digits_9>.4s, v<halfwords_8>.4h
    ldr s<bytes_10>, [x1, #48]
    uxtl v<halfwords_11>.8h, v<bytes_10>.8b
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr s<bytes_13>, [x1, #64]
    uxtl v<halfwords_14>.8h, v<bytes_13>.8b
    uxtl v<digits_15>.4s, v<halfwords_14>.4h
    ldr s<bytes_16>, [x1, #80]
    uxtl v<halfwords_17>.8h, v<bytes_16>.8b
    uxtl v<digits_18>.4s, v<halfwords_17>.4h
    ldr s<bytes_19>, [x1, #96]
    uxtl v<halfwords_20>.8h, v<bytes_19>.8b
    uxtl v<digits_21>.4s, v<halfwords_20>.4h
    ldr s<bytes_22>, [x1, #112]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    add v<add_25>.4s, v<digits_3>.4s, v<digits_15>.4s
    sub v<sub_26>.4s, v<digits_3>.4s, v<digits_15>.4s
    ldr q<twiddle_pairs_27>, [x4, #0]
    mul v<mul_28>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_29>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_28>.4s, v<sqrdmulh_29>.4s, v28.4s
    add v<add_30>.4s, v<digits_3>.4s, v<mul_28>.4s
    sub v<sub_31>.4s, v<digits_3>.4s, v<mul_28>.4s
    add v<add_32>.4s, v<digits_6>.4s, v<digits_18>.4s
    sub v<sub_33>.4s, v<digits_6>.4s, v<digits_18>.4s
    mul v<mul_34>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<digits_6>.4s, v<mul_34>.4s
    sub v<sub_37>.4s, v<digits_6>.4s, v<mul_34>.4s
    add v<add_38>.4s, v<digits_9>.4s, v<digits_21>.4s
    sub v<sub_39>.4s, v<digits_9>.4s, v<digits_21>.4s
    mul v<mul_40>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<digits_9>.4s, v<mul_40>.4s
    sub v<sub_43>.4s, v<digits_9>.4s, v<mul_40>.4s
    add v<add_44>.4s, v<digits_12>.4s, v<digits_24>.4s
    sub v<sub_45>.4s, v<digits_12>.4s, v<digits_24>.4s
    mul v<mul_46>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_47>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_46>.4s, v<sqrdmulh_47>.4s, v28.4s
    add v<add_48>.4s, v<digits_12>.4s, v<mul_46>.4s
    sub v<sub_49>.4s, v<digits_12>.4s, v<mul_46>.4s
    add v<add_50>.4s, v<add_25>.4s, v<add_38>.4s
    sub v<sub_51>.4s, v<add_25>.4s, v<add_38>.4s
    mul v<mul_52>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    add v<add_54>.4s, v<sub_26>.4s, v<mul_52>.4s
    sub v<sub_55>.4s, v<sub_26>.4s, v<mul_52>.4s
    ldr q<twiddle_pairs_56>, [x4, #16]
    mul v<mul_57>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_58>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_30>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_30>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<sub_31>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<sub_31>.4s, v<mul_61>.4s
    add v<add_65>.4s, v<add_32>.4s, v<add_44>.4s
    sub v<sub_66>.4s, v<add_32>.4s, v<add_44>.4s
    mul v<mul_67>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    add v<add_69>.4s, v<sub_33>.4s, v<mul_67>.4s
    sub v<sub_70>.4s, v<sub_33>.4s, v<mul_67>.4s
    mul v<mul_71>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_72>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<add_36>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<add_36>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_37>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_37>.4s, v<mul_75>.4s
    add v<add_79>.4s, v<add_50>.4s, v<add_65>.4s
    sub v<sub_80>.4s, v<add_50>.4s, v<add_65>.4s
    ldr q<twiddle_pairs_81>, [x4, #32]
    mul v<mul_82>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[0]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[1]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<sub_51>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<sub_51>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[2]
    sqrdmulh v<sqrdmulh_87>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[3]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<add_54>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<add_54>.4s, v<mul_86>.4s
    ldr q<twiddle_pairs_90>, [x4, #48]
    mul v<mul_91>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_55>.4s, v<mul_91>.4s
    sub v<sub_94>.4s, v<sub_55>.4s, v<mul_91>.4s
    mul v<mul_95>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[2]
    sqrdmulh v<sqrdmulh_96>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[3]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_59>.4s, v<mul_95>.4s
    sub v<sub_98>.4s, v<add_59>.4s, v<mul_95>.4s
    ldr q<twiddle_pairs_99>, [x4, #64]
    mul v<mul_100>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[0]
    sqrdmulh v<sqrdmulh_101>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[1]
    mls v<mul_100>.4s, v<sqrdmulh_101>.4s, v28.4s
    add v<add_102>.4s, v<sub_60>.4s, v<mul_100>.4s
    sub v<sub_103>.4s, v<sub_60>.4s, v<mul_100>.4s
    mul v<mul_104>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[2]
    sqrdmulh v<sqrdmulh_105>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[3]
    mls v<mul_104>.4s, v<sqrdmulh_105>.4s, v28.4s
    add v<add_106>.4s, v<add_63>.4s, v<mul_104>.4s
    sub v<sub_107>.4s, v<add_63>.4s, v<mul_104>.4s
    ldr q<twiddle_pairs_108>, [x4, #80]
    mul v<mul_109>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[0]
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[1]
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_64>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_64>.4s, v<mul_109>.4s
    str q<add_79>, [x3, #0]
    str q<sub_80>, [x3, #64]
    str q<add_84>, [x3, #128]
    str q<sub_85>, [x3, #192]
    str q<add_88>, [x3, #256]
    str q<sub_89>, [x3, #320]
    str q<add_93>, [x3, #384]
    str q<sub_94>, [x3, #448]
    str q<add_97>, [x3, #512]
    str q<sub_98>, [x3, #576]
    str q<add_102>, [x3, #640]
    str q<sub_103>, [x3, #704]
    str q<add_106>, [x3, #768]
    str q<sub_107>, [x3, #832]
    str q<add_111>, [x3, #896]
    str q<sub_112>, [x3, #960]
slothy_zone0_end:

    // Forward high layers, x1, column 4.
slothy_zone1_begin:
    ldr s<bytes_1>, [x1, #4]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldr s<bytes_4>, [x1, #20]
    uxtl v<halfwords_5>.8h, v<bytes_4>.8b
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr s<bytes_7>, [x1, #36]
    uxtl v<halfwords_8>.8h, v<bytes_7>.8b
    uxtl v<digits_9>.4s, v<halfwords_8>.4h
    ldr s<bytes_10>, [x1, #52]
    uxtl v<halfwords_11>.8h, v<bytes_10>.8b
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr s<bytes_13>, [x1, #68]
    uxtl v<halfwords_14>.8h, v<bytes_13>.8b
    uxtl v<digits_15>.4s, v<halfwords_14>.4h
    ldr s<bytes_16>, [x1, #84]
    uxtl v<halfwords_17>.8h, v<bytes_16>.8b
    uxtl v<digits_18>.4s, v<halfwords_17>.4h
    ldr s<bytes_19>, [x1, #100]
    uxtl v<halfwords_20>.8h, v<bytes_19>.8b
    uxtl v<digits_21>.4s, v<halfwords_20>.4h
    ldr s<bytes_22>, [x1, #116]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    add v<add_25>.4s, v<digits_3>.4s, v<digits_15>.4s
    sub v<sub_26>.4s, v<digits_3>.4s, v<digits_15>.4s
    ldr q<twiddle_pairs_27>, [x4, #0]
    mul v<mul_28>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_29>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_28>.4s, v<sqrdmulh_29>.4s, v28.4s
    add v<add_30>.4s, v<digits_3>.4s, v<mul_28>.4s
    sub v<sub_31>.4s, v<digits_3>.4s, v<mul_28>.4s
    add v<add_32>.4s, v<digits_6>.4s, v<digits_18>.4s
    sub v<sub_33>.4s, v<digits_6>.4s, v<digits_18>.4s
    mul v<mul_34>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<digits_6>.4s, v<mul_34>.4s
    sub v<sub_37>.4s, v<digits_6>.4s, v<mul_34>.4s
    add v<add_38>.4s, v<digits_9>.4s, v<digits_21>.4s
    sub v<sub_39>.4s, v<digits_9>.4s, v<digits_21>.4s
    mul v<mul_40>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<digits_9>.4s, v<mul_40>.4s
    sub v<sub_43>.4s, v<digits_9>.4s, v<mul_40>.4s
    add v<add_44>.4s, v<digits_12>.4s, v<digits_24>.4s
    sub v<sub_45>.4s, v<digits_12>.4s, v<digits_24>.4s
    mul v<mul_46>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_47>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_46>.4s, v<sqrdmulh_47>.4s, v28.4s
    add v<add_48>.4s, v<digits_12>.4s, v<mul_46>.4s
    sub v<sub_49>.4s, v<digits_12>.4s, v<mul_46>.4s
    add v<add_50>.4s, v<add_25>.4s, v<add_38>.4s
    sub v<sub_51>.4s, v<add_25>.4s, v<add_38>.4s
    mul v<mul_52>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    add v<add_54>.4s, v<sub_26>.4s, v<mul_52>.4s
    sub v<sub_55>.4s, v<sub_26>.4s, v<mul_52>.4s
    ldr q<twiddle_pairs_56>, [x4, #16]
    mul v<mul_57>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_58>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_30>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_30>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<sub_31>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<sub_31>.4s, v<mul_61>.4s
    add v<add_65>.4s, v<add_32>.4s, v<add_44>.4s
    sub v<sub_66>.4s, v<add_32>.4s, v<add_44>.4s
    mul v<mul_67>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    add v<add_69>.4s, v<sub_33>.4s, v<mul_67>.4s
    sub v<sub_70>.4s, v<sub_33>.4s, v<mul_67>.4s
    mul v<mul_71>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_72>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<add_36>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<add_36>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_37>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_37>.4s, v<mul_75>.4s
    add v<add_79>.4s, v<add_50>.4s, v<add_65>.4s
    sub v<sub_80>.4s, v<add_50>.4s, v<add_65>.4s
    ldr q<twiddle_pairs_81>, [x4, #32]
    mul v<mul_82>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[0]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[1]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<sub_51>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<sub_51>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[2]
    sqrdmulh v<sqrdmulh_87>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[3]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<add_54>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<add_54>.4s, v<mul_86>.4s
    ldr q<twiddle_pairs_90>, [x4, #48]
    mul v<mul_91>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_55>.4s, v<mul_91>.4s
    sub v<sub_94>.4s, v<sub_55>.4s, v<mul_91>.4s
    mul v<mul_95>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[2]
    sqrdmulh v<sqrdmulh_96>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[3]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_59>.4s, v<mul_95>.4s
    sub v<sub_98>.4s, v<add_59>.4s, v<mul_95>.4s
    ldr q<twiddle_pairs_99>, [x4, #64]
    mul v<mul_100>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[0]
    sqrdmulh v<sqrdmulh_101>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[1]
    mls v<mul_100>.4s, v<sqrdmulh_101>.4s, v28.4s
    add v<add_102>.4s, v<sub_60>.4s, v<mul_100>.4s
    sub v<sub_103>.4s, v<sub_60>.4s, v<mul_100>.4s
    mul v<mul_104>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[2]
    sqrdmulh v<sqrdmulh_105>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[3]
    mls v<mul_104>.4s, v<sqrdmulh_105>.4s, v28.4s
    add v<add_106>.4s, v<add_63>.4s, v<mul_104>.4s
    sub v<sub_107>.4s, v<add_63>.4s, v<mul_104>.4s
    ldr q<twiddle_pairs_108>, [x4, #80]
    mul v<mul_109>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[0]
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[1]
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_64>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_64>.4s, v<mul_109>.4s
    str q<add_79>, [x3, #16]
    str q<sub_80>, [x3, #80]
    str q<add_84>, [x3, #144]
    str q<sub_85>, [x3, #208]
    str q<add_88>, [x3, #272]
    str q<sub_89>, [x3, #336]
    str q<add_93>, [x3, #400]
    str q<sub_94>, [x3, #464]
    str q<add_97>, [x3, #528]
    str q<sub_98>, [x3, #592]
    str q<add_102>, [x3, #656]
    str q<sub_103>, [x3, #720]
    str q<add_106>, [x3, #784]
    str q<sub_107>, [x3, #848]
    str q<add_111>, [x3, #912]
    str q<sub_112>, [x3, #976]
slothy_zone1_end:

    // Forward high layers, x1, column 8.
slothy_zone2_begin:
    ldr s<bytes_1>, [x1, #8]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldr s<bytes_4>, [x1, #24]
    uxtl v<halfwords_5>.8h, v<bytes_4>.8b
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr s<bytes_7>, [x1, #40]
    uxtl v<halfwords_8>.8h, v<bytes_7>.8b
    uxtl v<digits_9>.4s, v<halfwords_8>.4h
    ldr s<bytes_10>, [x1, #56]
    uxtl v<halfwords_11>.8h, v<bytes_10>.8b
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr s<bytes_13>, [x1, #72]
    uxtl v<halfwords_14>.8h, v<bytes_13>.8b
    uxtl v<digits_15>.4s, v<halfwords_14>.4h
    ldr s<bytes_16>, [x1, #88]
    uxtl v<halfwords_17>.8h, v<bytes_16>.8b
    uxtl v<digits_18>.4s, v<halfwords_17>.4h
    ldr s<bytes_19>, [x1, #104]
    uxtl v<halfwords_20>.8h, v<bytes_19>.8b
    uxtl v<digits_21>.4s, v<halfwords_20>.4h
    ldr s<bytes_22>, [x1, #120]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    add v<add_25>.4s, v<digits_3>.4s, v<digits_15>.4s
    sub v<sub_26>.4s, v<digits_3>.4s, v<digits_15>.4s
    ldr q<twiddle_pairs_27>, [x4, #0]
    mul v<mul_28>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_29>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_28>.4s, v<sqrdmulh_29>.4s, v28.4s
    add v<add_30>.4s, v<digits_3>.4s, v<mul_28>.4s
    sub v<sub_31>.4s, v<digits_3>.4s, v<mul_28>.4s
    add v<add_32>.4s, v<digits_6>.4s, v<digits_18>.4s
    sub v<sub_33>.4s, v<digits_6>.4s, v<digits_18>.4s
    mul v<mul_34>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<digits_6>.4s, v<mul_34>.4s
    sub v<sub_37>.4s, v<digits_6>.4s, v<mul_34>.4s
    add v<add_38>.4s, v<digits_9>.4s, v<digits_21>.4s
    sub v<sub_39>.4s, v<digits_9>.4s, v<digits_21>.4s
    mul v<mul_40>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<digits_9>.4s, v<mul_40>.4s
    sub v<sub_43>.4s, v<digits_9>.4s, v<mul_40>.4s
    add v<add_44>.4s, v<digits_12>.4s, v<digits_24>.4s
    sub v<sub_45>.4s, v<digits_12>.4s, v<digits_24>.4s
    mul v<mul_46>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_47>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_46>.4s, v<sqrdmulh_47>.4s, v28.4s
    add v<add_48>.4s, v<digits_12>.4s, v<mul_46>.4s
    sub v<sub_49>.4s, v<digits_12>.4s, v<mul_46>.4s
    add v<add_50>.4s, v<add_25>.4s, v<add_38>.4s
    sub v<sub_51>.4s, v<add_25>.4s, v<add_38>.4s
    mul v<mul_52>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    add v<add_54>.4s, v<sub_26>.4s, v<mul_52>.4s
    sub v<sub_55>.4s, v<sub_26>.4s, v<mul_52>.4s
    ldr q<twiddle_pairs_56>, [x4, #16]
    mul v<mul_57>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_58>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_30>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_30>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<sub_31>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<sub_31>.4s, v<mul_61>.4s
    add v<add_65>.4s, v<add_32>.4s, v<add_44>.4s
    sub v<sub_66>.4s, v<add_32>.4s, v<add_44>.4s
    mul v<mul_67>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    add v<add_69>.4s, v<sub_33>.4s, v<mul_67>.4s
    sub v<sub_70>.4s, v<sub_33>.4s, v<mul_67>.4s
    mul v<mul_71>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_72>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<add_36>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<add_36>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_37>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_37>.4s, v<mul_75>.4s
    add v<add_79>.4s, v<add_50>.4s, v<add_65>.4s
    sub v<sub_80>.4s, v<add_50>.4s, v<add_65>.4s
    ldr q<twiddle_pairs_81>, [x4, #32]
    mul v<mul_82>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[0]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[1]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<sub_51>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<sub_51>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[2]
    sqrdmulh v<sqrdmulh_87>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[3]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<add_54>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<add_54>.4s, v<mul_86>.4s
    ldr q<twiddle_pairs_90>, [x4, #48]
    mul v<mul_91>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_55>.4s, v<mul_91>.4s
    sub v<sub_94>.4s, v<sub_55>.4s, v<mul_91>.4s
    mul v<mul_95>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[2]
    sqrdmulh v<sqrdmulh_96>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[3]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_59>.4s, v<mul_95>.4s
    sub v<sub_98>.4s, v<add_59>.4s, v<mul_95>.4s
    ldr q<twiddle_pairs_99>, [x4, #64]
    mul v<mul_100>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[0]
    sqrdmulh v<sqrdmulh_101>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[1]
    mls v<mul_100>.4s, v<sqrdmulh_101>.4s, v28.4s
    add v<add_102>.4s, v<sub_60>.4s, v<mul_100>.4s
    sub v<sub_103>.4s, v<sub_60>.4s, v<mul_100>.4s
    mul v<mul_104>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[2]
    sqrdmulh v<sqrdmulh_105>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[3]
    mls v<mul_104>.4s, v<sqrdmulh_105>.4s, v28.4s
    add v<add_106>.4s, v<add_63>.4s, v<mul_104>.4s
    sub v<sub_107>.4s, v<add_63>.4s, v<mul_104>.4s
    ldr q<twiddle_pairs_108>, [x4, #80]
    mul v<mul_109>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[0]
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[1]
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_64>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_64>.4s, v<mul_109>.4s
    str q<add_79>, [x3, #32]
    str q<sub_80>, [x3, #96]
    str q<add_84>, [x3, #160]
    str q<sub_85>, [x3, #224]
    str q<add_88>, [x3, #288]
    str q<sub_89>, [x3, #352]
    str q<add_93>, [x3, #416]
    str q<sub_94>, [x3, #480]
    str q<add_97>, [x3, #544]
    str q<sub_98>, [x3, #608]
    str q<add_102>, [x3, #672]
    str q<sub_103>, [x3, #736]
    str q<add_106>, [x3, #800]
    str q<sub_107>, [x3, #864]
    str q<add_111>, [x3, #928]
    str q<sub_112>, [x3, #992]
slothy_zone2_end:

    // Forward high layers, x1, column 12.
slothy_zone3_begin:
    ldr s<bytes_1>, [x1, #12]
    uxtl v<halfwords_2>.8h, v<bytes_1>.8b
    uxtl v<digits_3>.4s, v<halfwords_2>.4h
    ldr s<bytes_4>, [x1, #28]
    uxtl v<halfwords_5>.8h, v<bytes_4>.8b
    uxtl v<digits_6>.4s, v<halfwords_5>.4h
    ldr s<bytes_7>, [x1, #44]
    uxtl v<halfwords_8>.8h, v<bytes_7>.8b
    uxtl v<digits_9>.4s, v<halfwords_8>.4h
    ldr s<bytes_10>, [x1, #60]
    uxtl v<halfwords_11>.8h, v<bytes_10>.8b
    uxtl v<digits_12>.4s, v<halfwords_11>.4h
    ldr s<bytes_13>, [x1, #76]
    uxtl v<halfwords_14>.8h, v<bytes_13>.8b
    uxtl v<digits_15>.4s, v<halfwords_14>.4h
    ldr s<bytes_16>, [x1, #92]
    uxtl v<halfwords_17>.8h, v<bytes_16>.8b
    uxtl v<digits_18>.4s, v<halfwords_17>.4h
    ldr s<bytes_19>, [x1, #108]
    uxtl v<halfwords_20>.8h, v<bytes_19>.8b
    uxtl v<digits_21>.4s, v<halfwords_20>.4h
    ldr s<bytes_22>, [x1, #124]
    uxtl v<halfwords_23>.8h, v<bytes_22>.8b
    uxtl v<digits_24>.4s, v<halfwords_23>.4h
    add v<add_25>.4s, v<digits_3>.4s, v<digits_15>.4s
    sub v<sub_26>.4s, v<digits_3>.4s, v<digits_15>.4s
    ldr q<twiddle_pairs_27>, [x4, #0]
    mul v<mul_28>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_29>.4s, v<digits_15>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_28>.4s, v<sqrdmulh_29>.4s, v28.4s
    add v<add_30>.4s, v<digits_3>.4s, v<mul_28>.4s
    sub v<sub_31>.4s, v<digits_3>.4s, v<mul_28>.4s
    add v<add_32>.4s, v<digits_6>.4s, v<digits_18>.4s
    sub v<sub_33>.4s, v<digits_6>.4s, v<digits_18>.4s
    mul v<mul_34>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_35>.4s, v<digits_18>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<digits_6>.4s, v<mul_34>.4s
    sub v<sub_37>.4s, v<digits_6>.4s, v<mul_34>.4s
    add v<add_38>.4s, v<digits_9>.4s, v<digits_21>.4s
    sub v<sub_39>.4s, v<digits_9>.4s, v<digits_21>.4s
    mul v<mul_40>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<digits_21>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<digits_9>.4s, v<mul_40>.4s
    sub v<sub_43>.4s, v<digits_9>.4s, v<mul_40>.4s
    add v<add_44>.4s, v<digits_12>.4s, v<digits_24>.4s
    sub v<sub_45>.4s, v<digits_12>.4s, v<digits_24>.4s
    mul v<mul_46>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[0]
    sqrdmulh v<sqrdmulh_47>.4s, v<digits_24>.4s, v<twiddle_pairs_27>.s[1]
    mls v<mul_46>.4s, v<sqrdmulh_47>.4s, v28.4s
    add v<add_48>.4s, v<digits_12>.4s, v<mul_46>.4s
    sub v<sub_49>.4s, v<digits_12>.4s, v<mul_46>.4s
    add v<add_50>.4s, v<add_25>.4s, v<add_38>.4s
    sub v<sub_51>.4s, v<add_25>.4s, v<add_38>.4s
    mul v<mul_52>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_53>.4s, v<sub_39>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_52>.4s, v<sqrdmulh_53>.4s, v28.4s
    add v<add_54>.4s, v<sub_26>.4s, v<mul_52>.4s
    sub v<sub_55>.4s, v<sub_26>.4s, v<mul_52>.4s
    ldr q<twiddle_pairs_56>, [x4, #16]
    mul v<mul_57>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_58>.4s, v<add_42>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_57>.4s, v<sqrdmulh_58>.4s, v28.4s
    add v<add_59>.4s, v<add_30>.4s, v<mul_57>.4s
    sub v<sub_60>.4s, v<add_30>.4s, v<mul_57>.4s
    mul v<mul_61>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_43>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<sub_31>.4s, v<mul_61>.4s
    sub v<sub_64>.4s, v<sub_31>.4s, v<mul_61>.4s
    add v<add_65>.4s, v<add_32>.4s, v<add_44>.4s
    sub v<sub_66>.4s, v<add_32>.4s, v<add_44>.4s
    mul v<mul_67>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[2]
    sqrdmulh v<sqrdmulh_68>.4s, v<sub_45>.4s, v<twiddle_pairs_27>.s[3]
    mls v<mul_67>.4s, v<sqrdmulh_68>.4s, v28.4s
    add v<add_69>.4s, v<sub_33>.4s, v<mul_67>.4s
    sub v<sub_70>.4s, v<sub_33>.4s, v<mul_67>.4s
    mul v<mul_71>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[0]
    sqrdmulh v<sqrdmulh_72>.4s, v<add_48>.4s, v<twiddle_pairs_56>.s[1]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<add_36>.4s, v<mul_71>.4s
    sub v<sub_74>.4s, v<add_36>.4s, v<mul_71>.4s
    mul v<mul_75>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[2]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_49>.4s, v<twiddle_pairs_56>.s[3]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<sub_37>.4s, v<mul_75>.4s
    sub v<sub_78>.4s, v<sub_37>.4s, v<mul_75>.4s
    add v<add_79>.4s, v<add_50>.4s, v<add_65>.4s
    sub v<sub_80>.4s, v<add_50>.4s, v<add_65>.4s
    ldr q<twiddle_pairs_81>, [x4, #32]
    mul v<mul_82>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[0]
    sqrdmulh v<sqrdmulh_83>.4s, v<sub_66>.4s, v<twiddle_pairs_81>.s[1]
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<sub_51>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<sub_51>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[2]
    sqrdmulh v<sqrdmulh_87>.4s, v<add_69>.4s, v<twiddle_pairs_81>.s[3]
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<add_54>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<add_54>.4s, v<mul_86>.4s
    ldr q<twiddle_pairs_90>, [x4, #48]
    mul v<mul_91>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_70>.4s, v<twiddle_pairs_90>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_55>.4s, v<mul_91>.4s
    sub v<sub_94>.4s, v<sub_55>.4s, v<mul_91>.4s
    mul v<mul_95>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[2]
    sqrdmulh v<sqrdmulh_96>.4s, v<add_73>.4s, v<twiddle_pairs_90>.s[3]
    mls v<mul_95>.4s, v<sqrdmulh_96>.4s, v28.4s
    add v<add_97>.4s, v<add_59>.4s, v<mul_95>.4s
    sub v<sub_98>.4s, v<add_59>.4s, v<mul_95>.4s
    ldr q<twiddle_pairs_99>, [x4, #64]
    mul v<mul_100>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[0]
    sqrdmulh v<sqrdmulh_101>.4s, v<sub_74>.4s, v<twiddle_pairs_99>.s[1]
    mls v<mul_100>.4s, v<sqrdmulh_101>.4s, v28.4s
    add v<add_102>.4s, v<sub_60>.4s, v<mul_100>.4s
    sub v<sub_103>.4s, v<sub_60>.4s, v<mul_100>.4s
    mul v<mul_104>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[2]
    sqrdmulh v<sqrdmulh_105>.4s, v<add_77>.4s, v<twiddle_pairs_99>.s[3]
    mls v<mul_104>.4s, v<sqrdmulh_105>.4s, v28.4s
    add v<add_106>.4s, v<add_63>.4s, v<mul_104>.4s
    sub v<sub_107>.4s, v<add_63>.4s, v<mul_104>.4s
    ldr q<twiddle_pairs_108>, [x4, #80]
    mul v<mul_109>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[0]
    sqrdmulh v<sqrdmulh_110>.4s, v<sub_78>.4s, v<twiddle_pairs_108>.s[1]
    mls v<mul_109>.4s, v<sqrdmulh_110>.4s, v28.4s
    add v<add_111>.4s, v<sub_64>.4s, v<mul_109>.4s
    sub v<sub_112>.4s, v<sub_64>.4s, v<mul_109>.4s
    str q<add_79>, [x3, #48]
    str q<sub_80>, [x3, #112]
    str q<add_84>, [x3, #176]
    str q<sub_85>, [x3, #240]
    str q<add_88>, [x3, #304]
    str q<sub_89>, [x3, #368]
    str q<add_93>, [x3, #432]
    str q<sub_94>, [x3, #496]
    str q<add_97>, [x3, #560]
    str q<sub_98>, [x3, #624]
    str q<add_102>, [x3, #688]
    str q<sub_103>, [x3, #752]
    str q<add_106>, [x3, #816]
    str q<sub_107>, [x3, #880]
    str q<add_111>, [x3, #944]
    str q<sub_112>, [x3, #1008]
slothy_zone3_end:

    // Forward high layers, x2, column 0.
slothy_zone4_begin:
    dup v<input_scale_1>.8h, v30.h[0]
    ldr s<bytes_2>, [x2, #0]
    uxtl v<halfwords_3>.8h, v<bytes_2>.8b
    umull v<digits_4>.4s, v<halfwords_3>.4h, v<input_scale_1>.4h
    ldr s<bytes_5>, [x2, #16]
    uxtl v<halfwords_6>.8h, v<bytes_5>.8b
    umull v<digits_7>.4s, v<halfwords_6>.4h, v<input_scale_1>.4h
    ldr s<bytes_8>, [x2, #32]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    umull v<digits_10>.4s, v<halfwords_9>.4h, v<input_scale_1>.4h
    ldr s<bytes_11>, [x2, #48]
    uxtl v<halfwords_12>.8h, v<bytes_11>.8b
    umull v<digits_13>.4s, v<halfwords_12>.4h, v<input_scale_1>.4h
    ldr s<bytes_14>, [x2, #64]
    uxtl v<halfwords_15>.8h, v<bytes_14>.8b
    umull v<digits_16>.4s, v<halfwords_15>.4h, v<input_scale_1>.4h
    ldr s<bytes_17>, [x2, #80]
    uxtl v<halfwords_18>.8h, v<bytes_17>.8b
    umull v<digits_19>.4s, v<halfwords_18>.4h, v<input_scale_1>.4h
    ldr s<bytes_20>, [x2, #96]
    uxtl v<halfwords_21>.8h, v<bytes_20>.8b
    umull v<digits_22>.4s, v<halfwords_21>.4h, v<input_scale_1>.4h
    ldr s<bytes_23>, [x2, #112]
    uxtl v<halfwords_24>.8h, v<bytes_23>.8b
    umull v<digits_25>.4s, v<halfwords_24>.4h, v<input_scale_1>.4h
    add v<add_26>.4s, v<digits_4>.4s, v<digits_16>.4s
    sub v<sub_27>.4s, v<digits_4>.4s, v<digits_16>.4s
    ldr q<twiddle_pairs_28>, [x4, #0]
    mul v<mul_29>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<digits_4>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<digits_4>.4s, v<mul_29>.4s
    add v<add_33>.4s, v<digits_7>.4s, v<digits_19>.4s
    sub v<sub_34>.4s, v<digits_7>.4s, v<digits_19>.4s
    mul v<mul_35>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_7>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_7>.4s, v<mul_35>.4s
    add v<add_39>.4s, v<digits_10>.4s, v<digits_22>.4s
    sub v<sub_40>.4s, v<digits_10>.4s, v<digits_22>.4s
    mul v<mul_41>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<digits_10>.4s, v<mul_41>.4s
    sub v<sub_44>.4s, v<digits_10>.4s, v<mul_41>.4s
    add v<add_45>.4s, v<digits_13>.4s, v<digits_25>.4s
    sub v<sub_46>.4s, v<digits_13>.4s, v<digits_25>.4s
    mul v<mul_47>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_13>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_13>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<add_26>.4s, v<add_39>.4s
    sub v<sub_52>.4s, v<add_26>.4s, v<add_39>.4s
    mul v<mul_53>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<sub_27>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<sub_27>.4s, v<mul_53>.4s
    ldr q<twiddle_pairs_57>, [x4, #16]
    mul v<mul_58>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<add_31>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<add_31>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<sub_32>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<sub_32>.4s, v<mul_62>.4s
    add v<add_66>.4s, v<add_33>.4s, v<add_45>.4s
    sub v<sub_67>.4s, v<add_33>.4s, v<add_45>.4s
    mul v<mul_68>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_69>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_68>.4s, v<sqrdmulh_69>.4s, v28.4s
    add v<add_70>.4s, v<sub_34>.4s, v<mul_68>.4s
    sub v<sub_71>.4s, v<sub_34>.4s, v<mul_68>.4s
    mul v<mul_72>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_73>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_72>.4s, v<sqrdmulh_73>.4s, v28.4s
    add v<add_74>.4s, v<add_37>.4s, v<mul_72>.4s
    sub v<sub_75>.4s, v<add_37>.4s, v<mul_72>.4s
    mul v<mul_76>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_77>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_76>.4s, v<sqrdmulh_77>.4s, v28.4s
    add v<add_78>.4s, v<sub_38>.4s, v<mul_76>.4s
    sub v<sub_79>.4s, v<sub_38>.4s, v<mul_76>.4s
    add v<add_80>.4s, v<add_51>.4s, v<add_66>.4s
    sub v<sub_81>.4s, v<add_51>.4s, v<add_66>.4s
    ldr q<twiddle_pairs_82>, [x4, #32]
    mul v<mul_83>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[0]
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[1]
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_52>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_52>.4s, v<mul_83>.4s
    mul v<mul_87>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[2]
    sqrdmulh v<sqrdmulh_88>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[3]
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    add v<add_89>.4s, v<add_55>.4s, v<mul_87>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<mul_87>.4s
    ldr q<twiddle_pairs_91>, [x4, #48]
    mul v<mul_92>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[0]
    sqrdmulh v<sqrdmulh_93>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[1]
    mls v<mul_92>.4s, v<sqrdmulh_93>.4s, v28.4s
    add v<add_94>.4s, v<sub_56>.4s, v<mul_92>.4s
    sub v<sub_95>.4s, v<sub_56>.4s, v<mul_92>.4s
    mul v<mul_96>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[2]
    sqrdmulh v<sqrdmulh_97>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[3]
    mls v<mul_96>.4s, v<sqrdmulh_97>.4s, v28.4s
    add v<add_98>.4s, v<add_60>.4s, v<mul_96>.4s
    sub v<sub_99>.4s, v<add_60>.4s, v<mul_96>.4s
    ldr q<twiddle_pairs_100>, [x4, #64]
    mul v<mul_101>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[0]
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[1]
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<sub_61>.4s, v<mul_101>.4s
    sub v<sub_104>.4s, v<sub_61>.4s, v<mul_101>.4s
    mul v<mul_105>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[2]
    sqrdmulh v<sqrdmulh_106>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[3]
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_64>.4s, v<mul_105>.4s
    sub v<sub_108>.4s, v<add_64>.4s, v<mul_105>.4s
    ldr q<twiddle_pairs_109>, [x4, #80]
    mul v<mul_110>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[0]
    sqrdmulh v<sqrdmulh_111>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[1]
    mls v<mul_110>.4s, v<sqrdmulh_111>.4s, v28.4s
    add v<add_112>.4s, v<sub_65>.4s, v<mul_110>.4s
    sub v<sub_113>.4s, v<sub_65>.4s, v<mul_110>.4s
    str q<add_80>, [x8, #0]
    str q<sub_81>, [x8, #64]
    str q<add_85>, [x8, #128]
    str q<sub_86>, [x8, #192]
    str q<add_89>, [x8, #256]
    str q<sub_90>, [x8, #320]
    str q<add_94>, [x8, #384]
    str q<sub_95>, [x8, #448]
    str q<add_98>, [x8, #512]
    str q<sub_99>, [x8, #576]
    str q<add_103>, [x8, #640]
    str q<sub_104>, [x8, #704]
    str q<add_107>, [x8, #768]
    str q<sub_108>, [x8, #832]
    str q<add_112>, [x8, #896]
    str q<sub_113>, [x8, #960]
slothy_zone4_end:

    // Forward high layers, x2, column 4.
slothy_zone5_begin:
    dup v<input_scale_1>.8h, v30.h[0]
    ldr s<bytes_2>, [x2, #4]
    uxtl v<halfwords_3>.8h, v<bytes_2>.8b
    umull v<digits_4>.4s, v<halfwords_3>.4h, v<input_scale_1>.4h
    ldr s<bytes_5>, [x2, #20]
    uxtl v<halfwords_6>.8h, v<bytes_5>.8b
    umull v<digits_7>.4s, v<halfwords_6>.4h, v<input_scale_1>.4h
    ldr s<bytes_8>, [x2, #36]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    umull v<digits_10>.4s, v<halfwords_9>.4h, v<input_scale_1>.4h
    ldr s<bytes_11>, [x2, #52]
    uxtl v<halfwords_12>.8h, v<bytes_11>.8b
    umull v<digits_13>.4s, v<halfwords_12>.4h, v<input_scale_1>.4h
    ldr s<bytes_14>, [x2, #68]
    uxtl v<halfwords_15>.8h, v<bytes_14>.8b
    umull v<digits_16>.4s, v<halfwords_15>.4h, v<input_scale_1>.4h
    ldr s<bytes_17>, [x2, #84]
    uxtl v<halfwords_18>.8h, v<bytes_17>.8b
    umull v<digits_19>.4s, v<halfwords_18>.4h, v<input_scale_1>.4h
    ldr s<bytes_20>, [x2, #100]
    uxtl v<halfwords_21>.8h, v<bytes_20>.8b
    umull v<digits_22>.4s, v<halfwords_21>.4h, v<input_scale_1>.4h
    ldr s<bytes_23>, [x2, #116]
    uxtl v<halfwords_24>.8h, v<bytes_23>.8b
    umull v<digits_25>.4s, v<halfwords_24>.4h, v<input_scale_1>.4h
    add v<add_26>.4s, v<digits_4>.4s, v<digits_16>.4s
    sub v<sub_27>.4s, v<digits_4>.4s, v<digits_16>.4s
    ldr q<twiddle_pairs_28>, [x4, #0]
    mul v<mul_29>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<digits_4>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<digits_4>.4s, v<mul_29>.4s
    add v<add_33>.4s, v<digits_7>.4s, v<digits_19>.4s
    sub v<sub_34>.4s, v<digits_7>.4s, v<digits_19>.4s
    mul v<mul_35>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_7>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_7>.4s, v<mul_35>.4s
    add v<add_39>.4s, v<digits_10>.4s, v<digits_22>.4s
    sub v<sub_40>.4s, v<digits_10>.4s, v<digits_22>.4s
    mul v<mul_41>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<digits_10>.4s, v<mul_41>.4s
    sub v<sub_44>.4s, v<digits_10>.4s, v<mul_41>.4s
    add v<add_45>.4s, v<digits_13>.4s, v<digits_25>.4s
    sub v<sub_46>.4s, v<digits_13>.4s, v<digits_25>.4s
    mul v<mul_47>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_13>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_13>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<add_26>.4s, v<add_39>.4s
    sub v<sub_52>.4s, v<add_26>.4s, v<add_39>.4s
    mul v<mul_53>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<sub_27>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<sub_27>.4s, v<mul_53>.4s
    ldr q<twiddle_pairs_57>, [x4, #16]
    mul v<mul_58>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<add_31>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<add_31>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<sub_32>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<sub_32>.4s, v<mul_62>.4s
    add v<add_66>.4s, v<add_33>.4s, v<add_45>.4s
    sub v<sub_67>.4s, v<add_33>.4s, v<add_45>.4s
    mul v<mul_68>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_69>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_68>.4s, v<sqrdmulh_69>.4s, v28.4s
    add v<add_70>.4s, v<sub_34>.4s, v<mul_68>.4s
    sub v<sub_71>.4s, v<sub_34>.4s, v<mul_68>.4s
    mul v<mul_72>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_73>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_72>.4s, v<sqrdmulh_73>.4s, v28.4s
    add v<add_74>.4s, v<add_37>.4s, v<mul_72>.4s
    sub v<sub_75>.4s, v<add_37>.4s, v<mul_72>.4s
    mul v<mul_76>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_77>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_76>.4s, v<sqrdmulh_77>.4s, v28.4s
    add v<add_78>.4s, v<sub_38>.4s, v<mul_76>.4s
    sub v<sub_79>.4s, v<sub_38>.4s, v<mul_76>.4s
    add v<add_80>.4s, v<add_51>.4s, v<add_66>.4s
    sub v<sub_81>.4s, v<add_51>.4s, v<add_66>.4s
    ldr q<twiddle_pairs_82>, [x4, #32]
    mul v<mul_83>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[0]
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[1]
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_52>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_52>.4s, v<mul_83>.4s
    mul v<mul_87>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[2]
    sqrdmulh v<sqrdmulh_88>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[3]
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    add v<add_89>.4s, v<add_55>.4s, v<mul_87>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<mul_87>.4s
    ldr q<twiddle_pairs_91>, [x4, #48]
    mul v<mul_92>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[0]
    sqrdmulh v<sqrdmulh_93>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[1]
    mls v<mul_92>.4s, v<sqrdmulh_93>.4s, v28.4s
    add v<add_94>.4s, v<sub_56>.4s, v<mul_92>.4s
    sub v<sub_95>.4s, v<sub_56>.4s, v<mul_92>.4s
    mul v<mul_96>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[2]
    sqrdmulh v<sqrdmulh_97>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[3]
    mls v<mul_96>.4s, v<sqrdmulh_97>.4s, v28.4s
    add v<add_98>.4s, v<add_60>.4s, v<mul_96>.4s
    sub v<sub_99>.4s, v<add_60>.4s, v<mul_96>.4s
    ldr q<twiddle_pairs_100>, [x4, #64]
    mul v<mul_101>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[0]
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[1]
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<sub_61>.4s, v<mul_101>.4s
    sub v<sub_104>.4s, v<sub_61>.4s, v<mul_101>.4s
    mul v<mul_105>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[2]
    sqrdmulh v<sqrdmulh_106>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[3]
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_64>.4s, v<mul_105>.4s
    sub v<sub_108>.4s, v<add_64>.4s, v<mul_105>.4s
    ldr q<twiddle_pairs_109>, [x4, #80]
    mul v<mul_110>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[0]
    sqrdmulh v<sqrdmulh_111>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[1]
    mls v<mul_110>.4s, v<sqrdmulh_111>.4s, v28.4s
    add v<add_112>.4s, v<sub_65>.4s, v<mul_110>.4s
    sub v<sub_113>.4s, v<sub_65>.4s, v<mul_110>.4s
    str q<add_80>, [x8, #16]
    str q<sub_81>, [x8, #80]
    str q<add_85>, [x8, #144]
    str q<sub_86>, [x8, #208]
    str q<add_89>, [x8, #272]
    str q<sub_90>, [x8, #336]
    str q<add_94>, [x8, #400]
    str q<sub_95>, [x8, #464]
    str q<add_98>, [x8, #528]
    str q<sub_99>, [x8, #592]
    str q<add_103>, [x8, #656]
    str q<sub_104>, [x8, #720]
    str q<add_107>, [x8, #784]
    str q<sub_108>, [x8, #848]
    str q<add_112>, [x8, #912]
    str q<sub_113>, [x8, #976]
slothy_zone5_end:

    // Forward high layers, x2, column 8.
slothy_zone6_begin:
    dup v<input_scale_1>.8h, v30.h[0]
    ldr s<bytes_2>, [x2, #8]
    uxtl v<halfwords_3>.8h, v<bytes_2>.8b
    umull v<digits_4>.4s, v<halfwords_3>.4h, v<input_scale_1>.4h
    ldr s<bytes_5>, [x2, #24]
    uxtl v<halfwords_6>.8h, v<bytes_5>.8b
    umull v<digits_7>.4s, v<halfwords_6>.4h, v<input_scale_1>.4h
    ldr s<bytes_8>, [x2, #40]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    umull v<digits_10>.4s, v<halfwords_9>.4h, v<input_scale_1>.4h
    ldr s<bytes_11>, [x2, #56]
    uxtl v<halfwords_12>.8h, v<bytes_11>.8b
    umull v<digits_13>.4s, v<halfwords_12>.4h, v<input_scale_1>.4h
    ldr s<bytes_14>, [x2, #72]
    uxtl v<halfwords_15>.8h, v<bytes_14>.8b
    umull v<digits_16>.4s, v<halfwords_15>.4h, v<input_scale_1>.4h
    ldr s<bytes_17>, [x2, #88]
    uxtl v<halfwords_18>.8h, v<bytes_17>.8b
    umull v<digits_19>.4s, v<halfwords_18>.4h, v<input_scale_1>.4h
    ldr s<bytes_20>, [x2, #104]
    uxtl v<halfwords_21>.8h, v<bytes_20>.8b
    umull v<digits_22>.4s, v<halfwords_21>.4h, v<input_scale_1>.4h
    ldr s<bytes_23>, [x2, #120]
    uxtl v<halfwords_24>.8h, v<bytes_23>.8b
    umull v<digits_25>.4s, v<halfwords_24>.4h, v<input_scale_1>.4h
    add v<add_26>.4s, v<digits_4>.4s, v<digits_16>.4s
    sub v<sub_27>.4s, v<digits_4>.4s, v<digits_16>.4s
    ldr q<twiddle_pairs_28>, [x4, #0]
    mul v<mul_29>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<digits_4>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<digits_4>.4s, v<mul_29>.4s
    add v<add_33>.4s, v<digits_7>.4s, v<digits_19>.4s
    sub v<sub_34>.4s, v<digits_7>.4s, v<digits_19>.4s
    mul v<mul_35>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_7>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_7>.4s, v<mul_35>.4s
    add v<add_39>.4s, v<digits_10>.4s, v<digits_22>.4s
    sub v<sub_40>.4s, v<digits_10>.4s, v<digits_22>.4s
    mul v<mul_41>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<digits_10>.4s, v<mul_41>.4s
    sub v<sub_44>.4s, v<digits_10>.4s, v<mul_41>.4s
    add v<add_45>.4s, v<digits_13>.4s, v<digits_25>.4s
    sub v<sub_46>.4s, v<digits_13>.4s, v<digits_25>.4s
    mul v<mul_47>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_13>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_13>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<add_26>.4s, v<add_39>.4s
    sub v<sub_52>.4s, v<add_26>.4s, v<add_39>.4s
    mul v<mul_53>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<sub_27>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<sub_27>.4s, v<mul_53>.4s
    ldr q<twiddle_pairs_57>, [x4, #16]
    mul v<mul_58>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<add_31>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<add_31>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<sub_32>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<sub_32>.4s, v<mul_62>.4s
    add v<add_66>.4s, v<add_33>.4s, v<add_45>.4s
    sub v<sub_67>.4s, v<add_33>.4s, v<add_45>.4s
    mul v<mul_68>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_69>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_68>.4s, v<sqrdmulh_69>.4s, v28.4s
    add v<add_70>.4s, v<sub_34>.4s, v<mul_68>.4s
    sub v<sub_71>.4s, v<sub_34>.4s, v<mul_68>.4s
    mul v<mul_72>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_73>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_72>.4s, v<sqrdmulh_73>.4s, v28.4s
    add v<add_74>.4s, v<add_37>.4s, v<mul_72>.4s
    sub v<sub_75>.4s, v<add_37>.4s, v<mul_72>.4s
    mul v<mul_76>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_77>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_76>.4s, v<sqrdmulh_77>.4s, v28.4s
    add v<add_78>.4s, v<sub_38>.4s, v<mul_76>.4s
    sub v<sub_79>.4s, v<sub_38>.4s, v<mul_76>.4s
    add v<add_80>.4s, v<add_51>.4s, v<add_66>.4s
    sub v<sub_81>.4s, v<add_51>.4s, v<add_66>.4s
    ldr q<twiddle_pairs_82>, [x4, #32]
    mul v<mul_83>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[0]
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[1]
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_52>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_52>.4s, v<mul_83>.4s
    mul v<mul_87>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[2]
    sqrdmulh v<sqrdmulh_88>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[3]
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    add v<add_89>.4s, v<add_55>.4s, v<mul_87>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<mul_87>.4s
    ldr q<twiddle_pairs_91>, [x4, #48]
    mul v<mul_92>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[0]
    sqrdmulh v<sqrdmulh_93>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[1]
    mls v<mul_92>.4s, v<sqrdmulh_93>.4s, v28.4s
    add v<add_94>.4s, v<sub_56>.4s, v<mul_92>.4s
    sub v<sub_95>.4s, v<sub_56>.4s, v<mul_92>.4s
    mul v<mul_96>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[2]
    sqrdmulh v<sqrdmulh_97>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[3]
    mls v<mul_96>.4s, v<sqrdmulh_97>.4s, v28.4s
    add v<add_98>.4s, v<add_60>.4s, v<mul_96>.4s
    sub v<sub_99>.4s, v<add_60>.4s, v<mul_96>.4s
    ldr q<twiddle_pairs_100>, [x4, #64]
    mul v<mul_101>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[0]
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[1]
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<sub_61>.4s, v<mul_101>.4s
    sub v<sub_104>.4s, v<sub_61>.4s, v<mul_101>.4s
    mul v<mul_105>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[2]
    sqrdmulh v<sqrdmulh_106>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[3]
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_64>.4s, v<mul_105>.4s
    sub v<sub_108>.4s, v<add_64>.4s, v<mul_105>.4s
    ldr q<twiddle_pairs_109>, [x4, #80]
    mul v<mul_110>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[0]
    sqrdmulh v<sqrdmulh_111>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[1]
    mls v<mul_110>.4s, v<sqrdmulh_111>.4s, v28.4s
    add v<add_112>.4s, v<sub_65>.4s, v<mul_110>.4s
    sub v<sub_113>.4s, v<sub_65>.4s, v<mul_110>.4s
    str q<add_80>, [x8, #32]
    str q<sub_81>, [x8, #96]
    str q<add_85>, [x8, #160]
    str q<sub_86>, [x8, #224]
    str q<add_89>, [x8, #288]
    str q<sub_90>, [x8, #352]
    str q<add_94>, [x8, #416]
    str q<sub_95>, [x8, #480]
    str q<add_98>, [x8, #544]
    str q<sub_99>, [x8, #608]
    str q<add_103>, [x8, #672]
    str q<sub_104>, [x8, #736]
    str q<add_107>, [x8, #800]
    str q<sub_108>, [x8, #864]
    str q<add_112>, [x8, #928]
    str q<sub_113>, [x8, #992]
slothy_zone6_end:

    // Forward high layers, x2, column 12.
slothy_zone7_begin:
    dup v<input_scale_1>.8h, v30.h[0]
    ldr s<bytes_2>, [x2, #12]
    uxtl v<halfwords_3>.8h, v<bytes_2>.8b
    umull v<digits_4>.4s, v<halfwords_3>.4h, v<input_scale_1>.4h
    ldr s<bytes_5>, [x2, #28]
    uxtl v<halfwords_6>.8h, v<bytes_5>.8b
    umull v<digits_7>.4s, v<halfwords_6>.4h, v<input_scale_1>.4h
    ldr s<bytes_8>, [x2, #44]
    uxtl v<halfwords_9>.8h, v<bytes_8>.8b
    umull v<digits_10>.4s, v<halfwords_9>.4h, v<input_scale_1>.4h
    ldr s<bytes_11>, [x2, #60]
    uxtl v<halfwords_12>.8h, v<bytes_11>.8b
    umull v<digits_13>.4s, v<halfwords_12>.4h, v<input_scale_1>.4h
    ldr s<bytes_14>, [x2, #76]
    uxtl v<halfwords_15>.8h, v<bytes_14>.8b
    umull v<digits_16>.4s, v<halfwords_15>.4h, v<input_scale_1>.4h
    ldr s<bytes_17>, [x2, #92]
    uxtl v<halfwords_18>.8h, v<bytes_17>.8b
    umull v<digits_19>.4s, v<halfwords_18>.4h, v<input_scale_1>.4h
    ldr s<bytes_20>, [x2, #108]
    uxtl v<halfwords_21>.8h, v<bytes_20>.8b
    umull v<digits_22>.4s, v<halfwords_21>.4h, v<input_scale_1>.4h
    ldr s<bytes_23>, [x2, #124]
    uxtl v<halfwords_24>.8h, v<bytes_23>.8b
    umull v<digits_25>.4s, v<halfwords_24>.4h, v<input_scale_1>.4h
    add v<add_26>.4s, v<digits_4>.4s, v<digits_16>.4s
    sub v<sub_27>.4s, v<digits_4>.4s, v<digits_16>.4s
    ldr q<twiddle_pairs_28>, [x4, #0]
    mul v<mul_29>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_30>.4s, v<digits_16>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_29>.4s, v<sqrdmulh_30>.4s, v28.4s
    add v<add_31>.4s, v<digits_4>.4s, v<mul_29>.4s
    sub v<sub_32>.4s, v<digits_4>.4s, v<mul_29>.4s
    add v<add_33>.4s, v<digits_7>.4s, v<digits_19>.4s
    sub v<sub_34>.4s, v<digits_7>.4s, v<digits_19>.4s
    mul v<mul_35>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_36>.4s, v<digits_19>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    add v<add_37>.4s, v<digits_7>.4s, v<mul_35>.4s
    sub v<sub_38>.4s, v<digits_7>.4s, v<mul_35>.4s
    add v<add_39>.4s, v<digits_10>.4s, v<digits_22>.4s
    sub v<sub_40>.4s, v<digits_10>.4s, v<digits_22>.4s
    mul v<mul_41>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_42>.4s, v<digits_22>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_41>.4s, v<sqrdmulh_42>.4s, v28.4s
    add v<add_43>.4s, v<digits_10>.4s, v<mul_41>.4s
    sub v<sub_44>.4s, v<digits_10>.4s, v<mul_41>.4s
    add v<add_45>.4s, v<digits_13>.4s, v<digits_25>.4s
    sub v<sub_46>.4s, v<digits_13>.4s, v<digits_25>.4s
    mul v<mul_47>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_48>.4s, v<digits_25>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_47>.4s, v<sqrdmulh_48>.4s, v28.4s
    add v<add_49>.4s, v<digits_13>.4s, v<mul_47>.4s
    sub v<sub_50>.4s, v<digits_13>.4s, v<mul_47>.4s
    add v<add_51>.4s, v<add_26>.4s, v<add_39>.4s
    sub v<sub_52>.4s, v<add_26>.4s, v<add_39>.4s
    mul v<mul_53>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_54>.4s, v<sub_40>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_53>.4s, v<sqrdmulh_54>.4s, v28.4s
    add v<add_55>.4s, v<sub_27>.4s, v<mul_53>.4s
    sub v<sub_56>.4s, v<sub_27>.4s, v<mul_53>.4s
    ldr q<twiddle_pairs_57>, [x4, #16]
    mul v<mul_58>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<add_43>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<add_31>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<add_31>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_63>.4s, v<sub_44>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<sub_32>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<sub_32>.4s, v<mul_62>.4s
    add v<add_66>.4s, v<add_33>.4s, v<add_45>.4s
    sub v<sub_67>.4s, v<add_33>.4s, v<add_45>.4s
    mul v<mul_68>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_69>.4s, v<sub_46>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_68>.4s, v<sqrdmulh_69>.4s, v28.4s
    add v<add_70>.4s, v<sub_34>.4s, v<mul_68>.4s
    sub v<sub_71>.4s, v<sub_34>.4s, v<mul_68>.4s
    mul v<mul_72>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[0]
    sqrdmulh v<sqrdmulh_73>.4s, v<add_49>.4s, v<twiddle_pairs_57>.s[1]
    mls v<mul_72>.4s, v<sqrdmulh_73>.4s, v28.4s
    add v<add_74>.4s, v<add_37>.4s, v<mul_72>.4s
    sub v<sub_75>.4s, v<add_37>.4s, v<mul_72>.4s
    mul v<mul_76>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[2]
    sqrdmulh v<sqrdmulh_77>.4s, v<sub_50>.4s, v<twiddle_pairs_57>.s[3]
    mls v<mul_76>.4s, v<sqrdmulh_77>.4s, v28.4s
    add v<add_78>.4s, v<sub_38>.4s, v<mul_76>.4s
    sub v<sub_79>.4s, v<sub_38>.4s, v<mul_76>.4s
    add v<add_80>.4s, v<add_51>.4s, v<add_66>.4s
    sub v<sub_81>.4s, v<add_51>.4s, v<add_66>.4s
    ldr q<twiddle_pairs_82>, [x4, #32]
    mul v<mul_83>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[0]
    sqrdmulh v<sqrdmulh_84>.4s, v<sub_67>.4s, v<twiddle_pairs_82>.s[1]
    mls v<mul_83>.4s, v<sqrdmulh_84>.4s, v28.4s
    add v<add_85>.4s, v<sub_52>.4s, v<mul_83>.4s
    sub v<sub_86>.4s, v<sub_52>.4s, v<mul_83>.4s
    mul v<mul_87>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[2]
    sqrdmulh v<sqrdmulh_88>.4s, v<add_70>.4s, v<twiddle_pairs_82>.s[3]
    mls v<mul_87>.4s, v<sqrdmulh_88>.4s, v28.4s
    add v<add_89>.4s, v<add_55>.4s, v<mul_87>.4s
    sub v<sub_90>.4s, v<add_55>.4s, v<mul_87>.4s
    ldr q<twiddle_pairs_91>, [x4, #48]
    mul v<mul_92>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[0]
    sqrdmulh v<sqrdmulh_93>.4s, v<sub_71>.4s, v<twiddle_pairs_91>.s[1]
    mls v<mul_92>.4s, v<sqrdmulh_93>.4s, v28.4s
    add v<add_94>.4s, v<sub_56>.4s, v<mul_92>.4s
    sub v<sub_95>.4s, v<sub_56>.4s, v<mul_92>.4s
    mul v<mul_96>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[2]
    sqrdmulh v<sqrdmulh_97>.4s, v<add_74>.4s, v<twiddle_pairs_91>.s[3]
    mls v<mul_96>.4s, v<sqrdmulh_97>.4s, v28.4s
    add v<add_98>.4s, v<add_60>.4s, v<mul_96>.4s
    sub v<sub_99>.4s, v<add_60>.4s, v<mul_96>.4s
    ldr q<twiddle_pairs_100>, [x4, #64]
    mul v<mul_101>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[0]
    sqrdmulh v<sqrdmulh_102>.4s, v<sub_75>.4s, v<twiddle_pairs_100>.s[1]
    mls v<mul_101>.4s, v<sqrdmulh_102>.4s, v28.4s
    add v<add_103>.4s, v<sub_61>.4s, v<mul_101>.4s
    sub v<sub_104>.4s, v<sub_61>.4s, v<mul_101>.4s
    mul v<mul_105>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[2]
    sqrdmulh v<sqrdmulh_106>.4s, v<add_78>.4s, v<twiddle_pairs_100>.s[3]
    mls v<mul_105>.4s, v<sqrdmulh_106>.4s, v28.4s
    add v<add_107>.4s, v<add_64>.4s, v<mul_105>.4s
    sub v<sub_108>.4s, v<add_64>.4s, v<mul_105>.4s
    ldr q<twiddle_pairs_109>, [x4, #80]
    mul v<mul_110>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[0]
    sqrdmulh v<sqrdmulh_111>.4s, v<sub_79>.4s, v<twiddle_pairs_109>.s[1]
    mls v<mul_110>.4s, v<sqrdmulh_111>.4s, v28.4s
    add v<add_112>.4s, v<sub_65>.4s, v<mul_110>.4s
    sub v<sub_113>.4s, v<sub_65>.4s, v<mul_110>.4s
    str q<add_80>, [x8, #48]
    str q<sub_81>, [x8, #112]
    str q<add_85>, [x8, #176]
    str q<sub_86>, [x8, #240]
    str q<add_89>, [x8, #304]
    str q<sub_90>, [x8, #368]
    str q<add_94>, [x8, #432]
    str q<sub_95>, [x8, #496]
    str q<add_98>, [x8, #560]
    str q<sub_99>, [x8, #624]
    str q<add_103>, [x8, #688]
    str q<sub_104>, [x8, #752]
    str q<add_107>, [x8, #816]
    str q<sub_108>, [x8, #880]
    str q<add_112>, [x8, #944]
    str q<sub_113>, [x8, #1008]
slothy_zone7_end:

    // Fused low layers and products at byte 0.
slothy_zone8_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #0] // @slothy:reads=[ntt_work_0]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #32] // @slothy:reads=[ntt_work_32]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #0]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #32]
    add v<add_9>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    sub v<sub_10>.4s, v<load_lo_1>.4s, v<load_lo_3>.4s
    add v<add_11>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    sub v<sub_12>.4s, v<load_hi_2>.4s, v<load_hi_4>.4s
    add v<add_13>.4s, v<add_9>.4s, v<add_11>.4s
    sub v<sub_14>.4s, v<add_9>.4s, v<add_11>.4s
    ldr q<twiddle_pairs_15>, [x4, #208]
    mul v<mul_16>.4s, v<sub_12>.4s, v<twiddle_pairs_15>.s[0]
    sqrdmulh v<sqrdmulh_17>.4s, v<sub_12>.4s, v<twiddle_pairs_15>.s[1]
    mls v<mul_16>.4s, v<sqrdmulh_17>.4s, v28.4s
    add v<add_18>.4s, v<sub_10>.4s, v<mul_16>.4s
    sub v<sub_19>.4s, v<sub_10>.4s, v<mul_16>.4s
    zip1 v<zip1_20>.4s, v<add_13>.4s, v<sub_14>.4s
    zip2 v<zip2_21>.4s, v<add_13>.4s, v<sub_14>.4s
    zip1 v<zip1_22>.4s, v<add_18>.4s, v<sub_19>.4s
    zip2 v<zip2_23>.4s, v<add_18>.4s, v<sub_19>.4s
    zip1 v<zip1_24>.2d, v<zip1_20>.2d, v<zip1_22>.2d
    zip2 v<zip2_25>.2d, v<zip1_20>.2d, v<zip1_22>.2d
    zip1 v<zip1_26>.2d, v<zip2_21>.2d, v<zip2_23>.2d
    zip2 v<zip2_27>.2d, v<zip2_21>.2d, v<zip2_23>.2d
    ldp q<load_lo_28>, q<load_hi_29>, [x5, #0]
    mul v<mul_30>.4s, v<zip1_26>.4s, v<load_lo_28>.4s
    sqrdmulh v<sqrdmulh_31>.4s, v<zip1_26>.4s, v<load_hi_29>.4s
    mls v<mul_30>.4s, v<sqrdmulh_31>.4s, v28.4s
    add v<add_32>.4s, v<zip1_24>.4s, v<mul_30>.4s
    sub v<sub_33>.4s, v<zip1_24>.4s, v<mul_30>.4s
    mul v<mul_34>.4s, v<zip2_27>.4s, v<load_lo_28>.4s
    sqrdmulh v<sqrdmulh_35>.4s, v<zip2_27>.4s, v<load_hi_29>.4s
    mls v<mul_34>.4s, v<sqrdmulh_35>.4s, v28.4s
    add v<add_36>.4s, v<zip2_25>.4s, v<mul_34>.4s
    sub v<sub_37>.4s, v<zip2_25>.4s, v<mul_34>.4s
    ldp q<load_lo_38>, q<load_hi_39>, [x5, #512]
    mul v<mul_40>.4s, v<add_36>.4s, v<load_lo_38>.4s
    sqrdmulh v<sqrdmulh_41>.4s, v<add_36>.4s, v<load_hi_39>.4s
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<add_32>.4s, v<mul_40>.4s
    sub v<sub_43>.4s, v<add_32>.4s, v<mul_40>.4s
    ldp q<load_lo_44>, q<load_hi_45>, [x5, #544]
    mul v<mul_46>.4s, v<sub_37>.4s, v<load_lo_44>.4s
    sqrdmulh v<sqrdmulh_47>.4s, v<sub_37>.4s, v<load_hi_45>.4s
    mls v<mul_46>.4s, v<sqrdmulh_47>.4s, v28.4s
    add v<add_48>.4s, v<sub_33>.4s, v<mul_46>.4s
    sub v<sub_49>.4s, v<sub_33>.4s, v<mul_46>.4s
    add v<add_50>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    sub v<sub_51>.4s, v<load_lo_5>.4s, v<load_lo_7>.4s
    add v<add_52>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    sub v<sub_53>.4s, v<load_hi_6>.4s, v<load_hi_8>.4s
    add v<add_54>.4s, v<add_50>.4s, v<add_52>.4s
    sub v<sub_55>.4s, v<add_50>.4s, v<add_52>.4s
    mul v<mul_56>.4s, v<sub_53>.4s, v<twiddle_pairs_15>.s[0]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_53>.4s, v<twiddle_pairs_15>.s[1]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    add v<add_58>.4s, v<sub_51>.4s, v<mul_56>.4s
    sub v<sub_59>.4s, v<sub_51>.4s, v<mul_56>.4s
    zip1 v<zip1_60>.4s, v<add_54>.4s, v<sub_55>.4s
    zip2 v<zip2_61>.4s, v<add_54>.4s, v<sub_55>.4s
    zip1 v<zip1_62>.4s, v<add_58>.4s, v<sub_59>.4s
    zip2 v<zip2_63>.4s, v<add_58>.4s, v<sub_59>.4s
    zip1 v<zip1_64>.2d, v<zip1_60>.2d, v<zip1_62>.2d
    zip2 v<zip2_65>.2d, v<zip1_60>.2d, v<zip1_62>.2d
    zip1 v<zip1_66>.2d, v<zip2_61>.2d, v<zip2_63>.2d
    zip2 v<zip2_67>.2d, v<zip2_61>.2d, v<zip2_63>.2d
    mul v<mul_68>.4s, v<zip1_66>.4s, v<load_lo_28>.4s
    sqrdmulh v<sqrdmulh_69>.4s, v<zip1_66>.4s, v<load_hi_29>.4s
    mls v<mul_68>.4s, v<sqrdmulh_69>.4s, v28.4s
    add v<add_70>.4s, v<zip1_64>.4s, v<mul_68>.4s
    sub v<sub_71>.4s, v<zip1_64>.4s, v<mul_68>.4s
    mul v<mul_72>.4s, v<zip2_67>.4s, v<load_lo_28>.4s
    sqrdmulh v<sqrdmulh_73>.4s, v<zip2_67>.4s, v<load_hi_29>.4s
    mls v<mul_72>.4s, v<sqrdmulh_73>.4s, v28.4s
    add v<add_74>.4s, v<zip2_65>.4s, v<mul_72>.4s
    sub v<sub_75>.4s, v<zip2_65>.4s, v<mul_72>.4s
    mul v<mul_76>.4s, v<add_74>.4s, v<load_lo_38>.4s
    sqrdmulh v<sqrdmulh_77>.4s, v<add_74>.4s, v<load_hi_39>.4s
    mls v<mul_76>.4s, v<sqrdmulh_77>.4s, v28.4s
    add v<add_78>.4s, v<add_70>.4s, v<mul_76>.4s
    sub v<sub_79>.4s, v<add_70>.4s, v<mul_76>.4s
    mul v<mul_80>.4s, v<sub_75>.4s, v<load_lo_44>.4s
    sqrdmulh v<sqrdmulh_81>.4s, v<sub_75>.4s, v<load_hi_45>.4s
    mls v<mul_80>.4s, v<sqrdmulh_81>.4s, v28.4s
    add v<add_82>.4s, v<sub_71>.4s, v<mul_80>.4s
    sub v<sub_83>.4s, v<sub_71>.4s, v<mul_80>.4s
    sqdmulh v<sqdmulh_84>.4s, v<add_42>.4s, v<add_78>.4s
    mul v<mul_85>.4s, v<add_78>.4s, v29.4s
    mul v<mul_86>.4s, v<mul_85>.4s, v<add_42>.4s
    sqdmulh v<sqdmulh_87>.4s, v<mul_86>.4s, v28.4s
    sub v<sub_88>.4s, v<sqdmulh_84>.4s, v<sqdmulh_87>.4s
    sshr v<montgomery_product_89>.4s, v<sub_88>.4s, #1
    sqdmulh v<sqdmulh_90>.4s, v<sub_43>.4s, v<sub_79>.4s
    mul v<mul_91>.4s, v<sub_79>.4s, v29.4s
    mul v<mul_92>.4s, v<mul_91>.4s, v<sub_43>.4s
    sqdmulh v<sqdmulh_93>.4s, v<mul_92>.4s, v28.4s
    sub v<sub_94>.4s, v<sqdmulh_90>.4s, v<sqdmulh_93>.4s
    sshr v<montgomery_product_95>.4s, v<sub_94>.4s, #1
    sqdmulh v<sqdmulh_96>.4s, v<add_48>.4s, v<add_82>.4s
    mul v<mul_97>.4s, v<add_82>.4s, v29.4s
    mul v<mul_98>.4s, v<mul_97>.4s, v<add_48>.4s
    sqdmulh v<sqdmulh_99>.4s, v<mul_98>.4s, v28.4s
    sub v<sub_100>.4s, v<sqdmulh_96>.4s, v<sqdmulh_99>.4s
    sshr v<montgomery_product_101>.4s, v<sub_100>.4s, #1
    sqdmulh v<sqdmulh_102>.4s, v<sub_49>.4s, v<sub_83>.4s
    mul v<mul_103>.4s, v<sub_83>.4s, v29.4s
    mul v<mul_104>.4s, v<mul_103>.4s, v<sub_49>.4s
    sqdmulh v<sqdmulh_105>.4s, v<mul_104>.4s, v28.4s
    sub v<sub_106>.4s, v<sqdmulh_102>.4s, v<sqdmulh_105>.4s
    sshr v<montgomery_product_107>.4s, v<sub_106>.4s, #1
    ldp q<load_lo_108>, q<load_hi_109>, [x7, #512]
    add v<add_110>.4s, v<montgomery_product_89>.4s, v<montgomery_product_95>.4s
    sub v<sub_111>.4s, v<montgomery_product_89>.4s, v<montgomery_product_95>.4s
    mul v<mul_112>.4s, v<sub_111>.4s, v<load_lo_108>.4s
    sqrdmulh v<sqrdmulh_113>.4s, v<sub_111>.4s, v<load_hi_109>.4s
    mls v<mul_112>.4s, v<sqrdmulh_113>.4s, v28.4s
    ldp q<load_lo_114>, q<load_hi_115>, [x7, #544]
    add v<add_116>.4s, v<montgomery_product_101>.4s, v<montgomery_product_107>.4s
    sub v<sub_117>.4s, v<montgomery_product_101>.4s, v<montgomery_product_107>.4s
    mul v<mul_118>.4s, v<sub_117>.4s, v<load_lo_114>.4s
    sqrdmulh v<sqrdmulh_119>.4s, v<sub_117>.4s, v<load_hi_115>.4s
    mls v<mul_118>.4s, v<sqrdmulh_119>.4s, v28.4s
    ldp q<load_lo_120>, q<load_hi_121>, [x7, #0]
    add v<add_122>.4s, v<add_110>.4s, v<add_116>.4s
    sub v<sub_123>.4s, v<add_110>.4s, v<add_116>.4s
    mul v<mul_124>.4s, v<sub_123>.4s, v<load_lo_120>.4s
    sqrdmulh v<sqrdmulh_125>.4s, v<sub_123>.4s, v<load_hi_121>.4s
    mls v<mul_124>.4s, v<sqrdmulh_125>.4s, v28.4s
    add v<add_126>.4s, v<mul_112>.4s, v<mul_118>.4s
    sub v<sub_127>.4s, v<mul_112>.4s, v<mul_118>.4s
    mul v<mul_128>.4s, v<sub_127>.4s, v<load_lo_120>.4s
    sqrdmulh v<sqrdmulh_129>.4s, v<sub_127>.4s, v<load_hi_121>.4s
    mls v<mul_128>.4s, v<sqrdmulh_129>.4s, v28.4s
    zip1 v<zip1_130>.4s, v<add_122>.4s, v<add_126>.4s
    zip2 v<zip2_131>.4s, v<add_122>.4s, v<add_126>.4s
    zip1 v<zip1_132>.4s, v<mul_124>.4s, v<mul_128>.4s
    zip2 v<zip2_133>.4s, v<mul_124>.4s, v<mul_128>.4s
    zip1 v<zip1_134>.2d, v<zip1_130>.2d, v<zip1_132>.2d
    zip2 v<zip2_135>.2d, v<zip1_130>.2d, v<zip1_132>.2d
    zip1 v<zip1_136>.2d, v<zip2_131>.2d, v<zip2_133>.2d
    zip2 v<zip2_137>.2d, v<zip2_131>.2d, v<zip2_133>.2d
    add v<add_138>.4s, v<zip1_134>.4s, v<zip2_135>.4s
    sub v<sub_139>.4s, v<zip1_134>.4s, v<zip2_135>.4s
    ldr q<twiddle_pairs_140>, [x6, #208]
    add v<add_141>.4s, v<zip1_136>.4s, v<zip2_137>.4s
    sub v<sub_142>.4s, v<zip1_136>.4s, v<zip2_137>.4s
    mul v<mul_143>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[0]
    sqrdmulh v<sqrdmulh_144>.4s, v<sub_142>.4s, v<twiddle_pairs_140>.s[1]
    mls v<mul_143>.4s, v<sqrdmulh_144>.4s, v28.4s
    add v<add_145>.4s, v<add_138>.4s, v<add_141>.4s
    sub v<sub_146>.4s, v<add_138>.4s, v<add_141>.4s
    add v<add_147>.4s, v<sub_139>.4s, v<mul_143>.4s
    sub v<sub_148>.4s, v<sub_139>.4s, v<mul_143>.4s
    stp q<add_145>, q<add_147>, [x3, #0] // @slothy:writes=[ntt_work_0]
    stp q<sub_146>, q<sub_148>, [x3, #32] // @slothy:writes=[ntt_work_32]
    ldp q<load_lo_149>, q<load_hi_150>, [x3, #64] // @slothy:reads=[ntt_work_64]
    ldp q<load_lo_151>, q<load_hi_152>, [x3, #96] // @slothy:reads=[ntt_work_96]
    ldp q<load_lo_153>, q<load_hi_154>, [x8, #64]
    ldp q<load_lo_155>, q<load_hi_156>, [x8, #96]
    ldr q<twiddle_pairs_157>, [x4, #80]
    mul v<mul_158>.4s, v<load_lo_151>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_159>.4s, v<load_lo_151>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_158>.4s, v<sqrdmulh_159>.4s, v28.4s
    add v<add_160>.4s, v<load_lo_149>.4s, v<mul_158>.4s
    sub v<sub_161>.4s, v<load_lo_149>.4s, v<mul_158>.4s
    mul v<mul_162>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_163>.4s, v<load_hi_152>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_162>.4s, v<sqrdmulh_163>.4s, v28.4s
    add v<add_164>.4s, v<load_hi_150>.4s, v<mul_162>.4s
    sub v<sub_165>.4s, v<load_hi_150>.4s, v<mul_162>.4s
    mul v<mul_166>.4s, v<add_164>.4s, v<twiddle_pairs_15>.s[2]
    sqrdmulh v<sqrdmulh_167>.4s, v<add_164>.4s, v<twiddle_pairs_15>.s[3]
    mls v<mul_166>.4s, v<sqrdmulh_167>.4s, v28.4s
    add v<add_168>.4s, v<add_160>.4s, v<mul_166>.4s
    sub v<sub_169>.4s, v<add_160>.4s, v<mul_166>.4s
    ldr q<twiddle_pairs_170>, [x4, #224]
    mul v<mul_171>.4s, v<sub_165>.4s, v<twiddle_pairs_170>.s[0]
    sqrdmulh v<sqrdmulh_172>.4s, v<sub_165>.4s, v<twiddle_pairs_170>.s[1]
    mls v<mul_171>.4s, v<sqrdmulh_172>.4s, v28.4s
    add v<add_173>.4s, v<sub_161>.4s, v<mul_171>.4s
    sub v<sub_174>.4s, v<sub_161>.4s, v<mul_171>.4s
    zip1 v<zip1_175>.4s, v<add_168>.4s, v<sub_169>.4s
    zip2 v<zip2_176>.4s, v<add_168>.4s, v<sub_169>.4s
    zip1 v<zip1_177>.4s, v<add_173>.4s, v<sub_174>.4s
    zip2 v<zip2_178>.4s, v<add_173>.4s, v<sub_174>.4s
    zip1 v<zip1_179>.2d, v<zip1_175>.2d, v<zip1_177>.2d
    zip2 v<zip2_180>.2d, v<zip1_175>.2d, v<zip1_177>.2d
    zip1 v<zip1_181>.2d, v<zip2_176>.2d, v<zip2_178>.2d
    zip2 v<zip2_182>.2d, v<zip2_176>.2d, v<zip2_178>.2d
    ldp q<load_lo_183>, q<load_hi_184>, [x5, #32]
    mul v<mul_185>.4s, v<zip1_181>.4s, v<load_lo_183>.4s
    sqrdmulh v<sqrdmulh_186>.4s, v<zip1_181>.4s, v<load_hi_184>.4s
    mls v<mul_185>.4s, v<sqrdmulh_186>.4s, v28.4s
    add v<add_187>.4s, v<zip1_179>.4s, v<mul_185>.4s
    sub v<sub_188>.4s, v<zip1_179>.4s, v<mul_185>.4s
    mul v<mul_189>.4s, v<zip2_182>.4s, v<load_lo_183>.4s
    sqrdmulh v<sqrdmulh_190>.4s, v<zip2_182>.4s, v<load_hi_184>.4s
    mls v<mul_189>.4s, v<sqrdmulh_190>.4s, v28.4s
    add v<add_191>.4s, v<zip2_180>.4s, v<mul_189>.4s
    sub v<sub_192>.4s, v<zip2_180>.4s, v<mul_189>.4s
    ldp q<load_lo_193>, q<load_hi_194>, [x5, #576]
    mul v<mul_195>.4s, v<add_191>.4s, v<load_lo_193>.4s
    sqrdmulh v<sqrdmulh_196>.4s, v<add_191>.4s, v<load_hi_194>.4s
    mls v<mul_195>.4s, v<sqrdmulh_196>.4s, v28.4s
    add v<add_197>.4s, v<add_187>.4s, v<mul_195>.4s
    sub v<sub_198>.4s, v<add_187>.4s, v<mul_195>.4s
    ldp q<load_lo_199>, q<load_hi_200>, [x5, #608]
    mul v<mul_201>.4s, v<sub_192>.4s, v<load_lo_199>.4s
    sqrdmulh v<sqrdmulh_202>.4s, v<sub_192>.4s, v<load_hi_200>.4s
    mls v<mul_201>.4s, v<sqrdmulh_202>.4s, v28.4s
    add v<add_203>.4s, v<sub_188>.4s, v<mul_201>.4s
    sub v<sub_204>.4s, v<sub_188>.4s, v<mul_201>.4s
    mul v<mul_205>.4s, v<load_lo_155>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_206>.4s, v<load_lo_155>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_205>.4s, v<sqrdmulh_206>.4s, v28.4s
    add v<add_207>.4s, v<load_lo_153>.4s, v<mul_205>.4s
    sub v<sub_208>.4s, v<load_lo_153>.4s, v<mul_205>.4s
    mul v<mul_209>.4s, v<load_hi_156>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_210>.4s, v<load_hi_156>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_209>.4s, v<sqrdmulh_210>.4s, v28.4s
    add v<add_211>.4s, v<load_hi_154>.4s, v<mul_209>.4s
    sub v<sub_212>.4s, v<load_hi_154>.4s, v<mul_209>.4s
    mul v<mul_213>.4s, v<add_211>.4s, v<twiddle_pairs_15>.s[2]
    sqrdmulh v<sqrdmulh_214>.4s, v<add_211>.4s, v<twiddle_pairs_15>.s[3]
    mls v<mul_213>.4s, v<sqrdmulh_214>.4s, v28.4s
    add v<add_215>.4s, v<add_207>.4s, v<mul_213>.4s
    sub v<sub_216>.4s, v<add_207>.4s, v<mul_213>.4s
    mul v<mul_217>.4s, v<sub_212>.4s, v<twiddle_pairs_170>.s[0]
    sqrdmulh v<sqrdmulh_218>.4s, v<sub_212>.4s, v<twiddle_pairs_170>.s[1]
    mls v<mul_217>.4s, v<sqrdmulh_218>.4s, v28.4s
    add v<add_219>.4s, v<sub_208>.4s, v<mul_217>.4s
    sub v<sub_220>.4s, v<sub_208>.4s, v<mul_217>.4s
    zip1 v<zip1_221>.4s, v<add_215>.4s, v<sub_216>.4s
    zip2 v<zip2_222>.4s, v<add_215>.4s, v<sub_216>.4s
    zip1 v<zip1_223>.4s, v<add_219>.4s, v<sub_220>.4s
    zip2 v<zip2_224>.4s, v<add_219>.4s, v<sub_220>.4s
    zip1 v<zip1_225>.2d, v<zip1_221>.2d, v<zip1_223>.2d
    zip2 v<zip2_226>.2d, v<zip1_221>.2d, v<zip1_223>.2d
    zip1 v<zip1_227>.2d, v<zip2_222>.2d, v<zip2_224>.2d
    zip2 v<zip2_228>.2d, v<zip2_222>.2d, v<zip2_224>.2d
    mul v<mul_229>.4s, v<zip1_227>.4s, v<load_lo_183>.4s
    sqrdmulh v<sqrdmulh_230>.4s, v<zip1_227>.4s, v<load_hi_184>.4s
    mls v<mul_229>.4s, v<sqrdmulh_230>.4s, v28.4s
    add v<add_231>.4s, v<zip1_225>.4s, v<mul_229>.4s
    sub v<sub_232>.4s, v<zip1_225>.4s, v<mul_229>.4s
    mul v<mul_233>.4s, v<zip2_228>.4s, v<load_lo_183>.4s
    sqrdmulh v<sqrdmulh_234>.4s, v<zip2_228>.4s, v<load_hi_184>.4s
    mls v<mul_233>.4s, v<sqrdmulh_234>.4s, v28.4s
    add v<add_235>.4s, v<zip2_226>.4s, v<mul_233>.4s
    sub v<sub_236>.4s, v<zip2_226>.4s, v<mul_233>.4s
    mul v<mul_237>.4s, v<add_235>.4s, v<load_lo_193>.4s
    sqrdmulh v<sqrdmulh_238>.4s, v<add_235>.4s, v<load_hi_194>.4s
    mls v<mul_237>.4s, v<sqrdmulh_238>.4s, v28.4s
    add v<add_239>.4s, v<add_231>.4s, v<mul_237>.4s
    sub v<sub_240>.4s, v<add_231>.4s, v<mul_237>.4s
    mul v<mul_241>.4s, v<sub_236>.4s, v<load_lo_199>.4s
    sqrdmulh v<sqrdmulh_242>.4s, v<sub_236>.4s, v<load_hi_200>.4s
    mls v<mul_241>.4s, v<sqrdmulh_242>.4s, v28.4s
    add v<add_243>.4s, v<sub_232>.4s, v<mul_241>.4s
    sub v<sub_244>.4s, v<sub_232>.4s, v<mul_241>.4s
    sqdmulh v<sqdmulh_245>.4s, v<add_197>.4s, v<add_239>.4s
    mul v<mul_246>.4s, v<add_239>.4s, v29.4s
    mul v<mul_247>.4s, v<mul_246>.4s, v<add_197>.4s
    sqdmulh v<sqdmulh_248>.4s, v<mul_247>.4s, v28.4s
    sub v<sub_249>.4s, v<sqdmulh_245>.4s, v<sqdmulh_248>.4s
    sshr v<montgomery_product_250>.4s, v<sub_249>.4s, #1
    sqdmulh v<sqdmulh_251>.4s, v<sub_198>.4s, v<sub_240>.4s
    mul v<mul_252>.4s, v<sub_240>.4s, v29.4s
    mul v<mul_253>.4s, v<mul_252>.4s, v<sub_198>.4s
    sqdmulh v<sqdmulh_254>.4s, v<mul_253>.4s, v28.4s
    sub v<sub_255>.4s, v<sqdmulh_251>.4s, v<sqdmulh_254>.4s
    sshr v<montgomery_product_256>.4s, v<sub_255>.4s, #1
    sqdmulh v<sqdmulh_257>.4s, v<add_203>.4s, v<add_243>.4s
    mul v<mul_258>.4s, v<add_243>.4s, v29.4s
    mul v<mul_259>.4s, v<mul_258>.4s, v<add_203>.4s
    sqdmulh v<sqdmulh_260>.4s, v<mul_259>.4s, v28.4s
    sub v<sub_261>.4s, v<sqdmulh_257>.4s, v<sqdmulh_260>.4s
    sshr v<montgomery_product_262>.4s, v<sub_261>.4s, #1
    sqdmulh v<sqdmulh_263>.4s, v<sub_204>.4s, v<sub_244>.4s
    mul v<mul_264>.4s, v<sub_244>.4s, v29.4s
    mul v<mul_265>.4s, v<mul_264>.4s, v<sub_204>.4s
    sqdmulh v<sqdmulh_266>.4s, v<mul_265>.4s, v28.4s
    sub v<sub_267>.4s, v<sqdmulh_263>.4s, v<sqdmulh_266>.4s
    sshr v<montgomery_product_268>.4s, v<sub_267>.4s, #1
    ldp q<load_lo_269>, q<load_hi_270>, [x7, #576]
    add v<add_271>.4s, v<montgomery_product_250>.4s, v<montgomery_product_256>.4s
    sub v<sub_272>.4s, v<montgomery_product_250>.4s, v<montgomery_product_256>.4s
    mul v<mul_273>.4s, v<sub_272>.4s, v<load_lo_269>.4s
    sqrdmulh v<sqrdmulh_274>.4s, v<sub_272>.4s, v<load_hi_270>.4s
    mls v<mul_273>.4s, v<sqrdmulh_274>.4s, v28.4s
    ldp q<load_lo_275>, q<load_hi_276>, [x7, #608]
    add v<add_277>.4s, v<montgomery_product_262>.4s, v<montgomery_product_268>.4s
    sub v<sub_278>.4s, v<montgomery_product_262>.4s, v<montgomery_product_268>.4s
    mul v<mul_279>.4s, v<sub_278>.4s, v<load_lo_275>.4s
    sqrdmulh v<sqrdmulh_280>.4s, v<sub_278>.4s, v<load_hi_276>.4s
    mls v<mul_279>.4s, v<sqrdmulh_280>.4s, v28.4s
    ldp q<load_lo_281>, q<load_hi_282>, [x7, #32]
    add v<add_283>.4s, v<add_271>.4s, v<add_277>.4s
    sub v<sub_284>.4s, v<add_271>.4s, v<add_277>.4s
    mul v<mul_285>.4s, v<sub_284>.4s, v<load_lo_281>.4s
    sqrdmulh v<sqrdmulh_286>.4s, v<sub_284>.4s, v<load_hi_282>.4s
    mls v<mul_285>.4s, v<sqrdmulh_286>.4s, v28.4s
    add v<add_287>.4s, v<mul_273>.4s, v<mul_279>.4s
    sub v<sub_288>.4s, v<mul_273>.4s, v<mul_279>.4s
    mul v<mul_289>.4s, v<sub_288>.4s, v<load_lo_281>.4s
    sqrdmulh v<sqrdmulh_290>.4s, v<sub_288>.4s, v<load_hi_282>.4s
    mls v<mul_289>.4s, v<sqrdmulh_290>.4s, v28.4s
    zip1 v<zip1_291>.4s, v<add_283>.4s, v<add_287>.4s
    zip2 v<zip2_292>.4s, v<add_283>.4s, v<add_287>.4s
    zip1 v<zip1_293>.4s, v<mul_285>.4s, v<mul_289>.4s
    zip2 v<zip2_294>.4s, v<mul_285>.4s, v<mul_289>.4s
    zip1 v<zip1_295>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip2 v<zip2_296>.2d, v<zip1_291>.2d, v<zip1_293>.2d
    zip1 v<zip1_297>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    zip2 v<zip2_298>.2d, v<zip2_292>.2d, v<zip2_294>.2d
    add v<add_299>.4s, v<zip1_295>.4s, v<zip2_296>.4s
    sub v<sub_300>.4s, v<zip1_295>.4s, v<zip2_296>.4s
    mul v<mul_301>.4s, v<sub_300>.4s, v<twiddle_pairs_140>.s[2]
    sqrdmulh v<sqrdmulh_302>.4s, v<sub_300>.4s, v<twiddle_pairs_140>.s[3]
    mls v<mul_301>.4s, v<sqrdmulh_302>.4s, v28.4s
    ldr q<twiddle_pairs_303>, [x6, #224]
    add v<add_304>.4s, v<zip1_297>.4s, v<zip2_298>.4s
    sub v<sub_305>.4s, v<zip1_297>.4s, v<zip2_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<twiddle_pairs_303>.s[0]
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<twiddle_pairs_303>.s[1]
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    ldr q<twiddle_pairs_308>, [x6, #80]
    add v<add_309>.4s, v<add_299>.4s, v<add_304>.4s
    sub v<sub_310>.4s, v<add_299>.4s, v<add_304>.4s
    mul v<mul_311>.4s, v<sub_310>.4s, v<twiddle_pairs_308>.s[2]
    sqrdmulh v<sqrdmulh_312>.4s, v<sub_310>.4s, v<twiddle_pairs_308>.s[3]
    mls v<mul_311>.4s, v<sqrdmulh_312>.4s, v28.4s
    add v<add_313>.4s, v<mul_301>.4s, v<mul_306>.4s
    sub v<sub_314>.4s, v<mul_301>.4s, v<mul_306>.4s
    mul v<mul_315>.4s, v<sub_314>.4s, v<twiddle_pairs_308>.s[2]
    sqrdmulh v<sqrdmulh_316>.4s, v<sub_314>.4s, v<twiddle_pairs_308>.s[3]
    mls v<mul_315>.4s, v<sqrdmulh_316>.4s, v28.4s
    stp q<add_309>, q<add_313>, [x3, #64] // @slothy:writes=[ntt_work_64]
    stp q<mul_311>, q<mul_315>, [x3, #96] // @slothy:writes=[ntt_work_96]
slothy_zone8_end:

    // Fused low layers and products at byte 128.
slothy_zone9_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #128] // @slothy:reads=[ntt_work_128]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #160] // @slothy:reads=[ntt_work_160]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #128]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #160]
    ldr q<twiddle_pairs_9>, [x4, #96]
    mul v<mul_10>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    mul v<mul_14>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    add v<add_16>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    sub v<sub_17>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    ldr q<twiddle_pairs_18>, [x4, #224]
    mul v<mul_19>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_20>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_12>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_12>.4s, v<mul_19>.4s
    ldr q<twiddle_pairs_23>, [x4, #240]
    mul v<mul_24>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v28.4s
    add v<add_26>.4s, v<sub_13>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<sub_13>.4s, v<mul_24>.4s
    zip1 v<zip1_28>.4s, v<add_21>.4s, v<sub_22>.4s
    zip2 v<zip2_29>.4s, v<add_21>.4s, v<sub_22>.4s
    zip1 v<zip1_30>.4s, v<add_26>.4s, v<sub_27>.4s
    zip2 v<zip2_31>.4s, v<add_26>.4s, v<sub_27>.4s
    zip1 v<zip1_32>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip2 v<zip2_33>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip1 v<zip1_34>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    zip2 v<zip2_35>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    ldp q<load_lo_36>, q<load_hi_37>, [x5, #64]
    mul v<mul_38>.4s, v<zip1_34>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<zip1_34>.4s, v<load_hi_37>.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    add v<add_40>.4s, v<zip1_32>.4s, v<mul_38>.4s
    sub v<sub_41>.4s, v<zip1_32>.4s, v<mul_38>.4s
    mul v<mul_42>.4s, v<zip2_35>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<zip2_35>.4s, v<load_hi_37>.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    add v<add_44>.4s, v<zip2_33>.4s, v<mul_42>.4s
    sub v<sub_45>.4s, v<zip2_33>.4s, v<mul_42>.4s
    ldp q<load_lo_46>, q<load_hi_47>, [x5, #640]
    mul v<mul_48>.4s, v<add_44>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<add_44>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    add v<add_50>.4s, v<add_40>.4s, v<mul_48>.4s
    sub v<sub_51>.4s, v<add_40>.4s, v<mul_48>.4s
    ldp q<load_lo_52>, q<load_hi_53>, [x5, #672]
    mul v<mul_54>.4s, v<sub_45>.4s, v<load_lo_52>.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_45>.4s, v<load_hi_53>.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    add v<add_56>.4s, v<sub_41>.4s, v<mul_54>.4s
    sub v<sub_57>.4s, v<sub_41>.4s, v<mul_54>.4s
    mul v<mul_58>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    mul v<mul_66>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_60>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<mul_66>.4s
    mul v<mul_70>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_61>.4s, v<mul_70>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<mul_70>.4s
    zip1 v<zip1_74>.4s, v<add_68>.4s, v<sub_69>.4s
    zip2 v<zip2_75>.4s, v<add_68>.4s, v<sub_69>.4s
    zip1 v<zip1_76>.4s, v<add_72>.4s, v<sub_73>.4s
    zip2 v<zip2_77>.4s, v<add_72>.4s, v<sub_73>.4s
    zip1 v<zip1_78>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip2 v<zip2_79>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip1 v<zip1_80>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    zip2 v<zip2_81>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    mul v<mul_82>.4s, v<zip1_80>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_83>.4s, v<zip1_80>.4s, v<load_hi_37>.4s
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<zip1_78>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<zip1_78>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<zip2_81>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<zip2_81>.4s, v<load_hi_37>.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<zip2_79>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<zip2_79>.4s, v<mul_86>.4s
    mul v<mul_90>.4s, v<add_88>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_91>.4s, v<add_88>.4s, v<load_hi_47>.4s
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<add_84>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<add_84>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<sub_89>.4s, v<load_lo_52>.4s
    sqrdmulh v<sqrdmulh_95>.4s, v<sub_89>.4s, v<load_hi_53>.4s
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<sub_85>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<sub_85>.4s, v<mul_94>.4s
    sqdmulh v<sqdmulh_98>.4s, v<add_50>.4s, v<add_92>.4s
    mul v<mul_99>.4s, v<add_92>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<add_50>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    sub v<sub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sshr v<montgomery_product_103>.4s, v<sub_102>.4s, #1
    sqdmulh v<sqdmulh_104>.4s, v<sub_51>.4s, v<sub_93>.4s
    mul v<mul_105>.4s, v<sub_93>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    sqdmulh v<sqdmulh_110>.4s, v<add_56>.4s, v<add_96>.4s
    mul v<mul_111>.4s, v<add_96>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<add_56>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    sub v<sub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sshr v<montgomery_product_115>.4s, v<sub_114>.4s, #1
    sqdmulh v<sqdmulh_116>.4s, v<sub_57>.4s, v<sub_97>.4s
    mul v<mul_117>.4s, v<sub_97>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_57>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    sub v<sub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sshr v<montgomery_product_121>.4s, v<sub_120>.4s, #1
    ldp q<load_lo_122>, q<load_hi_123>, [x7, #640]
    add v<add_124>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    sub v<sub_125>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    mul v<mul_126>.4s, v<sub_125>.4s, v<load_lo_122>.4s
    sqrdmulh v<sqrdmulh_127>.4s, v<sub_125>.4s, v<load_hi_123>.4s
    mls v<mul_126>.4s, v<sqrdmulh_127>.4s, v28.4s
    ldp q<load_lo_128>, q<load_hi_129>, [x7, #672]
    add v<add_130>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    sub v<sub_131>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    mul v<mul_132>.4s, v<sub_131>.4s, v<load_lo_128>.4s
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<load_hi_129>.4s
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldp q<load_lo_134>, q<load_hi_135>, [x7, #64]
    add v<add_136>.4s, v<add_124>.4s, v<add_130>.4s
    sub v<sub_137>.4s, v<add_124>.4s, v<add_130>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    add v<add_140>.4s, v<mul_126>.4s, v<mul_132>.4s
    sub v<sub_141>.4s, v<mul_126>.4s, v<mul_132>.4s
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    zip1 v<zip1_144>.4s, v<add_136>.4s, v<add_140>.4s
    zip2 v<zip2_145>.4s, v<add_136>.4s, v<add_140>.4s
    zip1 v<zip1_146>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip2 v<zip2_147>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip1 v<zip1_148>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip2 v<zip2_149>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip1 v<zip1_150>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    zip2 v<zip2_151>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    ldr q<twiddle_pairs_152>, [x6, #224]
    add v<add_153>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    sub v<sub_154>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[2]
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[3]
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    ldr q<twiddle_pairs_157>, [x6, #240]
    add v<add_158>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    sub v<sub_159>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    mul v<mul_160>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_161>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_160>.4s, v<sqrdmulh_161>.4s, v28.4s
    ldr q<twiddle_pairs_162>, [x6, #96]
    add v<add_163>.4s, v<add_153>.4s, v<add_158>.4s
    sub v<sub_164>.4s, v<add_153>.4s, v<add_158>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<mul_155>.4s, v<mul_160>.4s
    sub v<sub_168>.4s, v<mul_155>.4s, v<mul_160>.4s
    mul v<mul_169>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_170>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_169>.4s, v<sqrdmulh_170>.4s, v28.4s
    stp q<add_163>, q<add_167>, [x3, #128] // @slothy:writes=[ntt_work_128]
    stp q<mul_165>, q<mul_169>, [x3, #160] // @slothy:writes=[ntt_work_160]
    ldp q<load_lo_171>, q<load_hi_172>, [x3, #192] // @slothy:reads=[ntt_work_192]
    ldp q<load_lo_173>, q<load_hi_174>, [x3, #224] // @slothy:reads=[ntt_work_224]
    ldp q<load_lo_175>, q<load_hi_176>, [x8, #192]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #224]
    mul v<mul_179>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_180>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    sub v<sub_182>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    mul v<mul_183>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_184>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    add v<add_185>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    sub v<sub_186>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    mul v<mul_187>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_188>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_187>.4s, v<sqrdmulh_188>.4s, v28.4s
    add v<add_189>.4s, v<add_181>.4s, v<mul_187>.4s
    sub v<sub_190>.4s, v<add_181>.4s, v<mul_187>.4s
    ldr q<twiddle_pairs_191>, [x4, #256]
    mul v<mul_192>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_193>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<sub_182>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<sub_182>.4s, v<mul_192>.4s
    zip1 v<zip1_196>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_197>.4s, v<add_189>.4s, v<sub_190>.4s
    zip1 v<zip1_198>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_199>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_200>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip2 v<zip2_201>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip1 v<zip1_202>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    zip2 v<zip2_203>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    ldp q<load_lo_204>, q<load_hi_205>, [x5, #96]
    mul v<mul_206>.4s, v<zip1_202>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<zip1_202>.4s, v<load_hi_205>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v28.4s
    add v<add_208>.4s, v<zip1_200>.4s, v<mul_206>.4s
    sub v<sub_209>.4s, v<zip1_200>.4s, v<mul_206>.4s
    mul v<mul_210>.4s, v<zip2_203>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<zip2_203>.4s, v<load_hi_205>.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    add v<add_212>.4s, v<zip2_201>.4s, v<mul_210>.4s
    sub v<sub_213>.4s, v<zip2_201>.4s, v<mul_210>.4s
    ldp q<load_lo_214>, q<load_hi_215>, [x5, #704]
    mul v<mul_216>.4s, v<add_212>.4s, v<load_lo_214>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_212>.4s, v<load_hi_215>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_208>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_208>.4s, v<mul_216>.4s
    ldp q<load_lo_220>, q<load_hi_221>, [x5, #736]
    mul v<mul_222>.4s, v<sub_213>.4s, v<load_lo_220>.4s
    sqrdmulh v<sqrdmulh_223>.4s, v<sub_213>.4s, v<load_hi_221>.4s
    mls v<mul_222>.4s, v<sqrdmulh_223>.4s, v28.4s
    add v<add_224>.4s, v<sub_209>.4s, v<mul_222>.4s
    sub v<sub_225>.4s, v<sub_209>.4s, v<mul_222>.4s
    mul v<mul_226>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_227>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v28.4s
    add v<add_228>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    sub v<sub_229>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    mul v<mul_230>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_231>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    add v<add_232>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    sub v<sub_233>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    mul v<mul_234>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_235>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_234>.4s, v<sqrdmulh_235>.4s, v28.4s
    add v<add_236>.4s, v<add_228>.4s, v<mul_234>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<mul_234>.4s
    mul v<mul_238>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_239>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_238>.4s, v<sqrdmulh_239>.4s, v28.4s
    add v<add_240>.4s, v<sub_229>.4s, v<mul_238>.4s
    sub v<sub_241>.4s, v<sub_229>.4s, v<mul_238>.4s
    zip1 v<zip1_242>.4s, v<add_236>.4s, v<sub_237>.4s
    zip2 v<zip2_243>.4s, v<add_236>.4s, v<sub_237>.4s
    zip1 v<zip1_244>.4s, v<add_240>.4s, v<sub_241>.4s
    zip2 v<zip2_245>.4s, v<add_240>.4s, v<sub_241>.4s
    zip1 v<zip1_246>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip2 v<zip2_247>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip1 v<zip1_248>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    zip2 v<zip2_249>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    mul v<mul_250>.4s, v<zip1_248>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<zip1_248>.4s, v<load_hi_205>.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    add v<add_252>.4s, v<zip1_246>.4s, v<mul_250>.4s
    sub v<sub_253>.4s, v<zip1_246>.4s, v<mul_250>.4s
    mul v<mul_254>.4s, v<zip2_249>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_255>.4s, v<zip2_249>.4s, v<load_hi_205>.4s
    mls v<mul_254>.4s, v<sqrdmulh_255>.4s, v28.4s
    add v<add_256>.4s, v<zip2_247>.4s, v<mul_254>.4s
    sub v<sub_257>.4s, v<zip2_247>.4s, v<mul_254>.4s
    mul v<mul_258>.4s, v<add_256>.4s, v<load_lo_214>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<add_256>.4s, v<load_hi_215>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    add v<add_260>.4s, v<add_252>.4s, v<mul_258>.4s
    sub v<sub_261>.4s, v<add_252>.4s, v<mul_258>.4s
    mul v<mul_262>.4s, v<sub_257>.4s, v<load_lo_220>.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_257>.4s, v<load_hi_221>.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    add v<add_264>.4s, v<sub_253>.4s, v<mul_262>.4s
    sub v<sub_265>.4s, v<sub_253>.4s, v<mul_262>.4s
    sqdmulh v<sqdmulh_266>.4s, v<add_218>.4s, v<add_260>.4s
    mul v<mul_267>.4s, v<add_260>.4s, v29.4s
    mul v<mul_268>.4s, v<mul_267>.4s, v<add_218>.4s
    sqdmulh v<sqdmulh_269>.4s, v<mul_268>.4s, v28.4s
    sub v<sub_270>.4s, v<sqdmulh_266>.4s, v<sqdmulh_269>.4s
    sshr v<montgomery_product_271>.4s, v<sub_270>.4s, #1
    sqdmulh v<sqdmulh_272>.4s, v<sub_219>.4s, v<sub_261>.4s
    mul v<mul_273>.4s, v<sub_261>.4s, v29.4s
    mul v<mul_274>.4s, v<mul_273>.4s, v<sub_219>.4s
    sqdmulh v<sqdmulh_275>.4s, v<mul_274>.4s, v28.4s
    sub v<sub_276>.4s, v<sqdmulh_272>.4s, v<sqdmulh_275>.4s
    sshr v<montgomery_product_277>.4s, v<sub_276>.4s, #1
    sqdmulh v<sqdmulh_278>.4s, v<add_224>.4s, v<add_264>.4s
    mul v<mul_279>.4s, v<add_264>.4s, v29.4s
    mul v<mul_280>.4s, v<mul_279>.4s, v<add_224>.4s
    sqdmulh v<sqdmulh_281>.4s, v<mul_280>.4s, v28.4s
    sub v<sub_282>.4s, v<sqdmulh_278>.4s, v<sqdmulh_281>.4s
    sshr v<montgomery_product_283>.4s, v<sub_282>.4s, #1
    sqdmulh v<sqdmulh_284>.4s, v<sub_225>.4s, v<sub_265>.4s
    mul v<mul_285>.4s, v<sub_265>.4s, v29.4s
    mul v<mul_286>.4s, v<mul_285>.4s, v<sub_225>.4s
    sqdmulh v<sqdmulh_287>.4s, v<mul_286>.4s, v28.4s
    sub v<sub_288>.4s, v<sqdmulh_284>.4s, v<sqdmulh_287>.4s
    sshr v<montgomery_product_289>.4s, v<sub_288>.4s, #1
    ldp q<load_lo_290>, q<load_hi_291>, [x7, #704]
    add v<add_292>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    sub v<sub_293>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v<load_lo_290>.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v<load_hi_291>.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    ldp q<load_lo_296>, q<load_hi_297>, [x7, #736]
    add v<add_298>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    sub v<sub_299>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    mul v<mul_300>.4s, v<sub_299>.4s, v<load_lo_296>.4s
    sqrdmulh v<sqrdmulh_301>.4s, v<sub_299>.4s, v<load_hi_297>.4s
    mls v<mul_300>.4s, v<sqrdmulh_301>.4s, v28.4s
    ldp q<load_lo_302>, q<load_hi_303>, [x7, #96]
    add v<add_304>.4s, v<add_292>.4s, v<add_298>.4s
    sub v<sub_305>.4s, v<add_292>.4s, v<add_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<load_hi_303>.4s
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    add v<add_308>.4s, v<mul_294>.4s, v<mul_300>.4s
    sub v<sub_309>.4s, v<mul_294>.4s, v<mul_300>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<load_hi_303>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    zip1 v<zip1_312>.4s, v<add_304>.4s, v<add_308>.4s
    zip2 v<zip2_313>.4s, v<add_304>.4s, v<add_308>.4s
    zip1 v<zip1_314>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip2 v<zip2_315>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip1 v<zip1_316>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip2 v<zip2_317>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip1 v<zip1_318>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    zip2 v<zip2_319>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    add v<add_320>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    sub v<sub_321>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    mul v<mul_322>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_323>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_322>.4s, v<sqrdmulh_323>.4s, v28.4s
    ldr q<twiddle_pairs_324>, [x6, #256]
    add v<add_325>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    sub v<sub_326>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    mul v<mul_327>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[0]
    sqrdmulh v<sqrdmulh_328>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[1]
    mls v<mul_327>.4s, v<sqrdmulh_328>.4s, v28.4s
    add v<add_329>.4s, v<add_320>.4s, v<add_325>.4s
    sub v<sub_330>.4s, v<add_320>.4s, v<add_325>.4s
    mul v<mul_331>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_332>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_331>.4s, v<sqrdmulh_332>.4s, v28.4s
    add v<add_333>.4s, v<mul_322>.4s, v<mul_327>.4s
    sub v<sub_334>.4s, v<mul_322>.4s, v<mul_327>.4s
    mul v<mul_335>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_336>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_335>.4s, v<sqrdmulh_336>.4s, v28.4s
    stp q<add_329>, q<add_333>, [x3, #192] // @slothy:writes=[ntt_work_192]
    stp q<mul_331>, q<mul_335>, [x3, #224] // @slothy:writes=[ntt_work_224]
slothy_zone9_end:

    // Fused low layers and products at byte 256.
slothy_zone10_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #256] // @slothy:reads=[ntt_work_256]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #288] // @slothy:reads=[ntt_work_288]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #256]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #288]
    ldr q<twiddle_pairs_9>, [x4, #112]
    mul v<mul_10>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    mul v<mul_14>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    add v<add_16>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    sub v<sub_17>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    ldr q<twiddle_pairs_18>, [x4, #256]
    mul v<mul_19>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_20>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_12>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_12>.4s, v<mul_19>.4s
    ldr q<twiddle_pairs_23>, [x4, #272]
    mul v<mul_24>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v28.4s
    add v<add_26>.4s, v<sub_13>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<sub_13>.4s, v<mul_24>.4s
    zip1 v<zip1_28>.4s, v<add_21>.4s, v<sub_22>.4s
    zip2 v<zip2_29>.4s, v<add_21>.4s, v<sub_22>.4s
    zip1 v<zip1_30>.4s, v<add_26>.4s, v<sub_27>.4s
    zip2 v<zip2_31>.4s, v<add_26>.4s, v<sub_27>.4s
    zip1 v<zip1_32>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip2 v<zip2_33>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip1 v<zip1_34>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    zip2 v<zip2_35>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    ldp q<load_lo_36>, q<load_hi_37>, [x5, #128]
    mul v<mul_38>.4s, v<zip1_34>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<zip1_34>.4s, v<load_hi_37>.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    add v<add_40>.4s, v<zip1_32>.4s, v<mul_38>.4s
    sub v<sub_41>.4s, v<zip1_32>.4s, v<mul_38>.4s
    mul v<mul_42>.4s, v<zip2_35>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<zip2_35>.4s, v<load_hi_37>.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    add v<add_44>.4s, v<zip2_33>.4s, v<mul_42>.4s
    sub v<sub_45>.4s, v<zip2_33>.4s, v<mul_42>.4s
    ldp q<load_lo_46>, q<load_hi_47>, [x5, #768]
    mul v<mul_48>.4s, v<add_44>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<add_44>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    add v<add_50>.4s, v<add_40>.4s, v<mul_48>.4s
    sub v<sub_51>.4s, v<add_40>.4s, v<mul_48>.4s
    ldp q<load_lo_52>, q<load_hi_53>, [x5, #800]
    mul v<mul_54>.4s, v<sub_45>.4s, v<load_lo_52>.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_45>.4s, v<load_hi_53>.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    add v<add_56>.4s, v<sub_41>.4s, v<mul_54>.4s
    sub v<sub_57>.4s, v<sub_41>.4s, v<mul_54>.4s
    mul v<mul_58>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    mul v<mul_66>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_60>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<mul_66>.4s
    mul v<mul_70>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_61>.4s, v<mul_70>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<mul_70>.4s
    zip1 v<zip1_74>.4s, v<add_68>.4s, v<sub_69>.4s
    zip2 v<zip2_75>.4s, v<add_68>.4s, v<sub_69>.4s
    zip1 v<zip1_76>.4s, v<add_72>.4s, v<sub_73>.4s
    zip2 v<zip2_77>.4s, v<add_72>.4s, v<sub_73>.4s
    zip1 v<zip1_78>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip2 v<zip2_79>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip1 v<zip1_80>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    zip2 v<zip2_81>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    mul v<mul_82>.4s, v<zip1_80>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_83>.4s, v<zip1_80>.4s, v<load_hi_37>.4s
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<zip1_78>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<zip1_78>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<zip2_81>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<zip2_81>.4s, v<load_hi_37>.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<zip2_79>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<zip2_79>.4s, v<mul_86>.4s
    mul v<mul_90>.4s, v<add_88>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_91>.4s, v<add_88>.4s, v<load_hi_47>.4s
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<add_84>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<add_84>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<sub_89>.4s, v<load_lo_52>.4s
    sqrdmulh v<sqrdmulh_95>.4s, v<sub_89>.4s, v<load_hi_53>.4s
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<sub_85>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<sub_85>.4s, v<mul_94>.4s
    sqdmulh v<sqdmulh_98>.4s, v<add_50>.4s, v<add_92>.4s
    mul v<mul_99>.4s, v<add_92>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<add_50>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    sub v<sub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sshr v<montgomery_product_103>.4s, v<sub_102>.4s, #1
    sqdmulh v<sqdmulh_104>.4s, v<sub_51>.4s, v<sub_93>.4s
    mul v<mul_105>.4s, v<sub_93>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    sqdmulh v<sqdmulh_110>.4s, v<add_56>.4s, v<add_96>.4s
    mul v<mul_111>.4s, v<add_96>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<add_56>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    sub v<sub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sshr v<montgomery_product_115>.4s, v<sub_114>.4s, #1
    sqdmulh v<sqdmulh_116>.4s, v<sub_57>.4s, v<sub_97>.4s
    mul v<mul_117>.4s, v<sub_97>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_57>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    sub v<sub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sshr v<montgomery_product_121>.4s, v<sub_120>.4s, #1
    ldp q<load_lo_122>, q<load_hi_123>, [x7, #768]
    add v<add_124>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    sub v<sub_125>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    mul v<mul_126>.4s, v<sub_125>.4s, v<load_lo_122>.4s
    sqrdmulh v<sqrdmulh_127>.4s, v<sub_125>.4s, v<load_hi_123>.4s
    mls v<mul_126>.4s, v<sqrdmulh_127>.4s, v28.4s
    ldp q<load_lo_128>, q<load_hi_129>, [x7, #800]
    add v<add_130>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    sub v<sub_131>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    mul v<mul_132>.4s, v<sub_131>.4s, v<load_lo_128>.4s
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<load_hi_129>.4s
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldp q<load_lo_134>, q<load_hi_135>, [x7, #128]
    add v<add_136>.4s, v<add_124>.4s, v<add_130>.4s
    sub v<sub_137>.4s, v<add_124>.4s, v<add_130>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    add v<add_140>.4s, v<mul_126>.4s, v<mul_132>.4s
    sub v<sub_141>.4s, v<mul_126>.4s, v<mul_132>.4s
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    zip1 v<zip1_144>.4s, v<add_136>.4s, v<add_140>.4s
    zip2 v<zip2_145>.4s, v<add_136>.4s, v<add_140>.4s
    zip1 v<zip1_146>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip2 v<zip2_147>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip1 v<zip1_148>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip2 v<zip2_149>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip1 v<zip1_150>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    zip2 v<zip2_151>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    ldr q<twiddle_pairs_152>, [x6, #256]
    add v<add_153>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    sub v<sub_154>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[2]
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[3]
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    ldr q<twiddle_pairs_157>, [x6, #272]
    add v<add_158>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    sub v<sub_159>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    mul v<mul_160>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_161>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_160>.4s, v<sqrdmulh_161>.4s, v28.4s
    ldr q<twiddle_pairs_162>, [x6, #112]
    add v<add_163>.4s, v<add_153>.4s, v<add_158>.4s
    sub v<sub_164>.4s, v<add_153>.4s, v<add_158>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<mul_155>.4s, v<mul_160>.4s
    sub v<sub_168>.4s, v<mul_155>.4s, v<mul_160>.4s
    mul v<mul_169>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_170>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_169>.4s, v<sqrdmulh_170>.4s, v28.4s
    stp q<add_163>, q<add_167>, [x3, #256] // @slothy:writes=[ntt_work_256]
    stp q<mul_165>, q<mul_169>, [x3, #288] // @slothy:writes=[ntt_work_288]
    ldp q<load_lo_171>, q<load_hi_172>, [x3, #320] // @slothy:reads=[ntt_work_320]
    ldp q<load_lo_173>, q<load_hi_174>, [x3, #352] // @slothy:reads=[ntt_work_352]
    ldp q<load_lo_175>, q<load_hi_176>, [x8, #320]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #352]
    mul v<mul_179>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_180>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    sub v<sub_182>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    mul v<mul_183>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_184>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    add v<add_185>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    sub v<sub_186>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    mul v<mul_187>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_188>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_187>.4s, v<sqrdmulh_188>.4s, v28.4s
    add v<add_189>.4s, v<add_181>.4s, v<mul_187>.4s
    sub v<sub_190>.4s, v<add_181>.4s, v<mul_187>.4s
    ldr q<twiddle_pairs_191>, [x4, #288]
    mul v<mul_192>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_193>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<sub_182>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<sub_182>.4s, v<mul_192>.4s
    zip1 v<zip1_196>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_197>.4s, v<add_189>.4s, v<sub_190>.4s
    zip1 v<zip1_198>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_199>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_200>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip2 v<zip2_201>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip1 v<zip1_202>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    zip2 v<zip2_203>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    ldp q<load_lo_204>, q<load_hi_205>, [x5, #160]
    mul v<mul_206>.4s, v<zip1_202>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<zip1_202>.4s, v<load_hi_205>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v28.4s
    add v<add_208>.4s, v<zip1_200>.4s, v<mul_206>.4s
    sub v<sub_209>.4s, v<zip1_200>.4s, v<mul_206>.4s
    mul v<mul_210>.4s, v<zip2_203>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<zip2_203>.4s, v<load_hi_205>.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    add v<add_212>.4s, v<zip2_201>.4s, v<mul_210>.4s
    sub v<sub_213>.4s, v<zip2_201>.4s, v<mul_210>.4s
    ldp q<load_lo_214>, q<load_hi_215>, [x5, #832]
    mul v<mul_216>.4s, v<add_212>.4s, v<load_lo_214>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_212>.4s, v<load_hi_215>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_208>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_208>.4s, v<mul_216>.4s
    ldp q<load_lo_220>, q<load_hi_221>, [x5, #864]
    mul v<mul_222>.4s, v<sub_213>.4s, v<load_lo_220>.4s
    sqrdmulh v<sqrdmulh_223>.4s, v<sub_213>.4s, v<load_hi_221>.4s
    mls v<mul_222>.4s, v<sqrdmulh_223>.4s, v28.4s
    add v<add_224>.4s, v<sub_209>.4s, v<mul_222>.4s
    sub v<sub_225>.4s, v<sub_209>.4s, v<mul_222>.4s
    mul v<mul_226>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_227>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v28.4s
    add v<add_228>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    sub v<sub_229>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    mul v<mul_230>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_231>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    add v<add_232>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    sub v<sub_233>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    mul v<mul_234>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_235>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_234>.4s, v<sqrdmulh_235>.4s, v28.4s
    add v<add_236>.4s, v<add_228>.4s, v<mul_234>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<mul_234>.4s
    mul v<mul_238>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_239>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_238>.4s, v<sqrdmulh_239>.4s, v28.4s
    add v<add_240>.4s, v<sub_229>.4s, v<mul_238>.4s
    sub v<sub_241>.4s, v<sub_229>.4s, v<mul_238>.4s
    zip1 v<zip1_242>.4s, v<add_236>.4s, v<sub_237>.4s
    zip2 v<zip2_243>.4s, v<add_236>.4s, v<sub_237>.4s
    zip1 v<zip1_244>.4s, v<add_240>.4s, v<sub_241>.4s
    zip2 v<zip2_245>.4s, v<add_240>.4s, v<sub_241>.4s
    zip1 v<zip1_246>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip2 v<zip2_247>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip1 v<zip1_248>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    zip2 v<zip2_249>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    mul v<mul_250>.4s, v<zip1_248>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<zip1_248>.4s, v<load_hi_205>.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    add v<add_252>.4s, v<zip1_246>.4s, v<mul_250>.4s
    sub v<sub_253>.4s, v<zip1_246>.4s, v<mul_250>.4s
    mul v<mul_254>.4s, v<zip2_249>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_255>.4s, v<zip2_249>.4s, v<load_hi_205>.4s
    mls v<mul_254>.4s, v<sqrdmulh_255>.4s, v28.4s
    add v<add_256>.4s, v<zip2_247>.4s, v<mul_254>.4s
    sub v<sub_257>.4s, v<zip2_247>.4s, v<mul_254>.4s
    mul v<mul_258>.4s, v<add_256>.4s, v<load_lo_214>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<add_256>.4s, v<load_hi_215>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    add v<add_260>.4s, v<add_252>.4s, v<mul_258>.4s
    sub v<sub_261>.4s, v<add_252>.4s, v<mul_258>.4s
    mul v<mul_262>.4s, v<sub_257>.4s, v<load_lo_220>.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_257>.4s, v<load_hi_221>.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    add v<add_264>.4s, v<sub_253>.4s, v<mul_262>.4s
    sub v<sub_265>.4s, v<sub_253>.4s, v<mul_262>.4s
    sqdmulh v<sqdmulh_266>.4s, v<add_218>.4s, v<add_260>.4s
    mul v<mul_267>.4s, v<add_260>.4s, v29.4s
    mul v<mul_268>.4s, v<mul_267>.4s, v<add_218>.4s
    sqdmulh v<sqdmulh_269>.4s, v<mul_268>.4s, v28.4s
    sub v<sub_270>.4s, v<sqdmulh_266>.4s, v<sqdmulh_269>.4s
    sshr v<montgomery_product_271>.4s, v<sub_270>.4s, #1
    sqdmulh v<sqdmulh_272>.4s, v<sub_219>.4s, v<sub_261>.4s
    mul v<mul_273>.4s, v<sub_261>.4s, v29.4s
    mul v<mul_274>.4s, v<mul_273>.4s, v<sub_219>.4s
    sqdmulh v<sqdmulh_275>.4s, v<mul_274>.4s, v28.4s
    sub v<sub_276>.4s, v<sqdmulh_272>.4s, v<sqdmulh_275>.4s
    sshr v<montgomery_product_277>.4s, v<sub_276>.4s, #1
    sqdmulh v<sqdmulh_278>.4s, v<add_224>.4s, v<add_264>.4s
    mul v<mul_279>.4s, v<add_264>.4s, v29.4s
    mul v<mul_280>.4s, v<mul_279>.4s, v<add_224>.4s
    sqdmulh v<sqdmulh_281>.4s, v<mul_280>.4s, v28.4s
    sub v<sub_282>.4s, v<sqdmulh_278>.4s, v<sqdmulh_281>.4s
    sshr v<montgomery_product_283>.4s, v<sub_282>.4s, #1
    sqdmulh v<sqdmulh_284>.4s, v<sub_225>.4s, v<sub_265>.4s
    mul v<mul_285>.4s, v<sub_265>.4s, v29.4s
    mul v<mul_286>.4s, v<mul_285>.4s, v<sub_225>.4s
    sqdmulh v<sqdmulh_287>.4s, v<mul_286>.4s, v28.4s
    sub v<sub_288>.4s, v<sqdmulh_284>.4s, v<sqdmulh_287>.4s
    sshr v<montgomery_product_289>.4s, v<sub_288>.4s, #1
    ldp q<load_lo_290>, q<load_hi_291>, [x7, #832]
    add v<add_292>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    sub v<sub_293>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v<load_lo_290>.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v<load_hi_291>.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    ldp q<load_lo_296>, q<load_hi_297>, [x7, #864]
    add v<add_298>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    sub v<sub_299>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    mul v<mul_300>.4s, v<sub_299>.4s, v<load_lo_296>.4s
    sqrdmulh v<sqrdmulh_301>.4s, v<sub_299>.4s, v<load_hi_297>.4s
    mls v<mul_300>.4s, v<sqrdmulh_301>.4s, v28.4s
    ldp q<load_lo_302>, q<load_hi_303>, [x7, #160]
    add v<add_304>.4s, v<add_292>.4s, v<add_298>.4s
    sub v<sub_305>.4s, v<add_292>.4s, v<add_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<load_hi_303>.4s
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    add v<add_308>.4s, v<mul_294>.4s, v<mul_300>.4s
    sub v<sub_309>.4s, v<mul_294>.4s, v<mul_300>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<load_hi_303>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    zip1 v<zip1_312>.4s, v<add_304>.4s, v<add_308>.4s
    zip2 v<zip2_313>.4s, v<add_304>.4s, v<add_308>.4s
    zip1 v<zip1_314>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip2 v<zip2_315>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip1 v<zip1_316>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip2 v<zip2_317>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip1 v<zip1_318>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    zip2 v<zip2_319>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    add v<add_320>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    sub v<sub_321>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    mul v<mul_322>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_323>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_322>.4s, v<sqrdmulh_323>.4s, v28.4s
    ldr q<twiddle_pairs_324>, [x6, #288]
    add v<add_325>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    sub v<sub_326>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    mul v<mul_327>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[0]
    sqrdmulh v<sqrdmulh_328>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[1]
    mls v<mul_327>.4s, v<sqrdmulh_328>.4s, v28.4s
    add v<add_329>.4s, v<add_320>.4s, v<add_325>.4s
    sub v<sub_330>.4s, v<add_320>.4s, v<add_325>.4s
    mul v<mul_331>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_332>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_331>.4s, v<sqrdmulh_332>.4s, v28.4s
    add v<add_333>.4s, v<mul_322>.4s, v<mul_327>.4s
    sub v<sub_334>.4s, v<mul_322>.4s, v<mul_327>.4s
    mul v<mul_335>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_336>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_335>.4s, v<sqrdmulh_336>.4s, v28.4s
    stp q<add_329>, q<add_333>, [x3, #320] // @slothy:writes=[ntt_work_320]
    stp q<mul_331>, q<mul_335>, [x3, #352] // @slothy:writes=[ntt_work_352]
slothy_zone10_end:

    // Fused low layers and products at byte 384.
slothy_zone11_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #384] // @slothy:reads=[ntt_work_384]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #416] // @slothy:reads=[ntt_work_416]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #384]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #416]
    ldr q<twiddle_pairs_9>, [x4, #128]
    mul v<mul_10>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    mul v<mul_14>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    add v<add_16>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    sub v<sub_17>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    ldr q<twiddle_pairs_18>, [x4, #288]
    mul v<mul_19>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_20>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_12>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_12>.4s, v<mul_19>.4s
    ldr q<twiddle_pairs_23>, [x4, #304]
    mul v<mul_24>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v28.4s
    add v<add_26>.4s, v<sub_13>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<sub_13>.4s, v<mul_24>.4s
    zip1 v<zip1_28>.4s, v<add_21>.4s, v<sub_22>.4s
    zip2 v<zip2_29>.4s, v<add_21>.4s, v<sub_22>.4s
    zip1 v<zip1_30>.4s, v<add_26>.4s, v<sub_27>.4s
    zip2 v<zip2_31>.4s, v<add_26>.4s, v<sub_27>.4s
    zip1 v<zip1_32>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip2 v<zip2_33>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip1 v<zip1_34>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    zip2 v<zip2_35>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    ldp q<load_lo_36>, q<load_hi_37>, [x5, #192]
    mul v<mul_38>.4s, v<zip1_34>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<zip1_34>.4s, v<load_hi_37>.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    add v<add_40>.4s, v<zip1_32>.4s, v<mul_38>.4s
    sub v<sub_41>.4s, v<zip1_32>.4s, v<mul_38>.4s
    mul v<mul_42>.4s, v<zip2_35>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<zip2_35>.4s, v<load_hi_37>.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    add v<add_44>.4s, v<zip2_33>.4s, v<mul_42>.4s
    sub v<sub_45>.4s, v<zip2_33>.4s, v<mul_42>.4s
    ldp q<load_lo_46>, q<load_hi_47>, [x5, #896]
    mul v<mul_48>.4s, v<add_44>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<add_44>.4s, v<load_hi_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    add v<add_50>.4s, v<add_40>.4s, v<mul_48>.4s
    sub v<sub_51>.4s, v<add_40>.4s, v<mul_48>.4s
    ldp q<load_lo_52>, q<load_hi_53>, [x5, #928]
    mul v<mul_54>.4s, v<sub_45>.4s, v<load_lo_52>.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_45>.4s, v<load_hi_53>.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    add v<add_56>.4s, v<sub_41>.4s, v<mul_54>.4s
    sub v<sub_57>.4s, v<sub_41>.4s, v<mul_54>.4s
    mul v<mul_58>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    mul v<mul_66>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_60>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<mul_66>.4s
    mul v<mul_70>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_61>.4s, v<mul_70>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<mul_70>.4s
    zip1 v<zip1_74>.4s, v<add_68>.4s, v<sub_69>.4s
    zip2 v<zip2_75>.4s, v<add_68>.4s, v<sub_69>.4s
    zip1 v<zip1_76>.4s, v<add_72>.4s, v<sub_73>.4s
    zip2 v<zip2_77>.4s, v<add_72>.4s, v<sub_73>.4s
    zip1 v<zip1_78>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip2 v<zip2_79>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip1 v<zip1_80>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    zip2 v<zip2_81>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    mul v<mul_82>.4s, v<zip1_80>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_83>.4s, v<zip1_80>.4s, v<load_hi_37>.4s
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<zip1_78>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<zip1_78>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<zip2_81>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<zip2_81>.4s, v<load_hi_37>.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<zip2_79>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<zip2_79>.4s, v<mul_86>.4s
    mul v<mul_90>.4s, v<add_88>.4s, v<load_lo_46>.4s
    sqrdmulh v<sqrdmulh_91>.4s, v<add_88>.4s, v<load_hi_47>.4s
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<add_84>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<add_84>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<sub_89>.4s, v<load_lo_52>.4s
    sqrdmulh v<sqrdmulh_95>.4s, v<sub_89>.4s, v<load_hi_53>.4s
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<sub_85>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<sub_85>.4s, v<mul_94>.4s
    sqdmulh v<sqdmulh_98>.4s, v<add_50>.4s, v<add_92>.4s
    mul v<mul_99>.4s, v<add_92>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<add_50>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    sub v<sub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sshr v<montgomery_product_103>.4s, v<sub_102>.4s, #1
    sqdmulh v<sqdmulh_104>.4s, v<sub_51>.4s, v<sub_93>.4s
    mul v<mul_105>.4s, v<sub_93>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    sqdmulh v<sqdmulh_110>.4s, v<add_56>.4s, v<add_96>.4s
    mul v<mul_111>.4s, v<add_96>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<add_56>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    sub v<sub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sshr v<montgomery_product_115>.4s, v<sub_114>.4s, #1
    sqdmulh v<sqdmulh_116>.4s, v<sub_57>.4s, v<sub_97>.4s
    mul v<mul_117>.4s, v<sub_97>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_57>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    sub v<sub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sshr v<montgomery_product_121>.4s, v<sub_120>.4s, #1
    ldp q<load_lo_122>, q<load_hi_123>, [x7, #896]
    add v<add_124>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    sub v<sub_125>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    mul v<mul_126>.4s, v<sub_125>.4s, v<load_lo_122>.4s
    sqrdmulh v<sqrdmulh_127>.4s, v<sub_125>.4s, v<load_hi_123>.4s
    mls v<mul_126>.4s, v<sqrdmulh_127>.4s, v28.4s
    ldp q<load_lo_128>, q<load_hi_129>, [x7, #928]
    add v<add_130>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    sub v<sub_131>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    mul v<mul_132>.4s, v<sub_131>.4s, v<load_lo_128>.4s
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<load_hi_129>.4s
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldp q<load_lo_134>, q<load_hi_135>, [x7, #192]
    add v<add_136>.4s, v<add_124>.4s, v<add_130>.4s
    sub v<sub_137>.4s, v<add_124>.4s, v<add_130>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    add v<add_140>.4s, v<mul_126>.4s, v<mul_132>.4s
    sub v<sub_141>.4s, v<mul_126>.4s, v<mul_132>.4s
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    zip1 v<zip1_144>.4s, v<add_136>.4s, v<add_140>.4s
    zip2 v<zip2_145>.4s, v<add_136>.4s, v<add_140>.4s
    zip1 v<zip1_146>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip2 v<zip2_147>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip1 v<zip1_148>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip2 v<zip2_149>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip1 v<zip1_150>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    zip2 v<zip2_151>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    ldr q<twiddle_pairs_152>, [x6, #288]
    add v<add_153>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    sub v<sub_154>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[2]
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[3]
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    ldr q<twiddle_pairs_157>, [x6, #304]
    add v<add_158>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    sub v<sub_159>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    mul v<mul_160>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_161>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_160>.4s, v<sqrdmulh_161>.4s, v28.4s
    ldr q<twiddle_pairs_162>, [x6, #128]
    add v<add_163>.4s, v<add_153>.4s, v<add_158>.4s
    sub v<sub_164>.4s, v<add_153>.4s, v<add_158>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<mul_155>.4s, v<mul_160>.4s
    sub v<sub_168>.4s, v<mul_155>.4s, v<mul_160>.4s
    mul v<mul_169>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_170>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_169>.4s, v<sqrdmulh_170>.4s, v28.4s
    stp q<add_163>, q<add_167>, [x3, #384] // @slothy:writes=[ntt_work_384]
    stp q<mul_165>, q<mul_169>, [x3, #416] // @slothy:writes=[ntt_work_416]
    ldp q<load_lo_171>, q<load_hi_172>, [x3, #448] // @slothy:reads=[ntt_work_448]
    ldp q<load_lo_173>, q<load_hi_174>, [x3, #480] // @slothy:reads=[ntt_work_480]
    ldp q<load_lo_175>, q<load_hi_176>, [x8, #448]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #480]
    mul v<mul_179>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_180>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    sub v<sub_182>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    mul v<mul_183>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_184>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    add v<add_185>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    sub v<sub_186>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    mul v<mul_187>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_188>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_187>.4s, v<sqrdmulh_188>.4s, v28.4s
    add v<add_189>.4s, v<add_181>.4s, v<mul_187>.4s
    sub v<sub_190>.4s, v<add_181>.4s, v<mul_187>.4s
    ldr q<twiddle_pairs_191>, [x4, #320]
    mul v<mul_192>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_193>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<sub_182>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<sub_182>.4s, v<mul_192>.4s
    zip1 v<zip1_196>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_197>.4s, v<add_189>.4s, v<sub_190>.4s
    zip1 v<zip1_198>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_199>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_200>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip2 v<zip2_201>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip1 v<zip1_202>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    zip2 v<zip2_203>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    ldp q<load_lo_204>, q<load_hi_205>, [x5, #224]
    mul v<mul_206>.4s, v<zip1_202>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<zip1_202>.4s, v<load_hi_205>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v28.4s
    add v<add_208>.4s, v<zip1_200>.4s, v<mul_206>.4s
    sub v<sub_209>.4s, v<zip1_200>.4s, v<mul_206>.4s
    mul v<mul_210>.4s, v<zip2_203>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<zip2_203>.4s, v<load_hi_205>.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    add v<add_212>.4s, v<zip2_201>.4s, v<mul_210>.4s
    sub v<sub_213>.4s, v<zip2_201>.4s, v<mul_210>.4s
    ldp q<load_lo_214>, q<load_hi_215>, [x5, #960]
    mul v<mul_216>.4s, v<add_212>.4s, v<load_lo_214>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_212>.4s, v<load_hi_215>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_208>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_208>.4s, v<mul_216>.4s
    ldp q<load_lo_220>, q<load_hi_221>, [x5, #992]
    mul v<mul_222>.4s, v<sub_213>.4s, v<load_lo_220>.4s
    sqrdmulh v<sqrdmulh_223>.4s, v<sub_213>.4s, v<load_hi_221>.4s
    mls v<mul_222>.4s, v<sqrdmulh_223>.4s, v28.4s
    add v<add_224>.4s, v<sub_209>.4s, v<mul_222>.4s
    sub v<sub_225>.4s, v<sub_209>.4s, v<mul_222>.4s
    mul v<mul_226>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_227>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v28.4s
    add v<add_228>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    sub v<sub_229>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    mul v<mul_230>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_231>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    add v<add_232>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    sub v<sub_233>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    mul v<mul_234>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_235>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_234>.4s, v<sqrdmulh_235>.4s, v28.4s
    add v<add_236>.4s, v<add_228>.4s, v<mul_234>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<mul_234>.4s
    mul v<mul_238>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_239>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_238>.4s, v<sqrdmulh_239>.4s, v28.4s
    add v<add_240>.4s, v<sub_229>.4s, v<mul_238>.4s
    sub v<sub_241>.4s, v<sub_229>.4s, v<mul_238>.4s
    zip1 v<zip1_242>.4s, v<add_236>.4s, v<sub_237>.4s
    zip2 v<zip2_243>.4s, v<add_236>.4s, v<sub_237>.4s
    zip1 v<zip1_244>.4s, v<add_240>.4s, v<sub_241>.4s
    zip2 v<zip2_245>.4s, v<add_240>.4s, v<sub_241>.4s
    zip1 v<zip1_246>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip2 v<zip2_247>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip1 v<zip1_248>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    zip2 v<zip2_249>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    mul v<mul_250>.4s, v<zip1_248>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<zip1_248>.4s, v<load_hi_205>.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    add v<add_252>.4s, v<zip1_246>.4s, v<mul_250>.4s
    sub v<sub_253>.4s, v<zip1_246>.4s, v<mul_250>.4s
    mul v<mul_254>.4s, v<zip2_249>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_255>.4s, v<zip2_249>.4s, v<load_hi_205>.4s
    mls v<mul_254>.4s, v<sqrdmulh_255>.4s, v28.4s
    add v<add_256>.4s, v<zip2_247>.4s, v<mul_254>.4s
    sub v<sub_257>.4s, v<zip2_247>.4s, v<mul_254>.4s
    mul v<mul_258>.4s, v<add_256>.4s, v<load_lo_214>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<add_256>.4s, v<load_hi_215>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    add v<add_260>.4s, v<add_252>.4s, v<mul_258>.4s
    sub v<sub_261>.4s, v<add_252>.4s, v<mul_258>.4s
    mul v<mul_262>.4s, v<sub_257>.4s, v<load_lo_220>.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_257>.4s, v<load_hi_221>.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    add v<add_264>.4s, v<sub_253>.4s, v<mul_262>.4s
    sub v<sub_265>.4s, v<sub_253>.4s, v<mul_262>.4s
    sqdmulh v<sqdmulh_266>.4s, v<add_218>.4s, v<add_260>.4s
    mul v<mul_267>.4s, v<add_260>.4s, v29.4s
    mul v<mul_268>.4s, v<mul_267>.4s, v<add_218>.4s
    sqdmulh v<sqdmulh_269>.4s, v<mul_268>.4s, v28.4s
    sub v<sub_270>.4s, v<sqdmulh_266>.4s, v<sqdmulh_269>.4s
    sshr v<montgomery_product_271>.4s, v<sub_270>.4s, #1
    sqdmulh v<sqdmulh_272>.4s, v<sub_219>.4s, v<sub_261>.4s
    mul v<mul_273>.4s, v<sub_261>.4s, v29.4s
    mul v<mul_274>.4s, v<mul_273>.4s, v<sub_219>.4s
    sqdmulh v<sqdmulh_275>.4s, v<mul_274>.4s, v28.4s
    sub v<sub_276>.4s, v<sqdmulh_272>.4s, v<sqdmulh_275>.4s
    sshr v<montgomery_product_277>.4s, v<sub_276>.4s, #1
    sqdmulh v<sqdmulh_278>.4s, v<add_224>.4s, v<add_264>.4s
    mul v<mul_279>.4s, v<add_264>.4s, v29.4s
    mul v<mul_280>.4s, v<mul_279>.4s, v<add_224>.4s
    sqdmulh v<sqdmulh_281>.4s, v<mul_280>.4s, v28.4s
    sub v<sub_282>.4s, v<sqdmulh_278>.4s, v<sqdmulh_281>.4s
    sshr v<montgomery_product_283>.4s, v<sub_282>.4s, #1
    sqdmulh v<sqdmulh_284>.4s, v<sub_225>.4s, v<sub_265>.4s
    mul v<mul_285>.4s, v<sub_265>.4s, v29.4s
    mul v<mul_286>.4s, v<mul_285>.4s, v<sub_225>.4s
    sqdmulh v<sqdmulh_287>.4s, v<mul_286>.4s, v28.4s
    sub v<sub_288>.4s, v<sqdmulh_284>.4s, v<sqdmulh_287>.4s
    sshr v<montgomery_product_289>.4s, v<sub_288>.4s, #1
    ldp q<load_lo_290>, q<load_hi_291>, [x7, #960]
    add v<add_292>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    sub v<sub_293>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v<load_lo_290>.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v<load_hi_291>.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    ldp q<load_lo_296>, q<load_hi_297>, [x7, #992]
    add v<add_298>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    sub v<sub_299>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    mul v<mul_300>.4s, v<sub_299>.4s, v<load_lo_296>.4s
    sqrdmulh v<sqrdmulh_301>.4s, v<sub_299>.4s, v<load_hi_297>.4s
    mls v<mul_300>.4s, v<sqrdmulh_301>.4s, v28.4s
    ldp q<load_lo_302>, q<load_hi_303>, [x7, #224]
    add v<add_304>.4s, v<add_292>.4s, v<add_298>.4s
    sub v<sub_305>.4s, v<add_292>.4s, v<add_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<load_hi_303>.4s
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    add v<add_308>.4s, v<mul_294>.4s, v<mul_300>.4s
    sub v<sub_309>.4s, v<mul_294>.4s, v<mul_300>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<load_hi_303>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    zip1 v<zip1_312>.4s, v<add_304>.4s, v<add_308>.4s
    zip2 v<zip2_313>.4s, v<add_304>.4s, v<add_308>.4s
    zip1 v<zip1_314>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip2 v<zip2_315>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip1 v<zip1_316>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip2 v<zip2_317>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip1 v<zip1_318>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    zip2 v<zip2_319>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    add v<add_320>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    sub v<sub_321>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    mul v<mul_322>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_323>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_322>.4s, v<sqrdmulh_323>.4s, v28.4s
    ldr q<twiddle_pairs_324>, [x6, #320]
    add v<add_325>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    sub v<sub_326>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    mul v<mul_327>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[0]
    sqrdmulh v<sqrdmulh_328>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[1]
    mls v<mul_327>.4s, v<sqrdmulh_328>.4s, v28.4s
    add v<add_329>.4s, v<add_320>.4s, v<add_325>.4s
    sub v<sub_330>.4s, v<add_320>.4s, v<add_325>.4s
    mul v<mul_331>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_332>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_331>.4s, v<sqrdmulh_332>.4s, v28.4s
    add v<add_333>.4s, v<mul_322>.4s, v<mul_327>.4s
    sub v<sub_334>.4s, v<mul_322>.4s, v<mul_327>.4s
    mul v<mul_335>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_336>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_335>.4s, v<sqrdmulh_336>.4s, v28.4s
    stp q<add_329>, q<add_333>, [x3, #448] // @slothy:writes=[ntt_work_448]
    stp q<mul_331>, q<mul_335>, [x3, #480] // @slothy:writes=[ntt_work_480]
slothy_zone11_end:

    // Fused low layers and products at byte 512.
slothy_zone12_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #512] // @slothy:reads=[ntt_work_512]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #544] // @slothy:reads=[ntt_work_544]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #512]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #544]
    ldr q<twiddle_pairs_9>, [x4, #144]
    mul v<mul_10>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    mul v<mul_14>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    add v<add_16>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    sub v<sub_17>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    ldr q<twiddle_pairs_18>, [x4, #320]
    mul v<mul_19>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_20>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_12>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_12>.4s, v<mul_19>.4s
    ldr q<twiddle_pairs_23>, [x4, #336]
    mul v<mul_24>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v28.4s
    add v<add_26>.4s, v<sub_13>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<sub_13>.4s, v<mul_24>.4s
    zip1 v<zip1_28>.4s, v<add_21>.4s, v<sub_22>.4s
    zip2 v<zip2_29>.4s, v<add_21>.4s, v<sub_22>.4s
    zip1 v<zip1_30>.4s, v<add_26>.4s, v<sub_27>.4s
    zip2 v<zip2_31>.4s, v<add_26>.4s, v<sub_27>.4s
    zip1 v<zip1_32>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip2 v<zip2_33>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip1 v<zip1_34>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    zip2 v<zip2_35>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    ldp q<load_lo_36>, q<load_hi_37>, [x5, #256]
    mul v<mul_38>.4s, v<zip1_34>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<zip1_34>.4s, v<load_hi_37>.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    add v<add_40>.4s, v<zip1_32>.4s, v<mul_38>.4s
    sub v<sub_41>.4s, v<zip1_32>.4s, v<mul_38>.4s
    mul v<mul_42>.4s, v<zip2_35>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<zip2_35>.4s, v<load_hi_37>.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    add v<add_44>.4s, v<zip2_33>.4s, v<mul_42>.4s
    sub v<sub_45>.4s, v<zip2_33>.4s, v<mul_42>.4s
    ldr q<twiddle_46>, [x5, #1024]
    ldr q<quotient_factor_47>, [x5, #1040]
    mul v<mul_48>.4s, v<add_44>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<add_44>.4s, v<quotient_factor_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    add v<add_50>.4s, v<add_40>.4s, v<mul_48>.4s
    sub v<sub_51>.4s, v<add_40>.4s, v<mul_48>.4s
    ldr q<twiddle_52>, [x5, #1056]
    ldr q<quotient_factor_53>, [x5, #1072]
    mul v<mul_54>.4s, v<sub_45>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_45>.4s, v<quotient_factor_53>.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    add v<add_56>.4s, v<sub_41>.4s, v<mul_54>.4s
    sub v<sub_57>.4s, v<sub_41>.4s, v<mul_54>.4s
    mul v<mul_58>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    mul v<mul_66>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_60>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<mul_66>.4s
    mul v<mul_70>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_61>.4s, v<mul_70>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<mul_70>.4s
    zip1 v<zip1_74>.4s, v<add_68>.4s, v<sub_69>.4s
    zip2 v<zip2_75>.4s, v<add_68>.4s, v<sub_69>.4s
    zip1 v<zip1_76>.4s, v<add_72>.4s, v<sub_73>.4s
    zip2 v<zip2_77>.4s, v<add_72>.4s, v<sub_73>.4s
    zip1 v<zip1_78>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip2 v<zip2_79>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip1 v<zip1_80>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    zip2 v<zip2_81>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    mul v<mul_82>.4s, v<zip1_80>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_83>.4s, v<zip1_80>.4s, v<load_hi_37>.4s
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<zip1_78>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<zip1_78>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<zip2_81>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<zip2_81>.4s, v<load_hi_37>.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<zip2_79>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<zip2_79>.4s, v<mul_86>.4s
    mul v<mul_90>.4s, v<add_88>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_91>.4s, v<add_88>.4s, v<quotient_factor_47>.4s
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<add_84>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<add_84>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<sub_89>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_95>.4s, v<sub_89>.4s, v<quotient_factor_53>.4s
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<sub_85>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<sub_85>.4s, v<mul_94>.4s
    sqdmulh v<sqdmulh_98>.4s, v<add_50>.4s, v<add_92>.4s
    mul v<mul_99>.4s, v<add_92>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<add_50>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    sub v<sub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sshr v<montgomery_product_103>.4s, v<sub_102>.4s, #1
    sqdmulh v<sqdmulh_104>.4s, v<sub_51>.4s, v<sub_93>.4s
    mul v<mul_105>.4s, v<sub_93>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    sqdmulh v<sqdmulh_110>.4s, v<add_56>.4s, v<add_96>.4s
    mul v<mul_111>.4s, v<add_96>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<add_56>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    sub v<sub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sshr v<montgomery_product_115>.4s, v<sub_114>.4s, #1
    sqdmulh v<sqdmulh_116>.4s, v<sub_57>.4s, v<sub_97>.4s
    mul v<mul_117>.4s, v<sub_97>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_57>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    sub v<sub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sshr v<montgomery_product_121>.4s, v<sub_120>.4s, #1
    ldr q<twiddle_122>, [x7, #1024]
    ldr q<quotient_factor_123>, [x7, #1040]
    add v<add_124>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    sub v<sub_125>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    mul v<mul_126>.4s, v<sub_125>.4s, v<twiddle_122>.4s
    sqrdmulh v<sqrdmulh_127>.4s, v<sub_125>.4s, v<quotient_factor_123>.4s
    mls v<mul_126>.4s, v<sqrdmulh_127>.4s, v28.4s
    ldr q<twiddle_128>, [x7, #1056]
    ldr q<quotient_factor_129>, [x7, #1072]
    add v<add_130>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    sub v<sub_131>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    mul v<mul_132>.4s, v<sub_131>.4s, v<twiddle_128>.4s
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<quotient_factor_129>.4s
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldp q<load_lo_134>, q<load_hi_135>, [x7, #256]
    add v<add_136>.4s, v<add_124>.4s, v<add_130>.4s
    sub v<sub_137>.4s, v<add_124>.4s, v<add_130>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    add v<add_140>.4s, v<mul_126>.4s, v<mul_132>.4s
    sub v<sub_141>.4s, v<mul_126>.4s, v<mul_132>.4s
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    zip1 v<zip1_144>.4s, v<add_136>.4s, v<add_140>.4s
    zip2 v<zip2_145>.4s, v<add_136>.4s, v<add_140>.4s
    zip1 v<zip1_146>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip2 v<zip2_147>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip1 v<zip1_148>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip2 v<zip2_149>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip1 v<zip1_150>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    zip2 v<zip2_151>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    ldr q<twiddle_pairs_152>, [x6, #320]
    add v<add_153>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    sub v<sub_154>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[2]
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[3]
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    ldr q<twiddle_pairs_157>, [x6, #336]
    add v<add_158>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    sub v<sub_159>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    mul v<mul_160>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_161>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_160>.4s, v<sqrdmulh_161>.4s, v28.4s
    ldr q<twiddle_pairs_162>, [x6, #144]
    add v<add_163>.4s, v<add_153>.4s, v<add_158>.4s
    sub v<sub_164>.4s, v<add_153>.4s, v<add_158>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<mul_155>.4s, v<mul_160>.4s
    sub v<sub_168>.4s, v<mul_155>.4s, v<mul_160>.4s
    mul v<mul_169>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_170>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_169>.4s, v<sqrdmulh_170>.4s, v28.4s
    stp q<add_163>, q<add_167>, [x3, #512] // @slothy:writes=[ntt_work_512]
    stp q<mul_165>, q<mul_169>, [x3, #544] // @slothy:writes=[ntt_work_544]
    ldp q<load_lo_171>, q<load_hi_172>, [x3, #576] // @slothy:reads=[ntt_work_576]
    ldp q<load_lo_173>, q<load_hi_174>, [x3, #608] // @slothy:reads=[ntt_work_608]
    ldp q<load_lo_175>, q<load_hi_176>, [x8, #576]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #608]
    mul v<mul_179>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_180>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    sub v<sub_182>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    mul v<mul_183>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_184>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    add v<add_185>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    sub v<sub_186>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    mul v<mul_187>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_188>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_187>.4s, v<sqrdmulh_188>.4s, v28.4s
    add v<add_189>.4s, v<add_181>.4s, v<mul_187>.4s
    sub v<sub_190>.4s, v<add_181>.4s, v<mul_187>.4s
    ldr q<twiddle_pairs_191>, [x4, #352]
    mul v<mul_192>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_193>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<sub_182>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<sub_182>.4s, v<mul_192>.4s
    zip1 v<zip1_196>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_197>.4s, v<add_189>.4s, v<sub_190>.4s
    zip1 v<zip1_198>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_199>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_200>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip2 v<zip2_201>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip1 v<zip1_202>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    zip2 v<zip2_203>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    ldp q<load_lo_204>, q<load_hi_205>, [x5, #288]
    mul v<mul_206>.4s, v<zip1_202>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<zip1_202>.4s, v<load_hi_205>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v28.4s
    add v<add_208>.4s, v<zip1_200>.4s, v<mul_206>.4s
    sub v<sub_209>.4s, v<zip1_200>.4s, v<mul_206>.4s
    mul v<mul_210>.4s, v<zip2_203>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<zip2_203>.4s, v<load_hi_205>.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    add v<add_212>.4s, v<zip2_201>.4s, v<mul_210>.4s
    sub v<sub_213>.4s, v<zip2_201>.4s, v<mul_210>.4s
    ldr q<twiddle_214>, [x5, #1088]
    ldr q<quotient_factor_215>, [x5, #1104]
    mul v<mul_216>.4s, v<add_212>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_212>.4s, v<quotient_factor_215>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_208>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_208>.4s, v<mul_216>.4s
    ldr q<twiddle_220>, [x5, #1120]
    ldr q<quotient_factor_221>, [x5, #1136]
    mul v<mul_222>.4s, v<sub_213>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_223>.4s, v<sub_213>.4s, v<quotient_factor_221>.4s
    mls v<mul_222>.4s, v<sqrdmulh_223>.4s, v28.4s
    add v<add_224>.4s, v<sub_209>.4s, v<mul_222>.4s
    sub v<sub_225>.4s, v<sub_209>.4s, v<mul_222>.4s
    mul v<mul_226>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_227>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v28.4s
    add v<add_228>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    sub v<sub_229>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    mul v<mul_230>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_231>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    add v<add_232>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    sub v<sub_233>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    mul v<mul_234>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_235>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_234>.4s, v<sqrdmulh_235>.4s, v28.4s
    add v<add_236>.4s, v<add_228>.4s, v<mul_234>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<mul_234>.4s
    mul v<mul_238>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_239>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_238>.4s, v<sqrdmulh_239>.4s, v28.4s
    add v<add_240>.4s, v<sub_229>.4s, v<mul_238>.4s
    sub v<sub_241>.4s, v<sub_229>.4s, v<mul_238>.4s
    zip1 v<zip1_242>.4s, v<add_236>.4s, v<sub_237>.4s
    zip2 v<zip2_243>.4s, v<add_236>.4s, v<sub_237>.4s
    zip1 v<zip1_244>.4s, v<add_240>.4s, v<sub_241>.4s
    zip2 v<zip2_245>.4s, v<add_240>.4s, v<sub_241>.4s
    zip1 v<zip1_246>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip2 v<zip2_247>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip1 v<zip1_248>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    zip2 v<zip2_249>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    mul v<mul_250>.4s, v<zip1_248>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<zip1_248>.4s, v<load_hi_205>.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    add v<add_252>.4s, v<zip1_246>.4s, v<mul_250>.4s
    sub v<sub_253>.4s, v<zip1_246>.4s, v<mul_250>.4s
    mul v<mul_254>.4s, v<zip2_249>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_255>.4s, v<zip2_249>.4s, v<load_hi_205>.4s
    mls v<mul_254>.4s, v<sqrdmulh_255>.4s, v28.4s
    add v<add_256>.4s, v<zip2_247>.4s, v<mul_254>.4s
    sub v<sub_257>.4s, v<zip2_247>.4s, v<mul_254>.4s
    mul v<mul_258>.4s, v<add_256>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<add_256>.4s, v<quotient_factor_215>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    add v<add_260>.4s, v<add_252>.4s, v<mul_258>.4s
    sub v<sub_261>.4s, v<add_252>.4s, v<mul_258>.4s
    mul v<mul_262>.4s, v<sub_257>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_257>.4s, v<quotient_factor_221>.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    add v<add_264>.4s, v<sub_253>.4s, v<mul_262>.4s
    sub v<sub_265>.4s, v<sub_253>.4s, v<mul_262>.4s
    sqdmulh v<sqdmulh_266>.4s, v<add_218>.4s, v<add_260>.4s
    mul v<mul_267>.4s, v<add_260>.4s, v29.4s
    mul v<mul_268>.4s, v<mul_267>.4s, v<add_218>.4s
    sqdmulh v<sqdmulh_269>.4s, v<mul_268>.4s, v28.4s
    sub v<sub_270>.4s, v<sqdmulh_266>.4s, v<sqdmulh_269>.4s
    sshr v<montgomery_product_271>.4s, v<sub_270>.4s, #1
    sqdmulh v<sqdmulh_272>.4s, v<sub_219>.4s, v<sub_261>.4s
    mul v<mul_273>.4s, v<sub_261>.4s, v29.4s
    mul v<mul_274>.4s, v<mul_273>.4s, v<sub_219>.4s
    sqdmulh v<sqdmulh_275>.4s, v<mul_274>.4s, v28.4s
    sub v<sub_276>.4s, v<sqdmulh_272>.4s, v<sqdmulh_275>.4s
    sshr v<montgomery_product_277>.4s, v<sub_276>.4s, #1
    sqdmulh v<sqdmulh_278>.4s, v<add_224>.4s, v<add_264>.4s
    mul v<mul_279>.4s, v<add_264>.4s, v29.4s
    mul v<mul_280>.4s, v<mul_279>.4s, v<add_224>.4s
    sqdmulh v<sqdmulh_281>.4s, v<mul_280>.4s, v28.4s
    sub v<sub_282>.4s, v<sqdmulh_278>.4s, v<sqdmulh_281>.4s
    sshr v<montgomery_product_283>.4s, v<sub_282>.4s, #1
    sqdmulh v<sqdmulh_284>.4s, v<sub_225>.4s, v<sub_265>.4s
    mul v<mul_285>.4s, v<sub_265>.4s, v29.4s
    mul v<mul_286>.4s, v<mul_285>.4s, v<sub_225>.4s
    sqdmulh v<sqdmulh_287>.4s, v<mul_286>.4s, v28.4s
    sub v<sub_288>.4s, v<sqdmulh_284>.4s, v<sqdmulh_287>.4s
    sshr v<montgomery_product_289>.4s, v<sub_288>.4s, #1
    ldr q<twiddle_290>, [x7, #1088]
    ldr q<quotient_factor_291>, [x7, #1104]
    add v<add_292>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    sub v<sub_293>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v<twiddle_290>.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v<quotient_factor_291>.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    ldr q<twiddle_296>, [x7, #1120]
    ldr q<quotient_factor_297>, [x7, #1136]
    add v<add_298>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    sub v<sub_299>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    mul v<mul_300>.4s, v<sub_299>.4s, v<twiddle_296>.4s
    sqrdmulh v<sqrdmulh_301>.4s, v<sub_299>.4s, v<quotient_factor_297>.4s
    mls v<mul_300>.4s, v<sqrdmulh_301>.4s, v28.4s
    ldp q<load_lo_302>, q<load_hi_303>, [x7, #288]
    add v<add_304>.4s, v<add_292>.4s, v<add_298>.4s
    sub v<sub_305>.4s, v<add_292>.4s, v<add_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<load_hi_303>.4s
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    add v<add_308>.4s, v<mul_294>.4s, v<mul_300>.4s
    sub v<sub_309>.4s, v<mul_294>.4s, v<mul_300>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<load_hi_303>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    zip1 v<zip1_312>.4s, v<add_304>.4s, v<add_308>.4s
    zip2 v<zip2_313>.4s, v<add_304>.4s, v<add_308>.4s
    zip1 v<zip1_314>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip2 v<zip2_315>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip1 v<zip1_316>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip2 v<zip2_317>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip1 v<zip1_318>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    zip2 v<zip2_319>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    add v<add_320>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    sub v<sub_321>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    mul v<mul_322>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_323>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_322>.4s, v<sqrdmulh_323>.4s, v28.4s
    ldr q<twiddle_pairs_324>, [x6, #352]
    add v<add_325>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    sub v<sub_326>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    mul v<mul_327>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[0]
    sqrdmulh v<sqrdmulh_328>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[1]
    mls v<mul_327>.4s, v<sqrdmulh_328>.4s, v28.4s
    add v<add_329>.4s, v<add_320>.4s, v<add_325>.4s
    sub v<sub_330>.4s, v<add_320>.4s, v<add_325>.4s
    mul v<mul_331>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_332>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_331>.4s, v<sqrdmulh_332>.4s, v28.4s
    add v<add_333>.4s, v<mul_322>.4s, v<mul_327>.4s
    sub v<sub_334>.4s, v<mul_322>.4s, v<mul_327>.4s
    mul v<mul_335>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_336>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_335>.4s, v<sqrdmulh_336>.4s, v28.4s
    stp q<add_329>, q<add_333>, [x3, #576] // @slothy:writes=[ntt_work_576]
    stp q<mul_331>, q<mul_335>, [x3, #608] // @slothy:writes=[ntt_work_608]
slothy_zone12_end:

    // Fused low layers and products at byte 640.
slothy_zone13_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #640] // @slothy:reads=[ntt_work_640]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #672] // @slothy:reads=[ntt_work_672]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #640]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #672]
    ldr q<twiddle_pairs_9>, [x4, #160]
    mul v<mul_10>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    mul v<mul_14>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    add v<add_16>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    sub v<sub_17>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    ldr q<twiddle_pairs_18>, [x4, #352]
    mul v<mul_19>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_20>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_12>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_12>.4s, v<mul_19>.4s
    ldr q<twiddle_pairs_23>, [x4, #368]
    mul v<mul_24>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v28.4s
    add v<add_26>.4s, v<sub_13>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<sub_13>.4s, v<mul_24>.4s
    zip1 v<zip1_28>.4s, v<add_21>.4s, v<sub_22>.4s
    zip2 v<zip2_29>.4s, v<add_21>.4s, v<sub_22>.4s
    zip1 v<zip1_30>.4s, v<add_26>.4s, v<sub_27>.4s
    zip2 v<zip2_31>.4s, v<add_26>.4s, v<sub_27>.4s
    zip1 v<zip1_32>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip2 v<zip2_33>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip1 v<zip1_34>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    zip2 v<zip2_35>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    ldp q<load_lo_36>, q<load_hi_37>, [x5, #320]
    mul v<mul_38>.4s, v<zip1_34>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<zip1_34>.4s, v<load_hi_37>.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    add v<add_40>.4s, v<zip1_32>.4s, v<mul_38>.4s
    sub v<sub_41>.4s, v<zip1_32>.4s, v<mul_38>.4s
    mul v<mul_42>.4s, v<zip2_35>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<zip2_35>.4s, v<load_hi_37>.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    add v<add_44>.4s, v<zip2_33>.4s, v<mul_42>.4s
    sub v<sub_45>.4s, v<zip2_33>.4s, v<mul_42>.4s
    ldr q<twiddle_46>, [x5, #1152]
    ldr q<quotient_factor_47>, [x5, #1168]
    mul v<mul_48>.4s, v<add_44>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<add_44>.4s, v<quotient_factor_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    add v<add_50>.4s, v<add_40>.4s, v<mul_48>.4s
    sub v<sub_51>.4s, v<add_40>.4s, v<mul_48>.4s
    ldr q<twiddle_52>, [x5, #1184]
    ldr q<quotient_factor_53>, [x5, #1200]
    mul v<mul_54>.4s, v<sub_45>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_45>.4s, v<quotient_factor_53>.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    add v<add_56>.4s, v<sub_41>.4s, v<mul_54>.4s
    sub v<sub_57>.4s, v<sub_41>.4s, v<mul_54>.4s
    mul v<mul_58>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    mul v<mul_66>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_60>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<mul_66>.4s
    mul v<mul_70>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_61>.4s, v<mul_70>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<mul_70>.4s
    zip1 v<zip1_74>.4s, v<add_68>.4s, v<sub_69>.4s
    zip2 v<zip2_75>.4s, v<add_68>.4s, v<sub_69>.4s
    zip1 v<zip1_76>.4s, v<add_72>.4s, v<sub_73>.4s
    zip2 v<zip2_77>.4s, v<add_72>.4s, v<sub_73>.4s
    zip1 v<zip1_78>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip2 v<zip2_79>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip1 v<zip1_80>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    zip2 v<zip2_81>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    mul v<mul_82>.4s, v<zip1_80>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_83>.4s, v<zip1_80>.4s, v<load_hi_37>.4s
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<zip1_78>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<zip1_78>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<zip2_81>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<zip2_81>.4s, v<load_hi_37>.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<zip2_79>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<zip2_79>.4s, v<mul_86>.4s
    mul v<mul_90>.4s, v<add_88>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_91>.4s, v<add_88>.4s, v<quotient_factor_47>.4s
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<add_84>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<add_84>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<sub_89>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_95>.4s, v<sub_89>.4s, v<quotient_factor_53>.4s
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<sub_85>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<sub_85>.4s, v<mul_94>.4s
    sqdmulh v<sqdmulh_98>.4s, v<add_50>.4s, v<add_92>.4s
    mul v<mul_99>.4s, v<add_92>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<add_50>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    sub v<sub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sshr v<montgomery_product_103>.4s, v<sub_102>.4s, #1
    sqdmulh v<sqdmulh_104>.4s, v<sub_51>.4s, v<sub_93>.4s
    mul v<mul_105>.4s, v<sub_93>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    sqdmulh v<sqdmulh_110>.4s, v<add_56>.4s, v<add_96>.4s
    mul v<mul_111>.4s, v<add_96>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<add_56>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    sub v<sub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sshr v<montgomery_product_115>.4s, v<sub_114>.4s, #1
    sqdmulh v<sqdmulh_116>.4s, v<sub_57>.4s, v<sub_97>.4s
    mul v<mul_117>.4s, v<sub_97>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_57>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    sub v<sub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sshr v<montgomery_product_121>.4s, v<sub_120>.4s, #1
    ldr q<twiddle_122>, [x7, #1152]
    ldr q<quotient_factor_123>, [x7, #1168]
    add v<add_124>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    sub v<sub_125>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    mul v<mul_126>.4s, v<sub_125>.4s, v<twiddle_122>.4s
    sqrdmulh v<sqrdmulh_127>.4s, v<sub_125>.4s, v<quotient_factor_123>.4s
    mls v<mul_126>.4s, v<sqrdmulh_127>.4s, v28.4s
    ldr q<twiddle_128>, [x7, #1184]
    ldr q<quotient_factor_129>, [x7, #1200]
    add v<add_130>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    sub v<sub_131>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    mul v<mul_132>.4s, v<sub_131>.4s, v<twiddle_128>.4s
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<quotient_factor_129>.4s
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldp q<load_lo_134>, q<load_hi_135>, [x7, #320]
    add v<add_136>.4s, v<add_124>.4s, v<add_130>.4s
    sub v<sub_137>.4s, v<add_124>.4s, v<add_130>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    add v<add_140>.4s, v<mul_126>.4s, v<mul_132>.4s
    sub v<sub_141>.4s, v<mul_126>.4s, v<mul_132>.4s
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    zip1 v<zip1_144>.4s, v<add_136>.4s, v<add_140>.4s
    zip2 v<zip2_145>.4s, v<add_136>.4s, v<add_140>.4s
    zip1 v<zip1_146>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip2 v<zip2_147>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip1 v<zip1_148>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip2 v<zip2_149>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip1 v<zip1_150>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    zip2 v<zip2_151>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    ldr q<twiddle_pairs_152>, [x6, #352]
    add v<add_153>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    sub v<sub_154>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[2]
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[3]
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    ldr q<twiddle_pairs_157>, [x6, #368]
    add v<add_158>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    sub v<sub_159>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    mul v<mul_160>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_161>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_160>.4s, v<sqrdmulh_161>.4s, v28.4s
    ldr q<twiddle_pairs_162>, [x6, #160]
    add v<add_163>.4s, v<add_153>.4s, v<add_158>.4s
    sub v<sub_164>.4s, v<add_153>.4s, v<add_158>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<mul_155>.4s, v<mul_160>.4s
    sub v<sub_168>.4s, v<mul_155>.4s, v<mul_160>.4s
    mul v<mul_169>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_170>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_169>.4s, v<sqrdmulh_170>.4s, v28.4s
    stp q<add_163>, q<add_167>, [x3, #640] // @slothy:writes=[ntt_work_640]
    stp q<mul_165>, q<mul_169>, [x3, #672] // @slothy:writes=[ntt_work_672]
    ldp q<load_lo_171>, q<load_hi_172>, [x3, #704] // @slothy:reads=[ntt_work_704]
    ldp q<load_lo_173>, q<load_hi_174>, [x3, #736] // @slothy:reads=[ntt_work_736]
    ldp q<load_lo_175>, q<load_hi_176>, [x8, #704]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #736]
    mul v<mul_179>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_180>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    sub v<sub_182>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    mul v<mul_183>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_184>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    add v<add_185>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    sub v<sub_186>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    mul v<mul_187>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_188>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_187>.4s, v<sqrdmulh_188>.4s, v28.4s
    add v<add_189>.4s, v<add_181>.4s, v<mul_187>.4s
    sub v<sub_190>.4s, v<add_181>.4s, v<mul_187>.4s
    ldr q<twiddle_pairs_191>, [x4, #384]
    mul v<mul_192>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_193>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<sub_182>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<sub_182>.4s, v<mul_192>.4s
    zip1 v<zip1_196>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_197>.4s, v<add_189>.4s, v<sub_190>.4s
    zip1 v<zip1_198>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_199>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_200>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip2 v<zip2_201>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip1 v<zip1_202>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    zip2 v<zip2_203>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    ldp q<load_lo_204>, q<load_hi_205>, [x5, #352]
    mul v<mul_206>.4s, v<zip1_202>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<zip1_202>.4s, v<load_hi_205>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v28.4s
    add v<add_208>.4s, v<zip1_200>.4s, v<mul_206>.4s
    sub v<sub_209>.4s, v<zip1_200>.4s, v<mul_206>.4s
    mul v<mul_210>.4s, v<zip2_203>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<zip2_203>.4s, v<load_hi_205>.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    add v<add_212>.4s, v<zip2_201>.4s, v<mul_210>.4s
    sub v<sub_213>.4s, v<zip2_201>.4s, v<mul_210>.4s
    ldr q<twiddle_214>, [x5, #1216]
    ldr q<quotient_factor_215>, [x5, #1232]
    mul v<mul_216>.4s, v<add_212>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_212>.4s, v<quotient_factor_215>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_208>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_208>.4s, v<mul_216>.4s
    ldr q<twiddle_220>, [x5, #1248]
    ldr q<quotient_factor_221>, [x5, #1264]
    mul v<mul_222>.4s, v<sub_213>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_223>.4s, v<sub_213>.4s, v<quotient_factor_221>.4s
    mls v<mul_222>.4s, v<sqrdmulh_223>.4s, v28.4s
    add v<add_224>.4s, v<sub_209>.4s, v<mul_222>.4s
    sub v<sub_225>.4s, v<sub_209>.4s, v<mul_222>.4s
    mul v<mul_226>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_227>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v28.4s
    add v<add_228>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    sub v<sub_229>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    mul v<mul_230>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_231>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    add v<add_232>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    sub v<sub_233>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    mul v<mul_234>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_235>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_234>.4s, v<sqrdmulh_235>.4s, v28.4s
    add v<add_236>.4s, v<add_228>.4s, v<mul_234>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<mul_234>.4s
    mul v<mul_238>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_239>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_238>.4s, v<sqrdmulh_239>.4s, v28.4s
    add v<add_240>.4s, v<sub_229>.4s, v<mul_238>.4s
    sub v<sub_241>.4s, v<sub_229>.4s, v<mul_238>.4s
    zip1 v<zip1_242>.4s, v<add_236>.4s, v<sub_237>.4s
    zip2 v<zip2_243>.4s, v<add_236>.4s, v<sub_237>.4s
    zip1 v<zip1_244>.4s, v<add_240>.4s, v<sub_241>.4s
    zip2 v<zip2_245>.4s, v<add_240>.4s, v<sub_241>.4s
    zip1 v<zip1_246>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip2 v<zip2_247>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip1 v<zip1_248>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    zip2 v<zip2_249>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    mul v<mul_250>.4s, v<zip1_248>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<zip1_248>.4s, v<load_hi_205>.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    add v<add_252>.4s, v<zip1_246>.4s, v<mul_250>.4s
    sub v<sub_253>.4s, v<zip1_246>.4s, v<mul_250>.4s
    mul v<mul_254>.4s, v<zip2_249>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_255>.4s, v<zip2_249>.4s, v<load_hi_205>.4s
    mls v<mul_254>.4s, v<sqrdmulh_255>.4s, v28.4s
    add v<add_256>.4s, v<zip2_247>.4s, v<mul_254>.4s
    sub v<sub_257>.4s, v<zip2_247>.4s, v<mul_254>.4s
    mul v<mul_258>.4s, v<add_256>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<add_256>.4s, v<quotient_factor_215>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    add v<add_260>.4s, v<add_252>.4s, v<mul_258>.4s
    sub v<sub_261>.4s, v<add_252>.4s, v<mul_258>.4s
    mul v<mul_262>.4s, v<sub_257>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_257>.4s, v<quotient_factor_221>.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    add v<add_264>.4s, v<sub_253>.4s, v<mul_262>.4s
    sub v<sub_265>.4s, v<sub_253>.4s, v<mul_262>.4s
    sqdmulh v<sqdmulh_266>.4s, v<add_218>.4s, v<add_260>.4s
    mul v<mul_267>.4s, v<add_260>.4s, v29.4s
    mul v<mul_268>.4s, v<mul_267>.4s, v<add_218>.4s
    sqdmulh v<sqdmulh_269>.4s, v<mul_268>.4s, v28.4s
    sub v<sub_270>.4s, v<sqdmulh_266>.4s, v<sqdmulh_269>.4s
    sshr v<montgomery_product_271>.4s, v<sub_270>.4s, #1
    sqdmulh v<sqdmulh_272>.4s, v<sub_219>.4s, v<sub_261>.4s
    mul v<mul_273>.4s, v<sub_261>.4s, v29.4s
    mul v<mul_274>.4s, v<mul_273>.4s, v<sub_219>.4s
    sqdmulh v<sqdmulh_275>.4s, v<mul_274>.4s, v28.4s
    sub v<sub_276>.4s, v<sqdmulh_272>.4s, v<sqdmulh_275>.4s
    sshr v<montgomery_product_277>.4s, v<sub_276>.4s, #1
    sqdmulh v<sqdmulh_278>.4s, v<add_224>.4s, v<add_264>.4s
    mul v<mul_279>.4s, v<add_264>.4s, v29.4s
    mul v<mul_280>.4s, v<mul_279>.4s, v<add_224>.4s
    sqdmulh v<sqdmulh_281>.4s, v<mul_280>.4s, v28.4s
    sub v<sub_282>.4s, v<sqdmulh_278>.4s, v<sqdmulh_281>.4s
    sshr v<montgomery_product_283>.4s, v<sub_282>.4s, #1
    sqdmulh v<sqdmulh_284>.4s, v<sub_225>.4s, v<sub_265>.4s
    mul v<mul_285>.4s, v<sub_265>.4s, v29.4s
    mul v<mul_286>.4s, v<mul_285>.4s, v<sub_225>.4s
    sqdmulh v<sqdmulh_287>.4s, v<mul_286>.4s, v28.4s
    sub v<sub_288>.4s, v<sqdmulh_284>.4s, v<sqdmulh_287>.4s
    sshr v<montgomery_product_289>.4s, v<sub_288>.4s, #1
    ldr q<twiddle_290>, [x7, #1216]
    ldr q<quotient_factor_291>, [x7, #1232]
    add v<add_292>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    sub v<sub_293>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v<twiddle_290>.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v<quotient_factor_291>.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    ldr q<twiddle_296>, [x7, #1248]
    ldr q<quotient_factor_297>, [x7, #1264]
    add v<add_298>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    sub v<sub_299>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    mul v<mul_300>.4s, v<sub_299>.4s, v<twiddle_296>.4s
    sqrdmulh v<sqrdmulh_301>.4s, v<sub_299>.4s, v<quotient_factor_297>.4s
    mls v<mul_300>.4s, v<sqrdmulh_301>.4s, v28.4s
    ldp q<load_lo_302>, q<load_hi_303>, [x7, #352]
    add v<add_304>.4s, v<add_292>.4s, v<add_298>.4s
    sub v<sub_305>.4s, v<add_292>.4s, v<add_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<load_hi_303>.4s
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    add v<add_308>.4s, v<mul_294>.4s, v<mul_300>.4s
    sub v<sub_309>.4s, v<mul_294>.4s, v<mul_300>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<load_hi_303>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    zip1 v<zip1_312>.4s, v<add_304>.4s, v<add_308>.4s
    zip2 v<zip2_313>.4s, v<add_304>.4s, v<add_308>.4s
    zip1 v<zip1_314>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip2 v<zip2_315>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip1 v<zip1_316>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip2 v<zip2_317>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip1 v<zip1_318>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    zip2 v<zip2_319>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    add v<add_320>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    sub v<sub_321>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    mul v<mul_322>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_323>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_322>.4s, v<sqrdmulh_323>.4s, v28.4s
    ldr q<twiddle_pairs_324>, [x6, #384]
    add v<add_325>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    sub v<sub_326>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    mul v<mul_327>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[0]
    sqrdmulh v<sqrdmulh_328>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[1]
    mls v<mul_327>.4s, v<sqrdmulh_328>.4s, v28.4s
    add v<add_329>.4s, v<add_320>.4s, v<add_325>.4s
    sub v<sub_330>.4s, v<add_320>.4s, v<add_325>.4s
    mul v<mul_331>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_332>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_331>.4s, v<sqrdmulh_332>.4s, v28.4s
    add v<add_333>.4s, v<mul_322>.4s, v<mul_327>.4s
    sub v<sub_334>.4s, v<mul_322>.4s, v<mul_327>.4s
    mul v<mul_335>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_336>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_335>.4s, v<sqrdmulh_336>.4s, v28.4s
    stp q<add_329>, q<add_333>, [x3, #704] // @slothy:writes=[ntt_work_704]
    stp q<mul_331>, q<mul_335>, [x3, #736] // @slothy:writes=[ntt_work_736]
slothy_zone13_end:

    // Fused low layers and products at byte 768.
slothy_zone14_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #768] // @slothy:reads=[ntt_work_768]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #800] // @slothy:reads=[ntt_work_800]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #768]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #800]
    ldr q<twiddle_pairs_9>, [x4, #176]
    mul v<mul_10>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    mul v<mul_14>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    add v<add_16>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    sub v<sub_17>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    ldr q<twiddle_pairs_18>, [x4, #384]
    mul v<mul_19>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_20>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_12>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_12>.4s, v<mul_19>.4s
    ldr q<twiddle_pairs_23>, [x4, #400]
    mul v<mul_24>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v28.4s
    add v<add_26>.4s, v<sub_13>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<sub_13>.4s, v<mul_24>.4s
    zip1 v<zip1_28>.4s, v<add_21>.4s, v<sub_22>.4s
    zip2 v<zip2_29>.4s, v<add_21>.4s, v<sub_22>.4s
    zip1 v<zip1_30>.4s, v<add_26>.4s, v<sub_27>.4s
    zip2 v<zip2_31>.4s, v<add_26>.4s, v<sub_27>.4s
    zip1 v<zip1_32>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip2 v<zip2_33>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip1 v<zip1_34>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    zip2 v<zip2_35>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    ldp q<load_lo_36>, q<load_hi_37>, [x5, #384]
    mul v<mul_38>.4s, v<zip1_34>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<zip1_34>.4s, v<load_hi_37>.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    add v<add_40>.4s, v<zip1_32>.4s, v<mul_38>.4s
    sub v<sub_41>.4s, v<zip1_32>.4s, v<mul_38>.4s
    mul v<mul_42>.4s, v<zip2_35>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<zip2_35>.4s, v<load_hi_37>.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    add v<add_44>.4s, v<zip2_33>.4s, v<mul_42>.4s
    sub v<sub_45>.4s, v<zip2_33>.4s, v<mul_42>.4s
    ldr q<twiddle_46>, [x5, #1280]
    ldr q<quotient_factor_47>, [x5, #1296]
    mul v<mul_48>.4s, v<add_44>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<add_44>.4s, v<quotient_factor_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    add v<add_50>.4s, v<add_40>.4s, v<mul_48>.4s
    sub v<sub_51>.4s, v<add_40>.4s, v<mul_48>.4s
    ldr q<twiddle_52>, [x5, #1312]
    ldr q<quotient_factor_53>, [x5, #1328]
    mul v<mul_54>.4s, v<sub_45>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_45>.4s, v<quotient_factor_53>.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    add v<add_56>.4s, v<sub_41>.4s, v<mul_54>.4s
    sub v<sub_57>.4s, v<sub_41>.4s, v<mul_54>.4s
    mul v<mul_58>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    mul v<mul_66>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_60>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<mul_66>.4s
    mul v<mul_70>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_61>.4s, v<mul_70>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<mul_70>.4s
    zip1 v<zip1_74>.4s, v<add_68>.4s, v<sub_69>.4s
    zip2 v<zip2_75>.4s, v<add_68>.4s, v<sub_69>.4s
    zip1 v<zip1_76>.4s, v<add_72>.4s, v<sub_73>.4s
    zip2 v<zip2_77>.4s, v<add_72>.4s, v<sub_73>.4s
    zip1 v<zip1_78>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip2 v<zip2_79>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip1 v<zip1_80>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    zip2 v<zip2_81>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    mul v<mul_82>.4s, v<zip1_80>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_83>.4s, v<zip1_80>.4s, v<load_hi_37>.4s
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<zip1_78>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<zip1_78>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<zip2_81>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<zip2_81>.4s, v<load_hi_37>.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<zip2_79>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<zip2_79>.4s, v<mul_86>.4s
    mul v<mul_90>.4s, v<add_88>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_91>.4s, v<add_88>.4s, v<quotient_factor_47>.4s
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<add_84>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<add_84>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<sub_89>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_95>.4s, v<sub_89>.4s, v<quotient_factor_53>.4s
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<sub_85>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<sub_85>.4s, v<mul_94>.4s
    sqdmulh v<sqdmulh_98>.4s, v<add_50>.4s, v<add_92>.4s
    mul v<mul_99>.4s, v<add_92>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<add_50>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    sub v<sub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sshr v<montgomery_product_103>.4s, v<sub_102>.4s, #1
    sqdmulh v<sqdmulh_104>.4s, v<sub_51>.4s, v<sub_93>.4s
    mul v<mul_105>.4s, v<sub_93>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    sqdmulh v<sqdmulh_110>.4s, v<add_56>.4s, v<add_96>.4s
    mul v<mul_111>.4s, v<add_96>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<add_56>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    sub v<sub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sshr v<montgomery_product_115>.4s, v<sub_114>.4s, #1
    sqdmulh v<sqdmulh_116>.4s, v<sub_57>.4s, v<sub_97>.4s
    mul v<mul_117>.4s, v<sub_97>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_57>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    sub v<sub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sshr v<montgomery_product_121>.4s, v<sub_120>.4s, #1
    ldr q<twiddle_122>, [x7, #1280]
    ldr q<quotient_factor_123>, [x7, #1296]
    add v<add_124>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    sub v<sub_125>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    mul v<mul_126>.4s, v<sub_125>.4s, v<twiddle_122>.4s
    sqrdmulh v<sqrdmulh_127>.4s, v<sub_125>.4s, v<quotient_factor_123>.4s
    mls v<mul_126>.4s, v<sqrdmulh_127>.4s, v28.4s
    ldr q<twiddle_128>, [x7, #1312]
    ldr q<quotient_factor_129>, [x7, #1328]
    add v<add_130>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    sub v<sub_131>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    mul v<mul_132>.4s, v<sub_131>.4s, v<twiddle_128>.4s
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<quotient_factor_129>.4s
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldp q<load_lo_134>, q<load_hi_135>, [x7, #384]
    add v<add_136>.4s, v<add_124>.4s, v<add_130>.4s
    sub v<sub_137>.4s, v<add_124>.4s, v<add_130>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    add v<add_140>.4s, v<mul_126>.4s, v<mul_132>.4s
    sub v<sub_141>.4s, v<mul_126>.4s, v<mul_132>.4s
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    zip1 v<zip1_144>.4s, v<add_136>.4s, v<add_140>.4s
    zip2 v<zip2_145>.4s, v<add_136>.4s, v<add_140>.4s
    zip1 v<zip1_146>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip2 v<zip2_147>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip1 v<zip1_148>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip2 v<zip2_149>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip1 v<zip1_150>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    zip2 v<zip2_151>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    ldr q<twiddle_pairs_152>, [x6, #384]
    add v<add_153>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    sub v<sub_154>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[2]
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[3]
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    ldr q<twiddle_pairs_157>, [x6, #400]
    add v<add_158>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    sub v<sub_159>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    mul v<mul_160>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_161>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_160>.4s, v<sqrdmulh_161>.4s, v28.4s
    ldr q<twiddle_pairs_162>, [x6, #176]
    add v<add_163>.4s, v<add_153>.4s, v<add_158>.4s
    sub v<sub_164>.4s, v<add_153>.4s, v<add_158>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<mul_155>.4s, v<mul_160>.4s
    sub v<sub_168>.4s, v<mul_155>.4s, v<mul_160>.4s
    mul v<mul_169>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_170>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_169>.4s, v<sqrdmulh_170>.4s, v28.4s
    stp q<add_163>, q<add_167>, [x3, #768] // @slothy:writes=[ntt_work_768]
    stp q<mul_165>, q<mul_169>, [x3, #800] // @slothy:writes=[ntt_work_800]
    ldp q<load_lo_171>, q<load_hi_172>, [x3, #832] // @slothy:reads=[ntt_work_832]
    ldp q<load_lo_173>, q<load_hi_174>, [x3, #864] // @slothy:reads=[ntt_work_864]
    ldp q<load_lo_175>, q<load_hi_176>, [x8, #832]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #864]
    mul v<mul_179>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_180>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    sub v<sub_182>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    mul v<mul_183>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_184>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    add v<add_185>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    sub v<sub_186>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    mul v<mul_187>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_188>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_187>.4s, v<sqrdmulh_188>.4s, v28.4s
    add v<add_189>.4s, v<add_181>.4s, v<mul_187>.4s
    sub v<sub_190>.4s, v<add_181>.4s, v<mul_187>.4s
    ldr q<twiddle_pairs_191>, [x4, #416]
    mul v<mul_192>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_193>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<sub_182>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<sub_182>.4s, v<mul_192>.4s
    zip1 v<zip1_196>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_197>.4s, v<add_189>.4s, v<sub_190>.4s
    zip1 v<zip1_198>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_199>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_200>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip2 v<zip2_201>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip1 v<zip1_202>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    zip2 v<zip2_203>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    ldp q<load_lo_204>, q<load_hi_205>, [x5, #416]
    mul v<mul_206>.4s, v<zip1_202>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<zip1_202>.4s, v<load_hi_205>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v28.4s
    add v<add_208>.4s, v<zip1_200>.4s, v<mul_206>.4s
    sub v<sub_209>.4s, v<zip1_200>.4s, v<mul_206>.4s
    mul v<mul_210>.4s, v<zip2_203>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<zip2_203>.4s, v<load_hi_205>.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    add v<add_212>.4s, v<zip2_201>.4s, v<mul_210>.4s
    sub v<sub_213>.4s, v<zip2_201>.4s, v<mul_210>.4s
    ldr q<twiddle_214>, [x5, #1344]
    ldr q<quotient_factor_215>, [x5, #1360]
    mul v<mul_216>.4s, v<add_212>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_212>.4s, v<quotient_factor_215>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_208>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_208>.4s, v<mul_216>.4s
    ldr q<twiddle_220>, [x5, #1376]
    ldr q<quotient_factor_221>, [x5, #1392]
    mul v<mul_222>.4s, v<sub_213>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_223>.4s, v<sub_213>.4s, v<quotient_factor_221>.4s
    mls v<mul_222>.4s, v<sqrdmulh_223>.4s, v28.4s
    add v<add_224>.4s, v<sub_209>.4s, v<mul_222>.4s
    sub v<sub_225>.4s, v<sub_209>.4s, v<mul_222>.4s
    mul v<mul_226>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_227>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v28.4s
    add v<add_228>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    sub v<sub_229>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    mul v<mul_230>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_231>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    add v<add_232>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    sub v<sub_233>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    mul v<mul_234>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_235>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_234>.4s, v<sqrdmulh_235>.4s, v28.4s
    add v<add_236>.4s, v<add_228>.4s, v<mul_234>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<mul_234>.4s
    mul v<mul_238>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_239>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_238>.4s, v<sqrdmulh_239>.4s, v28.4s
    add v<add_240>.4s, v<sub_229>.4s, v<mul_238>.4s
    sub v<sub_241>.4s, v<sub_229>.4s, v<mul_238>.4s
    zip1 v<zip1_242>.4s, v<add_236>.4s, v<sub_237>.4s
    zip2 v<zip2_243>.4s, v<add_236>.4s, v<sub_237>.4s
    zip1 v<zip1_244>.4s, v<add_240>.4s, v<sub_241>.4s
    zip2 v<zip2_245>.4s, v<add_240>.4s, v<sub_241>.4s
    zip1 v<zip1_246>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip2 v<zip2_247>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip1 v<zip1_248>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    zip2 v<zip2_249>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    mul v<mul_250>.4s, v<zip1_248>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<zip1_248>.4s, v<load_hi_205>.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    add v<add_252>.4s, v<zip1_246>.4s, v<mul_250>.4s
    sub v<sub_253>.4s, v<zip1_246>.4s, v<mul_250>.4s
    mul v<mul_254>.4s, v<zip2_249>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_255>.4s, v<zip2_249>.4s, v<load_hi_205>.4s
    mls v<mul_254>.4s, v<sqrdmulh_255>.4s, v28.4s
    add v<add_256>.4s, v<zip2_247>.4s, v<mul_254>.4s
    sub v<sub_257>.4s, v<zip2_247>.4s, v<mul_254>.4s
    mul v<mul_258>.4s, v<add_256>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<add_256>.4s, v<quotient_factor_215>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    add v<add_260>.4s, v<add_252>.4s, v<mul_258>.4s
    sub v<sub_261>.4s, v<add_252>.4s, v<mul_258>.4s
    mul v<mul_262>.4s, v<sub_257>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_257>.4s, v<quotient_factor_221>.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    add v<add_264>.4s, v<sub_253>.4s, v<mul_262>.4s
    sub v<sub_265>.4s, v<sub_253>.4s, v<mul_262>.4s
    sqdmulh v<sqdmulh_266>.4s, v<add_218>.4s, v<add_260>.4s
    mul v<mul_267>.4s, v<add_260>.4s, v29.4s
    mul v<mul_268>.4s, v<mul_267>.4s, v<add_218>.4s
    sqdmulh v<sqdmulh_269>.4s, v<mul_268>.4s, v28.4s
    sub v<sub_270>.4s, v<sqdmulh_266>.4s, v<sqdmulh_269>.4s
    sshr v<montgomery_product_271>.4s, v<sub_270>.4s, #1
    sqdmulh v<sqdmulh_272>.4s, v<sub_219>.4s, v<sub_261>.4s
    mul v<mul_273>.4s, v<sub_261>.4s, v29.4s
    mul v<mul_274>.4s, v<mul_273>.4s, v<sub_219>.4s
    sqdmulh v<sqdmulh_275>.4s, v<mul_274>.4s, v28.4s
    sub v<sub_276>.4s, v<sqdmulh_272>.4s, v<sqdmulh_275>.4s
    sshr v<montgomery_product_277>.4s, v<sub_276>.4s, #1
    sqdmulh v<sqdmulh_278>.4s, v<add_224>.4s, v<add_264>.4s
    mul v<mul_279>.4s, v<add_264>.4s, v29.4s
    mul v<mul_280>.4s, v<mul_279>.4s, v<add_224>.4s
    sqdmulh v<sqdmulh_281>.4s, v<mul_280>.4s, v28.4s
    sub v<sub_282>.4s, v<sqdmulh_278>.4s, v<sqdmulh_281>.4s
    sshr v<montgomery_product_283>.4s, v<sub_282>.4s, #1
    sqdmulh v<sqdmulh_284>.4s, v<sub_225>.4s, v<sub_265>.4s
    mul v<mul_285>.4s, v<sub_265>.4s, v29.4s
    mul v<mul_286>.4s, v<mul_285>.4s, v<sub_225>.4s
    sqdmulh v<sqdmulh_287>.4s, v<mul_286>.4s, v28.4s
    sub v<sub_288>.4s, v<sqdmulh_284>.4s, v<sqdmulh_287>.4s
    sshr v<montgomery_product_289>.4s, v<sub_288>.4s, #1
    ldr q<twiddle_290>, [x7, #1344]
    ldr q<quotient_factor_291>, [x7, #1360]
    add v<add_292>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    sub v<sub_293>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v<twiddle_290>.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v<quotient_factor_291>.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    ldr q<twiddle_296>, [x7, #1376]
    ldr q<quotient_factor_297>, [x7, #1392]
    add v<add_298>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    sub v<sub_299>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    mul v<mul_300>.4s, v<sub_299>.4s, v<twiddle_296>.4s
    sqrdmulh v<sqrdmulh_301>.4s, v<sub_299>.4s, v<quotient_factor_297>.4s
    mls v<mul_300>.4s, v<sqrdmulh_301>.4s, v28.4s
    ldp q<load_lo_302>, q<load_hi_303>, [x7, #416]
    add v<add_304>.4s, v<add_292>.4s, v<add_298>.4s
    sub v<sub_305>.4s, v<add_292>.4s, v<add_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<load_hi_303>.4s
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    add v<add_308>.4s, v<mul_294>.4s, v<mul_300>.4s
    sub v<sub_309>.4s, v<mul_294>.4s, v<mul_300>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<load_hi_303>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    zip1 v<zip1_312>.4s, v<add_304>.4s, v<add_308>.4s
    zip2 v<zip2_313>.4s, v<add_304>.4s, v<add_308>.4s
    zip1 v<zip1_314>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip2 v<zip2_315>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip1 v<zip1_316>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip2 v<zip2_317>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip1 v<zip1_318>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    zip2 v<zip2_319>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    add v<add_320>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    sub v<sub_321>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    mul v<mul_322>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_323>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_322>.4s, v<sqrdmulh_323>.4s, v28.4s
    ldr q<twiddle_pairs_324>, [x6, #416]
    add v<add_325>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    sub v<sub_326>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    mul v<mul_327>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[0]
    sqrdmulh v<sqrdmulh_328>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[1]
    mls v<mul_327>.4s, v<sqrdmulh_328>.4s, v28.4s
    add v<add_329>.4s, v<add_320>.4s, v<add_325>.4s
    sub v<sub_330>.4s, v<add_320>.4s, v<add_325>.4s
    mul v<mul_331>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_332>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_331>.4s, v<sqrdmulh_332>.4s, v28.4s
    add v<add_333>.4s, v<mul_322>.4s, v<mul_327>.4s
    sub v<sub_334>.4s, v<mul_322>.4s, v<mul_327>.4s
    mul v<mul_335>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_336>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_335>.4s, v<sqrdmulh_336>.4s, v28.4s
    stp q<add_329>, q<add_333>, [x3, #832] // @slothy:writes=[ntt_work_832]
    stp q<mul_331>, q<mul_335>, [x3, #864] // @slothy:writes=[ntt_work_864]
slothy_zone14_end:

    // Fused low layers and products at byte 896.
slothy_zone15_begin:
    ldp q<load_lo_1>, q<load_hi_2>, [x3, #896] // @slothy:reads=[ntt_work_896]
    ldp q<load_lo_3>, q<load_hi_4>, [x3, #928] // @slothy:reads=[ntt_work_928]
    ldp q<load_lo_5>, q<load_hi_6>, [x8, #896]
    ldp q<load_lo_7>, q<load_hi_8>, [x8, #928]
    ldr q<twiddle_pairs_9>, [x4, #192]
    mul v<mul_10>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_11>.4s, v<load_lo_3>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_10>.4s, v<sqrdmulh_11>.4s, v28.4s
    add v<add_12>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    sub v<sub_13>.4s, v<load_lo_1>.4s, v<mul_10>.4s
    mul v<mul_14>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_15>.4s, v<load_hi_4>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_14>.4s, v<sqrdmulh_15>.4s, v28.4s
    add v<add_16>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    sub v<sub_17>.4s, v<load_hi_2>.4s, v<mul_14>.4s
    ldr q<twiddle_pairs_18>, [x4, #416]
    mul v<mul_19>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_20>.4s, v<add_16>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_19>.4s, v<sqrdmulh_20>.4s, v28.4s
    add v<add_21>.4s, v<add_12>.4s, v<mul_19>.4s
    sub v<sub_22>.4s, v<add_12>.4s, v<mul_19>.4s
    ldr q<twiddle_pairs_23>, [x4, #432]
    mul v<mul_24>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_25>.4s, v<sub_17>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_24>.4s, v<sqrdmulh_25>.4s, v28.4s
    add v<add_26>.4s, v<sub_13>.4s, v<mul_24>.4s
    sub v<sub_27>.4s, v<sub_13>.4s, v<mul_24>.4s
    zip1 v<zip1_28>.4s, v<add_21>.4s, v<sub_22>.4s
    zip2 v<zip2_29>.4s, v<add_21>.4s, v<sub_22>.4s
    zip1 v<zip1_30>.4s, v<add_26>.4s, v<sub_27>.4s
    zip2 v<zip2_31>.4s, v<add_26>.4s, v<sub_27>.4s
    zip1 v<zip1_32>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip2 v<zip2_33>.2d, v<zip1_28>.2d, v<zip1_30>.2d
    zip1 v<zip1_34>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    zip2 v<zip2_35>.2d, v<zip2_29>.2d, v<zip2_31>.2d
    ldp q<load_lo_36>, q<load_hi_37>, [x5, #448]
    mul v<mul_38>.4s, v<zip1_34>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_39>.4s, v<zip1_34>.4s, v<load_hi_37>.4s
    mls v<mul_38>.4s, v<sqrdmulh_39>.4s, v28.4s
    add v<add_40>.4s, v<zip1_32>.4s, v<mul_38>.4s
    sub v<sub_41>.4s, v<zip1_32>.4s, v<mul_38>.4s
    mul v<mul_42>.4s, v<zip2_35>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_43>.4s, v<zip2_35>.4s, v<load_hi_37>.4s
    mls v<mul_42>.4s, v<sqrdmulh_43>.4s, v28.4s
    add v<add_44>.4s, v<zip2_33>.4s, v<mul_42>.4s
    sub v<sub_45>.4s, v<zip2_33>.4s, v<mul_42>.4s
    ldr q<twiddle_46>, [x5, #1408]
    ldr q<quotient_factor_47>, [x5, #1424]
    mul v<mul_48>.4s, v<add_44>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_49>.4s, v<add_44>.4s, v<quotient_factor_47>.4s
    mls v<mul_48>.4s, v<sqrdmulh_49>.4s, v28.4s
    add v<add_50>.4s, v<add_40>.4s, v<mul_48>.4s
    sub v<sub_51>.4s, v<add_40>.4s, v<mul_48>.4s
    ldr q<twiddle_52>, [x5, #1440]
    ldr q<quotient_factor_53>, [x5, #1456]
    mul v<mul_54>.4s, v<sub_45>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_55>.4s, v<sub_45>.4s, v<quotient_factor_53>.4s
    mls v<mul_54>.4s, v<sqrdmulh_55>.4s, v28.4s
    add v<add_56>.4s, v<sub_41>.4s, v<mul_54>.4s
    sub v<sub_57>.4s, v<sub_41>.4s, v<mul_54>.4s
    mul v<mul_58>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_59>.4s, v<load_lo_7>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_58>.4s, v<sqrdmulh_59>.4s, v28.4s
    add v<add_60>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    sub v<sub_61>.4s, v<load_lo_5>.4s, v<mul_58>.4s
    mul v<mul_62>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[0]
    sqrdmulh v<sqrdmulh_63>.4s, v<load_hi_8>.4s, v<twiddle_pairs_9>.s[1]
    mls v<mul_62>.4s, v<sqrdmulh_63>.4s, v28.4s
    add v<add_64>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    sub v<sub_65>.4s, v<load_hi_6>.4s, v<mul_62>.4s
    mul v<mul_66>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[2]
    sqrdmulh v<sqrdmulh_67>.4s, v<add_64>.4s, v<twiddle_pairs_18>.s[3]
    mls v<mul_66>.4s, v<sqrdmulh_67>.4s, v28.4s
    add v<add_68>.4s, v<add_60>.4s, v<mul_66>.4s
    sub v<sub_69>.4s, v<add_60>.4s, v<mul_66>.4s
    mul v<mul_70>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[0]
    sqrdmulh v<sqrdmulh_71>.4s, v<sub_65>.4s, v<twiddle_pairs_23>.s[1]
    mls v<mul_70>.4s, v<sqrdmulh_71>.4s, v28.4s
    add v<add_72>.4s, v<sub_61>.4s, v<mul_70>.4s
    sub v<sub_73>.4s, v<sub_61>.4s, v<mul_70>.4s
    zip1 v<zip1_74>.4s, v<add_68>.4s, v<sub_69>.4s
    zip2 v<zip2_75>.4s, v<add_68>.4s, v<sub_69>.4s
    zip1 v<zip1_76>.4s, v<add_72>.4s, v<sub_73>.4s
    zip2 v<zip2_77>.4s, v<add_72>.4s, v<sub_73>.4s
    zip1 v<zip1_78>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip2 v<zip2_79>.2d, v<zip1_74>.2d, v<zip1_76>.2d
    zip1 v<zip1_80>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    zip2 v<zip2_81>.2d, v<zip2_75>.2d, v<zip2_77>.2d
    mul v<mul_82>.4s, v<zip1_80>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_83>.4s, v<zip1_80>.4s, v<load_hi_37>.4s
    mls v<mul_82>.4s, v<sqrdmulh_83>.4s, v28.4s
    add v<add_84>.4s, v<zip1_78>.4s, v<mul_82>.4s
    sub v<sub_85>.4s, v<zip1_78>.4s, v<mul_82>.4s
    mul v<mul_86>.4s, v<zip2_81>.4s, v<load_lo_36>.4s
    sqrdmulh v<sqrdmulh_87>.4s, v<zip2_81>.4s, v<load_hi_37>.4s
    mls v<mul_86>.4s, v<sqrdmulh_87>.4s, v28.4s
    add v<add_88>.4s, v<zip2_79>.4s, v<mul_86>.4s
    sub v<sub_89>.4s, v<zip2_79>.4s, v<mul_86>.4s
    mul v<mul_90>.4s, v<add_88>.4s, v<twiddle_46>.4s
    sqrdmulh v<sqrdmulh_91>.4s, v<add_88>.4s, v<quotient_factor_47>.4s
    mls v<mul_90>.4s, v<sqrdmulh_91>.4s, v28.4s
    add v<add_92>.4s, v<add_84>.4s, v<mul_90>.4s
    sub v<sub_93>.4s, v<add_84>.4s, v<mul_90>.4s
    mul v<mul_94>.4s, v<sub_89>.4s, v<twiddle_52>.4s
    sqrdmulh v<sqrdmulh_95>.4s, v<sub_89>.4s, v<quotient_factor_53>.4s
    mls v<mul_94>.4s, v<sqrdmulh_95>.4s, v28.4s
    add v<add_96>.4s, v<sub_85>.4s, v<mul_94>.4s
    sub v<sub_97>.4s, v<sub_85>.4s, v<mul_94>.4s
    sqdmulh v<sqdmulh_98>.4s, v<add_50>.4s, v<add_92>.4s
    mul v<mul_99>.4s, v<add_92>.4s, v29.4s
    mul v<mul_100>.4s, v<mul_99>.4s, v<add_50>.4s
    sqdmulh v<sqdmulh_101>.4s, v<mul_100>.4s, v28.4s
    sub v<sub_102>.4s, v<sqdmulh_98>.4s, v<sqdmulh_101>.4s
    sshr v<montgomery_product_103>.4s, v<sub_102>.4s, #1
    sqdmulh v<sqdmulh_104>.4s, v<sub_51>.4s, v<sub_93>.4s
    mul v<mul_105>.4s, v<sub_93>.4s, v29.4s
    mul v<mul_106>.4s, v<mul_105>.4s, v<sub_51>.4s
    sqdmulh v<sqdmulh_107>.4s, v<mul_106>.4s, v28.4s
    sub v<sub_108>.4s, v<sqdmulh_104>.4s, v<sqdmulh_107>.4s
    sshr v<montgomery_product_109>.4s, v<sub_108>.4s, #1
    sqdmulh v<sqdmulh_110>.4s, v<add_56>.4s, v<add_96>.4s
    mul v<mul_111>.4s, v<add_96>.4s, v29.4s
    mul v<mul_112>.4s, v<mul_111>.4s, v<add_56>.4s
    sqdmulh v<sqdmulh_113>.4s, v<mul_112>.4s, v28.4s
    sub v<sub_114>.4s, v<sqdmulh_110>.4s, v<sqdmulh_113>.4s
    sshr v<montgomery_product_115>.4s, v<sub_114>.4s, #1
    sqdmulh v<sqdmulh_116>.4s, v<sub_57>.4s, v<sub_97>.4s
    mul v<mul_117>.4s, v<sub_97>.4s, v29.4s
    mul v<mul_118>.4s, v<mul_117>.4s, v<sub_57>.4s
    sqdmulh v<sqdmulh_119>.4s, v<mul_118>.4s, v28.4s
    sub v<sub_120>.4s, v<sqdmulh_116>.4s, v<sqdmulh_119>.4s
    sshr v<montgomery_product_121>.4s, v<sub_120>.4s, #1
    ldr q<twiddle_122>, [x7, #1408]
    ldr q<quotient_factor_123>, [x7, #1424]
    add v<add_124>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    sub v<sub_125>.4s, v<montgomery_product_103>.4s, v<montgomery_product_109>.4s
    mul v<mul_126>.4s, v<sub_125>.4s, v<twiddle_122>.4s
    sqrdmulh v<sqrdmulh_127>.4s, v<sub_125>.4s, v<quotient_factor_123>.4s
    mls v<mul_126>.4s, v<sqrdmulh_127>.4s, v28.4s
    ldr q<twiddle_128>, [x7, #1440]
    ldr q<quotient_factor_129>, [x7, #1456]
    add v<add_130>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    sub v<sub_131>.4s, v<montgomery_product_115>.4s, v<montgomery_product_121>.4s
    mul v<mul_132>.4s, v<sub_131>.4s, v<twiddle_128>.4s
    sqrdmulh v<sqrdmulh_133>.4s, v<sub_131>.4s, v<quotient_factor_129>.4s
    mls v<mul_132>.4s, v<sqrdmulh_133>.4s, v28.4s
    ldp q<load_lo_134>, q<load_hi_135>, [x7, #448]
    add v<add_136>.4s, v<add_124>.4s, v<add_130>.4s
    sub v<sub_137>.4s, v<add_124>.4s, v<add_130>.4s
    mul v<mul_138>.4s, v<sub_137>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_139>.4s, v<sub_137>.4s, v<load_hi_135>.4s
    mls v<mul_138>.4s, v<sqrdmulh_139>.4s, v28.4s
    add v<add_140>.4s, v<mul_126>.4s, v<mul_132>.4s
    sub v<sub_141>.4s, v<mul_126>.4s, v<mul_132>.4s
    mul v<mul_142>.4s, v<sub_141>.4s, v<load_lo_134>.4s
    sqrdmulh v<sqrdmulh_143>.4s, v<sub_141>.4s, v<load_hi_135>.4s
    mls v<mul_142>.4s, v<sqrdmulh_143>.4s, v28.4s
    zip1 v<zip1_144>.4s, v<add_136>.4s, v<add_140>.4s
    zip2 v<zip2_145>.4s, v<add_136>.4s, v<add_140>.4s
    zip1 v<zip1_146>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip2 v<zip2_147>.4s, v<mul_138>.4s, v<mul_142>.4s
    zip1 v<zip1_148>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip2 v<zip2_149>.2d, v<zip1_144>.2d, v<zip1_146>.2d
    zip1 v<zip1_150>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    zip2 v<zip2_151>.2d, v<zip2_145>.2d, v<zip2_147>.2d
    ldr q<twiddle_pairs_152>, [x6, #416]
    add v<add_153>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    sub v<sub_154>.4s, v<zip1_148>.4s, v<zip2_149>.4s
    mul v<mul_155>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[2]
    sqrdmulh v<sqrdmulh_156>.4s, v<sub_154>.4s, v<twiddle_pairs_152>.s[3]
    mls v<mul_155>.4s, v<sqrdmulh_156>.4s, v28.4s
    ldr q<twiddle_pairs_157>, [x6, #432]
    add v<add_158>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    sub v<sub_159>.4s, v<zip1_150>.4s, v<zip2_151>.4s
    mul v<mul_160>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[0]
    sqrdmulh v<sqrdmulh_161>.4s, v<sub_159>.4s, v<twiddle_pairs_157>.s[1]
    mls v<mul_160>.4s, v<sqrdmulh_161>.4s, v28.4s
    ldr q<twiddle_pairs_162>, [x6, #192]
    add v<add_163>.4s, v<add_153>.4s, v<add_158>.4s
    sub v<sub_164>.4s, v<add_153>.4s, v<add_158>.4s
    mul v<mul_165>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_166>.4s, v<sub_164>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_165>.4s, v<sqrdmulh_166>.4s, v28.4s
    add v<add_167>.4s, v<mul_155>.4s, v<mul_160>.4s
    sub v<sub_168>.4s, v<mul_155>.4s, v<mul_160>.4s
    mul v<mul_169>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[0]
    sqrdmulh v<sqrdmulh_170>.4s, v<sub_168>.4s, v<twiddle_pairs_162>.s[1]
    mls v<mul_169>.4s, v<sqrdmulh_170>.4s, v28.4s
    stp q<add_163>, q<add_167>, [x3, #896] // @slothy:writes=[ntt_work_896]
    stp q<mul_165>, q<mul_169>, [x3, #928] // @slothy:writes=[ntt_work_928]
    ldp q<load_lo_171>, q<load_hi_172>, [x3, #960] // @slothy:reads=[ntt_work_960]
    ldp q<load_lo_173>, q<load_hi_174>, [x3, #992] // @slothy:reads=[ntt_work_992]
    ldp q<load_lo_175>, q<load_hi_176>, [x8, #960]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #992]
    mul v<mul_179>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_180>.4s, v<load_lo_173>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_179>.4s, v<sqrdmulh_180>.4s, v28.4s
    add v<add_181>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    sub v<sub_182>.4s, v<load_lo_171>.4s, v<mul_179>.4s
    mul v<mul_183>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_184>.4s, v<load_hi_174>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_183>.4s, v<sqrdmulh_184>.4s, v28.4s
    add v<add_185>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    sub v<sub_186>.4s, v<load_hi_172>.4s, v<mul_183>.4s
    mul v<mul_187>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_188>.4s, v<add_185>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_187>.4s, v<sqrdmulh_188>.4s, v28.4s
    add v<add_189>.4s, v<add_181>.4s, v<mul_187>.4s
    sub v<sub_190>.4s, v<add_181>.4s, v<mul_187>.4s
    ldr q<twiddle_pairs_191>, [x4, #448]
    mul v<mul_192>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_193>.4s, v<sub_186>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_192>.4s, v<sqrdmulh_193>.4s, v28.4s
    add v<add_194>.4s, v<sub_182>.4s, v<mul_192>.4s
    sub v<sub_195>.4s, v<sub_182>.4s, v<mul_192>.4s
    zip1 v<zip1_196>.4s, v<add_189>.4s, v<sub_190>.4s
    zip2 v<zip2_197>.4s, v<add_189>.4s, v<sub_190>.4s
    zip1 v<zip1_198>.4s, v<add_194>.4s, v<sub_195>.4s
    zip2 v<zip2_199>.4s, v<add_194>.4s, v<sub_195>.4s
    zip1 v<zip1_200>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip2 v<zip2_201>.2d, v<zip1_196>.2d, v<zip1_198>.2d
    zip1 v<zip1_202>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    zip2 v<zip2_203>.2d, v<zip2_197>.2d, v<zip2_199>.2d
    ldp q<load_lo_204>, q<load_hi_205>, [x5, #480]
    mul v<mul_206>.4s, v<zip1_202>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_207>.4s, v<zip1_202>.4s, v<load_hi_205>.4s
    mls v<mul_206>.4s, v<sqrdmulh_207>.4s, v28.4s
    add v<add_208>.4s, v<zip1_200>.4s, v<mul_206>.4s
    sub v<sub_209>.4s, v<zip1_200>.4s, v<mul_206>.4s
    mul v<mul_210>.4s, v<zip2_203>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_211>.4s, v<zip2_203>.4s, v<load_hi_205>.4s
    mls v<mul_210>.4s, v<sqrdmulh_211>.4s, v28.4s
    add v<add_212>.4s, v<zip2_201>.4s, v<mul_210>.4s
    sub v<sub_213>.4s, v<zip2_201>.4s, v<mul_210>.4s
    ldr q<twiddle_214>, [x5, #1472]
    ldr q<quotient_factor_215>, [x5, #1488]
    mul v<mul_216>.4s, v<add_212>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_217>.4s, v<add_212>.4s, v<quotient_factor_215>.4s
    mls v<mul_216>.4s, v<sqrdmulh_217>.4s, v28.4s
    add v<add_218>.4s, v<add_208>.4s, v<mul_216>.4s
    sub v<sub_219>.4s, v<add_208>.4s, v<mul_216>.4s
    ldr q<twiddle_220>, [x5, #1504]
    ldr q<quotient_factor_221>, [x5, #1520]
    mul v<mul_222>.4s, v<sub_213>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_223>.4s, v<sub_213>.4s, v<quotient_factor_221>.4s
    mls v<mul_222>.4s, v<sqrdmulh_223>.4s, v28.4s
    add v<add_224>.4s, v<sub_209>.4s, v<mul_222>.4s
    sub v<sub_225>.4s, v<sub_209>.4s, v<mul_222>.4s
    mul v<mul_226>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_227>.4s, v<load_lo_177>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_226>.4s, v<sqrdmulh_227>.4s, v28.4s
    add v<add_228>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    sub v<sub_229>.4s, v<load_lo_175>.4s, v<mul_226>.4s
    mul v<mul_230>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[2]
    sqrdmulh v<sqrdmulh_231>.4s, v<load_hi_178>.4s, v<twiddle_pairs_9>.s[3]
    mls v<mul_230>.4s, v<sqrdmulh_231>.4s, v28.4s
    add v<add_232>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    sub v<sub_233>.4s, v<load_hi_176>.4s, v<mul_230>.4s
    mul v<mul_234>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[2]
    sqrdmulh v<sqrdmulh_235>.4s, v<add_232>.4s, v<twiddle_pairs_23>.s[3]
    mls v<mul_234>.4s, v<sqrdmulh_235>.4s, v28.4s
    add v<add_236>.4s, v<add_228>.4s, v<mul_234>.4s
    sub v<sub_237>.4s, v<add_228>.4s, v<mul_234>.4s
    mul v<mul_238>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[0]
    sqrdmulh v<sqrdmulh_239>.4s, v<sub_233>.4s, v<twiddle_pairs_191>.s[1]
    mls v<mul_238>.4s, v<sqrdmulh_239>.4s, v28.4s
    add v<add_240>.4s, v<sub_229>.4s, v<mul_238>.4s
    sub v<sub_241>.4s, v<sub_229>.4s, v<mul_238>.4s
    zip1 v<zip1_242>.4s, v<add_236>.4s, v<sub_237>.4s
    zip2 v<zip2_243>.4s, v<add_236>.4s, v<sub_237>.4s
    zip1 v<zip1_244>.4s, v<add_240>.4s, v<sub_241>.4s
    zip2 v<zip2_245>.4s, v<add_240>.4s, v<sub_241>.4s
    zip1 v<zip1_246>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip2 v<zip2_247>.2d, v<zip1_242>.2d, v<zip1_244>.2d
    zip1 v<zip1_248>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    zip2 v<zip2_249>.2d, v<zip2_243>.2d, v<zip2_245>.2d
    mul v<mul_250>.4s, v<zip1_248>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_251>.4s, v<zip1_248>.4s, v<load_hi_205>.4s
    mls v<mul_250>.4s, v<sqrdmulh_251>.4s, v28.4s
    add v<add_252>.4s, v<zip1_246>.4s, v<mul_250>.4s
    sub v<sub_253>.4s, v<zip1_246>.4s, v<mul_250>.4s
    mul v<mul_254>.4s, v<zip2_249>.4s, v<load_lo_204>.4s
    sqrdmulh v<sqrdmulh_255>.4s, v<zip2_249>.4s, v<load_hi_205>.4s
    mls v<mul_254>.4s, v<sqrdmulh_255>.4s, v28.4s
    add v<add_256>.4s, v<zip2_247>.4s, v<mul_254>.4s
    sub v<sub_257>.4s, v<zip2_247>.4s, v<mul_254>.4s
    mul v<mul_258>.4s, v<add_256>.4s, v<twiddle_214>.4s
    sqrdmulh v<sqrdmulh_259>.4s, v<add_256>.4s, v<quotient_factor_215>.4s
    mls v<mul_258>.4s, v<sqrdmulh_259>.4s, v28.4s
    add v<add_260>.4s, v<add_252>.4s, v<mul_258>.4s
    sub v<sub_261>.4s, v<add_252>.4s, v<mul_258>.4s
    mul v<mul_262>.4s, v<sub_257>.4s, v<twiddle_220>.4s
    sqrdmulh v<sqrdmulh_263>.4s, v<sub_257>.4s, v<quotient_factor_221>.4s
    mls v<mul_262>.4s, v<sqrdmulh_263>.4s, v28.4s
    add v<add_264>.4s, v<sub_253>.4s, v<mul_262>.4s
    sub v<sub_265>.4s, v<sub_253>.4s, v<mul_262>.4s
    sqdmulh v<sqdmulh_266>.4s, v<add_218>.4s, v<add_260>.4s
    mul v<mul_267>.4s, v<add_260>.4s, v29.4s
    mul v<mul_268>.4s, v<mul_267>.4s, v<add_218>.4s
    sqdmulh v<sqdmulh_269>.4s, v<mul_268>.4s, v28.4s
    sub v<sub_270>.4s, v<sqdmulh_266>.4s, v<sqdmulh_269>.4s
    sshr v<montgomery_product_271>.4s, v<sub_270>.4s, #1
    sqdmulh v<sqdmulh_272>.4s, v<sub_219>.4s, v<sub_261>.4s
    mul v<mul_273>.4s, v<sub_261>.4s, v29.4s
    mul v<mul_274>.4s, v<mul_273>.4s, v<sub_219>.4s
    sqdmulh v<sqdmulh_275>.4s, v<mul_274>.4s, v28.4s
    sub v<sub_276>.4s, v<sqdmulh_272>.4s, v<sqdmulh_275>.4s
    sshr v<montgomery_product_277>.4s, v<sub_276>.4s, #1
    sqdmulh v<sqdmulh_278>.4s, v<add_224>.4s, v<add_264>.4s
    mul v<mul_279>.4s, v<add_264>.4s, v29.4s
    mul v<mul_280>.4s, v<mul_279>.4s, v<add_224>.4s
    sqdmulh v<sqdmulh_281>.4s, v<mul_280>.4s, v28.4s
    sub v<sub_282>.4s, v<sqdmulh_278>.4s, v<sqdmulh_281>.4s
    sshr v<montgomery_product_283>.4s, v<sub_282>.4s, #1
    sqdmulh v<sqdmulh_284>.4s, v<sub_225>.4s, v<sub_265>.4s
    mul v<mul_285>.4s, v<sub_265>.4s, v29.4s
    mul v<mul_286>.4s, v<mul_285>.4s, v<sub_225>.4s
    sqdmulh v<sqdmulh_287>.4s, v<mul_286>.4s, v28.4s
    sub v<sub_288>.4s, v<sqdmulh_284>.4s, v<sqdmulh_287>.4s
    sshr v<montgomery_product_289>.4s, v<sub_288>.4s, #1
    ldr q<twiddle_290>, [x7, #1472]
    ldr q<quotient_factor_291>, [x7, #1488]
    add v<add_292>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    sub v<sub_293>.4s, v<montgomery_product_271>.4s, v<montgomery_product_277>.4s
    mul v<mul_294>.4s, v<sub_293>.4s, v<twiddle_290>.4s
    sqrdmulh v<sqrdmulh_295>.4s, v<sub_293>.4s, v<quotient_factor_291>.4s
    mls v<mul_294>.4s, v<sqrdmulh_295>.4s, v28.4s
    ldr q<twiddle_296>, [x7, #1504]
    ldr q<quotient_factor_297>, [x7, #1520]
    add v<add_298>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    sub v<sub_299>.4s, v<montgomery_product_283>.4s, v<montgomery_product_289>.4s
    mul v<mul_300>.4s, v<sub_299>.4s, v<twiddle_296>.4s
    sqrdmulh v<sqrdmulh_301>.4s, v<sub_299>.4s, v<quotient_factor_297>.4s
    mls v<mul_300>.4s, v<sqrdmulh_301>.4s, v28.4s
    ldp q<load_lo_302>, q<load_hi_303>, [x7, #480]
    add v<add_304>.4s, v<add_292>.4s, v<add_298>.4s
    sub v<sub_305>.4s, v<add_292>.4s, v<add_298>.4s
    mul v<mul_306>.4s, v<sub_305>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_307>.4s, v<sub_305>.4s, v<load_hi_303>.4s
    mls v<mul_306>.4s, v<sqrdmulh_307>.4s, v28.4s
    add v<add_308>.4s, v<mul_294>.4s, v<mul_300>.4s
    sub v<sub_309>.4s, v<mul_294>.4s, v<mul_300>.4s
    mul v<mul_310>.4s, v<sub_309>.4s, v<load_lo_302>.4s
    sqrdmulh v<sqrdmulh_311>.4s, v<sub_309>.4s, v<load_hi_303>.4s
    mls v<mul_310>.4s, v<sqrdmulh_311>.4s, v28.4s
    zip1 v<zip1_312>.4s, v<add_304>.4s, v<add_308>.4s
    zip2 v<zip2_313>.4s, v<add_304>.4s, v<add_308>.4s
    zip1 v<zip1_314>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip2 v<zip2_315>.4s, v<mul_306>.4s, v<mul_310>.4s
    zip1 v<zip1_316>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip2 v<zip2_317>.2d, v<zip1_312>.2d, v<zip1_314>.2d
    zip1 v<zip1_318>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    zip2 v<zip2_319>.2d, v<zip2_313>.2d, v<zip2_315>.2d
    add v<add_320>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    sub v<sub_321>.4s, v<zip1_316>.4s, v<zip2_317>.4s
    mul v<mul_322>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[2]
    sqrdmulh v<sqrdmulh_323>.4s, v<sub_321>.4s, v<twiddle_pairs_157>.s[3]
    mls v<mul_322>.4s, v<sqrdmulh_323>.4s, v28.4s
    ldr q<twiddle_pairs_324>, [x6, #448]
    add v<add_325>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    sub v<sub_326>.4s, v<zip1_318>.4s, v<zip2_319>.4s
    mul v<mul_327>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[0]
    sqrdmulh v<sqrdmulh_328>.4s, v<sub_326>.4s, v<twiddle_pairs_324>.s[1]
    mls v<mul_327>.4s, v<sqrdmulh_328>.4s, v28.4s
    add v<add_329>.4s, v<add_320>.4s, v<add_325>.4s
    sub v<sub_330>.4s, v<add_320>.4s, v<add_325>.4s
    mul v<mul_331>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_332>.4s, v<sub_330>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_331>.4s, v<sqrdmulh_332>.4s, v28.4s
    add v<add_333>.4s, v<mul_322>.4s, v<mul_327>.4s
    sub v<sub_334>.4s, v<mul_322>.4s, v<mul_327>.4s
    mul v<mul_335>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[2]
    sqrdmulh v<sqrdmulh_336>.4s, v<sub_334>.4s, v<twiddle_pairs_162>.s[3]
    mls v<mul_335>.4s, v<sqrdmulh_336>.4s, v28.4s
    stp q<add_329>, q<add_333>, [x3, #960] // @slothy:writes=[ntt_work_960]
    stp q<mul_331>, q<mul_335>, [x3, #992] // @slothy:writes=[ntt_work_992]
slothy_zone15_end:

    // Inverse high layers, column 0.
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
    add v<add_17>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    ldr q<twiddle_pairs_19>, [x6, #32]
    add v<add_20>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_21>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_22>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[0]
    sqrdmulh v<sqrdmulh_23>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[1]
    mls v<mul_22>.4s, v<sqrdmulh_23>.4s, v28.4s
    add v<add_24>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_25>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_26>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[2]
    sqrdmulh v<sqrdmulh_27>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[3]
    mls v<mul_26>.4s, v<sqrdmulh_27>.4s, v28.4s
    ldr q<twiddle_pairs_28>, [x6, #48]
    add v<add_29>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_30>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_31>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_34>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_35>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr q<twiddle_pairs_37>, [x6, #64]
    add v<add_38>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_39>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_40>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_43>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_44>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[2]
    sqrdmulh v<sqrdmulh_45>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[3]
    mls v<mul_44>.4s, v<sqrdmulh_45>.4s, v28.4s
    ldr q<twiddle_pairs_46>, [x6, #80]
    add v<add_47>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_48>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_49>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[0]
    sqrdmulh v<sqrdmulh_50>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[1]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<add_17>.4s, v<add_20>.4s
    sub v<sub_52>.4s, v<add_17>.4s, v<add_20>.4s
    ldr q<twiddle_pairs_53>, [x6, #0]
    add v<add_54>.4s, v<add_24>.4s, v<add_29>.4s
    sub v<sub_55>.4s, v<add_24>.4s, v<add_29>.4s
    mul v<mul_56>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    ldr q<twiddle_pairs_58>, [x6, #16]
    add v<add_59>.4s, v<add_33>.4s, v<add_38>.4s
    sub v<sub_60>.4s, v<add_33>.4s, v<add_38>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_42>.4s, v<add_47>.4s
    sub v<sub_64>.4s, v<add_42>.4s, v<add_47>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_18>.4s, v<mul_22>.4s
    sub v<sub_68>.4s, v<sub_18>.4s, v<mul_22>.4s
    add v<add_69>.4s, v<mul_26>.4s, v<mul_31>.4s
    sub v<sub_70>.4s, v<mul_26>.4s, v<mul_31>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_35>.4s, v<mul_40>.4s
    sub v<sub_74>.4s, v<mul_35>.4s, v<mul_40>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<mul_44>.4s, v<mul_49>.4s
    sub v<sub_78>.4s, v<mul_44>.4s, v<mul_49>.4s
    mul v<mul_79>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<add_51>.4s, v<add_54>.4s
    sub v<sub_82>.4s, v<add_51>.4s, v<add_54>.4s
    add v<add_83>.4s, v<add_59>.4s, v<add_63>.4s
    sub v<sub_84>.4s, v<add_59>.4s, v<add_63>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_67>.4s, v<add_69>.4s
    sub v<sub_88>.4s, v<add_67>.4s, v<add_69>.4s
    add v<add_89>.4s, v<add_73>.4s, v<add_77>.4s
    sub v<sub_90>.4s, v<add_73>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_52>.4s, v<mul_56>.4s
    sub v<sub_94>.4s, v<sub_52>.4s, v<mul_56>.4s
    add v<add_95>.4s, v<mul_61>.4s, v<mul_65>.4s
    sub v<sub_96>.4s, v<mul_61>.4s, v<mul_65>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<sub_68>.4s, v<mul_71>.4s
    sub v<sub_100>.4s, v<sub_68>.4s, v<mul_71>.4s
    add v<add_101>.4s, v<mul_75>.4s, v<mul_79>.4s
    sub v<sub_102>.4s, v<mul_75>.4s, v<mul_79>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<add_83>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<add_83>.4s
    add v<add_107>.4s, v<add_87>.4s, v<add_89>.4s
    sub v<sub_108>.4s, v<add_87>.4s, v<add_89>.4s
    add v<add_109>.4s, v<add_93>.4s, v<add_95>.4s
    sub v<sub_110>.4s, v<add_93>.4s, v<add_95>.4s
    add v<add_111>.4s, v<add_99>.4s, v<add_101>.4s
    sub v<sub_112>.4s, v<add_99>.4s, v<add_101>.4s
    add v<add_113>.4s, v<sub_82>.4s, v<mul_85>.4s
    sub v<sub_114>.4s, v<sub_82>.4s, v<mul_85>.4s
    add v<add_115>.4s, v<sub_88>.4s, v<mul_91>.4s
    sub v<sub_116>.4s, v<sub_88>.4s, v<mul_91>.4s
    add v<add_117>.4s, v<sub_94>.4s, v<mul_97>.4s
    sub v<sub_118>.4s, v<sub_94>.4s, v<mul_97>.4s
    add v<add_119>.4s, v<sub_100>.4s, v<mul_103>.4s
    sub v<sub_120>.4s, v<sub_100>.4s, v<mul_103>.4s
    srshr v<center_quotient_121>.4s, v<add_105>.4s, #23
    mls v<add_105>.4s, v<center_quotient_121>.4s, v28.4s
    sshr v<sign_122>.4s, v<add_105>.4s, #31
    and v<and_123>.16b, v<sign_122>.16b, v28.16b
    add v<add_124>.4s, v<add_105>.4s, v<and_123>.4s
    str q<add_124>, [x8, #0]
    srshr v<center_quotient_125>.4s, v<add_107>.4s, #23
    mls v<add_107>.4s, v<center_quotient_125>.4s, v28.4s
    sshr v<sign_126>.4s, v<add_107>.4s, #31
    and v<and_127>.16b, v<sign_126>.16b, v28.16b
    add v<add_128>.4s, v<add_107>.4s, v<and_127>.4s
    str q<add_128>, [x8, #64]
    srshr v<center_quotient_129>.4s, v<add_109>.4s, #23
    mls v<add_109>.4s, v<center_quotient_129>.4s, v28.4s
    sshr v<sign_130>.4s, v<add_109>.4s, #31
    and v<and_131>.16b, v<sign_130>.16b, v28.16b
    add v<add_132>.4s, v<add_109>.4s, v<and_131>.4s
    str q<add_132>, [x8, #128]
    srshr v<center_quotient_133>.4s, v<add_111>.4s, #23
    mls v<add_111>.4s, v<center_quotient_133>.4s, v28.4s
    sshr v<sign_134>.4s, v<add_111>.4s, #31
    and v<and_135>.16b, v<sign_134>.16b, v28.16b
    add v<add_136>.4s, v<add_111>.4s, v<and_135>.4s
    str q<add_136>, [x8, #192]
    srshr v<center_quotient_137>.4s, v<add_113>.4s, #23
    mls v<add_113>.4s, v<center_quotient_137>.4s, v28.4s
    sshr v<sign_138>.4s, v<add_113>.4s, #31
    and v<and_139>.16b, v<sign_138>.16b, v28.16b
    add v<add_140>.4s, v<add_113>.4s, v<and_139>.4s
    str q<add_140>, [x8, #256]
    srshr v<center_quotient_141>.4s, v<add_115>.4s, #23
    mls v<add_115>.4s, v<center_quotient_141>.4s, v28.4s
    sshr v<sign_142>.4s, v<add_115>.4s, #31
    and v<and_143>.16b, v<sign_142>.16b, v28.16b
    add v<add_144>.4s, v<add_115>.4s, v<and_143>.4s
    str q<add_144>, [x8, #320]
    srshr v<center_quotient_145>.4s, v<add_117>.4s, #23
    mls v<add_117>.4s, v<center_quotient_145>.4s, v28.4s
    sshr v<sign_146>.4s, v<add_117>.4s, #31
    and v<and_147>.16b, v<sign_146>.16b, v28.16b
    add v<add_148>.4s, v<add_117>.4s, v<and_147>.4s
    str q<add_148>, [x8, #384]
    srshr v<center_quotient_149>.4s, v<add_119>.4s, #23
    mls v<add_119>.4s, v<center_quotient_149>.4s, v28.4s
    sshr v<sign_150>.4s, v<add_119>.4s, #31
    and v<and_151>.16b, v<sign_150>.16b, v28.16b
    add v<add_152>.4s, v<add_119>.4s, v<and_151>.4s
    str q<add_152>, [x8, #448]
    srshr v<center_quotient_153>.4s, v<sub_106>.4s, #23
    mls v<sub_106>.4s, v<center_quotient_153>.4s, v28.4s
    sshr v<sign_154>.4s, v<sub_106>.4s, #31
    and v<and_155>.16b, v<sign_154>.16b, v28.16b
    add v<add_156>.4s, v<sub_106>.4s, v<and_155>.4s
    str q<add_156>, [x8, #512]
    srshr v<center_quotient_157>.4s, v<sub_108>.4s, #23
    mls v<sub_108>.4s, v<center_quotient_157>.4s, v28.4s
    sshr v<sign_158>.4s, v<sub_108>.4s, #31
    and v<and_159>.16b, v<sign_158>.16b, v28.16b
    add v<add_160>.4s, v<sub_108>.4s, v<and_159>.4s
    str q<add_160>, [x8, #576]
    srshr v<center_quotient_161>.4s, v<sub_110>.4s, #23
    mls v<sub_110>.4s, v<center_quotient_161>.4s, v28.4s
    sshr v<sign_162>.4s, v<sub_110>.4s, #31
    and v<and_163>.16b, v<sign_162>.16b, v28.16b
    add v<add_164>.4s, v<sub_110>.4s, v<and_163>.4s
    str q<add_164>, [x8, #640]
    srshr v<center_quotient_165>.4s, v<sub_112>.4s, #23
    mls v<sub_112>.4s, v<center_quotient_165>.4s, v28.4s
    sshr v<sign_166>.4s, v<sub_112>.4s, #31
    and v<and_167>.16b, v<sign_166>.16b, v28.16b
    add v<add_168>.4s, v<sub_112>.4s, v<and_167>.4s
    str q<add_168>, [x8, #704]
    srshr v<center_quotient_169>.4s, v<sub_114>.4s, #23
    mls v<sub_114>.4s, v<center_quotient_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<sub_114>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<sub_114>.4s, v<and_171>.4s
    str q<add_172>, [x8, #768]
    srshr v<center_quotient_173>.4s, v<sub_116>.4s, #23
    mls v<sub_116>.4s, v<center_quotient_173>.4s, v28.4s
    sshr v<sign_174>.4s, v<sub_116>.4s, #31
    and v<and_175>.16b, v<sign_174>.16b, v28.16b
    add v<add_176>.4s, v<sub_116>.4s, v<and_175>.4s
    str q<add_176>, [x8, #832]
    srshr v<center_quotient_177>.4s, v<sub_118>.4s, #23
    mls v<sub_118>.4s, v<center_quotient_177>.4s, v28.4s
    sshr v<sign_178>.4s, v<sub_118>.4s, #31
    and v<and_179>.16b, v<sign_178>.16b, v28.16b
    add v<add_180>.4s, v<sub_118>.4s, v<and_179>.4s
    str q<add_180>, [x8, #896]
    srshr v<center_quotient_181>.4s, v<sub_120>.4s, #23
    mls v<sub_120>.4s, v<center_quotient_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<sub_120>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<sub_120>.4s, v<and_183>.4s
    str q<add_184>, [x8, #960]
slothy_zone16_end:

    // Inverse high layers, column 4.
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
    add v<add_17>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    ldr q<twiddle_pairs_19>, [x6, #32]
    add v<add_20>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_21>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_22>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[0]
    sqrdmulh v<sqrdmulh_23>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[1]
    mls v<mul_22>.4s, v<sqrdmulh_23>.4s, v28.4s
    add v<add_24>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_25>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_26>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[2]
    sqrdmulh v<sqrdmulh_27>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[3]
    mls v<mul_26>.4s, v<sqrdmulh_27>.4s, v28.4s
    ldr q<twiddle_pairs_28>, [x6, #48]
    add v<add_29>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_30>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_31>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_34>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_35>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr q<twiddle_pairs_37>, [x6, #64]
    add v<add_38>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_39>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_40>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_43>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_44>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[2]
    sqrdmulh v<sqrdmulh_45>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[3]
    mls v<mul_44>.4s, v<sqrdmulh_45>.4s, v28.4s
    ldr q<twiddle_pairs_46>, [x6, #80]
    add v<add_47>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_48>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_49>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[0]
    sqrdmulh v<sqrdmulh_50>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[1]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<add_17>.4s, v<add_20>.4s
    sub v<sub_52>.4s, v<add_17>.4s, v<add_20>.4s
    ldr q<twiddle_pairs_53>, [x6, #0]
    add v<add_54>.4s, v<add_24>.4s, v<add_29>.4s
    sub v<sub_55>.4s, v<add_24>.4s, v<add_29>.4s
    mul v<mul_56>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    ldr q<twiddle_pairs_58>, [x6, #16]
    add v<add_59>.4s, v<add_33>.4s, v<add_38>.4s
    sub v<sub_60>.4s, v<add_33>.4s, v<add_38>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_42>.4s, v<add_47>.4s
    sub v<sub_64>.4s, v<add_42>.4s, v<add_47>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_18>.4s, v<mul_22>.4s
    sub v<sub_68>.4s, v<sub_18>.4s, v<mul_22>.4s
    add v<add_69>.4s, v<mul_26>.4s, v<mul_31>.4s
    sub v<sub_70>.4s, v<mul_26>.4s, v<mul_31>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_35>.4s, v<mul_40>.4s
    sub v<sub_74>.4s, v<mul_35>.4s, v<mul_40>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<mul_44>.4s, v<mul_49>.4s
    sub v<sub_78>.4s, v<mul_44>.4s, v<mul_49>.4s
    mul v<mul_79>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<add_51>.4s, v<add_54>.4s
    sub v<sub_82>.4s, v<add_51>.4s, v<add_54>.4s
    add v<add_83>.4s, v<add_59>.4s, v<add_63>.4s
    sub v<sub_84>.4s, v<add_59>.4s, v<add_63>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_67>.4s, v<add_69>.4s
    sub v<sub_88>.4s, v<add_67>.4s, v<add_69>.4s
    add v<add_89>.4s, v<add_73>.4s, v<add_77>.4s
    sub v<sub_90>.4s, v<add_73>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_52>.4s, v<mul_56>.4s
    sub v<sub_94>.4s, v<sub_52>.4s, v<mul_56>.4s
    add v<add_95>.4s, v<mul_61>.4s, v<mul_65>.4s
    sub v<sub_96>.4s, v<mul_61>.4s, v<mul_65>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<sub_68>.4s, v<mul_71>.4s
    sub v<sub_100>.4s, v<sub_68>.4s, v<mul_71>.4s
    add v<add_101>.4s, v<mul_75>.4s, v<mul_79>.4s
    sub v<sub_102>.4s, v<mul_75>.4s, v<mul_79>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<add_83>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<add_83>.4s
    add v<add_107>.4s, v<add_87>.4s, v<add_89>.4s
    sub v<sub_108>.4s, v<add_87>.4s, v<add_89>.4s
    add v<add_109>.4s, v<add_93>.4s, v<add_95>.4s
    sub v<sub_110>.4s, v<add_93>.4s, v<add_95>.4s
    add v<add_111>.4s, v<add_99>.4s, v<add_101>.4s
    sub v<sub_112>.4s, v<add_99>.4s, v<add_101>.4s
    add v<add_113>.4s, v<sub_82>.4s, v<mul_85>.4s
    sub v<sub_114>.4s, v<sub_82>.4s, v<mul_85>.4s
    add v<add_115>.4s, v<sub_88>.4s, v<mul_91>.4s
    sub v<sub_116>.4s, v<sub_88>.4s, v<mul_91>.4s
    add v<add_117>.4s, v<sub_94>.4s, v<mul_97>.4s
    sub v<sub_118>.4s, v<sub_94>.4s, v<mul_97>.4s
    add v<add_119>.4s, v<sub_100>.4s, v<mul_103>.4s
    sub v<sub_120>.4s, v<sub_100>.4s, v<mul_103>.4s
    srshr v<center_quotient_121>.4s, v<add_105>.4s, #23
    mls v<add_105>.4s, v<center_quotient_121>.4s, v28.4s
    sshr v<sign_122>.4s, v<add_105>.4s, #31
    and v<and_123>.16b, v<sign_122>.16b, v28.16b
    add v<add_124>.4s, v<add_105>.4s, v<and_123>.4s
    str q<add_124>, [x8, #16]
    srshr v<center_quotient_125>.4s, v<add_107>.4s, #23
    mls v<add_107>.4s, v<center_quotient_125>.4s, v28.4s
    sshr v<sign_126>.4s, v<add_107>.4s, #31
    and v<and_127>.16b, v<sign_126>.16b, v28.16b
    add v<add_128>.4s, v<add_107>.4s, v<and_127>.4s
    str q<add_128>, [x8, #80]
    srshr v<center_quotient_129>.4s, v<add_109>.4s, #23
    mls v<add_109>.4s, v<center_quotient_129>.4s, v28.4s
    sshr v<sign_130>.4s, v<add_109>.4s, #31
    and v<and_131>.16b, v<sign_130>.16b, v28.16b
    add v<add_132>.4s, v<add_109>.4s, v<and_131>.4s
    str q<add_132>, [x8, #144]
    srshr v<center_quotient_133>.4s, v<add_111>.4s, #23
    mls v<add_111>.4s, v<center_quotient_133>.4s, v28.4s
    sshr v<sign_134>.4s, v<add_111>.4s, #31
    and v<and_135>.16b, v<sign_134>.16b, v28.16b
    add v<add_136>.4s, v<add_111>.4s, v<and_135>.4s
    str q<add_136>, [x8, #208]
    srshr v<center_quotient_137>.4s, v<add_113>.4s, #23
    mls v<add_113>.4s, v<center_quotient_137>.4s, v28.4s
    sshr v<sign_138>.4s, v<add_113>.4s, #31
    and v<and_139>.16b, v<sign_138>.16b, v28.16b
    add v<add_140>.4s, v<add_113>.4s, v<and_139>.4s
    str q<add_140>, [x8, #272]
    srshr v<center_quotient_141>.4s, v<add_115>.4s, #23
    mls v<add_115>.4s, v<center_quotient_141>.4s, v28.4s
    sshr v<sign_142>.4s, v<add_115>.4s, #31
    and v<and_143>.16b, v<sign_142>.16b, v28.16b
    add v<add_144>.4s, v<add_115>.4s, v<and_143>.4s
    str q<add_144>, [x8, #336]
    srshr v<center_quotient_145>.4s, v<add_117>.4s, #23
    mls v<add_117>.4s, v<center_quotient_145>.4s, v28.4s
    sshr v<sign_146>.4s, v<add_117>.4s, #31
    and v<and_147>.16b, v<sign_146>.16b, v28.16b
    add v<add_148>.4s, v<add_117>.4s, v<and_147>.4s
    str q<add_148>, [x8, #400]
    srshr v<center_quotient_149>.4s, v<add_119>.4s, #23
    mls v<add_119>.4s, v<center_quotient_149>.4s, v28.4s
    sshr v<sign_150>.4s, v<add_119>.4s, #31
    and v<and_151>.16b, v<sign_150>.16b, v28.16b
    add v<add_152>.4s, v<add_119>.4s, v<and_151>.4s
    str q<add_152>, [x8, #464]
    srshr v<center_quotient_153>.4s, v<sub_106>.4s, #23
    mls v<sub_106>.4s, v<center_quotient_153>.4s, v28.4s
    sshr v<sign_154>.4s, v<sub_106>.4s, #31
    and v<and_155>.16b, v<sign_154>.16b, v28.16b
    add v<add_156>.4s, v<sub_106>.4s, v<and_155>.4s
    str q<add_156>, [x8, #528]
    srshr v<center_quotient_157>.4s, v<sub_108>.4s, #23
    mls v<sub_108>.4s, v<center_quotient_157>.4s, v28.4s
    sshr v<sign_158>.4s, v<sub_108>.4s, #31
    and v<and_159>.16b, v<sign_158>.16b, v28.16b
    add v<add_160>.4s, v<sub_108>.4s, v<and_159>.4s
    str q<add_160>, [x8, #592]
    srshr v<center_quotient_161>.4s, v<sub_110>.4s, #23
    mls v<sub_110>.4s, v<center_quotient_161>.4s, v28.4s
    sshr v<sign_162>.4s, v<sub_110>.4s, #31
    and v<and_163>.16b, v<sign_162>.16b, v28.16b
    add v<add_164>.4s, v<sub_110>.4s, v<and_163>.4s
    str q<add_164>, [x8, #656]
    srshr v<center_quotient_165>.4s, v<sub_112>.4s, #23
    mls v<sub_112>.4s, v<center_quotient_165>.4s, v28.4s
    sshr v<sign_166>.4s, v<sub_112>.4s, #31
    and v<and_167>.16b, v<sign_166>.16b, v28.16b
    add v<add_168>.4s, v<sub_112>.4s, v<and_167>.4s
    str q<add_168>, [x8, #720]
    srshr v<center_quotient_169>.4s, v<sub_114>.4s, #23
    mls v<sub_114>.4s, v<center_quotient_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<sub_114>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<sub_114>.4s, v<and_171>.4s
    str q<add_172>, [x8, #784]
    srshr v<center_quotient_173>.4s, v<sub_116>.4s, #23
    mls v<sub_116>.4s, v<center_quotient_173>.4s, v28.4s
    sshr v<sign_174>.4s, v<sub_116>.4s, #31
    and v<and_175>.16b, v<sign_174>.16b, v28.16b
    add v<add_176>.4s, v<sub_116>.4s, v<and_175>.4s
    str q<add_176>, [x8, #848]
    srshr v<center_quotient_177>.4s, v<sub_118>.4s, #23
    mls v<sub_118>.4s, v<center_quotient_177>.4s, v28.4s
    sshr v<sign_178>.4s, v<sub_118>.4s, #31
    and v<and_179>.16b, v<sign_178>.16b, v28.16b
    add v<add_180>.4s, v<sub_118>.4s, v<and_179>.4s
    str q<add_180>, [x8, #912]
    srshr v<center_quotient_181>.4s, v<sub_120>.4s, #23
    mls v<sub_120>.4s, v<center_quotient_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<sub_120>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<sub_120>.4s, v<and_183>.4s
    str q<add_184>, [x8, #976]
slothy_zone17_end:

    // Inverse high layers, column 8.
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
    add v<add_17>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    ldr q<twiddle_pairs_19>, [x6, #32]
    add v<add_20>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_21>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_22>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[0]
    sqrdmulh v<sqrdmulh_23>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[1]
    mls v<mul_22>.4s, v<sqrdmulh_23>.4s, v28.4s
    add v<add_24>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_25>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_26>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[2]
    sqrdmulh v<sqrdmulh_27>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[3]
    mls v<mul_26>.4s, v<sqrdmulh_27>.4s, v28.4s
    ldr q<twiddle_pairs_28>, [x6, #48]
    add v<add_29>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_30>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_31>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_34>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_35>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr q<twiddle_pairs_37>, [x6, #64]
    add v<add_38>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_39>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_40>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_43>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_44>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[2]
    sqrdmulh v<sqrdmulh_45>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[3]
    mls v<mul_44>.4s, v<sqrdmulh_45>.4s, v28.4s
    ldr q<twiddle_pairs_46>, [x6, #80]
    add v<add_47>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_48>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_49>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[0]
    sqrdmulh v<sqrdmulh_50>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[1]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<add_17>.4s, v<add_20>.4s
    sub v<sub_52>.4s, v<add_17>.4s, v<add_20>.4s
    ldr q<twiddle_pairs_53>, [x6, #0]
    add v<add_54>.4s, v<add_24>.4s, v<add_29>.4s
    sub v<sub_55>.4s, v<add_24>.4s, v<add_29>.4s
    mul v<mul_56>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    ldr q<twiddle_pairs_58>, [x6, #16]
    add v<add_59>.4s, v<add_33>.4s, v<add_38>.4s
    sub v<sub_60>.4s, v<add_33>.4s, v<add_38>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_42>.4s, v<add_47>.4s
    sub v<sub_64>.4s, v<add_42>.4s, v<add_47>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_18>.4s, v<mul_22>.4s
    sub v<sub_68>.4s, v<sub_18>.4s, v<mul_22>.4s
    add v<add_69>.4s, v<mul_26>.4s, v<mul_31>.4s
    sub v<sub_70>.4s, v<mul_26>.4s, v<mul_31>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_35>.4s, v<mul_40>.4s
    sub v<sub_74>.4s, v<mul_35>.4s, v<mul_40>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<mul_44>.4s, v<mul_49>.4s
    sub v<sub_78>.4s, v<mul_44>.4s, v<mul_49>.4s
    mul v<mul_79>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<add_51>.4s, v<add_54>.4s
    sub v<sub_82>.4s, v<add_51>.4s, v<add_54>.4s
    add v<add_83>.4s, v<add_59>.4s, v<add_63>.4s
    sub v<sub_84>.4s, v<add_59>.4s, v<add_63>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_67>.4s, v<add_69>.4s
    sub v<sub_88>.4s, v<add_67>.4s, v<add_69>.4s
    add v<add_89>.4s, v<add_73>.4s, v<add_77>.4s
    sub v<sub_90>.4s, v<add_73>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_52>.4s, v<mul_56>.4s
    sub v<sub_94>.4s, v<sub_52>.4s, v<mul_56>.4s
    add v<add_95>.4s, v<mul_61>.4s, v<mul_65>.4s
    sub v<sub_96>.4s, v<mul_61>.4s, v<mul_65>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<sub_68>.4s, v<mul_71>.4s
    sub v<sub_100>.4s, v<sub_68>.4s, v<mul_71>.4s
    add v<add_101>.4s, v<mul_75>.4s, v<mul_79>.4s
    sub v<sub_102>.4s, v<mul_75>.4s, v<mul_79>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<add_83>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<add_83>.4s
    add v<add_107>.4s, v<add_87>.4s, v<add_89>.4s
    sub v<sub_108>.4s, v<add_87>.4s, v<add_89>.4s
    add v<add_109>.4s, v<add_93>.4s, v<add_95>.4s
    sub v<sub_110>.4s, v<add_93>.4s, v<add_95>.4s
    add v<add_111>.4s, v<add_99>.4s, v<add_101>.4s
    sub v<sub_112>.4s, v<add_99>.4s, v<add_101>.4s
    add v<add_113>.4s, v<sub_82>.4s, v<mul_85>.4s
    sub v<sub_114>.4s, v<sub_82>.4s, v<mul_85>.4s
    add v<add_115>.4s, v<sub_88>.4s, v<mul_91>.4s
    sub v<sub_116>.4s, v<sub_88>.4s, v<mul_91>.4s
    add v<add_117>.4s, v<sub_94>.4s, v<mul_97>.4s
    sub v<sub_118>.4s, v<sub_94>.4s, v<mul_97>.4s
    add v<add_119>.4s, v<sub_100>.4s, v<mul_103>.4s
    sub v<sub_120>.4s, v<sub_100>.4s, v<mul_103>.4s
    srshr v<center_quotient_121>.4s, v<add_105>.4s, #23
    mls v<add_105>.4s, v<center_quotient_121>.4s, v28.4s
    sshr v<sign_122>.4s, v<add_105>.4s, #31
    and v<and_123>.16b, v<sign_122>.16b, v28.16b
    add v<add_124>.4s, v<add_105>.4s, v<and_123>.4s
    str q<add_124>, [x8, #32]
    srshr v<center_quotient_125>.4s, v<add_107>.4s, #23
    mls v<add_107>.4s, v<center_quotient_125>.4s, v28.4s
    sshr v<sign_126>.4s, v<add_107>.4s, #31
    and v<and_127>.16b, v<sign_126>.16b, v28.16b
    add v<add_128>.4s, v<add_107>.4s, v<and_127>.4s
    str q<add_128>, [x8, #96]
    srshr v<center_quotient_129>.4s, v<add_109>.4s, #23
    mls v<add_109>.4s, v<center_quotient_129>.4s, v28.4s
    sshr v<sign_130>.4s, v<add_109>.4s, #31
    and v<and_131>.16b, v<sign_130>.16b, v28.16b
    add v<add_132>.4s, v<add_109>.4s, v<and_131>.4s
    str q<add_132>, [x8, #160]
    srshr v<center_quotient_133>.4s, v<add_111>.4s, #23
    mls v<add_111>.4s, v<center_quotient_133>.4s, v28.4s
    sshr v<sign_134>.4s, v<add_111>.4s, #31
    and v<and_135>.16b, v<sign_134>.16b, v28.16b
    add v<add_136>.4s, v<add_111>.4s, v<and_135>.4s
    str q<add_136>, [x8, #224]
    srshr v<center_quotient_137>.4s, v<add_113>.4s, #23
    mls v<add_113>.4s, v<center_quotient_137>.4s, v28.4s
    sshr v<sign_138>.4s, v<add_113>.4s, #31
    and v<and_139>.16b, v<sign_138>.16b, v28.16b
    add v<add_140>.4s, v<add_113>.4s, v<and_139>.4s
    str q<add_140>, [x8, #288]
    srshr v<center_quotient_141>.4s, v<add_115>.4s, #23
    mls v<add_115>.4s, v<center_quotient_141>.4s, v28.4s
    sshr v<sign_142>.4s, v<add_115>.4s, #31
    and v<and_143>.16b, v<sign_142>.16b, v28.16b
    add v<add_144>.4s, v<add_115>.4s, v<and_143>.4s
    str q<add_144>, [x8, #352]
    srshr v<center_quotient_145>.4s, v<add_117>.4s, #23
    mls v<add_117>.4s, v<center_quotient_145>.4s, v28.4s
    sshr v<sign_146>.4s, v<add_117>.4s, #31
    and v<and_147>.16b, v<sign_146>.16b, v28.16b
    add v<add_148>.4s, v<add_117>.4s, v<and_147>.4s
    str q<add_148>, [x8, #416]
    srshr v<center_quotient_149>.4s, v<add_119>.4s, #23
    mls v<add_119>.4s, v<center_quotient_149>.4s, v28.4s
    sshr v<sign_150>.4s, v<add_119>.4s, #31
    and v<and_151>.16b, v<sign_150>.16b, v28.16b
    add v<add_152>.4s, v<add_119>.4s, v<and_151>.4s
    str q<add_152>, [x8, #480]
    srshr v<center_quotient_153>.4s, v<sub_106>.4s, #23
    mls v<sub_106>.4s, v<center_quotient_153>.4s, v28.4s
    sshr v<sign_154>.4s, v<sub_106>.4s, #31
    and v<and_155>.16b, v<sign_154>.16b, v28.16b
    add v<add_156>.4s, v<sub_106>.4s, v<and_155>.4s
    str q<add_156>, [x8, #544]
    srshr v<center_quotient_157>.4s, v<sub_108>.4s, #23
    mls v<sub_108>.4s, v<center_quotient_157>.4s, v28.4s
    sshr v<sign_158>.4s, v<sub_108>.4s, #31
    and v<and_159>.16b, v<sign_158>.16b, v28.16b
    add v<add_160>.4s, v<sub_108>.4s, v<and_159>.4s
    str q<add_160>, [x8, #608]
    srshr v<center_quotient_161>.4s, v<sub_110>.4s, #23
    mls v<sub_110>.4s, v<center_quotient_161>.4s, v28.4s
    sshr v<sign_162>.4s, v<sub_110>.4s, #31
    and v<and_163>.16b, v<sign_162>.16b, v28.16b
    add v<add_164>.4s, v<sub_110>.4s, v<and_163>.4s
    str q<add_164>, [x8, #672]
    srshr v<center_quotient_165>.4s, v<sub_112>.4s, #23
    mls v<sub_112>.4s, v<center_quotient_165>.4s, v28.4s
    sshr v<sign_166>.4s, v<sub_112>.4s, #31
    and v<and_167>.16b, v<sign_166>.16b, v28.16b
    add v<add_168>.4s, v<sub_112>.4s, v<and_167>.4s
    str q<add_168>, [x8, #736]
    srshr v<center_quotient_169>.4s, v<sub_114>.4s, #23
    mls v<sub_114>.4s, v<center_quotient_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<sub_114>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<sub_114>.4s, v<and_171>.4s
    str q<add_172>, [x8, #800]
    srshr v<center_quotient_173>.4s, v<sub_116>.4s, #23
    mls v<sub_116>.4s, v<center_quotient_173>.4s, v28.4s
    sshr v<sign_174>.4s, v<sub_116>.4s, #31
    and v<and_175>.16b, v<sign_174>.16b, v28.16b
    add v<add_176>.4s, v<sub_116>.4s, v<and_175>.4s
    str q<add_176>, [x8, #864]
    srshr v<center_quotient_177>.4s, v<sub_118>.4s, #23
    mls v<sub_118>.4s, v<center_quotient_177>.4s, v28.4s
    sshr v<sign_178>.4s, v<sub_118>.4s, #31
    and v<and_179>.16b, v<sign_178>.16b, v28.16b
    add v<add_180>.4s, v<sub_118>.4s, v<and_179>.4s
    str q<add_180>, [x8, #928]
    srshr v<center_quotient_181>.4s, v<sub_120>.4s, #23
    mls v<sub_120>.4s, v<center_quotient_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<sub_120>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<sub_120>.4s, v<and_183>.4s
    str q<add_184>, [x8, #992]
slothy_zone18_end:

    // Inverse high layers, column 12.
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
    add v<add_17>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    sub v<sub_18>.4s, v<inverse_input_1>.4s, v<inverse_input_2>.4s
    ldr q<twiddle_pairs_19>, [x6, #32]
    add v<add_20>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    sub v<sub_21>.4s, v<inverse_input_3>.4s, v<inverse_input_4>.4s
    mul v<mul_22>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[0]
    sqrdmulh v<sqrdmulh_23>.4s, v<sub_21>.4s, v<twiddle_pairs_19>.s[1]
    mls v<mul_22>.4s, v<sqrdmulh_23>.4s, v28.4s
    add v<add_24>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    sub v<sub_25>.4s, v<inverse_input_5>.4s, v<inverse_input_6>.4s
    mul v<mul_26>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[2]
    sqrdmulh v<sqrdmulh_27>.4s, v<sub_25>.4s, v<twiddle_pairs_19>.s[3]
    mls v<mul_26>.4s, v<sqrdmulh_27>.4s, v28.4s
    ldr q<twiddle_pairs_28>, [x6, #48]
    add v<add_29>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    sub v<sub_30>.4s, v<inverse_input_7>.4s, v<inverse_input_8>.4s
    mul v<mul_31>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[0]
    sqrdmulh v<sqrdmulh_32>.4s, v<sub_30>.4s, v<twiddle_pairs_28>.s[1]
    mls v<mul_31>.4s, v<sqrdmulh_32>.4s, v28.4s
    add v<add_33>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    sub v<sub_34>.4s, v<inverse_input_9>.4s, v<inverse_input_10>.4s
    mul v<mul_35>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[2]
    sqrdmulh v<sqrdmulh_36>.4s, v<sub_34>.4s, v<twiddle_pairs_28>.s[3]
    mls v<mul_35>.4s, v<sqrdmulh_36>.4s, v28.4s
    ldr q<twiddle_pairs_37>, [x6, #64]
    add v<add_38>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    sub v<sub_39>.4s, v<inverse_input_11>.4s, v<inverse_input_12>.4s
    mul v<mul_40>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[0]
    sqrdmulh v<sqrdmulh_41>.4s, v<sub_39>.4s, v<twiddle_pairs_37>.s[1]
    mls v<mul_40>.4s, v<sqrdmulh_41>.4s, v28.4s
    add v<add_42>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    sub v<sub_43>.4s, v<inverse_input_13>.4s, v<inverse_input_14>.4s
    mul v<mul_44>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[2]
    sqrdmulh v<sqrdmulh_45>.4s, v<sub_43>.4s, v<twiddle_pairs_37>.s[3]
    mls v<mul_44>.4s, v<sqrdmulh_45>.4s, v28.4s
    ldr q<twiddle_pairs_46>, [x6, #80]
    add v<add_47>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    sub v<sub_48>.4s, v<inverse_input_15>.4s, v<inverse_input_16>.4s
    mul v<mul_49>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[0]
    sqrdmulh v<sqrdmulh_50>.4s, v<sub_48>.4s, v<twiddle_pairs_46>.s[1]
    mls v<mul_49>.4s, v<sqrdmulh_50>.4s, v28.4s
    add v<add_51>.4s, v<add_17>.4s, v<add_20>.4s
    sub v<sub_52>.4s, v<add_17>.4s, v<add_20>.4s
    ldr q<twiddle_pairs_53>, [x6, #0]
    add v<add_54>.4s, v<add_24>.4s, v<add_29>.4s
    sub v<sub_55>.4s, v<add_24>.4s, v<add_29>.4s
    mul v<mul_56>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_57>.4s, v<sub_55>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_56>.4s, v<sqrdmulh_57>.4s, v28.4s
    ldr q<twiddle_pairs_58>, [x6, #16]
    add v<add_59>.4s, v<add_33>.4s, v<add_38>.4s
    sub v<sub_60>.4s, v<add_33>.4s, v<add_38>.4s
    mul v<mul_61>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_62>.4s, v<sub_60>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_61>.4s, v<sqrdmulh_62>.4s, v28.4s
    add v<add_63>.4s, v<add_42>.4s, v<add_47>.4s
    sub v<sub_64>.4s, v<add_42>.4s, v<add_47>.4s
    mul v<mul_65>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_66>.4s, v<sub_64>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_65>.4s, v<sqrdmulh_66>.4s, v28.4s
    add v<add_67>.4s, v<sub_18>.4s, v<mul_22>.4s
    sub v<sub_68>.4s, v<sub_18>.4s, v<mul_22>.4s
    add v<add_69>.4s, v<mul_26>.4s, v<mul_31>.4s
    sub v<sub_70>.4s, v<mul_26>.4s, v<mul_31>.4s
    mul v<mul_71>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[2]
    sqrdmulh v<sqrdmulh_72>.4s, v<sub_70>.4s, v<twiddle_pairs_53>.s[3]
    mls v<mul_71>.4s, v<sqrdmulh_72>.4s, v28.4s
    add v<add_73>.4s, v<mul_35>.4s, v<mul_40>.4s
    sub v<sub_74>.4s, v<mul_35>.4s, v<mul_40>.4s
    mul v<mul_75>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[0]
    sqrdmulh v<sqrdmulh_76>.4s, v<sub_74>.4s, v<twiddle_pairs_58>.s[1]
    mls v<mul_75>.4s, v<sqrdmulh_76>.4s, v28.4s
    add v<add_77>.4s, v<mul_44>.4s, v<mul_49>.4s
    sub v<sub_78>.4s, v<mul_44>.4s, v<mul_49>.4s
    mul v<mul_79>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[2]
    sqrdmulh v<sqrdmulh_80>.4s, v<sub_78>.4s, v<twiddle_pairs_58>.s[3]
    mls v<mul_79>.4s, v<sqrdmulh_80>.4s, v28.4s
    add v<add_81>.4s, v<add_51>.4s, v<add_54>.4s
    sub v<sub_82>.4s, v<add_51>.4s, v<add_54>.4s
    add v<add_83>.4s, v<add_59>.4s, v<add_63>.4s
    sub v<sub_84>.4s, v<add_59>.4s, v<add_63>.4s
    mul v<mul_85>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_86>.4s, v<sub_84>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_85>.4s, v<sqrdmulh_86>.4s, v28.4s
    add v<add_87>.4s, v<add_67>.4s, v<add_69>.4s
    sub v<sub_88>.4s, v<add_67>.4s, v<add_69>.4s
    add v<add_89>.4s, v<add_73>.4s, v<add_77>.4s
    sub v<sub_90>.4s, v<add_73>.4s, v<add_77>.4s
    mul v<mul_91>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_92>.4s, v<sub_90>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_91>.4s, v<sqrdmulh_92>.4s, v28.4s
    add v<add_93>.4s, v<sub_52>.4s, v<mul_56>.4s
    sub v<sub_94>.4s, v<sub_52>.4s, v<mul_56>.4s
    add v<add_95>.4s, v<mul_61>.4s, v<mul_65>.4s
    sub v<sub_96>.4s, v<mul_61>.4s, v<mul_65>.4s
    mul v<mul_97>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_98>.4s, v<sub_96>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_97>.4s, v<sqrdmulh_98>.4s, v28.4s
    add v<add_99>.4s, v<sub_68>.4s, v<mul_71>.4s
    sub v<sub_100>.4s, v<sub_68>.4s, v<mul_71>.4s
    add v<add_101>.4s, v<mul_75>.4s, v<mul_79>.4s
    sub v<sub_102>.4s, v<mul_75>.4s, v<mul_79>.4s
    mul v<mul_103>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[0]
    sqrdmulh v<sqrdmulh_104>.4s, v<sub_102>.4s, v<twiddle_pairs_53>.s[1]
    mls v<mul_103>.4s, v<sqrdmulh_104>.4s, v28.4s
    add v<add_105>.4s, v<add_81>.4s, v<add_83>.4s
    sub v<sub_106>.4s, v<add_81>.4s, v<add_83>.4s
    add v<add_107>.4s, v<add_87>.4s, v<add_89>.4s
    sub v<sub_108>.4s, v<add_87>.4s, v<add_89>.4s
    add v<add_109>.4s, v<add_93>.4s, v<add_95>.4s
    sub v<sub_110>.4s, v<add_93>.4s, v<add_95>.4s
    add v<add_111>.4s, v<add_99>.4s, v<add_101>.4s
    sub v<sub_112>.4s, v<add_99>.4s, v<add_101>.4s
    add v<add_113>.4s, v<sub_82>.4s, v<mul_85>.4s
    sub v<sub_114>.4s, v<sub_82>.4s, v<mul_85>.4s
    add v<add_115>.4s, v<sub_88>.4s, v<mul_91>.4s
    sub v<sub_116>.4s, v<sub_88>.4s, v<mul_91>.4s
    add v<add_117>.4s, v<sub_94>.4s, v<mul_97>.4s
    sub v<sub_118>.4s, v<sub_94>.4s, v<mul_97>.4s
    add v<add_119>.4s, v<sub_100>.4s, v<mul_103>.4s
    sub v<sub_120>.4s, v<sub_100>.4s, v<mul_103>.4s
    srshr v<center_quotient_121>.4s, v<add_105>.4s, #23
    mls v<add_105>.4s, v<center_quotient_121>.4s, v28.4s
    sshr v<sign_122>.4s, v<add_105>.4s, #31
    and v<and_123>.16b, v<sign_122>.16b, v28.16b
    add v<add_124>.4s, v<add_105>.4s, v<and_123>.4s
    str q<add_124>, [x8, #48]
    srshr v<center_quotient_125>.4s, v<add_107>.4s, #23
    mls v<add_107>.4s, v<center_quotient_125>.4s, v28.4s
    sshr v<sign_126>.4s, v<add_107>.4s, #31
    and v<and_127>.16b, v<sign_126>.16b, v28.16b
    add v<add_128>.4s, v<add_107>.4s, v<and_127>.4s
    str q<add_128>, [x8, #112]
    srshr v<center_quotient_129>.4s, v<add_109>.4s, #23
    mls v<add_109>.4s, v<center_quotient_129>.4s, v28.4s
    sshr v<sign_130>.4s, v<add_109>.4s, #31
    and v<and_131>.16b, v<sign_130>.16b, v28.16b
    add v<add_132>.4s, v<add_109>.4s, v<and_131>.4s
    str q<add_132>, [x8, #176]
    srshr v<center_quotient_133>.4s, v<add_111>.4s, #23
    mls v<add_111>.4s, v<center_quotient_133>.4s, v28.4s
    sshr v<sign_134>.4s, v<add_111>.4s, #31
    and v<and_135>.16b, v<sign_134>.16b, v28.16b
    add v<add_136>.4s, v<add_111>.4s, v<and_135>.4s
    str q<add_136>, [x8, #240]
    srshr v<center_quotient_137>.4s, v<add_113>.4s, #23
    mls v<add_113>.4s, v<center_quotient_137>.4s, v28.4s
    sshr v<sign_138>.4s, v<add_113>.4s, #31
    and v<and_139>.16b, v<sign_138>.16b, v28.16b
    add v<add_140>.4s, v<add_113>.4s, v<and_139>.4s
    str q<add_140>, [x8, #304]
    srshr v<center_quotient_141>.4s, v<add_115>.4s, #23
    mls v<add_115>.4s, v<center_quotient_141>.4s, v28.4s
    sshr v<sign_142>.4s, v<add_115>.4s, #31
    and v<and_143>.16b, v<sign_142>.16b, v28.16b
    add v<add_144>.4s, v<add_115>.4s, v<and_143>.4s
    str q<add_144>, [x8, #368]
    srshr v<center_quotient_145>.4s, v<add_117>.4s, #23
    mls v<add_117>.4s, v<center_quotient_145>.4s, v28.4s
    sshr v<sign_146>.4s, v<add_117>.4s, #31
    and v<and_147>.16b, v<sign_146>.16b, v28.16b
    add v<add_148>.4s, v<add_117>.4s, v<and_147>.4s
    str q<add_148>, [x8, #432]
    srshr v<center_quotient_149>.4s, v<add_119>.4s, #23
    mls v<add_119>.4s, v<center_quotient_149>.4s, v28.4s
    sshr v<sign_150>.4s, v<add_119>.4s, #31
    and v<and_151>.16b, v<sign_150>.16b, v28.16b
    add v<add_152>.4s, v<add_119>.4s, v<and_151>.4s
    str q<add_152>, [x8, #496]
    srshr v<center_quotient_153>.4s, v<sub_106>.4s, #23
    mls v<sub_106>.4s, v<center_quotient_153>.4s, v28.4s
    sshr v<sign_154>.4s, v<sub_106>.4s, #31
    and v<and_155>.16b, v<sign_154>.16b, v28.16b
    add v<add_156>.4s, v<sub_106>.4s, v<and_155>.4s
    str q<add_156>, [x8, #560]
    srshr v<center_quotient_157>.4s, v<sub_108>.4s, #23
    mls v<sub_108>.4s, v<center_quotient_157>.4s, v28.4s
    sshr v<sign_158>.4s, v<sub_108>.4s, #31
    and v<and_159>.16b, v<sign_158>.16b, v28.16b
    add v<add_160>.4s, v<sub_108>.4s, v<and_159>.4s
    str q<add_160>, [x8, #624]
    srshr v<center_quotient_161>.4s, v<sub_110>.4s, #23
    mls v<sub_110>.4s, v<center_quotient_161>.4s, v28.4s
    sshr v<sign_162>.4s, v<sub_110>.4s, #31
    and v<and_163>.16b, v<sign_162>.16b, v28.16b
    add v<add_164>.4s, v<sub_110>.4s, v<and_163>.4s
    str q<add_164>, [x8, #688]
    srshr v<center_quotient_165>.4s, v<sub_112>.4s, #23
    mls v<sub_112>.4s, v<center_quotient_165>.4s, v28.4s
    sshr v<sign_166>.4s, v<sub_112>.4s, #31
    and v<and_167>.16b, v<sign_166>.16b, v28.16b
    add v<add_168>.4s, v<sub_112>.4s, v<and_167>.4s
    str q<add_168>, [x8, #752]
    srshr v<center_quotient_169>.4s, v<sub_114>.4s, #23
    mls v<sub_114>.4s, v<center_quotient_169>.4s, v28.4s
    sshr v<sign_170>.4s, v<sub_114>.4s, #31
    and v<and_171>.16b, v<sign_170>.16b, v28.16b
    add v<add_172>.4s, v<sub_114>.4s, v<and_171>.4s
    str q<add_172>, [x8, #816]
    srshr v<center_quotient_173>.4s, v<sub_116>.4s, #23
    mls v<sub_116>.4s, v<center_quotient_173>.4s, v28.4s
    sshr v<sign_174>.4s, v<sub_116>.4s, #31
    and v<and_175>.16b, v<sign_174>.16b, v28.16b
    add v<add_176>.4s, v<sub_116>.4s, v<and_175>.4s
    str q<add_176>, [x8, #880]
    srshr v<center_quotient_177>.4s, v<sub_118>.4s, #23
    mls v<sub_118>.4s, v<center_quotient_177>.4s, v28.4s
    sshr v<sign_178>.4s, v<sub_118>.4s, #31
    and v<and_179>.16b, v<sign_178>.16b, v28.16b
    add v<add_180>.4s, v<sub_118>.4s, v<and_179>.4s
    str q<add_180>, [x8, #944]
    srshr v<center_quotient_181>.4s, v<sub_120>.4s, #23
    mls v<sub_120>.4s, v<center_quotient_181>.4s, v28.4s
    sshr v<sign_182>.4s, v<sub_120>.4s, #31
    and v<and_183>.16b, v<sign_182>.16b, v28.16b
    add v<add_184>.4s, v<sub_120>.4s, v<and_183>.4s
    str q<add_184>, [x8, #1008]
slothy_zone19_end:

    adr x4, .Lmul1024_ntt_pack
    ldr q31, [x4, #0]

    // Group the byte coefficients and carry into the whole output.
slothy_zone20_begin:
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
    str x<low_group_7>, [x0, #0]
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
    str x<low_group_14>, [x0, #8]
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
    str x<low_group_21>, [x0, #16]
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
    str x<low_group_28>, [x0, #24]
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
    str x<low_group_35>, [x0, #32]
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
    str x<low_group_42>, [x0, #40]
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
    str x<low_group_49>, [x0, #48]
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
    str x<low_group_56>, [x0, #56]
    ldp q<load_lo_58>, q<load_hi_59>, [x8, #256]
    umull v<weighted_bytes_60>.2d, v<load_lo_58>.2s, v31.2s
    umlal2 v<weighted_bytes_60>.2d, v<load_lo_58>.4s, v31.4s
    umull v<weighted_bytes_61>.2d, v<load_hi_59>.2s, v31.2s
    umlal2 v<weighted_bytes_61>.2d, v<load_hi_59>.4s, v31.4s
    addp v<addp_62>.2d, v<weighted_bytes_60>.2d, v<weighted_bytes_61>.2d
    umov x<low_group_63>, v<addp_62>.d[0]
    umov x<high_group_64>, v<addp_62>.d[1]
    add x<low_group_63>, x<low_group_63>, x<carry_1>
    add x<high_group_64>, x<high_group_64>, x<low_group_63>, lsr #32
    lsr x<carry_1>, x<high_group_64>, #32
    and x<low_group_63>, x<low_group_63>, #0xffffffff
    orr x<low_group_63>, x<low_group_63>, x<high_group_64>, lsl #32
    str x<low_group_63>, [x0, #64]
    ldp q<load_lo_65>, q<load_hi_66>, [x8, #288]
    umull v<weighted_bytes_67>.2d, v<load_lo_65>.2s, v31.2s
    umlal2 v<weighted_bytes_67>.2d, v<load_lo_65>.4s, v31.4s
    umull v<weighted_bytes_68>.2d, v<load_hi_66>.2s, v31.2s
    umlal2 v<weighted_bytes_68>.2d, v<load_hi_66>.4s, v31.4s
    addp v<addp_69>.2d, v<weighted_bytes_67>.2d, v<weighted_bytes_68>.2d
    umov x<low_group_70>, v<addp_69>.d[0]
    umov x<high_group_71>, v<addp_69>.d[1]
    add x<low_group_70>, x<low_group_70>, x<carry_1>
    add x<high_group_71>, x<high_group_71>, x<low_group_70>, lsr #32
    lsr x<carry_1>, x<high_group_71>, #32
    and x<low_group_70>, x<low_group_70>, #0xffffffff
    orr x<low_group_70>, x<low_group_70>, x<high_group_71>, lsl #32
    str x<low_group_70>, [x0, #72]
    ldp q<load_lo_72>, q<load_hi_73>, [x8, #320]
    umull v<weighted_bytes_74>.2d, v<load_lo_72>.2s, v31.2s
    umlal2 v<weighted_bytes_74>.2d, v<load_lo_72>.4s, v31.4s
    umull v<weighted_bytes_75>.2d, v<load_hi_73>.2s, v31.2s
    umlal2 v<weighted_bytes_75>.2d, v<load_hi_73>.4s, v31.4s
    addp v<addp_76>.2d, v<weighted_bytes_74>.2d, v<weighted_bytes_75>.2d
    umov x<low_group_77>, v<addp_76>.d[0]
    umov x<high_group_78>, v<addp_76>.d[1]
    add x<low_group_77>, x<low_group_77>, x<carry_1>
    add x<high_group_78>, x<high_group_78>, x<low_group_77>, lsr #32
    lsr x<carry_1>, x<high_group_78>, #32
    and x<low_group_77>, x<low_group_77>, #0xffffffff
    orr x<low_group_77>, x<low_group_77>, x<high_group_78>, lsl #32
    str x<low_group_77>, [x0, #80]
    ldp q<load_lo_79>, q<load_hi_80>, [x8, #352]
    umull v<weighted_bytes_81>.2d, v<load_lo_79>.2s, v31.2s
    umlal2 v<weighted_bytes_81>.2d, v<load_lo_79>.4s, v31.4s
    umull v<weighted_bytes_82>.2d, v<load_hi_80>.2s, v31.2s
    umlal2 v<weighted_bytes_82>.2d, v<load_hi_80>.4s, v31.4s
    addp v<addp_83>.2d, v<weighted_bytes_81>.2d, v<weighted_bytes_82>.2d
    umov x<low_group_84>, v<addp_83>.d[0]
    umov x<high_group_85>, v<addp_83>.d[1]
    add x<low_group_84>, x<low_group_84>, x<carry_1>
    add x<high_group_85>, x<high_group_85>, x<low_group_84>, lsr #32
    lsr x<carry_1>, x<high_group_85>, #32
    and x<low_group_84>, x<low_group_84>, #0xffffffff
    orr x<low_group_84>, x<low_group_84>, x<high_group_85>, lsl #32
    str x<low_group_84>, [x0, #88]
    ldp q<load_lo_86>, q<load_hi_87>, [x8, #384]
    umull v<weighted_bytes_88>.2d, v<load_lo_86>.2s, v31.2s
    umlal2 v<weighted_bytes_88>.2d, v<load_lo_86>.4s, v31.4s
    umull v<weighted_bytes_89>.2d, v<load_hi_87>.2s, v31.2s
    umlal2 v<weighted_bytes_89>.2d, v<load_hi_87>.4s, v31.4s
    addp v<addp_90>.2d, v<weighted_bytes_88>.2d, v<weighted_bytes_89>.2d
    umov x<low_group_91>, v<addp_90>.d[0]
    umov x<high_group_92>, v<addp_90>.d[1]
    add x<low_group_91>, x<low_group_91>, x<carry_1>
    add x<high_group_92>, x<high_group_92>, x<low_group_91>, lsr #32
    lsr x<carry_1>, x<high_group_92>, #32
    and x<low_group_91>, x<low_group_91>, #0xffffffff
    orr x<low_group_91>, x<low_group_91>, x<high_group_92>, lsl #32
    str x<low_group_91>, [x0, #96]
    ldp q<load_lo_93>, q<load_hi_94>, [x8, #416]
    umull v<weighted_bytes_95>.2d, v<load_lo_93>.2s, v31.2s
    umlal2 v<weighted_bytes_95>.2d, v<load_lo_93>.4s, v31.4s
    umull v<weighted_bytes_96>.2d, v<load_hi_94>.2s, v31.2s
    umlal2 v<weighted_bytes_96>.2d, v<load_hi_94>.4s, v31.4s
    addp v<addp_97>.2d, v<weighted_bytes_95>.2d, v<weighted_bytes_96>.2d
    umov x<low_group_98>, v<addp_97>.d[0]
    umov x<high_group_99>, v<addp_97>.d[1]
    add x<low_group_98>, x<low_group_98>, x<carry_1>
    add x<high_group_99>, x<high_group_99>, x<low_group_98>, lsr #32
    lsr x<carry_1>, x<high_group_99>, #32
    and x<low_group_98>, x<low_group_98>, #0xffffffff
    orr x<low_group_98>, x<low_group_98>, x<high_group_99>, lsl #32
    str x<low_group_98>, [x0, #104]
    ldp q<load_lo_100>, q<load_hi_101>, [x8, #448]
    umull v<weighted_bytes_102>.2d, v<load_lo_100>.2s, v31.2s
    umlal2 v<weighted_bytes_102>.2d, v<load_lo_100>.4s, v31.4s
    umull v<weighted_bytes_103>.2d, v<load_hi_101>.2s, v31.2s
    umlal2 v<weighted_bytes_103>.2d, v<load_hi_101>.4s, v31.4s
    addp v<addp_104>.2d, v<weighted_bytes_102>.2d, v<weighted_bytes_103>.2d
    umov x<low_group_105>, v<addp_104>.d[0]
    umov x<high_group_106>, v<addp_104>.d[1]
    add x<low_group_105>, x<low_group_105>, x<carry_1>
    add x<high_group_106>, x<high_group_106>, x<low_group_105>, lsr #32
    lsr x<carry_1>, x<high_group_106>, #32
    and x<low_group_105>, x<low_group_105>, #0xffffffff
    orr x<low_group_105>, x<low_group_105>, x<high_group_106>, lsl #32
    str x<low_group_105>, [x0, #112]
    ldp q<load_lo_107>, q<load_hi_108>, [x8, #480]
    umull v<weighted_bytes_109>.2d, v<load_lo_107>.2s, v31.2s
    umlal2 v<weighted_bytes_109>.2d, v<load_lo_107>.4s, v31.4s
    umull v<weighted_bytes_110>.2d, v<load_hi_108>.2s, v31.2s
    umlal2 v<weighted_bytes_110>.2d, v<load_hi_108>.4s, v31.4s
    addp v<addp_111>.2d, v<weighted_bytes_109>.2d, v<weighted_bytes_110>.2d
    umov x<low_group_112>, v<addp_111>.d[0]
    umov x<high_group_113>, v<addp_111>.d[1]
    add x<low_group_112>, x<low_group_112>, x<carry_1>
    add x<high_group_113>, x<high_group_113>, x<low_group_112>, lsr #32
    lsr x<carry_1>, x<high_group_113>, #32
    and x<low_group_112>, x<low_group_112>, #0xffffffff
    orr x<low_group_112>, x<low_group_112>, x<high_group_113>, lsl #32
    str x<low_group_112>, [x0, #120]
    ldp q<load_lo_114>, q<load_hi_115>, [x8, #512]
    umull v<weighted_bytes_116>.2d, v<load_lo_114>.2s, v31.2s
    umlal2 v<weighted_bytes_116>.2d, v<load_lo_114>.4s, v31.4s
    umull v<weighted_bytes_117>.2d, v<load_hi_115>.2s, v31.2s
    umlal2 v<weighted_bytes_117>.2d, v<load_hi_115>.4s, v31.4s
    addp v<addp_118>.2d, v<weighted_bytes_116>.2d, v<weighted_bytes_117>.2d
    umov x<low_group_119>, v<addp_118>.d[0]
    umov x<high_group_120>, v<addp_118>.d[1]
    add x<low_group_119>, x<low_group_119>, x<carry_1>
    add x<high_group_120>, x<high_group_120>, x<low_group_119>, lsr #32
    lsr x<carry_1>, x<high_group_120>, #32
    and x<low_group_119>, x<low_group_119>, #0xffffffff
    orr x<low_group_119>, x<low_group_119>, x<high_group_120>, lsl #32
    str x<low_group_119>, [x0, #128]
    ldp q<load_lo_121>, q<load_hi_122>, [x8, #544]
    umull v<weighted_bytes_123>.2d, v<load_lo_121>.2s, v31.2s
    umlal2 v<weighted_bytes_123>.2d, v<load_lo_121>.4s, v31.4s
    umull v<weighted_bytes_124>.2d, v<load_hi_122>.2s, v31.2s
    umlal2 v<weighted_bytes_124>.2d, v<load_hi_122>.4s, v31.4s
    addp v<addp_125>.2d, v<weighted_bytes_123>.2d, v<weighted_bytes_124>.2d
    umov x<low_group_126>, v<addp_125>.d[0]
    umov x<high_group_127>, v<addp_125>.d[1]
    add x<low_group_126>, x<low_group_126>, x<carry_1>
    add x<high_group_127>, x<high_group_127>, x<low_group_126>, lsr #32
    lsr x<carry_1>, x<high_group_127>, #32
    and x<low_group_126>, x<low_group_126>, #0xffffffff
    orr x<low_group_126>, x<low_group_126>, x<high_group_127>, lsl #32
    str x<low_group_126>, [x0, #136]
    ldp q<load_lo_128>, q<load_hi_129>, [x8, #576]
    umull v<weighted_bytes_130>.2d, v<load_lo_128>.2s, v31.2s
    umlal2 v<weighted_bytes_130>.2d, v<load_lo_128>.4s, v31.4s
    umull v<weighted_bytes_131>.2d, v<load_hi_129>.2s, v31.2s
    umlal2 v<weighted_bytes_131>.2d, v<load_hi_129>.4s, v31.4s
    addp v<addp_132>.2d, v<weighted_bytes_130>.2d, v<weighted_bytes_131>.2d
    umov x<low_group_133>, v<addp_132>.d[0]
    umov x<high_group_134>, v<addp_132>.d[1]
    add x<low_group_133>, x<low_group_133>, x<carry_1>
    add x<high_group_134>, x<high_group_134>, x<low_group_133>, lsr #32
    lsr x<carry_1>, x<high_group_134>, #32
    and x<low_group_133>, x<low_group_133>, #0xffffffff
    orr x<low_group_133>, x<low_group_133>, x<high_group_134>, lsl #32
    str x<low_group_133>, [x0, #144]
    ldp q<load_lo_135>, q<load_hi_136>, [x8, #608]
    umull v<weighted_bytes_137>.2d, v<load_lo_135>.2s, v31.2s
    umlal2 v<weighted_bytes_137>.2d, v<load_lo_135>.4s, v31.4s
    umull v<weighted_bytes_138>.2d, v<load_hi_136>.2s, v31.2s
    umlal2 v<weighted_bytes_138>.2d, v<load_hi_136>.4s, v31.4s
    addp v<addp_139>.2d, v<weighted_bytes_137>.2d, v<weighted_bytes_138>.2d
    umov x<low_group_140>, v<addp_139>.d[0]
    umov x<high_group_141>, v<addp_139>.d[1]
    add x<low_group_140>, x<low_group_140>, x<carry_1>
    add x<high_group_141>, x<high_group_141>, x<low_group_140>, lsr #32
    lsr x<carry_1>, x<high_group_141>, #32
    and x<low_group_140>, x<low_group_140>, #0xffffffff
    orr x<low_group_140>, x<low_group_140>, x<high_group_141>, lsl #32
    str x<low_group_140>, [x0, #152]
    ldp q<load_lo_142>, q<load_hi_143>, [x8, #640]
    umull v<weighted_bytes_144>.2d, v<load_lo_142>.2s, v31.2s
    umlal2 v<weighted_bytes_144>.2d, v<load_lo_142>.4s, v31.4s
    umull v<weighted_bytes_145>.2d, v<load_hi_143>.2s, v31.2s
    umlal2 v<weighted_bytes_145>.2d, v<load_hi_143>.4s, v31.4s
    addp v<addp_146>.2d, v<weighted_bytes_144>.2d, v<weighted_bytes_145>.2d
    umov x<low_group_147>, v<addp_146>.d[0]
    umov x<high_group_148>, v<addp_146>.d[1]
    add x<low_group_147>, x<low_group_147>, x<carry_1>
    add x<high_group_148>, x<high_group_148>, x<low_group_147>, lsr #32
    lsr x<carry_1>, x<high_group_148>, #32
    and x<low_group_147>, x<low_group_147>, #0xffffffff
    orr x<low_group_147>, x<low_group_147>, x<high_group_148>, lsl #32
    str x<low_group_147>, [x0, #160]
    ldp q<load_lo_149>, q<load_hi_150>, [x8, #672]
    umull v<weighted_bytes_151>.2d, v<load_lo_149>.2s, v31.2s
    umlal2 v<weighted_bytes_151>.2d, v<load_lo_149>.4s, v31.4s
    umull v<weighted_bytes_152>.2d, v<load_hi_150>.2s, v31.2s
    umlal2 v<weighted_bytes_152>.2d, v<load_hi_150>.4s, v31.4s
    addp v<addp_153>.2d, v<weighted_bytes_151>.2d, v<weighted_bytes_152>.2d
    umov x<low_group_154>, v<addp_153>.d[0]
    umov x<high_group_155>, v<addp_153>.d[1]
    add x<low_group_154>, x<low_group_154>, x<carry_1>
    add x<high_group_155>, x<high_group_155>, x<low_group_154>, lsr #32
    lsr x<carry_1>, x<high_group_155>, #32
    and x<low_group_154>, x<low_group_154>, #0xffffffff
    orr x<low_group_154>, x<low_group_154>, x<high_group_155>, lsl #32
    str x<low_group_154>, [x0, #168]
    ldp q<load_lo_156>, q<load_hi_157>, [x8, #704]
    umull v<weighted_bytes_158>.2d, v<load_lo_156>.2s, v31.2s
    umlal2 v<weighted_bytes_158>.2d, v<load_lo_156>.4s, v31.4s
    umull v<weighted_bytes_159>.2d, v<load_hi_157>.2s, v31.2s
    umlal2 v<weighted_bytes_159>.2d, v<load_hi_157>.4s, v31.4s
    addp v<addp_160>.2d, v<weighted_bytes_158>.2d, v<weighted_bytes_159>.2d
    umov x<low_group_161>, v<addp_160>.d[0]
    umov x<high_group_162>, v<addp_160>.d[1]
    add x<low_group_161>, x<low_group_161>, x<carry_1>
    add x<high_group_162>, x<high_group_162>, x<low_group_161>, lsr #32
    lsr x<carry_1>, x<high_group_162>, #32
    and x<low_group_161>, x<low_group_161>, #0xffffffff
    orr x<low_group_161>, x<low_group_161>, x<high_group_162>, lsl #32
    str x<low_group_161>, [x0, #176]
    ldp q<load_lo_163>, q<load_hi_164>, [x8, #736]
    umull v<weighted_bytes_165>.2d, v<load_lo_163>.2s, v31.2s
    umlal2 v<weighted_bytes_165>.2d, v<load_lo_163>.4s, v31.4s
    umull v<weighted_bytes_166>.2d, v<load_hi_164>.2s, v31.2s
    umlal2 v<weighted_bytes_166>.2d, v<load_hi_164>.4s, v31.4s
    addp v<addp_167>.2d, v<weighted_bytes_165>.2d, v<weighted_bytes_166>.2d
    umov x<low_group_168>, v<addp_167>.d[0]
    umov x<high_group_169>, v<addp_167>.d[1]
    add x<low_group_168>, x<low_group_168>, x<carry_1>
    add x<high_group_169>, x<high_group_169>, x<low_group_168>, lsr #32
    lsr x<carry_1>, x<high_group_169>, #32
    and x<low_group_168>, x<low_group_168>, #0xffffffff
    orr x<low_group_168>, x<low_group_168>, x<high_group_169>, lsl #32
    str x<low_group_168>, [x0, #184]
    ldp q<load_lo_170>, q<load_hi_171>, [x8, #768]
    umull v<weighted_bytes_172>.2d, v<load_lo_170>.2s, v31.2s
    umlal2 v<weighted_bytes_172>.2d, v<load_lo_170>.4s, v31.4s
    umull v<weighted_bytes_173>.2d, v<load_hi_171>.2s, v31.2s
    umlal2 v<weighted_bytes_173>.2d, v<load_hi_171>.4s, v31.4s
    addp v<addp_174>.2d, v<weighted_bytes_172>.2d, v<weighted_bytes_173>.2d
    umov x<low_group_175>, v<addp_174>.d[0]
    umov x<high_group_176>, v<addp_174>.d[1]
    add x<low_group_175>, x<low_group_175>, x<carry_1>
    add x<high_group_176>, x<high_group_176>, x<low_group_175>, lsr #32
    lsr x<carry_1>, x<high_group_176>, #32
    and x<low_group_175>, x<low_group_175>, #0xffffffff
    orr x<low_group_175>, x<low_group_175>, x<high_group_176>, lsl #32
    str x<low_group_175>, [x0, #192]
    ldp q<load_lo_177>, q<load_hi_178>, [x8, #800]
    umull v<weighted_bytes_179>.2d, v<load_lo_177>.2s, v31.2s
    umlal2 v<weighted_bytes_179>.2d, v<load_lo_177>.4s, v31.4s
    umull v<weighted_bytes_180>.2d, v<load_hi_178>.2s, v31.2s
    umlal2 v<weighted_bytes_180>.2d, v<load_hi_178>.4s, v31.4s
    addp v<addp_181>.2d, v<weighted_bytes_179>.2d, v<weighted_bytes_180>.2d
    umov x<low_group_182>, v<addp_181>.d[0]
    umov x<high_group_183>, v<addp_181>.d[1]
    add x<low_group_182>, x<low_group_182>, x<carry_1>
    add x<high_group_183>, x<high_group_183>, x<low_group_182>, lsr #32
    lsr x<carry_1>, x<high_group_183>, #32
    and x<low_group_182>, x<low_group_182>, #0xffffffff
    orr x<low_group_182>, x<low_group_182>, x<high_group_183>, lsl #32
    str x<low_group_182>, [x0, #200]
    ldp q<load_lo_184>, q<load_hi_185>, [x8, #832]
    umull v<weighted_bytes_186>.2d, v<load_lo_184>.2s, v31.2s
    umlal2 v<weighted_bytes_186>.2d, v<load_lo_184>.4s, v31.4s
    umull v<weighted_bytes_187>.2d, v<load_hi_185>.2s, v31.2s
    umlal2 v<weighted_bytes_187>.2d, v<load_hi_185>.4s, v31.4s
    addp v<addp_188>.2d, v<weighted_bytes_186>.2d, v<weighted_bytes_187>.2d
    umov x<low_group_189>, v<addp_188>.d[0]
    umov x<high_group_190>, v<addp_188>.d[1]
    add x<low_group_189>, x<low_group_189>, x<carry_1>
    add x<high_group_190>, x<high_group_190>, x<low_group_189>, lsr #32
    lsr x<carry_1>, x<high_group_190>, #32
    and x<low_group_189>, x<low_group_189>, #0xffffffff
    orr x<low_group_189>, x<low_group_189>, x<high_group_190>, lsl #32
    str x<low_group_189>, [x0, #208]
    ldp q<load_lo_191>, q<load_hi_192>, [x8, #864]
    umull v<weighted_bytes_193>.2d, v<load_lo_191>.2s, v31.2s
    umlal2 v<weighted_bytes_193>.2d, v<load_lo_191>.4s, v31.4s
    umull v<weighted_bytes_194>.2d, v<load_hi_192>.2s, v31.2s
    umlal2 v<weighted_bytes_194>.2d, v<load_hi_192>.4s, v31.4s
    addp v<addp_195>.2d, v<weighted_bytes_193>.2d, v<weighted_bytes_194>.2d
    umov x<low_group_196>, v<addp_195>.d[0]
    umov x<high_group_197>, v<addp_195>.d[1]
    add x<low_group_196>, x<low_group_196>, x<carry_1>
    add x<high_group_197>, x<high_group_197>, x<low_group_196>, lsr #32
    lsr x<carry_1>, x<high_group_197>, #32
    and x<low_group_196>, x<low_group_196>, #0xffffffff
    orr x<low_group_196>, x<low_group_196>, x<high_group_197>, lsl #32
    str x<low_group_196>, [x0, #216]
    ldp q<load_lo_198>, q<load_hi_199>, [x8, #896]
    umull v<weighted_bytes_200>.2d, v<load_lo_198>.2s, v31.2s
    umlal2 v<weighted_bytes_200>.2d, v<load_lo_198>.4s, v31.4s
    umull v<weighted_bytes_201>.2d, v<load_hi_199>.2s, v31.2s
    umlal2 v<weighted_bytes_201>.2d, v<load_hi_199>.4s, v31.4s
    addp v<addp_202>.2d, v<weighted_bytes_200>.2d, v<weighted_bytes_201>.2d
    umov x<low_group_203>, v<addp_202>.d[0]
    umov x<high_group_204>, v<addp_202>.d[1]
    add x<low_group_203>, x<low_group_203>, x<carry_1>
    add x<high_group_204>, x<high_group_204>, x<low_group_203>, lsr #32
    lsr x<carry_1>, x<high_group_204>, #32
    and x<low_group_203>, x<low_group_203>, #0xffffffff
    orr x<low_group_203>, x<low_group_203>, x<high_group_204>, lsl #32
    str x<low_group_203>, [x0, #224]
    ldp q<load_lo_205>, q<load_hi_206>, [x8, #928]
    umull v<weighted_bytes_207>.2d, v<load_lo_205>.2s, v31.2s
    umlal2 v<weighted_bytes_207>.2d, v<load_lo_205>.4s, v31.4s
    umull v<weighted_bytes_208>.2d, v<load_hi_206>.2s, v31.2s
    umlal2 v<weighted_bytes_208>.2d, v<load_hi_206>.4s, v31.4s
    addp v<addp_209>.2d, v<weighted_bytes_207>.2d, v<weighted_bytes_208>.2d
    umov x<low_group_210>, v<addp_209>.d[0]
    umov x<high_group_211>, v<addp_209>.d[1]
    add x<low_group_210>, x<low_group_210>, x<carry_1>
    add x<high_group_211>, x<high_group_211>, x<low_group_210>, lsr #32
    lsr x<carry_1>, x<high_group_211>, #32
    and x<low_group_210>, x<low_group_210>, #0xffffffff
    orr x<low_group_210>, x<low_group_210>, x<high_group_211>, lsl #32
    str x<low_group_210>, [x0, #232]
    ldp q<load_lo_212>, q<load_hi_213>, [x8, #960]
    umull v<weighted_bytes_214>.2d, v<load_lo_212>.2s, v31.2s
    umlal2 v<weighted_bytes_214>.2d, v<load_lo_212>.4s, v31.4s
    umull v<weighted_bytes_215>.2d, v<load_hi_213>.2s, v31.2s
    umlal2 v<weighted_bytes_215>.2d, v<load_hi_213>.4s, v31.4s
    addp v<addp_216>.2d, v<weighted_bytes_214>.2d, v<weighted_bytes_215>.2d
    umov x<low_group_217>, v<addp_216>.d[0]
    umov x<high_group_218>, v<addp_216>.d[1]
    add x<low_group_217>, x<low_group_217>, x<carry_1>
    add x<high_group_218>, x<high_group_218>, x<low_group_217>, lsr #32
    lsr x<carry_1>, x<high_group_218>, #32
    and x<low_group_217>, x<low_group_217>, #0xffffffff
    orr x<low_group_217>, x<low_group_217>, x<high_group_218>, lsl #32
    str x<low_group_217>, [x0, #240]
    ldp q<load_lo_219>, q<load_hi_220>, [x8, #992]
    umull v<weighted_bytes_221>.2d, v<load_lo_219>.2s, v31.2s
    umlal2 v<weighted_bytes_221>.2d, v<load_lo_219>.4s, v31.4s
    umull v<weighted_bytes_222>.2d, v<load_hi_220>.2s, v31.2s
    umlal2 v<weighted_bytes_222>.2d, v<load_hi_220>.4s, v31.4s
    addp v<addp_223>.2d, v<weighted_bytes_221>.2d, v<weighted_bytes_222>.2d
    umov x<low_group_224>, v<addp_223>.d[0]
    umov x<high_group_225>, v<addp_223>.d[1]
    add x<low_group_224>, x<low_group_224>, x<carry_1>
    add x<high_group_225>, x<high_group_225>, x<low_group_224>, lsr #32
    lsr x<carry_1>, x<high_group_225>, #32
    and x<low_group_224>, x<low_group_224>, #0xffffffff
    orr x<low_group_224>, x<low_group_224>, x<high_group_225>, lsl #32
    str x<low_group_224>, [x0, #248]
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
    .word 3572223, 915382907, 3572223, 915382907
    .word 3761513, 963888510, 3765607, 964937599
    .word 3572223, 915382907, 3761513, 963888510
    .word 3765607, 964937599, -3145678, -806080660
    .word 3201430, 820367122, 3201494, 820383522
    .word -2883726, -738955404, 3572223, 915382907
    .word 3761513, 963888510, 3765607, 964937599
    .word -3145678, -806080660, 3201430, 820367122
    .word 3201494, 820383522, -2883726, -738955404
    .word 3764867, 964747974, 1005239, 257592709
    .word -1221177, -312926867, 557458, 142848732
    .word 3542485, 907762539, -601683, -154181397
    .word -2682288, -687336873, 2129892, 545785280
    .word 3572223, 915382907, 3761513, 963888510
    .word 3765607, 964937599, -3145678, -806080660
    .word 3201430, 820367122, 3201494, 820383522
    .word -2883726, -738955404, 3764867, 964747974
    .word 1005239, 257592709, -1221177, -312926867
    .word 557458, 142848732, 3542485, 907762539
    .word -601683, -154181397, -2682288, -687336873
    .word 2129892, 545785280, -3227876, -827143915
    .word -1714295, -439288460, 1460718, 374309300
    .word 2453983, 628833668, 2815639, 721508096
    .word -2283733, -585207070, 642628, 164673562
    .word -3585098, -918682129, 2663378, 682491182
    .word 1674615, 429120452, 3370349, 863652652
    .word -4063053, -1041158200, -434125, -111244624
    .word -3524442, -903139016, -676590, -173376332
    .word -1335936, -342333886, 0, 0
.Lmul1024_ntt_p0_forward_small:
    .word 1, 3572223, 3761513, 3765607
    .word 256, 915382907, 963888510, 964937599
    .word -3145678, 3201430, 3201494, -2883726
    .word -806080660, 820367122, 820383522, -738955404
    .word 3764867, 1005239, -1221177, 557458
    .word 964747974, 257592709, -312926867, 142848732
    .word 3542485, -601683, -2682288, 2129892
    .word 907762539, -154181397, -687336873, 545785280
    .word -3227876, -1714295, 1460718, 2453983
    .word -827143915, -439288460, 374309300, 628833668
    .word 2815639, -2283733, 642628, -3585098
    .word 721508096, -585207070, 164673562, -918682129
    .word 2663378, 1674615, 3370349, -4063053
    .word 682491182, 429120452, 863652652, -1041158200
    .word -434125, -3524442, -676590, -1335936
    .word -111244624, -903139016, -173376332, -342333886
    .word 3415069, -1759347, -3574466, -817536
    .word 875112161, -450833045, -915957677, -209493775
    .word -1716988, 3950053, -3756790, -1935799
    .word -439978542, 1012201926, -962678241, -496048908
    .word 2917338, -1853806, 1858416, 3345963
    .word 747568486, -475038184, 476219497, 857403734
    .word 3192354, -2897314, -556856, 3870317
    .word 818041395, -742437332, -142694469, 991769559
    .word -3110818, -2101410, 1159875, 3704823
    .word -797147778, -538486762, 297218217, 949361686
    .word 3182878, 3602218, -2740543, -3586446
    .word 815613168, 923069133, -702264730, -919027554
    .word 1095468, 3506380, -394148, 928749
    .word 280713909, 898510625, -101000509, 237992130
    .word -4018989, 2071829, -3241972, 2156050
    .word -1029866791, 530906624, -830756018, 552488273
    .word 1, 3761513, -3145678, 3201494
    .word 256, 963888510, -806080660, 820383522
    .word 3572223, 3765607, 3201430, -2883726
    .word 915382907, 964937599, 820367122, -738955404
    .word 3764867, -1221177, 3542485, -2682288
    .word 964747974, -312926867, 907762539, -687336873
    .word 1005239, 557458, -601683, 2129892
    .word 257592709, 142848732, -154181397, 545785280
    .word -3227876, 1460718, 2815639, 642628
    .word -827143915, 374309300, 721508096, 164673562
    .word -1714295, 2453983, -2283733, -3585098
    .word -439288460, 628833668, -585207070, -918682129
    .word 2663378, 3370349, -434125, -676590
    .word 682491182, 863652652, -111244624, -173376332
    .word 1674615, -4063053, -3524442, -1335936
    .word 429120452, -1041158200, -903139016, -342333886
    .word 3415069, -3574466, -1716988, -3756790
    .word 875112161, -915957677, -439978542, -962678241
    .word -1759347, -817536, 3950053, -1935799
    .word -450833045, -209493775, 1012201926, -496048908
    .word 2917338, 1858416, 3192354, -556856
    .word 747568486, 476219497, 818041395, -142694469
    .word -1853806, 3345963, -2897314, 3870317
    .word -475038184, 857403734, -742437332, 991769559
    .word -3110818, 1159875, 3182878, -2740543
    .word -797147778, 297218217, 815613168, -702264730
    .word -2101410, 3704823, 3602218, -3586446
    .word -538486762, 949361686, 923069133, -919027554
    .word 1095468, -394148, -4018989, -3241972
    .word 280713909, -101000509, -1029866791, -830756018
    .word 3506380, 928749, 2071829, 2156050
    .word 898510625, 237992130, 530906624, 552488273
    .word -2579253, -2254727, -1300016, -3482206
    .word -660934133, -577774276, -333129378, -892316032
    .word -1787943, -2391089, 2362063, -4182915
    .word -458160776, -612717067, 605279149, -1071872863
    .word 3901472, 3374250, 2461387, -3035980
    .word 999753034, 864652284, 630730945, -777970524
    .word 1226661, 2925816, -1317678, 621164
    .word 314332144, 749740976, -337655269, 159173408
    .word 348812, -2354215, -2236726, 3818627
    .word 89383150, -603268097, -573161516, 978523985
    .word 327848, 1011223, -1744507, -1922253
    .word 84011120, 259126110, -447030292, -492577742
    .word 2683270, -1356448, 2312838, 653275
    .word 687588511, -347590090, 592665232, 167401858
    .word 2778788, -2775755, -3467665, -459163
    .word 712065019, -711287812, -888589898, -117660617
    .word 2508980, -3815725, -1109516, -2811291
    .word 642926661, -977780347, -284313712, -720393920
    .word -2028118, 1937570, -4158088, -2983781
    .word -519705671, 496502727, -1065510939, -764594519
    .word -2635473, -3073009, -3222807, 3121440
    .word -675340520, -787459213, -825844983, 799869667
    .word -3852015, 1277625, 4183372, -274060
    .word -987079667, 327391679, 1071989969, -70227934
    .word -565603, -3334383, 482649, -1148858
    .word -144935890, -854436357, 123678909, -294395108
    .word -169688, 2462444, 1528066, -2962264
    .word -43482586, 631001801, 391567239, -759080783
    .word 1987814, 4166425, 235407, 3250154
    .word 509377762, 1067647297, 60323094, 832852657
    .word 3197248, -3488383, 1736313, 3258457
    .word 819295484, -893898890, 444930577, 834980303
    .word 8380417, 8380417, 8380417, 8380417
    .word 58728449, 58728449, 58728449, 58728449
    .word 16382, 16382, 16382, 16382
    .word 4197891, 4197891, 4197891, 4197891
.Lmul1024_ntt_p0_inverse:
    .word -3572223, -915382907, -3572223, -915382907
    .word -3765607, -964937599, -3761513, -963888510
    .word -3572223, -915382907, -3765607, -964937599
    .word -3761513, -963888510, 2883726, 738955404
    .word -3201494, -820383522, -3201430, -820367122
    .word 3145678, 806080660, -3572223, -915382907
    .word -3765607, -964937599, -3761513, -963888510
    .word 2883726, 738955404, -3201494, -820383522
    .word -3201430, -820367122, 3145678, 806080660
    .word -2129892, -545785280, 2682288, 687336873
    .word 601683, 154181397, -3542485, -907762539
    .word -557458, -142848732, 1221177, 312926867
    .word -1005239, -257592709, -3764867, -964747974
    .word -3572223, -915382907, -3765607, -964937599
    .word -3761513, -963888510, 2883726, 738955404
    .word -3201494, -820383522, -3201430, -820367122
    .word 3145678, 806080660, -2129892, -545785280
    .word 2682288, 687336873, 601683, 154181397
    .word -3542485, -907762539, -557458, -142848732
    .word 1221177, 312926867, -1005239, -257592709
    .word -3764867, -964747974, 1335936, 342333886
    .word 676590, 173376332, 3524442, 903139016
    .word 434125, 111244624, 4063053, 1041158200
    .word -3370349, -863652652, -1674615, -429120452
    .word -2663378, -682491182, 3585098, 918682129
    .word -642628, -164673562, 2283733, 585207070
    .word -2815639, -721508096, -2453983, -628833668
    .word -1460718, -374309300, 1714295, 439288460
    .word 3227876, 827143915, 0, 0
.Lmul1024_ntt_p0_inverse_small:
    .word 1, -3572223, -3765607, -3761513
    .word 256, -915382907, -964937599, -963888510
    .word 2883726, -3201494, -3201430, 3145678
    .word 738955404, -820383522, -820367122, 806080660
    .word -2129892, 2682288, 601683, -3542485
    .word -545785280, 687336873, 154181397, -907762539
    .word -557458, 1221177, -1005239, -3764867
    .word -142848732, 312926867, -257592709, -964747974
    .word 1335936, 676590, 3524442, 434125
    .word 342333886, 173376332, 903139016, 111244624
    .word 4063053, -3370349, -1674615, -2663378
    .word 1041158200, -863652652, -429120452, -682491182
    .word 3585098, -642628, 2283733, -2815639
    .word 918682129, -164673562, 585207070, -721508096
    .word -2453983, -1460718, 1714295, 3227876
    .word -628833668, -374309300, 439288460, 827143915
    .word -2156050, 3241972, -2071829, 4018989
    .word -552488273, 830756018, -530906624, 1029866791
    .word -928749, 394148, -3506380, -1095468
    .word -237992130, 101000509, -898510625, -280713909
    .word 3586446, 2740543, -3602218, -3182878
    .word 919027554, 702264730, -923069133, -815613168
    .word -3704823, -1159875, 2101410, 3110818
    .word -949361686, -297218217, 538486762, 797147778
    .word -3870317, 556856, 2897314, -3192354
    .word -991769559, 142694469, 742437332, -818041395
    .word -3345963, -1858416, 1853806, -2917338
    .word -857403734, -476219497, 475038184, -747568486
    .word 1935799, 3756790, -3950053, 1716988
    .word 496048908, 962678241, -1012201926, 439978542
    .word 817536, 3574466, 1759347, -3415069
    .word 209493775, 915957677, 450833045, -875112161
    .word 1, -3765607, 2883726, -3201430
    .word 256, -964937599, 738955404, -820367122
    .word -3572223, -3761513, -3201494, 3145678
    .word -915382907, -963888510, -820383522, 806080660
    .word -2129892, 601683, -557458, -1005239
    .word -545785280, 154181397, -142848732, -257592709
    .word 2682288, -3542485, 1221177, -3764867
    .word 687336873, -907762539, 312926867, -964747974
    .word 1335936, 3524442, 4063053, -1674615
    .word 342333886, 903139016, 1041158200, -429120452
    .word 676590, 434125, -3370349, -2663378
    .word 173376332, 111244624, -863652652, -682491182
    .word 3585098, 2283733, -2453983, 1714295
    .word 918682129, 585207070, -628833668, 439288460
    .word -642628, -2815639, -1460718, 3227876
    .word -164673562, -721508096, -374309300, 827143915
    .word -2156050, -2071829, -928749, -3506380
    .word -552488273, -530906624, -237992130, -898510625
    .word 3241972, 4018989, 394148, -1095468
    .word 830756018, 1029866791, 101000509, -280713909
    .word 3586446, -3602218, -3704823, 2101410
    .word 919027554, -923069133, -949361686, 538486762
    .word 2740543, -3182878, -1159875, 3110818
    .word 702264730, -815613168, -297218217, 797147778
    .word -3870317, 2897314, -3345963, 1853806
    .word -991769559, 742437332, -857403734, 475038184
    .word 556856, -3192354, -1858416, -2917338
    .word 142694469, -818041395, -476219497, -747568486
    .word 1935799, -3950053, 817536, 1759347
    .word 496048908, -1012201926, 209493775, 450833045
    .word 3756790, 1716988, 3574466, -3415069
    .word 962678241, 439978542, 915957677, -875112161
    .word -3258457, -1736313, 3488383, -3197248
    .word -834980303, -444930577, 893898890, -819295484
    .word -3250154, -235407, -4166425, -1987814
    .word -832852657, -60323094, -1067647297, -509377762
    .word 2962264, -1528066, -2462444, 169688
    .word 759080783, -391567239, -631001801, 43482586
    .word 1148858, -482649, 3334383, 565603
    .word 294395108, -123678909, 854436357, 144935890
    .word 274060, -4183372, -1277625, 3852015
    .word 70227934, -1071989969, -327391679, 987079667
    .word -3121440, 3222807, 3073009, 2635473
    .word -799869667, 825844983, 787459213, 675340520
    .word 2983781, 4158088, -1937570, 2028118
    .word 764594519, 1065510939, -496502727, 519705671
    .word 2811291, 1109516, 3815725, -2508980
    .word 720393920, 284313712, 977780347, -642926661
    .word 459163, 3467665, 2775755, -2778788
    .word 117660617, 888589898, 711287812, -712065019
    .word -653275, -2312838, 1356448, -2683270
    .word -167401858, -592665232, 347590090, -687588511
    .word 1922253, 1744507, -1011223, -327848
    .word 492577742, 447030292, -259126110, -84011120
    .word -3818627, 2236726, 2354215, -348812
    .word -978523985, 573161516, 603268097, -89383150
    .word -621164, 1317678, -2925816, -1226661
    .word -159173408, 337655269, -749740976, -314332144
    .word 3035980, -2461387, -3374250, -3901472
    .word 777970524, -630730945, -864652284, -999753034
    .word 4182915, -2362063, 2391089, 1787943
    .word 1071872863, -605279149, 612717067, 458160776
    .word 3482206, 1300016, 2254727, 2579253
    .word 892316032, 333129378, 577774276, 660934133
.Lmul1024_ntt_pack:
    .word 1, 256, 65536, 16777216
.section .note.GNU-stack,"",%progbits
