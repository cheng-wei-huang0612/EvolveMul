// @id: gf_sat64_117t2p374m1_fp_montmul__7
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_117t2p374m1_fp_montmul__6
// @parent-recipe: neon-direct-quotient-offset-compact-centered-fold-digits30-direct-windows-compact-tail3-raw-low-fold-both-block4
// @transform: zip32-0-shift1-word1
// @transform: base994/raw/last/64
// @note: Keep 6 fold groups across the split in vector registers. Combine split high words with UZP1. Keep the folded product and the quotient in registers.
// @sat64-frame: 64
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 6 little-endian words.
// Coefficients are canonical modulo 117*2^374-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe117t2p374m1_montmul
.type fe117t2p374m1_montmul, %function
fe117t2p374m1_montmul:
    sub sp, sp, #64
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    mvni v<neon_left_mask>.4s, #192, lsl #24
    ldr q<group_data>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #30
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<group_data>, [x1, #15] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #30
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<group_data>, [x1, #30] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #30
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<neon_left3>, [x1, #40] // @slothy:reads=[field_buffers]
    ushr v<neon_left3>.2d, v<neon_left3>.2d, #40
    mvni v<neon_right_mask>.4s, #192, lsl #24
    ldr q<group_data>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #30
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<group_data>, [x2, #15] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #30
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<group_data>, [x2, #30] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #4
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #30
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr d<neon_right3>, [x2, #40] // @slothy:reads=[field_buffers]
    ushr v<neon_right3>.2d, v<neon_right3>.2d, #40
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    movz x<fold_scalar_factor>, #16384
    movk x<fold_scalar_factor>, #29, lsl #16
    dup v<fold_factor>.4s, w<fold_scalar_factor>
    shl v<fold_high_factor>.4s, v<fold_factor>.4s, #2
    umull v<raw_pair_0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<raw_pair_0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umull2 v<raw_pair_1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<raw_pair_1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<raw_pair_1>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<raw_pair_1>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umull v<raw_pair_2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<raw_pair_2>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<raw_pair_2>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<raw_pair_2>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<raw_pair_2>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<raw_pair_2>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umull2 v<raw_pair_3>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<raw_pair_3>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<raw_pair_3>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<raw_pair_3>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<raw_pair_3>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<raw_pair_3>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<raw_pair_3>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<raw_pair_3>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umull v<raw_pair_4>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<raw_pair_4>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<raw_pair_4>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<raw_pair_4>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<raw_pair_4>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<raw_pair_4>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<raw_pair_4>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<raw_pair_4>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<raw_pair_4>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<raw_pair_4>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umull2 v<raw_pair_5>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<raw_pair_5>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<raw_pair_5>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<raw_pair_5>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<raw_pair_5>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<raw_pair_5>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<raw_pair_5>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<raw_pair_5>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<raw_pair_5>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<raw_pair_5>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<raw_pair_5>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<raw_pair_5>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umull v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umull v<blocked_coeff3>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff3>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff3>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff3>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff3>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff3>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff3>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff3>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff3>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff3>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff3>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umov w<fold_edge>, v<raw_pair_5>.s[3]
    lsl x<fold_carry>, x<fold_edge>, #2
    movi v<fold_raw1>.16b, #0
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<raw_pair_0>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_0>.4s, v<fold_high>.4s
    umlal v<blocked_coeff2>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff2>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, #0x800000
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #30
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #30
    lsr x<fold_carry>, x<fold_odd>, #30
    lsl x<fold_remainder>, x<fold_chunk>, #40
    lsr x<fold_word0>, x<fold_chunk>, #24
    ext v<fold_high>.16b, v<raw_pair_0>.16b, v<raw_pair_1>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_1>.4s, v<fold_high>.4s
    umlal v<blocked_coeff3>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff3>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #30
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #30
    lsr x<fold_carry>, x<fold_odd>, #30
    bfi x<fold_word0>, x<fold_chunk>, #36, #28
    lsr x<fold_word1>, x<fold_chunk>, #28
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umull v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umull v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umull v<blocked_coeff3>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff3>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff3>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    ext v<fold_high>.16b, v<raw_pair_1>.16b, v<raw_pair_2>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_2>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff0>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #30
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #30
    lsr x<fold_carry>, x<fold_odd>, #30
    bfi x<fold_word1>, x<fold_chunk>, #32, #32
    lsr x<fold_word2>, x<fold_chunk>, #32
    ext v<fold_high>.16b, v<raw_pair_2>.16b, v<raw_pair_3>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_3>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #30
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #30
    lsr x<fold_carry>, x<fold_odd>, #30
    bfi x<fold_word2>, x<fold_chunk>, #28, #36
    lsr x<fold_word3>, x<fold_chunk>, #36
    ext v<fold_high>.16b, v<raw_pair_3>.16b, v<raw_pair_4>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_4>.4s, v<fold_high>.4s
    umlal v<blocked_coeff2>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff2>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #30
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #30
    lsr x<fold_carry>, x<fold_odd>, #30
    bfi x<fold_word3>, x<fold_chunk>, #24, #40
    lsr x<fold_word4>, x<fold_chunk>, #40
    ext v<fold_high>.16b, v<raw_pair_4>.16b, v<raw_pair_5>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_5>.4s, v<fold_high>.4s
    umlal v<blocked_coeff3>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff3>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff3>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff3>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #30
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #30
    lsr x<fold_carry>, x<fold_odd>, #30
    bfi x<fold_word4>, x<fold_chunk>, #20, #44
    lsr x<fold_word5>, x<fold_chunk>, #44
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word5>, x<fold_even>, #16, #48
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #40
    movz x<quotient_factor>, #117
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    add x<fold_word5>, x<fold_word5>, x<correction_lo>, lsl #30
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
slothy_zone0_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #64
    ret
.size fe117t2p374m1_montmul, .-fe117t2p374m1_montmul
.section .note.GNU-stack,"",%progbits
