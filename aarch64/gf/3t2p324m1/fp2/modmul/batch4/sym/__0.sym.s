// @id: gf_fp2_4x_3t2p324m1_xp2a1_modmul__0
// @tags: fp2, batch, karatsuba, neon, radix30, canonical, fmov-pack
// @parent: gf_fp2_3t2p324m1_xp2a1_modmul__0
// @note: Four contiguous Fp2 products with one callee-save wrapper and a fixed public loop count.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul4
.type fe3t2p324m1_xp2a1_mul4, %function
fe3t2p324m1_xp2a1_mul4:
    stp x19, x20, [sp, #-64]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    mov x25, #4
.Lfp2_mul4_loop:
slothy_zone0_begin:
    // First diagonal, z0 = a0*b0 mod p.
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<radix_mask>.16b

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<radix_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    mov x<neon_carry>, #0

    // Exact coefficients of radix-2^30 at columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Exact coefficients of radix-2^30 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Exact coefficients of radix-2^30 at columns 4 and 5.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Exact coefficients of radix-2^30 at columns 6 and 7.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Exact coefficients of radix-2^30 at columns 8 and 9.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Exact coefficients of radix-2^30 at columns 10 and 11.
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
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Exact coefficients of radix-2^30 at columns 12 and 13.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Exact coefficients of radix-2^30 at columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Exact coefficients of radix-2^30 at columns 16 and 17.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Exact coefficients of radix-2^30 at columns 18 and 19.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Exact coefficients of radix-2^30 at columns 20 and 21.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #24
    lsr x<product10>, x<neon_even>, #40

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>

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
    fmov d20, x<product0>
    ins v20.d[1], x<product1>
    fmov d21, x<product2>
    ins v21.d[1], x<product3>
    fmov d22, x<product4>
    ins v22.d[1], x<product5>
slothy_zone0_end:

slothy_zone1_begin:
    // Second diagonal, z1 = a1*b1 mod p.
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<radix_mask>.16b

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<radix_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    mov x<neon_carry>, #0

    // Exact coefficients of radix-2^30 at columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Exact coefficients of radix-2^30 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Exact coefficients of radix-2^30 at columns 4 and 5.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Exact coefficients of radix-2^30 at columns 6 and 7.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Exact coefficients of radix-2^30 at columns 8 and 9.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Exact coefficients of radix-2^30 at columns 10 and 11.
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
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Exact coefficients of radix-2^30 at columns 12 and 13.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Exact coefficients of radix-2^30 at columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Exact coefficients of radix-2^30 at columns 16 and 17.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Exact coefficients of radix-2^30 at columns 18 and 19.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Exact coefficients of radix-2^30 at columns 20 and 21.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #24
    lsr x<product10>, x<neon_even>, #40

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>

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
    umov x<diag00>, v20.d[0]
    umov x<diag01>, v20.d[1]
    umov x<diag02>, v21.d[0]
    umov x<diag03>, v21.d[1]
    umov x<diag04>, v22.d[0]
    umov x<diag05>, v22.d[1]

    // Preserve c0 and the diagonal sum in vector registers.
    subs x<real0>, x<diag00>, x<product0>
    sbcs x<real1>, x<diag01>, x<product1>
    sbcs x<real2>, x<diag02>, x<product2>
    sbcs x<real3>, x<diag03>, x<product3>
    sbcs x<real4>, x<diag04>, x<product4>
    sbcs x<real5>, x<diag05>, x<product5>
    // A borrow requires adding p = 48*2^320 - 1.
    mov x<modulus_top_plus_one>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cc
    sbcs x<real0>, x<real0>, xzr
    sbcs x<real1>, x<real1>, xzr
    sbcs x<real2>, x<real2>, xzr
    sbcs x<real3>, x<real3>, xzr
    sbcs x<real4>, x<real4>, xzr
    sbc x<real5>, x<real5>, xzr
    add x<real5>, x<real5>, x<top_correction>
    fmov d20, x<real0>
    ins v20.d[1], x<real1>
    fmov d21, x<real2>
    ins v21.d[1], x<real3>
    fmov d22, x<real4>
    ins v22.d[1], x<real5>
    cmp x<diag00>, x<diag00>
    adcs x<diag_sum0>, x<diag00>, x<product0>
    adcs x<diag_sum1>, x<diag01>, x<product1>
    adcs x<diag_sum2>, x<diag02>, x<product2>
    adcs x<diag_sum3>, x<diag03>, x<product3>
    adcs x<diag_sum4>, x<diag04>, x<product4>
    adc x<diag_sum5>, x<diag05>, x<product5>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    mov x<modulus_top_plus_one>, #48
    cmp x<diag_sum5>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<diag_sum0>, x<diag_sum0>, xzr
    sbcs x<diag_sum1>, x<diag_sum1>, xzr
    sbcs x<diag_sum2>, x<diag_sum2>, xzr
    sbcs x<diag_sum3>, x<diag_sum3>, xzr
    sbcs x<diag_sum4>, x<diag_sum4>, xzr
    sbc x<diag_sum5>, x<diag_sum5>, xzr
    sub x<diag_sum5>, x<diag_sum5>, x<top_correction>
    fmov d23, x<diag_sum0>
    ins v23.d[1], x<diag_sum1>
    fmov d24, x<diag_sum2>
    ins v24.d[1], x<diag_sum3>
    fmov d25, x<diag_sum4>
    ins v25.d[1], x<diag_sum5>
slothy_zone1_end:

slothy_zone2_begin:
    // Canonicalize both operand sums before the third product.
    ldp x<input_real0>, x<input_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<input_real2>, x<input_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<input_real4>, x<input_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<input_imag0>, x<input_imag1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<input_imag2>, x<input_imag3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<input_imag4>, x<input_imag5>, [x1, #80] // @slothy:reads=[field_buffers]
    cmp x<input_real0>, x<input_real0>
    adcs x<input_sum0>, x<input_real0>, x<input_imag0>
    adcs x<input_sum1>, x<input_real1>, x<input_imag1>
    adcs x<input_sum2>, x<input_real2>, x<input_imag2>
    adcs x<input_sum3>, x<input_real3>, x<input_imag3>
    adcs x<input_sum4>, x<input_real4>, x<input_imag4>
    adc x<input_sum5>, x<input_real5>, x<input_imag5>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    mov x<modulus_top_plus_one>, #48
    cmp x<input_sum5>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<input_sum0>, x<input_sum0>, xzr
    sbcs x<input_sum1>, x<input_sum1>, xzr
    sbcs x<input_sum2>, x<input_sum2>, xzr
    sbcs x<input_sum3>, x<input_sum3>, xzr
    sbcs x<input_sum4>, x<input_sum4>, xzr
    sbc x<input_sum5>, x<input_sum5>, xzr
    sub x<input_sum5>, x<input_sum5>, x<top_correction>
    ubfx x<sum_digit0>, x<input_sum0>, #0, #30
    ubfx x<sum_digit1>, x<input_sum0>, #30, #30
    extr x<sum_digit2>, x<input_sum1>, x<input_sum0>, #60
    and x<sum_digit2>, x<sum_digit2>, #0x3fffffff
    ubfx x<sum_digit3>, x<input_sum1>, #26, #30
    extr x<sum_digit4>, x<input_sum2>, x<input_sum1>, #56
    and x<sum_digit4>, x<sum_digit4>, #0x3fffffff
    ubfx x<sum_digit5>, x<input_sum2>, #22, #30
    extr x<sum_digit6>, x<input_sum3>, x<input_sum2>, #52
    and x<sum_digit6>, x<sum_digit6>, #0x3fffffff
    ubfx x<sum_digit7>, x<input_sum3>, #18, #30
    extr x<sum_digit8>, x<input_sum4>, x<input_sum3>, #48
    and x<sum_digit8>, x<sum_digit8>, #0x3fffffff
    ubfx x<sum_digit9>, x<input_sum4>, #14, #30
    extr x<sum_digit10>, x<input_sum5>, x<input_sum4>, #44
    and x<sum_digit10>, x<sum_digit10>, #0x3ffffff
    orr x<pack_pair>, x<sum_digit0>, x<sum_digit1>, lsl #32
    fmov d<neon_left0>, x<pack_pair>
    orr x<pack_pair>, x<sum_digit2>, x<sum_digit3>, lsl #32
    ins v<neon_left0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<sum_digit4>, x<sum_digit5>, lsl #32
    fmov d<neon_left1>, x<pack_pair>
    orr x<pack_pair>, x<sum_digit6>, x<sum_digit7>, lsl #32
    ins v<neon_left1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<sum_digit8>, x<sum_digit9>, lsl #32
    fmov d<neon_left2>, x<pack_pair>
    ins v<neon_left2>.d[1], x<sum_digit10>
    ldp x<input_real0>, x<input_real1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<input_real2>, x<input_real3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<input_real4>, x<input_real5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<input_imag0>, x<input_imag1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<input_imag2>, x<input_imag3>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<input_imag4>, x<input_imag5>, [x2, #80] // @slothy:reads=[field_buffers]
    cmp x<input_real0>, x<input_real0>
    adcs x<input_sum0>, x<input_real0>, x<input_imag0>
    adcs x<input_sum1>, x<input_real1>, x<input_imag1>
    adcs x<input_sum2>, x<input_real2>, x<input_imag2>
    adcs x<input_sum3>, x<input_real3>, x<input_imag3>
    adcs x<input_sum4>, x<input_real4>, x<input_imag4>
    adc x<input_sum5>, x<input_real5>, x<input_imag5>

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    mov x<modulus_top_plus_one>, #48
    cmp x<input_sum5>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<input_sum0>, x<input_sum0>, xzr
    sbcs x<input_sum1>, x<input_sum1>, xzr
    sbcs x<input_sum2>, x<input_sum2>, xzr
    sbcs x<input_sum3>, x<input_sum3>, xzr
    sbcs x<input_sum4>, x<input_sum4>, xzr
    sbc x<input_sum5>, x<input_sum5>, xzr
    sub x<input_sum5>, x<input_sum5>, x<top_correction>
    ubfx x<sum_digit0>, x<input_sum0>, #0, #30
    ubfx x<sum_digit1>, x<input_sum0>, #30, #30
    extr x<sum_digit2>, x<input_sum1>, x<input_sum0>, #60
    and x<sum_digit2>, x<sum_digit2>, #0x3fffffff
    ubfx x<sum_digit3>, x<input_sum1>, #26, #30
    extr x<sum_digit4>, x<input_sum2>, x<input_sum1>, #56
    and x<sum_digit4>, x<sum_digit4>, #0x3fffffff
    ubfx x<sum_digit5>, x<input_sum2>, #22, #30
    extr x<sum_digit6>, x<input_sum3>, x<input_sum2>, #52
    and x<sum_digit6>, x<sum_digit6>, #0x3fffffff
    ubfx x<sum_digit7>, x<input_sum3>, #18, #30
    extr x<sum_digit8>, x<input_sum4>, x<input_sum3>, #48
    and x<sum_digit8>, x<sum_digit8>, #0x3fffffff
    ubfx x<sum_digit9>, x<input_sum4>, #14, #30
    extr x<sum_digit10>, x<input_sum5>, x<input_sum4>, #44
    and x<sum_digit10>, x<sum_digit10>, #0x3ffffff
    orr x<pack_pair>, x<sum_digit0>, x<sum_digit1>, lsl #32
    fmov d<neon_right0>, x<pack_pair>
    orr x<pack_pair>, x<sum_digit2>, x<sum_digit3>, lsl #32
    ins v<neon_right0>.d[1], x<pack_pair>
    orr x<pack_pair>, x<sum_digit4>, x<sum_digit5>, lsl #32
    fmov d<neon_right1>, x<pack_pair>
    orr x<pack_pair>, x<sum_digit6>, x<sum_digit7>, lsl #32
    ins v<neon_right1>.d[1], x<pack_pair>
    orr x<pack_pair>, x<sum_digit8>, x<sum_digit9>, lsl #32
    fmov d<neon_right2>, x<pack_pair>
    ins v<neon_right2>.d[1], x<sum_digit10>
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    mov x<neon_carry>, #0

    // Exact coefficients of radix-2^30 at columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Exact coefficients of radix-2^30 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Exact coefficients of radix-2^30 at columns 4 and 5.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Exact coefficients of radix-2^30 at columns 6 and 7.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Exact coefficients of radix-2^30 at columns 8 and 9.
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
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Exact coefficients of radix-2^30 at columns 10 and 11.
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
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Exact coefficients of radix-2^30 at columns 12 and 13.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Exact coefficients of radix-2^30 at columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum1>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Exact coefficients of radix-2^30 at columns 16 and 17.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umull v<neon_sum1>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum1>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    add v<neon_sum0>.2d, v<neon_sum0>.2d, v<neon_sum1>.2d
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Exact coefficients of radix-2^30 at columns 18 and 19.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Exact coefficients of radix-2^30 at columns 20 and 21.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #24
    lsr x<product10>, x<neon_even>, #40

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>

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
    umov x<diag_sum0>, v23.d[0]
    umov x<diag_sum1>, v23.d[1]
    umov x<diag_sum2>, v24.d[0]
    umov x<diag_sum3>, v24.d[1]
    umov x<diag_sum4>, v25.d[0]
    umov x<diag_sum5>, v25.d[1]

    // c1 = (a0+a1)*(b0+b1) - (z0+z1) mod p.
    subs x<imag0>, x<product0>, x<diag_sum0>
    sbcs x<imag1>, x<product1>, x<diag_sum1>
    sbcs x<imag2>, x<product2>, x<diag_sum2>
    sbcs x<imag3>, x<product3>, x<diag_sum3>
    sbcs x<imag4>, x<product4>, x<diag_sum4>
    sbcs x<imag5>, x<product5>, x<diag_sum5>
    // A borrow requires adding p = 48*2^320 - 1.
    mov x<modulus_top_plus_one>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cc
    sbcs x<imag0>, x<imag0>, xzr
    sbcs x<imag1>, x<imag1>, xzr
    sbcs x<imag2>, x<imag2>, xzr
    sbcs x<imag3>, x<imag3>, xzr
    sbcs x<imag4>, x<imag4>, xzr
    sbc x<imag5>, x<imag5>, xzr
    add x<imag5>, x<imag5>, x<top_correction>

    // All loads from both inputs precede the final output stores.
    str q20, [x0, #0] // @slothy:writes=[field_buffers]
    str q21, [x0, #16] // @slothy:writes=[field_buffers]
    str q22, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<imag0>, x<imag1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<imag2>, x<imag3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<imag4>, x<imag5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    add x0, x0, #96
    add x1, x1, #96
    add x2, x2, #96
    subs x25, x25, #1
    b.ne .Lfp2_mul4_loop
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #64
    ret
.size fe3t2p324m1_xp2a1_mul4, .-fe3t2p324m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
