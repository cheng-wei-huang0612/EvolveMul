// @id: gf_sat64_117t2p374m1_fp2_montsqr__5
// @tags: sat64, fp2, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_117t2p374m1_fp2_montsqr__4
// @sat64-recipe: neon-direct-quotient-offset-short-fold-three-squares-group-budget33-block4
// @note: Fold and reduce both components using resident scalar words.
// @sat64-frame: 480
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 117*2^374-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe117t2p374m1_xp2a1_montsqr
.type fe117t2p374m1_xp2a1_montsqr, %function
fe117t2p374m1_xp2a1_montsqr:
    sub sp, sp, #480
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Unpack both coefficients once for the three square convolutions.
slothy_zone0_begin:
    movi v<unpacked_mask>.16b, #255
    ushr v<unpacked_mask>.4s, v<unpacked_mask>.4s, #4
    ldr q<unpacked_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw0>.16b, #7
    zip1 v<digits>.2d, v<unpacked_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked0>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked1>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw1>.16b, v<unpacked_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked2>.16b, v<digits>.16b, v<unpacked_mask>.16b
    movi v<unpacked_zero>.16b, #0
    ext v<group_data>.16b, v<unpacked_raw2>.16b, v<unpacked_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked3>.16b, v<digits>.16b, v<unpacked_mask>.16b
    str q<unpacked0>, [sp, #288] // @slothy:writes=[scratch_word36,scratch_word37]
    str q<unpacked1>, [sp, #304] // @slothy:writes=[scratch_word38,scratch_word39]
    str q<unpacked2>, [sp, #320] // @slothy:writes=[scratch_word40,scratch_word41]
    str q<unpacked3>, [sp, #336] // @slothy:writes=[scratch_word42,scratch_word43]
    movi v<unpacked_mask>.16b, #255
    ushr v<unpacked_mask>.4s, v<unpacked_mask>.4s, #4
    ldr q<unpacked_raw0>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw0>.16b, #7
    zip1 v<digits>.2d, v<unpacked_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked0>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw0>.16b, v<unpacked_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked1>.16b, v<digits>.16b, v<unpacked_mask>.16b
    ldr q<unpacked_raw2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<unpacked_raw1>.16b, v<unpacked_raw2>.16b, #12
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked2>.16b, v<digits>.16b, v<unpacked_mask>.16b
    movi v<unpacked_zero>.16b, #0
    ext v<group_data>.16b, v<unpacked_raw2>.16b, v<unpacked_zero>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<unpacked3>.16b, v<digits>.16b, v<unpacked_mask>.16b
    str q<unpacked0>, [sp, #352] // @slothy:writes=[scratch_word44,scratch_word45]
    str q<unpacked1>, [sp, #368] // @slothy:writes=[scratch_word46,scratch_word47]
    str q<unpacked2>, [sp, #384] // @slothy:writes=[scratch_word48,scratch_word49]
    str q<unpacked3>, [sp, #400] // @slothy:writes=[scratch_word50,scratch_word51]
slothy_zone0_end:

// Save the real input square as uncarried coefficient pairs.
slothy_zone1_begin:
    ldr q<neon_left0>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<neon_left1>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<neon_left2>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<neon_left3>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    str q<neon_sum0>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9]
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    str q<neon_sum0>, [sp, #80] // @slothy:writes=[scratch_word10,scratch_word11]
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    str q<neon_sum0>, [sp, #96] // @slothy:writes=[scratch_word12,scratch_word13]
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    str q<neon_sum0>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    str q<neon_sum0>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    str q<neon_sum0>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    str q<neon_sum0>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    umull v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    str q<neon_sum0>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    umull v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    str q<neon_sum0>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    umull v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    str q<neon_sum0>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    umull v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    str q<neon_sum0>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    umull v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    str q<neon_sum0>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    umull v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    str q<neon_sum0>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    str q<neon_sum0>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
slothy_zone1_end:

// Carry the signed difference of the two input squares.
slothy_zone2_begin:
    ldr q<neon_left0>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<neon_left1>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<neon_left2>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<neon_left3>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_unshifted_factor>, #54272
    movk x<fold_unshifted_factor>, #1, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_delayed>, #0
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    ldr q<first_square>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    ldr q<first_square>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #80] // @slothy:writes=[scratch_word10,scratch_word11]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    ldr q<first_square>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #96] // @slothy:writes=[scratch_word12,scratch_word13]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umull2 v<blocked_coeff3>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff3>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff3>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff3>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    ldr q<first_square>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff3>.2d
    str q<square_sum>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    sub v<blocked_coeff3>.2d, v<first_square>.2d, v<blocked_coeff3>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #416] // @slothy:writes=[scratch_word52]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #424] // @slothy:writes=[scratch_word53]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #432] // @slothy:writes=[scratch_word54]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #440] // @slothy:writes=[scratch_word55]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umull v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    ldr q<first_square>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    ldr q<first_square>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    ldr q<first_square>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #448] // @slothy:writes=[scratch_word56]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #456] // @slothy:writes=[scratch_word57]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    asr x<fold_carry>, x<fold_odd>, #28
    str x<fold_delayed>, [sp, #464] // @slothy:writes=[scratch_word58]
    ldr d<fold_lower_digits>, [sp, #416] // @slothy:reads=[scratch_word52]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x80000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    lsl x<fold_remainder>, x<fold_chunk>, #16
    lsr x<fold_word0>, x<fold_chunk>, #48
    umull v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    ldr q<first_square>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #176] // @slothy:writes=[scratch_word22,scratch_word23]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    ldr q<first_square>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    ldr q<first_square>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #208] // @slothy:writes=[scratch_word26,scratch_word27]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ldr d<fold_lower_digits>, [sp, #424] // @slothy:reads=[scratch_word53]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word0>, x<fold_chunk>, #8, #56
    ldr d<fold_lower_digits>, [sp, #432] // @slothy:reads=[scratch_word54]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    mov x<fold_word1>, x<fold_chunk>
    ldr d<fold_lower_digits>, [sp, #440] // @slothy:reads=[scratch_word55]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word1>, x<fold_chunk>, #56, #8
    lsr x<fold_word2>, x<fold_chunk>, #8
    umull v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    ldr q<first_square>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    str q<square_sum>, [sp, #224] // @slothy:writes=[scratch_word28,scratch_word29]
    sub v<blocked_coeff0>.2d, v<first_square>.2d, v<blocked_coeff0>.2d
    umull v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    ldr q<first_square>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    str q<square_sum>, [sp, #240] // @slothy:writes=[scratch_word30,scratch_word31]
    sub v<blocked_coeff1>.2d, v<first_square>.2d, v<blocked_coeff1>.2d
    umull v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    ldr q<first_square>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    str q<square_sum>, [sp, #256] // @slothy:writes=[scratch_word32,scratch_word33]
    sub v<blocked_coeff2>.2d, v<first_square>.2d, v<blocked_coeff2>.2d
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umull v<blocked_coeff3>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    ldr q<first_square>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    add v<square_sum>.2d, v<first_square>.2d, v<blocked_coeff3>.2d
    str q<square_sum>, [sp, #272] // @slothy:writes=[scratch_word34,scratch_word35]
    sub v<blocked_coeff3>.2d, v<first_square>.2d, v<blocked_coeff3>.2d
    ldr d<fold_lower_digits>, [sp, #448] // @slothy:reads=[scratch_word56]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word2>, x<fold_chunk>, #48, #16
    lsr x<fold_word3>, x<fold_chunk>, #16
    ldr d<fold_lower_digits>, [sp, #456] // @slothy:reads=[scratch_word57]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word3>, x<fold_chunk>, #40, #24
    lsr x<fold_word4>, x<fold_chunk>, #24
    ldr d<fold_lower_digits>, [sp, #464] // @slothy:reads=[scratch_word58]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, asr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    asr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word4>, x<fold_chunk>, #32, #32
    lsr x<fold_word5>, x<fold_chunk>, #32
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word5>, x<fold_even>, #24, #40
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    movz x<quotient_factor>, #117
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    add x<fold_word5>, x<fold_word5>, x<correction_lo>, lsl #6
    movz x4, #58048, lsl #48
    and x4, x4, x<fold_word5>, asr #63
    lsr x3, x<fold_word5>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbc x<fold_word5>, x<fold_word5>, x4
    stp x<fold_word4>, x<fold_word5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:

// Square the uncarried input sum and cancel the two individual squares.
slothy_zone3_begin:
    ldr q<neon_left0>, [sp, #288] // @slothy:reads=[scratch_word36,scratch_word37]
    ldr q<neon_left1>, [sp, #304] // @slothy:reads=[scratch_word38,scratch_word39]
    ldr q<neon_left2>, [sp, #320] // @slothy:reads=[scratch_word40,scratch_word41]
    ldr q<neon_left3>, [sp, #336] // @slothy:reads=[scratch_word42,scratch_word43]
    ldr q<neon_extra0>, [sp, #352] // @slothy:reads=[scratch_word44,scratch_word45]
    ldr q<neon_extra1>, [sp, #368] // @slothy:reads=[scratch_word46,scratch_word47]
    ldr q<neon_extra2>, [sp, #384] // @slothy:reads=[scratch_word48,scratch_word49]
    ldr q<neon_extra3>, [sp, #400] // @slothy:reads=[scratch_word50,scratch_word51]
    add v<neon_left0>.4s, v<neon_left0>.4s, v<neon_extra0>.4s
    add v<neon_left1>.4s, v<neon_left1>.4s, v<neon_extra1>.4s
    add v<neon_left2>.4s, v<neon_left2>.4s, v<neon_extra2>.4s
    add v<neon_left3>.4s, v<neon_left3>.4s, v<neon_extra3>.4s
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_unshifted_factor>, #54272
    movk x<fold_unshifted_factor>, #1, lsl #16
    dup v<fold_factor>.2s, w<fold_unshifted_factor>
    mov x<fold_delayed>, #0
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    ldr q<square_sum>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    ldr q<square_sum>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    ldr q<square_sum>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff3>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff3>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff3>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff3>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    ldr q<square_sum>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    sub v<blocked_coeff3>.2d, v<blocked_coeff3>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #416] // @slothy:writes=[scratch_word52]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #424] // @slothy:writes=[scratch_word53]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #432] // @slothy:writes=[scratch_word54]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #440] // @slothy:writes=[scratch_word55]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umull v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    ldr q<square_sum>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    ldr q<square_sum>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #416] // @slothy:reads=[scratch_word52]
    umull v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    ldr q<square_sum>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #448] // @slothy:writes=[scratch_word56]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    bfi x<fold_delayed>, x<fold_even>, #32, #28
    str x<fold_delayed>, [sp, #456] // @slothy:writes=[scratch_word57]
    and x<fold_delayed>, x<fold_odd>, #0xfffffff
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_delayed>, [sp, #464] // @slothy:writes=[scratch_word58]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x80000
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    lsl x<fold_remainder>, x<fold_chunk>, #16
    lsr x<fold_word0>, x<fold_chunk>, #48
    ldr d<fold_lower_digits>, [sp, #424] // @slothy:reads=[scratch_word53]
    umull v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    ldr q<square_sum>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #432] // @slothy:reads=[scratch_word54]
    umull v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    ldr q<square_sum>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #440] // @slothy:reads=[scratch_word55]
    umull v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    ldr q<square_sum>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word0>, x<fold_chunk>, #8, #56
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    mov x<fold_word1>, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word1>, x<fold_chunk>, #56, #8
    lsr x<fold_word2>, x<fold_chunk>, #8
    ldr d<fold_lower_digits>, [sp, #448] // @slothy:reads=[scratch_word56]
    umull v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    ldr q<square_sum>, [sp, #224] // @slothy:reads=[scratch_word28,scratch_word29]
    sub v<blocked_coeff0>.2d, v<blocked_coeff0>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #456] // @slothy:reads=[scratch_word57]
    umull v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    ldr q<square_sum>, [sp, #240] // @slothy:reads=[scratch_word30,scratch_word31]
    sub v<blocked_coeff1>.2d, v<blocked_coeff1>.2d, v<square_sum>.2d
    ldr d<fold_lower_digits>, [sp, #464] // @slothy:reads=[scratch_word58]
    umull v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff2>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    ldr q<square_sum>, [sp, #256] // @slothy:reads=[scratch_word32,scratch_word33]
    sub v<blocked_coeff2>.2d, v<blocked_coeff2>.2d, v<square_sum>.2d
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umull v<blocked_coeff3>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    ldr q<square_sum>, [sp, #272] // @slothy:reads=[scratch_word34,scratch_word35]
    sub v<blocked_coeff3>.2d, v<blocked_coeff3>.2d, v<square_sum>.2d
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word2>, x<fold_chunk>, #48, #16
    lsr x<fold_word3>, x<fold_chunk>, #16
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word3>, x<fold_chunk>, #40, #24
    lsr x<fold_word4>, x<fold_chunk>, #24
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #28, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word4>, x<fold_chunk>, #32, #32
    lsr x<fold_word5>, x<fold_chunk>, #32
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word5>, x<fold_even>, #24, #40
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    movz x<quotient_factor>, #117
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    add x<fold_word5>, x<fold_word5>, x<correction_lo>, lsl #6
    movz x4, #58048, lsl #48
    and x4, x4, x<fold_word5>, asr #63
    lsr x3, x<fold_word5>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #48] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #64] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbc x<fold_word5>, x<fold_word5>, x4
    stp x<fold_word4>, x<fold_word5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #480
    ret
.size fe117t2p374m1_xp2a1_montsqr, .-fe117t2p374m1_xp2a1_montsqr
.section .note.GNU-stack,"",%progbits
