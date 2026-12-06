// @id: gf_fp_3t2p324m1modmul_u64__10
// @tags: scalar, radix64, canonical, word-detached-early-compare, neon
// @parent: gf_fp_3t2p324m1modmul_u64__6
// @note: Compute the carry-out of the four middle columns independently of the quotient.

// Six canonical little-endian 64-bit limbs. Full uint64_t B in the word kernel.
// The memory tag orders input loads before stores, including for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_mul_u64
.type fe3t2p324m1_mul_u64, %function
fe3t2p324m1_mul_u64:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<a4>, x<a5>, [x1, #32] // @slothy:reads=[field_buffers]

    // Use scalar MUL for the low halves and 32-bit vector products for the high halves.
    ldp q<raw_a0>, q<raw_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    fmov d<raw_b>, x2
    uzp1 v<even>.4s, v<raw_a0>.4s, v<raw_a1>.4s
    uzp2 v<odd>.4s, v<raw_a0>.4s, v<raw_a1>.4s
    mul x<product0>, x<a0>, x2
    mul x<product1>, x<a1>, x2
    mul x<product2>, x<a2>, x2
    mul x<product3>, x<a3>, x2
    umull v<low_low>.2d, v<even>.2s, v<raw_b>.s[0]
    umull v<low_high>.2d, v<even>.2s, v<raw_b>.s[1]
    umull v<high_low>.2d, v<odd>.2s, v<raw_b>.s[0]
    umull v<high_high>.2d, v<odd>.2s, v<raw_b>.s[1]
    // low_high + (low_low >> 32) fits in 64 bits. The next add may carry.
    usra v<low_high>.2d, v<low_low>.2d, #32
    add v<cross>.2d, v<low_high>.2d, v<high_low>.2d
    cmhi v<carry_mask>.2d, v<high_low>.2d, v<cross>.2d
    usra v<high_high>.2d, v<cross>.2d, #32
    shl v<carry_mask>.2d, v<carry_mask>.2d, #32
    sub v<high_high>.2d, v<high_high>.2d, v<carry_mask>.2d
    umov x<row_high0>, v<high_high>.d[0]
    umov x<row_high1>, v<high_high>.d[1]
    umull2 v<low_low>.2d, v<even>.4s, v<raw_b>.s[0]
    umull2 v<low_high>.2d, v<even>.4s, v<raw_b>.s[1]
    umull2 v<high_low>.2d, v<odd>.4s, v<raw_b>.s[0]
    umull2 v<high_high>.2d, v<odd>.4s, v<raw_b>.s[1]
    // low_high + (low_low >> 32) fits in 64 bits. The next add may carry.
    usra v<low_high>.2d, v<low_low>.2d, #32
    add v<cross>.2d, v<low_high>.2d, v<high_low>.2d
    cmhi v<carry_mask>.2d, v<high_low>.2d, v<cross>.2d
    usra v<high_high>.2d, v<cross>.2d, #32
    shl v<carry_mask>.2d, v<carry_mask>.2d, #32
    sub v<high_high>.2d, v<high_high>.2d, v<carry_mask>.2d
    umov x<row_high2>, v<high_high>.d[0]
    umov x<row_high3>, v<high_high>.d[1]

    // The top two word products use scalar multiplication.
    mul x<product4>, x<a4>, x2
    umulh x<row_high4>, x<a4>, x2
    mul x<product5>, x<a5>, x2
    umulh x<row_high5>, x<a5>, x2

    // Keep the low five columns redundant and divide the upper part by 48.
    adds x<upper_low>, x<product5>, x<row_high4>
    adc x<upper_high>, x<row_high5>, xzr
    extr x<high>, x<upper_high>, x<upper_low>, #4
    lsr x<remainder>, x<upper_high>, #4

    // Divide H by 3 in radix B=2^64. B = 3*0x5555555555555555 + 1.
    // floor(h/3) = UMULH(h,0xaaaaaaaaaaaaaaab) >> 1 for every word h.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    mov x<radix_third>, #0x5555555555555555
    lsl x<radix_two_thirds>, x<radix_third>, #1
    umulh x<quotient0>, x<high>, x<reciprocal3>
    lsr x<quotient0>, x<quotient0>, #1
    add x<triple>, x<quotient0>, x<quotient0>, lsl #1
    sub x<word_remainder>, x<high>, x<triple>
    cmp x<remainder>, #1
    csel x<carry_offset>, x<radix_third>, x<radix_two_thirds>, eq
    csel x<carry_offset>, x<carry_offset>, xzr, cs
    add x<remainder_sum>, x<remainder>, x<word_remainder>
    subs x<reduced_remainder>, x<remainder_sum>, #3
    adc x<quotient0>, x<quotient0>, x<carry_offset>
    csel x<remainder>, x<reduced_remainder>, x<remainder_sum>, cs

    // The five low columns, quotient and final carry fit below 2^321.
    and x<remainder_low>, x<upper_low>, #0xf
    orr x<remainder48>, x<remainder_low>, x<remainder>, lsl #4

    // Add columns 1 through 4 independently of the quotient in column zero.
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adcs x<product3>, x<product3>, x<row_high2>
    adcs x<product4>, x<product4>, x<row_high3>
    adc x<remainder48>, x<remainder48>, xzr
    // An incoming carry can cross these columns exactly when they are all ones.
    and x<middle_pair0>, x<product1>, x<product2>
    and x<middle_pair1>, x<product3>, x<product4>
    and x<middle_ones>, x<middle_pair0>, x<middle_pair1>
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    eor x<quotient_threshold>, x<quotient0>, x<all_ones>
    cmp x<middle_ones>, x<all_ones>
    ccmp x<product0>, x<quotient_threshold>, #0, eq
    adc x<prospective_top>, x<remainder48>, xzr
    // Test X+1 and inject the conditional unit for subtraction directly into X.
    cmp x<prospective_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<remainder48>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret
.size fe3t2p324m1_mul_u64, .-fe3t2p324m1_mul_u64
.section .note.GNU-stack,"",%progbits
