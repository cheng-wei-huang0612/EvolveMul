// @id: gf_fp_2p255m19modsqr__5
// @tags: scalar, canonical, neon
// @parent: gf_fp_2p255m19modsqr__4
// @note: Use the pairs-a3-0-all-split product and partial scaling with a common signed residue.
// @p25519-recipe: pairs-a3-0-all-split:partial:est

// Four canonical little-endian limbs. Exact aliases read the values at entry.
.text
.p2align 6
.global fe25519_sqr
.type fe25519_sqr, %function
fe25519_sqr:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    // Accumulate one copy of each off-diagonal product.
    mul x<cross1>, x<a0>, x<a1>
    umulh x<cross2>, x<a0>, x<a1>
    mul x<cross_low>, x<a0>, x<a2>
    umulh x<cross_high>, x<a0>, x<a2>
    adds x<cross2>, x<cross2>, x<cross_low>
    adc x<cross3>, x<cross_high>, xzr
    mul x<cross_low>, x<a0>, x<a3>
    umulh x<cross_high>, x<a0>, x<a3>
    adds x<cross3>, x<cross3>, x<cross_low>
    adc x<cross4>, x<cross_high>, xzr
    mul x<cross_low>, x<a1>, x<a2>
    umulh x<cross_high>, x<a1>, x<a2>
    adds x<cross3>, x<cross3>, x<cross_low>
    adcs x<cross4>, x<cross4>, x<cross_high>
    adc x<cross5>, xzr, xzr
    mul x<cross_low>, x<a1>, x<a3>
    umulh x<cross_high>, x<a1>, x<a3>
    adds x<cross4>, x<cross4>, x<cross_low>
    adc x<cross5>, x<cross5>, x<cross_high>
    mul x<cross_low>, x<a2>, x<a3>
    umulh x<cross_high>, x<a2>, x<a3>
    adds x<cross5>, x<cross5>, x<cross_low>
    adc x<cross6>, x<cross_high>, xzr
    // Double the cross terms, then add the four diagonal squares.
    lsl x<product1>, x<cross1>, #1
    extr x<product2>, x<cross2>, x<cross1>, #63
    extr x<product3>, x<cross3>, x<cross2>, #63
    extr x<product4>, x<cross4>, x<cross3>, #63
    extr x<product5>, x<cross5>, x<cross4>, #63
    extr x<product6>, x<cross6>, x<cross5>, #63
    lsr x<product7>, x<cross6>, #63
    // Widen a0*a0 and a1*a1 in parallel.
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    uzp1 v<lower>.4s, v<raw0>.4s, v<raw1>.4s
    uzp2 v<upper>.4s, v<raw0>.4s, v<raw1>.4s
    umull v<pair0lo>.2d, v<lower>.2s, v<lower>.2s
    umull v<pair0hi>.2d, v<upper>.2s, v<upper>.2s
    ushr v<middle>.2d, v<pair0lo>.2d, #33
    umlal v<middle>.2d, v<lower>.2s, v<upper>.2s
    usra v<pair0hi>.2d, v<middle>.2d, #31
    sli v<pair0lo>.2d, v<middle>.2d, #33
    umov x<product0>, v<pair0lo>.d[0]
    umov x<square_high>, v<pair0hi>.d[0]
    adds x<product1>, x<product1>, x<square_high>
    umov x<square_low>, v<pair0lo>.d[1]
    umov x<square_high>, v<pair0hi>.d[1]
    adcs x<product2>, x<product2>, x<square_low>
    adcs x<product3>, x<product3>, x<square_high>
    // Widen a2*a2 and a3*a3 in parallel.
    umull2 v<pair1lo>.2d, v<lower>.4s, v<lower>.4s
    umull2 v<pair1hi>.2d, v<upper>.4s, v<upper>.4s
    ushr v<middle>.2d, v<pair1lo>.2d, #33
    umlal2 v<middle>.2d, v<lower>.4s, v<upper>.4s
    usra v<pair1hi>.2d, v<middle>.2d, #31
    sli v<pair1lo>.2d, v<middle>.2d, #33
    umov x<square_low>, v<pair1lo>.d[0]
    umov x<square_high>, v<pair1hi>.d[0]
    adcs x<product4>, x<product4>, x<square_low>
    adcs x<product5>, x<product5>, x<square_high>
    umov x<square_low>, v<pair1lo>.d[1]
    umov x<square_high>, v<pair1hi>.d[1]
    adcs x<product6>, x<product6>, x<square_low>
    adc x<product7>, x<product7>, x<square_high>
    // X = L + 38*H + C. Estimate its quotient from the upper 32 bits of each input.
    // Adding one makes q either floor(X/2^255) or one larger.
    // With 32-bit truncation the residue X-q*p is in [-p,p).
    lsr x<top_low>, x<product3>, #32
    lsr x<top_high>, x<product7>, #32
    add x<top_times19>, x<top_high>, x<top_high>, lsl #3
    add x<top_times19>, x<top_high>, x<top_times19>, lsl #1
    add x<top_sum>, x<top_low>, x<top_times19>, lsl #1
    lsr x<q>, x<top_sum>, #31
    add x<q>, x<q>, #1
    add x<q_times19>, x<q>, x<q>, lsl #3
    add x<q_times19>, x<q>, x<q_times19>, lsl #1
    // Accumulate the low 256 bits of 38*H, keeping the three needed high halves.
    mov x<factor38>, #38
    add x<scaled_low>, x<product4>, x<product4>, lsl #3
    add x<scaled_low>, x<product4>, x<scaled_low>, lsl #1
    lsl x<scaled_low>, x<scaled_low>, #1
    umulh x<scaled_high0>, x<product4>, x<factor38>
    adds x<product0>, x<product0>, x<scaled_low>
    add x<scaled_low>, x<product5>, x<product5>, lsl #3
    add x<scaled_low>, x<product5>, x<scaled_low>, lsl #1
    lsl x<scaled_low>, x<scaled_low>, #1
    umulh x<scaled_high1>, x<product5>, x<factor38>
    adcs x<product1>, x<product1>, x<scaled_low>
    add x<scaled_low>, x<product6>, x<product6>, lsl #3
    add x<scaled_low>, x<product6>, x<scaled_low>, lsl #1
    lsl x<scaled_low>, x<scaled_low>, #1
    umulh x<scaled_high2>, x<product6>, x<factor38>
    adcs x<product2>, x<product2>, x<scaled_low>
    add x<scaled_low>, x<product7>, x<product7>, lsl #3
    add x<scaled_low>, x<product7>, x<scaled_low>, lsl #1
    lsl x<scaled_low>, x<scaled_low>, #1
    adc x<product3>, x<product3>, x<scaled_low>
    adds x<product0>, x<product0>, x<q_times19>
    adcs x<product1>, x<product1>, x<scaled_high0>
    adcs x<product2>, x<product2>, x<scaled_high1>
    adc x<product3>, x<product3>, x<scaled_high2>
    // Subtract q*2^255 modulo 2^256 by toggling the top bit for odd q.
    eor x<product3>, x<product3>, x<q>, lsl #63
    // Signed Y fits in 256 bits. If negative, clear its sign bit and subtract 19.
    mov x<prime_gap>, #19
    cmp x<product3>, #0
    csel x<sign_correction>, x<prime_gap>, xzr, mi
    subs x<product0>, x<product0>, x<sign_correction>
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbc x<product3>, x<product3>, xzr
    and x<product3>, x<product3>, #0x7fffffffffffffff
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret
.size fe25519_sqr, .-fe25519_sqr
.section .note.GNU-stack,"",%progbits
