// @id: gf_fp_3t2p324m1modsqr__10
// @tags: scalar, radix64, canonical, neon-radix30-poly-karatsuba, neon, radix30
// @parent: gf_fp_3t2p324m1modsqr__8
// @note: Combine three signed NEON polynomial products before normalizing coefficients.

// Six canonical little-endian 64-bit limbs. Full uint64_t B in the word kernel.
// The memory tag orders input loads before stores, including for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_sqr
.type fe3t2p324m1_sqr, %function
fe3t2p324m1_sqr:
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
slothy_zone0_begin:
    // Split twelve padded digits into halves of six for polynomial Karatsuba.
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<poly_zero>.16b, #0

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
    zip1 v<poly_left_low>.2d, v<neon_left1>.2d, v<poly_zero>.2d
    ext v<poly_left_high0>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #8
    ext v<poly_left_high1>.16b, v<neon_left2>.16b, v<poly_zero>.16b, #8
    mov x<poly_diagonal_shift>, #0x100000000
    dup v<poly_diagonal_shift>.2d, x<poly_diagonal_shift>

    // Unnormalized low diagonal coefficients.
    ext v<poly_low_shift0>.16b, v<neon_left0>.16b, v<poly_left_low>.16b, #4
    ext v<poly_low_shift1>.16b, v<poly_left_low>.16b, v<poly_zero>.16b, #4
    ushl v<poly_low_neon_left0_diag>.4s, v<neon_left0>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_low_neon_left1_diag>.4s, v<poly_left_low>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_low_neon_shift0_diag>.4s, v<poly_low_shift0>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_low_neon_shift1_diag>.4s, v<poly_low_shift1>.4s, v<poly_diagonal_shift>.4s
    shl v<poly_low_double0>.4s, v<neon_left0>.4s, #1
    shl v<poly_low_double1>.4s, v<poly_left_low>.4s, #1
    smull v<poly_low0>.2d, v<poly_low_neon_left0_diag>.2s, v<neon_left0>.s[0]
    smull2 v<poly_low1>.2d, v<neon_left0>.4s, v<poly_low_double0>.s[0]
    smlal v<poly_low1>.2d, v<poly_low_neon_shift0_diag>.2s, v<neon_left0>.s[1]
    smull v<poly_low2>.2d, v<poly_left_low>.2s, v<poly_low_double0>.s[0]
    smlal2 v<poly_low2>.2d, v<poly_low_shift0>.4s, v<poly_low_double0>.s[1]
    smlal2 v<poly_low2>.2d, v<poly_low_neon_left0_diag>.4s, v<neon_left0>.s[2]
    smull v<poly_low3>.2d, v<poly_low_shift1>.2s, v<poly_low_double0>.s[1]
    smlal v<poly_low3>.2d, v<poly_left_low>.2s, v<poly_low_double0>.s[2]
    smlal2 v<poly_low3>.2d, v<poly_low_neon_shift0_diag>.4s, v<neon_left0>.s[3]
    smull v<poly_low4>.2d, v<poly_low_shift1>.2s, v<poly_low_double0>.s[3]
    smlal v<poly_low4>.2d, v<poly_low_neon_left1_diag>.2s, v<poly_left_low>.s[0]
    smull v<poly_low5>.2d, v<poly_low_neon_shift1_diag>.2s, v<poly_left_low>.s[1]

    // Unnormalized high diagonal coefficients.
    ext v<poly_high_shift0>.16b, v<poly_left_high0>.16b, v<poly_left_high1>.16b, #4
    ushl v<poly_high_neon_left0_diag>.4s, v<poly_left_high0>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_high_neon_left1_diag>.4s, v<poly_left_high1>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_high_neon_shift0_diag>.4s, v<poly_high_shift0>.4s, v<poly_diagonal_shift>.4s
    shl v<poly_high_double0>.4s, v<poly_left_high0>.4s, #1
    smull v<poly_high0>.2d, v<poly_high_neon_left0_diag>.2s, v<poly_left_high0>.s[0]
    smull2 v<poly_high1>.2d, v<poly_left_high0>.4s, v<poly_high_double0>.s[0]
    smlal v<poly_high1>.2d, v<poly_high_neon_shift0_diag>.2s, v<poly_left_high0>.s[1]
    smull v<poly_high2>.2d, v<poly_left_high1>.2s, v<poly_high_double0>.s[0]
    smlal2 v<poly_high2>.2d, v<poly_high_shift0>.4s, v<poly_high_double0>.s[1]
    smlal2 v<poly_high2>.2d, v<poly_high_neon_left0_diag>.4s, v<poly_left_high0>.s[2]
    smull v<poly_high3>.2d, v<poly_left_high1>.2s, v<poly_high_double0>.s[2]
    smlal2 v<poly_high3>.2d, v<poly_high_neon_shift0_diag>.4s, v<poly_left_high0>.s[3]
    smull v<poly_high4>.2d, v<poly_high_neon_left1_diag>.2s, v<poly_left_high1>.s[0]

    // Each coefficient of the difference fits in a signed 32-bit lane.
    sub v<poly_left_diff0>.4s, v<poly_left_high0>.4s, v<neon_left0>.4s
    sub v<poly_left_diff1>.4s, v<poly_left_high1>.4s, v<poly_left_low>.4s
    ext v<poly_difference_shift0>.16b, v<poly_left_diff0>.16b, v<poly_left_diff1>.16b, #4
    ext v<poly_difference_shift1>.16b, v<poly_left_diff1>.16b, v<poly_zero>.16b, #4
    ushl v<poly_difference_neon_left0_diag>.4s, v<poly_left_diff0>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_difference_neon_left1_diag>.4s, v<poly_left_diff1>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_difference_neon_shift0_diag>.4s, v<poly_difference_shift0>.4s, v<poly_diagonal_shift>.4s
    ushl v<poly_difference_neon_shift1_diag>.4s, v<poly_difference_shift1>.4s, v<poly_diagonal_shift>.4s
    shl v<poly_difference_double0>.4s, v<poly_left_diff0>.4s, #1
    shl v<poly_difference_double1>.4s, v<poly_left_diff1>.4s, #1

    // Exact coefficients of radix-2^30 at columns 0 and 1.
    umov x<neon_even>, v<poly_low0>.d[0]
    umov x<neon_odd>, v<poly_low0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>
    lsl x<carry_plane0>, x<neon_carry>, #60
    lsr x<carry_plane1>, x<neon_carry>, #4

    // Exact coefficients of radix-2^30 at columns 2 and 3.
    umov x<neon_even>, v<poly_low1>.d[0]
    umov x<neon_odd>, v<poly_low1>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4
    orr x<carry_plane1>, x<carry_plane1>, x<neon_carry>, lsl #56
    lsr x<carry_plane2>, x<neon_carry>, #8
    adds x<product0>, x<product0>, x<carry_plane0>

    // Exact coefficients of radix-2^30 at columns 4 and 5.
    umov x<neon_even>, v<poly_low2>.d[0]
    umov x<neon_odd>, v<poly_low2>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8
    orr x<carry_plane2>, x<carry_plane2>, x<neon_carry>, lsl #52
    lsr x<carry_plane3>, x<neon_carry>, #12
    adcs x<product1>, x<product1>, x<carry_plane1>

    // Exact coefficients of radix-2^30 at columns 6 and 7.
    smull v<poly_cross>.2d, v<poly_difference_neon_left0_diag>.2s, v<poly_left_diff0>.s[0]
    sub v<poly_result>.2d, v<poly_low0>.2d, v<poly_cross>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high0>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_low3>.2d
    umov x<neon_even>, v<poly_result>.d[0]
    umov x<neon_odd>, v<poly_result>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12
    orr x<carry_plane3>, x<carry_plane3>, x<neon_carry>, lsl #48
    lsr x<carry_plane4>, x<neon_carry>, #16
    adcs x<product2>, x<product2>, x<carry_plane2>

    // Exact coefficients of radix-2^30 at columns 8 and 9.
    smull2 v<poly_cross>.2d, v<poly_left_diff0>.4s, v<poly_difference_double0>.s[0]
    smlal v<poly_cross>.2d, v<poly_difference_neon_shift0_diag>.2s, v<poly_left_diff0>.s[1]
    sub v<poly_result>.2d, v<poly_low1>.2d, v<poly_cross>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high1>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_low4>.2d
    umov x<neon_even>, v<poly_result>.d[0]
    umov x<neon_odd>, v<poly_result>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16
    orr x<carry_plane4>, x<carry_plane4>, x<neon_carry>, lsl #44
    lsr x<carry_plane5>, x<neon_carry>, #20
    adcs x<product3>, x<product3>, x<carry_plane3>

    // Exact coefficients of radix-2^30 at columns 10 and 11.
    smull v<poly_cross>.2d, v<poly_left_diff1>.2s, v<poly_difference_double0>.s[0]
    smlal2 v<poly_cross>.2d, v<poly_difference_shift0>.4s, v<poly_difference_double0>.s[1]
    smlal2 v<poly_cross>.2d, v<poly_difference_neon_left0_diag>.4s, v<poly_left_diff0>.s[2]
    sub v<poly_result>.2d, v<poly_low2>.2d, v<poly_cross>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high2>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_low5>.2d
    umov x<neon_even>, v<poly_result>.d[0]
    umov x<neon_odd>, v<poly_result>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20
    orr x<carry_plane5>, x<carry_plane5>, x<neon_carry>, lsl #40
    lsr x<carry_plane6>, x<neon_carry>, #24
    adcs x<product4>, x<product4>, x<carry_plane4>

    // Exact coefficients of radix-2^30 at columns 12 and 13.
    smull v<poly_cross>.2d, v<poly_difference_shift1>.2s, v<poly_difference_double0>.s[1]
    smlal v<poly_cross>.2d, v<poly_left_diff1>.2s, v<poly_difference_double0>.s[2]
    smlal2 v<poly_cross>.2d, v<poly_difference_neon_shift0_diag>.4s, v<poly_left_diff0>.s[3]
    sub v<poly_result>.2d, v<poly_low3>.2d, v<poly_cross>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high3>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high0>.2d
    umov x<neon_even>, v<poly_result>.d[0]
    umov x<neon_odd>, v<poly_result>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24
    orr x<carry_plane6>, x<carry_plane6>, x<neon_carry>, lsl #36
    lsr x<carry_plane7>, x<neon_carry>, #28
    adcs x<product5>, x<product5>, x<carry_plane5>

    // Exact coefficients of radix-2^30 at columns 14 and 15.
    smull v<poly_cross>.2d, v<poly_difference_shift1>.2s, v<poly_difference_double0>.s[3]
    smlal v<poly_cross>.2d, v<poly_difference_neon_left1_diag>.2s, v<poly_left_diff1>.s[0]
    sub v<poly_result>.2d, v<poly_low4>.2d, v<poly_cross>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high4>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high1>.2d
    umov x<neon_even>, v<poly_result>.d[0]
    umov x<neon_odd>, v<poly_result>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28
    orr x<carry_plane7>, x<carry_plane7>, x<neon_carry>, lsl #32
    lsr x<carry_plane8>, x<neon_carry>, #32
    adcs x<product6>, x<product6>, x<carry_plane6>

    // Exact coefficients of radix-2^30 at columns 16 and 17.
    smull v<poly_cross>.2d, v<poly_difference_neon_shift1_diag>.2s, v<poly_left_diff1>.s[1]
    sub v<poly_result>.2d, v<poly_low5>.2d, v<poly_cross>.2d
    add v<poly_result>.2d, v<poly_result>.2d, v<poly_high2>.2d
    umov x<neon_even>, v<poly_result>.d[0]
    umov x<neon_odd>, v<poly_result>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32
    orr x<carry_plane8>, x<carry_plane8>, x<neon_carry>, lsl #28
    adcs x<product7>, x<product7>, x<carry_plane7>

    // Exact coefficients of radix-2^30 at columns 18 and 19.
    umov x<neon_even>, v<poly_high3>.d[0]
    umov x<neon_odd>, v<poly_high3>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36
    lsl x<carry_plane9>, x<neon_carry>, #24
    adcs x<product8>, x<product8>, x<carry_plane8>

    // Exact coefficients of radix-2^30 at columns 20 and 21.
    umov x<neon_even>, v<poly_high4>.d[0]
    orr x<product9>, x<product9>, x<neon_even>, lsl #24
    lsr x<product10>, x<neon_even>, #40
    adcs x<product9>, x<product9>, x<carry_plane9>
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
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.size fe3t2p324m1_sqr, .-fe3t2p324m1_sqr
.section .note.GNU-stack,"",%progbits
