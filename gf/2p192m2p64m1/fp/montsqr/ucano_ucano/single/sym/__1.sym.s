// @id: gf_sat64_2p192m2p64m1_fp_montsqr__1
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p192m2p64m1_fp_montsqr__0
// @sat64-recipe: nist-trio-vectorrow-double-partial
// @note: Three wide cross terms and a single carry sweep for the diagonal, P-192 Montgomery reduction.
// @sat64-frame: 0

// ABI: x0 = out, x1 = a. Each buffer holds 3 little-endian words.
// Coefficients are canonical modulo 2^192-2^64-1.
// R is 2^192. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p192m2p64m1_montsqr
.type fe2p192m2p64m1_montsqr, %function
fe2p192m2p64m1_montsqr:

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<a2>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<low>, [x1, #0] // @slothy:reads=[field_buffers]
    uzp1 v<ev>.4s, v<low>.4s, v<low>.4s
    uzp2 v<od>.4s, v<low>.4s, v<low>.4s
    // A square keeps bit 32 of LL. Only 31 carry bits remain in the middle sum.
    umull v<squareslo>.2d, v<ev>.2s, v<ev>.2s
    umull v<squareshi>.2d, v<od>.2s, v<od>.2s
    ushr v<squaresmid>.2d, v<squareslo>.2d, #33
    umlal v<squaresmid>.2d, v<ev>.2s, v<od>.2s
    usra v<squareshi>.2d, v<squaresmid>.2d, #31
    sli v<squareslo>.2d, v<squaresmid>.2d, #33
    // X = a0*a1 + W*a0*a2 + W^2*a1*a2.
    mul x<cross0>, x<a0>, x<a1>
    umulh x<h01>, x<a0>, x<a1>
    // The two long products with a2 share unpacked input lanes.
    ldr d<last>, [x1, #16] // @slothy:reads=[field_buffers]
    movi v<mask>.2d, #0xffffffff
    umull v<bot>.2d, v<ev>.2s, v<last>.s[0]
    umull v<top>.2d, v<od>.2s, v<last>.s[1]
    umull v<left>.2d, v<ev>.2s, v<last>.s[1]
    umull v<right>.2d, v<od>.2s, v<last>.s[0]
    usra v<left>.2d, v<bot>.2d, #32
    and v<mid>.16b, v<left>.16b, v<mask>.16b
    add v<right>.2d, v<right>.2d, v<mid>.2d
    usra v<top>.2d, v<left>.2d, #32
    usra v<top>.2d, v<right>.2d, #32
    sli v<bot>.2d, v<right>.2d, #32
    umov x<l02>, v<bot>.d[0]
    umov x<l12>, v<bot>.d[1]
    umov x<h02>, v<top>.d[0]
    umov x<h12>, v<top>.d[1]
    adds x<cross1>, x<l02>, x<h01>
    adcs x<cross2>, x<h02>, x<l12>
    adc x<cross3>, xzr, x<h12>
    adds x<cross0>, x<cross0>, x<cross0>
    adcs x<cross1>, x<cross1>, x<cross1>
    adcs x<cross2>, x<cross2>, x<cross2>
    adcs x<cross3>, x<cross3>, x<cross3>
    umov x<product0>, v<squareslo>.d[0]
    umov x<diagonal>, v<squareshi>.d[0]
    cset x<spillBit>, cs
    adds x<product1>, x<diagonal>, x<cross0>
    umov x<diagonal>, v<squareslo>.d[1]
    adcs x<product2>, x<diagonal>, x<cross1>
    umov x<diagonal>, v<squareshi>.d[1]
    adcs x<product3>, x<diagonal>, x<cross2>
    mul x<diagonal>, x<a2>, x<a2>
    adcs x<product4>, x<diagonal>, x<cross3>
    umulh x<diagonal>, x<a2>, x<a2>
    adc x<product5>, x<diagonal>, x<spillBit>
    // c = L/(1+W) mod R. A borrow enters the high half at c2.
    subs x<product1>, x<product1>, x<product0>
    sbcs x<product2>, x<product2>, x<product1>
    sbcs x<product0>, x<product0>, x<product2>
    // Switching from SBCS to ADCS biases this correction by W.
    adcs x<product1>, x<product1>, xzr
    adc x<product2>, x<product2>, xzr
    cmp x<product2>, #0
    adcs x<product3>, x<product3>, x<product0>
    adcs x<product4>, x<product4>, x<product1>
    adcs x<product5>, x<product5>, x<product2>
    // The flagged sum includes R-p. Undo this bias only below R.
    cset x<undo>, cc
    subs x<product3>, x<product3>, x<undo>
    sbcs x<product4>, x<product4>, x<undo>
    sbc x<product5>, x<product5>, xzr
    stp x<product3>, x<product4>, [x0, #0] // @slothy:writes=[field_buffers]
    str x<product5>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p192m2p64m1_montsqr, .-fe2p192m2p64m1_montsqr
.section .note.GNU-stack,"",%progbits
