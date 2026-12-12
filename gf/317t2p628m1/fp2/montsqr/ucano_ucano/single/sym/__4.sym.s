// @id: gf_sat64_317t2p628m1_fp2_montsqr__4
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_317t2p628m1_fp2_montsqr__3
// @sat64-recipe: neon-paired-input-squares-block3
// @note: Keep both input squares live until their sum and difference are formed.
// @sat64-frame: 864
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 20 little-endian words.
// Coefficients are canonical modulo 317*2^628-1.
// R is 2^640. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe317t2p628m1_xp2a1_montsqr
.type fe317t2p628m1_xp2a1_montsqr, %function
fe317t2p628m1_xp2a1_montsqr:
    sub sp, sp, #864
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Unpack both coefficients once for the three square convolutions.
slothy_zone0_begin:
    movi v<cached_a0_mask>.16b, #255
    ushr v<cached_a0_mask>.4s, v<cached_a0_mask>.4s, #3
    ldr q<cached_a0_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<cached_a0_raw0>.16b, v<cached_a0_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<cached_a0_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a00>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    ldr q<cached_a0_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a0_raw0>.16b, v<cached_a0_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a01>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    ldr q<cached_a0_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a0_raw1>.16b, v<cached_a0_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a02>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    ldr q<cached_a0_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a0_raw2>.16b, v<cached_a0_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a03>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    ldr q<cached_a0_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a0_raw3>.16b, v<cached_a0_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a04>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    movi v<cached_a0_zero>.16b, #0
    ext v<group_data>.16b, v<cached_a0_raw4>.16b, v<cached_a0_zero>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a05>.16b, v<digits>.16b, v<cached_a0_mask>.16b
    movi v<cached_a1_mask>.16b, #255
    ushr v<cached_a1_mask>.4s, v<cached_a1_mask>.4s, #3
    ldr q<cached_a1_raw0>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<cached_a1_raw0>.16b, v<cached_a1_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<cached_a1_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a10>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    ldr q<cached_a1_raw1>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a1_raw0>.16b, v<cached_a1_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a11>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    ldr q<cached_a1_raw2>, [x1, #112] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a1_raw1>.16b, v<cached_a1_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a12>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    ldr q<cached_a1_raw3>, [x1, #128] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a1_raw2>.16b, v<cached_a1_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a13>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    ldr q<cached_a1_raw4>, [x1, #144] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<cached_a1_raw3>.16b, v<cached_a1_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a14>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    movi v<cached_a1_zero>.16b, #0
    ext v<group_data>.16b, v<cached_a1_raw4>.16b, v<cached_a1_zero>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<cached_a15>.16b, v<digits>.16b, v<cached_a1_mask>.16b
    str q<cached_a00>, [sp, #576] // @slothy:writes=[scratch_word72,scratch_word73]
    str q<cached_a10>, [sp, #672] // @slothy:writes=[scratch_word84,scratch_word85]
    add v<cached_sum>.4s, v<cached_a00>.4s, v<cached_a10>.4s
    str q<cached_sum>, [sp, #768] // @slothy:writes=[scratch_word96,scratch_word97]
    str q<cached_a01>, [sp, #592] // @slothy:writes=[scratch_word74,scratch_word75]
    str q<cached_a11>, [sp, #688] // @slothy:writes=[scratch_word86,scratch_word87]
    add v<cached_sum>.4s, v<cached_a01>.4s, v<cached_a11>.4s
    str q<cached_sum>, [sp, #784] // @slothy:writes=[scratch_word98,scratch_word99]
    str q<cached_a02>, [sp, #608] // @slothy:writes=[scratch_word76,scratch_word77]
    str q<cached_a12>, [sp, #704] // @slothy:writes=[scratch_word88,scratch_word89]
    add v<cached_sum>.4s, v<cached_a02>.4s, v<cached_a12>.4s
    str q<cached_sum>, [sp, #800] // @slothy:writes=[scratch_word100,scratch_word101]
    str q<cached_a03>, [sp, #624] // @slothy:writes=[scratch_word78,scratch_word79]
    str q<cached_a13>, [sp, #720] // @slothy:writes=[scratch_word90,scratch_word91]
    add v<cached_sum>.4s, v<cached_a03>.4s, v<cached_a13>.4s
    str q<cached_sum>, [sp, #816] // @slothy:writes=[scratch_word102,scratch_word103]
    str q<cached_a04>, [sp, #640] // @slothy:writes=[scratch_word80,scratch_word81]
    str q<cached_a14>, [sp, #736] // @slothy:writes=[scratch_word92,scratch_word93]
    add v<cached_sum>.4s, v<cached_a04>.4s, v<cached_a14>.4s
    str q<cached_sum>, [sp, #832] // @slothy:writes=[scratch_word104,scratch_word105]
    str q<cached_a05>, [sp, #656] // @slothy:writes=[scratch_word82,scratch_word83]
    str q<cached_a15>, [sp, #752] // @slothy:writes=[scratch_word94,scratch_word95]
    add v<cached_sum>.4s, v<cached_a05>.4s, v<cached_a15>.4s
    str q<cached_sum>, [sp, #848] // @slothy:writes=[scratch_word106,scratch_word107]
slothy_zone0_end:

// Carry the signed difference of the two input squares.
slothy_zone1_begin:
    ldr q<real_neon_left0>, [sp, #576] // @slothy:reads=[scratch_word72,scratch_word73]
    ldr q<real_neon_left1>, [sp, #592] // @slothy:reads=[scratch_word74,scratch_word75]
    ldr q<real_neon_left2>, [sp, #608] // @slothy:reads=[scratch_word76,scratch_word77]
    ldr q<real_neon_left3>, [sp, #624] // @slothy:reads=[scratch_word78,scratch_word79]
    ldr q<real_neon_left4>, [sp, #640] // @slothy:reads=[scratch_word80,scratch_word81]
    ldr q<real_neon_left5>, [sp, #656] // @slothy:reads=[scratch_word82,scratch_word83]
    shl v<real_neon_right0>.4s, v<real_neon_left0>.4s, #1
    shl v<real_neon_right1>.4s, v<real_neon_left1>.4s, #1
    shl v<real_neon_right2>.4s, v<real_neon_left2>.4s, #1
    shl v<real_neon_right3>.4s, v<real_neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<real_neon_first>.16b, v<neon_zero>.16b, v<real_neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    ldr q<imag_neon_left0>, [sp, #672] // @slothy:reads=[scratch_word84,scratch_word85]
    ldr q<imag_neon_left1>, [sp, #688] // @slothy:reads=[scratch_word86,scratch_word87]
    ldr q<imag_neon_left2>, [sp, #704] // @slothy:reads=[scratch_word88,scratch_word89]
    ldr q<imag_neon_left3>, [sp, #720] // @slothy:reads=[scratch_word90,scratch_word91]
    ldr q<imag_neon_left4>, [sp, #736] // @slothy:reads=[scratch_word92,scratch_word93]
    ldr q<imag_neon_left5>, [sp, #752] // @slothy:reads=[scratch_word94,scratch_word95]
    shl v<imag_neon_right0>.4s, v<imag_neon_left0>.4s, #1
    shl v<imag_neon_right1>.4s, v<imag_neon_left1>.4s, #1
    shl v<imag_neon_right2>.4s, v<imag_neon_left2>.4s, #1
    shl v<imag_neon_right3>.4s, v<imag_neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<imag_neon_first>.16b, v<neon_zero>.16b, v<imag_neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<real_neon_left0>.4s, v<diag_shift>.4s
    umull v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left0>.s[0]
    ushl v<diagonal>.4s, v<imag_neon_left0>.4s, v<diag_shift>.4s
    umull v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left0>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umull2 v<real_neon_sum0>.2d, v<real_neon_left0>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left0>.16b, v<real_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left0>.s[1]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left0>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left0>.16b, v<imag_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left0>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    sub v<blocked_coeff1>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umull v<real_neon_sum0>.2d, v<real_neon_left1>.2s, v<real_neon_right0>.s[0]
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[1]
    ushl v<diagonal>.4s, v<real_neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left0>.s[2]
    umull v<imag_neon_sum0>.2d, v<imag_neon_left1>.2s, v<imag_neon_right0>.s[0]
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[1]
    ushl v<diagonal>.4s, v<imag_neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left0>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    sub v<blocked_coeff2>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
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
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #6
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #12
    umull2 v<real_neon_sum0>.2d, v<real_neon_left1>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left1>.2s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left0>.16b, v<real_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left0>.s[3]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left1>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left1>.2s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left0>.16b, v<imag_neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left0>.s[3]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umull v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left1>.4s, v<real_neon_right0>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[3]
    ushl v<diagonal>.4s, v<real_neon_left1>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left1>.s[0]
    umull v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left1>.4s, v<imag_neon_right0>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[3]
    ushl v<diagonal>.4s, v<imag_neon_left1>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left1>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    sub v<blocked_coeff1>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umull2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<real_neon_left3>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left1>.4s, v<real_neon_right1>.s[0]
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left1>.s[1]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<imag_neon_left3>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left1>.4s, v<imag_neon_right1>.s[0]
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left1>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    sub v<blocked_coeff2>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #18
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #30
    umull v<real_neon_sum0>.2d, v<real_neon_left3>.2s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<real_neon_left3>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<real_neon_right0>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<real_neon_right1>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right1>.s[1]
    ushl v<diagonal>.4s, v<real_neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left1>.s[2]
    umull v<imag_neon_sum0>.2d, v<imag_neon_left3>.2s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<imag_neon_left3>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<imag_neon_right0>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<imag_neon_right1>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right1>.s[1]
    ushl v<diagonal>.4s, v<imag_neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left1>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umull2 v<real_neon_sum0>.2d, v<real_neon_left3>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left3>.2s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<real_neon_left3>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<real_neon_right1>.s[0]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left2>.2s, v<real_neon_right1>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left1>.16b, v<real_neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left1>.s[3]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left3>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left3>.2s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<imag_neon_left3>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<imag_neon_right1>.s[0]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left2>.2s, v<imag_neon_right1>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left1>.16b, v<imag_neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left1>.s[3]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    sub v<blocked_coeff1>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umull v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left3>.4s, v<real_neon_right0>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left3>.2s, v<real_neon_right1>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<real_neon_left3>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right1>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<real_neon_right1>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[3]
    ushl v<diagonal>.4s, v<real_neon_left2>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left2>.s[0]
    umull v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left3>.4s, v<imag_neon_right0>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left3>.2s, v<imag_neon_right1>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<imag_neon_left3>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right1>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<imag_neon_right1>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[3]
    ushl v<diagonal>.4s, v<imag_neon_left2>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left2>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    sub v<blocked_coeff2>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #42
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #48
    umull2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left3>.4s, v<real_neon_right1>.s[0]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left3>.2s, v<real_neon_right1>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<real_neon_left3>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right1>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left2>.4s, v<real_neon_right2>.s[0]
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left2>.s[1]
    umull2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left3>.4s, v<imag_neon_right1>.s[0]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left3>.2s, v<imag_neon_right1>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<imag_neon_left3>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right1>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left2>.4s, v<imag_neon_right2>.s[0]
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left2>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umull v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right0>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right0>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right1>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right1>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left3>.4s, v<real_neon_right1>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left3>.2s, v<real_neon_right2>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<real_neon_left3>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right2>.s[1]
    ushl v<diagonal>.4s, v<real_neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left2>.s[2]
    umull v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right0>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right0>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right1>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right1>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left3>.4s, v<imag_neon_right1>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left3>.2s, v<imag_neon_right2>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<imag_neon_left3>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right2>.s[1]
    ushl v<diagonal>.4s, v<imag_neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left2>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    sub v<blocked_coeff1>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right0>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right0>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right1>.s[0]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right1>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right1>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left3>.4s, v<real_neon_right2>.s[0]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right2>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left3>.2s, v<real_neon_right2>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left2>.16b, v<real_neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left2>.s[3]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right0>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right0>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right1>.s[0]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right1>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right1>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left3>.4s, v<imag_neon_right2>.s[0]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right2>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left3>.2s, v<imag_neon_right2>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left2>.16b, v<imag_neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left2>.s[3]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
    sub v<blocked_coeff2>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #54
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #2
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right0>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right1>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right1>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right1>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right2>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right2>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left3>.4s, v<real_neon_right2>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right2>.s[3]
    ushl v<diagonal>.4s, v<real_neon_left3>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left3>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right0>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right1>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right1>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right1>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right2>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right2>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left3>.4s, v<imag_neon_right2>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right2>.s[3]
    ushl v<diagonal>.4s, v<imag_neon_left3>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left3>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #416] // @slothy:writes=[scratch_word52,scratch_word53]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right1>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right1>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right2>.s[0]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right2>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right2>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right2>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left3>.4s, v<real_neon_right3>.s[0]
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left3>.s[1]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right1>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right1>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right2>.s[0]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right2>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right2>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right2>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left3>.4s, v<imag_neon_right3>.s[0]
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left3>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #432] // @slothy:writes=[scratch_word54,scratch_word55]
    sub v<blocked_coeff1>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right1>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right2>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right2>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right2>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right2>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right3>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right3>.s[1]
    ushl v<diagonal>.4s, v<real_neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left3>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right1>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right2>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right2>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right2>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right2>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right3>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right3>.s[1]
    ushl v<diagonal>.4s, v<imag_neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left3>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #448] // @slothy:writes=[scratch_word56,scratch_word57]
    sub v<blocked_coeff2>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #8
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #14
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #20
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right2>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right2>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right2>.s[3]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right3>.s[0]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right3>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left4>.2s, v<real_neon_right3>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left3>.16b, v<real_neon_left4>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left3>.s[3]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right2>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right2>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right2>.s[3]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right3>.s[0]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right3>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left4>.2s, v<imag_neon_right3>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left3>.16b, v<imag_neon_left4>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left3>.s[3]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #464] // @slothy:writes=[scratch_word58,scratch_word59]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right2>.s[3]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right3>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right3>.s[1]
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<real_neon_right3>.s[2]
    umlal v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right3>.s[3]
    ushl v<diagonal>.4s, v<real_neon_left4>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left4>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right2>.s[3]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right3>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right3>.s[1]
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<imag_neon_right3>.s[2]
    umlal v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right3>.s[3]
    ushl v<diagonal>.4s, v<imag_neon_left4>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left4>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #480] // @slothy:writes=[scratch_word60,scratch_word61]
    sub v<blocked_coeff1>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right3>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<real_neon_right3>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<real_neon_right3>.s[3]
    shl v<right_tail>.4s, v<real_neon_left4>.4s, #1
    umlal2 v<real_neon_sum0>.2d, v<real_neon_left4>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left4>.s[1]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right3>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<imag_neon_right3>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<imag_neon_right3>.s[3]
    shl v<right_tail>.4s, v<imag_neon_left4>.4s, #1
    umlal2 v<imag_neon_sum0>.2d, v<imag_neon_left4>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left4>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #496] // @slothy:writes=[scratch_word62,scratch_word63]
    sub v<blocked_coeff2>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #26
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #32
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
    lsr x<partial>, x<chunk>, #38
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<real_neon_right3>.s[3]
    shl v<right_tail>.4s, v<real_neon_left4>.4s, #1
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<right_tail>.s[0]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    umlal2 v<real_neon_sum0>.2d, v<real_rotated>.4s, v<right_tail>.s[1]
    ushl v<diagonal>.4s, v<real_neon_left4>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left4>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<imag_neon_right3>.s[3]
    shl v<right_tail>.4s, v<imag_neon_left4>.4s, #1
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<right_tail>.s[0]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    umlal2 v<imag_neon_sum0>.2d, v<imag_rotated>.4s, v<right_tail>.s[1]
    ushl v<diagonal>.4s, v<imag_neon_left4>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left4>.s[2]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #512] // @slothy:writes=[scratch_word64,scratch_word65]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    shl v<right_tail>.4s, v<real_neon_left4>.4s, #1
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<right_tail>.s[1]
    umlal v<real_neon_sum0>.2d, v<real_neon_left5>.2s, v<right_tail>.s[2]
    ext v<real_rotated>.16b, v<real_neon_left4>.16b, v<real_neon_left5>.16b, #4
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umlal2 v<real_neon_sum0>.2d, v<diagonal>.4s, v<real_neon_left4>.s[3]
    shl v<right_tail>.4s, v<imag_neon_left4>.4s, #1
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<right_tail>.s[1]
    umlal v<imag_neon_sum0>.2d, v<imag_neon_left5>.2s, v<right_tail>.s[2]
    ext v<imag_rotated>.16b, v<imag_neon_left4>.16b, v<imag_neon_left5>.16b, #4
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umlal2 v<imag_neon_sum0>.2d, v<diagonal>.4s, v<imag_neon_left4>.s[3]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #528] // @slothy:writes=[scratch_word66,scratch_word67]
    sub v<blocked_coeff1>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    shl v<right_tail>.4s, v<real_neon_left4>.4s, #1
    ext v<real_rotated>.16b, v<real_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<real_neon_sum0>.2d, v<real_rotated>.2s, v<right_tail>.s[3]
    ushl v<diagonal>.4s, v<real_neon_left5>.4s, v<diag_shift>.4s
    umlal v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left5>.s[0]
    shl v<right_tail>.4s, v<imag_neon_left4>.4s, #1
    ext v<imag_rotated>.16b, v<imag_neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<imag_neon_sum0>.2d, v<imag_rotated>.2s, v<right_tail>.s[3]
    ushl v<diagonal>.4s, v<imag_neon_left5>.4s, v<diag_shift>.4s
    umlal v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left5>.s[0]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #544] // @slothy:writes=[scratch_word68,scratch_word69]
    sub v<blocked_coeff2>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #192] // @slothy:writes=[scratch_word24]
    lsr x<partial>, x<chunk>, #44
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #200] // @slothy:writes=[scratch_word25]
    lsr x<partial>, x<chunk>, #50
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, asr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    asr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #208] // @slothy:writes=[scratch_word26]
    lsr x<partial>, x<chunk>, #56
    ushl v<diagonal>.4s, v<real_rotated>.4s, v<diag_shift>.4s
    umull v<real_neon_sum0>.2d, v<diagonal>.2s, v<real_neon_left5>.s[1]
    ushl v<diagonal>.4s, v<imag_rotated>.4s, v<diag_shift>.4s
    umull v<imag_neon_sum0>.2d, v<diagonal>.2s, v<imag_neon_left5>.s[1]
    add v<square_sum>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    str q<square_sum>, [sp, #560] // @slothy:writes=[scratch_word70,scratch_word71]
    sub v<blocked_coeff0>.2d, v<real_neon_sum0>.2d, v<imag_neon_sum0>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #2
    str x<partial>, [sp, #216] // @slothy:writes=[scratch_word27]
slothy_zone1_end:

// Reduce the signed real product and correct its sign without branches.
slothy_zone2_begin:
    movz x3, #317
    ldr x<low_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<top_digit>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #136] // @slothy:writes=[scratch_word17]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #52
    ushr v<high_pair3>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #52
    ushr v<high_pair4>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #184] // @slothy:reads=[scratch_word23]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<low_pair4>.d[1]
    ldr x<high_8>, [sp, #208] // @slothy:reads=[scratch_word26]
    adcs x<high_8>, x<high_8>, x4
    ldr x<high_9>, [sp, #216] // @slothy:reads=[scratch_word27]
    adc x<high_9>, x<high_9>, xzr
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
    adcs x<high_8>, x<high_8>, x4
    umov x4, v<high_pair4>.d[1]
    adc x<high_9>, x<high_9>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    and x3, x3, x<high_7>
    and x3, x3, x<high_8>
    adds x3, x3, #1
    adc x4, x<high_9>, xzr
    movz x<modulus_top>, #5072, lsl #48
    subs x4, x4, x<modulus_top>
    cset x4, cs
    asr x3, x<high_9>, #63
    orr x4, x4, x3
    msub x<high_9>, x4, x<modulus_top>, x<high_9>
    adds x<high_0>, x<high_0>, x4
    str x<high_0>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, x3
    str x<high_1>, [x0, #8] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, x3
    str x<high_2>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, x3
    str x<high_3>, [x0, #24] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, x3
    str x<high_4>, [x0, #32] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, x3
    str x<high_5>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<high_6>, x<high_6>, x3
    str x<high_6>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<high_7>, x<high_7>, x3
    str x<high_7>, [x0, #56] // @slothy:writes=[field_buffers]
    adcs x<high_8>, x<high_8>, x3
    str x<high_8>, [x0, #64] // @slothy:writes=[field_buffers]
    adc x<high_9>, x<high_9>, x3
    str x<high_9>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone2_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone3_begin:
    ldr q<neon_left0>, [sp, #768] // @slothy:reads=[scratch_word96,scratch_word97]
    ldr q<neon_left1>, [sp, #784] // @slothy:reads=[scratch_word98,scratch_word99]
    ldr q<neon_left2>, [sp, #800] // @slothy:reads=[scratch_word100,scratch_word101]
    ldr q<neon_left3>, [sp, #816] // @slothy:reads=[scratch_word102,scratch_word103]
    ldr q<neon_left4>, [sp, #832] // @slothy:reads=[scratch_word104,scratch_word105]
    ldr q<neon_left5>, [sp, #848] // @slothy:reads=[scratch_word106,scratch_word107]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    ldr q<square_sum>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    ldr q<square_sum>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    ldr q<square_sum>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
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
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #6
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #12
    umull2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    ldr q<square_sum>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    ldr q<square_sum>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    ldr q<square_sum>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #18
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #24
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #30
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left1>.s[2]
    ldr q<square_sum>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left1>.s[3]
    ldr q<square_sum>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left2>.s[0]
    ldr q<square_sum>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #36
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #42
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #48
    umull2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left2>.s[1]
    ldr q<square_sum>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    ldr q<square_sum>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    ldr q<square_sum>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #54
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #2
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    ldr q<square_sum>, [sp, #416] // @slothy:reads=[scratch_word52,scratch_word53]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    ldr q<square_sum>, [sp, #432] // @slothy:reads=[scratch_word54,scratch_word55]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff2>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    ldr q<square_sum>, [sp, #448] // @slothy:reads=[scratch_word56,scratch_word57]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #8
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #14
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #20
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    ldr q<square_sum>, [sp, #464] // @slothy:reads=[scratch_word58,scratch_word59]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff1>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    ldr q<square_sum>, [sp, #480] // @slothy:reads=[scratch_word60,scratch_word61]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff2>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff2>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    shl v<right_tail>.4s, v<neon_left4>.4s, #1
    umlal2 v<blocked_coeff2>.2d, v<neon_left4>.4s, v<right_tail>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left4>.s[1]
    ldr q<square_sum>, [sp, #496] // @slothy:reads=[scratch_word62,scratch_word63]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #26
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #32
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
    lsr x<partial>, x<chunk>, #38
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    shl v<right_tail>.4s, v<neon_left4>.4s, #1
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<right_tail>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<blocked_coeff0>.2d, v<rotated>.4s, v<right_tail>.s[1]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff0>.2d, v<diagonal>.4s, v<neon_left4>.s[2]
    ldr q<square_sum>, [sp, #512] // @slothy:reads=[scratch_word64,scratch_word65]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    shl v<right_tail>.4s, v<neon_left4>.4s, #1
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff1>.2d, v<rotated>.2s, v<right_tail>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<right_tail>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<blocked_coeff1>.2d, v<diagonal>.4s, v<neon_left4>.s[3]
    ldr q<square_sum>, [sp, #528] // @slothy:reads=[scratch_word66,scratch_word67]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    shl v<right_tail>.4s, v<neon_left4>.4s, #1
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    umull v<blocked_coeff2>.2d, v<rotated>.2s, v<right_tail>.s[3]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<diagonal>.2s, v<neon_left5>.s[0]
    ldr q<square_sum>, [sp, #544] // @slothy:reads=[scratch_word68,scratch_word69]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #192] // @slothy:writes=[scratch_word24]
    lsr x<partial>, x<chunk>, #44
    umov x<even>, v<blocked_coeff1>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff1>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #200] // @slothy:writes=[scratch_word25]
    lsr x<partial>, x<chunk>, #50
    umov x<even>, v<blocked_coeff2>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<blocked_coeff2>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #208] // @slothy:writes=[scratch_word26]
    lsr x<partial>, x<chunk>, #56
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<diagonal>.2s, v<neon_left5>.s[1]
    ldr q<square_sum>, [sp, #560] // @slothy:reads=[scratch_word70,scratch_word71]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umov x<even>, v<blocked_coeff0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #2
    str x<partial>, [sp, #216] // @slothy:writes=[scratch_word27]
slothy_zone3_end:

// Form the sparse Montgomery product halves two limbs at a time.
slothy_zone4_begin:
    movz x3, #317
    ldr x<low_digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    ldr x<top_digit>, [sp, #136] // @slothy:reads=[scratch_word17]
    mul x4, x<low_digit>, x3
    adds x<top_digit>, x<top_digit>, x4, lsl #52
    str x<top_digit>, [sp, #136] // @slothy:writes=[scratch_word17]
    orr x3, x3, x3, lsl #32
    dup v<factor>.2d, x3
    ldr q<digits>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair0>.2d, v<bottom>.2d, #52
    ushr v<high_pair0>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair0>.2d, v<high_pair0>.2d, v<top>.2d
    ldr q<digits>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair1>.2d, v<bottom>.2d, #52
    ushr v<high_pair1>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair1>.2d, v<high_pair1>.2d, v<top>.2d
    ldr q<digits>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair2>.2d, v<bottom>.2d, #52
    ushr v<high_pair2>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair2>.2d, v<high_pair2>.2d, v<top>.2d
    ldr q<digits>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair3>.2d, v<bottom>.2d, #52
    ushr v<high_pair3>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair3>.2d, v<high_pair3>.2d, v<top>.2d
    ldr q<digits>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    umull v<wide0>.2d, v<digits>.2s, v<factor>.2s
    umull2 v<wide1>.2d, v<digits>.4s, v<factor>.4s
    uzp1 v<bottom>.2d, v<wide0>.2d, v<wide1>.2d
    uzp2 v<top>.2d, v<wide0>.2d, v<wide1>.2d
    shl v<low_pair4>.2d, v<bottom>.2d, #52
    ushr v<high_pair4>.2d, v<bottom>.2d, #12
    shl v<top>.2d, v<top>.2d, #20
    add v<high_pair4>.2d, v<high_pair4>.2d, v<top>.2d
    umov x4, v<low_pair0>.d[1]
    ldr x<high_0>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<high_0>, x<high_0>, x4
    umov x4, v<low_pair1>.d[0]
    ldr x<high_1>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<high_1>, x<high_1>, x4
    umov x4, v<low_pair1>.d[1]
    ldr x<high_2>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<high_2>, x<high_2>, x4
    umov x4, v<low_pair2>.d[0]
    ldr x<high_3>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<high_3>, x<high_3>, x4
    umov x4, v<low_pair2>.d[1]
    ldr x<high_4>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<high_4>, x<high_4>, x4
    umov x4, v<low_pair3>.d[0]
    ldr x<high_5>, [sp, #184] // @slothy:reads=[scratch_word23]
    adcs x<high_5>, x<high_5>, x4
    umov x4, v<low_pair3>.d[1]
    ldr x<high_6>, [sp, #192] // @slothy:reads=[scratch_word24]
    adcs x<high_6>, x<high_6>, x4
    umov x4, v<low_pair4>.d[0]
    ldr x<high_7>, [sp, #200] // @slothy:reads=[scratch_word25]
    adcs x<high_7>, x<high_7>, x4
    umov x4, v<low_pair4>.d[1]
    ldr x<high_8>, [sp, #208] // @slothy:reads=[scratch_word26]
    adcs x<high_8>, x<high_8>, x4
    ldr x<high_9>, [sp, #216] // @slothy:reads=[scratch_word27]
    adc x<high_9>, x<high_9>, xzr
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
    adcs x<high_8>, x<high_8>, x4
    umov x4, v<high_pair4>.d[1]
    adc x<high_9>, x<high_9>, x4
    and x3, x<high_0>, x<high_1>
    and x3, x3, x<high_2>
    and x3, x3, x<high_3>
    and x3, x3, x<high_4>
    and x3, x3, x<high_5>
    and x3, x3, x<high_6>
    and x3, x3, x<high_7>
    and x3, x3, x<high_8>
    adds x3, x3, #1
    adc x4, x<high_9>, xzr
    movz x3, #5072, lsl #48
    subs x4, x4, x3
    csel x<high_9>, x4, x<high_9>, cs
    adcs x<high_0>, x<high_0>, xzr
    str x<high_0>, [x0, #80] // @slothy:writes=[field_buffers]
    adcs x<high_1>, x<high_1>, xzr
    str x<high_1>, [x0, #88] // @slothy:writes=[field_buffers]
    adcs x<high_2>, x<high_2>, xzr
    str x<high_2>, [x0, #96] // @slothy:writes=[field_buffers]
    adcs x<high_3>, x<high_3>, xzr
    str x<high_3>, [x0, #104] // @slothy:writes=[field_buffers]
    adcs x<high_4>, x<high_4>, xzr
    str x<high_4>, [x0, #112] // @slothy:writes=[field_buffers]
    adcs x<high_5>, x<high_5>, xzr
    str x<high_5>, [x0, #120] // @slothy:writes=[field_buffers]
    adcs x<high_6>, x<high_6>, xzr
    str x<high_6>, [x0, #128] // @slothy:writes=[field_buffers]
    adcs x<high_7>, x<high_7>, xzr
    str x<high_7>, [x0, #136] // @slothy:writes=[field_buffers]
    adc x<high_8>, x<high_8>, xzr
    str x<high_8>, [x0, #144] // @slothy:writes=[field_buffers]
    str x<high_9>, [x0, #152] // @slothy:writes=[field_buffers]
slothy_zone4_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #864
    ret
.size fe317t2p628m1_xp2a1_montsqr, .-fe317t2p628m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
