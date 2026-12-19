// @id: gf_sat64_77t2p566m1_fp2_montmul__3
// @tags: sat64, fp2, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_77t2p566m1_fp2_montmul__2
// @sat64-recipe: neon-cached-single-correction-gauss-block2
// @note: Use signed input differences directly in the Gauss products.
// @sat64-frame: 864
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 18 little-endian words.
// Coefficients are canonical modulo 77*2^566-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe77t2p566m1_xp2a1_montmul
.type fe77t2p566m1_xp2a1_montmul, %function
fe77t2p566m1_xp2a1_montmul:
    sub sp, sp, #864

// Unpack all four operands before computing the signed Gauss products.
slothy_zone0_begin:
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw2>.16b, v<operand_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand3>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x1, #64] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw4>, x<block_lo>
    ins v<operand_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw3>.16b, v<operand_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand4>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    str q<operand1>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    str q<operand2>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    str q<operand3>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    str q<operand4>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x1, #72] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x1, #88] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw2>, [x1, #104] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw3>, [x1, #120] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw2>.16b, v<operand_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand3>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x1, #136] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw4>, x<block_lo>
    ins v<operand_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw3>.16b, v<operand_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand4>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    str q<operand1>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    str q<operand2>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    str q<operand3>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    str q<operand4>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw2>.16b, v<operand_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand3>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x2, #64] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw4>, x<block_lo>
    ins v<operand_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw3>.16b, v<operand_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand4>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    str q<operand1>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    str q<operand2>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    str q<operand3>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    str q<operand4>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    movi v<operand_mask>.16b, #255
    ushr v<operand_mask>.4s, v<operand_mask>.4s, #3
    ldr q<operand_raw0>, [x2, #72] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<operand_raw0>.16b, v<operand_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<operand_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand0>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw1>, [x2, #88] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw0>.16b, v<operand_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand1>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw2>, [x2, #104] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw1>.16b, v<operand_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand2>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr q<operand_raw3>, [x2, #120] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<operand_raw2>.16b, v<operand_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand3>.16b, v<digits>.16b, v<operand_mask>.16b
    ldr x<block_lo>, [x2, #136] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<operand_raw4>, x<block_lo>
    ins v<operand_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<operand_raw3>.16b, v<operand_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<operand4>.16b, v<digits>.16b, v<operand_mask>.16b
    str q<operand0>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    str q<operand1>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    str q<operand2>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    str q<operand3>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    str q<operand4>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
slothy_zone0_end:

// Keep the uncarried coefficients of a1 times the signed difference b0 minus b1.
slothy_zone1_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<ga1>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<ga2>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<ga3>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<ga4>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<gb0>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<gb1>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<gb2>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<gb3>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<gb4>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<extra0>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<extra1>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<extra2>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<extra3>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ldr q<extra4>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    sub v<gb0>.4s, v<gb0>.4s, v<extra0>.4s
    sub v<gb1>.4s, v<gb1>.4s, v<extra1>.4s
    sub v<gb2>.4s, v<gb2>.4s, v<extra2>.4s
    sub v<gb3>.4s, v<gb3>.4s, v<extra3>.4s
    sub v<gb4>.4s, v<gb4>.4s, v<extra4>.4s
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<poly_zero>.16b, #4
    smull v<gauss>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    str q<gauss>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    smull2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    str q<gauss>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    smull v<gauss>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    str q<gauss>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    smull2 v<gauss>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<gauss>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<gauss>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<gauss>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<gauss>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<gauss>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<gauss>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    str q<gauss>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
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
    str q<gauss>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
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
    str q<gauss>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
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
    str q<gauss>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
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
    str q<gauss>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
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
    str q<gauss>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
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
    str q<gauss>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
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
    str q<gauss>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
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
    str q<gauss>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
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
    str q<gauss>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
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
    str q<gauss>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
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
    str q<gauss>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<gauss>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<gauss>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<gauss>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<gauss>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    str q<gauss>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    smull2 v<gauss>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    str q<gauss>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
slothy_zone1_end:

// Carry the signed real product after adding the common Gauss term.
slothy_zone2_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<ga1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<ga2>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<ga3>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<ga4>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<gb0>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<gb1>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<gb2>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<gb3>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    ldr q<gb4>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<extra0>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<extra1>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<extra2>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<extra3>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<extra4>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    sub v<ga0>.4s, v<ga0>.4s, v<extra0>.4s
    sub v<ga1>.4s, v<ga1>.4s, v<extra1>.4s
    sub v<ga2>.4s, v<ga2>.4s, v<extra2>.4s
    sub v<ga3>.4s, v<ga3>.4s, v<extra3>.4s
    sub v<ga4>.4s, v<ga4>.4s, v<extra4>.4s
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<poly_zero>.16b, #4
    mov x<carry>, #0
    smull v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    smull v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    smull v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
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
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
    smull v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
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
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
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
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #2
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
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
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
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
    ldr q<common>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #8
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #14
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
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
    ldr q<common>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #20
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone2_end:

// Reduce the signed real product and correct its sign without branches.
slothy_zone3_begin:
    movz x3, #77
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #54
    str x<top_digit>, [sp, #64] // @slothy:writes=[scratch_word8]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #54
    ushr v<high_pair0>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #54
    ushr v<high_pair1>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #54
    ushr v<high_pair2>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #54
    ushr v<high_pair3>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #54
    ushr v<high_pair4>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<high_7>, x<high_7>, x4
    ldr x<high_8>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<high_8>, x<high_8>, xzr
    umov x4, v<high_pair0>.d[0]
    adds x<high_0>, x<high_0>, x4
    umov x4, v<high_pair0>.d[1]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<high_pair1>.d[0]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<high_pair1>.d[1]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<high_pair2>.d[0]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<high_pair2>.d[1]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<high_pair3>.d[0]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<high_pair3>.d[1]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<high_pair4>.d[0]
    adc x<high_8>, x<high_8>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    and x3, x3, x<high_7>
    adds x3, x3, #1
    adc x4, x<high_8>, xzr
    movz x<modulus_top>, #4928, lsl #48
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<high_8>, #63
    orr x4, x4, x3
    msub x<high_8>, x4, x<modulus_top>, x<high_8>
    adds x<high_0>, x<high_0>, x4
    str x<high_0>, [sp, #144] // @slothy:writes=[scratch_word18]
    adcs x<high_1>, x<high_1>, x3
    str x<high_1>, [sp, #152] // @slothy:writes=[scratch_word19]
    adcs x<high_2>, x<high_2>, x3
    str x<high_2>, [sp, #160] // @slothy:writes=[scratch_word20]
    adcs x<high_3>, x<high_3>, x3
    str x<high_3>, [sp, #168] // @slothy:writes=[scratch_word21]
    adcs x<high_4>, x<high_4>, x3
    str x<high_4>, [sp, #176] // @slothy:writes=[scratch_word22]
    adcs x<high_5>, x<high_5>, x3
    str x<high_5>, [sp, #184] // @slothy:writes=[scratch_word23]
    adcs x<high_6>, x<high_6>, x3
    str x<high_6>, [sp, #192] // @slothy:writes=[scratch_word24]
    adcs x<high_7>, x<high_7>, x3
    str x<high_7>, [sp, #200] // @slothy:writes=[scratch_word25]
    adc x<high_8>, x<high_8>, x3
    str x<high_8>, [sp, #208] // @slothy:writes=[scratch_word26]
slothy_zone3_end:

// Carry the nonnegative imaginary Gauss product after adding the shared term.
slothy_zone4_begin:
    movi v<poly_zero>.16b, #0
    ldr q<ga0>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    ldr q<ga1>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    ldr q<ga2>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<ga3>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<ga4>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<gb0>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<gb1>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<gb2>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<gb3>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ldr q<gb4>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    ldr q<extra0>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<extra1>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<extra2>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    ldr q<extra3>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<extra4>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    add v<ga0>.4s, v<ga0>.4s, v<extra0>.4s
    add v<ga1>.4s, v<ga1>.4s, v<extra1>.4s
    add v<ga2>.4s, v<ga2>.4s, v<extra2>.4s
    add v<ga3>.4s, v<ga3>.4s, v<extra3>.4s
    add v<ga4>.4s, v<ga4>.4s, v<extra4>.4s
    ext v<gauss_first>.16b, v<poly_zero>.16b, v<ga0>.16b, #12
    ext v<gauss_shift0>.16b, v<ga0>.16b, v<ga1>.16b, #4
    ext v<gauss_shift1>.16b, v<ga1>.16b, v<ga2>.16b, #4
    ext v<gauss_shift2>.16b, v<ga2>.16b, v<ga3>.16b, #4
    ext v<gauss_shift3>.16b, v<ga3>.16b, v<ga4>.16b, #4
    ext v<gauss_shift4>.16b, v<ga4>.16b, v<poly_zero>.16b, #4
    mov x<carry>, #0
    smull v<blocked_coeff0>.2d, v<ga0>.2s, v<gb0>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb0>.s[1]
    ldr q<common>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb0>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb0>.s[3]
    ldr q<common>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    smull v<blocked_coeff0>.2d, v<ga1>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb1>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb1>.s[1]
    ldr q<common>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga1>.4s, v<gb0>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift1>.2s, v<gb0>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga1>.2s, v<gb0>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift0>.4s, v<gb0>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga0>.4s, v<gb1>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift0>.2s, v<gb1>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga0>.2s, v<gb1>.s[2]
    smlal v<blocked_coeff1>.2d, v<gauss_first>.2s, v<gb1>.s[3]
    ldr q<common>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    smull v<blocked_coeff0>.2d, v<ga2>.2s, v<gb0>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift1>.4s, v<gb0>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga1>.4s, v<gb0>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift1>.2s, v<gb0>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga1>.2s, v<gb1>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift0>.4s, v<gb1>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga0>.4s, v<gb1>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift0>.2s, v<gb1>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga0>.2s, v<gb2>.s[0]
    smlal v<blocked_coeff0>.2d, v<gauss_first>.2s, v<gb2>.s[1]
    ldr q<common>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga2>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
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
    ldr q<common>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
    smull v<blocked_coeff0>.2d, v<ga4>.2s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb0>.s[0]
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
    ldr q<common>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb0>.s[1]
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
    ldr q<common>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb0>.s[3]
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
    ldr q<common>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #2
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb1>.s[1]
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
    ldr q<common>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb1>.s[3]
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
    ldr q<common>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #8
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #14
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb2>.s[1]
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
    ldr q<common>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb2>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb3>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb3>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb3>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga3>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift3>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga3>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift2>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #20
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb3>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb3>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb3>.s[3]
    smlal v<blocked_coeff0>.2d, v<ga4>.2s, v<gb4>.s[0]
    smlal2 v<blocked_coeff0>.2d, v<gauss_shift3>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga3>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift3>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb3>.s[3]
    smlal2 v<blocked_coeff1>.2d, v<ga4>.4s, v<gb4>.s[0]
    smlal v<blocked_coeff1>.2d, v<gauss_shift4>.2s, v<gb4>.s[1]
    smlal v<blocked_coeff1>.2d, v<ga4>.2s, v<gb4>.s[2]
    smlal2 v<blocked_coeff1>.2d, v<gauss_shift3>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
    smull2 v<blocked_coeff0>.2d, v<gauss_shift4>.4s, v<gb4>.s[1]
    smlal2 v<blocked_coeff0>.2d, v<ga4>.4s, v<gb4>.s[2]
    smlal v<blocked_coeff0>.2d, v<gauss_shift4>.2s, v<gb4>.s[3]
    ldr q<common>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    add v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<common>.2d
    smull2 v<blocked_coeff1>.2d, v<gauss_shift4>.4s, v<gb4>.s[3]
    ldr q<common>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    add v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<common>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
slothy_zone4_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone5_begin:
    movz x3, #77
    ldr x<low_digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #54
    str x<top_digit>, [sp, #64] // @slothy:writes=[scratch_word8]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #0] // @slothy:reads=[scratch_word0,scratch_word1]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #54
    ushr v<high_pair0>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #16] // @slothy:reads=[scratch_word2,scratch_word3]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #54
    ushr v<high_pair1>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #32] // @slothy:reads=[scratch_word4,scratch_word5]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #54
    ushr v<high_pair2>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #48] // @slothy:reads=[scratch_word6,scratch_word7]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #54
    ushr v<high_pair3>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #54
    ushr v<high_pair4>.2d, v<bottom>.2d, #10
    shl v<top>.2d, v<top>.2d, #22
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #72] // @slothy:reads=[scratch_word9]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #80] // @slothy:reads=[scratch_word10]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #88] // @slothy:reads=[scratch_word11]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<high_7>, x<high_7>, x4
    ldr x<high_8>, [sp, #136] // @slothy:reads=[scratch_word17]
    adc x<high_8>, x<high_8>, xzr
    umov x4, v<high_pair0>.d[0]
    adds x<high_0>, x<high_0>, x4
    umov x4, v<high_pair0>.d[1]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<high_pair1>.d[0]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<high_pair1>.d[1]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<high_pair2>.d[0]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<high_pair2>.d[1]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<high_pair3>.d[0]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<high_pair3>.d[1]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<high_pair4>.d[0]
    adc x<high_8>, x<high_8>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    and x3, x3, x<high_7>
    adds x3, x3, #1
    adc x4, x<high_8>, xzr
    movz x3, #4928, lsl #48
    subs x4, x4, x3
    csel x<high_8>, x4, x<high_8>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [x0, #72] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #80] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #88] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, xzr
    str x<high_4>, [x0, #104] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, xzr
    str x<high_5>, [x0, #112] // @slothy:writes=[field_buffers]
    adcs x<high_6>, x<high_6>, xzr
    str x<high_6>, [x0, #120] // @slothy:writes=[field_buffers]
    adc x<high_7>, x<high_7>, xzr
    str x<high_7>, [x0, #128] // @slothy:writes=[field_buffers]
    str x<high_8>, [x0, #136] // @slothy:writes=[field_buffers]
slothy_zone5_end:

// Write the real coefficient after all input loads.
slothy_zone6_begin:
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #192] // @slothy:reads=[scratch_word24]
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #200] // @slothy:reads=[scratch_word25]
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #208] // @slothy:reads=[scratch_word26]
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone6_end:

    add sp, sp, #864
    ret
.size fe77t2p566m1_xp2a1_montmul, .-fe77t2p566m1_xp2a1_montmul
.section .note.GNU-stack,"",%progbits
