// @id: gf_sat64_317t2p628m1_fp_montsqr__4
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_317t2p628m1_fp_montsqr__3
// @sat64-recipe: neon-resident-odd-fold-block2
// @note: Keep the folded product and the quotient in registers.
// @sat64-frame: 208
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 10 little-endian words.
// Coefficients are canonical modulo 317*2^628-1.
// R is 2^640. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe317t2p628m1_montsqr
.type fe317t2p628m1_montsqr, %function
fe317t2p628m1_montsqr:
    sub sp, sp, #208
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    movi v<neon_left_mask>.16b, #255
    ushr v<neon_left_mask>.4s, v<neon_left_mask>.4s, #3
    ldr q<neon_left_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<neon_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw2>.16b, v<neon_left_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr q<neon_left_raw4>, [x1, #64] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw3>.16b, v<neon_left_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left4>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_left_zero>.16b, #0
    ext v<group_data>.16b, v<neon_left_raw4>.16b, v<neon_left_zero>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left5>.16b, v<digits>.16b, v<neon_left_mask>.16b
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    shl v<neon_right5>.4s, v<neon_left5>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ext v<neon_shift5>.16b, v<neon_left5>.16b, v<neon_zero>.16b, #4
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    movz x<fold_scalar_factor>, #2536, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    ushl v<neon_left0_diag>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<blocked_coeff0>.2d, v<neon_left0_diag>.2s, v<neon_left0>.s[0]
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ushl v<neon_shift0_diag>.4s, v<neon_shift0>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift0_diag>.2s, v<neon_left0>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #112] // @slothy:writes=[scratch_word14]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #120] // @slothy:writes=[scratch_word15]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #128] // @slothy:writes=[scratch_word16]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #136] // @slothy:writes=[scratch_word17]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #144] // @slothy:writes=[scratch_word18]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #152] // @slothy:writes=[scratch_word19]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #160] // @slothy:writes=[scratch_word20]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #168] // @slothy:writes=[scratch_word21]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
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
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #176] // @slothy:writes=[scratch_word22]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #184] // @slothy:writes=[scratch_word23]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umull v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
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
    umull v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right0>.s[1]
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
    ldr d<fold_lower_digits>, [sp, #112] // @slothy:reads=[scratch_word14]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #192] // @slothy:writes=[scratch_word24]
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_word0>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr d<fold_lower_digits>, [sp, #120] // @slothy:reads=[scratch_word15]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #29, #35
    lsr x<fold_word1>, x<fold_chunk>, #35
    umull v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right0>.s[3]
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
    umull v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<neon_shift3_diag>.4s, v<neon_shift3>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift3_diag>.2s, v<neon_left3>.s[1]
    ldr d<fold_lower_digits>, [sp, #128] // @slothy:reads=[scratch_word16]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #23, #41
    lsr x<fold_word2>, x<fold_chunk>, #41
    ldr d<fold_lower_digits>, [sp, #136] // @slothy:reads=[scratch_word17]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #17, #47
    lsr x<fold_word3>, x<fold_chunk>, #47
    umull v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3_diag>.4s, v<neon_left3>.s[2]
    umull v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3_diag>.4s, v<neon_left3>.s[3]
    ldr d<fold_lower_digits>, [sp, #144] // @slothy:reads=[scratch_word18]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #11, #53
    lsr x<fold_word4>, x<fold_chunk>, #53
    ldr d<fold_lower_digits>, [sp, #152] // @slothy:reads=[scratch_word19]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #5, #58
    umull v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    ushl v<neon_left4_diag>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left4_diag>.2s, v<neon_left4>.s[0]
    umull v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<neon_shift4_diag>.4s, v<neon_shift4>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff1>.2d, v<neon_shift4_diag>.2s, v<neon_left4>.s[1]
    ldr d<fold_lower_digits>, [sp, #160] // @slothy:reads=[scratch_word20]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #63, #1
    lsr x<fold_word5>, x<fold_chunk>, #1
    ldr d<fold_lower_digits>, [sp, #168] // @slothy:reads=[scratch_word21]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #57, #7
    lsr x<fold_word6>, x<fold_chunk>, #7
    umull v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4_diag>.4s, v<neon_left4>.s[2]
    umull v<blocked_coeff1>.2d, v<neon_shift5>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift4_diag>.4s, v<neon_left4>.s[3]
    ldr d<fold_lower_digits>, [sp, #176] // @slothy:reads=[scratch_word22]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word6>, x<fold_chunk>, #51, #13
    lsr x<fold_word7>, x<fold_chunk>, #13
    ldr d<fold_lower_digits>, [sp, #184] // @slothy:reads=[scratch_word23]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #45, #19
    lsr x<fold_word8>, x<fold_chunk>, #19
    umull v<blocked_coeff0>.2d, v<neon_shift5>.2s, v<neon_right4>.s[3]
    ushl v<neon_left5_diag>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<blocked_coeff0>.2d, v<neon_left5_diag>.2s, v<neon_left5>.s[0]
    ushl v<neon_shift5_diag>.4s, v<neon_shift5>.4s, v<diag_shift>.4s
    umull v<blocked_coeff1>.2d, v<neon_shift5_diag>.2s, v<neon_left5>.s[1]
    ldr d<fold_lower_digits>, [sp, #192] // @slothy:reads=[scratch_word24]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word8>, x<fold_chunk>, #39, #25
    lsr x<fold_word9>, x<fold_chunk>, #25
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word9>, x<fold_even>, #33, #31
    lsr x<fold_word10>, x<fold_even>, #31
    and x<last_multiplier>, x<fold_word0>, #0x7fffffff
    movz x<quotient_factor>, #317
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #31
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #31
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #31
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #31
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #31
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #31
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #31
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #31
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #31
    extr x<quotient9>, x<fold_word10>, x<fold_word9>, #31
    add x<quotient9>, x<quotient9>, x<correction_lo>, lsl #21
    and x3, x<quotient0>, x<quotient1>
    and x3, x3, x<quotient2>
    and x3, x3, x<quotient3>
    and x3, x3, x<quotient4>
    and x3, x3, x<quotient5>
    and x3, x3, x<quotient6>
    and x3, x3, x<quotient7>
    and x3, x3, x<quotient8>
    adds x3, x3, #1
    adc x4, x<quotient9>, xzr
    movz x3, #5072, lsl #48
    subs x4, x4, x3
    csel x<quotient9>, x4, x<quotient9>, cs
    adcs x<quotient0>, x<quotient0>, xzr
    str x<quotient0>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<quotient1>, x<quotient1>, xzr
    str x<quotient1>, [x0, #8] // @slothy:writes=[field_buffers]
    adcs x<quotient2>, x<quotient2>, xzr
    str x<quotient2>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<quotient3>, x<quotient3>, xzr
    str x<quotient3>, [x0, #24] // @slothy:writes=[field_buffers]
    adcs x<quotient4>, x<quotient4>, xzr
    str x<quotient4>, [x0, #32] // @slothy:writes=[field_buffers]
    adcs x<quotient5>, x<quotient5>, xzr
    str x<quotient5>, [x0, #40] // @slothy:writes=[field_buffers]
    adcs x<quotient6>, x<quotient6>, xzr
    str x<quotient6>, [x0, #48] // @slothy:writes=[field_buffers]
    adcs x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #56] // @slothy:writes=[field_buffers]
    adc x<quotient8>, x<quotient8>, xzr
    str x<quotient8>, [x0, #64] // @slothy:writes=[field_buffers]
    str x<quotient9>, [x0, #72] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #208
    ret
.size fe317t2p628m1_montsqr, .-fe317t2p628m1_montsqr
.section .note.GNU-stack,"",%progbits
