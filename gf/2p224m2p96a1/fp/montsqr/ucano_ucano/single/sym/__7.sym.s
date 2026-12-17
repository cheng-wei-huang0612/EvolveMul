// @id: gf_sat64_2p224m2p96a1_fp_montsqr__7
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p224m2p96a1_fp_montsqr__6
// @sat64-recipe: nist-high224-ribbon-apart-double-rise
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
    umull v<squaresmid>.2d, v<ev>.2s, v<od>.2s
    usra v<squaresmid>.2d, v<squareslo>.2d, #33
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
    adds x<cross0>, x<cross0>, x<cross0>
    adcs x<cross1>, x<cross1>, x<cross1>
    adcs x<cross2>, x<cross2>, x<cross2>
    adcs x<cross3>, x<cross3>, x<cross3>
    adcs x<cross4>, x<cross4>, x<cross4>
    adc x<cross5>, x<cross5>, x<cross5>
    umov x<product0>, v<squareslo>.d[0]
    umov x<diagonal>, v<squareshi>.d[0]
    adds x<product1>, x<diagonal>, x<cross0>
    umov x<diagonal>, v<squareslo>.d[1]
    adcs x<product2>, x<diagonal>, x<cross1>
    umov x<diagonal>, v<squareshi>.d[1]
    adcs x<product3>, x<diagonal>, x<cross2>
    mul x<diagonal>, x<a2>, x<a2>
    adcs x<product4>, x<diagonal>, x<cross3>
    umulh x<diagonal>, x<a2>, x<a2>
    adcs x<product5>, x<diagonal>, x<cross4>
    adc x<product6>, x<u3>, x<cross5>
    // J = L*(1 + S^3 + S^6 - S^7) mod R, S = 2^32.
    // The low 96 bits equal L. Keep two adjacent windows of J.
    lsl x<k>, x<product0>, #32
    extr x<slice0>, x<product1>, x<product0>, #32
    extr x<slice1>, x<product2>, x<product1>, #32
    add x<slice1>, x<slice1>, x<product0>
    sub x<adjust>, x<slice1>, x<k>
    adds x<discard>, x<product1>, x<k>
    adcs x<j2>, x<product2>, x<slice0>
    adcs x<j3>, x<product3>, x<adjust>
    extr x<slice2>, x<j3>, x<j2>, #32
    lsr x<slice3>, x<j3>, #32
    // Add (J >> 160), subtract (J >> 32), and include the signed adjustment.
    adcs x<product4>, x<product4>, x<slice2>
    adcs x<product5>, x<product5>, x<slice3>
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, xzr, xzr
    cmp x<slice1>, x<k>
    sbcs x<product4>, x<product4>, x<slice0>
    sbcs x<product5>, x<product5>, x<slice1>
    sbcs x<product6>, x<product6>, x<slice2>
    sbc x<product7>, x<product7>, x<slice3>
    // Add p on underflow. The 2^224 contribution drops out after truncation.
    asr x<sign>, x<product7>, #63
    and x<short>, x<sign>, #0xffffffff
    subs x<product4>, x<product4>, x<sign>
    sbcs x<product5>, x<product5>, x<short>
    sbcs x<product6>, x<product6>, xzr
    sbc w<product7>, w<product7>, wzr
    stp x<product4>, x<product5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p224m2p96a1_montsqr, .-fe2p224m2p96a1_montsqr
.section .note.GNU-stack,"",%progbits
