// @id: gf_sat64_2p224m2p96a1_fp_montsqr__6
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p224m2p96a1_fp_montsqr__5
// @sat64-recipe: nist-trio-ribbon-reuse
// @note: Three wide cross terms and a single carry sweep for the diagonal, P-224 Montgomery reduction.
// @sat64-frame: 0
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^224-2^96+1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p224m2p96a1_montsqr
.type fe2p224m2p96a1_montsqr, %function
fe2p224m2p96a1_montsqr:

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<low>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<cap>, [x1, #16] // @slothy:reads=[field_buffers]
    uzp1 v<ev>.4s, v<low>.4s, v<cap>.4s
    uzp2 v<od>.4s, v<low>.4s, v<cap>.4s
    // A square keeps bit 32 of LL. Only 31 carry bits remain in the middle sum.
    umull v<squareslo>.2d, v<ev>.2s, v<ev>.2s
    umull v<squareshi>.2d, v<od>.2s, v<od>.2s
    ushr v<squaresmid>.2d, v<squareslo>.2d, #33
    umlal v<squaresmid>.2d, v<ev>.2s, v<od>.2s
    usra v<squareshi>.2d, v<squaresmid>.2d, #31
    sli v<squareslo>.2d, v<squaresmid>.2d, #33
    // Each lane multiplies one 32-bit half by the single top digit.
    umull v<shortLow>.2d, v<ev>.2s, v<cap>.s[2]
    umull v<shortHigh>.2d, v<od>.2s, v<cap>.s[2]
    umull2 v<endLow>.2d, v<ev>.4s, v<cap>.s[2]
    umull2 v<endHigh>.2d, v<od>.4s, v<cap>.s[2]
    movi v<zero>.16b, #0
    ext v<off0>.16b, v<zero>.16b, v<shortHigh>.16b, #12
    ext v<off1>.16b, v<shortHigh>.16b, v<endHigh>.16b, #12
    umov x<u0>, v<shortLow>.d[0]
    umov x<u1>, v<shortLow>.d[1]
    umov x<u2>, v<endLow>.d[0]
    umov x<u3>, v<endLow>.d[1]
    umov x<v0>, v<off0>.d[0]
    umov x<v1>, v<off0>.d[1]
    umov x<v2>, v<off1>.d[0]
    umov x<v3>, v<off1>.d[1]
    adds x<cap0>, x<u0>, x<v0>
    adcs x<cap1>, x<u1>, x<v1>
    adcs x<cap2>, x<u2>, x<v2>
    adc x<cap3>, xzr, x<v3>
    // X = a0*a1 + W*a0*a2 + W^2*a1*a2.
    mul x<cross0>, x<a0>, x<a1>
    umulh x<h01>, x<a0>, x<a1>
    mul x<l02>, x<a0>, x<a2>
    umulh x<h02>, x<a0>, x<a2>
    mul x<l12>, x<a1>, x<a2>
    umulh x<h12>, x<a1>, x<a2>
    adds x<cross1>, x<l02>, x<h01>
    adcs x<cross2>, x<h02>, x<l12>
    adc x<cross3>, xzr, x<h12>
    adds x<cross2>, x<cross2>, x<cap0>
    adcs x<cross3>, x<cross3>, x<cap1>
    adcs x<cross4>, xzr, x<cap2>
    adc x<cross5>, xzr, x<cap3>
    umov x<product0>, v<squareslo>.d[0]
    umov x<diagonal>, v<squareshi>.d[0]
    adds x<product1>, x<diagonal>, x<cross0>, lsl #1
    umov x<diagonal>, v<squareslo>.d[1]
    extr x<twice>, x<cross1>, x<cross0>, #63
    adcs x<product2>, x<diagonal>, x<twice>
    umov x<diagonal>, v<squareshi>.d[1]
    extr x<twice>, x<cross2>, x<cross1>, #63
    adcs x<product3>, x<diagonal>, x<twice>
    mul x<diagonal>, x<a2>, x<a2>
    extr x<twice>, x<cross3>, x<cross2>, #63
    adcs x<product4>, x<diagonal>, x<twice>
    umulh x<diagonal>, x<a2>, x<a2>
    extr x<twice>, x<cross4>, x<cross3>, #63
    adcs x<product5>, x<diagonal>, x<twice>
    extr x<twice>, x<cross5>, x<cross4>, #63
    adc x<product6>, x<u3>, x<twice>
    // Keep bits 96..159 of J directly from the inverse setup.
    lsl x<shift>, x<product0>, #32
    extr x<inverse_word2>, x<product1>, x<product0>, #32
    extr x<inverse_word3>, x<product2>, x<product1>, #32
    add x<t1>, x<inverse_word3>, x<product0>
    sub x<inverse_word3>, x<t1>, x<shift>
    adds x<inv3>, x<product1>, x<shift>
    adcs x<inv4>, x<product2>, x<inverse_word2>
    adcs x<inverse_top>, x<product3>, x<inverse_word3>
    extr x<t0>, x<inv3>, x<product0>, #32
    extr x<t2>, x<inverse_top>, x<inv4>, #32
    lsr x<t3>, x<inverse_top>, #32
    sbcs x<quotient0>, x<t2>, x<t0>
    sbcs x<quotient1>, x<t3>, x<t1>
    sbcs x<quotient2>, xzr, x<t2>
    sbc x<quotient3>, xzr, x<t3>
    cmp x<t1>, x<shift>
    adcs x<product4>, x<product4>, x<quotient0>
    adcs x<product5>, x<product5>, x<quotient1>
    adcs x<product6>, x<product6>, x<quotient2>
    adc x<product7>, xzr, x<quotient3>
    asr x<sign_mask>, x<product7>, #63
    and x<masked_middle>, x<sign_mask>, #0xffffffff
    subs x<product4>, x<product4>, x<sign_mask>
    sbcs x<product5>, x<product5>, x<masked_middle>
    sbcs x<product6>, x<product6>, xzr
    sbc w<product7>, w<product7>, wzr
    stp x<product4>, x<product5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p224m2p96a1_montsqr, .-fe2p224m2p96a1_montsqr
.section .note.GNU-stack,"",%progbits
