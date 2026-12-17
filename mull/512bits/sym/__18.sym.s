// @id: mull_512bits__18
// @tags: radix32, scalar, neon, dotprod, exact-overflow-recovery
// @parent: mull_512bits__17
// @note: Independently accumulate full-word products before adding a coarse correction.
//
// x0 = out[16], x1 = a[8], x2 = b[8]. Disjoint, eight-byte aligned.
// Set B=2^32, Q=B^2 and C to the convolution of sixteen unsigned words.
// Let U multiply the top bytes of those words and h[i]=U[i]>>15.
// Set h[-1]=h[31]=C[31]=0. The columns P[i]=C[i]-h[i]*Q/2+h[i-1]*B/2
// have exactly the same weighted sum as C. The corrections telescope.
// Each product loses less than 511*2^48 before the estimate. Thus
// 0<=P[i]<16*511*2^48+Q/2+32*B/2<Q and P[31]<B.
// All exact accumulations may wrap modulo Q. A packed adjacent pair
// of estimates shifted left by 31 forms the initial correction.
// The even and shifted odd columns add with one final carry chain.
// Preserve 4 GPRs and 6 D registers in an 80-byte frame.
// The output holds complete projected pairs before the scalar stripe.
// Raw partial products and projected columns combine modulo 2^64.
// An independent UMULL starts each of the selected early columns.
// Each selected vector accumulator starts with UMULL. A two-lane
// sum introduces the corresponding packed offsets modulo 2^64.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp d8, d9, [sp, #32]
    stp d10, d11, [sp, #48]
    stp d12, d13, [sp, #64]
slothy_zone0_begin:
    // Gather the most significant byte from each of the sixteen words.
    ldp q<a0>, q<a1>, [x1, #0]
    uzp2 v<ah0>.8h, v<a0>.8h, v<a1>.8h
    ldp q<a2>, q<a3>, [x1, #32]
    uzp2 v<ah1>.8h, v<a2>.8h, v<a3>.8h
    uzp2 v<atop>.16b, v<ah0>.16b, v<ah1>.16b
    ldp q<b0>, q<b1>, [x2, #0]
    uzp2 v<bh0>.8h, v<b0>.8h, v<b1>.8h
    ldp q<b2>, q<b3>, [x2, #32]
    uzp2 v<bh1>.8h, v<b2>.8h, v<b3>.8h
    uzp2 v<btop>.16b, v<bh0>.16b, v<bh1>.16b
    ldr q<pick0>, .Lpick0
    tbl v<bytes0>.16b, {v<btop>.16b}, v<pick0>.16b
    movi v<approx0>.16b, #0
    udot v<approx0>.4s, v<bytes0>.16b, v<atop>.4b[0]
    movi v<approx1>.16b, #0
    udot v<approx1>.4s, v<bytes0>.16b, v<atop>.4b[1]
    movi v<approx2>.16b, #0
    udot v<approx2>.4s, v<bytes0>.16b, v<atop>.4b[2]
    movi v<approx3>.16b, #0
    udot v<approx3>.4s, v<bytes0>.16b, v<atop>.4b[3]
    ldr q<pick1>, .Lpick1
    tbl v<bytes1>.16b, {v<btop>.16b}, v<pick1>.16b
    udot v<approx1>.4s, v<bytes1>.16b, v<atop>.4b[0]
    udot v<approx2>.4s, v<bytes1>.16b, v<atop>.4b[1]
    udot v<approx3>.4s, v<bytes1>.16b, v<atop>.4b[2]
    movi v<approx4>.16b, #0
    udot v<approx4>.4s, v<bytes1>.16b, v<atop>.4b[3]
    ldr q<pick2>, .Lpick2
    tbl v<bytes2>.16b, {v<btop>.16b}, v<pick2>.16b
    udot v<approx2>.4s, v<bytes2>.16b, v<atop>.4b[0]
    udot v<approx3>.4s, v<bytes2>.16b, v<atop>.4b[1]
    udot v<approx4>.4s, v<bytes2>.16b, v<atop>.4b[2]
    movi v<approx5>.16b, #0
    udot v<approx5>.4s, v<bytes2>.16b, v<atop>.4b[3]
    ldr q<pick3>, .Lpick3
    tbl v<bytes3>.16b, {v<btop>.16b}, v<pick3>.16b
    udot v<approx3>.4s, v<bytes3>.16b, v<atop>.4b[0]
    udot v<approx4>.4s, v<bytes3>.16b, v<atop>.4b[1]
    udot v<approx5>.4s, v<bytes3>.16b, v<atop>.4b[2]
    movi v<approx6>.16b, #0
    udot v<approx6>.4s, v<bytes3>.16b, v<atop>.4b[3]
    ldr q<pick4>, .Lpick4
    tbl v<bytes4>.16b, {v<btop>.16b}, v<pick4>.16b
    udot v<approx4>.4s, v<bytes4>.16b, v<atop>.4b[0]
    udot v<approx5>.4s, v<bytes4>.16b, v<atop>.4b[1]
    udot v<approx6>.4s, v<bytes4>.16b, v<atop>.4b[2]
    movi v<approx7>.16b, #0
    udot v<approx7>.4s, v<bytes4>.16b, v<atop>.4b[3]
    // The deinterleaved vectors supply two columns with distance two.
    movi v<zero>.16b, #0
    uzp1 v<a0g0>.4s, v<a0>.4s, v<a1>.4s
    uzp2 v<a1g0>.4s, v<a0>.4s, v<a1>.4s
    uzp1 v<a0g1>.4s, v<a2>.4s, v<a3>.4s
    uzp2 v<a1g1>.4s, v<a2>.4s, v<a3>.4s
    // Columns 0 through 3. Seed both parities before exact products.
    ushr v<h0>.4s, v<approx0>.4s, #15
    ext v<prev>.16b, v<zero>.16b, v<h0>.16b, #12
    shl v<even0>.2d, v<prev>.2d, #31
    shl v<odd0>.2d, v<h0>.2d, #31
    stp q<even0>, q<odd0>, [x0, #96] // @slothy:writes=[m0]
    ldp x<p0>, x<p2>, [x0, #96] // @slothy:reads=[m0] @slothy:writes=[m1]
    ldp x<p1>, x<p3>, [x0, #112] // @slothy:reads=[m0] @slothy:writes=[m2]
    ldp w<sa0>, w<sa1>, [x1, #0]
    ldp w<sb0>, w<sb1>, [x2, #0]
    umull x<scalar0>, w<sa0>, w<sb0>
    add x<p0>, x<p0>, x<scalar0>
    umull x<scalar1>, w<sa0>, w<sb1>
    umaddl x<scalar1>, w<sa1>, w<sb0>, x<scalar1>
    add x<p1>, x<p1>, x<scalar1>
    lsl x<mid>, x<p1>, #32
    adds x<out0>, x<p0>, x<mid>
    ldp w<sb2>, w<sb3>, [x2, #8]
    umull x<scalar2>, w<sa0>, w<sb2>
    umaddl x<scalar2>, w<sa1>, w<sb1>, x<scalar2>
    ldp w<sa2>, w<sa3>, [x1, #8]
    umaddl x<scalar2>, w<sa2>, w<sb0>, x<scalar2>
    add x<p2>, x<p2>, x<scalar2>
    umull x<scalar3>, w<sa0>, w<sb3>
    umaddl x<scalar3>, w<sa1>, w<sb2>, x<scalar3>
    umaddl x<scalar3>, w<sa2>, w<sb1>, x<scalar3>
    umaddl x<scalar3>, w<sa3>, w<sb0>, x<scalar3>
    add x<p3>, x<p3>, x<scalar3>
    extr x<mid>, x<p3>, x<p1>, #32
    adcs x<out1>, x<p2>, x<mid>
    stp x<out0>, x<out1>, [x0, #0]
    // Columns 4 through 7. Seed both parities before exact products.
    ushr v<h1>.4s, v<approx1>.4s, #15
    ext v<prev>.16b, v<h0>.16b, v<h1>.16b, #12
    shl v<even1>.2d, v<prev>.2d, #31
    shl v<odd1>.2d, v<h1>.2d, #31
    ext v<stag0g0>.16b, v<zero>.16b, v<a0g0>.16b, #12
    umull v<wide2>.2d, v<stag0g0>.2s, v<b1>.s[2]
    add v<even1>.2d, v<even1>.2d, v<wide2>.2d
    ext v<stag1g0>.16b, v<zero>.16b, v<a1g0>.16b, #12
    umull v<wide3>.2d, v<stag1g0>.2s, v<b1>.s[2]
    umlal v<wide3>.2d, v<stag0g0>.2s, v<b1>.s[3]
    add v<odd1>.2d, v<odd1>.2d, v<wide3>.2d
    stp q<even1>, q<odd1>, [x0, #64] // @slothy:writes=[m3]
    ldp x<p4>, x<p6>, [x0, #64] // @slothy:reads=[m3] @slothy:writes=[m4]
    ldp x<p5>, x<p7>, [x0, #80] // @slothy:reads=[m3] @slothy:writes=[m5]
    ldp w<sb4>, w<sb5>, [x2, #16]
    umull x<scalar4>, w<sa0>, w<sb4>
    umaddl x<scalar4>, w<sa1>, w<sb3>, x<scalar4>
    umaddl x<scalar4>, w<sa2>, w<sb2>, x<scalar4>
    umaddl x<scalar4>, w<sa3>, w<sb1>, x<scalar4>
    ldp w<sa4>, w<sa5>, [x1, #16]
    umaddl x<scalar4>, w<sa4>, w<sb0>, x<scalar4>
    add x<p4>, x<p4>, x<scalar4>
    umull x<scalar5>, w<sa0>, w<sb5>
    umaddl x<scalar5>, w<sa1>, w<sb4>, x<scalar5>
    umaddl x<scalar5>, w<sa2>, w<sb3>, x<scalar5>
    umaddl x<scalar5>, w<sa3>, w<sb2>, x<scalar5>
    umaddl x<scalar5>, w<sa4>, w<sb1>, x<scalar5>
    umaddl x<scalar5>, w<sa5>, w<sb0>, x<scalar5>
    add x<p5>, x<p5>, x<scalar5>
    extr x<mid>, x<p5>, x<p3>, #32
    adcs x<out2>, x<p4>, x<mid>
    umaddl x<p6>, w<sa1>, w<sb5>, x<p6>
    umaddl x<p6>, w<sa2>, w<sb4>, x<p6>
    umaddl x<p6>, w<sa3>, w<sb3>, x<p6>
    umaddl x<p6>, w<sa4>, w<sb2>, x<p6>
    umaddl x<p6>, w<sa5>, w<sb1>, x<p6>
    ldp w<sa6>, w<sa7>, [x1, #24]
    umaddl x<p6>, w<sa6>, w<sb0>, x<p6>
    umaddl x<p7>, w<sa2>, w<sb5>, x<p7>
    umaddl x<p7>, w<sa3>, w<sb4>, x<p7>
    umaddl x<p7>, w<sa4>, w<sb3>, x<p7>
    umaddl x<p7>, w<sa5>, w<sb2>, x<p7>
    umaddl x<p7>, w<sa6>, w<sb1>, x<p7>
    umaddl x<p7>, w<sa7>, w<sb0>, x<p7>
    extr x<mid>, x<p7>, x<p5>, #32
    adcs x<out3>, x<p6>, x<mid>
    stp x<out2>, x<out3>, [x0, #16]
    // Columns 8 through 11. Seed both parities before exact products.
    ushr v<h2>.4s, v<approx2>.4s, #15
    ext v<prev>.16b, v<h1>.16b, v<h2>.16b, #12
    shl v<even2>.2d, v<prev>.2d, #31
    shl v<odd2>.2d, v<h2>.2d, #31
    umull2 v<wide4>.2d, v<stag0g0>.4s, v<b1>.s[2]
    umlal v<wide4>.2d, v<a1g0>.2s, v<b1>.s[3]
    umlal v<wide4>.2d, v<a0g0>.2s, v<b2>.s[0]
    umlal v<wide4>.2d, v<stag1g0>.2s, v<b2>.s[1]
    umlal v<wide4>.2d, v<stag0g0>.2s, v<b2>.s[2]
    add v<even2>.2d, v<even2>.2d, v<wide4>.2d
    umull2 v<wide5>.2d, v<stag1g0>.4s, v<b1>.s[2]
    umlal2 v<wide5>.2d, v<stag0g0>.4s, v<b1>.s[3]
    umlal v<wide5>.2d, v<a1g0>.2s, v<b2>.s[0]
    umlal v<wide5>.2d, v<a0g0>.2s, v<b2>.s[1]
    umlal v<wide5>.2d, v<stag1g0>.2s, v<b2>.s[2]
    umlal v<wide5>.2d, v<stag0g0>.2s, v<b2>.s[3]
    add v<odd2>.2d, v<odd2>.2d, v<wide5>.2d
    stp q<even2>, q<odd2>, [x0, #32] // @slothy:writes=[m6]
    ldp x<p8>, x<p10>, [x0, #32] // @slothy:reads=[m6] @slothy:writes=[m7]
    ldp x<p9>, x<p11>, [x0, #48] // @slothy:reads=[m6] @slothy:writes=[m8]
    umaddl x<p8>, w<sa3>, w<sb5>, x<p8>
    umaddl x<p8>, w<sa4>, w<sb4>, x<p8>
    umaddl x<p8>, w<sa5>, w<sb3>, x<p8>
    umaddl x<p8>, w<sa6>, w<sb2>, x<p8>
    umaddl x<p8>, w<sa7>, w<sb1>, x<p8>
    ldp w<sa8>, w<sa9>, [x1, #32]
    umaddl x<p8>, w<sa8>, w<sb0>, x<p8>
    umaddl x<p9>, w<sa4>, w<sb5>, x<p9>
    umaddl x<p9>, w<sa5>, w<sb4>, x<p9>
    umaddl x<p9>, w<sa6>, w<sb3>, x<p9>
    umaddl x<p9>, w<sa7>, w<sb2>, x<p9>
    umaddl x<p9>, w<sa8>, w<sb1>, x<p9>
    umaddl x<p9>, w<sa9>, w<sb0>, x<p9>
    extr x<mid>, x<p9>, x<p7>, #32
    adcs x<out4>, x<p8>, x<mid>
    umaddl x<p10>, w<sa5>, w<sb5>, x<p10>
    umaddl x<p10>, w<sa6>, w<sb4>, x<p10>
    umaddl x<p10>, w<sa7>, w<sb3>, x<p10>
    umaddl x<p10>, w<sa8>, w<sb2>, x<p10>
    umaddl x<p10>, w<sa9>, w<sb1>, x<p10>
    ldp w<sa10>, w<sa11>, [x1, #40]
    umaddl x<p10>, w<sa10>, w<sb0>, x<p10>
    umaddl x<p11>, w<sa6>, w<sb5>, x<p11>
    umaddl x<p11>, w<sa7>, w<sb4>, x<p11>
    umaddl x<p11>, w<sa8>, w<sb3>, x<p11>
    umaddl x<p11>, w<sa9>, w<sb2>, x<p11>
    umaddl x<p11>, w<sa10>, w<sb1>, x<p11>
    umaddl x<p11>, w<sa11>, w<sb0>, x<p11>
    extr x<mid>, x<p11>, x<p9>, #32
    adcs x<out5>, x<p10>, x<mid>
    stp x<out4>, x<out5>, [x0, #32] // @slothy:reads=[m7]
    // Columns 12 through 15. Seed both parities before exact products.
    ushr v<h3>.4s, v<approx3>.4s, #15
    ext v<prev>.16b, v<h2>.16b, v<h3>.16b, #12
    shl v<even3>.2d, v<prev>.2d, #31
    shl v<odd3>.2d, v<h3>.2d, #31
    ext v<stag0g1>.16b, v<a0g0>.16b, v<a0g1>.16b, #12
    umull v<wide6>.2d, v<stag0g1>.2s, v<b1>.s[2]
    umlal2 v<wide6>.2d, v<a1g0>.4s, v<b1>.s[3]
    umlal2 v<wide6>.2d, v<a0g0>.4s, v<b2>.s[0]
    umlal2 v<wide6>.2d, v<stag1g0>.4s, v<b2>.s[1]
    umlal2 v<wide6>.2d, v<stag0g0>.4s, v<b2>.s[2]
    umlal v<wide6>.2d, v<a1g0>.2s, v<b2>.s[3]
    umlal v<wide6>.2d, v<a0g0>.2s, v<b3>.s[0]
    umlal v<wide6>.2d, v<stag1g0>.2s, v<b3>.s[1]
    umlal v<wide6>.2d, v<stag0g0>.2s, v<b3>.s[2]
    add v<even3>.2d, v<even3>.2d, v<wide6>.2d
    ext v<stag1g1>.16b, v<a1g0>.16b, v<a1g1>.16b, #12
    umull v<wide7>.2d, v<stag1g1>.2s, v<b1>.s[2]
    umlal v<wide7>.2d, v<stag0g1>.2s, v<b1>.s[3]
    umlal2 v<wide7>.2d, v<a1g0>.4s, v<b2>.s[0]
    umlal2 v<wide7>.2d, v<a0g0>.4s, v<b2>.s[1]
    umlal2 v<wide7>.2d, v<stag1g0>.4s, v<b2>.s[2]
    umlal2 v<wide7>.2d, v<stag0g0>.4s, v<b2>.s[3]
    umlal v<wide7>.2d, v<a1g0>.2s, v<b3>.s[0]
    umlal v<wide7>.2d, v<a0g0>.2s, v<b3>.s[1]
    umlal v<wide7>.2d, v<stag1g0>.2s, v<b3>.s[2]
    umlal v<wide7>.2d, v<stag0g0>.2s, v<b3>.s[3]
    add v<odd3>.2d, v<odd3>.2d, v<wide7>.2d
    stp q<even3>, q<odd3>, [x0, #96] // @slothy:reads=[m1,m2] @slothy:writes=[m9]
    ldp x<p12>, x<p14>, [x0, #96] // @slothy:reads=[m9] @slothy:writes=[m10]
    ldp x<p13>, x<p15>, [x0, #112] // @slothy:reads=[m9] @slothy:writes=[m11]
    umaddl x<p12>, w<sa7>, w<sb5>, x<p12>
    umaddl x<p12>, w<sa8>, w<sb4>, x<p12>
    umaddl x<p12>, w<sa9>, w<sb3>, x<p12>
    umaddl x<p12>, w<sa10>, w<sb2>, x<p12>
    umaddl x<p12>, w<sa11>, w<sb1>, x<p12>
    ldp w<sa12>, w<sa13>, [x1, #48]
    umaddl x<p12>, w<sa12>, w<sb0>, x<p12>
    umaddl x<p13>, w<sa8>, w<sb5>, x<p13>
    umaddl x<p13>, w<sa9>, w<sb4>, x<p13>
    umaddl x<p13>, w<sa10>, w<sb3>, x<p13>
    umaddl x<p13>, w<sa11>, w<sb2>, x<p13>
    umaddl x<p13>, w<sa12>, w<sb1>, x<p13>
    umaddl x<p13>, w<sa13>, w<sb0>, x<p13>
    extr x<mid>, x<p13>, x<p11>, #32
    adcs x<out6>, x<p12>, x<mid>
    umaddl x<p14>, w<sa9>, w<sb5>, x<p14>
    umaddl x<p14>, w<sa10>, w<sb4>, x<p14>
    umaddl x<p14>, w<sa11>, w<sb3>, x<p14>
    umaddl x<p14>, w<sa12>, w<sb2>, x<p14>
    umaddl x<p14>, w<sa13>, w<sb1>, x<p14>
    ldp w<sa14>, w<sa15>, [x1, #56]
    umaddl x<p14>, w<sa14>, w<sb0>, x<p14>
    umaddl x<p15>, w<sa10>, w<sb5>, x<p15>
    umaddl x<p15>, w<sa11>, w<sb4>, x<p15>
    umaddl x<p15>, w<sa12>, w<sb3>, x<p15>
    umaddl x<p15>, w<sa13>, w<sb2>, x<p15>
    umaddl x<p15>, w<sa14>, w<sb1>, x<p15>
    umaddl x<p15>, w<sa15>, w<sb0>, x<p15>
    extr x<mid>, x<p15>, x<p13>, #32
    adcs x<out7>, x<p14>, x<mid>
    stp x<out6>, x<out7>, [x0, #48] // @slothy:reads=[m8]
    // Columns 16 through 19. Seed both parities before exact products.
    ushr v<h4>.4s, v<approx4>.4s, #15
    ext v<prev>.16b, v<h3>.16b, v<h4>.16b, #12
    shl v<even4>.2d, v<prev>.2d, #31
    shl v<odd4>.2d, v<h4>.2d, #31
    umull2 v<wide8>.2d, v<stag0g1>.4s, v<b1>.s[2]
    umlal v<wide8>.2d, v<a1g1>.2s, v<b1>.s[3]
    umlal v<wide8>.2d, v<a0g1>.2s, v<b2>.s[0]
    umlal v<wide8>.2d, v<stag1g1>.2s, v<b2>.s[1]
    umlal v<wide8>.2d, v<stag0g1>.2s, v<b2>.s[2]
    umlal2 v<wide8>.2d, v<a1g0>.4s, v<b2>.s[3]
    umlal2 v<wide8>.2d, v<a0g0>.4s, v<b3>.s[0]
    umlal2 v<wide8>.2d, v<stag1g0>.4s, v<b3>.s[1]
    umlal2 v<wide8>.2d, v<stag0g0>.4s, v<b3>.s[2]
    umlal v<wide8>.2d, v<a1g0>.2s, v<b3>.s[3]
    add v<even4>.2d, v<even4>.2d, v<wide8>.2d
    umull2 v<wide9>.2d, v<stag1g1>.4s, v<b1>.s[2]
    umlal2 v<wide9>.2d, v<stag0g1>.4s, v<b1>.s[3]
    umlal v<wide9>.2d, v<a1g1>.2s, v<b2>.s[0]
    umlal v<wide9>.2d, v<a0g1>.2s, v<b2>.s[1]
    umlal v<wide9>.2d, v<stag1g1>.2s, v<b2>.s[2]
    umlal v<wide9>.2d, v<stag0g1>.2s, v<b2>.s[3]
    umlal2 v<wide9>.2d, v<a1g0>.4s, v<b3>.s[0]
    umlal2 v<wide9>.2d, v<a0g0>.4s, v<b3>.s[1]
    umlal2 v<wide9>.2d, v<stag1g0>.4s, v<b3>.s[2]
    umlal2 v<wide9>.2d, v<stag0g0>.4s, v<b3>.s[3]
    add v<odd4>.2d, v<odd4>.2d, v<wide9>.2d
    stp q<even4>, q<odd4>, [x0, #64] // @slothy:reads=[m4,m5] @slothy:writes=[m12]
    ldp x<p16>, x<p18>, [x0, #64] // @slothy:reads=[m12] @slothy:writes=[m13]
    ldp x<p17>, x<p19>, [x0, #80] // @slothy:reads=[m12] @slothy:writes=[m14]
    umaddl x<p16>, w<sa11>, w<sb5>, x<p16>
    umaddl x<p16>, w<sa12>, w<sb4>, x<p16>
    umaddl x<p16>, w<sa13>, w<sb3>, x<p16>
    umaddl x<p16>, w<sa14>, w<sb2>, x<p16>
    umaddl x<p16>, w<sa15>, w<sb1>, x<p16>
    umaddl x<p17>, w<sa12>, w<sb5>, x<p17>
    umaddl x<p17>, w<sa13>, w<sb4>, x<p17>
    umaddl x<p17>, w<sa14>, w<sb3>, x<p17>
    umaddl x<p17>, w<sa15>, w<sb2>, x<p17>
    extr x<mid>, x<p17>, x<p15>, #32
    adcs x<out8>, x<p16>, x<mid>
    umaddl x<p18>, w<sa13>, w<sb5>, x<p18>
    umaddl x<p18>, w<sa14>, w<sb4>, x<p18>
    umaddl x<p18>, w<sa15>, w<sb3>, x<p18>
    umaddl x<p19>, w<sa14>, w<sb5>, x<p19>
    umaddl x<p19>, w<sa15>, w<sb4>, x<p19>
    extr x<mid>, x<p19>, x<p17>, #32
    adcs x<out9>, x<p18>, x<mid>
    stp x<out8>, x<out9>, [x0, #64] // @slothy:reads=[m13]
    // Columns 20 through 23. Seed both parities before exact products.
    ushr v<h5>.4s, v<approx5>.4s, #15
    ext v<prev>.16b, v<h4>.16b, v<h5>.16b, #12
    shl v<even5>.2d, v<prev>.2d, #31
    shl v<odd5>.2d, v<h5>.2d, #31
    ext v<stag0g2>.16b, v<a0g1>.16b, v<zero>.16b, #12
    umull v<wide10>.2d, v<stag0g2>.2s, v<b1>.s[2]
    umlal2 v<wide10>.2d, v<a1g1>.4s, v<b1>.s[3]
    umlal2 v<wide10>.2d, v<a0g1>.4s, v<b2>.s[0]
    umlal2 v<wide10>.2d, v<stag1g1>.4s, v<b2>.s[1]
    umlal2 v<wide10>.2d, v<stag0g1>.4s, v<b2>.s[2]
    umlal v<wide10>.2d, v<a1g1>.2s, v<b2>.s[3]
    umlal v<wide10>.2d, v<a0g1>.2s, v<b3>.s[0]
    umlal v<wide10>.2d, v<stag1g1>.2s, v<b3>.s[1]
    umlal v<wide10>.2d, v<stag0g1>.2s, v<b3>.s[2]
    umlal2 v<wide10>.2d, v<a1g0>.4s, v<b3>.s[3]
    add v<even5>.2d, v<even5>.2d, v<wide10>.2d
    ext v<stag1g2>.16b, v<a1g1>.16b, v<zero>.16b, #12
    umull v<wide11>.2d, v<stag1g2>.2s, v<b1>.s[2]
    umlal v<wide11>.2d, v<stag0g2>.2s, v<b1>.s[3]
    umlal2 v<wide11>.2d, v<a1g1>.4s, v<b2>.s[0]
    umlal2 v<wide11>.2d, v<a0g1>.4s, v<b2>.s[1]
    umlal2 v<wide11>.2d, v<stag1g1>.4s, v<b2>.s[2]
    umlal2 v<wide11>.2d, v<stag0g1>.4s, v<b2>.s[3]
    umlal v<wide11>.2d, v<a1g1>.2s, v<b3>.s[0]
    umlal v<wide11>.2d, v<a0g1>.2s, v<b3>.s[1]
    umlal v<wide11>.2d, v<stag1g1>.2s, v<b3>.s[2]
    umlal v<wide11>.2d, v<stag0g1>.2s, v<b3>.s[3]
    add v<odd5>.2d, v<odd5>.2d, v<wide11>.2d
    stp q<even5>, q<odd5>, [x0, #96] // @slothy:reads=[m10,m11] @slothy:writes=[m15]
    ldp x<p20>, x<p22>, [x0, #96] // @slothy:reads=[m15] @slothy:writes=[m16]
    ldp x<p21>, x<p23>, [x0, #112] // @slothy:reads=[m15] @slothy:writes=[m17]
    umaddl x<p20>, w<sa15>, w<sb5>, x<p20>
    extr x<mid>, x<p21>, x<p19>, #32
    adcs x<out10>, x<p20>, x<mid>
    extr x<mid>, x<p23>, x<p21>, #32
    adcs x<out11>, x<p22>, x<mid>
    stp x<out10>, x<out11>, [x0, #80] // @slothy:reads=[m14]
    // Columns 24 through 27. Seed both parities before exact products.
    ushr v<h6>.4s, v<approx6>.4s, #15
    ext v<prev>.16b, v<h5>.16b, v<h6>.16b, #12
    shl v<even6>.2d, v<prev>.2d, #31
    shl v<odd6>.2d, v<h6>.2d, #31
    umull v<wide12>.2d, v<stag1g2>.2s, v<b2>.s[1]
    umlal v<wide12>.2d, v<stag0g2>.2s, v<b2>.s[2]
    umlal2 v<wide12>.2d, v<a1g1>.4s, v<b2>.s[3]
    umlal2 v<wide12>.2d, v<a0g1>.4s, v<b3>.s[0]
    umlal2 v<wide12>.2d, v<stag1g1>.4s, v<b3>.s[1]
    umlal2 v<wide12>.2d, v<stag0g1>.4s, v<b3>.s[2]
    umlal v<wide12>.2d, v<a1g1>.2s, v<b3>.s[3]
    add v<even6>.2d, v<even6>.2d, v<wide12>.2d
    umull v<wide13>.2d, v<stag1g2>.2s, v<b2>.s[2]
    umlal v<wide13>.2d, v<stag0g2>.2s, v<b2>.s[3]
    umlal2 v<wide13>.2d, v<a1g1>.4s, v<b3>.s[0]
    umlal2 v<wide13>.2d, v<a0g1>.4s, v<b3>.s[1]
    umlal2 v<wide13>.2d, v<stag1g1>.4s, v<b3>.s[2]
    umlal2 v<wide13>.2d, v<stag0g1>.4s, v<b3>.s[3]
    add v<odd6>.2d, v<odd6>.2d, v<wide13>.2d
    ext v<bundle6>.16b, v<odd5>.16b, v<odd6>.16b, #12
    stp q<even6>, q<bundle6>, [x0, #96] // @slothy:reads=[m16,m17] @slothy:writes=[m18]
    ldp x<p24>, x<p26>, [x0, #96] // @slothy:reads=[m18] @slothy:writes=[m19]
    ldp x<p25>, x<p27>, [x0, #112] // @slothy:reads=[m18] @slothy:writes=[m20]
    adcs x<out12>, x<p24>, x<p25>
    adcs x<out13>, x<p26>, x<p27>
    stp x<out12>, x<out13>, [x0, #96] // @slothy:reads=[m19]
    // Columns 28 through 31. Seed both parities before exact products.
    ushr v<h7>.4s, v<approx7>.4s, #15
    ext v<prev>.16b, v<h6>.16b, v<h7>.16b, #12
    shl v<even7>.2d, v<prev>.2d, #31
    shl v<odd7>.2d, v<h7>.2d, #31
    umull v<wide14>.2d, v<stag1g2>.2s, v<b3>.s[1]
    umlal v<wide14>.2d, v<stag0g2>.2s, v<b3>.s[2]
    umlal2 v<wide14>.2d, v<a1g1>.4s, v<b3>.s[3]
    add v<even7>.2d, v<even7>.2d, v<wide14>.2d
    umull v<wide15>.2d, v<stag1g2>.2s, v<b3>.s[2]
    umlal v<wide15>.2d, v<stag0g2>.2s, v<b3>.s[3]
    add v<odd7>.2d, v<odd7>.2d, v<wide15>.2d
    ext v<bundle7>.16b, v<odd6>.16b, v<odd7>.16b, #12
    umov x<p28>, v<even7>.d[0]
    umov x<p29>, v<bundle7>.d[0]
    umov x<p30>, v<even7>.d[1]
    umov x<p31>, v<bundle7>.d[1]
    adcs x<out14>, x<p28>, x<p29>
    adc x<out15>, x<p30>, x<p31>
    stp x<out14>, x<out15>, [x0, #112] // @slothy:reads=[m20]
slothy_zone0_end:
    ldp x21, x22, [sp, #16]
    ldp d8, d9, [sp, #32]
    ldp d10, d11, [sp, #48]
    ldp d12, d13, [sp, #64]
    ldp x19, x20, [sp], #80
    ret
.size mul512, .-mul512

.section .rodata
.p2align 4
.Lpick0:
    .word 4261347072, 4278124545, 4278190338, 66051
.Lpick1:
    .word 16909060, 33752069, 50595078, 67438087
.Lpick2:
    .word 84281096, 101124105, 117967114, 134810123
.Lpick3:
    .word 151653132, 168496141, 185339150, 202182159
.Lpick4:
    .word 219025168, 235868177, 252711186, 269554195
.section .note.GNU-stack,"",%progbits
