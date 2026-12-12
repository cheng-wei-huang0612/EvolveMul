// @id: gf_sat64_593t2p474m1_fp_montmul__7
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_593t2p474m1_fp_montmul__6
// @sat64-recipe: neon-packed-stream-folded-prime-product-digits29-right-tail2-speculate4-factor-shifts-compact-tail3-block3
// @note: Keep the folded product and the quotient in registers.
// @sat64-frame: 176
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d15: yes
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 8 little-endian words.
// Coefficients are canonical modulo 593*2^474-1.
// R is 2^512. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe593t2p474m1_montmul
.type fe593t2p474m1_montmul, %function
fe593t2p474m1_montmul:
    sub sp, sp, #176
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]

// Fold, cancel the small power of two, and canonicalize the resident quotient.
slothy_zone0_begin:
    mvni v<neon_left_mask>.4s, #224, lsl #24
    ldr q<neon_left_raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<neon_left_raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<neon_left_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ext v<group_data>.16b, v<neon_left_raw0>.16b, v<neon_left_raw1>.16b, #14
    ldr q<neon_left_raw2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #5
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ext v<group_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #13
    ldr q<neon_left_raw3>, [x1, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_left_raw2>.16b, v<neon_left_raw3>.16b, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ext v<group_data>.16b, v<neon_left_raw2>.16b, v<neon_left_raw3>.16b, #11
    movi v<neon_left_zero>.16b, #0
    ext v<upper_data>.16b, v<neon_left_raw3>.16b, v<neon_left_zero>.16b, #2
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left3>.16b, v<digits>.16b, v<neon_left_mask>.16b
    ldr d<neon_left4>, [x1, #56] // @slothy:reads=[field_buffers]
    ushr v<neon_left4>.2d, v<neon_left4>.2d, #16
    mvni v<neon_right_mask>.4s, #224, lsl #24
    ldr q<neon_right_raw0>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<neon_right_raw1>, [x2, #16] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<neon_right_raw0>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ext v<group_data>.16b, v<neon_right_raw0>.16b, v<neon_right_raw1>.16b, #14
    ldr q<neon_right_raw2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_right_raw1>.16b, v<neon_right_raw2>.16b, #5
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ext v<group_data>.16b, v<neon_right_raw1>.16b, v<neon_right_raw2>.16b, #13
    ldr q<neon_right_raw3>, [x2, #48] // @slothy:reads=[field_buffers]
    ext v<upper_data>.16b, v<neon_right_raw2>.16b, v<neon_right_raw3>.16b, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ext v<group_data>.16b, v<neon_right_raw2>.16b, v<neon_right_raw3>.16b, #11
    movi v<neon_right_zero>.16b, #0
    ext v<upper_data>.16b, v<neon_right_raw3>.16b, v<neon_right_zero>.16b, #2
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<neon_right_mask>.16b
    ldr d<neon_right4>, [x2, #56] // @slothy:reads=[field_buffers]
    ushr v<neon_right4>.2d, v<neon_right4>.2d, #16
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ext v<neon_shift3>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    movz x<fold_scalar_factor>, #17408
    movk x<fold_scalar_factor>, #9, lsl #16
    dup v<fold_factor>.2s, w<fold_scalar_factor>
    umull v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umull2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umull v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #112] // @slothy:writes=[scratch_word14]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #120] // @slothy:writes=[scratch_word15]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #128] // @slothy:writes=[scratch_word16]
    umull2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umull v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umull2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #136] // @slothy:writes=[scratch_word17]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #144] // @slothy:writes=[scratch_word18]
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #152] // @slothy:writes=[scratch_word19]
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
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left0>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left0>.2s, v<neon_right4>.s[0]
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #160] // @slothy:writes=[scratch_word20]
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    and x<fold_chunk>, x<fold_even>, #0x1fffffff
    bfi x<fold_chunk>, x<fold_odd>, #32, #29
    lsr x<fold_carry>, x<fold_odd>, #29
    str x<fold_chunk>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr d<fold_lower_digits>, [sp, #112] // @slothy:reads=[scratch_word14]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_odd>, x<fold_odd>, #0x40000
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    lsl x<fold_remainder>, x<fold_chunk>, #16
    lsr x<fold_word0>, x<fold_chunk>, #48
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff0>.2d, v<neon_left1>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left0>.4s, v<neon_right4>.s[0]
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff1>.2d, v<neon_left1>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff1>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff1>.2d, v<neon_left1>.2s, v<neon_right4>.s[0]
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff2>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff2>.2d, v<neon_left2>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff2>.2d, v<neon_left1>.4s, v<neon_right4>.s[0]
    ldr d<fold_lower_digits>, [sp, #120] // @slothy:reads=[scratch_word15]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word0>, x<fold_chunk>, #10, #54
    lsr x<fold_word1>, x<fold_chunk>, #54
    ldr d<fold_lower_digits>, [sp, #128] // @slothy:reads=[scratch_word16]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #4, #58
    ldr d<fold_lower_digits>, [sp, #136] // @slothy:reads=[scratch_word17]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word1>, x<fold_chunk>, #62, #2
    lsr x<fold_word2>, x<fold_chunk>, #2
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff0>.2d, v<neon_left2>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff0>.2d, v<neon_left2>.2s, v<neon_right4>.s[0]
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    umlal v<blocked_coeff1>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<blocked_coeff1>.2d, v<neon_left3>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff1>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff1>.2d, v<neon_left2>.4s, v<neon_right4>.s[0]
    umull v<blocked_coeff2>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    umlal2 v<blocked_coeff2>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<blocked_coeff2>.2d, v<neon_left3>.4s, v<neon_right3>.s[2]
    umlal v<blocked_coeff2>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<blocked_coeff2>.2d, v<neon_left3>.2s, v<neon_right4>.s[0]
    ldr d<fold_lower_digits>, [sp, #144] // @slothy:reads=[scratch_word18]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word2>, x<fold_chunk>, #56, #8
    lsr x<fold_word3>, x<fold_chunk>, #8
    ldr d<fold_lower_digits>, [sp, #152] // @slothy:reads=[scratch_word19]
    umlal v<blocked_coeff1>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff1>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word3>, x<fold_chunk>, #50, #14
    lsr x<fold_word4>, x<fold_chunk>, #14
    ldr d<fold_lower_digits>, [sp, #160] // @slothy:reads=[scratch_word20]
    umlal v<blocked_coeff2>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff2>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff2>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word4>, x<fold_chunk>, #44, #20
    lsr x<fold_word5>, x<fold_chunk>, #20
    umull v<blocked_coeff0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    umlal2 v<blocked_coeff0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<blocked_coeff0>.2d, v<neon_left3>.4s, v<neon_right4>.s[0]
    umull v<blocked_coeff1>.2d, v<neon_left4>.2s, v<neon_right4>.s[0]
    ldr d<fold_lower_digits>, [sp, #168] // @slothy:reads=[scratch_word21]
    umlal v<blocked_coeff0>.2d, v<fold_lower_digits>.2s, v<fold_factor>.2s
    umov x<fold_even>, v<blocked_coeff0>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    umov x<fold_odd>, v<blocked_coeff0>.d[1]
    add x<fold_chunk>, x<fold_even>, x<fold_odd>, lsl #29
    add x<fold_odd>, x<fold_odd>, x<fold_even>, lsr #29
    lsr x<fold_carry>, x<fold_odd>, #29
    bfi x<fold_word5>, x<fold_chunk>, #38, #26
    lsr x<fold_word6>, x<fold_chunk>, #26
    umov x<fold_even>, v<blocked_coeff1>.d[0]
    add x<fold_even>, x<fold_even>, x<fold_carry>
    bfi x<fold_word6>, x<fold_even>, #32, #32
    lsr x<fold_word7>, x<fold_even>, #32
    subs x<speculative_word0>, x<fold_word0>, #1
    sbcs x<speculative_word1>, x<fold_word1>, xzr
    sbcs x<speculative_word2>, x<fold_word2>, xzr
    sbcs x<speculative_word3>, x<fold_word3>, xzr
    cset x<speculative_borrow>, cc
    eor x<last_multiplier>, x<fold_remainder>, #0x8000000000000000
    asr x<last_multiplier>, x<last_multiplier>, #16
    add x<quotient_step1>, x<last_multiplier>, x<last_multiplier>, lsl #3
    add x<quotient_step2>, x<last_multiplier>, x<quotient_step1>, lsl #2
    add x<correction_lo>, x<last_multiplier>, x<quotient_step2>, lsl #4
    asr x<correction_hi>, x<correction_lo>, #22
    adds x<fold_word6>, x<fold_word6>, x<correction_lo>, lsl #42
    adc x<fold_word7>, x<fold_word7>, x<correction_hi>
    movz x4, #48128, lsl #16
    movk x4, #65526, lsl #32
    movk x4, #65535, lsl #48
    and x4, x4, x<fold_word7>, asr #63
    lsr x3, x<fold_word7>, #63
    and x<upper_borrow>, x<speculative_borrow>, x3
    cmp x3, #0
    csel x<fold_word0>, x<speculative_word0>, x<fold_word0>, ne
    csel x<fold_word1>, x<speculative_word1>, x<fold_word1>, ne
    csel x<fold_word2>, x<speculative_word2>, x<fold_word2>, ne
    csel x<fold_word3>, x<speculative_word3>, x<fold_word3>, ne
    stp x<fold_word0>, x<fold_word1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<fold_word2>, x<fold_word3>, [x0, #16] // @slothy:writes=[field_buffers]
    subs x<fold_word4>, x<fold_word4>, x<upper_borrow>
    sbcs x<fold_word5>, x<fold_word5>, xzr
    stp x<fold_word4>, x<fold_word5>, [x0, #32] // @slothy:writes=[field_buffers]
    sbcs x<fold_word6>, x<fold_word6>, xzr
    sbc x<fold_word7>, x<fold_word7>, x4
    stp x<fold_word6>, x<fold_word7>, [x0, #48] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #176
    ret
.size fe593t2p474m1_montmul, .-fe593t2p474m1_montmul
.section .note.GNU-stack,"",%progbits
