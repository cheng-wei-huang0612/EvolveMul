// @id: gf_bls12_m0xd201000000010000_fp2_montmul__4
// @tags: bls12-381, fp2, montmul, ucano-ucano, fused
// @parent: __0
// @note: The two projected 128-bit reductions share the unnormalized Gauss product.
// @frame-bytes: 512

// x0 = out, x1 = A, x2 = B. A=a+bu and B=c+du with canonical Montgomery coordinates.
// C=(a+b)c. Reduce C+(p-b)(c+d) and C+a(p-c+d), both below 3p^2. R=2^384.
// The combined high projection leaves every corrected column below 2^64.
// Preserve x19-x26 and d8-d15 in the first 128 bytes, then use fixed local scratch.
.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montmul
.type febls12_m0xd201000000010000_fp2_montmul, %function
febls12_m0xd201000000010000_fp2_montmul:
    sub sp, sp, #512
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    adrp x26, .Lbls_neonred
    add x26, x26, :lo12:.Lbls_neonred
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]

slothy_zone0_begin:
    // C=(a+b)c. Real adds (p-b)(c+d). Imaginary adds a(p-c+d).
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x1, #48] // @slothy:reads=[field_buffers]
    adds x<psum0>, x<a0>, x<b0>
    adcs x<psum1>, x<a1>, x<b1>
    stp x<psum0>, x<psum1>, [sp, #224] // @slothy:writes=[pgsum]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x1, #64] // @slothy:reads=[field_buffers]
    adcs x<psum0>, x<a2>, x<b2>
    adcs x<psum1>, x<a3>, x<b3>
    stp x<psum0>, x<psum1>, [sp, #240] // @slothy:writes=[pgsum]
    ldp x<a4>, x<a5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<b4>, x<b5>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<psum0>, x<a4>, x<b4>
    adc x<psum1>, x<a5>, x<b5>
    stp x<psum0>, x<psum1>, [sp, #256] // @slothy:writes=[pgsum]
    subs x<neg0>, x19, x<b0>
    sbcs x<neg1>, x20, x<b1>
    stp x<neg0>, x<neg1>, [sp, #272] // @slothy:writes=[pgnb]
    sbcs x<neg2>, x21, x<b2>
    sbcs x<neg3>, x22, x<b3>
    stp x<neg2>, x<neg3>, [sp, #288] // @slothy:writes=[pgnb]
    sbcs x<neg4>, x23, x<b4>
    sbc x<neg5>, x24, x<b5>
    stp x<neg4>, x<neg5>, [sp, #304] // @slothy:writes=[pgnb]
    ldp x<c0>, x<c1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<d0>, x<d1>, [x2, #48] // @slothy:reads=[field_buffers]
    adds x<psum0>, x<c0>, x<d0>
    adcs x<psum1>, x<c1>, x<d1>
    stp x<psum0>, x<psum1>, [sp, #320] // @slothy:writes=[pgcd]
    ldp x<c2>, x<c3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<d2>, x<d3>, [x2, #64] // @slothy:reads=[field_buffers]
    adcs x<psum0>, x<c2>, x<d2>
    adcs x<psum1>, x<c3>, x<d3>
    stp x<psum0>, x<psum1>, [sp, #336] // @slothy:writes=[pgcd]
    ldp x<c4>, x<c5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<d4>, x<d5>, [x2, #80] // @slothy:reads=[field_buffers]
    adcs x<psum0>, x<c4>, x<d4>
    adc x<psum1>, x<c5>, x<d5>
    stp x<psum0>, x<psum1>, [sp, #352] // @slothy:writes=[pgcd]
    subs x<neg0>, x19, x<c0>
    sbcs x<neg1>, x20, x<c1>
    sbcs x<neg2>, x21, x<c2>
    sbcs x<neg3>, x22, x<c3>
    sbcs x<neg4>, x23, x<c4>
    sbc x<neg5>, x24, x<c5>
    adds x<fd0>, x<neg0>, x<d0>
    adcs x<fd1>, x<neg1>, x<d1>
    stp x<fd0>, x<fd1>, [sp, #368] // @slothy:writes=[pgfd]
    adcs x<fd2>, x<neg2>, x<d2>
    adcs x<fd3>, x<neg3>, x<d3>
    stp x<fd2>, x<fd3>, [sp, #384] // @slothy:writes=[pgfd]
    adcs x<fd4>, x<neg4>, x<d4>
    adc x<fd5>, x<neg5>, x<d5>
    stp x<fd4>, x<fd5>, [sp, #400] // @slothy:writes=[pgfd]
    // Hold the common triangle in five GPRs until both sums have consumed it.
    ldp x<tb0>, x<tb1>, [sp, #224] // @slothy:reads=[pgsum]
    ldp x<tb2>, x<tb3>, [sp, #240] // @slothy:reads=[pgsum]
    ldp x<ta0>, x<ta1>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<clo0>, x<ta0>, x<tb0>
    mul x<clo1>, x<ta0>, x<tb1>
    mul x<clo2>, x<ta0>, x<tb2>
    mul x<clo3>, x<ta0>, x<tb3>
    umulh x<tmp>, x<ta0>, x<tb0>
    adds x<clo1>, x<clo1>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb1>
    adcs x<clo2>, x<clo2>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb2>
    adcs x<clo3>, x<clo3>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb3>
    adc x<cgap>, xzr, x<tmp>
    mul x<tmp>, x<ta1>, x<tb0>
    adds x<clo1>, x<clo1>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb1>
    adcs x<clo2>, x<clo2>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb2>
    adcs x<clo3>, x<clo3>, x<tmp>
    adc x<cgap>, x<cgap>, xzr
    umulh x<tmp>, x<ta1>, x<tb0>
    adds x<clo2>, x<clo2>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb1>
    adcs x<clo3>, x<clo3>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb2>
    adc x<cgap>, x<cgap>, x<tmp>
    ldp x<ta2>, x<ta3>, [x2, #16] // @slothy:reads=[field_buffers]
    mul x<tmp>, x<ta2>, x<tb0>
    adds x<clo2>, x<clo2>, x<tmp>
    mul x<tmp>, x<ta2>, x<tb1>
    adcs x<clo3>, x<clo3>, x<tmp>
    adc x<cgap>, x<cgap>, xzr
    umulh x<tmp>, x<ta2>, x<tb0>
    adds x<clo3>, x<clo3>, x<tmp>
    umulh x<tmp>, x<ta2>, x<tb1>
    adc x<cgap>, x<cgap>, x<tmp>
    mul x<tmp>, x<ta3>, x<tb0>
    adds x<clo3>, x<clo3>, x<tmp>
    adc x<cgap>, x<cgap>, xzr
    umulh x<tmp>, x<ta3>, x<tb0>
    add x<cgap>, x<cgap>, x<tmp>
    ldp x<tb0>, x<tb1>, [sp, #272] // @slothy:reads=[pgnb]
    ldp x<tb2>, x<tb3>, [sp, #288] // @slothy:reads=[pgnb]
    ldr x<ta0>, [sp, #320] // @slothy:reads=[pgcd]
    mul x<lo0>, x<ta0>, x<tb0>
    mul x<lo1>, x<ta0>, x<tb1>
    mul x<lo2>, x<ta0>, x<tb2>
    mul x<lo3>, x<ta0>, x<tb3>
    umulh x<tmp>, x<ta0>, x<tb0>
    adds x<lo1>, x<lo1>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb1>
    adcs x<lo2>, x<lo2>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb2>
    adcs x<lo3>, x<lo3>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb3>
    adc x<rgap>, xzr, x<tmp>
    ldr x<ta1>, [sp, #328] // @slothy:reads=[pgcd]
    mul x<tmp>, x<ta1>, x<tb0>
    adds x<lo1>, x<lo1>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb1>
    adcs x<lo2>, x<lo2>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb2>
    adcs x<lo3>, x<lo3>, x<tmp>
    adc x<rgap>, x<rgap>, xzr
    umulh x<tmp>, x<ta1>, x<tb0>
    adds x<lo2>, x<lo2>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb1>
    adcs x<lo3>, x<lo3>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb2>
    adc x<rgap>, x<rgap>, x<tmp>
    ldp x<ta2>, x<ta3>, [sp, #336] // @slothy:reads=[pgcd]
    mul x<tmp>, x<ta2>, x<tb0>
    adds x<lo2>, x<lo2>, x<tmp>
    mul x<tmp>, x<ta2>, x<tb1>
    adcs x<lo3>, x<lo3>, x<tmp>
    adc x<rgap>, x<rgap>, xzr
    umulh x<tmp>, x<ta2>, x<tb0>
    adds x<lo3>, x<lo3>, x<tmp>
    umulh x<tmp>, x<ta2>, x<tb1>
    adc x<rgap>, x<rgap>, x<tmp>
    mul x<tmp>, x<ta3>, x<tb0>
    adds x<lo3>, x<lo3>, x<tmp>
    adc x<rgap>, x<rgap>, xzr
    umulh x<tmp>, x<ta3>, x<tb0>
    add x<rgap>, x<rgap>, x<tmp>
    adds x<lo0>, x<lo0>, x<clo0>
    adcs x<lo1>, x<lo1>, x<clo1>
    adcs x<lo2>, x<lo2>, x<clo2>
    adcs x<lo3>, x<lo3>, x<clo3>
    adc x<rgap>, x<rgap>, x<cgap>
    stp x<lo0>, x<lo1>, [sp, #128] // @slothy:writes=[rlow0]
    stp x<lo2>, x<lo3>, [sp, #144] // @slothy:writes=[rlow1]
    ldp x<tb0>, x<tb1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<tb2>, x<tb3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<ta0>, x<ta1>, [sp, #368] // @slothy:reads=[pgfd]
    mul x<tmp>, x<ta0>, x<tb0>
    adds x<clo0>, x<clo0>, x<tmp>
    mul x<tmp>, x<ta0>, x<tb1>
    adcs x<clo1>, x<clo1>, x<tmp>
    mul x<tmp>, x<ta0>, x<tb2>
    adcs x<clo2>, x<clo2>, x<tmp>
    mul x<tmp>, x<ta0>, x<tb3>
    adcs x<clo3>, x<clo3>, x<tmp>
    adc x<cgap>, x<cgap>, xzr
    umulh x<tmp>, x<ta0>, x<tb0>
    adds x<clo1>, x<clo1>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb1>
    adcs x<clo2>, x<clo2>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb2>
    adcs x<clo3>, x<clo3>, x<tmp>
    umulh x<tmp>, x<ta0>, x<tb3>
    adc x<cgap>, x<cgap>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb0>
    adds x<clo1>, x<clo1>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb1>
    adcs x<clo2>, x<clo2>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb2>
    adcs x<clo3>, x<clo3>, x<tmp>
    adc x<cgap>, x<cgap>, xzr
    umulh x<tmp>, x<ta1>, x<tb0>
    adds x<clo2>, x<clo2>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb1>
    adcs x<clo3>, x<clo3>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb2>
    adc x<cgap>, x<cgap>, x<tmp>
    ldp x<ta2>, x<ta3>, [sp, #384] // @slothy:reads=[pgfd]
    mul x<tmp>, x<ta2>, x<tb0>
    adds x<clo2>, x<clo2>, x<tmp>
    mul x<tmp>, x<ta2>, x<tb1>
    adcs x<clo3>, x<clo3>, x<tmp>
    adc x<cgap>, x<cgap>, xzr
    umulh x<tmp>, x<ta2>, x<tb0>
    adds x<clo3>, x<clo3>, x<tmp>
    umulh x<tmp>, x<ta2>, x<tb1>
    adc x<cgap>, x<cgap>, x<tmp>
    mul x<tmp>, x<ta3>, x<tb0>
    adds x<clo3>, x<clo3>, x<tmp>
    adc x<cgap>, x<cgap>, xzr
    umulh x<tmp>, x<ta3>, x<tb0>
    add x<cgap>, x<cgap>, x<tmp>
    stp x<clo0>, x<clo1>, [sp, #176] // @slothy:writes=[ilow0]
    stp x<clo2>, x<clo3>, [sp, #192] // @slothy:writes=[ilow1]
    movi v<pzero>.16b, #0
    ldr q<ppick0>, .Lbls_neon_pick0
    ldr q<ppick1>, .Lbls_neon_pick1
    ldr q<ppick2>, .Lbls_neon_pick2
    ldp q<ma0>, q<ma1>, [sp, #224] // @slothy:reads=[pgsum]
    ldr q<ma2>, [sp, #256] // @slothy:reads=[pgsum]
    uzp2 v<thi>.8h, v<ma0>.8h, v<ma1>.8h
    uzp2 v<tlo>.8h, v<ma2>.8h, v<pzero>.8h
    uzp2 v<matop>.16b, v<thi>.16b, v<tlo>.16b
    ldp q<mb0>, q<mb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<mb2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<thi>.8h, v<mb0>.8h, v<mb1>.8h
    uzp2 v<tlo>.8h, v<mb2>.8h, v<pzero>.8h
    uzp2 v<mbtop>.16b, v<thi>.16b, v<tlo>.16b
    ldr q<ppick3>, .Lbls_neon_pick3
    tbl v<mplot0>.16b, {v<matop>.16b}, v<ppick0>.16b
    tbl v<mplot1>.16b, {v<matop>.16b}, v<ppick1>.16b
    tbl v<mplot2>.16b, {v<matop>.16b}, v<ppick2>.16b
    tbl v<mplot3>.16b, {v<matop>.16b}, v<ppick3>.16b
    movi v<idot1>.16b, #0
    udot v<idot1>.4s, v<mplot2>.16b, v<mbtop>.4b[0]
    udot v<idot1>.4s, v<mplot1>.16b, v<mbtop>.4b[1]
    udot v<idot1>.4s, v<mplot0>.16b, v<mbtop>.4b[2]
    movi v<idot2>.16b, #0
    udot v<idot2>.4s, v<mplot3>.16b, v<mbtop>.4b[0]
    udot v<idot2>.4s, v<mplot2>.16b, v<mbtop>.4b[1]
    udot v<idot2>.4s, v<mplot1>.16b, v<mbtop>.4b[2]
    movi v<idot3>.16b, #0
    udot v<idot3>.4s, v<mplot3>.16b, v<mbtop>.4b[1]
    udot v<idot3>.4s, v<mplot2>.16b, v<mbtop>.4b[2]
    movi v<idot4>.16b, #0
    udot v<idot4>.4s, v<mplot3>.16b, v<mbtop>.4b[2]
    zip1 v<idot4>.2d, v<idot4>.2d, v<pzero>.2d
    // The shared crossing remains unprojected until D or E has accumulated.
    uzp1 v<me0>.4s, v<ma0>.4s, v<ma1>.4s
    ext v<mem0>.16b, v<pzero>.16b, v<me0>.16b, #12
    umull v<cc10>.2d, v<mem0>.2s, v<mb2>.s[2]
    uzp2 v<me1>.4s, v<ma0>.4s, v<ma1>.4s
    zip1 v<edge0>.4s, v<pzero>.4s, v<me1>.4s
    umlal v<cc10>.2d, v<edge0>.2s, v<mb2>.s[1]
    umlal v<cc10>.2d, v<me0>.2s, v<mb2>.s[0]
    umlal2 v<cc10>.2d, v<edge0>.4s, v<mb1>.s[3]
    ext v<mep0>.16b, v<me0>.16b, v<pzero>.16b, #4
    umlal v<cc10>.2d, v<mep0>.2s, v<mb1>.s[2]
    zip2 v<edge1>.4s, v<pzero>.4s, v<me1>.4s
    umlal v<cc10>.2d, v<edge1>.2s, v<mb1>.s[1]
    uzp1 v<mf0>.4s, v<ma1>.4s, v<ma2>.4s
    umlal v<cc10>.2d, v<mf0>.2s, v<mb1>.s[0]
    umlal2 v<cc10>.2d, v<edge1>.4s, v<mb0>.s[3]
    ext v<mfm0>.16b, v<pzero>.16b, v<mf0>.16b, #12
    umlal2 v<cc10>.2d, v<mfm0>.4s, v<mb0>.s[2]
    uzp2 v<mf1>.4s, v<ma1>.4s, v<ma2>.4s
    zip2 v<edge2>.4s, v<pzero>.4s, v<mf1>.4s
    umlal v<cc10>.2d, v<edge2>.2s, v<mb0>.s[1]
    umlal2 v<cc10>.2d, v<mf0>.4s, v<mb0>.s[0]
    umull v<cc11>.2d, v<mem0>.2s, v<mb2>.s[3]
    ext v<mem1>.16b, v<pzero>.16b, v<me1>.16b, #12
    umlal v<cc11>.2d, v<mem1>.2s, v<mb2>.s[2]
    umlal v<cc11>.2d, v<me0>.2s, v<mb2>.s[1]
    umlal v<cc11>.2d, v<me1>.2s, v<mb2>.s[0]
    umlal v<cc11>.2d, v<mep0>.2s, v<mb1>.s[3]
    ext v<mep1>.16b, v<me1>.16b, v<pzero>.16b, #4
    umlal v<cc11>.2d, v<mep1>.2s, v<mb1>.s[2]
    umlal v<cc11>.2d, v<mf0>.2s, v<mb1>.s[1]
    umlal v<cc11>.2d, v<mf1>.2s, v<mb1>.s[0]
    umlal2 v<cc11>.2d, v<mfm0>.4s, v<mb0>.s[3]
    ext v<mfm1>.16b, v<pzero>.16b, v<mf1>.16b, #12
    umlal2 v<cc11>.2d, v<mfm1>.4s, v<mb0>.s[2]
    umlal2 v<cc11>.2d, v<mf0>.4s, v<mb0>.s[1]
    umlal2 v<cc11>.2d, v<mf1>.4s, v<mb0>.s[0]
    umull v<iae0>.2d, v<me1>.2s, v<mb2>.s[3]
    umlal v<iae0>.2d, v<mep0>.2s, v<mb2>.s[2]
    umlal v<iae0>.2d, v<mep1>.2s, v<mb2>.s[1]
    umlal v<iae0>.2d, v<mf0>.2s, v<mb2>.s[0]
    umlal v<iae0>.2d, v<mf1>.2s, v<mb1>.s[3]
    umlal2 v<iae0>.2d, v<mfm0>.4s, v<mb1>.s[2]
    umlal2 v<iae0>.2d, v<mfm1>.4s, v<mb1>.s[1]
    umlal2 v<iae0>.2d, v<mf0>.4s, v<mb1>.s[0]
    umlal2 v<iae0>.2d, v<mf1>.4s, v<mb0>.s[3]
    ext v<mfp0>.16b, v<mf0>.16b, v<pzero>.16b, #4
    umlal2 v<iae0>.2d, v<mfp0>.4s, v<mb0>.s[2]
    ext v<mfp1>.16b, v<mf1>.16b, v<pzero>.16b, #4
    umlal2 v<iae0>.2d, v<mfp1>.4s, v<mb0>.s[1]
    umull v<iao0>.2d, v<mep0>.2s, v<mb2>.s[3]
    umlal v<iao0>.2d, v<mep1>.2s, v<mb2>.s[2]
    umlal v<iao0>.2d, v<mf0>.2s, v<mb2>.s[1]
    umlal v<iao0>.2d, v<mf1>.2s, v<mb2>.s[0]
    umlal2 v<iao0>.2d, v<mfm0>.4s, v<mb1>.s[3]
    umlal2 v<iao0>.2d, v<mfm1>.4s, v<mb1>.s[2]
    umlal2 v<iao0>.2d, v<mf0>.4s, v<mb1>.s[1]
    umlal2 v<iao0>.2d, v<mf1>.4s, v<mb1>.s[0]
    umlal2 v<iao0>.2d, v<mfp0>.4s, v<mb0>.s[3]
    umlal2 v<iao0>.2d, v<mfp1>.4s, v<mb0>.s[2]
    umull v<inre1a0>.2d, v<mf1>.2s, v<mb2>.s[3]
    umlal2 v<inre1a0>.2d, v<mfm0>.4s, v<mb2>.s[2]
    umlal2 v<inre1a0>.2d, v<mfm1>.4s, v<mb2>.s[1]
    umlal2 v<inre1a0>.2d, v<mf0>.4s, v<mb2>.s[0]
    umlal2 v<inre1a0>.2d, v<mf1>.4s, v<mb1>.s[3]
    umlal2 v<inre1a0>.2d, v<mfp0>.4s, v<mb1>.s[2]
    umlal2 v<inre1a0>.2d, v<mfp1>.4s, v<mb1>.s[1]
    umull2 v<inro1a0>.2d, v<mfm0>.4s, v<mb2>.s[3]
    umlal2 v<inro1a0>.2d, v<mfm1>.4s, v<mb2>.s[2]
    umlal2 v<inro1a0>.2d, v<mf0>.4s, v<mb2>.s[1]
    umlal2 v<inro1a0>.2d, v<mf1>.4s, v<mb2>.s[0]
    umlal2 v<inro1a0>.2d, v<mfp0>.4s, v<mb1>.s[3]
    umlal2 v<inro1a0>.2d, v<mfp1>.4s, v<mb1>.s[2]
    umull2 v<ceven>.2d, v<mf1>.4s, v<mb2>.s[3]
    umlal2 v<ceven>.2d, v<mfp0>.4s, v<mb2>.s[2]
    umlal2 v<ceven>.2d, v<mfp1>.4s, v<mb2>.s[1]
    umull2 v<codd>.2d, v<mfp0>.4s, v<mb2>.s[3]
    umlal2 v<codd>.2d, v<mfp1>.4s, v<mb2>.s[2]
    zip1 v<ihi03>.2d, v<ceven>.2d, v<pzero>.2d
    ext v<clast>.16b, v<ceven>.16b, v<ceven>.16b, #8
    zip1 v<ihi14>.2d, v<codd>.2d, v<clast>.2d
    // The two diagonal blocks stay outside C and its top-byte dots.
    ldp q<ma0>, q<ma1>, [sp, #272] // @slothy:reads=[pgnb]
    ldr q<ma2>, [sp, #304] // @slothy:reads=[pgnb]
    uzp2 v<thi>.8h, v<ma0>.8h, v<ma1>.8h
    uzp2 v<tlo>.8h, v<ma2>.8h, v<pzero>.8h
    uzp2 v<matop>.16b, v<thi>.16b, v<tlo>.16b
    ldp q<mb0>, q<mb1>, [sp, #320] // @slothy:reads=[pgcd]
    ldr q<mb2>, [sp, #352] // @slothy:reads=[pgcd]
    uzp2 v<thi>.8h, v<mb0>.8h, v<mb1>.8h
    uzp2 v<tlo>.8h, v<mb2>.8h, v<pzero>.8h
    uzp2 v<mbtop>.16b, v<thi>.16b, v<tlo>.16b
    tbl v<mplot0>.16b, {v<matop>.16b}, v<ppick0>.16b
    tbl v<mplot1>.16b, {v<matop>.16b}, v<ppick1>.16b
    tbl v<mplot2>.16b, {v<matop>.16b}, v<ppick2>.16b
    tbl v<mplot3>.16b, {v<matop>.16b}, v<ppick3>.16b
    movi v<rdot1>.16b, #0
    udot v<rdot1>.4s, v<mplot2>.16b, v<mbtop>.4b[0]
    udot v<rdot1>.4s, v<mplot1>.16b, v<mbtop>.4b[1]
    udot v<rdot1>.4s, v<mplot0>.16b, v<mbtop>.4b[2]
    add v<rdot1>.4s, v<rdot1>.4s, v<idot1>.4s
    ushr v<ph1>.4s, v<rdot1>.4s, #15
    movi v<rdot2>.16b, #0
    udot v<rdot2>.4s, v<mplot3>.16b, v<mbtop>.4b[0]
    udot v<rdot2>.4s, v<mplot2>.16b, v<mbtop>.4b[1]
    udot v<rdot2>.4s, v<mplot1>.16b, v<mbtop>.4b[2]
    movi v<rdot3>.16b, #0
    tbl v<other>.16b, {v<mbtop>.16b}, v<ppick3>.16b
    udot v<rdot3>.4s, v<mplot3>.16b, v<mbtop>.4b[1]
    udot v<rdot3>.4s, v<other>.16b, v<matop>.4b[1]
    ext v<prev>.16b, v<pzero>.16b, v<ph1>.16b, #12
    shl v<pc10>.2d, v<prev>.2d, #31
    uzp1 v<me0>.4s, v<ma0>.4s, v<ma1>.4s
    ext v<mem0>.16b, v<pzero>.16b, v<me0>.16b, #12
    umlal v<pc10>.2d, v<mem0>.2s, v<mb2>.s[2]
    uzp2 v<me1>.4s, v<ma0>.4s, v<ma1>.4s
    zip1 v<edge0>.4s, v<pzero>.4s, v<me1>.4s
    umlal v<pc10>.2d, v<edge0>.2s, v<mb2>.s[1]
    umlal v<pc10>.2d, v<me0>.2s, v<mb2>.s[0]
    umlal2 v<pc10>.2d, v<edge0>.4s, v<mb1>.s[3]
    ext v<mep0>.16b, v<me0>.16b, v<pzero>.16b, #4
    umlal v<pc10>.2d, v<mep0>.2s, v<mb1>.s[2]
    zip2 v<edge1>.4s, v<pzero>.4s, v<me1>.4s
    umlal v<pc10>.2d, v<edge1>.2s, v<mb1>.s[1]
    uzp1 v<mf0>.4s, v<ma1>.4s, v<ma2>.4s
    umlal v<pc10>.2d, v<mf0>.2s, v<mb1>.s[0]
    umlal2 v<pc10>.2d, v<edge1>.4s, v<mb0>.s[3]
    ext v<mfm0>.16b, v<pzero>.16b, v<mf0>.16b, #12
    umlal2 v<pc10>.2d, v<mfm0>.4s, v<mb0>.s[2]
    uzp2 v<mf1>.4s, v<ma1>.4s, v<ma2>.4s
    zip2 v<edge2>.4s, v<pzero>.4s, v<mf1>.4s
    umlal v<pc10>.2d, v<edge2>.2s, v<mb0>.s[1]
    umlal2 v<pc10>.2d, v<mf0>.4s, v<mb0>.s[0]
    shl v<pc11>.2d, v<ph1>.2d, #31
    umlal v<pc11>.2d, v<mem0>.2s, v<mb2>.s[3]
    ext v<mem1>.16b, v<pzero>.16b, v<me1>.16b, #12
    umlal v<pc11>.2d, v<mem1>.2s, v<mb2>.s[2]
    umlal v<pc11>.2d, v<me0>.2s, v<mb2>.s[1]
    umlal v<pc11>.2d, v<me1>.2s, v<mb2>.s[0]
    umlal v<pc11>.2d, v<mep0>.2s, v<mb1>.s[3]
    ext v<mep1>.16b, v<me1>.16b, v<pzero>.16b, #4
    umlal v<pc11>.2d, v<mep1>.2s, v<mb1>.s[2]
    umlal v<pc11>.2d, v<mf0>.2s, v<mb1>.s[1]
    umlal v<pc11>.2d, v<mf1>.2s, v<mb1>.s[0]
    umlal2 v<pc11>.2d, v<mfm0>.4s, v<mb0>.s[3]
    ext v<mfm1>.16b, v<pzero>.16b, v<mf1>.16b, #12
    umlal2 v<pc11>.2d, v<mfm1>.4s, v<mb0>.s[2]
    umlal2 v<pc11>.2d, v<mf0>.4s, v<mb0>.s[1]
    umlal2 v<pc11>.2d, v<mf1>.4s, v<mb0>.s[0]
    add v<pc10>.2d, v<pc10>.2d, v<cc10>.2d
    add v<pc11>.2d, v<pc11>.2d, v<cc11>.2d
    add v<rdot2>.4s, v<rdot2>.4s, v<idot2>.4s
    add v<rdot3>.4s, v<rdot3>.4s, v<idot3>.4s
    ext v<join>.16b, v<pzero>.16b, v<pc11>.16b, #12
    stp q<pc10>, q<join>, [sp, #416] // @slothy:writes=[transfer]
    ldp x<pe0>, x<pe1>, [sp, #416] // @slothy:reads=[transfer]
    ldp x<po0>, x<po1>, [sp, #432] // @slothy:reads=[transfer]
    add x<pe0>, x<pe0>, x<rgap>
    adds x<lo0>, x<pe0>, x<po0>
    adcs x<lo1>, x<pe1>, x<po1>
    stp x<lo0>, x<lo1>, [sp, #160] // @slothy:writes=[rlow2]
    umov w<pspill>, v<pc11>.s[3]
    adc x<pspill>, x<pspill>, xzr
    umov w<padj>, v<ph1>.s[3]
    add x<rnrsc0>, x<pspill>, x<padj>, lsl #31
    umull v<rae0>.2d, v<me1>.2s, v<mb2>.s[3]
    umlal v<rae0>.2d, v<mep0>.2s, v<mb2>.s[2]
    umlal v<rae0>.2d, v<mep1>.2s, v<mb2>.s[1]
    umlal v<rae0>.2d, v<mf0>.2s, v<mb2>.s[0]
    umlal v<rae0>.2d, v<mf1>.2s, v<mb1>.s[3]
    umlal2 v<rae0>.2d, v<mfm0>.4s, v<mb1>.s[2]
    umlal2 v<rae0>.2d, v<mfm1>.4s, v<mb1>.s[1]
    umlal2 v<rae0>.2d, v<mf0>.4s, v<mb1>.s[0]
    umlal2 v<rae0>.2d, v<mf1>.4s, v<mb0>.s[3]
    ext v<mfp0>.16b, v<mf0>.16b, v<pzero>.16b, #4
    umlal2 v<rae0>.2d, v<mfp0>.4s, v<mb0>.s[2]
    ext v<mfp1>.16b, v<mf1>.16b, v<pzero>.16b, #4
    umlal2 v<rae0>.2d, v<mfp1>.4s, v<mb0>.s[1]
    umull v<rao0>.2d, v<mep0>.2s, v<mb2>.s[3]
    umlal v<rao0>.2d, v<mep1>.2s, v<mb2>.s[2]
    umlal v<rao0>.2d, v<mf0>.2s, v<mb2>.s[1]
    umlal v<rao0>.2d, v<mf1>.2s, v<mb2>.s[0]
    umlal2 v<rao0>.2d, v<mfm0>.4s, v<mb1>.s[3]
    umlal2 v<rao0>.2d, v<mfm1>.4s, v<mb1>.s[2]
    umlal2 v<rao0>.2d, v<mf0>.4s, v<mb1>.s[1]
    umlal2 v<rao0>.2d, v<mf1>.4s, v<mb1>.s[0]
    umlal2 v<rao0>.2d, v<mfp0>.4s, v<mb0>.s[3]
    umlal2 v<rao0>.2d, v<mfp1>.4s, v<mb0>.s[2]
    umull v<rnre1a0>.2d, v<mf1>.2s, v<mb2>.s[3]
    umlal2 v<rnre1a0>.2d, v<mep0>.4s, v<mb2>.s[2]
    umlal2 v<rnre1a0>.2d, v<mep1>.4s, v<mb2>.s[1]
    umlal2 v<rnre1a0>.2d, v<mf1>.4s, v<mb1>.s[3]
    umlal2 v<rnre1a0>.2d, v<mfp0>.4s, v<mb1>.s[2]
    umlal2 v<rnre1a0>.2d, v<mfp1>.4s, v<mb1>.s[1]
    umull2 v<rnro1a0>.2d, v<mep0>.4s, v<mb2>.s[3]
    umlal2 v<rnro1a0>.2d, v<mep1>.4s, v<mb2>.s[2]
    umlal2 v<rnro1a0>.2d, v<mfp0>.4s, v<mb1>.s[3]
    umlal2 v<rnro1a0>.2d, v<mfp1>.4s, v<mb1>.s[2]
    add v<rae0>.2d, v<rae0>.2d, v<iae0>.2d
    add v<rao0>.2d, v<rao0>.2d, v<iao0>.2d
    add v<rnre1a0>.2d, v<rnre1a0>.2d, v<inre1a0>.2d
    add v<rnro1a0>.2d, v<rnro1a0>.2d, v<inro1a0>.2d
    ldr q<ppick0>, .Lbls_neon_pick0
    ldr q<ppick1>, .Lbls_neon_pick1
    ldr q<ppick2>, .Lbls_neon_pick2
    // The two diagonal blocks stay outside C and its top-byte dots.
    ldp q<ma0>, q<ma1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<ma2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<thi>.8h, v<ma0>.8h, v<ma1>.8h
    uzp2 v<tlo>.8h, v<ma2>.8h, v<pzero>.8h
    uzp2 v<matop>.16b, v<thi>.16b, v<tlo>.16b
    ldp q<mb0>, q<mb1>, [sp, #368] // @slothy:reads=[pgfd]
    ldr q<mb2>, [sp, #400] // @slothy:reads=[pgfd]
    uzp2 v<thi>.8h, v<mb0>.8h, v<mb1>.8h
    uzp2 v<tlo>.8h, v<mb2>.8h, v<pzero>.8h
    uzp2 v<mbtop>.16b, v<thi>.16b, v<tlo>.16b
    tbl v<mplot0>.16b, {v<matop>.16b}, v<ppick0>.16b
    tbl v<mplot1>.16b, {v<matop>.16b}, v<ppick1>.16b
    tbl v<mplot2>.16b, {v<matop>.16b}, v<ppick2>.16b
    tbl v<mplot3>.16b, {v<matop>.16b}, v<ppick3>.16b
    udot v<idot1>.4s, v<mplot2>.16b, v<mbtop>.4b[0]
    udot v<idot1>.4s, v<mplot1>.16b, v<mbtop>.4b[1]
    udot v<idot1>.4s, v<mplot0>.16b, v<mbtop>.4b[2]
    ushr v<ph1>.4s, v<idot1>.4s, #15
    udot v<idot2>.4s, v<mplot3>.16b, v<mbtop>.4b[0]
    udot v<idot2>.4s, v<mplot2>.16b, v<mbtop>.4b[1]
    udot v<idot2>.4s, v<mplot1>.16b, v<mbtop>.4b[2]
    tbl v<other>.16b, {v<mbtop>.16b}, v<ppick3>.16b
    udot v<idot3>.4s, v<mplot3>.16b, v<mbtop>.4b[1]
    udot v<idot3>.4s, v<other>.16b, v<matop>.4b[1]
    ext v<prev>.16b, v<pzero>.16b, v<ph1>.16b, #12
    shl v<pc10>.2d, v<prev>.2d, #31
    add v<pc10>.2d, v<pc10>.2d, v<cc10>.2d
    uzp1 v<me0>.4s, v<ma0>.4s, v<ma1>.4s
    ext v<mem0>.16b, v<pzero>.16b, v<me0>.16b, #12
    umlal v<pc10>.2d, v<mem0>.2s, v<mb2>.s[2]
    uzp2 v<me1>.4s, v<ma0>.4s, v<ma1>.4s
    zip1 v<edge0>.4s, v<pzero>.4s, v<me1>.4s
    umlal v<pc10>.2d, v<edge0>.2s, v<mb2>.s[1]
    umlal v<pc10>.2d, v<me0>.2s, v<mb2>.s[0]
    umlal2 v<pc10>.2d, v<edge0>.4s, v<mb1>.s[3]
    ext v<mep0>.16b, v<me0>.16b, v<pzero>.16b, #4
    umlal v<pc10>.2d, v<mep0>.2s, v<mb1>.s[2]
    zip2 v<edge1>.4s, v<pzero>.4s, v<me1>.4s
    umlal v<pc10>.2d, v<edge1>.2s, v<mb1>.s[1]
    uzp1 v<mf0>.4s, v<ma1>.4s, v<ma2>.4s
    umlal v<pc10>.2d, v<mf0>.2s, v<mb1>.s[0]
    umlal2 v<pc10>.2d, v<edge1>.4s, v<mb0>.s[3]
    ext v<mfm0>.16b, v<pzero>.16b, v<mf0>.16b, #12
    umlal2 v<pc10>.2d, v<mfm0>.4s, v<mb0>.s[2]
    uzp2 v<mf1>.4s, v<ma1>.4s, v<ma2>.4s
    zip2 v<edge2>.4s, v<pzero>.4s, v<mf1>.4s
    umlal v<pc10>.2d, v<edge2>.2s, v<mb0>.s[1]
    umlal2 v<pc10>.2d, v<mf0>.4s, v<mb0>.s[0]
    shl v<pc11>.2d, v<ph1>.2d, #31
    add v<pc11>.2d, v<pc11>.2d, v<cc11>.2d
    umlal v<pc11>.2d, v<mem0>.2s, v<mb2>.s[3]
    ext v<mem1>.16b, v<pzero>.16b, v<me1>.16b, #12
    umlal v<pc11>.2d, v<mem1>.2s, v<mb2>.s[2]
    umlal v<pc11>.2d, v<me0>.2s, v<mb2>.s[1]
    umlal v<pc11>.2d, v<me1>.2s, v<mb2>.s[0]
    umlal v<pc11>.2d, v<mep0>.2s, v<mb1>.s[3]
    ext v<mep1>.16b, v<me1>.16b, v<pzero>.16b, #4
    umlal v<pc11>.2d, v<mep1>.2s, v<mb1>.s[2]
    umlal v<pc11>.2d, v<mf0>.2s, v<mb1>.s[1]
    umlal v<pc11>.2d, v<mf1>.2s, v<mb1>.s[0]
    umlal2 v<pc11>.2d, v<mfm0>.4s, v<mb0>.s[3]
    ext v<mfm1>.16b, v<pzero>.16b, v<mf1>.16b, #12
    umlal2 v<pc11>.2d, v<mfm1>.4s, v<mb0>.s[2]
    umlal2 v<pc11>.2d, v<mf0>.4s, v<mb0>.s[1]
    umlal2 v<pc11>.2d, v<mf1>.4s, v<mb0>.s[0]
    ext v<join>.16b, v<pzero>.16b, v<pc11>.16b, #12
    stp q<pc10>, q<join>, [sp, #416] // @slothy:writes=[transfer]
    ldp x<pe0>, x<pe1>, [sp, #416] // @slothy:reads=[transfer]
    ldp x<po0>, x<po1>, [sp, #432] // @slothy:reads=[transfer]
    add x<pe0>, x<pe0>, x<cgap>
    adds x<lo0>, x<pe0>, x<po0>
    adcs x<lo1>, x<pe1>, x<po1>
    stp x<lo0>, x<lo1>, [sp, #208] // @slothy:writes=[ilow2]
    umov w<pspill>, v<pc11>.s[3]
    adc x<pspill>, x<pspill>, xzr
    umov w<padj>, v<ph1>.s[3]
    add x<inrsc0>, x<pspill>, x<padj>, lsl #31
    umlal v<iae0>.2d, v<me1>.2s, v<mb2>.s[3]
    umlal v<iae0>.2d, v<mep0>.2s, v<mb2>.s[2]
    umlal v<iae0>.2d, v<mep1>.2s, v<mb2>.s[1]
    umlal v<iae0>.2d, v<mf0>.2s, v<mb2>.s[0]
    umlal v<iae0>.2d, v<mf1>.2s, v<mb1>.s[3]
    umlal2 v<iae0>.2d, v<mfm0>.4s, v<mb1>.s[2]
    umlal2 v<iae0>.2d, v<mfm1>.4s, v<mb1>.s[1]
    umlal2 v<iae0>.2d, v<mf0>.4s, v<mb1>.s[0]
    umlal2 v<iae0>.2d, v<mf1>.4s, v<mb0>.s[3]
    ext v<mfp0>.16b, v<mf0>.16b, v<pzero>.16b, #4
    umlal2 v<iae0>.2d, v<mfp0>.4s, v<mb0>.s[2]
    ext v<mfp1>.16b, v<mf1>.16b, v<pzero>.16b, #4
    umlal2 v<iae0>.2d, v<mfp1>.4s, v<mb0>.s[1]
    umlal v<iao0>.2d, v<mep0>.2s, v<mb2>.s[3]
    umlal v<iao0>.2d, v<mep1>.2s, v<mb2>.s[2]
    umlal v<iao0>.2d, v<mf0>.2s, v<mb2>.s[1]
    umlal v<iao0>.2d, v<mf1>.2s, v<mb2>.s[0]
    umlal2 v<iao0>.2d, v<mfm0>.4s, v<mb1>.s[3]
    umlal2 v<iao0>.2d, v<mfm1>.4s, v<mb1>.s[2]
    umlal2 v<iao0>.2d, v<mf0>.4s, v<mb1>.s[1]
    umlal2 v<iao0>.2d, v<mf1>.4s, v<mb1>.s[0]
    umlal2 v<iao0>.2d, v<mfp0>.4s, v<mb0>.s[3]
    umlal2 v<iao0>.2d, v<mfp1>.4s, v<mb0>.s[2]
    umlal v<inre1a0>.2d, v<mf1>.2s, v<mb2>.s[3]
    umlal2 v<inre1a0>.2d, v<mep0>.4s, v<mb2>.s[2]
    umlal2 v<inre1a0>.2d, v<mep1>.4s, v<mb2>.s[1]
    umlal2 v<inre1a0>.2d, v<mf1>.4s, v<mb1>.s[3]
    umlal2 v<inre1a0>.2d, v<mfp0>.4s, v<mb1>.s[2]
    umlal2 v<inre1a0>.2d, v<mfp1>.4s, v<mb1>.s[1]
    umlal2 v<inro1a0>.2d, v<mep0>.4s, v<mb2>.s[3]
    umlal2 v<inro1a0>.2d, v<mep1>.4s, v<mb2>.s[2]
    umlal2 v<inro1a0>.2d, v<mfp0>.4s, v<mb1>.s[3]
    umlal2 v<inro1a0>.2d, v<mfp1>.4s, v<mb1>.s[2]
    ldp x<qn0>, x<qn1>, [x26, #0] // @slothy:reads=[neonconstants]
    ldp x<qx>, x<qy>, [sp, #128] // @slothy:reads=[rlow0]
    mul x<rz0>, x<qx>, x<qn0>
    umulh x<rz1>, x<qx>, x<qn0>
    madd x<rz1>, x<qy>, x<qn0>, x<rz1>
    madd x<rz1>, x<qx>, x<qn1>, x<rz1>
    ldp x<qx>, x<qy>, [sp, #176] // @slothy:reads=[ilow0]
    mul x<iz0>, x<qx>, x<qn0>
    umulh x<iz1>, x<qx>, x<qn0>
    madd x<iz1>, x<qy>, x<qn0>, x<iz1>
    madd x<iz1>, x<qx>, x<qn1>, x<iz1>
    ldp x<qn0>, x<qn1>, [x26, #16] // @slothy:reads=[neonconstants]
    ldp x<qx>, x<qy>, [sp, #144] // @slothy:reads=[rlow1]
    mul x<qlo>, x<qx>, x<qn0>
    umulh x<qhi>, x<qx>, x<qn0>
    madd x<qhi>, x<qy>, x<qn0>, x<qhi>
    madd x<qhi>, x<qx>, x<qn1>, x<qhi>
    adds x<rz0>, x<rz0>, x<qlo>
    adc x<rz1>, x<rz1>, x<qhi>
    ldp x<qx>, x<qy>, [sp, #192] // @slothy:reads=[ilow1]
    mul x<qlo>, x<qx>, x<qn0>
    umulh x<qhi>, x<qx>, x<qn0>
    madd x<qhi>, x<qy>, x<qn0>, x<qhi>
    madd x<qhi>, x<qx>, x<qn1>, x<qhi>
    adds x<iz0>, x<iz0>, x<qlo>
    adc x<iz1>, x<iz1>, x<qhi>
    ldp x<qn0>, x<qn1>, [x26, #32] // @slothy:reads=[neonconstants]
    ldp x<qx>, x<qy>, [sp, #160] // @slothy:reads=[rlow2]
    mul x<qlo>, x<qx>, x<qn0>
    umulh x<qhi>, x<qx>, x<qn0>
    madd x<qhi>, x<qy>, x<qn0>, x<qhi>
    madd x<qhi>, x<qx>, x<qn1>, x<qhi>
    adds x<rz0>, x<rz0>, x<qlo>
    adc x<rz1>, x<rz1>, x<qhi>
    lsr x<rdtop>, x<qy>, #32
    stp x<rz0>, x<rz1>, [sp, #160] // @slothy:writes=[rlow2]
    ldr q<rnrl2>, [sp, #160] // @slothy:reads=[rlow2]
    ldp x<qx>, x<qy>, [sp, #208] // @slothy:reads=[ilow2]
    mul x<qlo>, x<qx>, x<qn0>
    umulh x<qhi>, x<qx>, x<qn0>
    madd x<qhi>, x<qy>, x<qn0>, x<qhi>
    madd x<qhi>, x<qx>, x<qn1>, x<qhi>
    adds x<iz0>, x<iz0>, x<qlo>
    adc x<iz1>, x<iz1>, x<qhi>
    lsr x<idtop>, x<qy>, #32
    stp x<iz0>, x<iz1>, [sp, #208] // @slothy:writes=[ilow2]
    ldr q<inrl2>, [sp, #208] // @slothy:reads=[ilow2]
    ldr q<rnrl0>, [sp, #128] // @slothy:reads=[rlow0]
    ldr q<rnrl1>, [sp, #144] // @slothy:reads=[rlow1]
    ldr q<inrl0>, [sp, #176] // @slothy:reads=[ilow0]
    ldr q<inrl1>, [sp, #192] // @slothy:reads=[ilow1]
    add v<rdot4>.2d, v<idot4>.2d, v<pzero>.2d
    add v<rhi03>.2d, v<ihi03>.2d, v<pzero>.2d
    add v<rhi14>.2d, v<ihi14>.2d, v<pzero>.2d
    // Final paired destinations are (H12,H3) and (H13,H14).
    ldp q<nrk9>, q<nrk10>, [x26, #144] // @slothy:reads=[neonconstants]
    umlal v<rhi14>.2d, v<nrk10>.2s, v<rnrl0>.s[3]
    umlal v<ihi14>.2d, v<nrk10>.2s, v<inrl0>.s[3]
    umlal2 v<rhi14>.2d, v<nrk9>.4s, v<rnrl0>.s[2]
    umlal2 v<ihi14>.2d, v<nrk9>.4s, v<inrl0>.s[2]
    umlal v<rhi03>.2d, v<nrk9>.2s, v<rnrl0>.s[3]
    umlal v<ihi03>.2d, v<nrk9>.2s, v<inrl0>.s[3]
    ldp q<nrk7>, q<nrk8>, [x26, #112] // @slothy:reads=[neonconstants]
    umlal2 v<rhi03>.2d, v<nrk8>.4s, v<rnrl0>.s[2]
    umlal2 v<ihi03>.2d, v<nrk8>.4s, v<inrl0>.s[2]
    umlal v<rhi03>.2d, v<nrk8>.2s, v<rnrl0>.s[1]
    umlal v<ihi03>.2d, v<nrk8>.2s, v<inrl0>.s[1]
    umlal2 v<rhi03>.2d, v<nrk7>.4s, v<rnrl0>.s[0]
    umlal2 v<ihi03>.2d, v<nrk7>.4s, v<inrl0>.s[0]
    umlal v<rnro1a0>.2d, v<nrk7>.2s, v<rnrl0>.s[0]
    umlal v<inro1a0>.2d, v<nrk7>.2s, v<inrl0>.s[0]
    ldp q<nrk5>, q<nrk6>, [x26, #80] // @slothy:reads=[neonconstants]
    umlal2 v<rnro1a0>.2d, v<nrk6>.4s, v<rnrl0>.s[1]
    umlal2 v<inro1a0>.2d, v<nrk6>.4s, v<inrl0>.s[1]
    umlal2 v<rnre1a0>.2d, v<nrk6>.4s, v<rnrl0>.s[0]
    umlal2 v<inre1a0>.2d, v<nrk6>.4s, v<inrl0>.s[0]
    umlal v<rnro1a0>.2d, v<nrk6>.2s, v<rnrl0>.s[2]
    umlal v<inro1a0>.2d, v<nrk6>.2s, v<inrl0>.s[2]
    umlal v<rnre1a0>.2d, v<nrk6>.2s, v<rnrl0>.s[1]
    umlal v<inre1a0>.2d, v<nrk6>.2s, v<inrl0>.s[1]
    umlal2 v<rnro1a0>.2d, v<nrk5>.4s, v<rnrl0>.s[3]
    umlal2 v<inro1a0>.2d, v<nrk5>.4s, v<inrl0>.s[3]
    umlal2 v<rnre1a0>.2d, v<nrk5>.4s, v<rnrl0>.s[2]
    umlal2 v<inre1a0>.2d, v<nrk5>.4s, v<inrl0>.s[2]
    umlal v<rnre1a0>.2d, v<nrk5>.2s, v<rnrl0>.s[3]
    umlal v<inre1a0>.2d, v<nrk5>.2s, v<inrl0>.s[3]
    umlal v<rao0>.2d, v<nrk5>.2s, v<rnrl0>.s[0]
    umlal v<iao0>.2d, v<nrk5>.2s, v<inrl0>.s[0]
    ldp q<nrk3>, q<nrk4>, [x26, #48] // @slothy:reads=[neonconstants]
    umlal2 v<rao0>.2d, v<nrk4>.4s, v<rnrl0>.s[1]
    umlal2 v<iao0>.2d, v<nrk4>.4s, v<inrl0>.s[1]
    umlal2 v<rae0>.2d, v<nrk4>.4s, v<rnrl0>.s[0]
    umlal2 v<iae0>.2d, v<nrk4>.4s, v<inrl0>.s[0]
    umlal v<rao0>.2d, v<nrk4>.2s, v<rnrl0>.s[2]
    umlal v<iao0>.2d, v<nrk4>.2s, v<inrl0>.s[2]
    umlal v<rae0>.2d, v<nrk4>.2s, v<rnrl0>.s[1]
    umlal v<iae0>.2d, v<nrk4>.2s, v<inrl0>.s[1]
    umlal2 v<rao0>.2d, v<nrk3>.4s, v<rnrl0>.s[3]
    umlal2 v<iao0>.2d, v<nrk3>.4s, v<inrl0>.s[3]
    umlal2 v<rae0>.2d, v<nrk3>.4s, v<rnrl0>.s[2]
    umlal2 v<iae0>.2d, v<nrk3>.4s, v<inrl0>.s[2]
    umlal v<rae0>.2d, v<nrk3>.2s, v<rnrl0>.s[3]
    umlal v<iae0>.2d, v<nrk3>.2s, v<inrl0>.s[3]
    ldp q<nrk17>, q<nrk18>, [x26, #272] // @slothy:reads=[neonconstants]
    umlal v<rhi14>.2d, v<nrk18>.2s, v<rnrl1>.s[3]
    umlal v<ihi14>.2d, v<nrk18>.2s, v<inrl1>.s[3]
    umlal2 v<rhi14>.2d, v<nrk17>.4s, v<rnrl1>.s[2]
    umlal2 v<ihi14>.2d, v<nrk17>.4s, v<inrl1>.s[2]
    umlal v<rhi03>.2d, v<nrk17>.2s, v<rnrl1>.s[3]
    umlal v<ihi03>.2d, v<nrk17>.2s, v<inrl1>.s[3]
    ldp q<nrk15>, q<nrk16>, [x26, #240] // @slothy:reads=[neonconstants]
    umlal2 v<rhi03>.2d, v<nrk16>.4s, v<rnrl1>.s[2]
    umlal2 v<ihi03>.2d, v<nrk16>.4s, v<inrl1>.s[2]
    umlal v<rhi03>.2d, v<nrk16>.2s, v<rnrl1>.s[1]
    umlal v<ihi03>.2d, v<nrk16>.2s, v<inrl1>.s[1]
    umlal2 v<rhi03>.2d, v<nrk15>.4s, v<rnrl1>.s[0]
    umlal2 v<ihi03>.2d, v<nrk15>.4s, v<inrl1>.s[0]
    umlal v<rnro1a0>.2d, v<nrk15>.2s, v<rnrl1>.s[0]
    umlal v<inro1a0>.2d, v<nrk15>.2s, v<inrl1>.s[0]
    ldp q<nrk13>, q<nrk14>, [x26, #208] // @slothy:reads=[neonconstants]
    umlal2 v<rnro1a0>.2d, v<nrk14>.4s, v<rnrl1>.s[1]
    umlal2 v<inro1a0>.2d, v<nrk14>.4s, v<inrl1>.s[1]
    umlal2 v<rnre1a0>.2d, v<nrk14>.4s, v<rnrl1>.s[0]
    umlal2 v<inre1a0>.2d, v<nrk14>.4s, v<inrl1>.s[0]
    umlal v<rnro1a0>.2d, v<nrk14>.2s, v<rnrl1>.s[2]
    umlal v<inro1a0>.2d, v<nrk14>.2s, v<inrl1>.s[2]
    umlal v<rnre1a0>.2d, v<nrk14>.2s, v<rnrl1>.s[1]
    umlal v<inre1a0>.2d, v<nrk14>.2s, v<inrl1>.s[1]
    umlal2 v<rnro1a0>.2d, v<nrk13>.4s, v<rnrl1>.s[3]
    umlal2 v<inro1a0>.2d, v<nrk13>.4s, v<inrl1>.s[3]
    umlal2 v<rnre1a0>.2d, v<nrk13>.4s, v<rnrl1>.s[2]
    umlal2 v<inre1a0>.2d, v<nrk13>.4s, v<inrl1>.s[2]
    umlal v<rnre1a0>.2d, v<nrk13>.2s, v<rnrl1>.s[3]
    umlal v<inre1a0>.2d, v<nrk13>.2s, v<inrl1>.s[3]
    umlal v<rao0>.2d, v<nrk13>.2s, v<rnrl1>.s[0]
    umlal v<iao0>.2d, v<nrk13>.2s, v<inrl1>.s[0]
    ldp q<nrk11>, q<nrk12>, [x26, #176] // @slothy:reads=[neonconstants]
    umlal2 v<rao0>.2d, v<nrk12>.4s, v<rnrl1>.s[1]
    umlal2 v<iao0>.2d, v<nrk12>.4s, v<inrl1>.s[1]
    umlal2 v<rae0>.2d, v<nrk12>.4s, v<rnrl1>.s[0]
    umlal2 v<iae0>.2d, v<nrk12>.4s, v<inrl1>.s[0]
    umlal v<rao0>.2d, v<nrk12>.2s, v<rnrl1>.s[2]
    umlal v<iao0>.2d, v<nrk12>.2s, v<inrl1>.s[2]
    umlal v<rae0>.2d, v<nrk12>.2s, v<rnrl1>.s[1]
    umlal v<iae0>.2d, v<nrk12>.2s, v<inrl1>.s[1]
    umlal2 v<rao0>.2d, v<nrk11>.4s, v<rnrl1>.s[3]
    umlal2 v<iao0>.2d, v<nrk11>.4s, v<inrl1>.s[3]
    umlal2 v<rae0>.2d, v<nrk11>.4s, v<rnrl1>.s[2]
    umlal2 v<iae0>.2d, v<nrk11>.4s, v<inrl1>.s[2]
    umlal v<rae0>.2d, v<nrk11>.2s, v<rnrl1>.s[3]
    umlal v<iae0>.2d, v<nrk11>.2s, v<inrl1>.s[3]
    ldp q<nrk25>, q<nrk26>, [x26, #400] // @slothy:reads=[neonconstants]
    umlal v<rhi14>.2d, v<nrk26>.2s, v<rnrl2>.s[3]
    umlal v<ihi14>.2d, v<nrk26>.2s, v<inrl2>.s[3]
    umlal2 v<rhi14>.2d, v<nrk25>.4s, v<rnrl2>.s[2]
    umlal2 v<ihi14>.2d, v<nrk25>.4s, v<inrl2>.s[2]
    umlal v<rhi03>.2d, v<nrk25>.2s, v<rnrl2>.s[3]
    umlal v<ihi03>.2d, v<nrk25>.2s, v<inrl2>.s[3]
    ldp q<nrk23>, q<nrk24>, [x26, #368] // @slothy:reads=[neonconstants]
    umlal2 v<rhi03>.2d, v<nrk24>.4s, v<rnrl2>.s[2]
    umlal2 v<ihi03>.2d, v<nrk24>.4s, v<inrl2>.s[2]
    umlal v<rhi03>.2d, v<nrk24>.2s, v<rnrl2>.s[1]
    umlal v<ihi03>.2d, v<nrk24>.2s, v<inrl2>.s[1]
    umlal2 v<rhi03>.2d, v<nrk23>.4s, v<rnrl2>.s[0]
    umlal2 v<ihi03>.2d, v<nrk23>.4s, v<inrl2>.s[0]
    umlal v<rnro1a0>.2d, v<nrk23>.2s, v<rnrl2>.s[0]
    umlal v<inro1a0>.2d, v<nrk23>.2s, v<inrl2>.s[0]
    ldp q<nrk21>, q<nrk22>, [x26, #336] // @slothy:reads=[neonconstants]
    umlal2 v<rnro1a0>.2d, v<nrk22>.4s, v<rnrl2>.s[1]
    umlal2 v<inro1a0>.2d, v<nrk22>.4s, v<inrl2>.s[1]
    umlal2 v<rnre1a0>.2d, v<nrk22>.4s, v<rnrl2>.s[0]
    umlal2 v<inre1a0>.2d, v<nrk22>.4s, v<inrl2>.s[0]
    umlal v<rnro1a0>.2d, v<nrk22>.2s, v<rnrl2>.s[2]
    umlal v<inro1a0>.2d, v<nrk22>.2s, v<inrl2>.s[2]
    umlal v<rnre1a0>.2d, v<nrk22>.2s, v<rnrl2>.s[1]
    umlal v<inre1a0>.2d, v<nrk22>.2s, v<inrl2>.s[1]
    umlal2 v<rnro1a0>.2d, v<nrk21>.4s, v<rnrl2>.s[3]
    umlal2 v<inro1a0>.2d, v<nrk21>.4s, v<inrl2>.s[3]
    umlal2 v<rnre1a0>.2d, v<nrk21>.4s, v<rnrl2>.s[2]
    umlal2 v<inre1a0>.2d, v<nrk21>.4s, v<inrl2>.s[2]
    umlal v<rnre1a0>.2d, v<nrk21>.2s, v<rnrl2>.s[3]
    umlal v<inre1a0>.2d, v<nrk21>.2s, v<inrl2>.s[3]
    umlal v<rao0>.2d, v<nrk21>.2s, v<rnrl2>.s[0]
    umlal v<iao0>.2d, v<nrk21>.2s, v<inrl2>.s[0]
    ldp q<nrk19>, q<nrk20>, [x26, #304] // @slothy:reads=[neonconstants]
    umlal2 v<rao0>.2d, v<nrk20>.4s, v<rnrl2>.s[1]
    umlal2 v<iao0>.2d, v<nrk20>.4s, v<inrl2>.s[1]
    umlal2 v<rae0>.2d, v<nrk20>.4s, v<rnrl2>.s[0]
    umlal2 v<iae0>.2d, v<nrk20>.4s, v<inrl2>.s[0]
    umlal v<rao0>.2d, v<nrk20>.2s, v<rnrl2>.s[2]
    umlal v<iao0>.2d, v<nrk20>.2s, v<inrl2>.s[2]
    umlal v<rae0>.2d, v<nrk20>.2s, v<rnrl2>.s[1]
    umlal v<iae0>.2d, v<nrk20>.2s, v<inrl2>.s[1]
    umlal2 v<rao0>.2d, v<nrk19>.4s, v<rnrl2>.s[3]
    umlal2 v<iao0>.2d, v<nrk19>.4s, v<inrl2>.s[3]
    umlal2 v<rae0>.2d, v<nrk19>.4s, v<rnrl2>.s[2]
    umlal2 v<iae0>.2d, v<nrk19>.4s, v<inrl2>.s[2]
    umlal v<rae0>.2d, v<nrk19>.2s, v<rnrl2>.s[3]
    umlal v<iae0>.2d, v<nrk19>.2s, v<inrl2>.s[3]
    uzp2 v<tops>.8h, v<rnrl0>.8h, v<rnrl1>.8h
    uzp2 v<rbytes>.16b, v<tops>.16b, v<tops>.16b
    uzp2 v<tops>.8h, v<inrl0>.8h, v<inrl1>.8h
    uzp2 v<ibytes>.16b, v<tops>.16b, v<tops>.16b
    ldp q<nrk27>, q<nrk28>, [x26, #432] // @slothy:reads=[neonconstants]
    ldr q<nrk29>, [x26, #464] // @slothy:reads=[neonconstants]
    udot v<rdot2>.4s, v<nrk27>.16b, v<rbytes>.4b[0]
    udot v<idot2>.4s, v<nrk27>.16b, v<ibytes>.4b[0]
    udot v<rdot3>.4s, v<nrk28>.16b, v<rbytes>.4b[0]
    udot v<idot3>.4s, v<nrk28>.16b, v<ibytes>.4b[0]
    udot v<rdot4>.4s, v<nrk29>.16b, v<rbytes>.4b[0]
    udot v<idot4>.4s, v<nrk29>.16b, v<ibytes>.4b[0]
    ldp q<nrk30>, q<nrk31>, [x26, #480] // @slothy:reads=[neonconstants]
    ldr q<nrk32>, [x26, #512] // @slothy:reads=[neonconstants]
    udot v<rdot2>.4s, v<nrk30>.16b, v<rbytes>.4b[1]
    udot v<idot2>.4s, v<nrk30>.16b, v<ibytes>.4b[1]
    udot v<rdot3>.4s, v<nrk31>.16b, v<rbytes>.4b[1]
    udot v<idot3>.4s, v<nrk31>.16b, v<ibytes>.4b[1]
    udot v<rdot4>.4s, v<nrk32>.16b, v<rbytes>.4b[1]
    udot v<idot4>.4s, v<nrk32>.16b, v<ibytes>.4b[1]
    uzp2 v<tops>.8h, v<rnrl2>.8h, v<rnrl2>.8h
    uzp2 v<rbytes>.16b, v<tops>.16b, v<tops>.16b
    uzp2 v<tops>.8h, v<inrl2>.8h, v<inrl2>.8h
    uzp2 v<ibytes>.16b, v<tops>.16b, v<tops>.16b
    ldp q<nrk33>, q<nrk34>, [x26, #528] // @slothy:reads=[neonconstants]
    ldr q<nrk35>, [x26, #560] // @slothy:reads=[neonconstants]
    udot v<rdot2>.4s, v<nrk33>.16b, v<rbytes>.4b[0]
    udot v<idot2>.4s, v<nrk33>.16b, v<ibytes>.4b[0]
    udot v<rdot3>.4s, v<nrk34>.16b, v<rbytes>.4b[0]
    udot v<idot3>.4s, v<nrk34>.16b, v<ibytes>.4b[0]
    udot v<rdot4>.4s, v<nrk35>.16b, v<rbytes>.4b[0]
    udot v<idot4>.4s, v<nrk35>.16b, v<ibytes>.4b[0]
    mov x<roundup>, #4294967295
    // ceil(P3/S) recovers the exact discarded-word carry, apart from h3*S/2.
    ushr v<rah0>.4s, v<rdot2>.4s, #15
    ushr v<rah1>.4s, v<rdot3>.4s, #15
    ushr v<rah2>.4s, v<rdot4>.4s, #15
    umov x<exact>, v<rhi03>.d[1]
    umov x<h23>, v<rah2>.d[1]
    add x<raw3>, x<exact>, x<rdtop>
    add x<raw3>, x<raw3>, x<h23>, lsl #31
    add x<ceil3>, x<raw3>, x<roundup>
    add x<rnrsc0>, x<rnrsc0>, x<ceil3>, lsr #32
    zip1 v<ratop>.2d, v<rhi03>.2d, v<rhi14>.2d
    umov x<ratopword>, v<rhi14>.d[1]
    ext v<past>.16b, v<rah2>.16b, v<rah0>.16b, #12
    shl v<even>.2d, v<past>.2d, #31
    shl v<odd>.2d, v<rah0>.2d, #31
    add v<rae0>.2d, v<rae0>.2d, v<even>.2d
    add v<rao0>.2d, v<rao0>.2d, v<odd>.2d
    ext v<past>.16b, v<rah0>.16b, v<rah1>.16b, #12
    shl v<even>.2d, v<past>.2d, #31
    shl v<odd>.2d, v<rah1>.2d, #31
    add v<rnre1a0>.2d, v<rnre1a0>.2d, v<even>.2d
    add v<rnro1a0>.2d, v<rnro1a0>.2d, v<odd>.2d
    ext v<prev>.16b, v<rah1>.16b, v<rah2>.16b, #12
    zip1 v<lastpair>.2d, v<prev>.2d, v<rah2>.2d
    shl v<lastpair>.2d, v<lastpair>.2d, #31
    add v<ratop>.2d, v<ratop>.2d, v<lastpair>.2d
    umov w<lastcarry>, v<rah2>.s[1]
    add x<ratopword>, x<ratopword>, x<lastcarry>, lsl #31
    // ceil(P3/S) recovers the exact discarded-word carry, apart from h3*S/2.
    ushr v<iah0>.4s, v<idot2>.4s, #15
    ushr v<iah1>.4s, v<idot3>.4s, #15
    ushr v<iah2>.4s, v<idot4>.4s, #15
    umov x<exact>, v<ihi03>.d[1]
    umov x<h23>, v<iah2>.d[1]
    add x<raw3>, x<exact>, x<idtop>
    add x<raw3>, x<raw3>, x<h23>, lsl #31
    add x<ceil3>, x<raw3>, x<roundup>
    add x<inrsc0>, x<inrsc0>, x<ceil3>, lsr #32
    zip1 v<iatop>.2d, v<ihi03>.2d, v<ihi14>.2d
    umov x<iatopword>, v<ihi14>.d[1]
    ext v<past>.16b, v<iah2>.16b, v<iah0>.16b, #12
    shl v<even>.2d, v<past>.2d, #31
    shl v<odd>.2d, v<iah0>.2d, #31
    add v<iae0>.2d, v<iae0>.2d, v<even>.2d
    add v<iao0>.2d, v<iao0>.2d, v<odd>.2d
    ext v<past>.16b, v<iah0>.16b, v<iah1>.16b, #12
    shl v<even>.2d, v<past>.2d, #31
    shl v<odd>.2d, v<iah1>.2d, #31
    add v<inre1a0>.2d, v<inre1a0>.2d, v<even>.2d
    add v<inro1a0>.2d, v<inro1a0>.2d, v<odd>.2d
    ext v<prev>.16b, v<iah1>.16b, v<iah2>.16b, #12
    zip1 v<lastpair>.2d, v<prev>.2d, v<iah2>.2d
    shl v<lastpair>.2d, v<lastpair>.2d, #31
    add v<iatop>.2d, v<iatop>.2d, v<lastpair>.2d
    umov w<lastcarry>, v<iah2>.s[1]
    add x<iatopword>, x<iatopword>, x<lastcarry>, lsl #31
    // Absorb the exact high 128-bit diagonal into the even columns.
    ldp x<da0>, x<da1>, [sp, #400] // @slothy:reads=[pgfd]
    ldp x<db0>, x<db1>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<dd2>, x<da0>, x<db0>
    umulh x<dd3>, x<da0>, x<db0>
    mul x<dd4>, x<da1>, x<db1>
    umulh x<dd5>, x<da1>, x<db1>
    mul x<dlo>, x<da0>, x<db1>
    umulh x<dhi>, x<da0>, x<db1>
    adds x<dd3>, x<dd3>, x<dlo>
    adcs x<dd4>, x<dd4>, x<dhi>
    adc x<dd5>, x<dd5>, xzr
    mul x<dlo>, x<da1>, x<db0>
    umulh x<dhi>, x<da1>, x<db0>
    adds x<dd3>, x<dd3>, x<dlo>
    adcs x<dd4>, x<dd4>, x<dhi>
    adc x<dd5>, x<dd5>, xzr
    str q<iae0>, [sp, #432] // @slothy:writes=[transfer]
    ldp x<pa0>, x<pa2>, [sp, #432] // @slothy:reads=[transfer]
    add x<pa0>, x<pa0>, x<inrsc0>
    str q<inre1a0>, [sp, #448] // @slothy:writes=[pack1]
    ldp x<pa4>, x<pa6>, [sp, #448] // @slothy:reads=[pack1]
    adds x<dd2>, x<dd2>, x<pa4>
    adcs x<dd3>, x<dd3>, x<pa6>
    str q<iatop>, [sp, #464] // @slothy:writes=[pack2]
    ldp x<pa8>, x<pa9>, [sp, #464] // @slothy:reads=[pack2]
    adcs x<dd4>, x<dd4>, x<pa8>
    adc x<dd5>, x<dd5>, x<iatopword>
    str q<iao0>, [sp, #480] // @slothy:writes=[pack3]
    ldp x<pa1>, x<pa3>, [sp, #480] // @slothy:reads=[pack3]
    str q<inro1a0>, [sp, #496] // @slothy:writes=[pack4]
    ldp x<pa5>, x<pa7>, [sp, #496] // @slothy:reads=[pack4]
    lsl x<shift>, x<pa1>, #32
    adds x<nrword0>, x<pa0>, x<shift>
    extr x<shift>, x<pa3>, x<pa1>, #32
    adcs x<nrword1>, x<pa2>, x<shift>
    extr x<shift>, x<pa5>, x<pa3>, #32
    adcs x<nrword2>, x<dd2>, x<shift>
    extr x<shift>, x<pa7>, x<pa5>, #32
    adcs x<nrword3>, x<dd3>, x<shift>
    extr x<shift>, x<pa9>, x<pa7>, #32
    adcs x<nrword4>, x<dd4>, x<shift>
    lsr x<shift>, x<pa9>, #32
    adc x<nrword5>, x<dd5>, x<shift>
    // Conditionally subtract 1*p.
    subs x<nrdiff0>, x<nrword0>, x19
    sbcs x<nrdiff1>, x<nrword1>, x20
    sbcs x<nrdiff2>, x<nrword2>, x21
    sbcs x<nrdiff3>, x<nrword3>, x22
    sbcs x<nrdiff4>, x<nrword4>, x23
    sbcs x<nrdiff5>, x<nrword5>, x24
    csel x<nrword0>, x<nrdiff0>, x<nrword0>, cs
    csel x<nrword1>, x<nrdiff1>, x<nrword1>, cs
    csel x<nrword2>, x<nrdiff2>, x<nrword2>, cs
    csel x<nrword3>, x<nrdiff3>, x<nrword3>, cs
    csel x<nrword4>, x<nrdiff4>, x<nrword4>, cs
    csel x<nrword5>, x<nrdiff5>, x<nrword5>, cs
    stp x<nrword0>, x<nrword1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<nrword2>, x<nrword3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<nrword4>, x<nrword5>, [x0, #80] // @slothy:writes=[field_buffers]
    // Absorb the exact high 128-bit diagonal into the even columns.
    ldp x<da0>, x<da1>, [sp, #352] // @slothy:reads=[pgcd]
    ldp x<db0>, x<db1>, [sp, #304] // @slothy:reads=[pgnb]
    mul x<dd2>, x<da0>, x<db0>
    umulh x<dd3>, x<da0>, x<db0>
    mul x<dd4>, x<da1>, x<db1>
    umulh x<dd5>, x<da1>, x<db1>
    mul x<dlo>, x<da0>, x<db1>
    umulh x<dhi>, x<da0>, x<db1>
    adds x<dd3>, x<dd3>, x<dlo>
    adcs x<dd4>, x<dd4>, x<dhi>
    adc x<dd5>, x<dd5>, xzr
    mul x<dlo>, x<da1>, x<db0>
    umulh x<dhi>, x<da1>, x<db0>
    adds x<dd3>, x<dd3>, x<dlo>
    adcs x<dd4>, x<dd4>, x<dhi>
    adc x<dd5>, x<dd5>, xzr
    str q<rae0>, [sp, #432] // @slothy:writes=[transfer]
    ldp x<pa0>, x<pa2>, [sp, #432] // @slothy:reads=[transfer]
    add x<pa0>, x<pa0>, x<rnrsc0>
    str q<rnre1a0>, [sp, #448] // @slothy:writes=[pack1]
    ldp x<pa4>, x<pa6>, [sp, #448] // @slothy:reads=[pack1]
    adds x<dd2>, x<dd2>, x<pa4>
    adcs x<dd3>, x<dd3>, x<pa6>
    str q<ratop>, [sp, #464] // @slothy:writes=[pack2]
    ldp x<pa8>, x<pa9>, [sp, #464] // @slothy:reads=[pack2]
    adcs x<dd4>, x<dd4>, x<pa8>
    adc x<dd5>, x<dd5>, x<ratopword>
    str q<rao0>, [sp, #480] // @slothy:writes=[pack3]
    ldp x<pa1>, x<pa3>, [sp, #480] // @slothy:reads=[pack3]
    str q<rnro1a0>, [sp, #496] // @slothy:writes=[pack4]
    ldp x<pa5>, x<pa7>, [sp, #496] // @slothy:reads=[pack4]
    lsl x<shift>, x<pa1>, #32
    adds x<nrword0>, x<pa0>, x<shift>
    extr x<shift>, x<pa3>, x<pa1>, #32
    adcs x<nrword1>, x<pa2>, x<shift>
    extr x<shift>, x<pa5>, x<pa3>, #32
    adcs x<nrword2>, x<dd2>, x<shift>
    extr x<shift>, x<pa7>, x<pa5>, #32
    adcs x<nrword3>, x<dd3>, x<shift>
    extr x<shift>, x<pa9>, x<pa7>, #32
    adcs x<nrword4>, x<dd4>, x<shift>
    lsr x<shift>, x<pa9>, #32
    adc x<nrword5>, x<dd5>, x<shift>
    // Conditionally subtract 1*p.
    subs x<nrdiff0>, x<nrword0>, x19
    sbcs x<nrdiff1>, x<nrword1>, x20
    sbcs x<nrdiff2>, x<nrword2>, x21
    sbcs x<nrdiff3>, x<nrword3>, x22
    sbcs x<nrdiff4>, x<nrword4>, x23
    sbcs x<nrdiff5>, x<nrword5>, x24
    csel x<nrword0>, x<nrdiff0>, x<nrword0>, cs
    csel x<nrword1>, x<nrdiff1>, x<nrword1>, cs
    csel x<nrword2>, x<nrdiff2>, x<nrword2>, cs
    csel x<nrword3>, x<nrdiff3>, x<nrword3>, cs
    csel x<nrword4>, x<nrdiff4>, x<nrword4>, cs
    csel x<nrword5>, x<nrdiff5>, x<nrword5>, cs
    stp x<nrword0>, x<nrword1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<nrword2>, x<nrword3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<nrword4>, x<nrword5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #512
    ret
.size febls12_m0xd201000000010000_fp2_montmul, . - febls12_m0xd201000000010000_fp2_montmul
.section .rodata
.p2align 4
.Lconstants:
.quad 0xb9feffffffffaaab
.quad 0x1eabfffeb153ffff
.quad 0x6730d2a0f6b0f624
.quad 0x64774b84f38512bf
.quad 0x4b1ba7b6434bacd7
.quad 0x1a0111ea397fe69a
.p2align 4
.Lbls_neon_pick0:
    .word 4294967040, 4294901761, 4278190338, 66051
.Lbls_neon_pick1:
    .word 16909060, 33752069, 50595078, 67438087
.Lbls_neon_pick2:
    .word 84281096, 101124105, 117967114, 134810123
.Lbls_neon_pick3:
    .word 151653375, 168558591, 201326591, 4294967295
.p2align 4
.Lbls_neonred:
.Lbls_neonred_0:
    .word 3798519640, 1756567294, 4272618644, 3467665670
.Lbls_neonred_1:
    .word 3370322760, 384773872, 2394086220, 434948622
.Lbls_neonred_2:
    .word 4294770685, 2314469372, 3654357992, 678091666
.Lbls_neonred_3:
    .word 426853325, 562153422, 1017818917, 3670093309
.Lbls_neonred_4:
    .word 562153422, 338106177, 3670093309, 3249514531
.Lbls_neonred_5:
    .word 338106177, 507877737, 3249514531, 1088348994
.Lbls_neonred_6:
    .word 507877737, 3191950707, 1088348994, 3057323664
.Lbls_neonred_7:
    .word 3191950707, 44181570, 0, 562153422
.Lbls_neonred_8:
    .word 44181570, 1017818917, 3057323664, 426853325
.Lbls_neonred_9:
    .word 3191950707, 4188344376, 44181570, 0
.Lbls_neonred_10:
    .word 3057323664, 44181570, 0, 0
.Lbls_neonred_11:
    .word 3276310694, 2412157759, 1316090329, 1009626489
.Lbls_neonred_12:
    .word 2412157759, 78874170, 1009626489, 3510782361
.Lbls_neonred_13:
    .word 78874170, 222395008, 3510782361, 803418254
.Lbls_neonred_14:
    .word 222395008, 2870821871, 803418254, 3641149143
.Lbls_neonred_15:
    .word 2870821871, 68879755, 0, 2412157759
.Lbls_neonred_16:
    .word 68879755, 1316090329, 3641149143, 3276310694
.Lbls_neonred_17:
    .word 2870821871, 371304168, 68879755, 0
.Lbls_neonred_18:
    .word 3641149143, 68879755, 0, 0
.Lbls_neonred_19:
    .word 3120496639, 514588670, 2975072255, 4138792484
.Lbls_neonred_20:
    .word 514588670, 1731252896, 4138792484, 4085584575
.Lbls_neonred_21:
    .word 1731252896, 1685539716, 4085584575, 1129032919
.Lbls_neonred_22:
    .word 1685539716, 1260103606, 1129032919, 964683418
.Lbls_neonred_23:
    .word 1260103606, 436277738, 0, 514588670
.Lbls_neonred_24:
    .word 436277738, 2975072255, 964683418, 3120496639
.Lbls_neonred_25:
    .word 1260103606, 4294945451, 436277738, 0
.Lbls_neonred_26:
    .word 964683418, 436277738, 0, 0
.Lbls_neonred_27:
    .word 423371226, 1008851476, 567940289, 3658793246
.Lbls_neonred_28:
    .word 348200512, 3239985342, 507559606, 1086240258
.Lbls_neonred_29:
    .word 3199599104, 3053584384, 16324924, 4179180577
.Lbls_neonred_30:
    .word 3276705596, 1318009860, 2403075281, 1006948621
.Lbls_neonred_31:
    .word 80809263, 3507302315, 221227993, 799791364
.Lbls_neonred_32:
    .word 2883126272, 3640918016, 1491790, 381898383
.Lbls_neonred_33:
    .word 3115392758, 2971596391, 519464947, 4134007652
.Lbls_neonred_34:
    .word 1744004163, 4083434315, 1682131769, 1129003290
.Lbls_neonred_35:
    .word 1262033408, 958005248, 16759217, 4290359582
.section .note.GNU-stack,"",%progbits
