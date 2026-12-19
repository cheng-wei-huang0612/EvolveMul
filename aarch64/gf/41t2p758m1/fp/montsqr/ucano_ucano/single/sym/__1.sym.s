// @id: gf_sat64_41t2p758m1_fp_montsqr__1
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_41t2p758m1_fp_montsqr__0
// @sat64-recipe: neon-packed-narrow
// @note: Full symmetric square and sparse Montgomery reduction.
// @sat64-frame: 192
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 12 little-endian words.
// Coefficients are canonical modulo 41*2^758-1.
// R is 2^768. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe41t2p758m1_montsqr
.type fe41t2p758m1_montsqr, %function
fe41t2p758m1_montsqr:
    sub sp, sp, #192

// Form the full product with paired radix-2^29 AdvSIMD columns.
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
    ldr q<neon_left_raw5>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<group_data>.16b, v<neon_left_raw4>.16b, v<neon_left_raw5>.16b, #8
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<lower_data>.2d, v<group_data>.2d, #4
    ushr v<upper_data>.2d, v<upper_data>.2d, #6
    zip1 v<digits>.2d, v<lower_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left5>.16b, v<digits>.16b, v<neon_left_mask>.16b
    movi v<neon_left_zero>.16b, #0
    ext v<group_data>.16b, v<neon_left_raw5>.16b, v<neon_left_zero>.16b, #7
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left6>.16b, v<digits>.16b, v<neon_left_mask>.16b
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
    shl v<neon_right3>.4s, v<neon_left3>.4s, #1
    shl v<neon_right4>.4s, v<neon_left4>.4s, #1
    shl v<neon_right5>.4s, v<neon_left5>.4s, #1
    shl v<neon_right6>.4s, v<neon_left6>.4s, #1
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    mov x<diag_shift>, #0x100000000
    dup v<diag_shift>.2d, x<diag_shift>
    mov x<carry>, #0
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umull v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    mov x<partial>, x<chunk>
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left0>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #58
    str x<partial>, [sp, #0] // @slothy:writes=[scratch_word0]
    lsr x<partial>, x<chunk>, #6
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    ushl v<diagonal>.4s, v<neon_left0>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #52
    str x<partial>, [sp, #8] // @slothy:writes=[scratch_word1]
    lsr x<partial>, x<chunk>, #12
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left0>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #46
    str x<partial>, [sp, #16] // @slothy:writes=[scratch_word2]
    lsr x<partial>, x<chunk>, #18
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #40
    str x<partial>, [sp, #24] // @slothy:writes=[scratch_word3]
    lsr x<partial>, x<chunk>, #24
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left1>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #34
    str x<partial>, [sp, #32] // @slothy:writes=[scratch_word4]
    lsr x<partial>, x<chunk>, #30
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    ushl v<diagonal>.4s, v<neon_left1>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left1>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #28
    str x<partial>, [sp, #40] // @slothy:writes=[scratch_word5]
    lsr x<partial>, x<chunk>, #36
    umull2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left1>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #22
    str x<partial>, [sp, #48] // @slothy:writes=[scratch_word6]
    lsr x<partial>, x<chunk>, #42
    umull v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left2>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #16
    str x<partial>, [sp, #56] // @slothy:writes=[scratch_word7]
    lsr x<partial>, x<chunk>, #48
    umull2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left2>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #10
    str x<partial>, [sp, #64] // @slothy:writes=[scratch_word8]
    lsr x<partial>, x<chunk>, #54
    umull v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #4
    umull2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #62
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
    lsr x<partial>, x<chunk>, #2
    umull v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #56
    str x<partial>, [sp, #80] // @slothy:writes=[scratch_word10]
    lsr x<partial>, x<chunk>, #8
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right0>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left3>.4s, v<neon_right3>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left3>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #50
    str x<partial>, [sp, #88] // @slothy:writes=[scratch_word11]
    lsr x<partial>, x<chunk>, #14
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    ushl v<diagonal>.4s, v<neon_left3>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #44
    str x<partial>, [sp, #96] // @slothy:writes=[scratch_word12]
    lsr x<partial>, x<chunk>, #20
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left4>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left3>.16b, v<neon_left4>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left3>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #38
    str x<partial>, [sp, #104] // @slothy:writes=[scratch_word13]
    lsr x<partial>, x<chunk>, #26
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #32
    str x<partial>, [sp, #112] // @slothy:writes=[scratch_word14]
    lsr x<partial>, x<chunk>, #32
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right2>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left4>.4s, v<neon_right4>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left4>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #26
    str x<partial>, [sp, #120] // @slothy:writes=[scratch_word15]
    lsr x<partial>, x<chunk>, #38
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right2>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    ushl v<diagonal>.4s, v<neon_left4>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left4>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #20
    str x<partial>, [sp, #128] // @slothy:writes=[scratch_word16]
    lsr x<partial>, x<chunk>, #44
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right3>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[0]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left5>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left4>.16b, v<neon_left5>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left4>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #14
    str x<partial>, [sp, #136] // @slothy:writes=[scratch_word17]
    lsr x<partial>, x<chunk>, #50
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right3>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right4>.s[2]
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left5>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #8
    str x<partial>, [sp, #144] // @slothy:writes=[scratch_word18]
    lsr x<partial>, x<chunk>, #56
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right4>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left5>.4s, v<neon_right5>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left5>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #2
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right4>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right4>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    umlal2 v<neon_sum0>.2d, v<rotated>.4s, v<neon_right5>.s[1]
    ushl v<diagonal>.4s, v<neon_left5>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #60
    str x<partial>, [sp, #152] // @slothy:writes=[scratch_word19]
    lsr x<partial>, x<chunk>, #4
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[0]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left6>.2s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left5>.16b, v<neon_left6>.16b, #4
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left5>.s[3]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #54
    str x<partial>, [sp, #160] // @slothy:writes=[scratch_word20]
    lsr x<partial>, x<chunk>, #10
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right5>.s[2]
    ext v<rotated>.16b, v<neon_left6>.16b, v<neon_zero>.16b, #4
    umlal v<neon_sum0>.2d, v<rotated>.2s, v<neon_right5>.s[3]
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[0]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #48
    str x<partial>, [sp, #168] // @slothy:writes=[scratch_word21]
    lsr x<partial>, x<chunk>, #16
    umull2 v<neon_sum0>.2d, v<neon_left6>.4s, v<neon_right6>.s[0]
    ushl v<diagonal>.4s, v<rotated>.4s, v<diag_shift>.4s
    umlal v<neon_sum0>.2d, v<diagonal>.2s, v<neon_left6>.s[1]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    umov x<odd>, v<neon_sum0>.d[1]
    add x<odd>, x<odd>, x<even>, lsr #29
    and x<chunk>, x<even>, #0x1fffffff
    bfi x<chunk>, x<odd>, #29, #29
    lsr x<carry>, x<odd>, #29
    orr x<partial>, x<partial>, x<chunk>, lsl #42
    str x<partial>, [sp, #176] // @slothy:writes=[scratch_word22]
    lsr x<partial>, x<chunk>, #22
    ushl v<diagonal>.4s, v<neon_left6>.4s, v<diag_shift>.4s
    umull2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left6>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #36
    str x<partial>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone0_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone1_begin:
    movz x<narrow_factor>, #41
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #88] // @slothy:reads=[scratch_word11]
    umull x<correction>, w<low>, w<narrow_factor>
    lsl x<correction>, x<correction>, #54
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #88] // @slothy:writes=[scratch_word11]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<digit>, [sp, #80] // @slothy:reads=[scratch_word10]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    umull x<lo>, w<digit>, w<narrow_factor>
    lsl x<lo>, x<lo>, #54
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone1_end:

// Add the high halves of M times D.
slothy_zone2_begin:
    movz x<narrow_factor>, #41
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #96] // @slothy:writes=[scratch_word12]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #104] // @slothy:writes=[scratch_word13]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #112] // @slothy:writes=[scratch_word14]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #120] // @slothy:writes=[scratch_word15]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #128] // @slothy:writes=[scratch_word16]
    ldr x<digit>, [sp, #40] // @slothy:reads=[scratch_word5]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #136] // @slothy:writes=[scratch_word17]
    ldr x<digit>, [sp, #48] // @slothy:reads=[scratch_word6]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #144] // @slothy:writes=[scratch_word18]
    ldr x<digit>, [sp, #56] // @slothy:reads=[scratch_word7]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #152] // @slothy:writes=[scratch_word19]
    ldr x<digit>, [sp, #64] // @slothy:reads=[scratch_word8]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #160] // @slothy:writes=[scratch_word20]
    ldr x<digit>, [sp, #72] // @slothy:reads=[scratch_word9]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #168] // @slothy:writes=[scratch_word21]
    ldr x<digit>, [sp, #80] // @slothy:reads=[scratch_word10]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #176] // @slothy:writes=[scratch_word22]
    ldr x<digit>, [sp, #88] // @slothy:reads=[scratch_word11]
    lsr x<word_upper>, x<digit>, #32
    umull x<narrow_lo>, w<digit>, w<narrow_factor>
    umull x<narrow_hi>, w<word_upper>, w<narrow_factor>
    lsr x<narrow_lo>, x<narrow_lo>, #10
    add x<hi>, x<narrow_lo>, x<narrow_hi>, lsl #22
    ldr x<word>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #184] // @slothy:writes=[scratch_word23]
slothy_zone2_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone3_begin:
    ldr x<all_ones>, [sp, #96] // @slothy:reads=[scratch_word12]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #2624, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #184] // @slothy:reads=[scratch_word23]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #96] // @slothy:reads=[scratch_word12]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #104] // @slothy:reads=[scratch_word13]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #112] // @slothy:reads=[scratch_word14]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #120] // @slothy:reads=[scratch_word15]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #128] // @slothy:reads=[scratch_word16]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #32] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #136] // @slothy:reads=[scratch_word17]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #40] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #144] // @slothy:reads=[scratch_word18]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #48] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #152] // @slothy:reads=[scratch_word19]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #56] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #160] // @slothy:reads=[scratch_word20]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #64] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #168] // @slothy:reads=[scratch_word21]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #72] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #176] // @slothy:reads=[scratch_word22]
    adc x<word>, x<word>, xzr
    str x<word>, [x0, #80] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #88] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    add sp, sp, #192
    ret
.size fe41t2p758m1_montsqr, .-fe41t2p758m1_montsqr
.section .note.GNU-stack,"",%progbits
