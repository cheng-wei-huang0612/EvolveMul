// @id: gf_fp_3t2p324m1modmadd__6
// @tags: scalar, radix64, canonical, neon-radix27-split-fold, neon, radix27
// @parent: gf_fp_3t2p324m1modmadd__5
// @note: Normalize independent product planes on either side of bit 324 before merging the final carry.

// Six canonical little-endian 64-bit limbs. Full uint64_t B in the word kernel.
// The memory tag orders input loads before stores, including for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_madd
.type fe3t2p324m1_madd, %function
fe3t2p324m1_madd:
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
slothy_zone0_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #5
    movi v<pack_zero>.16b, #0

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<neon_left3>.2d, v<last_digit>.2d, #4

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<neon_right3>.2d, v<last_digit>.2d, #4
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_left3>.16b, #4

    // Exact coefficients of radix-2^27 at columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    mov x<product0>, x<neon_chunk>
    lsl x<carry_plane0>, x<neon_carry>, #54
    lsr x<carry_plane1>, x<neon_carry>, #10

    // Exact coefficients of radix-2^27 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #54
    lsr x<product1>, x<neon_chunk>, #10
    orr x<carry_plane1>, x<carry_plane1>, x<neon_carry>, lsl #44
    lsr x<carry_plane2>, x<neon_carry>, #20
    adds x<product0>, x<product0>, x<carry_plane0>

    // Exact coefficients of radix-2^27 at columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umull2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #44
    lsr x<product2>, x<neon_chunk>, #20
    orr x<carry_plane2>, x<carry_plane2>, x<neon_carry>, lsl #34
    lsr x<carry_plane3>, x<neon_carry>, #30
    adcs x<product1>, x<product1>, x<carry_plane1>

    // Exact coefficients of radix-2^27 at columns 6 and 7.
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
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #34
    lsr x<product3>, x<neon_chunk>, #30
    orr x<carry_plane3>, x<carry_plane3>, x<neon_carry>, lsl #24
    adcs x<product2>, x<product2>, x<carry_plane2>

    // Exact coefficients of radix-2^27 at columns 8 and 9.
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
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #24
    lsr x<product4>, x<neon_chunk>, #40
    lsl x<carry_plane4>, x<neon_carry>, #14
    adcs x<product3>, x<product3>, x<carry_plane3>

    // Exact coefficients of radix-2^27 at columns 10 and 11.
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
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #14
    lsr x<product5>, x<neon_chunk>, #50
    ldp x<addend0>, x<addend1>, [x3, #0] // @slothy:reads=[field_buffers]
    ldp x<addend2>, x<addend3>, [x3, #16] // @slothy:reads=[field_buffers]
    ldp x<addend4>, x<addend5>, [x3, #32] // @slothy:reads=[field_buffers]
    add x<neon_carry>, x<neon_carry>, x<addend5>, lsr #4
    and x<addend5>, x<addend5>, #0xf
    mov x<upper_carry_plane0>, x<neon_carry>
    adcs x<product4>, x<product4>, x<carry_plane4>
    adc x<product5>, x<product5>, xzr
    adds x<product0>, x<product0>, x<addend0>
    adcs x<product1>, x<product1>, x<addend1>
    adcs x<product2>, x<product2>, x<addend2>
    adcs x<product3>, x<product3>, x<addend3>
    adcs x<product4>, x<product4>, x<addend4>
    adc x<product5>, x<product5>, x<addend5>

    // Exact coefficients of radix-2^27 at columns 12 and 13.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[0]
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right3>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    mov x<high0>, x<neon_chunk>
    orr x<upper_carry_plane0>, x<upper_carry_plane0>, x<neon_carry>, lsl #54
    lsr x<upper_carry_plane1>, x<neon_carry>, #10

    // Exact coefficients of radix-2^27 at columns 14 and 15.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right0>.s[2]
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right3>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<high0>, x<high0>, x<neon_chunk>, lsl #54
    lsr x<high1>, x<neon_chunk>, #10
    orr x<upper_carry_plane1>, x<upper_carry_plane1>, x<neon_carry>, lsl #44
    lsr x<upper_carry_plane2>, x<neon_carry>, #20
    adds x<high0>, x<high0>, x<upper_carry_plane0>

    // Exact coefficients of radix-2^27 at columns 16 and 17.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[0]
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right3>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<high1>, x<high1>, x<neon_chunk>, lsl #44
    lsr x<high2>, x<neon_chunk>, #20
    orr x<upper_carry_plane2>, x<upper_carry_plane2>, x<neon_carry>, lsl #34
    lsr x<upper_carry_plane3>, x<neon_carry>, #30
    adcs x<high1>, x<high1>, x<upper_carry_plane1>

    // Exact coefficients of radix-2^27 at columns 18 and 19.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right1>.s[2]
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right3>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<high2>, x<high2>, x<neon_chunk>, lsl #34
    lsr x<high3>, x<neon_chunk>, #30
    orr x<upper_carry_plane3>, x<upper_carry_plane3>, x<neon_carry>, lsl #24
    adcs x<high2>, x<high2>, x<upper_carry_plane2>

    // Exact coefficients of radix-2^27 at columns 20 and 21.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[0]
    umull2 v<neon_sum1>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right3>.s[0]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<high3>, x<high3>, x<neon_chunk>, lsl #24
    lsr x<high4>, x<neon_chunk>, #40
    lsl x<upper_carry_plane4>, x<neon_carry>, #14
    adcs x<high3>, x<high3>, x<upper_carry_plane3>

    // Exact coefficients of radix-2^27 at columns 22 and 23.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right3>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #27
    and x<neon_chunk>, x<neon_even>, #0x7ffffff
    bfi x<neon_chunk>, x<neon_odd>, #27, #27
    lsr x<neon_carry>, x<neon_odd>, #27
    orr x<high4>, x<high4>, x<neon_chunk>, lsl #14
    lsr x<high5>, x<neon_chunk>, #50
    lsl x<upper_carry_plane5>, x<neon_carry>, #4
    adcs x<high4>, x<high4>, x<upper_carry_plane4>

    // Exact coefficients of radix-2^27 at columns 24 and 25.
    umull v<neon_sum0>.2d, v<neon_left3>.2s, v<neon_right3>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    orr x<high5>, x<high5>, x<neon_even>, lsl #4
    adc x<high5>, x<high5>, x<upper_carry_plane5>

    // The low planes may carry up to two units of 2^324 into the high part.
    lsr x<low_carry>, x<product5>, #4
    and x<product5>, x<product5>, #0xf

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
    // Fold the omitted carry into the incoming remainder before the final limb sum.
    add x<combined_remainder>, x<remainder>, x<low_carry>
    subs x<reduced_remainder>, x<combined_remainder>, #3
    csel x<remainder>, x<reduced_remainder>, x<combined_remainder>, cs
    add x<product5>, x<product5>, x<remainder>, lsl #4
    adcs x<product0>, x<product0>, x<quotient0>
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
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.size fe3t2p324m1_madd, .-fe3t2p324m1_madd
.section .note.GNU-stack,"",%progbits
