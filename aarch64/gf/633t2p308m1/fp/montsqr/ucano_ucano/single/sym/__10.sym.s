// @id: gf_sat64_633t2p308m1_fp_montsqr__10
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, packed-fold, neon, fmov-pack
// @parent: gf_sat64_633t2p308m1_fp_montsqr__9
// @parent-recipe: neon-direct-quotient-compact-centered-fold-digits29-pair-windows-tail-pair-windows-raw-low-fold-both-block2
// @transform: raw-resident-last-64/zip32-0-shift1-word1
// @note: Preserve 5 raw product pairs across the fold seam. Reuse the two halves of each deinterleaved vector with separate scale factors.
// @sat64-frame: 64
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 5 little-endian words.
// Coefficients are canonical modulo 633*2^308-1.
// R is 2^320. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe633t2p308m1_montsqr
.type fe633t2p308m1_montsqr, %function
fe633t2p308m1_montsqr:
    sub sp, sp, #64
    stp d8, d9, [sp, #0]
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    mvni v<neon_left_mask>.4s, #224, lsl #24
    ldr d<digit_pair_low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #7] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #2
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<digit_pair_low>, [x1, #14] // @slothy:reads=[field_buffers]
    ldr d<digit_pair_high>, [x1, #21] // @slothy:reads=[field_buffers]
    ushr v<digit_pair_low>.2d, v<digit_pair_low>.2d, #4
    ushr v<digit_pair_high>.2d, v<digit_pair_high>.2d, #6
    zip1 v<digits>.2d, v<digit_pair_low>.2d, v<digit_pair_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<digit_tail_low>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<digit_tail_high>, [x1, #32] // @slothy:reads=[field_buffers]
    ushr v<digit_tail_high>.2d, v<digit_tail_high>.2d, #34
    zip1 v<digits>.2d, v<digit_tail_low>.2d, v<digit_tail_high>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_scalar_factor>, #2532, lsl #16
    dup v<fold_factor>.4s, w<fold_scalar_factor>
    shl v<fold_high_factor>.4s, v<fold_factor>.4s, #3
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<raw_pair_0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    umull2 v<raw_pair_1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<raw_pair_1>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    umull v<raw_pair_2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<raw_pair_2>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<raw_pair_2>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    umull2 v<raw_pair_3>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<raw_pair_3>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<raw_pair_3>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<raw_pair_3>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    umull v<raw_pair_4>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<raw_pair_4>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<raw_pair_4>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<raw_pair_4>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<raw_pair_4>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    umov w<fold_edge>, v<raw_pair_4>.s[3]
    lsl x<fold_carry>, x<fold_edge>, #3
    movi v<fold_raw1>.16b, #0
    ext v<fold_high>.16b, v<fold_raw1>.16b, v<raw_pair_0>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_0>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x1
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #34
    lsr x<fold_word0>, x<fold_chunk>, #30
    umull2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    ext v<fold_high>.16b, v<raw_pair_0>.16b, v<raw_pair_1>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_1>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff0>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #28, #36
    lsr x<fold_word1>, x<fold_chunk>, #36
    ext v<fold_high>.16b, v<raw_pair_1>.16b, v<raw_pair_2>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_2>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #22, #42
    lsr x<fold_word2>, x<fold_chunk>, #42
    umull2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    ext v<fold_high>.16b, v<raw_pair_2>.16b, v<raw_pair_3>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_3>.4s, v<fold_high>.4s
    umlal v<blocked_coeff0>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff0>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #16, #48
    lsr x<fold_word3>, x<fold_chunk>, #48
    ext v<fold_high>.16b, v<raw_pair_3>.16b, v<raw_pair_4>.16b, #12
    uzp1 v<fold_both>.4s, v<raw_pair_4>.4s, v<fold_high>.4s
    umlal v<blocked_coeff1>.2d, v<fold_both>.2s, v<fold_factor>.2s
    umlal2 v<blocked_coeff1>.2d, v<fold_both>.4s, v<fold_high_factor>.4s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #10, #54
    lsr x<fold_word4>, x<fold_chunk>, #54
    umull2 v<blocked_coeff0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word4>, x<fold_even>, #4, #60
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #34
    movz x<quotient_factor>, #633
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    add x<fold_word4>, x<fold_word4>, x<correction_lo>, lsl #22
    movz x4, #55408, lsl #48
    and x4, x4, x<fold_word4>, asr #63
    lsr x3, x<fold_word4>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbc x<fold_word4>, x<fold_word4>, x4
    str x<fold_word4>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d8, d9, [sp, #0]
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    add sp, sp, #64
    ret
.size fe633t2p308m1_montsqr, .-fe633t2p308m1_montsqr
.section .note.GNU-stack,"",%progbits
