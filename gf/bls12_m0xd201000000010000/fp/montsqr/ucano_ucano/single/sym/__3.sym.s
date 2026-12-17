// @id: gf_bls12_m0xd201000000010000_fp_montsqr__3
// @tags: bls12-381, fp, montsqr, ucano-ucano, fused
// @parent: __0
// @note: Carry only the low six limbs. Reuse projected upper columns inside the residue matrix.
// @frame-bytes: 336

// x0 = out, x1 = a. Canonical Montgomery residues, R = 2^384.
// The combined high projection leaves every corrected column below 2^64.
// Preserve x19-x26 and d8-d15 in the first 128 bytes, then use fixed local scratch.
.text
.p2align 4
.global febls12_m0xd201000000010000_montsqr
.type febls12_m0xd201000000010000_montsqr, %function
febls12_m0xd201000000010000_montsqr:
    sub sp, sp, #336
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
    // T=2^192. X=L+T*H. Carry only the lower six columns of C=2*L*H.
    ldp x<first>, x<mid>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<last>, [x1, #16] // @slothy:reads=[field_buffers]
    mul x<diag1>, x<first>, x<mid>
    umulh x<diag4>, x<mid>, x<last>
    umulh x<diag2>, x<first>, x<mid>
    mul x<diag3>, x<mid>, x<last>
    mul x<lc>, x<first>, x<last>
    umulh x<hc>, x<first>, x<last>
    adds x<diag2>, x<diag2>, x<lc>
    adcs x<diag3>, x<diag3>, x<hc>
    adc x<diag4>, x<diag4>, xzr
    adds x<diag1>, x<diag1>, x<diag1>
    adcs x<diag2>, x<diag2>, x<diag2>
    adcs x<diag3>, x<diag3>, x<diag3>
    adcs x<diag4>, x<diag4>, x<diag4>
    adc x<diag5>, xzr, xzr
    mul x<diag0>, x<first>, x<first>
    umulh x<diag>, x<first>, x<first>
    adds x<diag1>, x<diag1>, x<diag>
    mul x<diag>, x<mid>, x<mid>
    adcs x<diag2>, x<diag2>, x<diag>
    umulh x<diag>, x<mid>, x<mid>
    adcs x<diag3>, x<diag3>, x<diag>
    mul x<diag>, x<last>, x<last>
    adcs x<diag4>, x<diag4>, x<diag>
    umulh x<diag>, x<last>, x<last>
    adc x<diag5>, x<diag5>, x<diag>
    stp x<diag0>, x<diag1>, [sp, #128] // @slothy:writes=[cylow0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[cylow0]
    ldp x<cyn0>, x<cyn1>, [x26, #0] // @slothy:reads=[neonconstants]
    mul x<cyz0>, x<diag0>, x<cyn0>
    madd x<cyz0>, x<diag1>, x<cyn1>, x<cyz0>
    movi v<nzero>.16b, #0
    ldr q<h0lo>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<h0hi>, [x1, #16] // @slothy:reads=[field_buffers]
    uzp2 v<top0>.8h, v<h0lo>.8h, v<h0hi>.8h
    ldr q<h1lo>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr d<h1hi>, [x1, #40] // @slothy:reads=[field_buffers]
    uzp2 v<top1>.8h, v<h1lo>.8h, v<h1hi>.8h
    uzp2 v<htop>.16b, v<top1>.16b, v<top0>.16b
    ext v<htopb>.16b, v<htop>.16b, v<nzero>.16b, #6
    ldr q<hpick0>, .Lbls_neon_pick0
    tbl v<hset0>.16b, {v<htopb>.16b}, v<hpick0>.16b
    movi v<hdot0>.16b, #0
    udot v<hdot0>.4s, v<hset0>.16b, v<htop>.4b[0]
    ushr v<mh0>.4s, v<hdot0>.4s, #14
    ldr q<hpick1>, .Lbls_neon_pick1
    tbl v<hset1>.16b, {v<htopb>.16b}, v<hpick1>.16b
    movi v<hdot1>.16b, #0
    udot v<hdot1>.4s, v<hset1>.16b, v<htop>.4b[0]
    udot v<hdot1>.4s, v<hset0>.16b, v<htop>.4b[1]
    ushr v<mh1>.4s, v<hdot1>.4s, #14
    ldr q<hpick2>, .Lbls_neon_pick2
    tbl v<hset2>.16b, {v<htopb>.16b}, v<hpick2>.16b
    movi v<hdot2>.16b, #0
    udot v<hdot2>.4s, v<hset2>.16b, v<htop>.4b[0]
    udot v<hdot2>.4s, v<hset1>.16b, v<htop>.4b[1]
    add v<napprox3>.4s, v<hdot2>.4s, v<hdot2>.4s
    movi v<hdot3>.16b, #0
    udot v<hdot3>.4s, v<hset2>.16b, v<htop>.4b[1]
    add v<napprox4>.4s, v<hdot3>.4s, v<hdot3>.4s
    uzp1 v<par0>.4s, v<h0lo>.4s, v<h0hi>.4s
    ext v<slide0>.16b, v<nzero>.16b, v<par0>.16b, #12
    uzp2 v<par1>.4s, v<h0lo>.4s, v<h0hi>.4s
    ext v<slide1>.16b, v<nzero>.16b, v<par1>.16b, #12
    ext v<prior0>.16b, v<nzero>.16b, v<mh0>.16b, #12
    shl v<ms00>.2d, v<prior0>.2d, #30
    umull v<halfacc>.2d, v<slide0>.2s, v<h1lo>.s[0]
    add v<ms00>.2d, v<ms00>.2d, v<halfacc>.2d
    shl v<ms00>.2d, v<ms00>.2d, #1
    shl v<ms01>.2d, v<mh0>.2d, #30
    umull v<halfacc>.2d, v<slide1>.2s, v<h1lo>.s[0]
    umlal v<halfacc>.2d, v<slide0>.2s, v<h1lo>.s[1]
    add v<ms01>.2d, v<ms01>.2d, v<halfacc>.2d
    shl v<ms01>.2d, v<ms01>.2d, #1
    ext v<prior1>.16b, v<mh0>.16b, v<mh1>.16b, #12
    shl v<ms10>.2d, v<prior1>.2d, #30
    umull2 v<halfacc>.2d, v<slide0>.4s, v<h1lo>.s[0]
    umlal v<halfacc>.2d, v<par1>.2s, v<h1lo>.s[1]
    umlal v<halfacc>.2d, v<par0>.2s, v<h1lo>.s[2]
    umlal v<halfacc>.2d, v<slide1>.2s, v<h1lo>.s[3]
    umlal v<halfacc>.2d, v<slide0>.2s, v<h1hi>.s[0]
    add v<ms10>.2d, v<ms10>.2d, v<halfacc>.2d
    shl v<ms10>.2d, v<ms10>.2d, #1
    shl v<ms11>.2d, v<mh1>.2d, #30
    umull2 v<halfacc>.2d, v<slide1>.4s, v<h1lo>.s[0]
    umlal2 v<halfacc>.2d, v<slide0>.4s, v<h1lo>.s[1]
    umlal v<halfacc>.2d, v<par1>.2s, v<h1lo>.s[2]
    umlal v<halfacc>.2d, v<par0>.2s, v<h1lo>.s[3]
    umlal v<halfacc>.2d, v<slide1>.2s, v<h1hi>.s[0]
    umlal v<halfacc>.2d, v<slide0>.2s, v<h1hi>.s[1]
    add v<ms11>.2d, v<ms11>.2d, v<halfacc>.2d
    shl v<ms11>.2d, v<ms11>.2d, #1
    ext v<join>.16b, v<ms01>.16b, v<ms11>.16b, #12
    stp q<ms10>, q<join>, [sp, #176] // @slothy:writes=[sqpair0]
    umov x<ec0>, v<ms00>.d[1]
    umov x<oc0>, v<ms01>.d[1]
    lsl x<oc0>, x<oc0>, #32
    umov w<foldspill>, v<ms11>.s[3]
    ldp x<ec1>, x<ec2>, [sp, #176] // @slothy:reads=[sqpair0]
    adds x<ec0>, x<ec0>, x<diag3>
    adcs x<ec1>, x<ec1>, x<diag4>
    adcs x<ec2>, x<ec2>, x<diag5>
    adc x<foldspill>, x<foldspill>, xzr
    ldp x<oc1>, x<oc2>, [sp, #192] // @slothy:reads=[sqpair0]
    adds x<lo0>, x<ec0>, x<oc0>
    stp x<diag2>, x<lo0>, [sp, #144] // @slothy:writes=[cylow1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[cylow1]
    ldp x<cyn0>, x<cyn1>, [x26, #16] // @slothy:reads=[neonconstants]
    mul x<cyz1>, x<diag2>, x<cyn0>
    madd x<cyz1>, x<lo0>, x<cyn1>, x<cyz1>
    add x<cyz0>, x<cyz0>, x<cyz1>
    adcs x<lo1>, x<ec1>, x<oc1>
    adcs x<lo2>, x<ec2>, x<oc2>
    ldp x<cyn0>, x<cyn1>, [x26, #32] // @slothy:reads=[neonconstants]
    mul x<cyz2>, x<lo1>, x<cyn0>
    madd x<cyz2>, x<lo2>, x<cyn1>, x<cyz2>
    lsr x<cyhi>, x<lo1>, #32
    add x<cyz2>, x<cyz2>, x<cyhi>, lsl #31
    add x<cyz0>, x<cyz0>, x<cyz2>
    lsr x<cybias>, x<lo2>, #32
    mov x<cymask>, #4294967295
    add x<cybias>, x<cybias>, x<cymask>
    stp x<lo1>, x<cyz0>, [sp, #160] // @slothy:writes=[cylow2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[cylow2]
    umull2 v<nre0a0>.2d, v<par1>.4s, v<h1lo>.s[1]
    umlal2 v<nre0a0>.2d, v<par0>.4s, v<h1lo>.s[2]
    umlal2 v<nre0a0>.2d, v<slide1>.4s, v<h1lo>.s[3]
    umlal2 v<nre0a0>.2d, v<slide0>.4s, v<h1hi>.s[0]
    umlal v<nre0a0>.2d, v<par1>.2s, v<h1hi>.s[1]
    shl v<nre0a0>.2d, v<nre0a0>.2d, #1
    umull2 v<nro0a0>.2d, v<par1>.4s, v<h1lo>.s[2]
    umlal2 v<nro0a0>.2d, v<par0>.4s, v<h1lo>.s[3]
    umlal2 v<nro0a0>.2d, v<slide1>.4s, v<h1hi>.s[0]
    umlal2 v<nro0a0>.2d, v<slide0>.4s, v<h1hi>.s[1]
    shl v<nro0a0>.2d, v<nro0a0>.2d, #1
    umull2 v<nre1a0>.2d, v<par1>.4s, v<h1hi>.s[1]
    shl v<nre1a0>.2d, v<nre1a0>.2d, #1
    movi v<nro1a0>.16b, #0
    // The two low carry-outs and h5*S/2 cross R only once.
    adc x<nrsc0>, x<foldspill>, xzr
    umov w<aprev>, v<mh1>.s[3]
    add x<nrsc0>, x<nrsc0>, x<aprev>, lsl #31
    movi v<napprox5>.16b, #0
    ldp x<first>, x<mid>, [x1, #24] // @slothy:reads=[field_buffers]
    ldr x<last>, [x1, #40] // @slothy:reads=[field_buffers]
    mul x<diag7>, x<first>, x<mid>
    umulh x<diag8>, x<first>, x<mid>
    mul x<diag9>, x<mid>, x<last>
    umulh x<diag10>, x<mid>, x<last>
    mul x<lc>, x<first>, x<last>
    umulh x<hc>, x<first>, x<last>
    adds x<diag8>, x<diag8>, x<lc>
    adcs x<diag9>, x<diag9>, x<hc>
    adc x<diag10>, x<diag10>, xzr
    // The lower square needs bit 255 of the cross polynomial.
    extr x<diag10>, x<diag10>, x<diag9>, #63
    extr x<diag9>, x<diag9>, x<diag8>, #63
    extr x<diag8>, x<diag8>, x<diag7>, #63
    mul x<diag6>, x<first>, x<first>
    umulh x<diag>, x<first>, x<first>
    adds x<diag7>, x<diag>, x<diag7>, lsl #1
    mul x<diag>, x<mid>, x<mid>
    adcs x<diag8>, x<diag>, x<diag8>
    umulh x<diag>, x<mid>, x<mid>
    adcs x<diag9>, x<diag>, x<diag9>
    mul x<diag>, x<last>, x<last>
    adcs x<diag10>, x<diag>, x<diag10>
    umulh x<diag>, x<last>, x<last>
    adc x<diag11>, x<diag>, xzr
    movi v<nre2a0>.16b, #0
    movi v<nro2a0>.16b, #0
    ins v<nro2a0>.d[1], x<cybias>
    uzp2 v<cybh>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<cybh2>.8h, v<nrl2>.8h, v<nrl2>.8h
    uzp2 v<cybyte>.16b, v<cybh>.16b, v<cybh2>.16b
    ldp q<nrk34>, q<nrk35>, [x26, #544] // @slothy:reads=[neonconstants]
    ldp q<nrk36>, q<nrk37>, [x26, #576] // @slothy:reads=[neonconstants]
    ldp q<nrk38>, q<nrk39>, [x26, #608] // @slothy:reads=[neonconstants]
    ldp q<nrk40>, q<nrk41>, [x26, #640] // @slothy:reads=[neonconstants]
    ldr q<nrk42>, [x26, #672] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk34>.16b, v<cybyte>.4b[0]
    udot v<napprox4>.4s, v<nrk35>.16b, v<cybyte>.4b[0]
    udot v<napprox5>.4s, v<nrk36>.16b, v<cybyte>.4b[0]
    udot v<napprox3>.4s, v<nrk37>.16b, v<cybyte>.4b[1]
    udot v<napprox4>.4s, v<nrk38>.16b, v<cybyte>.4b[1]
    udot v<napprox5>.4s, v<nrk39>.16b, v<cybyte>.4b[1]
    udot v<napprox3>.4s, v<nrk40>.16b, v<cybyte>.4b[2]
    udot v<napprox4>.4s, v<nrk41>.16b, v<cybyte>.4b[2]
    udot v<napprox5>.4s, v<nrk42>.16b, v<cybyte>.4b[2]
    ushr v<cyh0>.4s, v<napprox3>.4s, #15
    ushr v<cyh1>.4s, v<napprox4>.4s, #15
    ushr v<cyh2>.4s, v<napprox5>.4s, #15
    // H0 is implicit. Keep H1 in the last odd lane to feed the first carry.
    ldp q<nrk3>, q<nrk4>, [x26, #48] // @slothy:reads=[neonconstants]
    ldp q<nrk5>, q<nrk6>, [x26, #80] // @slothy:reads=[neonconstants]
    ldp q<nrk7>, q<nrk8>, [x26, #112] // @slothy:reads=[neonconstants]
    ldp q<nrk9>, q<nrk10>, [x26, #144] // @slothy:reads=[neonconstants]
    ldp q<nrk11>, q<nrk12>, [x26, #176] // @slothy:reads=[neonconstants]
    umull v<cynre0a0>.2d, v<nrk3>.2s, v<nrl0>.s[0]
    umull2 v<cynro0a0>.2d, v<nrk3>.4s, v<nrl0>.s[0]
    umull v<cynre1a0>.2d, v<nrk4>.2s, v<nrl0>.s[0]
    umull2 v<cynro1a0>.2d, v<nrk4>.4s, v<nrl0>.s[0]
    umull v<cynre2a0>.2d, v<nrk5>.2s, v<nrl0>.s[0]
    umull2 v<cynro2a0>.2d, v<nrk5>.4s, v<nrl0>.s[0]
    umlal v<cynre0a0>.2d, v<nrk6>.2s, v<nrl0>.s[1]
    umlal v<cynro0a0>.2d, v<nrk3>.2s, v<nrl0>.s[1]
    umlal2 v<cynre1a0>.2d, v<nrk6>.4s, v<nrl0>.s[1]
    umlal v<cynro1a0>.2d, v<nrk4>.2s, v<nrl0>.s[1]
    umlal v<cynre2a0>.2d, v<nrk7>.2s, v<nrl0>.s[1]
    umlal2 v<cynro2a0>.2d, v<nrk7>.4s, v<nrl0>.s[1]
    umlal v<cynre0a0>.2d, v<nrk8>.2s, v<nrl0>.s[2]
    umlal2 v<cynro0a0>.2d, v<nrk8>.4s, v<nrl0>.s[2]
    umlal v<cynre1a0>.2d, v<nrk9>.2s, v<nrl0>.s[2]
    umlal2 v<cynro1a0>.2d, v<nrk9>.4s, v<nrl0>.s[2]
    umlal v<cynre2a0>.2d, v<nrk10>.2s, v<nrl0>.s[2]
    umlal2 v<cynro2a0>.2d, v<nrk10>.4s, v<nrl0>.s[2]
    umlal v<cynre0a0>.2d, v<nrk11>.2s, v<nrl0>.s[3]
    umlal v<cynro0a0>.2d, v<nrk8>.2s, v<nrl0>.s[3]
    umlal2 v<cynre1a0>.2d, v<nrk11>.4s, v<nrl0>.s[3]
    umlal v<cynro1a0>.2d, v<nrk9>.2s, v<nrl0>.s[3]
    umlal v<cynre2a0>.2d, v<nrk12>.2s, v<nrl0>.s[3]
    umlal2 v<cynro2a0>.2d, v<nrk12>.4s, v<nrl0>.s[3]
    ldp q<nrk13>, q<nrk14>, [x26, #208] // @slothy:reads=[neonconstants]
    ldp q<nrk15>, q<nrk16>, [x26, #240] // @slothy:reads=[neonconstants]
    ldp q<nrk17>, q<nrk18>, [x26, #272] // @slothy:reads=[neonconstants]
    ldp q<nrk19>, q<nrk20>, [x26, #304] // @slothy:reads=[neonconstants]
    ldp q<nrk21>, q<nrk22>, [x26, #336] // @slothy:reads=[neonconstants]
    umlal v<cynre0a0>.2d, v<nrk13>.2s, v<nrl1>.s[0]
    umlal2 v<cynro0a0>.2d, v<nrk13>.4s, v<nrl1>.s[0]
    umlal v<cynre1a0>.2d, v<nrk14>.2s, v<nrl1>.s[0]
    umlal2 v<cynro1a0>.2d, v<nrk14>.4s, v<nrl1>.s[0]
    umlal v<cynre2a0>.2d, v<nrk15>.2s, v<nrl1>.s[0]
    umlal2 v<cynro2a0>.2d, v<nrk15>.4s, v<nrl1>.s[0]
    umlal v<cynre0a0>.2d, v<nrk16>.2s, v<nrl1>.s[1]
    umlal v<cynro0a0>.2d, v<nrk13>.2s, v<nrl1>.s[1]
    umlal2 v<cynre1a0>.2d, v<nrk16>.4s, v<nrl1>.s[1]
    umlal v<cynro1a0>.2d, v<nrk14>.2s, v<nrl1>.s[1]
    umlal v<cynre2a0>.2d, v<nrk17>.2s, v<nrl1>.s[1]
    umlal2 v<cynro2a0>.2d, v<nrk17>.4s, v<nrl1>.s[1]
    umlal v<cynre0a0>.2d, v<nrk18>.2s, v<nrl1>.s[2]
    umlal2 v<cynro0a0>.2d, v<nrk18>.4s, v<nrl1>.s[2]
    umlal v<cynre1a0>.2d, v<nrk19>.2s, v<nrl1>.s[2]
    umlal2 v<cynro1a0>.2d, v<nrk19>.4s, v<nrl1>.s[2]
    umlal v<cynre2a0>.2d, v<nrk20>.2s, v<nrl1>.s[2]
    umlal2 v<cynro2a0>.2d, v<nrk20>.4s, v<nrl1>.s[2]
    umlal v<cynre0a0>.2d, v<nrk21>.2s, v<nrl1>.s[3]
    add v<nre0a0>.2d, v<nre0a0>.2d, v<cynre0a0>.2d
    umlal v<cynro0a0>.2d, v<nrk18>.2s, v<nrl1>.s[3]
    add v<nro0a0>.2d, v<nro0a0>.2d, v<cynro0a0>.2d
    umlal2 v<cynre1a0>.2d, v<nrk21>.4s, v<nrl1>.s[3]
    add v<nre1a0>.2d, v<nre1a0>.2d, v<cynre1a0>.2d
    umlal v<cynro1a0>.2d, v<nrk19>.2s, v<nrl1>.s[3]
    add v<nro1a0>.2d, v<nro1a0>.2d, v<cynro1a0>.2d
    umlal v<cynre2a0>.2d, v<nrk22>.2s, v<nrl1>.s[3]
    add v<nre2a0>.2d, v<nre2a0>.2d, v<cynre2a0>.2d
    umlal2 v<cynro2a0>.2d, v<nrk22>.4s, v<nrl1>.s[3]
    add v<nro2a0>.2d, v<nro2a0>.2d, v<cynro2a0>.2d
    ldp q<nrk23>, q<nrk24>, [x26, #368] // @slothy:reads=[neonconstants]
    ldp q<nrk25>, q<nrk26>, [x26, #400] // @slothy:reads=[neonconstants]
    ldp q<nrk27>, q<nrk28>, [x26, #432] // @slothy:reads=[neonconstants]
    ldp q<nrk29>, q<nrk30>, [x26, #464] // @slothy:reads=[neonconstants]
    ldp q<nrk31>, q<nrk32>, [x26, #496] // @slothy:reads=[neonconstants]
    ldr q<nrk33>, [x26, #528] // @slothy:reads=[neonconstants]
    umlal v<nre0a0>.2d, v<nrk23>.2s, v<nrl2>.s[0]
    umlal2 v<nro0a0>.2d, v<nrk23>.4s, v<nrl2>.s[0]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk24>.4s, v<nrl2>.s[0]
    umlal v<nre2a0>.2d, v<nrk25>.2s, v<nrl2>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk25>.4s, v<nrl2>.s[0]
    umlal v<nre0a0>.2d, v<nrk26>.2s, v<nrl2>.s[1]
    umlal2 v<nro0a0>.2d, v<nrk26>.4s, v<nrl2>.s[1]
    umlal v<nre1a0>.2d, v<nrk27>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk27>.4s, v<nrl2>.s[1]
    umlal v<nre2a0>.2d, v<nrk28>.2s, v<nrl2>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk28>.4s, v<nrl2>.s[1]
    umlal v<nre0a0>.2d, v<nrk29>.2s, v<nrl2>.s[2]
    umlal2 v<nro0a0>.2d, v<nrk29>.4s, v<nrl2>.s[2]
    umlal v<nre1a0>.2d, v<nrk30>.2s, v<nrl2>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk30>.4s, v<nrl2>.s[2]
    umlal v<nre2a0>.2d, v<nrk31>.2s, v<nrl2>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk31>.4s, v<nrl2>.s[2]
    umlal v<nre0a0>.2d, v<nrk32>.2s, v<nrl2>.s[3]
    umlal v<nro0a0>.2d, v<nrk29>.2s, v<nrl2>.s[3]
    umlal2 v<nre1a0>.2d, v<nrk32>.4s, v<nrl2>.s[3]
    umlal v<nro1a0>.2d, v<nrk30>.2s, v<nrl2>.s[3]
    umlal v<nre2a0>.2d, v<nrk33>.2s, v<nrl2>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk33>.4s, v<nrl2>.s[3]
    ext v<cyprior>.16b, v<cyh2>.16b, v<cyh0>.16b, #12
    shl v<cyadj>.2d, v<cyprior>.2d, #31
    add v<nre0a0>.2d, v<nre0a0>.2d, v<cyadj>.2d
    shl v<cyadj>.2d, v<cyh0>.2d, #31
    add v<nro0a0>.2d, v<nro0a0>.2d, v<cyadj>.2d
    ext v<cyprior>.16b, v<cyh0>.16b, v<cyh1>.16b, #12
    shl v<cyadj>.2d, v<cyprior>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<cyadj>.2d
    shl v<cyadj>.2d, v<cyh1>.2d, #31
    add v<nro1a0>.2d, v<nro1a0>.2d, v<cyadj>.2d
    ext v<cyprior>.16b, v<cyh1>.16b, v<cyh2>.16b, #12
    shl v<cyadj>.2d, v<cyprior>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<cyadj>.2d
    shl v<cyadj>.2d, v<cyh2>.2d, #31
    add v<nro2a0>.2d, v<nro2a0>.2d, v<cyadj>.2d
    // Rotate the preceding odd half, including the rounded H1 at the wrap.
    ext v<cyshift>.16b, v<nro2a0>.16b, v<nro0a0>.16b, #12
    stp q<nre0a0>, q<cyshift>, [sp, #240] // @slothy:writes=[cypack0]
    ldp x<cy00>, x<cy01>, [sp, #240] // @slothy:reads=[cypack0]
    ldp x<cy10>, x<cy11>, [sp, #256] // @slothy:reads=[cypack0]
    add x<cy00>, x<cy00>, x<nrsc0>
    adds x<nrword0>, x<cy00>, x<cy10>
    adcs x<nrword1>, x<cy01>, x<cy11>
    ext v<cyshift>.16b, v<nro0a0>.16b, v<nro1a0>.16b, #12
    stp q<nre1a0>, q<cyshift>, [sp, #272] // @slothy:writes=[cypack1]
    ldp x<cy00>, x<cy01>, [sp, #272] // @slothy:reads=[cypack1]
    ldp x<cy10>, x<cy11>, [sp, #288] // @slothy:reads=[cypack1]
    adcs x<nrword2>, x<cy00>, x<cy10>
    adcs x<nrword3>, x<cy01>, x<cy11>
    ext v<cyshift>.16b, v<nro1a0>.16b, v<nro2a0>.16b, #12
    stp q<nre2a0>, q<cyshift>, [sp, #304] // @slothy:writes=[cypack2]
    ldp x<cy00>, x<cy01>, [sp, #304] // @slothy:reads=[cypack2]
    ldp x<cy10>, x<cy11>, [sp, #320] // @slothy:reads=[cypack2]
    and x<cy11>, x<cy11>, #4294967295
    adcs x<nrword4>, x<cy00>, x<cy10>
    adc x<nrword5>, x<cy01>, x<cy11>
    adds x<nrword0>, x<nrword0>, x<diag6>
    adcs x<nrword1>, x<nrword1>, x<diag7>
    adcs x<nrword2>, x<nrword2>, x<diag8>
    adcs x<nrword3>, x<nrword3>, x<diag9>
    adcs x<nrword4>, x<nrword4>, x<diag10>
    adc x<nrword5>, x<nrword5>, x<diag11>
    // The virtual h0 subtraction in H12 can affect only bit 383.
    and x<nrword5>, x<nrword5>, #9223372036854775807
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
    add sp, sp, #336
    ret
.size febls12_m0xd201000000010000_montsqr, . - febls12_m0xd201000000010000_montsqr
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
    .word 4272618644, 3467665670, 3798519640, 1756567294
.Lbls_neonred_1:
    .word 2394086220, 434948622, 3370322760, 384773872
.Lbls_neonred_2:
    .word 3654357992, 678091666, 4294770685, 2314469372
.Lbls_neonred_3:
    .word 1311067328, 3888191177, 1927199740, 364675613
.Lbls_neonred_4:
    .word 2979350828, 4710497, 2536452168, 3582249682
.Lbls_neonred_5:
    .word 2847647938, 0, 178430044, 2774239713
.Lbls_neonred_6:
    .word 2774239713, 1927199740, 364675613, 2536452168
.Lbls_neonred_7:
    .word 3582249682, 178430044, 2847647938, 1419968804
.Lbls_neonred_8:
    .word 1017818917, 3670093309, 562153422, 338106177
.Lbls_neonred_9:
    .word 3249514531, 1088348994, 507877737, 3191950707
.Lbls_neonred_10:
    .word 3057323664, 0, 44181570, 426853325
.Lbls_neonred_11:
    .word 426853325, 562153422, 338106177, 507877737
.Lbls_neonred_12:
    .word 3191950707, 44181570, 3057323664, 4188344376
.Lbls_neonred_13:
    .word 1036554117, 736908621, 2708297539, 1843451051
.Lbls_neonred_14:
    .word 1955188858, 677939066, 2785270033, 2946658775
.Lbls_neonred_15:
    .word 2168288315, 0, 39084878, 3724667958
.Lbls_neonred_16:
    .word 3724667958, 2708297539, 1843451051, 2785270033
.Lbls_neonred_17:
    .word 2946658775, 39084878, 2168288315, 3291679804
.Lbls_neonred_18:
    .word 1316090329, 1009626489, 2412157759, 78874170
.Lbls_neonred_19:
    .word 3510782361, 803418254, 222395008, 2870821871
.Lbls_neonred_20:
    .word 3641149143, 0, 68879755, 3276310694
.Lbls_neonred_21:
    .word 3276310694, 2412157759, 78874170, 222395008
.Lbls_neonred_22:
    .word 2870821871, 68879755, 3641149143, 371304168
.Lbls_neonred_23:
    .word 690207139, 2635067056, 1565460877, 1646495204
.Lbls_neonred_24:
    .word 591084387, 572135259, 1605816722, 754961679
.Lbls_neonred_25:
    .word 503364750, 0, 235101083, 1783278100
.Lbls_neonred_26:
    .word 2370513428, 1308166541, 3497638307, 565670814
.Lbls_neonred_27:
    .word 2928352404, 2910530511, 2843259395, 7618799
.Lbls_neonred_28:
    .word 124909876, 16962214, 21023041, 3188182706
.Lbls_neonred_29:
    .word 2975072255, 4138792484, 514588670, 1731252896
.Lbls_neonred_30:
    .word 4085584575, 1129032919, 1685539716, 1260103606
.Lbls_neonred_31:
    .word 964683418, 0, 436277738, 3120496639
.Lbls_neonred_32:
    .word 3120496639, 514588670, 1731252896, 1685539716
.Lbls_neonred_33:
    .word 1260103606, 436277738, 964683418, 4294945451
.Lbls_neonred_34:
    .word 423404878, 1008815730, 567964391, 3658802965
.Lbls_neonred_35:
    .word 348198321, 3240014231, 507549440, 1086193877
.Lbls_neonred_36:
    .word 3199653289, 3053627658, 16318548, 4179186853
.Lbls_neonred_37:
    .word 3276725821, 1318010273, 2403115307, 1006906221
.Lbls_neonred_38:
    .word 80833908, 3507319974, 221226536, 799746223
.Lbls_neonred_39:
    .word 2883170177, 3640951042, 1441988, 381928670
.Lbls_neonred_40:
    .word 3115420969, 2971586653, 519458205, 4133953890
.Lbls_neonred_41:
    .word 1744023075, 4083460447, 1682156834, 1128988716
.Lbls_neonred_42:
    .word 1262028574, 958005518, 16744638, 4290362986
.section .note.GNU-stack,"",%progbits
