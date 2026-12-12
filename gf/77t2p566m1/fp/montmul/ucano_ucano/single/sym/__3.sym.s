// @id: gf_sat64_77t2p566m1_fp_montmul__3
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_77t2p566m1_fp_montmul__2
// @sat64-recipe: neon-resident-odd-fold-block2
// @note: Keep the folded product and the quotient in registers.
// @sat64-frame: 192
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 9 little-endian words.
// Coefficients are canonical modulo 77*2^566-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe77t2p566m1_montmul
.type fe77t2p566m1_montmul, %function
fe77t2p566m1_montmul:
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
    ldr x<block_lo>, [x1, #64] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<neon_left_raw4>, x<block_lo>
    ins v<neon_left_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<neon_left_raw3>.16b, v<neon_left_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left4>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_right_mask>.16b, #255
    ushr v<neon_right_mask>.4s, v<neon_right_mask>.4s, #3
    ldr q<neon_right_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw0>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<neon_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #14
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw1>.16b, v<neon_right_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr q<neon_right_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_right_raw2>.16b, v<neon_right_raw3>.16b, #11
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr x<block_lo>, [x2, #64] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<neon_right_raw4>, x<block_lo>
    ins v<neon_right_raw4>.d[1], x<block_hi>
    ext v<group_data>.16b, v<neon_right_raw3>.16b, v<neon_right_raw4>.16b, #10
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right4>.16b, v<digits>.16b, v<neon_right_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ext v<neon_shift4>.16b, v<neon_left4>.16b, v<neon_zero>.16b, #4
    movz x<fold_scalar_factor>, #32768
    movk x<fold_scalar_factor>, #38, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    mov x<fold_carry>, #0
    mov x<fold_delayed>, #0
    umull v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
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
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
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
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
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
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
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
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right4>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right4>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right4>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #176] // @slothy:writes=[scratch_word22]
    and x<fold_delayed>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    ldr d<fold_lower_digits>, [sp, #112] // @slothy:reads=[scratch_word14]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_delayed>, x<fold_even>, #32, #29
    str x<fold_delayed>, [sp, #184] // @slothy:writes=[scratch_word23]
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_word0>, x<fold_odd>, #0x1fffffff
    lsr x<fold_carry>, x<fold_odd>, #29
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right4>.s[3]
    ldr d<fold_lower_digits>, [sp, #120] // @slothy:reads=[scratch_word15]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #29, #35
    lsr x<fold_word1>, x<fold_chunk>, #35
    ldr d<fold_lower_digits>, [sp, #128] // @slothy:reads=[scratch_word16]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #23, #41
    lsr x<fold_word2>, x<fold_chunk>, #41
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right4>.s[3]
    ldr d<fold_lower_digits>, [sp, #136] // @slothy:reads=[scratch_word17]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #17, #47
    lsr x<fold_word3>, x<fold_chunk>, #47
    ldr d<fold_lower_digits>, [sp, #144] // @slothy:reads=[scratch_word18]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #11, #53
    lsr x<fold_word4>, x<fold_chunk>, #53
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right4>.s[3]
    ldr d<fold_lower_digits>, [sp, #152] // @slothy:reads=[scratch_word19]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #5, #58
    ldr d<fold_lower_digits>, [sp, #160] // @slothy:reads=[scratch_word20]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #63, #1
    lsr x<fold_word5>, x<fold_chunk>, #1
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift4>.2s, v<neon_right4>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right4>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right4>.s[3]
    ldr d<fold_lower_digits>, [sp, #168] // @slothy:reads=[scratch_word21]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #57, #7
    lsr x<fold_word6>, x<fold_chunk>, #7
    ldr d<fold_lower_digits>, [sp, #176] // @slothy:reads=[scratch_word22]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word6>, x<fold_chunk>, #51, #13
    lsr x<fold_word7>, x<fold_chunk>, #13
    umull2 v<blocked_coeff0>.2d, v<neon_shift4>.4s, v<neon_right4>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left4>.4s, v<neon_right4>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift4>.2s, v<neon_right4>.s[3]
    umull2 v<blocked_coeff1>.2d, v<neon_shift4>.4s, v<neon_right4>.s[3]
    ldr d<fold_lower_digits>, [sp, #184] // @slothy:reads=[scratch_word23]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word7>, x<fold_chunk>, #45, #19
    lsr x<fold_word8>, x<fold_chunk>, #19
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word8>, x<fold_even>, #39, #25
    lsr x<fold_word9>, x<fold_even>, #25
    and x<last_multiplier>, x<fold_word0>, #0x1ffffff
    movz x<quotient_factor>, #77
    mul x<correction_lo>, x<last_multiplier>, x<quotient_factor>
    extr x<quotient0>, x<fold_word1>, x<fold_word0>, #25
    extr x<quotient1>, x<fold_word2>, x<fold_word1>, #25
    extr x<quotient2>, x<fold_word3>, x<fold_word2>, #25
    extr x<quotient3>, x<fold_word4>, x<fold_word3>, #25
    extr x<quotient4>, x<fold_word5>, x<fold_word4>, #25
    extr x<quotient5>, x<fold_word6>, x<fold_word5>, #25
    extr x<quotient6>, x<fold_word7>, x<fold_word6>, #25
    extr x<quotient7>, x<fold_word8>, x<fold_word7>, #25
    extr x<quotient8>, x<fold_word9>, x<fold_word8>, #25
    add x<quotient8>, x<quotient8>, x<correction_lo>, lsl #29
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
    adc x<quotient7>, x<quotient7>, xzr
    str x<quotient7>, [x0, #56] // @slothy:writes=[field_buffers]
    str x<quotient8>, [x0, #64] // @slothy:writes=[field_buffers]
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
.size fe77t2p566m1_montmul, .-fe77t2p566m1_montmul
.section .note.GNU-stack,"",%progbits
