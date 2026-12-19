// @id: gf_sat64_2p384m2p128m2p96a2p32m1_fp_montmul__2
// @tags: sat64, fp, montmul, ucano-ucano, fixed-scratch, neon, fmov-pack, dotprod
// @parent: gf_sat64_2p384m2p128m2p96a2p32m1_fp_montmul__1
// @sat64-recipe: nist-projection-stream-early-x4-mem-separate-scalar64-decouple-startpair-leg384-g4-v0-u1-rev-delaysub
// @note: Radix-2^32 convolution with exact projected carries, P-384 Montgomery reduction.
// @sat64-frame: 96
// @sat64-save-x19-x26: yes
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a, x2 = b. Each buffer holds 6 little-endian words.
// Coefficients are canonical modulo 2^384-2^128-2^96+2^32-1.
// R is 2^384. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p384m2p128m2p96a2p32m1_montmul
.type fe2p384m2p128m2p96a2p32m1_montmul, %function
fe2p384m2p128m2p96a2p32m1_montmul:
    sub sp, sp, #96
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    // UDOT gives h=floor(conv(top bytes)/2^15).
    // Each exact column is projected as C[i]-h[i]*2^63+h[i-1]*2^31.
    // The shifts cancel across neighbors. At most 12 products contribute,
    // so 12*511*2^48+2^63+24*2^31 is below 2^64.
    movi v<zero>.16b, #0
    ldr q<left0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<left1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldr q<left2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<lefthigh0>.8h, v<left0>.8h, v<left1>.8h
    uzp2 v<lefthigh1>.8h, v<left2>.8h, v<zero>.8h
    uzp2 v<lefttop>.16b, v<lefthigh0>.16b, v<lefthigh1>.16b
    ldr q<right0>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<right1>, [x2, #16] // @slothy:reads=[field_buffers]
    ldr q<right2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<righthigh0>.8h, v<right0>.8h, v<right1>.8h
    uzp2 v<righthigh1>.8h, v<right2>.8h, v<zero>.8h
    uzp2 v<righttop>.16b, v<righthigh0>.16b, v<righthigh1>.16b
    ldr q<pick0>, .Lpick0
    tbl v<set0>.16b, {v<righttop>.16b}, v<pick0>.16b
    movi v<approx0>.16b, #0
    udot v<approx0>.4s, v<set0>.16b, v<lefttop>.4b[0]
    movi v<approx1>.16b, #0
    udot v<approx1>.4s, v<set0>.16b, v<lefttop>.4b[1]
    movi v<approx2>.16b, #0
    udot v<approx2>.4s, v<set0>.16b, v<lefttop>.4b[2]
    ldr q<pick1>, .Lpick1
    tbl v<set1>.16b, {v<righttop>.16b}, v<pick1>.16b
    udot v<approx1>.4s, v<set1>.16b, v<lefttop>.4b[0]
    udot v<approx2>.4s, v<set1>.16b, v<lefttop>.4b[1]
    movi v<approx3>.16b, #0
    udot v<approx3>.4s, v<set1>.16b, v<lefttop>.4b[2]
    ldr q<pick2>, .Lpick2
    tbl v<set2>.16b, {v<righttop>.16b}, v<pick2>.16b
    udot v<approx2>.4s, v<set2>.16b, v<lefttop>.4b[0]
    udot v<approx3>.4s, v<set2>.16b, v<lefttop>.4b[1]
    movi v<approx4>.16b, #0
    udot v<approx4>.4s, v<set2>.16b, v<lefttop>.4b[2]
    ldr q<pick3>, .Lpick3
    tbl v<set3>.16b, {v<righttop>.16b}, v<pick3>.16b
    udot v<approx3>.4s, v<set3>.16b, v<lefttop>.4b[0]
    udot v<approx4>.4s, v<set3>.16b, v<lefttop>.4b[1]
    movi v<approx5>.16b, #0
    udot v<approx5>.4s, v<set3>.16b, v<lefttop>.4b[2]
    uzp1 v<even0g0>.4s, v<left0>.4s, v<left1>.4s
    uzp2 v<even1g0>.4s, v<left0>.4s, v<left1>.4s
    uzp1 v<even0g1>.4s, v<left2>.4s, v<zero>.4s
    uzp2 v<even1g1>.4s, v<left2>.4s, v<zero>.4s
    // Project columns 0 through 3.
    // W=2^64. Split the first 64-bit product into product0 and upper.
    // upper includes the carry from columns 0 and 1 plus a1*b1.
    // The remaining column-2 terms are a2*b0+a0*b2. Preserve h2 and h3.
    ldr x<lhs>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<rhs>, [x2, #0] // @slothy:reads=[field_buffers]
    ushr v<h0>.4s, v<approx0>.4s, #15
    umov w<adjust>, v<h0>.s[3]
    mul x<product0>, x<lhs>, x<rhs>
    umulh x<upper>, x<lhs>, x<rhs>
    ldp w<sa0>, w<sa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<sa2>, w<sa3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<sb0>, w<sb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<sb2>, w<sb3>, [x2, #8] // @slothy:reads=[field_buffers]
    // Keep both overflow bits of X=upper+a2*b0+a0*b2.
    // The low pair is ready without waiting for any projected byte.
    umull x<term>, w<sa2>, w<sb0>
    adds x<upper>, x<upper>, x<term>
    cset x<wide>, cs
    umull x<term>, w<sa0>, w<sb2>
    adds x<upper>, x<upper>, x<term>
    adc x<wide>, x<wide>, xzr
    extr x<wide>, x<wide>, x<upper>, #32
    umull x<raw3>, w<sa3>, w<sb0>
    umaddl x<raw3>, w<sa2>, w<sb1>, x<raw3>
    umaddl x<raw3>, w<sa1>, w<sb2>, x<raw3>
    umaddl x<raw3>, w<sa0>, w<sb3>, x<raw3>
    add x<product1>, x<upper>, x<raw3>, lsl #32
    // Work in radix B=2^128. Compute the upper subtraction before the low add.
    // Each pair contributes a debt of zero, one or two units to its successor.
    // Pair 0: q = (1 + S + S^2) * input mod B.
    lsl x<low>, x<product0>, #32
    extr x<slice>, x<product1>, x<product0>, #32
    subs x<leg>, x<product1>, x<low>
    sbc x<credit>, xzr, xzr
    adds x<cancel0>, x<product0>, x<low>
    add x<mid>, x<slice>, x<cancel0>
    adcs x<cancel1>, x<leg>, x<mid>
    lsr x<high>, x<cancel1>, #32
    adc x<bias>, x<high>, x<credit>
    adds x<v0>, x<mid>, x<cancel0>
    adcs x<v1>, x<high>, x<cancel1>
    cset x<v2>, cs
    subs x<v0>, x<v0>, x<bias>
    sbcs x<v1>, x<v1>, xzr
    sbc x<v2>, x<v2>, xzr
    // Merge floor(X/S) with column 3. No separate carry enters word two.
    add x<oddTail0>, x<raw3>, x<wide>
    add x<oddTail0>, x<oddTail0>, x<adjust>, lsl #63
    // Project columns 4 through 7.
    ushr v<h1>.4s, v<approx1>.4s, #15
    ext v<prev>.16b, v<h0>.16b, v<h1>.16b, #12
    shl v<even1>.2d, v<prev>.2d, #31
    ext v<view0g0>.16b, v<zero>.16b, v<even0g0>.16b, #4
    umull2 v<raw>.2d, v<view0g0>.4s, v<right1>.s[2]
    ext v<view1g0>.16b, v<zero>.16b, v<even1g0>.16b, #4
    umlal2 v<raw>.2d, v<view1g0>.4s, v<right1>.s[1]
    umlal v<raw>.2d, v<even0g0>.2s, v<right1>.s[0]
    add v<even1>.2d, v<even1>.2d, v<raw>.2d
    shl v<odd1>.2d, v<h1>.2d, #31
    umull2 v<raw>.2d, v<view0g0>.4s, v<right1>.s[3]
    umlal2 v<raw>.2d, v<view1g0>.4s, v<right1>.s[2]
    umlal v<raw>.2d, v<even0g0>.2s, v<right1>.s[1]
    umlal v<raw>.2d, v<even1g0>.2s, v<right1>.s[0]
    add v<odd1>.2d, v<odd1>.2d, v<raw>.2d
    stp q<even1>, q<odd1>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9,scratch_word10,scratch_word11]
    ldp x<part0>, x<part2>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    ldp x<part1>, x<oddTail1>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    ldp w<sa4>, w<sa5>, [x1, #16] // @slothy:reads=[field_buffers]
    umull x<extra>, w<sa4>, w<sb0>
    umaddl x<extra>, w<sa3>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa2>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa1>, w<sb3>, x<extra>
    add x<part0>, x<part0>, x<extra>
    umull x<extra>, w<sa5>, w<sb0>
    umaddl x<extra>, w<sa4>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa3>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa2>, w<sb3>, x<extra>
    add x<part1>, x<part1>, x<extra>
    extr x<shifted>, x<part1>, x<oddTail0>, #32
    adds x<product2>, x<part0>, x<shifted>
    ldp w<sa6>, w<sa7>, [x1, #24] // @slothy:reads=[field_buffers]
    umull x<extra>, w<sa6>, w<sb0>
    umaddl x<extra>, w<sa5>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa4>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa3>, w<sb3>, x<extra>
    add x<part2>, x<part2>, x<extra>
    umull x<extra>, w<sa7>, w<sb0>
    umaddl x<extra>, w<sa6>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa5>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa4>, w<sb3>, x<extra>
    add x<oddTail1>, x<oddTail1>, x<extra>
    extr x<shifted>, x<oddTail1>, x<part1>, #32
    adcs x<product3>, x<part2>, x<shifted>
    // Project columns 8 through 11.
    ushr v<h2>.4s, v<approx2>.4s, #15
    ext v<prev>.16b, v<h1>.16b, v<h2>.16b, #12
    shl v<even2>.2d, v<prev>.2d, #31
    umull2 v<raw>.2d, v<view0g0>.4s, v<right2>.s[2]
    umlal2 v<raw>.2d, v<view1g0>.4s, v<right2>.s[1]
    umlal v<raw>.2d, v<even0g0>.2s, v<right2>.s[0]
    umlal v<raw>.2d, v<even1g0>.2s, v<right1>.s[3]
    ext v<view0g1>.16b, v<even0g0>.16b, v<even0g1>.16b, #4
    umlal v<raw>.2d, v<view0g1>.2s, v<right1>.s[2]
    ext v<view1g1>.16b, v<even1g0>.16b, v<even1g1>.16b, #4
    umlal v<raw>.2d, v<view1g1>.2s, v<right1>.s[1]
    umlal2 v<raw>.2d, v<even0g0>.4s, v<right1>.s[0]
    add v<even2>.2d, v<even2>.2d, v<raw>.2d
    shl v<odd2>.2d, v<h2>.2d, #31
    umull2 v<raw>.2d, v<view0g0>.4s, v<right2>.s[3]
    umlal2 v<raw>.2d, v<view1g0>.4s, v<right2>.s[2]
    umlal v<raw>.2d, v<even0g0>.2s, v<right2>.s[1]
    umlal v<raw>.2d, v<even1g0>.2s, v<right2>.s[0]
    umlal v<raw>.2d, v<view0g1>.2s, v<right1>.s[3]
    umlal v<raw>.2d, v<view1g1>.2s, v<right1>.s[2]
    umlal2 v<raw>.2d, v<even0g0>.4s, v<right1>.s[1]
    umlal2 v<raw>.2d, v<even1g0>.4s, v<right1>.s[0]
    add v<odd2>.2d, v<odd2>.2d, v<raw>.2d
    stp q<even2>, q<odd2>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9,scratch_word10,scratch_word11]
    ldp x<part0>, x<part2>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    ldp x<part1>, x<oddTail2>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    ldp w<sa8>, w<sa9>, [x1, #32] // @slothy:reads=[field_buffers]
    umull x<extra>, w<sa8>, w<sb0>
    umaddl x<extra>, w<sa7>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa6>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa5>, w<sb3>, x<extra>
    add x<part0>, x<part0>, x<extra>
    umull x<extra>, w<sa9>, w<sb0>
    umaddl x<extra>, w<sa8>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa7>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa6>, w<sb3>, x<extra>
    add x<part1>, x<part1>, x<extra>
    extr x<shifted>, x<part1>, x<oddTail1>, #32
    adcs x<product4>, x<part0>, x<shifted>
    ldp w<sa10>, w<sa11>, [x1, #40] // @slothy:reads=[field_buffers]
    umull x<extra>, w<sa10>, w<sb0>
    umaddl x<extra>, w<sa9>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa8>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa7>, w<sb3>, x<extra>
    add x<part2>, x<part2>, x<extra>
    umull x<extra>, w<sa11>, w<sb0>
    umaddl x<extra>, w<sa10>, w<sb1>, x<extra>
    umaddl x<extra>, w<sa9>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa8>, w<sb3>, x<extra>
    add x<oddTail2>, x<oddTail2>, x<extra>
    extr x<shifted>, x<oddTail2>, x<part1>, #32
    adcs x<product5>, x<part2>, x<shifted>
    // Save the product carry so low-half REDC can start before the upper sweep.
    cset x<productCarry>, cs
    subs x<product2>, x<product2>, x<v0>
    sbcs x<product3>, x<product3>, x<v1>
    sbc x<debt>, xzr, x<v2>
    // Pair 1: q = (1 + S + S^2) * input mod B.
    lsl x<low>, x<product2>, #32
    extr x<slice>, x<product3>, x<product2>, #32
    subs x<leg>, x<product3>, x<low>
    sbc x<credit>, x<debt>, xzr
    adds x<cancel2>, x<product2>, x<low>
    add x<mid>, x<slice>, x<cancel2>
    adcs x<cancel3>, x<leg>, x<mid>
    lsr x<high>, x<cancel3>, #32
    adc x<bias>, x<high>, x<credit>
    asr x<sign>, x<bias>, #63
    adds x<v0>, x<mid>, x<cancel2>
    adcs x<v1>, x<high>, x<cancel3>
    cset x<v2>, cs
    subs x<v0>, x<v0>, x<bias>
    sbcs x<v1>, x<v1>, x<sign>
    sbc x<v2>, x<v2>, x<sign>
    subs x<product4>, x<product4>, x<v0>
    sbcs x<product5>, x<product5>, x<v1>
    sbc x<debt>, xzr, x<v2>
    // Pair 2: q = (1 + S + S^2) * input mod B.
    lsl x<low>, x<product4>, #32
    extr x<slice>, x<product5>, x<product4>, #32
    subs x<leg>, x<product5>, x<low>
    sbc x<credit>, x<debt>, xzr
    adds x<cancel4>, x<product4>, x<low>
    add x<mid>, x<slice>, x<cancel4>
    adcs x<cancel5>, x<leg>, x<mid>
    lsr x<high>, x<cancel5>, #32
    adc x<bias>, x<high>, x<credit>
    asr x<sign>, x<bias>, #63
    adds x<v0>, x<mid>, x<cancel4>
    adcs x<v1>, x<high>, x<cancel5>
    cset x<v2>, cs
    subs x<v0>, x<v0>, x<bias>
    sbcs x<v1>, x<v1>, x<sign>
    sbc x<v2>, x<v2>, x<sign>
    subs x<cancel0>, x<cancel0>, x<v0>
    sbcs x<cancel1>, x<cancel1>, x<v1>
    sbcs x<cancel2>, x<cancel2>, x<v2>
    sbcs x<cancel3>, x<cancel3>, xzr
    sbcs x<cancel4>, x<cancel4>, xzr
    sbc x<cancel5>, x<cancel5>, xzr
    // Project columns 12 through 15.
    ushr v<h3>.4s, v<approx3>.4s, #15
    ext v<prev>.16b, v<h2>.16b, v<h3>.16b, #12
    shl v<even3>.2d, v<prev>.2d, #31
    umull v<raw>.2d, v<even1g0>.2s, v<right2>.s[3]
    umlal v<raw>.2d, v<view0g1>.2s, v<right2>.s[2]
    umlal v<raw>.2d, v<view1g1>.2s, v<right2>.s[1]
    umlal2 v<raw>.2d, v<even0g0>.4s, v<right2>.s[0]
    umlal2 v<raw>.2d, v<even1g0>.4s, v<right1>.s[3]
    umlal2 v<raw>.2d, v<view0g1>.4s, v<right1>.s[2]
    umlal2 v<raw>.2d, v<view1g1>.4s, v<right1>.s[1]
    umlal v<raw>.2d, v<even0g1>.2s, v<right1>.s[0]
    add v<even3>.2d, v<even3>.2d, v<raw>.2d
    shl v<odd3>.2d, v<h3>.2d, #31
    umull v<raw>.2d, v<view0g1>.2s, v<right2>.s[3]
    umlal v<raw>.2d, v<view1g1>.2s, v<right2>.s[2]
    umlal2 v<raw>.2d, v<even0g0>.4s, v<right2>.s[1]
    umlal2 v<raw>.2d, v<even1g0>.4s, v<right2>.s[0]
    umlal2 v<raw>.2d, v<view0g1>.4s, v<right1>.s[3]
    umlal2 v<raw>.2d, v<view1g1>.4s, v<right1>.s[2]
    umlal v<raw>.2d, v<even0g1>.2s, v<right1>.s[1]
    umlal v<raw>.2d, v<even1g1>.2s, v<right1>.s[0]
    add v<odd3>.2d, v<odd3>.2d, v<raw>.2d
    stp q<even3>, q<odd3>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9,scratch_word10,scratch_word11]
    ldp x<part0>, x<part2>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    ldp x<part1>, x<oddTail3>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    umull x<extra>, w<sa11>, w<sb1>
    umaddl x<extra>, w<sa10>, w<sb2>, x<extra>
    umaddl x<extra>, w<sa9>, w<sb3>, x<extra>
    add x<part0>, x<part0>, x<extra>
    umull x<extra>, w<sa11>, w<sb2>
    umaddl x<extra>, w<sa10>, w<sb3>, x<extra>
    add x<part1>, x<part1>, x<extra>
    extr x<shifted>, x<part1>, x<oddTail2>, #32
    cmp x<productCarry>, #1
    adcs x<product6>, x<part0>, x<shifted>
    umull x<extra>, w<sa11>, w<sb3>
    add x<part2>, x<part2>, x<extra>
    extr x<shifted>, x<oddTail3>, x<part1>, #32
    adcs x<product7>, x<part2>, x<shifted>
    // Project columns 16 through 19.
    ushr v<h4>.4s, v<approx4>.4s, #15
    ext v<prev>.16b, v<h3>.16b, v<h4>.16b, #12
    shl v<even4>.2d, v<prev>.2d, #31
    umull2 v<raw>.2d, v<even1g0>.4s, v<right2>.s[3]
    umlal2 v<raw>.2d, v<view0g1>.4s, v<right2>.s[2]
    umlal2 v<raw>.2d, v<view1g1>.4s, v<right2>.s[1]
    umlal v<raw>.2d, v<even0g1>.2s, v<right2>.s[0]
    umlal v<raw>.2d, v<even1g1>.2s, v<right1>.s[3]
    ext v<view0g2>.16b, v<even0g1>.16b, v<zero>.16b, #4
    umlal v<raw>.2d, v<view0g2>.2s, v<right1>.s[2]
    ext v<view1g2>.16b, v<even1g1>.16b, v<zero>.16b, #4
    umlal v<raw>.2d, v<view1g2>.2s, v<right1>.s[1]
    add v<even4>.2d, v<even4>.2d, v<raw>.2d
    shl v<odd4>.2d, v<h4>.2d, #31
    umull2 v<raw>.2d, v<view0g1>.4s, v<right2>.s[3]
    umlal2 v<raw>.2d, v<view1g1>.4s, v<right2>.s[2]
    umlal v<raw>.2d, v<even0g1>.2s, v<right2>.s[1]
    umlal v<raw>.2d, v<even1g1>.2s, v<right2>.s[0]
    umlal v<raw>.2d, v<view0g2>.2s, v<right1>.s[3]
    umlal v<raw>.2d, v<view1g2>.2s, v<right1>.s[2]
    add v<odd4>.2d, v<odd4>.2d, v<raw>.2d
    stp q<even4>, q<odd4>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9,scratch_word10,scratch_word11]
    ldp x<part0>, x<part2>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    ldp x<part1>, x<oddTail4>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    extr x<shifted>, x<part1>, x<oddTail3>, #32
    adcs x<product8>, x<part0>, x<shifted>
    extr x<shifted>, x<oddTail4>, x<part1>, #32
    adcs x<product9>, x<part2>, x<shifted>
    // Project columns 20 through 23.
    ushr v<h5>.4s, v<approx5>.4s, #15
    ext v<prev>.16b, v<h4>.16b, v<h5>.16b, #12
    shl v<even5>.2d, v<prev>.2d, #31
    umull v<raw>.2d, v<even1g1>.2s, v<right2>.s[3]
    umlal v<raw>.2d, v<view0g2>.2s, v<right2>.s[2]
    umlal v<raw>.2d, v<view1g2>.2s, v<right2>.s[1]
    add v<even5>.2d, v<even5>.2d, v<raw>.2d
    shl v<odd5>.2d, v<h5>.2d, #31
    umull v<raw>.2d, v<view0g2>.2s, v<right2>.s[3]
    umlal v<raw>.2d, v<view1g2>.2s, v<right2>.s[2]
    add v<odd5>.2d, v<odd5>.2d, v<raw>.2d
    stp q<even5>, q<odd5>, [sp, #64] // @slothy:writes=[scratch_word8,scratch_word9,scratch_word10,scratch_word11]
    ldp x<part0>, x<part2>, [sp, #64] // @slothy:reads=[scratch_word8,scratch_word9]
    ldp x<part1>, x<oddTail5>, [sp, #80] // @slothy:reads=[scratch_word10,scratch_word11]
    extr x<shifted>, x<part1>, x<oddTail4>, #32
    adcs x<product10>, x<part0>, x<shifted>
    extr x<shifted>, x<oddTail5>, x<part1>, #32
    adc x<product11>, x<part2>, x<shifted>
    adds x<product6>, x<product6>, x<cancel0>
    adcs x<product7>, x<product7>, x<cancel1>
    adcs x<product8>, x<product8>, x<cancel2>
    adcs x<product9>, x<product9>, x<cancel3>
    adcs x<product10>, x<product10>, x<cancel4>
    adcs x<product11>, x<product11>, x<cancel5>
    cset x<carry>, cs
    // Include the carry above R when testing the subtraction.
    mov x<mod0>, #0xffffffff
    mov x<mod1>, #0xffffffff00000000
    mov x<mod2>, #0xfffffffffffffffe
    mov x<mod3>, #0xffffffffffffffff
    subs x<diff0>, x<product6>, x<mod0>
    sbcs x<diff1>, x<product7>, x<mod1>
    sbcs x<diff2>, x<product8>, x<mod2>
    sbcs x<diff3>, x<product9>, x<mod3>
    sbcs x<diff4>, x<product10>, x<mod3>
    sbcs x<diff5>, x<product11>, x<mod3>
    sbcs x<borrow>, x<carry>, xzr
    csel x<product6>, x<diff0>, x<product6>, cs
    csel x<product7>, x<diff1>, x<product7>, cs
    csel x<product8>, x<diff2>, x<product8>, cs
    csel x<product9>, x<diff3>, x<product9>, cs
    csel x<product10>, x<diff4>, x<product10>, cs
    csel x<product11>, x<diff5>, x<product11>, cs
    stp x<product6>, x<product7>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product8>, x<product9>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product10>, x<product11>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    add sp, sp, #96
    ret
.size fe2p384m2p128m2p96a2p32m1_montmul, .-fe2p384m2p128m2p96a2p32m1_montmul
.section .rodata
.p2align 4
.Lpick0:
    .word 4294967040, 4294901761, 4278190338, 66051
.Lpick1:
    .word 16909060, 33752069, 50595078, 67438087
.Lpick2:
    .word 84281096, 101124105, 117967114, 134810123
.Lpick3:
    .word 151653375, 168558591, 201326591, 4294967295
.section .note.GNU-stack,"",%progbits
