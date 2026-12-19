// @id: gf_fp_3t2p324m1modmul_u64__4
// @tags: scalar, radix64, canonical, word-fold-overflow, neon
// @parent: gf_fp_3t2p324m1modmul_u64__2
// @note: Fold the incoming division residue into the high word before reciprocal division.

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
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adcs x<product3>, x<product3>, x<row_high2>
    adcs x<product4>, x<product4>, x<row_high3>
    adcs x<product5>, x<product5>, x<row_high4>
    adc x<product6>, x<row_high5>, xzr

    // Split T = L + 2^324*H. The low four bits of word five belong to L.
    extr x<high0>, x<product6>, x<product5>, #4
    // The remaining high word is at most two and starts the division remainder.
    lsr x<remainder>, x<product6>, #4

    // For h + t*B, fold h+t into one word with B-1 a multiple of 3.
    // The sum has at most one carry. The carry restores one unit in both terms.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    mov x<radix_third>, #0x5555555555555555
    adds x<folded_high>, x<high0>, x<remainder>
    adc x<folded_high>, x<folded_high>, xzr
    adc x<folded_top>, x<remainder>, xzr
    umulh x<quotient0>, x<folded_high>, x<reciprocal3>
    lsr x<quotient0>, x<quotient0>, #1
    add x<triple>, x<quotient0>, x<quotient0>, lsl #1
    sub x<remainder>, x<folded_high>, x<triple>
    madd x<quotient0>, x<folded_top>, x<radix_third>, x<quotient0>

    // Fold H = 3*Q + r into X = L + Q + 2^324*r.
    and x<product5>, x<product5>, #0xf
    add x<product5>, x<product5>, x<remainder>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<quotient0>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<quotient0>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret
.size fe3t2p324m1_mul_u64, .-fe3t2p324m1_mul_u64
.section .note.GNU-stack,"",%progbits
