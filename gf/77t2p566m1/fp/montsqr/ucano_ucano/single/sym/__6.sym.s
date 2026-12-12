// @id: gf_sat64_77t2p566m1_fp_montsqr__6
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_77t2p566m1_fp_montsqr__5
// @sat64-recipe: neon-packed-stream-folded-prime-product-digits28-factor-shifts-fold-first-compact-tail3-block2
// @note: Keep the folded product and the quotient in registers.
// @sat64-frame: 192
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 9 little-endian words.
// Coefficients are canonical modulo 77*2^566-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe77t2p566m1_montsqr
.type fe77t2p566m1_montsqr, %function
fe77t2p566m1_montsqr:
    sub sp, sp, #192
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    mvni v<neon_left_mask>.4s, #240, lsl #24
    ldr q<neon_left_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<neon_left_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #7
    zip1 v<digits>.2d, v<neon_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ext v<group_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #14
    ldr q<neon_left_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #5
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ext v<group_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #12
    ldr q<neon_left_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw2>.16b, v<neon_left_raw3>.16b, #3
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ext v<group_data>.16b, v<neon_left_raw2>.16b, v<neon_left_raw3>.16b, #10
    ldr d<neon_left_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw3>.16b, v<neon_left_raw4>.16b, #1
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ext v<group_data>.16b, v<neon_left_raw3>.16b, v<neon_left_raw4>.16b, #8
    ext v<upper_data>.16b, v<neon_left_raw3>.16b, v<neon_left_raw4>.16b, #15
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #28
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left4>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<neon_left5>, [x1, #64] // @slothy:reads=[field_buffers]
    ushr v<neon_left5>.2d, v<neon_left5>.2d, #48
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_scalar_factor>, #4928
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #112] // @slothy:writes=[scratch_word14]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #120] // @slothy:writes=[scratch_word15]
    umull v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0_diag>.4s, v<neon_left0>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0_diag>.4s, v<neon_left0>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #128] // @slothy:writes=[scratch_word16]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #136] // @slothy:writes=[scratch_word17]
    umull v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    ushl v<neon_left1_diag>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left1_diag>.2s, v<neon_left1>.s[0]
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<neon_shift1_diag>.4s, v<neon_shift1>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift1_diag>.2s, v<neon_left1>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #144] // @slothy:writes=[scratch_word18]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #152] // @slothy:writes=[scratch_word19]
    umull v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1_diag>.4s, v<neon_left1>.s[2]
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1_diag>.4s, v<neon_left1>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #160] // @slothy:writes=[scratch_word20]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #168] // @slothy:writes=[scratch_word21]
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    ushl v<neon_left2_diag>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left2_diag>.2s, v<neon_left2>.s[0]
    umull2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<neon_shift2_diag>.4s, v<neon_shift2>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift2_diag>.2s, v<neon_left2>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #176] // @slothy:writes=[scratch_word22]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    and x<fold_chunk>, x<fold_even>, #0xfffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #28
    lsr x<fold_carry>, x<fold_odd>, #28
    str x<fold_chunk>, [sp, #184] // @slothy:writes=[scratch_word23]
    ldr d<fold_lower_digits>, [sp, #112] // @slothy:reads=[scratch_word14]
    umull v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2_diag>.4s, v<neon_left2>.s[2]
    ldr d<fold_lower_digits>, [sp, #120] // @slothy:reads=[scratch_word15]
    umull v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2_diag>.4s, v<neon_left2>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, #0x8000
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    lsl x<fold_remainder>, x<fold_chunk>, #48
    lsr x<fold_word0>, x<fold_chunk>, #16
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word0>, x<fold_chunk>, #40, #24
    lsr x<fold_word1>, x<fold_chunk>, #24
    ldr d<fold_lower_digits>, [sp, #128] // @slothy:reads=[scratch_word16]
    umull v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    ushl v<neon_left3_diag>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left3_diag>.2s, v<neon_left3>.s[0]
    ldr d<fold_lower_digits>, [sp, #136] // @slothy:reads=[scratch_word17]
    umull v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word1>, x<fold_chunk>, #32, #32
    lsr x<fold_word2>, x<fold_chunk>, #32
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word2>, x<fold_chunk>, #24, #40
    lsr x<fold_word3>, x<fold_chunk>, #40
    ldr d<fold_lower_digits>, [sp, #144] // @slothy:reads=[scratch_word18]
    umull v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    ldr d<fold_lower_digits>, [sp, #152] // @slothy:reads=[scratch_word19]
    umull v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word3>, x<fold_chunk>, #16, #48
    lsr x<fold_word4>, x<fold_chunk>, #48
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word4>, x<fold_chunk>, #8, #56
    ldr d<fold_lower_digits>, [sp, #160] // @slothy:reads=[scratch_word20]
    umull v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    ldr d<fold_lower_digits>, [sp, #168] // @slothy:reads=[scratch_word21]
    umull v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<neon_shift4_diag>.4s, v<neon_shift4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift4_diag>.2s, v<neon_left4>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    mov x<fold_word5>, x<fold_chunk>
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word5>, x<fold_chunk>, #56, #8
    lsr x<fold_word6>, x<fold_chunk>, #8
    ldr d<fold_lower_digits>, [sp, #176] // @slothy:reads=[scratch_word22]
    umull v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4_diag>.4s, v<neon_left4>.s[2]
    ldr d<fold_lower_digits>, [sp, #184] // @slothy:reads=[scratch_word23]
    umull v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4_diag>.4s, v<neon_left4>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word6>, x<fold_chunk>, #48, #16
    lsr x<fold_word7>, x<fold_chunk>, #16
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #28
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #28
    lsr x<fold_carry>, x<fold_odd>, #28
    bfi x<fold_word7>, x<fold_chunk>, #40, #24
    lsr x<fold_word8>, x<fold_chunk>, #24
    ushl v<neon_left5_diag>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left5_diag>.2s, v<neon_left5>.s[0]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word8>, x<fold_even>, #32, #32
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #48
    add x<quotient_step1>, x<last_multiplier>, x<last_multiplier>, lsl #1
    add x<quotient_step2>, x<quotient_step1>, x<last_multiplier>, lsl #4
    add x<correction_lo>, x<last_multiplier>, x<quotient_step2>, lsl #2
    add x<fold_word8>, x<fold_word8>, x<correction_lo>, lsl #38
    movz x4, #60608, lsl #48
    and x4, x4, x<fold_word8>, asr #63
    lsr x3, x<fold_word8>, #63
    subs x<fold_word0>, x<fold_word0>, x3
    sbcs x<fold_word1>, x<fold_word1>, xzr
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    sbcs x<fold_word2>, x<fold_word2>, xzr
    sbcs x<fold_word3>, x<fold_word3>, xzr
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    sbcs x<fold_word4>, x<fold_word4>, xzr
    sbcs x<fold_word5>, x<fold_word5>, xzr
    stp x<fold_word4>, x<fold_word5>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    sbcs x<fold_word7>, x<fold_word7>, xzr
    stp x<fold_word6>, x<fold_word7>, [x0, #48] // @slothy:writes=[field_buffers]
    sbc x<fold_word8>, x<fold_word8>, x4
    str x<fold_word8>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #192
    ret
.size fe77t2p566m1_montsqr, .-fe77t2p566m1_montsqr
.section .note.GNU-stack,"",%progbits
