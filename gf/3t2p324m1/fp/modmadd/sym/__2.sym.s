// @id: gf_fp_3t2p324m1modmadd__2
// @tags: scalar, radix64, canonical, neon-radix29, neon, radix29, fmov-pack
// @parent: gf_fp_3t2p324m1modmadd__1
// @note: Form pairs of exact convolution coefficients with NEON widening products in radix 2^29.

// Six canonical little-endian 64-bit limbs. Full uint64_t B in the word kernel.
// The memory tag orders input loads before stores, including for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_madd
.type fe3t2p324m1_madd, %function
fe3t2p324m1_madd:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
slothy_zone0_begin:
    ldp x<left_word0>, x<left_word1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<left_word2>, x<left_word3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<left_word4>, x<left_word5>, [x1, #32] // @slothy:reads=[field_buffers]
    ubfx x<left_digit0>, x<left_word0>, #0, #29
    ubfx x<left_digit1>, x<left_word0>, #29, #29
    extr x<left_digit2>, x<left_word1>, x<left_word0>, #58
    and x<left_digit2>, x<left_digit2>, #0x1fffffff
    ubfx x<left_digit3>, x<left_word1>, #23, #29
    extr x<left_digit4>, x<left_word2>, x<left_word1>, #52
    and x<left_digit4>, x<left_digit4>, #0x1fffffff
    ubfx x<left_digit5>, x<left_word2>, #17, #29
    extr x<left_digit6>, x<left_word3>, x<left_word2>, #46
    and x<left_digit6>, x<left_digit6>, #0x1fffffff
    ubfx x<left_digit7>, x<left_word3>, #11, #29
    extr x<left_digit8>, x<left_word4>, x<left_word3>, #40
    and x<left_digit8>, x<left_digit8>, #0x1fffffff
    ubfx x<left_digit9>, x<left_word4>, #5, #29
    ubfx x<left_digit10>, x<left_word4>, #34, #29
    extr x<left_digit11>, x<left_word5>, x<left_word4>, #63
    and x<left_digit11>, x<left_digit11>, #0x1fffffff

    // Each input is packed in three vectors of four 29-bit digits.
    orr x<pack_pair>, x<left_digit0>, x<left_digit1>, lsl #32
    fmov d<neon_left0>, x<pack_pair>
    orr x<pack_pair>, x<left_digit2>, x<left_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<left_digit4>, x<left_digit5>, lsl #32
    fmov d<neon_left1>, x<pack_pair>
    orr x<pack_pair>, x<left_digit6>, x<left_digit7>, lsl #32
    ins v<neon_left1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<left_digit8>, x<left_digit9>, lsl #32
    fmov d<neon_left2>, x<pack_pair>
    orr x<pack_pair>, x<left_digit10>, x<left_digit11>, lsl #32
    ins v<neon_left2>.d[1], x<pack_pair>
    ldp x<right_word0>, x<right_word1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<right_word2>, x<right_word3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<right_word4>, x<right_word5>, [x2, #32] // @slothy:reads=[field_buffers]
    ubfx x<right_digit0>, x<right_word0>, #0, #29
    ubfx x<right_digit1>, x<right_word0>, #29, #29
    extr x<right_digit2>, x<right_word1>, x<right_word0>, #58
    and x<right_digit2>, x<right_digit2>, #0x1fffffff
    ubfx x<right_digit3>, x<right_word1>, #23, #29
    extr x<right_digit4>, x<right_word2>, x<right_word1>, #52
    and x<right_digit4>, x<right_digit4>, #0x1fffffff
    ubfx x<right_digit5>, x<right_word2>, #17, #29
    extr x<right_digit6>, x<right_word3>, x<right_word2>, #46
    and x<right_digit6>, x<right_digit6>, #0x1fffffff
    ubfx x<right_digit7>, x<right_word3>, #11, #29
    extr x<right_digit8>, x<right_word4>, x<right_word3>, #40
    and x<right_digit8>, x<right_digit8>, #0x1fffffff
    ubfx x<right_digit9>, x<right_word4>, #5, #29
    ubfx x<right_digit10>, x<right_word4>, #34, #29
    extr x<right_digit11>, x<right_word5>, x<right_word4>, #63
    and x<right_digit11>, x<right_digit11>, #0x1fffffff
    orr x<pack_pair>, x<right_digit0>, x<right_digit1>, lsl #32
    fmov d<neon_right0>, x<pack_pair>
    orr x<pack_pair>, x<right_digit2>, x<right_digit3>, lsl #32
    ins v<neon_right0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<right_digit4>, x<right_digit5>, lsl #32
    fmov d<neon_right1>, x<pack_pair>
    orr x<pack_pair>, x<right_digit6>, x<right_digit7>, lsl #32
    ins v<neon_right1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<right_digit8>, x<right_digit9>, lsl #32
    fmov d<neon_right2>, x<pack_pair>
    orr x<pack_pair>, x<right_digit10>, x<right_digit11>, lsl #32
    ins v<neon_right2>.d[1], x<pack_pair>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    mov x<neon_carry>, #0

    // Exact coefficients of radix-2^29 at columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    mov x<product0>, x<neon_chunk>

    // Exact coefficients of radix-2^29 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #58
    lsr x<product1>, x<neon_chunk>, #6

    // Exact coefficients of radix-2^29 at columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umull2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #52
    lsr x<product2>, x<neon_chunk>, #12

    // Exact coefficients of radix-2^29 at columns 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umull v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #46
    lsr x<product3>, x<neon_chunk>, #18

    // Exact coefficients of radix-2^29 at columns 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umull2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #40
    lsr x<product4>, x<neon_chunk>, #24

    // Exact coefficients of radix-2^29 at columns 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #34
    lsr x<product5>, x<neon_chunk>, #30

    // Exact coefficients of radix-2^29 at columns 12 and 13.
    umull2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umull2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #28
    lsr x<product6>, x<neon_chunk>, #36

    // Exact coefficients of radix-2^29 at columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umull2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #22
    lsr x<product7>, x<neon_chunk>, #42

    // Exact coefficients of radix-2^29 at columns 16 and 17.
    umull2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umull2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum1>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #16
    lsr x<product8>, x<neon_chunk>, #48

    // Exact coefficients of radix-2^29 at columns 18 and 19.
    umull2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umull2 v<neon_sum1>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum1>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #10
    lsr x<product9>, x<neon_chunk>, #54

    // Exact coefficients of radix-2^29 at columns 20 and 21.
    umull2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #29
    and x<neon_chunk>, x<neon_even>, #0x1fffffff
    bfi x<neon_chunk>, x<neon_odd>, #29, #29
    lsr x<neon_carry>, x<neon_odd>, #29
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #4

    // Exact coefficients of radix-2^29 at columns 22 and 23.
    umull2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #62
    lsr x<product10>, x<neon_even>, #2

    // Add C to the exact wide product. AB+C is still below p^2.
    ldp x<addend0>, x<addend1>, [x3, #0] // @slothy:reads=[field_buffers]
    ldp x<addend2>, x<addend3>, [x3, #16] // @slothy:reads=[field_buffers]
    ldp x<addend4>, x<addend5>, [x3, #32] // @slothy:reads=[field_buffers]
    adds x<product0>, x<product0>, x<addend0>
    adcs x<product1>, x<product1>, x<addend1>
    adcs x<product2>, x<product2>, x<addend2>
    adcs x<product3>, x<product3>, x<addend3>
    adcs x<product4>, x<product4>, x<addend4>
    adcs x<product5>, x<product5>, x<addend5>
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr

    // Split T = L + 2^324*H. The low four bits of word five belong to L.
    extr x<high0>, x<product6>, x<product5>, #4
    extr x<high1>, x<product7>, x<product6>, #4
    extr x<high2>, x<product8>, x<product7>, #4
    extr x<high3>, x<product9>, x<product8>, #4
    extr x<high4>, x<product10>, x<product9>, #4
    lsr x<high5>, x<product10>, #4

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<high5>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<high5>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<high4>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high4>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<high4>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<high3>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high3>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<high3>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<high2>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high2>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<high2>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<high1>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high1>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<high1>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<high0>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<high0>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<high0>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // Fold H = 3*Q + r into X = L + Q + 2^324*r.
    and x<product5>, x<product5>, #0xf
    add x<product5>, x<product5>, x<remainder>, lsl #4
    adds x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, x<quotient1>
    adcs x<product2>, x<product2>, x<quotient2>
    adcs x<product3>, x<product3>, x<quotient3>
    adcs x<product4>, x<product4>, x<quotient4>
    adc x<product5>, x<product5>, x<quotient5>

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size fe3t2p324m1_madd, .-fe3t2p324m1_madd
.section .note.GNU-stack,"",%progbits
