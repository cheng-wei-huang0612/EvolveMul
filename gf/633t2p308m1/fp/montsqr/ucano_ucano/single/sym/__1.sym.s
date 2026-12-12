// @id: gf_sat64_633t2p308m1_fp_montsqr__1
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_633t2p308m1_fp_montsqr__0
// @sat64-recipe: neon-packed
// @note: Full symmetric square and sparse Montgomery reduction.
// @sat64-frame: 80
// @region-live-gprs: x3, x4

// ABI: x0 = out, x1 = a. Each buffer holds 5 little-endian words.
// Coefficients are canonical modulo 633*2^308-1.
// R is 2^320. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe633t2p308m1_montsqr
.type fe633t2p308m1_montsqr, %function
fe633t2p308m1_montsqr:
    sub sp, sp, #80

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
    ldr x<block_lo>, [x1, #32] // @slothy:reads=[field_buffers]
    mov x<block_hi>, #0
    fmov d<neon_left_raw2>, x<block_lo>
    ins v<neon_left_raw2>.d[1], x<block_hi>
    ext v<group_data>.16b, v<neon_left_raw1>.16b, v<neon_left_raw2>.16b, #13
    ext v<upper_data>.16b, v<group_data>.16b, v<group_data>.16b, #7
    ushr v<upper_data>.2d, v<upper_data>.2d, #2
    zip1 v<digits>.2d, v<group_data>.2d, v<upper_data>.2d
    ushr v<odd_digits>.2d, v<digits>.2d, #29
    trn1 v<digits>.4s, v<digits>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<neon_left_mask>.16b
    shl v<neon_right0>.4s, v<neon_left0>.4s, #1
    shl v<neon_right1>.4s, v<neon_left1>.4s, #1
    shl v<neon_right2>.4s, v<neon_left2>.4s, #1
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
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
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
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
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
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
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
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    ext v<rotated>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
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
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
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
    ushl v<diagonal>.4s, v<neon_left2>.4s, v<diag_shift>.4s
    umull2 v<neon_sum0>.2d, v<diagonal>.4s, v<neon_left2>.s[2]
    umov x<even>, v<neon_sum0>.d[0]
    add x<even>, x<even>, x<carry>
    orr x<partial>, x<partial>, x<even>, lsl #4
    str x<partial>, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone0_end:

// Add the top-digit bias and low halves of M times D.
slothy_zone1_begin:
    movz x<factor>, #10128, lsl #48
    ldr x<low>, [sp, #0] // @slothy:reads=[scratch_word0]
    ldr x<top>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<correction>, x<low>, x<factor>
    adds x<top>, x<top>, x<correction>
    str x<top>, [sp, #32] // @slothy:writes=[scratch_word4]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    mul x<lo>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<lo>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, xzr
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone1_end:

// Add the high halves of M times D.
slothy_zone2_begin:
    movz x<factor>, #10128, lsl #48
    ldr x<digit>, [sp, #0] // @slothy:reads=[scratch_word0]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adds x<word>, x<word>, x<hi>
    str x<word>, [sp, #40] // @slothy:writes=[scratch_word5]
    ldr x<digit>, [sp, #8] // @slothy:reads=[scratch_word1]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #48] // @slothy:writes=[scratch_word6]
    ldr x<digit>, [sp, #16] // @slothy:reads=[scratch_word2]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #56] // @slothy:writes=[scratch_word7]
    ldr x<digit>, [sp, #24] // @slothy:reads=[scratch_word3]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adcs x<word>, x<word>, x<hi>
    str x<word>, [sp, #64] // @slothy:writes=[scratch_word8]
    ldr x<digit>, [sp, #32] // @slothy:reads=[scratch_word4]
    umulh x<hi>, x<digit>, x<factor>
    ldr x<word>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<word>, x<word>, x<hi>
    str x<word>, [sp, #72] // @slothy:writes=[scratch_word9]
slothy_zone2_end:

// Subtract p exactly when the REDC result is at least p.
slothy_zone3_begin:
    ldr x<all_ones>, [sp, #40] // @slothy:reads=[scratch_word5]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    and x<all_ones>, x<all_ones>, x<word>
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    and x<all_ones>, x<all_ones>, x<word>
    movz x<d_const>, #10128, lsl #48
    adds x<discard>, x<all_ones>, #1
    ldr x<top>, [sp, #72] // @slothy:reads=[scratch_word9]
    adc x<biased>, x<top>, xzr
    subs x<corrected>, x<biased>, x<d_const>
    csel x<result_top>, x<corrected>, x<top>, cs
    ldr x<word>, [sp, #40] // @slothy:reads=[scratch_word5]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #0] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #48] // @slothy:reads=[scratch_word6]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #8] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #56] // @slothy:reads=[scratch_word7]
    adcs x<word>, x<word>, xzr
    str x<word>, [x0, #16] // @slothy:writes=[field_buffers]
    ldr x<word>, [sp, #64] // @slothy:reads=[scratch_word8]
    adc x<word>, x<word>, xzr
    str x<word>, [x0, #24] // @slothy:writes=[field_buffers]
    str x<result_top>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone3_end:

    add sp, sp, #80
    ret
.size fe633t2p308m1_montsqr, .-fe633t2p308m1_montsqr
.section .note.GNU-stack,"",%progbits
