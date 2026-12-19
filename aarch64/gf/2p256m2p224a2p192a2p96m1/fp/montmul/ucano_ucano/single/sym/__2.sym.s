// @id: gf_sat64_2p256m2p224a2p192a2p96m1_fp_montmul__2
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack, dotprod
// @parent: gf_sat64_2p256m2p224a2p192a2p96m1_fp_montmul__1
// @sat64-recipe: p256-segments-base-87
// @note: Fix only live values across natural product and cancellation boundaries
// @sat64-frame: 0
// @sat64-memory: bytes

// @region-live-gprs: x3, x4, x5, x6, x7
// @region-live-vectors: v16, v17, v18, v19, v20, v21, v22, v23, v24, v25
// Live bindings x3 = x<product0>, x4 = x<product1>, x5 = x<product2>, x6 = x<product3>, x7 = x<productCarry>, v16 = v<approx2>, v17 = v<approx3>, v18 = v<even0g0>, v19 = v<even1g0>, v20 = v<h1>, v21 = v<odd1>, v22 = v<right0>, v23 = v<right1>, v24 = v<view0g1>, v25 = v<view1g1>
// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^256-2^224+2^192+2^96-1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p256m2p224a2p192a2p96m1_montmul
.type fe2p256m2p224a2p192a2p96m1_montmul, %function
fe2p256m2p224a2p192a2p96m1_montmul:

// Fix only live values across natural product and cancellation boundaries
slothy_zone0_begin:
    // UDOT gives h=floor(conv(top bytes)/2^15).
    // Each exact column is projected as C[i]-h[i]*2^63+h[i-1]*2^31.
    // The shifts cancel across neighbors. At most 12 products contribute,
    // so 12*511*2^48+2^63+24*2^31 is below 2^64.
    movi v<zero>.16b, #0
    ldr q<left0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<left1>, [x1, #16] // @slothy:reads=[field_buffers]
    uzp2 v<lefthigh0>.8h, v<left0>.8h, v<left1>.8h
    uzp2 v<lefttop>.16b, v<lefthigh0>.16b, v<zero>.16b
    ldr q22, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q23, [x2, #16] // @slothy:reads=[field_buffers]
    uzp2 v<righthigh0>.8h, v22.8h, v23.8h
    uzp2 v<righttop>.16b, v<righthigh0>.16b, v<zero>.16b
    ldr q<pick0>, .Lpick0
    tbl v<set0>.16b, {v<righttop>.16b}, v<pick0>.16b
    movi v<approx0>.16b, #0
    udot v<approx0>.4s, v<set0>.16b, v<lefttop>.4b[0]
    movi v<approx1>.16b, #0
    udot v<approx1>.4s, v<set0>.16b, v<lefttop>.4b[1]
    ldr q<pick1>, .Lpick1
    tbl v<set1>.16b, {v<righttop>.16b}, v<pick1>.16b
    udot v<approx1>.4s, v<set1>.16b, v<lefttop>.4b[0]
    movi v16.16b, #0
    udot v16.4s, v<set1>.16b, v<lefttop>.4b[1]
    ldr q<pick2>, .Lpick2
    tbl v<set2>.16b, {v<righttop>.16b}, v<pick2>.16b
    udot v16.4s, v<set2>.16b, v<lefttop>.4b[0]
    movi v17.16b, #0
    udot v17.4s, v<set2>.16b, v<lefttop>.4b[1]
    uzp1 v18.4s, v<left0>.4s, v<left1>.4s
    uzp2 v19.4s, v<left0>.4s, v<left1>.4s
    // Project columns 0 through 3.
    ushr v<h0>.4s, v<approx0>.4s, #15
    ext v<prev>.16b, v<zero>.16b, v<h0>.16b, #12
    shl v<even0>.2d, v<prev>.2d, #31
    umull v<raw>.2d, v18.2s, v22.s[0]
    ext v<view1g0>.16b, v<zero>.16b, v19.16b, #4
    umlal2 v<raw>.2d, v<view1g0>.4s, v22.s[1]
    ext v<view0g0>.16b, v<zero>.16b, v18.16b, #4
    umlal2 v<raw>.2d, v<view0g0>.4s, v22.s[2]
    add v<even0>.2d, v<even0>.2d, v<raw>.2d
    shl v<odd0>.2d, v<h0>.2d, #31
    umull v<raw>.2d, v19.2s, v22.s[0]
    umlal v<raw>.2d, v18.2s, v22.s[1]
    umlal2 v<raw>.2d, v<view1g0>.4s, v22.s[2]
    umlal2 v<raw>.2d, v<view0g0>.4s, v22.s[3]
    add v<odd0>.2d, v<odd0>.2d, v<raw>.2d
    ext v<shifted>.16b, v<zero>.16b, v<odd0>.16b, #12
    umov x<evenLo>, v<even0>.d[0]
    umov x<evenHi>, v<even0>.d[1]
    umov x<oddLo>, v<shifted>.d[0]
    umov x<oddHi>, v<shifted>.d[1]
    adds x3, x<evenLo>, x<oddLo>
    adcs x4, x<evenHi>, x<oddHi>
    // Project columns 4 through 7.
    ushr v20.4s, v<approx1>.4s, #15
    ext v<prev>.16b, v<h0>.16b, v20.16b, #12
    shl v<even1>.2d, v<prev>.2d, #31
    umull2 v<raw>.2d, v18.4s, v22.s[0]
    ext v25.16b, v19.16b, v<zero>.16b, #4
    umlal v<raw>.2d, v25.2s, v22.s[1]
    ext v24.16b, v18.16b, v<zero>.16b, #4
    umlal v<raw>.2d, v24.2s, v22.s[2]
    umlal v<raw>.2d, v19.2s, v22.s[3]
    umlal v<raw>.2d, v18.2s, v23.s[0]
    umlal2 v<raw>.2d, v<view1g0>.4s, v23.s[1]
    umlal2 v<raw>.2d, v<view0g0>.4s, v23.s[2]
    add v<even1>.2d, v<even1>.2d, v<raw>.2d
    shl v21.2d, v20.2d, #31
    umull2 v<raw>.2d, v19.4s, v22.s[0]
    umlal2 v<raw>.2d, v18.4s, v22.s[1]
    umlal v<raw>.2d, v25.2s, v22.s[2]
    umlal v<raw>.2d, v24.2s, v22.s[3]
    umlal v<raw>.2d, v19.2s, v23.s[0]
    umlal v<raw>.2d, v18.2s, v23.s[1]
    umlal2 v<raw>.2d, v<view1g0>.4s, v23.s[2]
    umlal2 v<raw>.2d, v<view0g0>.4s, v23.s[3]
    add v21.2d, v21.2d, v<raw>.2d
    ext v<shifted>.16b, v<odd0>.16b, v21.16b, #12
    umov x<evenLo>, v<even1>.d[0]
    umov x<evenHi>, v<even1>.d[1]
    umov x<oddLo>, v<shifted>.d[0]
    umov x<oddHi>, v<shifted>.d[1]
    adcs x5, x<evenLo>, x<oddLo>
    adcs x6, x<evenHi>, x<oddHi>
    // Save the product carry so low-half REDC can start before the upper sweep.
    cset x7, cs
slothy_zone0_end:

slothy_zone1_begin:
    // Cancel words 0 and 1 as one base-2^128 digit.
    lsl x<lo>, x3, #32
    adds x<q1>, x4, x<lo>
    extr x<mid>, x<q1>, x3, #32
    lsr x<top>, x<q1>, #32
    adcs x<d0>, x<mid>, xzr
    adc x<d1>, x<top>, xzr
    subs x<r1>, x3, x<lo>
    sbcs x3, x3, x<mid>
    sbc x4, x<q1>, x<top>
    adds x<r1>, x<r1>, x<d1>
    adcs x3, x3, x<q1>
    adc x4, x4, xzr
    adds x5, x5, x<d0>
    adcs x6, x6, x<r1>
    adcs x3, x3, xzr
    adc x4, x4, xzr
    // Cancel words 2 and 3 as one base-2^128 digit.
    lsl x<lo>, x5, #32
    adds x<q1>, x6, x<lo>
    extr x<mid>, x<q1>, x5, #32
    lsr x<top>, x<q1>, #32
    adcs x<d0>, x<mid>, xzr
    adc x<d1>, x<top>, xzr
    subs x<r1>, x5, x<lo>
    sbcs x5, x5, x<mid>
    sbc x6, x<q1>, x<top>
    adds x<r1>, x<r1>, x<d1>
    adcs x5, x5, x<q1>
    adc x6, x6, xzr
    adds x3, x3, x<d0>
    adcs x4, x4, x<r1>
    adcs x5, x5, xzr
    adc x6, x6, xzr
    // Project columns 8 through 11.
    ushr v<h2>.4s, v16.4s, #15
    ext v<prev>.16b, v20.16b, v<h2>.16b, #12
    shl v<even2>.2d, v<prev>.2d, #31
    umull2 v<raw>.2d, v25.4s, v22.s[1]
    umlal2 v<raw>.2d, v24.4s, v22.s[2]
    umlal2 v<raw>.2d, v19.4s, v22.s[3]
    umlal2 v<raw>.2d, v18.4s, v23.s[0]
    umlal v<raw>.2d, v25.2s, v23.s[1]
    umlal v<raw>.2d, v24.2s, v23.s[2]
    umlal v<raw>.2d, v19.2s, v23.s[3]
    add v<even2>.2d, v<even2>.2d, v<raw>.2d
    shl v<odd2>.2d, v<h2>.2d, #31
    umull2 v<raw>.2d, v25.4s, v22.s[2]
    umlal2 v<raw>.2d, v24.4s, v22.s[3]
    umlal2 v<raw>.2d, v19.4s, v23.s[0]
    umlal2 v<raw>.2d, v18.4s, v23.s[1]
    umlal v<raw>.2d, v25.2s, v23.s[2]
    umlal v<raw>.2d, v24.2s, v23.s[3]
    add v<odd2>.2d, v<odd2>.2d, v<raw>.2d
    ext v<shifted>.16b, v21.16b, v<odd2>.16b, #12
    umov x<evenLo>, v<even2>.d[0]
    umov x<evenHi>, v<even2>.d[1]
    umov x<oddLo>, v<shifted>.d[0]
    umov x<oddHi>, v<shifted>.d[1]
    cmp x7, #1
    adcs x<product4>, x<evenLo>, x<oddLo>
    adcs x<product5>, x<evenHi>, x<oddHi>
    // Project columns 12 through 15.
    ushr v<h3>.4s, v17.4s, #15
    ext v<prev>.16b, v<h2>.16b, v<h3>.16b, #12
    shl v<even3>.2d, v<prev>.2d, #31
    umull2 v<raw>.2d, v25.4s, v23.s[1]
    umlal2 v<raw>.2d, v24.4s, v23.s[2]
    umlal2 v<raw>.2d, v19.4s, v23.s[3]
    add v<even3>.2d, v<even3>.2d, v<raw>.2d
    shl v<odd3>.2d, v<h3>.2d, #31
    umull2 v<raw>.2d, v25.4s, v23.s[2]
    umlal2 v<raw>.2d, v24.4s, v23.s[3]
    add v<odd3>.2d, v<odd3>.2d, v<raw>.2d
    ext v<shifted>.16b, v<odd2>.16b, v<odd3>.16b, #12
    umov x<evenLo>, v<even3>.d[0]
    umov x<evenHi>, v<even3>.d[1]
    umov x<oddLo>, v<shifted>.d[0]
    umov x<oddHi>, v<shifted>.d[1]
    adcs x<product6>, x<evenLo>, x<oddLo>
    adc x<product7>, x<evenHi>, x<oddHi>
    adds x<product4>, x<product4>, x3
    adcs x<product5>, x<product5>, x4
    adcs x<product6>, x<product6>, x5
    adcs x<product7>, x<product7>, x6
    cset x<carry>, cs
    // Include the carry above R when testing the subtraction.
    mov x<mod0>, #0xffffffffffffffff
    mov x<mod1>, #0xffffffff
    mov x<mod2>, #0xffffffff00000001
    subs x<diff0>, x<product4>, x<mod0>
    sbcs x<diff1>, x<product5>, x<mod1>
    sbcs x<diff2>, x<product6>, xzr
    sbcs x<diff3>, x<product7>, x<mod2>
    sbcs x<borrow>, x<carry>, xzr
    csel x<product4>, x<diff0>, x<product4>, cs
    csel x<product5>, x<diff1>, x<product5>, cs
    csel x<product6>, x<diff2>, x<product6>, cs
    csel x<product7>, x<diff3>, x<product7>, cs
    stp x<product4>, x<product5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone1_end:

    ret
.size fe2p256m2p224a2p192a2p96m1_montmul, .-fe2p256m2p224a2p192a2p96m1_montmul
.section .rodata
.p2align 4
.Lpick0:
    .word 4294967040, 4294901761, 4278190338, 66051
.Lpick1:
    .word 16909060, 33752069, 50595078, 67438087
.Lpick2:
    .word 84281343, 101187583, 134217727, 4294967295
.section .note.GNU-stack,"",%progbits
