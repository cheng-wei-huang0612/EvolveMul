// @id: gf_sat64_77t2p566m1_fp2_montmul__4
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_77t2p566m1_fp2_montmul__3
// @sat64-recipe: neon-resident-offset-fold-gauss
// @note: Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-frame: 992
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 18 little-endian words.
// Coefficients are canonical modulo 77*2^566-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe77t2p566m1_xp2a1_montmul
.type fe77t2p566m1_xp2a1_montmul, %function
fe77t2p566m1_xp2a1_montmul:
    sub sp, sp, #992
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Save the left imaginary coefficient and both signed left combinations.
slothy_zone0_begin:
    movi v<prepared_a0_mask>.16b, #255
    ushr v<prepared_a0_mask>.4s, v<prepared_a0_mask>.4s, #3
    ldr q<prepared_a0_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_a0_raw0>.16b, v<prepared_a0_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_a0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a00>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw0>.16b, v<prepared_a0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a01>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw1>.16b, v<prepared_a0_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a02>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr q<prepared_a0_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a0_raw2>.16b, v<prepared_a0_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a03>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr x<block_lo>, [x1, #64] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<prepared_a0_raw4>, x<block_lo>
    ins v<prepared_a0_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<prepared_a0_raw3>.16b, v<prepared_a0_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a04>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    movi v<prepared_a1_mask>.16b, #255
    ushr v<prepared_a1_mask>.4s, v<prepared_a1_mask>.4s, #3
    ldr q<prepared_a1_raw0>, [x1, #72] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_a1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw1>, [x1, #88] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw0>.16b, v<prepared_a1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw2>, [x1, #104] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw1>.16b, v<prepared_a1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr q<prepared_a1_raw3>, [x1, #120] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_a1_raw2>.16b, v<prepared_a1_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a13>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr x<block_lo>, [x1, #136] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<prepared_a1_raw4>, x<block_lo>
    ins v<prepared_a1_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<prepared_a1_raw3>.16b, v<prepared_a1_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a14>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    str q<prepared_a10>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    str q<prepared_a11>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    str q<prepared_a12>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    str q<prepared_a13>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    str q<prepared_a14>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    sub v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    add v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
slothy_zone0_end:

// Save the two right coefficients and their signed difference.
slothy_zone1_begin:
    movi v<prepared_b0_mask>.16b, #255
    ushr v<prepared_b0_mask>.4s, v<prepared_b0_mask>.4s, #3
    ldr q<prepared_b0_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_b0_raw0>.16b, v<prepared_b0_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_b0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b00>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw0>.16b, v<prepared_b0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b01>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw1>.16b, v<prepared_b0_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b02>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr q<prepared_b0_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b0_raw2>.16b, v<prepared_b0_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b03>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr x<block_lo>, [x2, #64] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<prepared_b0_raw4>, x<block_lo>
    ins v<prepared_b0_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<prepared_b0_raw3>.16b, v<prepared_b0_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b04>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    movi v<prepared_b1_mask>.16b, #255
    ushr v<prepared_b1_mask>.4s, v<prepared_b1_mask>.4s, #3
    ldr q<prepared_b1_raw0>, [x2, #72] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<prepared_b1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw1>, [x2, #88] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw0>.16b, v<prepared_b1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw2>, [x2, #104] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw1>.16b, v<prepared_b1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr q<prepared_b1_raw3>, [x2, #120] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<prepared_b1_raw2>.16b, v<prepared_b1_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b13>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr x<block_lo>, [x2, #136] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<prepared_b1_raw4>, x<block_lo>
    ins v<prepared_b1_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<prepared_b1_raw3>.16b, v<prepared_b1_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b14>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    str q<prepared_b00>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    str q<prepared_b10>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    sub v<prepared_term>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_term>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    str q<prepared_b01>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    str q<prepared_b11>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    sub v<prepared_term>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_term>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
    str q<prepared_b02>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    str q<prepared_b12>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    sub v<prepared_term>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_term>, [sp, #864] // @slothy:writes=[scratch_word108,scratch_word109]
    str q<prepared_b03>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    str q<prepared_b13>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    sub v<prepared_term>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    str q<prepared_term>, [sp, #880] // @slothy:writes=[scratch_word110,scratch_word111]
    str q<prepared_b04>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    str q<prepared_b14>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    sub v<prepared_term>.4s, v<prepared_b04>.4s, v<prepared_b14>.4s
    str q<prepared_term>, [sp, #896] // @slothy:writes=[scratch_word112,scratch_word113]
slothy_zone1_end:

// Keep the uncarried coefficients of a1 times the signed difference b0 minus b1.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<ga1>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<ga2>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<ga3>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<ga4>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<gb0>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ldr q<gb1>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    ldr q<gb2>, [sp, #864] // @slothy:reads=[scratch_word108,scratch_word109]
    ldr q<gb3>, [sp, #880] // @slothy:reads=[scratch_word110,scratch_word111]
    ldr q<gb4>, [sp, #896] // @slothy:reads=[scratch_word112,scratch_word113]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<poly_zero>.16b, #4
    smull v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    str q<gauss>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    smull2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    str q<gauss>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    smull v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    str q<gauss>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    smull2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    str q<gauss>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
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
    str q<gauss>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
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
    str q<gauss>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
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
    str q<gauss>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    smull2 v<gauss>.2d, v<ga3>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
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
    smlal v<gauss>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull v<gauss>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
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
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb4>.s[1]
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull2 v<gauss>.2d, v<ga4>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
slothy_zone2_end:

// Carry and reduce the signed real product within one region.
slothy_zone3_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    ldr q<ga1>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    ldr q<ga2>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<ga3>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<ga4>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<gb0>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<gb1>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<gb2>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<gb3>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<gb4>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #53248, lsl #32
    movk x<fold_scalar_factor>, #4, lsl #48
    movz x<fold_unshifted_factor>, #32768
    movk x<fold_unshifted_factor>, #38, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    smull v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #912] // @slothy:writes=[scratch_word114]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #920] // @slothy:writes=[scratch_word115]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    smull v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #928] // @slothy:writes=[scratch_word116]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #936] // @slothy:writes=[scratch_word117]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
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
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #944] // @slothy:writes=[scratch_word118]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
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
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #952] // @slothy:writes=[scratch_word119]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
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
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #960] // @slothy:writes=[scratch_word120]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga3>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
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
    smlal v<gauss>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #968] // @slothy:writes=[scratch_word121]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    smull v<gauss>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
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
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb4>.s[1]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #976] // @slothy:writes=[scratch_word122]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga4>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    str x<fold_delayed>, [sp, #984] // @slothy:writes=[scratch_word123]
    ldr d<fold_lower_digits>, [sp, #912] // @slothy:reads=[scratch_word114]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #920] // @slothy:reads=[scratch_word115]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #928] // @slothy:reads=[scratch_word116]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #936] // @slothy:reads=[scratch_word117]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #944] // @slothy:reads=[scratch_word118]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #952] // @slothy:reads=[scratch_word119]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #960] // @slothy:reads=[scratch_word120]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #968] // @slothy:reads=[scratch_word121]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #976] // @slothy:reads=[scratch_word122]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #984] // @slothy:reads=[scratch_word123]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word9>, x<fold_word9>, x<fold_even>, lsl #4
    and x<last_multiplier>, x<fold_word0>, #0x3fffffffffffff
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    umulh x<correction_hi>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<correction_hi>, x<correction_hi>, x<correction_lo>, #44
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #54
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #54
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #54
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #54
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #54
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #54
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #54
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #54
    adds x<quotient7>, x<quotient7>, x<correction_lo>, lsl #20
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #54
    adc x<quotient8>, x<quotient8>, x<correction_hi>
    and x3, x<quotient0>, x<quotient1>
    and x3, x3, x<quotient2>
    and x3, x3, x<quotient3>
    and x3, x3, x<quotient4>
    and x3, x3, x<quotient5>
    and x3, x3, x<quotient6>
    and x3, x3, x<quotient7>
    adds x3, x3, #1
    adc x4, x<quotient8>, xzr
    movz x<modulus_top>, #4928, lsl #48
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<quotient8>, #63
    orr x4, x4, x3
    msub x<quotient8>, x4, x<modulus_top>, x<quotient8>
    adds x<quotient0>, x<quotient0>, x4
    str x<quotient0>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<quotient1>, x<quotient1>, x3
    str x<quotient1>, [x0, #8] // @slothy:writes=[field_buffers]
    adcs x<quotient2>, x<quotient2>, x3
    str x<quotient2>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<quotient3>, x<quotient3>, x3
    str x<quotient3>, [x0, #24] // @slothy:writes=[field_buffers]
    adcs x<quotient4>, x<quotient4>, x3
    str x<quotient4>, [x0, #32] // @slothy:writes=[field_buffers]
    adcs x<quotient5>, x<quotient5>, x3
    str x<quotient5>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<quotient6>, x<quotient6>, x3
    str x<quotient6>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<quotient7>, x<quotient7>, x3
    str x<quotient7>, [x0, #56] // @slothy:writes=[field_buffers]
    adc x<quotient8>, x<quotient8>, x3
    str x<quotient8>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone3_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone4_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<ga1>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<ga2>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<ga3>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<ga4>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<gb0>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<gb1>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<gb2>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<gb3>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<gb4>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #53248, lsl #32
    movk x<fold_scalar_factor>, #4, lsl #48
    movz x<fold_unshifted_factor>, #32768
    movk x<fold_unshifted_factor>, #38, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    smull v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #912] // @slothy:writes=[scratch_word114]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #920] // @slothy:writes=[scratch_word115]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    smull v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #928] // @slothy:writes=[scratch_word116]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #936] // @slothy:writes=[scratch_word117]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    ldr q<common>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #944] // @slothy:writes=[scratch_word118]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    ldr q<common>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #952] // @slothy:writes=[scratch_word119]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    ldr q<common>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #960] // @slothy:writes=[scratch_word120]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga3>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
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
    smlal v<gauss>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #968] // @slothy:writes=[scratch_word121]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    smull v<gauss>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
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
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb4>.s[1]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #976] // @slothy:writes=[scratch_word122]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    smull2 v<gauss>.2d, v<ga4>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    str x<fold_delayed>, [sp, #984] // @slothy:writes=[scratch_word123]
    ldr d<fold_lower_digits>, [sp, #912] // @slothy:reads=[scratch_word114]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #920] // @slothy:reads=[scratch_word115]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #928] // @slothy:reads=[scratch_word116]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #936] // @slothy:reads=[scratch_word117]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb2>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga2>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #944] // @slothy:reads=[scratch_word118]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb2>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #952] // @slothy:reads=[scratch_word119]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #960] // @slothy:reads=[scratch_word120]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #968] // @slothy:reads=[scratch_word121]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #976] // @slothy:reads=[scratch_word122]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    ldr d<fold_lower_digits>, [sp, #984] // @slothy:reads=[scratch_word123]
    umlal v<gauss>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<gauss>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<gauss>.2d, v<gauss>.2d, v<common>.2d
    umov x<fold_even>, v<gauss>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word9>, x<fold_word9>, x<fold_even>, lsl #4
    and x<last_multiplier>, x<fold_word0>, #0x3fffffffffffff
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    umulh x<correction_hi>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<correction_hi>, x<correction_hi>, x<correction_lo>, #44
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #54
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #54
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #54
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #54
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #54
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #54
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #54
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #54
    adds x<quotient7>, x<quotient7>, x<correction_lo>, lsl #20
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #54
    adc x<quotient8>, x<quotient8>, x<correction_hi>
    and x3, x<quotient0>, x<quotient1>
    and x3, x3, x<quotient2>
    and x3, x3, x<quotient3>
    and x3, x3, x<quotient4>
    and x3, x3, x<quotient5>
    and x3, x3, x<quotient6>
    and x3, x3, x<quotient7>
    adds x3, x3, #1
    adc x4, x<quotient8>, xzr
    movz x3, #4928, lsl #48
    subs x4, x4, x3
    csel x<quotient8>, x4, x<quotient8>, cs
    adcs x<quotient0>, x<quotient0>, xzr
    str x<quotient0>, [x0, #72] // @slothy:writes=[field_buffers]
    adcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #80] // @slothy:writes=[field_buffers]
    adcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #88] // @slothy:writes=[field_buffers]
    adcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #104] // @slothy:writes=[field_buffers]
    adcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #112] // @slothy:writes=[field_buffers]
    adcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #120] // @slothy:writes=[field_buffers]
    adc x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #128] // @slothy:writes=[field_buffers]
    str x<quotient8>, [x0, #136] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #992
    ret
.size fe77t2p566m1_xp2a1_montmul, .-fe77t2p566m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
