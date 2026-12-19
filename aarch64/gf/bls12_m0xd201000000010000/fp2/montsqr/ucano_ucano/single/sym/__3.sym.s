// @id: gf_bls12_m0xd201000000010000_fp2_montsqr__3
// @tags: bls12-381, fp2, montsqr, ucano-ucano, fused
// @parent: __0
// @note: Fuse the two products with the high columns of both residue matrices.
// @frame-bytes: 512

// x0 = out, x1 = a. Two canonical Montgomery coefficients, R = 2^384, u^2=-1.
// Reduce (a0+a1)(a0-a1+p) and 2*a0*a1. Read both coefficients before committing.
// The combined high projection leaves every corrected column below 2^64.
// Preserve x19-x26 and d8-d15 in the first 128 bytes, then use fixed local scratch.
.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montsqr
.type febls12_m0xd201000000010000_fp2_montsqr, %function
febls12_m0xd201000000010000_fp2_montsqr:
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
    // The sum of the factors in each product is below 3p.
    // Each product is below 9p^2/4. One subtraction suffices.
    // Form a+b, a-b+p and twice one coefficient before overwriting either input.
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x1, #48] // @slothy:reads=[field_buffers]
    adds x<psum0>, x<a0>, x<b0>
    adcs x<psum1>, x<a1>, x<b1>
    stp x<psum0>, x<psum1>, [sp, #224] // @slothy:writes=[pfsum]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x1, #64] // @slothy:reads=[field_buffers]
    adcs x<psum0>, x<a2>, x<b2>
    adcs x<psum1>, x<a3>, x<b3>
    stp x<psum0>, x<psum1>, [sp, #240] // @slothy:writes=[pfsum]
    ldp x<a4>, x<a5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<b4>, x<b5>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<psum0>, x<a4>, x<b4>
    adc x<psum1>, x<a5>, x<b5>
    stp x<psum0>, x<psum1>, [sp, #256] // @slothy:writes=[pfsum]
    lsl x<tw0>, x<a0>, #1
    extr x<tw1>, x<a1>, x<a0>, #63
    stp x<tw0>, x<tw1>, [sp, #320] // @slothy:writes=[pftwice]
    extr x<tw0>, x<a2>, x<a1>, #63
    extr x<tw1>, x<a3>, x<a2>, #63
    stp x<tw0>, x<tw1>, [sp, #336] // @slothy:writes=[pftwice]
    extr x<tw0>, x<a4>, x<a3>, #63
    extr x<tw1>, x<a5>, x<a4>, #63
    stp x<tw0>, x<tw1>, [sp, #352] // @slothy:writes=[pftwice]
    subs x<pdiff0>, x<a0>, x<b0>
    sbcs x<pdiff1>, x<a1>, x<b1>
    sbcs x<pdiff2>, x<a2>, x<b2>
    sbcs x<pdiff3>, x<a3>, x<b3>
    sbcs x<pdiff4>, x<a4>, x<b4>
    sbc x<pdiff5>, x<a5>, x<b5>
    adds x<pdiff0>, x<pdiff0>, x19
    adcs x<pdiff1>, x<pdiff1>, x20
    stp x<pdiff0>, x<pdiff1>, [sp, #272] // @slothy:writes=[pfdiff]
    adcs x<pdiff2>, x<pdiff2>, x21
    adcs x<pdiff3>, x<pdiff3>, x22
    stp x<pdiff2>, x<pdiff3>, [sp, #288] // @slothy:writes=[pfdiff]
    adcs x<pdiff4>, x<pdiff4>, x23
    adc x<pdiff5>, x<pdiff5>, x24
    stp x<pdiff4>, x<pdiff5>, [sp, #304] // @slothy:writes=[pfdiff]
    movi v<pzero>.16b, #0
    ldr q<ppick0>, .Lbls_neon_pick0
    ldr q<ppick1>, .Lbls_neon_pick1
    ldr q<ppick2>, .Lbls_neon_pick2
    // Triangular low 256 bits. Preserve the fifth word modulo W.
    ldp x<tb0>, x<tb1>, [sp, #272] // @slothy:reads=[pfdiff]
    ldp x<tb2>, x<tb3>, [sp, #288] // @slothy:reads=[pfdiff]
    ldp x<ta0>, x<ta1>, [sp, #224] // @slothy:reads=[pfsum]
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
    stp x<lo0>, x<lo1>, [sp, #128] // @slothy:writes=[rlow0]
    ldp x<ta2>, x<ta3>, [sp, #240] // @slothy:reads=[pfsum]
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
    stp x<lo2>, x<lo3>, [sp, #144] // @slothy:writes=[rlow1]
    // The two diagonal blocks stay outside C and its top-byte dots.
    ldp q<ma0>, q<ma1>, [sp, #272] // @slothy:reads=[pfdiff]
    ldr q<ma2>, [sp, #304] // @slothy:reads=[pfdiff]
    uzp2 v<thi>.8h, v<ma0>.8h, v<ma1>.8h
    uzp2 v<tlo>.8h, v<ma2>.8h, v<pzero>.8h
    uzp2 v<matop>.16b, v<thi>.16b, v<tlo>.16b
    ldp q<mb0>, q<mb1>, [sp, #224] // @slothy:reads=[pfsum]
    ldr q<mb2>, [sp, #256] // @slothy:reads=[pfsum]
    uzp2 v<thi>.8h, v<mb0>.8h, v<mb1>.8h
    uzp2 v<tlo>.8h, v<mb2>.8h, v<pzero>.8h
    uzp2 v<mbtop>.16b, v<thi>.16b, v<tlo>.16b
    ldr q<ppick3>, .Lbls_neon_pick3
    tbl v<mplot0>.16b, {v<matop>.16b}, v<ppick0>.16b
    tbl v<mplot1>.16b, {v<matop>.16b}, v<ppick1>.16b
    tbl v<mplot2>.16b, {v<matop>.16b}, v<ppick2>.16b
    tbl v<mplot3>.16b, {v<matop>.16b}, v<ppick3>.16b
    movi v<rdot1>.16b, #0
    udot v<rdot1>.4s, v<mplot2>.16b, v<mbtop>.4b[0]
    udot v<rdot1>.4s, v<mplot1>.16b, v<mbtop>.4b[1]
    udot v<rdot1>.4s, v<mplot0>.16b, v<mbtop>.4b[2]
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
    uzp1 v<mf0>.4s, v<ma1>.4s, v<ma2>.4s
    umlal2 v<pc10>.2d, v<mf0>.4s, v<mb0>.s[0]
    uzp2 v<mf1>.4s, v<ma1>.4s, v<ma2>.4s
    zip2 v<edge2>.4s, v<pzero>.4s, v<mf1>.4s
    umlal v<pc10>.2d, v<edge2>.2s, v<mb0>.s[1]
    ext v<mfm0>.16b, v<pzero>.16b, v<mf0>.16b, #12
    umlal2 v<pc10>.2d, v<mfm0>.4s, v<mb0>.s[2]
    uzp2 v<me1>.4s, v<ma0>.4s, v<ma1>.4s
    zip2 v<edge1>.4s, v<pzero>.4s, v<me1>.4s
    umlal2 v<pc10>.2d, v<edge1>.4s, v<mb0>.s[3]
    umlal v<pc10>.2d, v<mf0>.2s, v<mb1>.s[0]
    umlal v<pc10>.2d, v<edge1>.2s, v<mb1>.s[1]
    uzp1 v<me0>.4s, v<ma0>.4s, v<ma1>.4s
    ext v<mep0>.16b, v<me0>.16b, v<pzero>.16b, #4
    umlal v<pc10>.2d, v<mep0>.2s, v<mb1>.s[2]
    zip1 v<edge0>.4s, v<pzero>.4s, v<me1>.4s
    umlal2 v<pc10>.2d, v<edge0>.4s, v<mb1>.s[3]
    umlal v<pc10>.2d, v<me0>.2s, v<mb2>.s[0]
    umlal v<pc10>.2d, v<edge0>.2s, v<mb2>.s[1]
    ext v<mem0>.16b, v<pzero>.16b, v<me0>.16b, #12
    umlal v<pc10>.2d, v<mem0>.2s, v<mb2>.s[2]
    shl v<pc11>.2d, v<ph1>.2d, #31
    umlal2 v<pc11>.2d, v<mf1>.4s, v<mb0>.s[0]
    umlal2 v<pc11>.2d, v<mf0>.4s, v<mb0>.s[1]
    ext v<mfm1>.16b, v<pzero>.16b, v<mf1>.16b, #12
    umlal2 v<pc11>.2d, v<mfm1>.4s, v<mb0>.s[2]
    umlal2 v<pc11>.2d, v<mfm0>.4s, v<mb0>.s[3]
    umlal v<pc11>.2d, v<mf1>.2s, v<mb1>.s[0]
    umlal v<pc11>.2d, v<mf0>.2s, v<mb1>.s[1]
    ext v<mep1>.16b, v<me1>.16b, v<pzero>.16b, #4
    umlal v<pc11>.2d, v<mep1>.2s, v<mb1>.s[2]
    umlal v<pc11>.2d, v<mep0>.2s, v<mb1>.s[3]
    umlal v<pc11>.2d, v<me1>.2s, v<mb2>.s[0]
    umlal v<pc11>.2d, v<me0>.2s, v<mb2>.s[1]
    ext v<mem1>.16b, v<pzero>.16b, v<me1>.16b, #12
    umlal v<pc11>.2d, v<mem1>.2s, v<mb2>.s[2]
    umlal v<pc11>.2d, v<mem0>.2s, v<mb2>.s[3]
    ext v<join>.16b, v<pzero>.16b, v<pc11>.16b, #12
    stp q<pc10>, q<join>, [sp, #368] // @slothy:writes=[rpc]
    ldp x<pe0>, x<pe1>, [sp, #368] // @slothy:reads=[rpc]
    ldp x<po0>, x<po1>, [sp, #384] // @slothy:reads=[rpc]
    add x<pe0>, x<pe0>, x<rgap>
    adds x<lo0>, x<pe0>, x<po0>
    adcs x<lo1>, x<pe1>, x<po1>
    stp x<lo0>, x<lo1>, [sp, #160] // @slothy:writes=[rlow2]
    umov w<pspill>, v<pc11>.s[3]
    adc x<pspill>, x<pspill>, xzr
    umov w<padj>, v<ph1>.s[3]
    add x<rnrsc0>, x<pspill>, x<padj>, lsl #31
    ext v<mfp1>.16b, v<mf1>.16b, v<pzero>.16b, #4
    umull2 v<rae0>.2d, v<mfp1>.4s, v<mb0>.s[1]
    ext v<mfp0>.16b, v<mf0>.16b, v<pzero>.16b, #4
    umlal2 v<rae0>.2d, v<mfp0>.4s, v<mb0>.s[2]
    umlal2 v<rae0>.2d, v<mf1>.4s, v<mb0>.s[3]
    umlal2 v<rae0>.2d, v<mf0>.4s, v<mb1>.s[0]
    umlal2 v<rae0>.2d, v<mfm1>.4s, v<mb1>.s[1]
    umlal2 v<rae0>.2d, v<mfm0>.4s, v<mb1>.s[2]
    umlal v<rae0>.2d, v<mf1>.2s, v<mb1>.s[3]
    umlal v<rae0>.2d, v<mf0>.2s, v<mb2>.s[0]
    umlal v<rae0>.2d, v<mep1>.2s, v<mb2>.s[1]
    umlal v<rae0>.2d, v<mep0>.2s, v<mb2>.s[2]
    umlal v<rae0>.2d, v<me1>.2s, v<mb2>.s[3]
    umull2 v<rao0>.2d, v<mfp1>.4s, v<mb0>.s[2]
    umlal2 v<rao0>.2d, v<mfp0>.4s, v<mb0>.s[3]
    umlal2 v<rao0>.2d, v<mf1>.4s, v<mb1>.s[0]
    umlal2 v<rao0>.2d, v<mf0>.4s, v<mb1>.s[1]
    umlal2 v<rao0>.2d, v<mfm1>.4s, v<mb1>.s[2]
    umlal2 v<rao0>.2d, v<mfm0>.4s, v<mb1>.s[3]
    umlal v<rao0>.2d, v<mf1>.2s, v<mb2>.s[0]
    umlal v<rao0>.2d, v<mf0>.2s, v<mb2>.s[1]
    umlal v<rao0>.2d, v<mep1>.2s, v<mb2>.s[2]
    umlal v<rao0>.2d, v<mep0>.2s, v<mb2>.s[3]
    umull2 v<rnre1a0>.2d, v<mfp1>.4s, v<mb1>.s[1]
    umlal2 v<rnre1a0>.2d, v<mfp0>.4s, v<mb1>.s[2]
    umlal2 v<rnre1a0>.2d, v<mf1>.4s, v<mb1>.s[3]
    umlal2 v<rnre1a0>.2d, v<mep1>.4s, v<mb2>.s[1]
    umlal2 v<rnre1a0>.2d, v<mep0>.4s, v<mb2>.s[2]
    umlal v<rnre1a0>.2d, v<mf1>.2s, v<mb2>.s[3]
    umull2 v<rnro1a0>.2d, v<mfp1>.4s, v<mb1>.s[2]
    umlal2 v<rnro1a0>.2d, v<mfp0>.4s, v<mb1>.s[3]
    umlal2 v<rnro1a0>.2d, v<mep1>.4s, v<mb2>.s[2]
    umlal2 v<rnro1a0>.2d, v<mep0>.4s, v<mb2>.s[3]
    // Triangular low 256 bits. Preserve the fifth word modulo W.
    ldp x<tb0>, x<tb1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<tb2>, x<tb3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<ta0>, x<ta1>, [sp, #320] // @slothy:reads=[pftwice]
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
    adc x<igap>, xzr, x<tmp>
    mul x<tmp>, x<ta1>, x<tb0>
    adds x<lo1>, x<lo1>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb1>
    adcs x<lo2>, x<lo2>, x<tmp>
    mul x<tmp>, x<ta1>, x<tb2>
    adcs x<lo3>, x<lo3>, x<tmp>
    adc x<igap>, x<igap>, xzr
    umulh x<tmp>, x<ta1>, x<tb0>
    adds x<lo2>, x<lo2>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb1>
    adcs x<lo3>, x<lo3>, x<tmp>
    umulh x<tmp>, x<ta1>, x<tb2>
    adc x<igap>, x<igap>, x<tmp>
    stp x<lo0>, x<lo1>, [sp, #176] // @slothy:writes=[ilow0]
    ldp x<ta2>, x<ta3>, [sp, #336] // @slothy:reads=[pftwice]
    mul x<tmp>, x<ta2>, x<tb0>
    adds x<lo2>, x<lo2>, x<tmp>
    mul x<tmp>, x<ta2>, x<tb1>
    adcs x<lo3>, x<lo3>, x<tmp>
    adc x<igap>, x<igap>, xzr
    umulh x<tmp>, x<ta2>, x<tb0>
    adds x<lo3>, x<lo3>, x<tmp>
    umulh x<tmp>, x<ta2>, x<tb1>
    adc x<igap>, x<igap>, x<tmp>
    mul x<tmp>, x<ta3>, x<tb0>
    adds x<lo3>, x<lo3>, x<tmp>
    adc x<igap>, x<igap>, xzr
    umulh x<tmp>, x<ta3>, x<tb0>
    add x<igap>, x<igap>, x<tmp>
    stp x<lo2>, x<lo3>, [sp, #192] // @slothy:writes=[ilow1]
    // The two diagonal blocks stay outside C and its top-byte dots.
    ldp q<ma0>, q<ma1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<ma2>, [x1, #80] // @slothy:reads=[field_buffers]
    uzp2 v<thi>.8h, v<ma0>.8h, v<ma1>.8h
    uzp2 v<tlo>.8h, v<ma2>.8h, v<pzero>.8h
    uzp2 v<matop>.16b, v<thi>.16b, v<tlo>.16b
    ldp q<mb0>, q<mb1>, [sp, #320] // @slothy:reads=[pftwice]
    ldr q<mb2>, [sp, #352] // @slothy:reads=[pftwice]
    uzp2 v<thi>.8h, v<mb0>.8h, v<mb1>.8h
    uzp2 v<tlo>.8h, v<mb2>.8h, v<pzero>.8h
    uzp2 v<mbtop>.16b, v<thi>.16b, v<tlo>.16b
    tbl v<mplot0>.16b, {v<matop>.16b}, v<ppick0>.16b
    tbl v<mplot1>.16b, {v<matop>.16b}, v<ppick1>.16b
    tbl v<mplot2>.16b, {v<matop>.16b}, v<ppick2>.16b
    tbl v<mplot3>.16b, {v<matop>.16b}, v<ppick3>.16b
    movi v<idot1>.16b, #0
    udot v<idot1>.4s, v<mplot2>.16b, v<mbtop>.4b[0]
    udot v<idot1>.4s, v<mplot1>.16b, v<mbtop>.4b[1]
    udot v<idot1>.4s, v<mplot0>.16b, v<mbtop>.4b[2]
    ushr v<ph1>.4s, v<idot1>.4s, #15
    movi v<idot2>.16b, #0
    udot v<idot2>.4s, v<mplot3>.16b, v<mbtop>.4b[0]
    udot v<idot2>.4s, v<mplot2>.16b, v<mbtop>.4b[1]
    udot v<idot2>.4s, v<mplot1>.16b, v<mbtop>.4b[2]
    movi v<idot3>.16b, #0
    tbl v<other>.16b, {v<mbtop>.16b}, v<ppick3>.16b
    udot v<idot3>.4s, v<mplot3>.16b, v<mbtop>.4b[1]
    udot v<idot3>.4s, v<other>.16b, v<matop>.4b[1]
    ext v<prev>.16b, v<pzero>.16b, v<ph1>.16b, #12
    shl v<pc10>.2d, v<prev>.2d, #31
    uzp1 v<mf0>.4s, v<ma1>.4s, v<ma2>.4s
    umlal2 v<pc10>.2d, v<mf0>.4s, v<mb0>.s[0]
    uzp2 v<mf1>.4s, v<ma1>.4s, v<ma2>.4s
    zip2 v<edge2>.4s, v<pzero>.4s, v<mf1>.4s
    umlal v<pc10>.2d, v<edge2>.2s, v<mb0>.s[1]
    ext v<mfm0>.16b, v<pzero>.16b, v<mf0>.16b, #12
    umlal2 v<pc10>.2d, v<mfm0>.4s, v<mb0>.s[2]
    uzp2 v<me1>.4s, v<ma0>.4s, v<ma1>.4s
    zip2 v<edge1>.4s, v<pzero>.4s, v<me1>.4s
    umlal2 v<pc10>.2d, v<edge1>.4s, v<mb0>.s[3]
    umlal v<pc10>.2d, v<mf0>.2s, v<mb1>.s[0]
    umlal v<pc10>.2d, v<edge1>.2s, v<mb1>.s[1]
    uzp1 v<me0>.4s, v<ma0>.4s, v<ma1>.4s
    ext v<mep0>.16b, v<me0>.16b, v<pzero>.16b, #4
    umlal v<pc10>.2d, v<mep0>.2s, v<mb1>.s[2]
    zip1 v<edge0>.4s, v<pzero>.4s, v<me1>.4s
    umlal2 v<pc10>.2d, v<edge0>.4s, v<mb1>.s[3]
    umlal v<pc10>.2d, v<me0>.2s, v<mb2>.s[0]
    umlal v<pc10>.2d, v<edge0>.2s, v<mb2>.s[1]
    ext v<mem0>.16b, v<pzero>.16b, v<me0>.16b, #12
    umlal v<pc10>.2d, v<mem0>.2s, v<mb2>.s[2]
    shl v<pc11>.2d, v<ph1>.2d, #31
    umlal2 v<pc11>.2d, v<mf1>.4s, v<mb0>.s[0]
    umlal2 v<pc11>.2d, v<mf0>.4s, v<mb0>.s[1]
    ext v<mfm1>.16b, v<pzero>.16b, v<mf1>.16b, #12
    umlal2 v<pc11>.2d, v<mfm1>.4s, v<mb0>.s[2]
    umlal2 v<pc11>.2d, v<mfm0>.4s, v<mb0>.s[3]
    umlal v<pc11>.2d, v<mf1>.2s, v<mb1>.s[0]
    umlal v<pc11>.2d, v<mf0>.2s, v<mb1>.s[1]
    ext v<mep1>.16b, v<me1>.16b, v<pzero>.16b, #4
    umlal v<pc11>.2d, v<mep1>.2s, v<mb1>.s[2]
    umlal v<pc11>.2d, v<mep0>.2s, v<mb1>.s[3]
    umlal v<pc11>.2d, v<me1>.2s, v<mb2>.s[0]
    umlal v<pc11>.2d, v<me0>.2s, v<mb2>.s[1]
    ext v<mem1>.16b, v<pzero>.16b, v<me1>.16b, #12
    umlal v<pc11>.2d, v<mem1>.2s, v<mb2>.s[2]
    umlal v<pc11>.2d, v<mem0>.2s, v<mb2>.s[3]
    ext v<join>.16b, v<pzero>.16b, v<pc11>.16b, #12
    stp q<pc10>, q<join>, [sp, #400] // @slothy:writes=[ipc]
    ldp x<pe0>, x<pe1>, [sp, #400] // @slothy:reads=[ipc]
    ldp x<po0>, x<po1>, [sp, #416] // @slothy:reads=[ipc]
    add x<pe0>, x<pe0>, x<igap>
    adds x<lo0>, x<pe0>, x<po0>
    adcs x<lo1>, x<pe1>, x<po1>
    stp x<lo0>, x<lo1>, [sp, #208] // @slothy:writes=[ilow2]
    umov w<pspill>, v<pc11>.s[3]
    adc x<pspill>, x<pspill>, xzr
    umov w<padj>, v<ph1>.s[3]
    add x<inrsc0>, x<pspill>, x<padj>, lsl #31
    ext v<mfp1>.16b, v<mf1>.16b, v<pzero>.16b, #4
    umull2 v<iae0>.2d, v<mfp1>.4s, v<mb0>.s[1]
    ext v<mfp0>.16b, v<mf0>.16b, v<pzero>.16b, #4
    umlal2 v<iae0>.2d, v<mfp0>.4s, v<mb0>.s[2]
    umlal2 v<iae0>.2d, v<mf1>.4s, v<mb0>.s[3]
    umlal2 v<iae0>.2d, v<mf0>.4s, v<mb1>.s[0]
    umlal2 v<iae0>.2d, v<mfm1>.4s, v<mb1>.s[1]
    umlal2 v<iae0>.2d, v<mfm0>.4s, v<mb1>.s[2]
    umlal v<iae0>.2d, v<mf1>.2s, v<mb1>.s[3]
    umlal v<iae0>.2d, v<mf0>.2s, v<mb2>.s[0]
    umlal v<iae0>.2d, v<mep1>.2s, v<mb2>.s[1]
    umlal v<iae0>.2d, v<mep0>.2s, v<mb2>.s[2]
    umlal v<iae0>.2d, v<me1>.2s, v<mb2>.s[3]
    umull2 v<iao0>.2d, v<mfp1>.4s, v<mb0>.s[2]
    umlal2 v<iao0>.2d, v<mfp0>.4s, v<mb0>.s[3]
    umlal2 v<iao0>.2d, v<mf1>.4s, v<mb1>.s[0]
    umlal2 v<iao0>.2d, v<mf0>.4s, v<mb1>.s[1]
    umlal2 v<iao0>.2d, v<mfm1>.4s, v<mb1>.s[2]
    umlal2 v<iao0>.2d, v<mfm0>.4s, v<mb1>.s[3]
    umlal v<iao0>.2d, v<mf1>.2s, v<mb2>.s[0]
    umlal v<iao0>.2d, v<mf0>.2s, v<mb2>.s[1]
    umlal v<iao0>.2d, v<mep1>.2s, v<mb2>.s[2]
    umlal v<iao0>.2d, v<mep0>.2s, v<mb2>.s[3]
    umull2 v<inre1a0>.2d, v<mfp1>.4s, v<mb1>.s[1]
    umlal2 v<inre1a0>.2d, v<mfp0>.4s, v<mb1>.s[2]
    umlal2 v<inre1a0>.2d, v<mf1>.4s, v<mb1>.s[3]
    umlal2 v<inre1a0>.2d, v<mep1>.4s, v<mb2>.s[1]
    umlal2 v<inre1a0>.2d, v<mep0>.4s, v<mb2>.s[2]
    umlal v<inre1a0>.2d, v<mf1>.2s, v<mb2>.s[3]
    umull2 v<inro1a0>.2d, v<mfp1>.4s, v<mb1>.s[2]
    umlal2 v<inro1a0>.2d, v<mfp0>.4s, v<mb1>.s[3]
    umlal2 v<inro1a0>.2d, v<mep1>.4s, v<mb2>.s[2]
    umlal2 v<inro1a0>.2d, v<mep0>.4s, v<mb2>.s[3]
    // Start both cancellation dots from x0, sharing all ten pairs of constants.
    ldp w<rax0>, w<rax1>, [sp, #128] // @slothy:reads=[rlow0]
    ldp w<iax0>, w<iax1>, [sp, #176] // @slothy:reads=[ilow0]
    ldp w<ac0>, w<ac1>, [x26, #0] // @slothy:reads=[neonconstants]
    umull x<ral0>, w<rax0>, w<ac0>
    umull x<ral1>, w<rax0>, w<ac1>
    umull x<ial0>, w<iax0>, w<ac0>
    umull x<ial1>, w<iax0>, w<ac1>
    ldp w<ac0>, w<ac1>, [x26, #8] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax1>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax1>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax1>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax1>, w<ac1>, x<ial1>
    ldp w<rax0>, w<rax1>, [sp, #136] // @slothy:reads=[rlow0]
    ldp w<iax0>, w<iax1>, [sp, #184] // @slothy:reads=[ilow0]
    ldp w<ac0>, w<ac1>, [x26, #16] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax0>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax0>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax0>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax0>, w<ac1>, x<ial1>
    ldp w<ac0>, w<ac1>, [x26, #24] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax1>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax1>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax1>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax1>, w<ac1>, x<ial1>
    ldp w<rax0>, w<rax1>, [sp, #144] // @slothy:reads=[rlow1]
    ldp w<iax0>, w<iax1>, [sp, #192] // @slothy:reads=[ilow1]
    ldp w<ac0>, w<ac1>, [x26, #32] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax0>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax0>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax0>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax0>, w<ac1>, x<ial1>
    ldp w<ac0>, w<ac1>, [x26, #40] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax1>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax1>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax1>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax1>, w<ac1>, x<ial1>
    ldp w<rax0>, w<rax1>, [sp, #152] // @slothy:reads=[rlow1]
    ldp w<iax0>, w<iax1>, [sp, #200] // @slothy:reads=[ilow1]
    ldp w<ac0>, w<ac1>, [x26, #48] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax0>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax0>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax0>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax0>, w<ac1>, x<ial1>
    ldp w<ac0>, w<ac1>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax1>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax1>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax1>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax1>, w<ac1>, x<ial1>
    ldp w<rax0>, w<rax1>, [sp, #160] // @slothy:reads=[rlow2]
    ldp w<iax0>, w<iax1>, [sp, #208] // @slothy:reads=[ilow2]
    ldp w<ac0>, w<ac1>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax0>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax0>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax0>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax0>, w<ac1>, x<ial1>
    ldp w<ac0>, w<ac1>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<ral0>, w<rax1>, w<ac0>, x<ral0>
    umaddl x<ral1>, w<rax1>, w<ac1>, x<ral1>
    umaddl x<ial0>, w<iax1>, w<ac0>, x<ial0>
    umaddl x<ial1>, w<iax1>, w<ac1>, x<ial1>
    ldr x<inv>, [x26, #80] // @slothy:reads=[neonconstants]
    ldp w<ax0>, w<ax1>, [sp, #168] // @slothy:reads=[rlow2]
    add x<ral0>, x<ral0>, x<ax0>
    add x<ral1>, x<ral1>, x<ax1>
    add x<low>, x<ral0>, x<ral1>, lsl #32
    mul x<raz>, x<low>, x<inv>
    dup v<razv>.2d, x<raz>
    ldp w<ax0>, w<ax1>, [sp, #216] // @slothy:reads=[ilow2]
    add x<ial0>, x<ial0>, x<ax0>
    add x<ial1>, x<ial1>, x<ax1>
    add x<low>, x<ial0>, x<ial1>, lsl #32
    mul x<iaz>, x<low>, x<inv>
    dup v<iazv>.2d, x<iaz>
    lsr x<ap1>, x19, #32
    lsr x<ap11>, x24, #32
    lsr x<azh>, x<raz>, #32
    umaddl x<ral0>, w<raz>, w19, x<ral0>
    umaddl x<ral1>, w<raz>, w<ap1>, x<ral1>
    umaddl x<ral1>, w<azh>, w19, x<ral1>
    umull x<ratopword>, w<azh>, w<ap11>
    lsr x<azh>, x<iaz>, #32
    umaddl x<ial0>, w<iaz>, w19, x<ial0>
    umaddl x<ial1>, w<iaz>, w<ap1>, x<ial1>
    umaddl x<ial1>, w<azh>, w19, x<ial1>
    umull x<iatopword>, w<azh>, w<ap11>
    ldr q<rnrl0>, [sp, #128] // @slothy:reads=[rlow0]
    ldr q<rnrl1>, [sp, #144] // @slothy:reads=[rlow1]
    ldr q<rnrl2>, [sp, #160] // @slothy:reads=[rlow2]
    ldr q<inrl0>, [sp, #176] // @slothy:reads=[ilow0]
    ldr q<inrl1>, [sp, #192] // @slothy:reads=[ilow1]
    ldr q<inrl2>, [sp, #208] // @slothy:reads=[ilow2]
    // Each matrix row has two scalar and ten vector columns.
    ldp q<nrk6>, q<nrk7>, [x26, #96] // @slothy:reads=[neonconstants]
    ldp q<nrk30>, q<nrk31>, [x26, #480] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk6>.2s, v<rnrl0>.s[0]
    umlal2 v<rao0>.2d, v<nrk6>.4s, v<rnrl0>.s[0]
    umull v<ratop>.2d, v<nrk30>.2s, v<rnrl0>.s[0]
    umlal v<rnre1a0>.2d, v<nrk7>.2s, v<rnrl0>.s[0]
    umlal2 v<rnro1a0>.2d, v<nrk7>.4s, v<rnrl0>.s[0]
    umlal v<iae0>.2d, v<nrk6>.2s, v<inrl0>.s[0]
    umlal2 v<iao0>.2d, v<nrk6>.4s, v<inrl0>.s[0]
    umull v<iatop>.2d, v<nrk30>.2s, v<inrl0>.s[0]
    umlal v<inre1a0>.2d, v<nrk7>.2s, v<inrl0>.s[0]
    umlal2 v<inro1a0>.2d, v<nrk7>.4s, v<inrl0>.s[0]
    ldp q<nrk8>, q<nrk9>, [x26, #128] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk8>.2s, v<rnrl0>.s[1]
    umlal2 v<rao0>.2d, v<nrk8>.4s, v<rnrl0>.s[1]
    umlal2 v<ratop>.2d, v<nrk30>.4s, v<rnrl0>.s[1]
    umlal v<rnre1a0>.2d, v<nrk9>.2s, v<rnrl0>.s[1]
    umlal2 v<rnro1a0>.2d, v<nrk9>.4s, v<rnrl0>.s[1]
    umlal v<iae0>.2d, v<nrk8>.2s, v<inrl0>.s[1]
    umlal2 v<iao0>.2d, v<nrk8>.4s, v<inrl0>.s[1]
    umlal2 v<iatop>.2d, v<nrk30>.4s, v<inrl0>.s[1]
    umlal v<inre1a0>.2d, v<nrk9>.2s, v<inrl0>.s[1]
    umlal2 v<inro1a0>.2d, v<nrk9>.4s, v<inrl0>.s[1]
    ldp q<nrk10>, q<nrk11>, [x26, #160] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk10>.2s, v<rnrl0>.s[2]
    umlal2 v<rao0>.2d, v<nrk10>.4s, v<rnrl0>.s[2]
    umlal v<ratop>.2d, v<nrk31>.2s, v<rnrl0>.s[2]
    umlal v<rnre1a0>.2d, v<nrk11>.2s, v<rnrl0>.s[2]
    umlal2 v<rnro1a0>.2d, v<nrk11>.4s, v<rnrl0>.s[2]
    umlal v<iae0>.2d, v<nrk10>.2s, v<inrl0>.s[2]
    umlal2 v<iao0>.2d, v<nrk10>.4s, v<inrl0>.s[2]
    umlal v<iatop>.2d, v<nrk31>.2s, v<inrl0>.s[2]
    umlal v<inre1a0>.2d, v<nrk11>.2s, v<inrl0>.s[2]
    umlal2 v<inro1a0>.2d, v<nrk11>.4s, v<inrl0>.s[2]
    ldp q<nrk12>, q<nrk13>, [x26, #192] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk12>.2s, v<rnrl0>.s[3]
    umlal2 v<rao0>.2d, v<nrk12>.4s, v<rnrl0>.s[3]
    umlal2 v<ratop>.2d, v<nrk31>.4s, v<rnrl0>.s[3]
    umlal v<rnre1a0>.2d, v<nrk13>.2s, v<rnrl0>.s[3]
    umlal2 v<rnro1a0>.2d, v<nrk13>.4s, v<rnrl0>.s[3]
    umlal v<iae0>.2d, v<nrk12>.2s, v<inrl0>.s[3]
    umlal2 v<iao0>.2d, v<nrk12>.4s, v<inrl0>.s[3]
    umlal2 v<iatop>.2d, v<nrk31>.4s, v<inrl0>.s[3]
    umlal v<inre1a0>.2d, v<nrk13>.2s, v<inrl0>.s[3]
    umlal2 v<inro1a0>.2d, v<nrk13>.4s, v<inrl0>.s[3]
    ldp q<nrk14>, q<nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    ldp q<nrk32>, q<nrk33>, [x26, #512] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk14>.2s, v<rnrl1>.s[0]
    umlal2 v<rao0>.2d, v<nrk14>.4s, v<rnrl1>.s[0]
    umlal v<ratop>.2d, v<nrk32>.2s, v<rnrl1>.s[0]
    umlal v<rnre1a0>.2d, v<nrk15>.2s, v<rnrl1>.s[0]
    umlal2 v<rnro1a0>.2d, v<nrk15>.4s, v<rnrl1>.s[0]
    umlal v<iae0>.2d, v<nrk14>.2s, v<inrl1>.s[0]
    umlal2 v<iao0>.2d, v<nrk14>.4s, v<inrl1>.s[0]
    umlal v<iatop>.2d, v<nrk32>.2s, v<inrl1>.s[0]
    umlal v<inre1a0>.2d, v<nrk15>.2s, v<inrl1>.s[0]
    umlal2 v<inro1a0>.2d, v<nrk15>.4s, v<inrl1>.s[0]
    ldp q<nrk16>, q<nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk16>.2s, v<rnrl1>.s[1]
    umlal2 v<rao0>.2d, v<nrk16>.4s, v<rnrl1>.s[1]
    umlal2 v<ratop>.2d, v<nrk32>.4s, v<rnrl1>.s[1]
    umlal v<rnre1a0>.2d, v<nrk17>.2s, v<rnrl1>.s[1]
    umlal2 v<rnro1a0>.2d, v<nrk17>.4s, v<rnrl1>.s[1]
    umlal v<iae0>.2d, v<nrk16>.2s, v<inrl1>.s[1]
    umlal2 v<iao0>.2d, v<nrk16>.4s, v<inrl1>.s[1]
    umlal2 v<iatop>.2d, v<nrk32>.4s, v<inrl1>.s[1]
    umlal v<inre1a0>.2d, v<nrk17>.2s, v<inrl1>.s[1]
    umlal2 v<inro1a0>.2d, v<nrk17>.4s, v<inrl1>.s[1]
    ldp q<nrk18>, q<nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk18>.2s, v<rnrl1>.s[2]
    umlal2 v<rao0>.2d, v<nrk18>.4s, v<rnrl1>.s[2]
    umlal v<ratop>.2d, v<nrk33>.2s, v<rnrl1>.s[2]
    umlal v<rnre1a0>.2d, v<nrk19>.2s, v<rnrl1>.s[2]
    umlal2 v<rnro1a0>.2d, v<nrk19>.4s, v<rnrl1>.s[2]
    umlal v<iae0>.2d, v<nrk18>.2s, v<inrl1>.s[2]
    umlal2 v<iao0>.2d, v<nrk18>.4s, v<inrl1>.s[2]
    umlal v<iatop>.2d, v<nrk33>.2s, v<inrl1>.s[2]
    umlal v<inre1a0>.2d, v<nrk19>.2s, v<inrl1>.s[2]
    umlal2 v<inro1a0>.2d, v<nrk19>.4s, v<inrl1>.s[2]
    ldp q<nrk20>, q<nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk20>.2s, v<rnrl1>.s[3]
    umlal2 v<rao0>.2d, v<nrk20>.4s, v<rnrl1>.s[3]
    umlal2 v<ratop>.2d, v<nrk33>.4s, v<rnrl1>.s[3]
    umlal v<rnre1a0>.2d, v<nrk21>.2s, v<rnrl1>.s[3]
    umlal2 v<rnro1a0>.2d, v<nrk21>.4s, v<rnrl1>.s[3]
    umlal v<iae0>.2d, v<nrk20>.2s, v<inrl1>.s[3]
    umlal2 v<iao0>.2d, v<nrk20>.4s, v<inrl1>.s[3]
    umlal2 v<iatop>.2d, v<nrk33>.4s, v<inrl1>.s[3]
    umlal v<inre1a0>.2d, v<nrk21>.2s, v<inrl1>.s[3]
    umlal2 v<inro1a0>.2d, v<nrk21>.4s, v<inrl1>.s[3]
    ldp q<nrk22>, q<nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    ldp q<nrk34>, q<nrk35>, [x26, #544] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk22>.2s, v<rnrl2>.s[0]
    umlal2 v<rao0>.2d, v<nrk22>.4s, v<rnrl2>.s[0]
    umlal v<ratop>.2d, v<nrk34>.2s, v<rnrl2>.s[0]
    umlal v<rnre1a0>.2d, v<nrk23>.2s, v<rnrl2>.s[0]
    umlal2 v<rnro1a0>.2d, v<nrk23>.4s, v<rnrl2>.s[0]
    umlal v<iae0>.2d, v<nrk22>.2s, v<inrl2>.s[0]
    umlal2 v<iao0>.2d, v<nrk22>.4s, v<inrl2>.s[0]
    umlal v<iatop>.2d, v<nrk34>.2s, v<inrl2>.s[0]
    umlal v<inre1a0>.2d, v<nrk23>.2s, v<inrl2>.s[0]
    umlal2 v<inro1a0>.2d, v<nrk23>.4s, v<inrl2>.s[0]
    ldp q<nrk24>, q<nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk24>.2s, v<rnrl2>.s[1]
    umlal2 v<rao0>.2d, v<nrk24>.4s, v<rnrl2>.s[1]
    umlal2 v<ratop>.2d, v<nrk34>.4s, v<rnrl2>.s[1]
    umlal v<rnre1a0>.2d, v<nrk25>.2s, v<rnrl2>.s[1]
    umlal2 v<rnro1a0>.2d, v<nrk25>.4s, v<rnrl2>.s[1]
    umlal v<iae0>.2d, v<nrk24>.2s, v<inrl2>.s[1]
    umlal2 v<iao0>.2d, v<nrk24>.4s, v<inrl2>.s[1]
    umlal2 v<iatop>.2d, v<nrk34>.4s, v<inrl2>.s[1]
    umlal v<inre1a0>.2d, v<nrk25>.2s, v<inrl2>.s[1]
    umlal2 v<inro1a0>.2d, v<nrk25>.4s, v<inrl2>.s[1]
    ldp q<nrk26>, q<nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk26>.2s, v<razv>.s[0]
    umlal2 v<rao0>.2d, v<nrk26>.4s, v<razv>.s[0]
    umlal v<ratop>.2d, v<nrk35>.2s, v<razv>.s[0]
    umlal v<rnre1a0>.2d, v<nrk27>.2s, v<razv>.s[0]
    umlal2 v<rnro1a0>.2d, v<nrk27>.4s, v<razv>.s[0]
    umlal v<iae0>.2d, v<nrk26>.2s, v<iazv>.s[0]
    umlal2 v<iao0>.2d, v<nrk26>.4s, v<iazv>.s[0]
    umlal v<iatop>.2d, v<nrk35>.2s, v<iazv>.s[0]
    umlal v<inre1a0>.2d, v<nrk27>.2s, v<iazv>.s[0]
    umlal2 v<inro1a0>.2d, v<nrk27>.4s, v<iazv>.s[0]
    ldp q<nrk28>, q<nrk29>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<rae0>.2d, v<nrk28>.2s, v<razv>.s[1]
    umlal2 v<rao0>.2d, v<nrk28>.4s, v<razv>.s[1]
    umlal2 v<ratop>.2d, v<nrk35>.4s, v<razv>.s[1]
    umlal v<rnre1a0>.2d, v<nrk29>.2s, v<razv>.s[1]
    umlal2 v<rnro1a0>.2d, v<nrk29>.4s, v<razv>.s[1]
    umlal v<iae0>.2d, v<nrk28>.2s, v<iazv>.s[1]
    umlal2 v<iao0>.2d, v<nrk28>.4s, v<iazv>.s[1]
    umlal2 v<iatop>.2d, v<nrk35>.4s, v<iazv>.s[1]
    umlal v<inre1a0>.2d, v<nrk29>.2s, v<iazv>.s[1]
    umlal2 v<inro1a0>.2d, v<nrk29>.4s, v<iazv>.s[1]
    // One shared set of byte matrices, with independent carry estimates.
    movi v<rdot4>.16b, #0
    uzp2 v<rhi>.8h, v<rnrl0>.8h, v<rnrl1>.8h
    uzp2 v<rbytes>.16b, v<rhi>.16b, v<rhi>.16b
    movi v<idot4>.16b, #0
    uzp2 v<rhi>.8h, v<inrl0>.8h, v<inrl1>.8h
    uzp2 v<ibytes>.16b, v<rhi>.16b, v<rhi>.16b
    ldp q<nrk36>, q<nrk37>, [x26, #576] // @slothy:reads=[neonconstants]
    ldr q<nrk38>, [x26, #608] // @slothy:reads=[neonconstants]
    udot v<rdot2>.4s, v<nrk36>.16b, v<rbytes>.4b[0]
    udot v<idot2>.4s, v<nrk36>.16b, v<ibytes>.4b[0]
    udot v<rdot3>.4s, v<nrk37>.16b, v<rbytes>.4b[0]
    udot v<idot3>.4s, v<nrk37>.16b, v<ibytes>.4b[0]
    udot v<rdot4>.4s, v<nrk38>.16b, v<rbytes>.4b[0]
    udot v<idot4>.4s, v<nrk38>.16b, v<ibytes>.4b[0]
    ldp q<nrk39>, q<nrk40>, [x26, #624] // @slothy:reads=[neonconstants]
    ldr q<nrk41>, [x26, #656] // @slothy:reads=[neonconstants]
    udot v<rdot2>.4s, v<nrk39>.16b, v<rbytes>.4b[1]
    udot v<idot2>.4s, v<nrk39>.16b, v<ibytes>.4b[1]
    udot v<rdot3>.4s, v<nrk40>.16b, v<rbytes>.4b[1]
    udot v<idot3>.4s, v<nrk40>.16b, v<ibytes>.4b[1]
    udot v<rdot4>.4s, v<nrk41>.16b, v<rbytes>.4b[1]
    udot v<idot4>.4s, v<nrk41>.16b, v<ibytes>.4b[1]
    zip1 v<rhi>.2d, v<rnrl2>.2d, v<razv>.2d
    uzp2 v<rhi>.8h, v<rhi>.8h, v<rhi>.8h
    uzp2 v<rbytes>.16b, v<rhi>.16b, v<rhi>.16b
    zip1 v<rhi>.2d, v<inrl2>.2d, v<iazv>.2d
    uzp2 v<rhi>.8h, v<rhi>.8h, v<rhi>.8h
    uzp2 v<ibytes>.16b, v<rhi>.16b, v<rhi>.16b
    ldp q<nrk42>, q<nrk43>, [x26, #672] // @slothy:reads=[neonconstants]
    ldr q<nrk44>, [x26, #704] // @slothy:reads=[neonconstants]
    udot v<rdot2>.4s, v<nrk42>.16b, v<rbytes>.4b[0]
    udot v<idot2>.4s, v<nrk42>.16b, v<ibytes>.4b[0]
    udot v<rdot3>.4s, v<nrk43>.16b, v<rbytes>.4b[0]
    udot v<idot3>.4s, v<nrk43>.16b, v<ibytes>.4b[0]
    udot v<rdot4>.4s, v<nrk44>.16b, v<rbytes>.4b[0]
    udot v<idot4>.4s, v<nrk44>.16b, v<ibytes>.4b[0]
    ushr v<rah0>.4s, v<rdot2>.4s, #15
    ushr v<rah1>.4s, v<rdot3>.4s, #15
    ushr v<rah2>.4s, v<rdot4>.4s, #15
    ushr v<iah0>.4s, v<idot2>.4s, #15
    ushr v<iah1>.4s, v<idot3>.4s, #15
    ushr v<iah2>.4s, v<idot4>.4s, #15
    // H0+S*H1 is divisible by W. Carry its full floor into H2.
    umov x<rahlo>, v<rah2>.d[1]
    add x<ral0>, x<ral0>, x<rahlo>, lsl #63
    add x<ral1>, x<ral1>, x<rahlo>, lsl #31
    cmp x<ral0>, #1
    lsr x<racross>, x<ral1>, #32
    adc x<rnrsc0>, x<rnrsc0>, x<racross>
    ext v<rapast>.16b, v<rah2>.16b, v<rah0>.16b, #12
    shl v<raes>.2d, v<rapast>.2d, #31
    shl v<raos>.2d, v<rah0>.2d, #31
    add v<rae0>.2d, v<rae0>.2d, v<raes>.2d
    add v<rao0>.2d, v<rao0>.2d, v<raos>.2d
    ext v<rapast>.16b, v<rah0>.16b, v<rah1>.16b, #12
    shl v<raes>.2d, v<rapast>.2d, #31
    shl v<raos>.2d, v<rah1>.2d, #31
    add v<rnre1a0>.2d, v<rnre1a0>.2d, v<raes>.2d
    add v<rnro1a0>.2d, v<rnro1a0>.2d, v<raos>.2d
    ext v<ratprev>.16b, v<rah1>.16b, v<rah2>.16b, #12
    zip1 v<ratadj>.2d, v<ratprev>.2d, v<rah2>.2d
    shl v<ratadj>.2d, v<ratadj>.2d, #31
    add v<ratop>.2d, v<ratop>.2d, v<ratadj>.2d
    umov w<ratcarry>, v<rah2>.s[1]
    add x<ratopword>, x<ratopword>, x<ratcarry>, lsl #31
    // H0+S*H1 is divisible by W. Carry its full floor into H2.
    umov x<iahlo>, v<iah2>.d[1]
    add x<ial0>, x<ial0>, x<iahlo>, lsl #63
    add x<ial1>, x<ial1>, x<iahlo>, lsl #31
    cmp x<ial0>, #1
    lsr x<iacross>, x<ial1>, #32
    adc x<inrsc0>, x<inrsc0>, x<iacross>
    ext v<iapast>.16b, v<iah2>.16b, v<iah0>.16b, #12
    shl v<iaes>.2d, v<iapast>.2d, #31
    shl v<iaos>.2d, v<iah0>.2d, #31
    add v<iae0>.2d, v<iae0>.2d, v<iaes>.2d
    add v<iao0>.2d, v<iao0>.2d, v<iaos>.2d
    ext v<iapast>.16b, v<iah0>.16b, v<iah1>.16b, #12
    shl v<iaes>.2d, v<iapast>.2d, #31
    shl v<iaos>.2d, v<iah1>.2d, #31
    add v<inre1a0>.2d, v<inre1a0>.2d, v<iaes>.2d
    add v<inro1a0>.2d, v<inro1a0>.2d, v<iaos>.2d
    ext v<iatprev>.16b, v<iah1>.16b, v<iah2>.16b, #12
    zip1 v<iatadj>.2d, v<iatprev>.2d, v<iah2>.2d
    shl v<iatadj>.2d, v<iatadj>.2d, #31
    add v<iatop>.2d, v<iatop>.2d, v<iatadj>.2d
    umov w<iatcarry>, v<iah2>.s[1]
    add x<iatopword>, x<iatopword>, x<iatcarry>, lsl #31
    // Absorb the exact high 128-bit diagonal into the even columns.
    ldp x<da0>, x<da1>, [sp, #352] // @slothy:reads=[pftwice]
    ldp x<db0>, x<db1>, [x1, #80] // @slothy:reads=[field_buffers]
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
    str q<iae0>, [sp, #432] // @slothy:writes=[pack0]
    ldp x<pa0>, x<pa2>, [sp, #432] // @slothy:reads=[pack0]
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
    ldp x<da0>, x<da1>, [sp, #256] // @slothy:reads=[pfsum]
    ldp x<db0>, x<db1>, [sp, #304] // @slothy:reads=[pfdiff]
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
    str q<rae0>, [sp, #432] // @slothy:writes=[pack0]
    ldp x<pa0>, x<pa2>, [sp, #432] // @slothy:reads=[pack0]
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
.size febls12_m0xd201000000010000_fp2_montsqr, . - febls12_m0xd201000000010000_fp2_montsqr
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
    .word 1419968804, 2774239713, 974714966, 3751879690
.Lbls_neonred_1:
    .word 4188344376, 426853325, 984988838, 2545096924
.Lbls_neonred_2:
    .word 3291679804, 3724667958, 134235568, 2468549601
.Lbls_neonred_3:
    .word 371304168, 3276310694, 3865207162, 3719541856
.Lbls_neonred_4:
    .word 3188171784, 1783278100, 3523390124, 2785268227
.Lbls_neonred_5:
    .word 4294770685, 2314469372, 157, 0
.Lbls_neonred_6:
    .word 1311067328, 3888191177, 1927199740, 364675613
.Lbls_neonred_7:
    .word 2979350828, 4710497, 2536452168, 3582249682
.Lbls_neonred_8:
    .word 2560944861, 2993428287, 2690469139, 2826036262
.Lbls_neonred_9:
    .word 710310050, 4124277208, 4057372843, 3399877536
.Lbls_neonred_10:
    .word 1017818917, 3670093309, 562153422, 338106177
.Lbls_neonred_11:
    .word 3249514531, 1088348994, 507877737, 3191950707
.Lbls_neonred_12:
    .word 636493050, 2437988112, 4180085211, 3412587355
.Lbls_neonred_13:
    .word 3364758473, 1516235778, 2268733748, 3933042828
.Lbls_neonred_14:
    .word 1036554117, 736908621, 2708297539, 1843451051
.Lbls_neonred_15:
    .word 1955188858, 677939066, 2785270033, 2946658775
.Lbls_neonred_16:
    .word 2374461947, 2834345295, 2994997110, 785673653
.Lbls_neonred_17:
    .word 1144083457, 373952312, 3876869947, 2305243139
.Lbls_neonred_18:
    .word 1316090329, 1009626489, 2412157759, 78874170
.Lbls_neonred_19:
    .word 3510782361, 803418254, 222395008, 2870821871
.Lbls_neonred_20:
    .word 3496864026, 3968450864, 3778053149, 1089736423
.Lbls_neonred_21:
    .word 2690956458, 3059378053, 1820646251, 3316182706
.Lbls_neonred_22:
    .word 690207139, 2635067056, 1565460877, 1646495204
.Lbls_neonred_23:
    .word 591084387, 572135259, 1605816722, 754961679
.Lbls_neonred_24:
    .word 1431563271, 1228642862, 1479328142, 1415800016
.Lbls_neonred_25:
    .word 3817887137, 1792404433, 2483951512, 3939308180
.Lbls_neonred_26:
    .word 2975072255, 4138792484, 514588670, 1731252896
.Lbls_neonred_27:
    .word 4085584575, 1129032919, 1685539716, 1260103606
.Lbls_neonred_28:
    .word 3120496639, 514588670, 2975072255, 4138792484
.Lbls_neonred_29:
    .word 1731252896, 1685539716, 4085584575, 1129032919
.Lbls_neonred_30:
    .word 2847647938, 178430044, 3731290830, 385849167
.Lbls_neonred_31:
    .word 3057323664, 44181570, 96075999, 243188469
.Lbls_neonred_32:
    .word 2168288315, 39084878, 1070205046, 342353431
.Lbls_neonred_33:
    .word 3641149143, 68879755, 3729151495, 371205396
.Lbls_neonred_34:
    .word 503364750, 235101083, 3049129051, 436257766
.Lbls_neonred_35:
    .word 964683418, 436277738, 1260103606, 964683418
.Lbls_neonred_36:
    .word 624728142, 4179730546, 2447028967, 3407128597
.Lbls_neonred_37:
    .word 3368102577, 2266952087, 1514206464, 3938372309
.Lbls_neonred_38:
    .word 95870633, 235017738, 989411924, 2535055269
.Lbls_neonred_39:
    .word 3494808893, 3784290977, 3963398187, 1074015853
.Lbls_neonred_40:
    .word 2698069108, 1812850598, 3056539176, 3316353455
.Lbls_neonred_41:
    .word 3738779521, 369366018, 3860203716, 3720582110
.Lbls_neonred_42:
    .word 3115406633, 2971555933, 519457181, 4133966946
.Lbls_neonred_43:
    .word 1744036643, 4083455071, 1682139682, 1129048620
.Lbls_neonred_44:
    .word 1262073118, 958011918, 16765630, 4290356842
.section .note.GNU-stack,"",%progbits
