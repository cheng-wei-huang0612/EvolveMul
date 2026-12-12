// @id: gf_sat64_117t2p374m1_fp2_montmul__6
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_117t2p374m1_fp2_montmul__5
// @sat64-recipe: neon-direct-quotient-offset-centered-fold-gauss-block3
// @note: Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-frame: 736
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 117*2^374-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe117t2p374m1_xp2a1_montmul
.type fe117t2p374m1_xp2a1_montmul, %function
fe117t2p374m1_xp2a1_montmul:
    sub sp, sp, #736
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Save the left imaginary coefficient and both signed left combinations.
slothy_zone0_begin:
    movi v<prepared_a0_mask>.16b, #255
    ushr v<prepared_a0_mask>.4s, v<prepared_a0_mask>.4s, #4
    ldr q<prepared_a0_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_a0_raw0>.16b, v<prepared_a0_raw0>.16b, #7
    zip1 v<digits>.2d, v<prepared_a0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a00>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw0>.16b, v<prepared_a0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a01>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw1>.16b, v<prepared_a0_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a02>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    movi v<prepared_a0_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_a0_raw2>.16b, v<prepared_a0_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a03>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    movi v<prepared_a1_mask>.16b, #255
    ushr v<prepared_a1_mask>.4s, v<prepared_a1_mask>.4s, #4
    ldr q<prepared_a1_raw0>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw0>.16b, #7
    zip1 v<digits>.2d, v<prepared_a1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw1>.16b, v<prepared_a1_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    movi v<prepared_a1_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_a1_raw2>.16b, v<prepared_a1_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a13>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    str q<prepared_a10>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    str q<prepared_a11>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    str q<prepared_a12>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    str q<prepared_a13>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
slothy_zone0_end:

// Save the two right coefficients and their signed difference.
slothy_zone1_begin:
    movi v<prepared_b0_mask>.16b, #255
    ushr v<prepared_b0_mask>.4s, v<prepared_b0_mask>.4s, #4
    ldr q<prepared_b0_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_b0_raw0>.16b, v<prepared_b0_raw0>.16b, #7
    zip1 v<digits>.2d, v<prepared_b0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b00>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw0>.16b, v<prepared_b0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b01>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw1>.16b, v<prepared_b0_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b02>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    movi v<prepared_b0_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_b0_raw2>.16b, v<prepared_b0_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b03>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    movi v<prepared_b1_mask>.16b, #255
    ushr v<prepared_b1_mask>.4s, v<prepared_b1_mask>.4s, #4
    ldr q<prepared_b1_raw0>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw0>.16b, #7
    zip1 v<digits>.2d, v<prepared_b1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw1>, [x2, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw1>.16b, v<prepared_b1_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    movi v<prepared_b1_zero>.16b, #0
    ext v<group_data>.16b, v<prepared_b1_raw2>.16b, v<prepared_b1_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b13>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    str q<prepared_b00>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    str q<prepared_b10>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    sub v<prepared_term>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_term>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    str q<prepared_b01>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    str q<prepared_b11>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    sub v<prepared_term>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_term>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    str q<prepared_b02>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    str q<prepared_b12>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    sub v<prepared_term>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_term>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    str q<prepared_b03>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    str q<prepared_b13>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    sub v<prepared_term>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    str q<prepared_term>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
slothy_zone1_end:

// Keep the uncarried coefficients of a1 times the signed difference b0 minus b1.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    ldr q<ga1>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<ga2>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<ga3>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<gb0>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<gb1>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<gb2>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<gb3>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<poly_zero>.16b, #4
    smull v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    str q<gauss>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9]
    smull2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    str q<gauss>, [sp, #80] // @slothy:writes=[scratch_word10,scratch_word11]
    smull v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    str q<gauss>, [sp, #96] // @slothy:writes=[scratch_word12,scratch_word13]
    smull2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    str q<gauss>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull v<gauss>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull v<gauss>.2d, v<ga3>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb3>.s[1]
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb3>.s[1]
    str q<gauss>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    str q<gauss>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    str q<gauss>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull v<gauss>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
slothy_zone2_end:

// Carry and reduce the signed real product within one region.
slothy_zone3_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<ga1>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<ga2>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<ga3>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<gb0>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<gb1>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<gb2>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<gb3>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #7488, lsl #32
    movz x<fold_unshifted_factor>, #54272
    movk x<fold_unshifted_factor>, #1, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    smull v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull v<blocked_coeff2>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #672] // @slothy:writes=[scratch_word84]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #680] // @slothy:writes=[scratch_word85]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #688] // @slothy:writes=[scratch_word86]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    smull2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #696] // @slothy:writes=[scratch_word87]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #704] // @slothy:writes=[scratch_word88]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #712] // @slothy:writes=[scratch_word89]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    smull v<blocked_coeff0>.2d, v<ga3>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb3>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    str x<fold_delayed>, [sp, #720] // @slothy:writes=[scratch_word90]
    ldr d<fold_lower_digits>, [sp, #672] // @slothy:reads=[scratch_word84]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x80000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    lsl x<fold_remainder>, x<fold_chunk>, #16
    lsr x<fold_word0>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #680] // @slothy:reads=[scratch_word85]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word0>, x<fold_chunk>, #8, #56
    ldr d<fold_lower_digits>, [sp, #688] // @slothy:reads=[scratch_word86]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    mov x<fold_word1>, x<fold_chunk>
    smull v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #696] // @slothy:reads=[scratch_word87]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word1>, x<fold_chunk>, #56, #8
    lsr x<fold_word2>, x<fold_chunk>, #8
    ldr d<fold_lower_digits>, [sp, #704] // @slothy:reads=[scratch_word88]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word2>, x<fold_chunk>, #48, #16
    lsr x<fold_word3>, x<fold_chunk>, #16
    ldr d<fold_lower_digits>, [sp, #712] // @slothy:reads=[scratch_word89]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word3>, x<fold_chunk>, #40, #24
    lsr x<fold_word4>, x<fold_chunk>, #24
    smull v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #720] // @slothy:reads=[scratch_word90]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word4>, x<fold_chunk>, #32, #32
    lsr x<fold_word5>, x<fold_chunk>, #32
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word5>, x<fold_even>, #24, #40
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    smulh x<correction_hi>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<correction_hi>, x<correction_hi>, x<correction_lo>, #32
    adds x<fold_word4>, x<fold_word4>, x<correction_lo>, lsl #32
    adc x<fold_word5>, x<fold_word5>, x<correction_hi>
    movz x4, #58048, lsl #48
    and x4, x4, x<fold_word5>, asr #63
    lsr x3, x<fold_word5>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    str x<fold_word0>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word1>, x<fold_word1>, xzr
    str x<fold_word1>, [x0, #8] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    str x<fold_word2>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word3>, x<fold_word3>, xzr
    str x<fold_word3>, [x0, #24] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    str x<fold_word4>, [x0, #32] // @slothy:writes=[field_buffers]
    sbc x<fold_word5>, x<fold_word5>, x4
    str x<fold_word5>, [x0, #40] // @slothy:writes=[field_buffers]
slothy_zone3_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone4_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<ga1>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<ga2>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<ga3>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    ldr q<gb0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<gb1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<gb2>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<gb3>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #7488, lsl #32
    movz x<fold_unshifted_factor>, #54272
    movk x<fold_unshifted_factor>, #1, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    smull v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull v<blocked_coeff2>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #672] // @slothy:writes=[scratch_word84]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #680] // @slothy:writes=[scratch_word85]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #688] // @slothy:writes=[scratch_word86]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    smull2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff2>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #696] // @slothy:writes=[scratch_word87]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #704] // @slothy:writes=[scratch_word88]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #712] // @slothy:writes=[scratch_word89]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    smull v<blocked_coeff0>.2d, v<ga3>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb3>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff2>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff2>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff2>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    str x<fold_delayed>, [sp, #720] // @slothy:writes=[scratch_word90]
    ldr d<fold_lower_digits>, [sp, #672] // @slothy:reads=[scratch_word84]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x80000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    lsl x<fold_remainder>, x<fold_chunk>, #16
    lsr x<fold_word0>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #680] // @slothy:reads=[scratch_word85]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word0>, x<fold_chunk>, #8, #56
    ldr d<fold_lower_digits>, [sp, #688] // @slothy:reads=[scratch_word86]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    mov x<fold_word1>, x<fold_chunk>
    smull v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    smull v<blocked_coeff2>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff2>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff2>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff2>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff2>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #696] // @slothy:reads=[scratch_word87]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word1>, x<fold_chunk>, #56, #8
    lsr x<fold_word2>, x<fold_chunk>, #8
    ldr d<fold_lower_digits>, [sp, #704] // @slothy:reads=[scratch_word88]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word2>, x<fold_chunk>, #48, #16
    lsr x<fold_word3>, x<fold_chunk>, #16
    ldr d<fold_lower_digits>, [sp, #712] // @slothy:reads=[scratch_word89]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word3>, x<fold_chunk>, #40, #24
    lsr x<fold_word4>, x<fold_chunk>, #24
    smull v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #720] // @slothy:reads=[scratch_word90]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word4>, x<fold_chunk>, #32, #32
    lsr x<fold_word5>, x<fold_chunk>, #32
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word5>, x<fold_even>, #24, #40
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    smulh x<correction_hi>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<correction_hi>, x<correction_hi>, x<correction_lo>, #32
    adds x<fold_word4>, x<fold_word4>, x<correction_lo>, lsl #32
    adc x<fold_word5>, x<fold_word5>, x<correction_hi>
    movz x4, #58048, lsl #48
    and x4, x4, x<fold_word5>, asr #63
    lsr x3, x<fold_word5>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    str x<fold_word0>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<fold_word1>, x<fold_word1>, xzr
    str x<fold_word1>, [x0, #56] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    str x<fold_word2>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<fold_word3>, x<fold_word3>, xzr
    str x<fold_word3>, [x0, #72] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    str x<fold_word4>, [x0, #80] // @slothy:writes=[field_buffers]
    sbc x<fold_word5>, x<fold_word5>, x4
    str x<fold_word5>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #736
    ret
.size fe117t2p374m1_xp2a1_montmul, .-fe117t2p374m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
