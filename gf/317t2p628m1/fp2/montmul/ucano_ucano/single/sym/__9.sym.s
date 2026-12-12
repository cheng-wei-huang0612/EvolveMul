// @id: gf_sat64_317t2p628m1_fp2_montmul__9
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_317t2p628m1_fp2_montmul__8
// @sat64-recipe: neon-seeded-shared-independent-fold-gauss-pair-windows-compact-tail2-block2
// @note: Fuse each Gauss component's carry, fold, and short quotient.
// @sat64-frame: 1136
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 20 little-endian words.
// Coefficients are canonical modulo 317*2^628-1.
// R is 2^640. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe317t2p628m1_xp2a1_montmul
.type fe317t2p628m1_xp2a1_montmul, %function
fe317t2p628m1_xp2a1_montmul:
    sub sp, sp, #1136
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Save the left imaginary coefficient and both signed left combinations.
slothy_zone0_begin:
    mvni v<prepared_a0_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a00>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a01>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #36] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a02>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #43] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #50] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a03>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr d<digit_pair_low>, [x1, #58] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #65] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a04>.16b, v<digits>.16b, v<prepared_a0_mask>.16b
    ldr x<packed_tail_low>, [x1, #72] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #4, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #33
    bfi x<packed_tail>, x<packed_tail_second>, #32, #29
    movi v<prepared_a05>.16b, #0
    ins v<prepared_a05>.d[0], x<packed_tail>
    mvni v<prepared_a1_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #87] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a10>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #94] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #101] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a11>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #109] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #116] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a12>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #123] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #130] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a13>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr d<digit_pair_low>, [x1, #138] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #145] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_a14>.16b, v<digits>.16b, v<prepared_a1_mask>.16b
    ldr x<packed_tail_low>, [x1, #152] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #4, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #33
    bfi x<packed_tail>, x<packed_tail_second>, #32, #29
    movi v<prepared_a15>.16b, #0
    ins v<prepared_a15>.d[0], x<packed_tail>
    str q<prepared_a10>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    sub v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    add v<prepared_term>.4s, v<prepared_a00>.4s, v<prepared_a10>.4s
    str q<prepared_term>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    str q<prepared_a11>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    sub v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    add v<prepared_term>.4s, v<prepared_a01>.4s, v<prepared_a11>.4s
    str q<prepared_term>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    str q<prepared_a12>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    sub v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    add v<prepared_term>.4s, v<prepared_a02>.4s, v<prepared_a12>.4s
    str q<prepared_term>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    str q<prepared_a13>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    sub v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    add v<prepared_term>.4s, v<prepared_a03>.4s, v<prepared_a13>.4s
    str q<prepared_term>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    str q<prepared_a14>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    sub v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    add v<prepared_term>.4s, v<prepared_a04>.4s, v<prepared_a14>.4s
    str q<prepared_term>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    str q<prepared_a15>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    sub v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
    str q<prepared_term>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    add v<prepared_term>.4s, v<prepared_a05>.4s, v<prepared_a15>.4s
    str q<prepared_term>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
slothy_zone0_end:

// Save the two right coefficients and their signed difference.
slothy_zone1_begin:
    mvni v<prepared_b0_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b00>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b01>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #36] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b02>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #43] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #50] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b03>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr d<digit_pair_low>, [x2, #58] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #65] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b04>.16b, v<digits>.16b, v<prepared_b0_mask>.16b
    ldr x<packed_tail_low>, [x2, #72] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #4, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #33
    bfi x<packed_tail>, x<packed_tail_second>, #32, #29
    movi v<prepared_b05>.16b, #0
    ins v<prepared_b05>.d[0], x<packed_tail>
    mvni v<prepared_b1_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x2, #80] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #87] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b10>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #94] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #101] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b11>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #109] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #116] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b12>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #123] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #130] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b13>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr d<digit_pair_low>, [x2, #138] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x2, #145] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<prepared_b14>.16b, v<digits>.16b, v<prepared_b1_mask>.16b
    ldr x<packed_tail_low>, [x2, #152] // @slothy:reads=[field_buffers]
    ubfx x<packed_tail>, x<packed_tail_low>, #4, #29
    lsr x<packed_tail_second>, x<packed_tail_low>, #33
    bfi x<packed_tail>, x<packed_tail_second>, #32, #29
    movi v<prepared_b15>.16b, #0
    ins v<prepared_b15>.d[0], x<packed_tail>
    str q<prepared_b00>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    str q<prepared_b10>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
    sub v<prepared_term>.4s, v<prepared_b00>.4s, v<prepared_b10>.4s
    str q<prepared_term>, [sp, #944] // @slothy:writes=[scratch_word118,scratch_word119]
    str q<prepared_b01>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    str q<prepared_b11>, [sp, #864] // @slothy:writes=[scratch_word108,scratch_word109]
    sub v<prepared_term>.4s, v<prepared_b01>.4s, v<prepared_b11>.4s
    str q<prepared_term>, [sp, #960] // @slothy:writes=[scratch_word120,scratch_word121]
    str q<prepared_b02>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    str q<prepared_b12>, [sp, #880] // @slothy:writes=[scratch_word110,scratch_word111]
    sub v<prepared_term>.4s, v<prepared_b02>.4s, v<prepared_b12>.4s
    str q<prepared_term>, [sp, #976] // @slothy:writes=[scratch_word122,scratch_word123]
    str q<prepared_b03>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    str q<prepared_b13>, [sp, #896] // @slothy:writes=[scratch_word112,scratch_word113]
    sub v<prepared_term>.4s, v<prepared_b03>.4s, v<prepared_b13>.4s
    str q<prepared_term>, [sp, #992] // @slothy:writes=[scratch_word124,scratch_word125]
    str q<prepared_b04>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    str q<prepared_b14>, [sp, #912] // @slothy:writes=[scratch_word114,scratch_word115]
    sub v<prepared_term>.4s, v<prepared_b04>.4s, v<prepared_b14>.4s
    str q<prepared_term>, [sp, #1008] // @slothy:writes=[scratch_word126,scratch_word127]
    str q<prepared_b05>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    str q<prepared_b15>, [sp, #928] // @slothy:writes=[scratch_word116,scratch_word117]
    sub v<prepared_term>.4s, v<prepared_b05>.4s, v<prepared_b15>.4s
    str q<prepared_term>, [sp, #1024] // @slothy:writes=[scratch_word128,scratch_word129]
slothy_zone1_end:

// Keep the uncarried coefficients of a1 times the signed difference b0 minus b1.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<ga1>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<ga2>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<ga3>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<ga4>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<ga5>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<gb0>, [sp, #944] // @slothy:reads=[scratch_word118,scratch_word119]
    ldr q<gb1>, [sp, #960] // @slothy:reads=[scratch_word120,scratch_word121]
    ldr q<gb2>, [sp, #976] // @slothy:reads=[scratch_word122,scratch_word123]
    ldr q<gb3>, [sp, #992] // @slothy:reads=[scratch_word124,scratch_word125]
    ldr q<gb4>, [sp, #1008] // @slothy:reads=[scratch_word126,scratch_word127]
    ldr q<gb5>, [sp, #1024] // @slothy:reads=[scratch_word128,scratch_word129]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<ga5>.16b, #4
    ext v<gauss_shift5>.16b, v<ga5>.16b, v<poly_zero>.16b, #4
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
    smull v<gauss>.2d, v<ga5>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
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
    smlal v<gauss>.2d, v<ga0>.2s, v<gb5>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb5>.s[1]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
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
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb5>.s[1]
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb1>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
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
    smlal v<gauss>.2d, v<ga1>.2s, v<gb5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb5>.s[1]
    str q<gauss>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb1>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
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
    smlal2 v<gauss>.2d, v<ga1>.4s, v<gb5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb5>.s[1]
    str q<gauss>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb1>.s[3]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb2>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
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
    smlal v<gauss>.2d, v<ga2>.2s, v<gb5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift1>.4s, v<gb5>.s[1]
    str q<gauss>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb2>.s[1]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb2>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    smlal2 v<gauss>.2d, v<ga2>.4s, v<gb5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift2>.2s, v<gb5>.s[1]
    str q<gauss>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb2>.s[3]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb3>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb5>.s[1]
    str q<gauss>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb5>.s[1]
    str q<gauss>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb5>.s[1]
    str q<gauss>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb5>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb5>.s[1]
    str q<gauss>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb4>.s[3]
    smlal v<gauss>.2d, v<ga5>.2s, v<gb5>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb5>.s[1]
    str q<gauss>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    smull v<gauss>.2d, v<gauss_shift5>.2s, v<gb5>.s[1]
    str q<gauss>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
slothy_zone2_end:

// Carry and reduce the signed real product within one region.
slothy_zone3_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    ldr q<ga1>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    ldr q<ga2>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    ldr q<ga3>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    ldr q<ga4>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    ldr q<ga5>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<gb0>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<gb1>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<gb2>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<gb3>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<gb4>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<gb5>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<ga5>.16b, #4
    ext v<gauss_shift5>.16b, v<ga5>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #317, lsl #48
    movz x<fold_unshifted_factor>, #2536, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1040] // @slothy:writes=[scratch_word130]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1048] // @slothy:writes=[scratch_word131]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1056] // @slothy:writes=[scratch_word132]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1064] // @slothy:writes=[scratch_word133]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1072] // @slothy:writes=[scratch_word134]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1080] // @slothy:writes=[scratch_word135]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb0>.s[0]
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
    ldr q<blocked_coeff1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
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
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1088] // @slothy:writes=[scratch_word136]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1096] // @slothy:writes=[scratch_word137]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb4>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb4>.s[1]
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb4>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb4>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1104] // @slothy:writes=[scratch_word138]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1112] // @slothy:writes=[scratch_word139]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    asr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb5>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb5>.s[1]
    str x<fold_delayed>, [sp, #1120] // @slothy:writes=[scratch_word140]
    ldr d<fold_lower_digits>, [sp, #1040] // @slothy:reads=[scratch_word130]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr d<fold_lower_digits>, [sp, #1048] // @slothy:reads=[scratch_word131]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, #0x2
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    ldr q<blocked_coeff0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1056] // @slothy:reads=[scratch_word132]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    ldr d<fold_lower_digits>, [sp, #1064] // @slothy:reads=[scratch_word133]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    ldr q<blocked_coeff0>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1072] // @slothy:reads=[scratch_word134]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    ldr d<fold_lower_digits>, [sp, #1080] // @slothy:reads=[scratch_word135]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    ldr q<blocked_coeff0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1088] // @slothy:reads=[scratch_word136]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    ldr d<fold_lower_digits>, [sp, #1096] // @slothy:reads=[scratch_word137]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    ldr q<blocked_coeff0>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1104] // @slothy:reads=[scratch_word138]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #1112] // @slothy:reads=[scratch_word139]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    ldr q<blocked_coeff0>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1120] // @slothy:reads=[scratch_word140]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    asr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word9>, x<fold_word9>, x<fold_even>, lsl #62
    asr x<fold_word10>, x<fold_even>, #2
    eor x<last_multiplier>, x<fold_word0>, #0x800000000000000
    sbfx x<last_multiplier>, x<last_multiplier>, #0, #60
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    smulh x<correction_hi>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<correction_hi>, x<correction_hi>, x<correction_lo>, #56
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #60
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #60
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #60
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #60
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #60
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #60
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #60
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #60
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #60
    adds x<quotient8>, x<quotient8>, x<correction_lo>, lsl #8
    extr x<quotient9>, x<fold_word10>, x<fold_word9>, #60
    adc x<quotient9>, x<quotient9>, x<correction_hi>
    movz x4, #60464, lsl #48
    and x4, x4, x<quotient9>, asr #63
    lsr x3, x<quotient9>, #63
    subs x<quotient0>, x<quotient0>, x3
    str x<quotient0>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #8] // @slothy:writes=[field_buffers]
    sbcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #24] // @slothy:writes=[field_buffers]
    sbcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #40] // @slothy:writes=[field_buffers]
    sbcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #56] // @slothy:writes=[field_buffers]
    sbcs x<quotient8>, x<quotient8>, xzr
    str x<quotient8>, [x0, #64] // @slothy:writes=[field_buffers]
    sbc x<quotient9>, x<quotient9>, x4
    str x<quotient9>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone3_end:

// Carry and reduce the nonnegative imaginary product within one region.
slothy_zone4_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<ga1>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<ga2>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<ga3>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<ga4>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<ga5>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<gb0>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    ldr q<gb1>, [sp, #864] // @slothy:reads=[scratch_word108,scratch_word109]
    ldr q<gb2>, [sp, #880] // @slothy:reads=[scratch_word110,scratch_word111]
    ldr q<gb3>, [sp, #896] // @slothy:reads=[scratch_word112,scratch_word113]
    ldr q<gb4>, [sp, #912] // @slothy:reads=[scratch_word114,scratch_word115]
    ldr q<gb5>, [sp, #928] // @slothy:reads=[scratch_word116,scratch_word117]
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<ga5>.16b, #4
    ext v<gauss_shift5>.16b, v<ga5>.16b, v<poly_zero>.16b, #4
    movz x<fold_scalar_factor>, #317, lsl #48
    movz x<fold_unshifted_factor>, #2536, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    ldr q<blocked_coeff0>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<blocked_coeff1>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1040] // @slothy:writes=[scratch_word130]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1048] // @slothy:writes=[scratch_word131]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<blocked_coeff1>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1056] // @slothy:writes=[scratch_word132]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1064] // @slothy:writes=[scratch_word133]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<blocked_coeff1>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb2>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb2>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1072] // @slothy:writes=[scratch_word134]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1080] // @slothy:writes=[scratch_word135]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb0>.s[0]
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
    ldr q<blocked_coeff1>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb0>.s[1]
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
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb3>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb3>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1088] // @slothy:writes=[scratch_word136]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1096] // @slothy:writes=[scratch_word137]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb4>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb4>.s[1]
    ldr q<blocked_coeff1>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb4>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb4>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1104] // @slothy:writes=[scratch_word138]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #1112] // @slothy:writes=[scratch_word139]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr q<blocked_coeff0>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb5>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb5>.s[1]
    str x<fold_delayed>, [sp, #1120] // @slothy:writes=[scratch_word140]
    ldr d<fold_lower_digits>, [sp, #1040] // @slothy:reads=[scratch_word130]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    mov x<fold_word0>, x<fold_chunk>
    ldr d<fold_lower_digits>, [sp, #1048] // @slothy:reads=[scratch_word131]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, #0x2
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word0>, x<fold_word0>, x<fold_chunk>, lsl #58
    lsr x<fold_word1>, x<fold_chunk>, #6
    ldr q<blocked_coeff0>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb1>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb2>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga2>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift1>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1056] // @slothy:reads=[scratch_word132]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word1>, x<fold_word1>, x<fold_chunk>, lsl #52
    lsr x<fold_word2>, x<fold_chunk>, #12
    ldr d<fold_lower_digits>, [sp, #1064] // @slothy:reads=[scratch_word133]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word2>, x<fold_word2>, x<fold_chunk>, lsl #46
    lsr x<fold_word3>, x<fold_chunk>, #18
    ldr q<blocked_coeff0>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb2>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb2>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga2>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift2>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga2>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb2>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb2>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift2>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1072] // @slothy:reads=[scratch_word134]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word3>, x<fold_word3>, x<fold_chunk>, lsl #40
    lsr x<fold_word4>, x<fold_chunk>, #24
    ldr d<fold_lower_digits>, [sp, #1080] // @slothy:reads=[scratch_word135]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word4>, x<fold_word4>, x<fold_chunk>, lsl #34
    lsr x<fold_word5>, x<fold_chunk>, #30
    ldr q<blocked_coeff0>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb2>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb3>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga3>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift2>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1088] // @slothy:reads=[scratch_word136]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word5>, x<fold_word5>, x<fold_chunk>, lsl #28
    lsr x<fold_word6>, x<fold_chunk>, #36
    ldr d<fold_lower_digits>, [sp, #1096] // @slothy:reads=[scratch_word137]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word6>, x<fold_word6>, x<fold_chunk>, lsl #22
    lsr x<fold_word7>, x<fold_chunk>, #42
    ldr q<blocked_coeff0>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga5>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb5>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1104] // @slothy:reads=[scratch_word138]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word7>, x<fold_word7>, x<fold_chunk>, lsl #16
    lsr x<fold_word8>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #1112] // @slothy:reads=[scratch_word139]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word8>, x<fold_word8>, x<fold_chunk>, lsl #10
    lsr x<fold_word9>, x<fold_chunk>, #54
    ldr q<blocked_coeff0>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    smlal v<blocked_coeff0>.2d, v<gauss_shift5>.2s, v<gb4>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga5>.2s, v<gb5>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb5>.s[1]
    ldr q<blocked_coeff1>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    smlal v<blocked_coeff1>.2d, v<gauss_shift5>.2s, v<gb5>.s[1]
    ldr d<fold_lower_digits>, [sp, #1120] // @slothy:reads=[scratch_word140]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #29, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    orr x<fold_word9>, x<fold_word9>, x<fold_chunk>, lsl #4
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    orr x<fold_word9>, x<fold_word9>, x<fold_even>, lsl #62
    lsr x<fold_word10>, x<fold_even>, #2
    eor x<last_multiplier>, x<fold_word0>, #0x800000000000000
    sbfx x<last_multiplier>, x<last_multiplier>, #0, #60
    mul x<correction_lo>, x<last_multiplier>, x<fold_scalar_factor>
    smulh x<correction_hi>, x<last_multiplier>, x<fold_scalar_factor>
    extr x<correction_hi>, x<correction_hi>, x<correction_lo>, #56
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #60
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #60
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #60
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #60
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #60
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #60
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #60
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #60
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #60
    adds x<quotient8>, x<quotient8>, x<correction_lo>, lsl #8
    extr x<quotient9>, x<fold_word10>, x<fold_word9>, #60
    adc x<quotient9>, x<quotient9>, x<correction_hi>
    movz x4, #60464, lsl #48
    and x4, x4, x<quotient9>, asr #63
    lsr x3, x<quotient9>, #63
    subs x<quotient0>, x<quotient0>, x3
    str x<quotient0>, [x0, #80] // @slothy:writes=[field_buffers]
    sbcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #88] // @slothy:writes=[field_buffers]
    sbcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #96] // @slothy:writes=[field_buffers]
    sbcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #104] // @slothy:writes=[field_buffers]
    sbcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #112] // @slothy:writes=[field_buffers]
    sbcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #120] // @slothy:writes=[field_buffers]
    sbcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #128] // @slothy:writes=[field_buffers]
    sbcs x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #136] // @slothy:writes=[field_buffers]
    sbcs x<quotient8>, x<quotient8>, xzr
    str x<quotient8>, [x0, #144] // @slothy:writes=[field_buffers]
    sbc x<quotient9>, x<quotient9>, x4
    str x<quotient9>, [x0, #152] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #1136
    ret
.size fe317t2p628m1_xp2a1_montmul, .-fe317t2p628m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
