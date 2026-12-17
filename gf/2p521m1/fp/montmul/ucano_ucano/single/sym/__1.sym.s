// @id: gf_sat64_2p521m1_fp_montmul__1
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack, dotprod
// @parent: gf_sat64_2p521m1_fp_montmul__0
// @sat64-recipe: nist-splice-k8-rotate-m2-g6-v6
// @note: Projected radix-2^32 convolution with two integrated nine-bit edges and 521-bit rotation.
// @sat64-frame: 224
// @sat64-save-x19-x24: yes
// @sat64-save-d8-d13: yes
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 9 little-endian words.
// Coefficients are canonical modulo 2^521-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p521m1_montmul
.type fe2p521m1_montmul, %function
fe2p521m1_montmul:
    sub sp, sp, #224
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]

// Accumulate all 17 columns per input with one final carry sweep.
slothy_zone0_begin:
    // The high-byte projections of a16 and b16 are zero.
    // A column has at most 17 terms. The projection error is below
    // 17*511*2^48. Together with the residual below 2^63 and
    // the adjacent correction below 34*2^31 this still fits 64 bits.
    // Gather the most significant byte from each of the sixteen words.
    ldp q<a0>, q<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    uzp2 v<ah0>.8h, v<a0>.8h, v<a1>.8h
    ldp q<a2>, q<a3>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<ah1>.8h, v<a2>.8h, v<a3>.8h
    uzp2 v<atop>.16b, v<ah0>.16b, v<ah1>.16b
    ldp q<b0>, q<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    uzp2 v<bh0>.8h, v<b0>.8h, v<b1>.8h
    ldp q<b2>, q<b3>, [x2, #32] // @slothy:reads=[field_buffers]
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
    stp q<even0>, q<odd0>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21,scratch_word22,scratch_word23]
    ldp x<p0>, x<p2>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ldp x<p1>, x<p3>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    ldp w<sa0>, w<sa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<sb0>, w<sb1>, [x2, #0] // @slothy:reads=[field_buffers]
    umull x<scalar0>, w<sa0>, w<sb0>
    add x<p0>, x<p0>, x<scalar0>
    umull x<scalar1>, w<sa0>, w<sb1>
    umaddl x<scalar1>, w<sa1>, w<sb0>, x<scalar1>
    add x<p1>, x<p1>, x<scalar1>
    lsl x<mid>, x<p1>, #32
    adds x<out0>, x<p0>, x<mid>
    ldp w<sb2>, w<sb3>, [x2, #8] // @slothy:reads=[field_buffers]
    umull x<scalar2>, w<sa0>, w<sb2>
    umaddl x<scalar2>, w<sa1>, w<sb1>, x<scalar2>
    ldp w<sa2>, w<sa3>, [x1, #8] // @slothy:reads=[field_buffers]
    umaddl x<scalar2>, w<sa2>, w<sb0>, x<scalar2>
    add x<p2>, x<p2>, x<scalar2>
    umull x<scalar3>, w<sa0>, w<sb3>
    umaddl x<scalar3>, w<sa1>, w<sb2>, x<scalar3>
    umaddl x<scalar3>, w<sa2>, w<sb1>, x<scalar3>
    umaddl x<scalar3>, w<sa3>, w<sb0>, x<scalar3>
    add x<p3>, x<p3>, x<scalar3>
    extr x<mid>, x<p3>, x<p1>, #32
    adcs x<out1>, x<p2>, x<mid>
    // Rotate as soon as the next high word is complete.
    extr x<rot0>, x<out1>, x<out0>, #55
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
    stp q<even1>, q<odd1>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25,scratch_word26,scratch_word27]
    ldp x<p4>, x<p6>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    ldp x<p5>, x<p7>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    ldp w<sb4>, w<sb5>, [x2, #16] // @slothy:reads=[field_buffers]
    umull x<scalar4>, w<sa0>, w<sb4>
    umaddl x<scalar4>, w<sa1>, w<sb3>, x<scalar4>
    umaddl x<scalar4>, w<sa2>, w<sb2>, x<scalar4>
    umaddl x<scalar4>, w<sa3>, w<sb1>, x<scalar4>
    ldp w<sa4>, w<sa5>, [x1, #16] // @slothy:reads=[field_buffers]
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
    extr x<rot1>, x<out2>, x<out1>, #55
    stp x<rot0>, x<rot1>, [sp, #96] // @slothy:writes=[scratch_word12,scratch_word13]
    umaddl x<p6>, w<sa1>, w<sb5>, x<p6>
    umaddl x<p6>, w<sa2>, w<sb4>, x<p6>
    umaddl x<p6>, w<sa3>, w<sb3>, x<p6>
    umaddl x<p6>, w<sa4>, w<sb2>, x<p6>
    umaddl x<p6>, w<sa5>, w<sb1>, x<p6>
    ldp w<sa6>, w<sa7>, [x1, #24] // @slothy:reads=[field_buffers]
    umaddl x<p6>, w<sa6>, w<sb0>, x<p6>
    umaddl x<p7>, w<sa2>, w<sb5>, x<p7>
    umaddl x<p7>, w<sa3>, w<sb4>, x<p7>
    umaddl x<p7>, w<sa4>, w<sb3>, x<p7>
    umaddl x<p7>, w<sa5>, w<sb2>, x<p7>
    umaddl x<p7>, w<sa6>, w<sb1>, x<p7>
    umaddl x<p7>, w<sa7>, w<sb0>, x<p7>
    extr x<mid>, x<p7>, x<p5>, #32
    adcs x<out3>, x<p6>, x<mid>
    extr x<rot2>, x<out3>, x<out2>, #55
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
    stp q<even2>, q<odd2>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21,scratch_word22,scratch_word23]
    ldp x<p8>, x<p10>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ldp x<p9>, x<p11>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    umaddl x<p8>, w<sa3>, w<sb5>, x<p8>
    umaddl x<p8>, w<sa4>, w<sb4>, x<p8>
    umaddl x<p8>, w<sa5>, w<sb3>, x<p8>
    umaddl x<p8>, w<sa6>, w<sb2>, x<p8>
    umaddl x<p8>, w<sa7>, w<sb1>, x<p8>
    ldp w<sa8>, w<sa9>, [x1, #32] // @slothy:reads=[field_buffers]
    umaddl x<p8>, w<sa8>, w<sb0>, x<p8>
    umaddl x<p9>, w<sa4>, w<sb5>, x<p9>
    umaddl x<p9>, w<sa5>, w<sb4>, x<p9>
    umaddl x<p9>, w<sa6>, w<sb3>, x<p9>
    umaddl x<p9>, w<sa7>, w<sb2>, x<p9>
    umaddl x<p9>, w<sa8>, w<sb1>, x<p9>
    umaddl x<p9>, w<sa9>, w<sb0>, x<p9>
    extr x<mid>, x<p9>, x<p7>, #32
    adcs x<out4>, x<p8>, x<mid>
    extr x<rot3>, x<out4>, x<out3>, #55
    stp x<rot2>, x<rot3>, [sp, #112] // @slothy:writes=[scratch_word14,scratch_word15]
    umaddl x<p10>, w<sa5>, w<sb5>, x<p10>
    umaddl x<p10>, w<sa6>, w<sb4>, x<p10>
    umaddl x<p10>, w<sa7>, w<sb3>, x<p10>
    umaddl x<p10>, w<sa8>, w<sb2>, x<p10>
    umaddl x<p10>, w<sa9>, w<sb1>, x<p10>
    ldp w<sa10>, w<sa11>, [x1, #40] // @slothy:reads=[field_buffers]
    umaddl x<p10>, w<sa10>, w<sb0>, x<p10>
    umaddl x<p11>, w<sa6>, w<sb5>, x<p11>
    umaddl x<p11>, w<sa7>, w<sb4>, x<p11>
    umaddl x<p11>, w<sa8>, w<sb3>, x<p11>
    umaddl x<p11>, w<sa9>, w<sb2>, x<p11>
    umaddl x<p11>, w<sa10>, w<sb1>, x<p11>
    umaddl x<p11>, w<sa11>, w<sb0>, x<p11>
    extr x<mid>, x<p11>, x<p9>, #32
    adcs x<out5>, x<p10>, x<mid>
    extr x<rot4>, x<out5>, x<out4>, #55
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
    stp q<even3>, q<odd3>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25,scratch_word26,scratch_word27]
    ldp x<p12>, x<p14>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    ldp x<p13>, x<p15>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    umaddl x<p12>, w<sa7>, w<sb5>, x<p12>
    umaddl x<p12>, w<sa8>, w<sb4>, x<p12>
    umaddl x<p12>, w<sa9>, w<sb3>, x<p12>
    umaddl x<p12>, w<sa10>, w<sb2>, x<p12>
    umaddl x<p12>, w<sa11>, w<sb1>, x<p12>
    ldp w<sa12>, w<sa13>, [x1, #48] // @slothy:reads=[field_buffers]
    umaddl x<p12>, w<sa12>, w<sb0>, x<p12>
    umaddl x<p13>, w<sa8>, w<sb5>, x<p13>
    umaddl x<p13>, w<sa9>, w<sb4>, x<p13>
    umaddl x<p13>, w<sa10>, w<sb3>, x<p13>
    umaddl x<p13>, w<sa11>, w<sb2>, x<p13>
    umaddl x<p13>, w<sa12>, w<sb1>, x<p13>
    umaddl x<p13>, w<sa13>, w<sb0>, x<p13>
    extr x<mid>, x<p13>, x<p11>, #32
    adcs x<out6>, x<p12>, x<mid>
    extr x<rot5>, x<out6>, x<out5>, #55
    stp x<rot4>, x<rot5>, [sp, #128] // @slothy:writes=[scratch_word16,scratch_word17]
    umaddl x<p14>, w<sa9>, w<sb5>, x<p14>
    umaddl x<p14>, w<sa10>, w<sb4>, x<p14>
    umaddl x<p14>, w<sa11>, w<sb3>, x<p14>
    umaddl x<p14>, w<sa12>, w<sb2>, x<p14>
    umaddl x<p14>, w<sa13>, w<sb1>, x<p14>
    ldp w<sa14>, w<sa15>, [x1, #56] // @slothy:reads=[field_buffers]
    umaddl x<p14>, w<sa14>, w<sb0>, x<p14>
    umaddl x<p15>, w<sa10>, w<sb5>, x<p15>
    umaddl x<p15>, w<sa11>, w<sb4>, x<p15>
    umaddl x<p15>, w<sa12>, w<sb3>, x<p15>
    umaddl x<p15>, w<sa13>, w<sb2>, x<p15>
    umaddl x<p15>, w<sa14>, w<sb1>, x<p15>
    umaddl x<p15>, w<sa15>, w<sb0>, x<p15>
    extr x<mid>, x<p15>, x<p13>, #32
    adcs x<out7>, x<p14>, x<mid>
    extr x<rot6>, x<out7>, x<out6>, #55
    // The two narrow edges enter the same accumulators before packing.
    ldr x<atop9>, [x1, #64] // @slothy:reads=[field_buffers]
    dup v<aedge>.2d, x<atop9>
    ldr x<btop9>, [x2, #64] // @slothy:reads=[field_buffers]
    dup v<bedge>.2d, x<btop9>
    umull x<corner>, w<atop9>, w<btop9>
    uzp1 v<b0g0>.4s, v<b0>.4s, v<b1>.4s
    uzp2 v<b1g0>.4s, v<b0>.4s, v<b1>.4s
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
    umlal v<even4>.2d, v<a0g0>.2s, v<bedge>.s[0]
    umlal v<even4>.2d, v<b0g0>.2s, v<aedge>.s[0]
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
    umlal v<odd4>.2d, v<a1g0>.2s, v<bedge>.s[0]
    umlal v<odd4>.2d, v<b1g0>.2s, v<aedge>.s[0]
    stp q<even4>, q<odd4>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21,scratch_word22,scratch_word23]
    ldp x<p16>, x<p18>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ldp x<p17>, x<p19>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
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
    extr x<rot7>, x<out8>, x<out7>, #55
    stp x<rot6>, x<rot7>, [sp, #144] // @slothy:writes=[scratch_word18,scratch_word19]
    umaddl x<p18>, w<sa13>, w<sb5>, x<p18>
    umaddl x<p18>, w<sa14>, w<sb4>, x<p18>
    umaddl x<p18>, w<sa15>, w<sb3>, x<p18>
    umaddl x<p19>, w<sa14>, w<sb5>, x<p19>
    umaddl x<p19>, w<sa15>, w<sb4>, x<p19>
    extr x<mid>, x<p19>, x<p17>, #32
    adcs x<out9>, x<p18>, x<mid>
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
    umlal2 v<even5>.2d, v<a0g0>.4s, v<bedge>.s[0]
    umlal2 v<even5>.2d, v<b0g0>.4s, v<aedge>.s[0]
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
    umlal2 v<odd5>.2d, v<a1g0>.4s, v<bedge>.s[0]
    umlal2 v<odd5>.2d, v<b1g0>.4s, v<aedge>.s[0]
    stp q<even5>, q<odd5>, [sp, #192] // @slothy:writes=[scratch_word24,scratch_word25,scratch_word26,scratch_word27]
    ldp x<p20>, x<p22>, [sp, #192] // @slothy:reads=[scratch_word24,scratch_word25]
    ldp x<p21>, x<p23>, [sp, #208] // @slothy:reads=[scratch_word26,scratch_word27]
    umaddl x<p20>, w<sa15>, w<sb5>, x<p20>
    extr x<mid>, x<p21>, x<p19>, #32
    adcs x<out10>, x<p20>, x<mid>
    extr x<mid>, x<p23>, x<p21>, #32
    adcs x<out11>, x<p22>, x<mid>
    uzp1 v<b0g1>.4s, v<b2>.4s, v<b3>.4s
    uzp2 v<b1g1>.4s, v<b2>.4s, v<b3>.4s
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
    umlal v<even6>.2d, v<a0g1>.2s, v<bedge>.s[0]
    umlal v<even6>.2d, v<b0g1>.2s, v<aedge>.s[0]
    umull v<wide13>.2d, v<stag1g2>.2s, v<b2>.s[2]
    umlal v<wide13>.2d, v<stag0g2>.2s, v<b2>.s[3]
    umlal2 v<wide13>.2d, v<a1g1>.4s, v<b3>.s[0]
    umlal2 v<wide13>.2d, v<a0g1>.4s, v<b3>.s[1]
    umlal2 v<wide13>.2d, v<stag1g1>.4s, v<b3>.s[2]
    umlal2 v<wide13>.2d, v<stag0g1>.4s, v<b3>.s[3]
    add v<odd6>.2d, v<odd6>.2d, v<wide13>.2d
    umlal v<odd6>.2d, v<a1g1>.2s, v<bedge>.s[0]
    umlal v<odd6>.2d, v<b1g1>.2s, v<aedge>.s[0]
    ext v<bundle6>.16b, v<odd5>.16b, v<odd6>.16b, #12
    stp q<even6>, q<bundle6>, [sp, #160] // @slothy:writes=[scratch_word20,scratch_word21,scratch_word22,scratch_word23]
    ldp x<p24>, x<p26>, [sp, #160] // @slothy:reads=[scratch_word20,scratch_word21]
    ldp x<p25>, x<p27>, [sp, #176] // @slothy:reads=[scratch_word22,scratch_word23]
    adcs x<out12>, x<p24>, x<p25>
    adcs x<out13>, x<p26>, x<p27>
    // Columns 28 through 31. Seed both parities before exact products.
    ushr v<h7>.4s, v<approx7>.4s, #15
    ext v<prev>.16b, v<h6>.16b, v<h7>.16b, #12
    shl v<even7>.2d, v<prev>.2d, #31
    shl v<odd7>.2d, v<h7>.2d, #31
    umull v<wide14>.2d, v<stag1g2>.2s, v<b3>.s[1]
    umlal v<wide14>.2d, v<stag0g2>.2s, v<b3>.s[2]
    umlal2 v<wide14>.2d, v<a1g1>.4s, v<b3>.s[3]
    add v<even7>.2d, v<even7>.2d, v<wide14>.2d
    umlal2 v<even7>.2d, v<a0g1>.4s, v<bedge>.s[0]
    umlal2 v<even7>.2d, v<b0g1>.4s, v<aedge>.s[0]
    umull v<wide15>.2d, v<stag1g2>.2s, v<b3>.s[2]
    umlal v<wide15>.2d, v<stag0g2>.2s, v<b3>.s[3]
    add v<odd7>.2d, v<odd7>.2d, v<wide15>.2d
    umlal2 v<odd7>.2d, v<a1g1>.4s, v<bedge>.s[0]
    umlal2 v<odd7>.2d, v<b1g1>.4s, v<aedge>.s[0]
    ext v<bundle7>.16b, v<odd6>.16b, v<odd7>.16b, #12
    umov x<p28>, v<even7>.d[0]
    umov x<p29>, v<bundle7>.d[0]
    umov x<p30>, v<even7>.d[1]
    umov x<p31>, v<bundle7>.d[1]
    adcs x<out14>, x<p28>, x<p29>
    adcs x<out15>, x<p30>, x<p31>
    // The excess beyond column 31 belongs to the last word.
    umov x<tail>, v<odd7>.d[1]
    lsr x<tail>, x<tail>, #32
    adc x<out16>, x<corner>, x<tail>
    ldp x<rot0>, x<rot1>, [sp, #96] // @slothy:reads=[scratch_word12,scratch_word13]
    ldp x<rot2>, x<rot3>, [sp, #112] // @slothy:reads=[scratch_word14,scratch_word15]
    ldp x<rot4>, x<rot5>, [sp, #128] // @slothy:reads=[scratch_word16,scratch_word17]
    ldp x<rot6>, x<rot7>, [sp, #144] // @slothy:reads=[scratch_word18,scratch_word19]
    lsr x<rot8>, x<out8>, #55
    orr x<splice>, x<out16>, x<out0>, lsl #18
    ubfx x<last>, x<out0>, #46, #9
    cmp x<rot8>, #0
    adcs x<rot0>, x<rot0>, x<out9>
    adcs x<rot1>, x<rot1>, x<out10>
    adcs x<rot2>, x<rot2>, x<out11>
    adcs x<rot3>, x<rot3>, x<out12>
    adcs x<rot4>, x<rot4>, x<out13>
    adcs x<rot5>, x<rot5>, x<out14>
    adcs x<rot6>, x<rot6>, x<out15>
    adcs x<rot7>, x<rot7>, x<splice>
    adc x<rot8>, x<rot8>, x<last>
    // Keep (sum+1) mod 2^521 on overflow, otherwise subtract the bias.
    cmp x<rot8>, #512
    sbcs x<rot0>, x<rot0>, xzr
    sbcs x<rot1>, x<rot1>, xzr
    sbcs x<rot2>, x<rot2>, xzr
    sbcs x<rot3>, x<rot3>, xzr
    sbcs x<rot4>, x<rot4>, xzr
    sbcs x<rot5>, x<rot5>, xzr
    sbcs x<rot6>, x<rot6>, xzr
    sbcs x<rot7>, x<rot7>, xzr
    sbc x<rot8>, x<rot8>, xzr
    and x<rot8>, x<rot8>, #0x1ff
    stp x<rot0>, x<rot1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<rot2>, x<rot3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<rot4>, x<rot5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<rot6>, x<rot7>, [x0, #48] // @slothy:writes=[field_buffers]
    str x<rot8>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    add sp, sp, #224
    ret
.size fe2p521m1_montmul, .-fe2p521m1_montmul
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
