// @id: gf_bls12_m0xd201000000010000_fp2_montsqr__5
// @tags: bls12-381, fp2, montsqr, ucano-ucano, fused
// @parent: __0
// @note: Two projected matrix products with independent scalar prefixes.
// @frame-bytes: 464

// x0 = out, x1 = a + bu. Canonical Montgomery inputs with R = 2^384 and u^2 = -1.
// Form s = a+b, d = a+p-b and t = 2b privately before either output store.
// Both s*d and t*a are below 4p^2. Finish reading a before writing the real coefficient.
.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montsqr
.type febls12_m0xd201000000010000_fp2_montsqr, %function
febls12_m0xd201000000010000_fp2_montsqr:
    sub sp, sp, #464
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    adrp x26, .Lbls_neonred
    add x26, x26, :lo12:.Lbls_neonred
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    add x2, sp, #320

slothy_zone0_begin:
    ldp x<prepa0>, x<prepa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<prepb0>, x<prepb1>, [x1, #48] // @slothy:reads=[field_buffers]
    adds x<preps0>, x<prepa0>, x<prepb0>
    adcs x<preps1>, x<prepa1>, x<prepb1>
    stp x<preps0>, x<preps1>, [x2, #0] // @slothy:writes=[forms]
    ldp x<prepa2>, x<prepa3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<prepb2>, x<prepb3>, [x1, #64] // @slothy:reads=[field_buffers]
    adcs x<preps2>, x<prepa2>, x<prepb2>
    adcs x<preps3>, x<prepa3>, x<prepb3>
    stp x<preps2>, x<preps3>, [x2, #16] // @slothy:writes=[forms]
    ldp x<prepa4>, x<prepa5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<prepb4>, x<prepb5>, [x1, #80] // @slothy:reads=[field_buffers]
    adcs x<preps4>, x<prepa4>, x<prepb4>
    adc x<preps5>, x<prepa5>, x<prepb5>
    stp x<preps4>, x<preps5>, [x2, #32] // @slothy:writes=[forms]
    lsl x<prept0>, x<prepb0>, #1
    extr x<prept1>, x<prepb1>, x<prepb0>, #63
    stp x<prept0>, x<prept1>, [x2, #96] // @slothy:writes=[formt]
    extr x<prept2>, x<prepb2>, x<prepb1>, #63
    extr x<prept3>, x<prepb3>, x<prepb2>, #63
    stp x<prept2>, x<prept3>, [x2, #112] // @slothy:writes=[formt]
    extr x<prept4>, x<prepb4>, x<prepb3>, #63
    extr x<prept5>, x<prepb5>, x<prepb4>, #63
    stp x<prept4>, x<prept5>, [x2, #128] // @slothy:writes=[formt]
    adds x<prepf0>, x<preps0>, x19
    adcs x<prepf1>, x<preps1>, x20
    adcs x<prepf2>, x<preps2>, x21
    adcs x<prepf3>, x<preps3>, x22
    adcs x<prepf4>, x<preps4>, x23
    adc x<prepf5>, x<preps5>, x24
    subs x<prepd0>, x<prepf0>, x<prept0>
    sbcs x<prepd1>, x<prepf1>, x<prept1>
    stp x<prepd0>, x<prepd1>, [x2, #48] // @slothy:writes=[formd]
    sbcs x<prepd2>, x<prepf2>, x<prept2>
    sbcs x<prepd3>, x<prepf3>, x<prept3>
    stp x<prepd2>, x<prepd3>, [x2, #64] // @slothy:writes=[formd]
    sbcs x<prepd4>, x<prepf4>, x<prept4>
    sbc x<prepd5>, x<prepf5>, x<prept5>
    stp x<prepd4>, x<prepd5>, [x2, #80] // @slothy:writes=[formd]
    // Compute A[i]*B[j] for i+j<4 modulo W^5. Keep word 4 as a residue.
    ldp x<tb2>, x<tb3>, [x1, #16] // @slothy:reads=[field_buffers]
    mul x<nproduct0>, x<prept0>, x<prepa0>
    mul x<nproduct1>, x<prept0>, x<prepa1>
    mul x<nproduct2>, x<prept0>, x<tb2>
    mul x<nproduct3>, x<prept0>, x<tb3>
    umulh x<thi>, x<prept0>, x<prepa0>
    adds x<nproduct1>, x<thi>, x<nproduct1>
    umulh x<thi>, x<prept0>, x<prepa1>
    adcs x<nproduct2>, x<thi>, x<nproduct2>
    umulh x<thi>, x<prept0>, x<tb2>
    adcs x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<prept0>, x<tb3>
    adc x<ngap>, x<thi>, xzr
    mul x<tlo>, x<prept1>, x<prepa0>
    adds x<nproduct1>, x<nproduct1>, x<tlo>
    mul x<tlo>, x<prept1>, x<prepa1>
    adcs x<nproduct2>, x<nproduct2>, x<tlo>
    mul x<tlo>, x<prept1>, x<tb2>
    adcs x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<ngap>, x<ngap>, xzr
    umulh x<thi>, x<prept1>, x<prepa0>
    adds x<nproduct2>, x<thi>, x<nproduct2>
    umulh x<thi>, x<prept1>, x<prepa1>
    adcs x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<prept1>, x<tb2>
    adc x<ngap>, x<thi>, x<ngap>
    mul x<tlo>, x<prept2>, x<prepa0>
    adds x<nproduct2>, x<nproduct2>, x<tlo>
    mul x<tlo>, x<prept2>, x<prepa1>
    adcs x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<ngap>, x<ngap>, xzr
    umulh x<thi>, x<prept2>, x<prepa0>
    adds x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<prept2>, x<prepa1>
    adc x<ngap>, x<thi>, x<ngap>
    mul x<tlo>, x<prept3>, x<prepa0>
    adds x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<ngap>, x<ngap>, xzr
    umulh x<thi>, x<prept3>, x<prepa0>
    add x<ngap>, x<thi>, x<ngap>
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<nzero>.16b, #0
    ldp q<na0>, q<na1>, [x2, #96] // @slothy:reads=[formt]
    ldr q<na2>, [x2, #128] // @slothy:reads=[formt]
    uzp2 v<nahi0>.8h, v<na0>.8h, v<na1>.8h
    uzp2 v<nahi1>.8h, v<na2>.8h, v<nzero>.8h
    uzp2 v<natop>.16b, v<nahi0>.16b, v<nahi1>.16b
    ldp q<nb0>, q<nb1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<nb2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<nbhi0>.8h, v<nb0>.8h, v<nb1>.8h
    uzp2 v<nbhi1>.8h, v<nb2>.8h, v<nzero>.8h
    uzp2 v<nbtop>.16b, v<nbhi0>.16b, v<nbhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<nset0>.16b, {v<nbtop>.16b}, v<npick0>.16b
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<nset0>.16b, v<natop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<nset1>.16b, {v<nbtop>.16b}, v<npick1>.16b
    udot v<napprox2>.4s, v<nset1>.16b, v<natop>.4b[1]
    movi v<napprox3>.16b, #0
    udot v<napprox3>.4s, v<nset1>.16b, v<natop>.4b[2]
    ldr q<npick2>, .Lbls_neon_pick2
    tbl v<nset2>.16b, {v<nbtop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<nset2>.16b, v<natop>.4b[0]
    udot v<napprox3>.4s, v<nset2>.16b, v<natop>.4b[1]
    movi v<napprox4>.16b, #0
    udot v<napprox4>.4s, v<nset2>.16b, v<natop>.4b[2]
    ldr q<npick3>, .Lbls_neon_pick3
    tbl v<nset3>.16b, {v<nbtop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<nset3>.16b, v<natop>.4b[0]
    udot v<napprox4>.4s, v<nset3>.16b, v<natop>.4b[1]
    movi v<napprox5>.16b, #0
    udot v<napprox5>.4s, v<nset3>.16b, v<natop>.4b[2]
    ldp x<zn0>, x<zn1>, [x26, #0] // @slothy:reads=[neonconstants]
    mul x<zp0>, x<nproduct0>, x<zn0>
    madd x<zp0>, x<nproduct1>, x<zn1>, x<zp0>
    lsr x<zhi>, x<nproduct0>, #32
    add x<zp0>, x<zp0>, x<zhi>, lsl #30
    stp x<nproduct0>, x<nproduct1>, [sp, #128] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp x<zn0>, x<zn1>, [x26, #16] // @slothy:reads=[neonconstants]
    mul x<zp1>, x<nproduct2>, x<zn0>
    madd x<zp1>, x<nproduct3>, x<zn1>, x<zp1>
    add x<zp0>, x<zp0>, x<zp1>
    stp x<nproduct2>, x<nproduct3>, [sp, #144] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[lowpair1]
    // C[8] excludes the odd/odd terms held in ngap. Keep both lanes of C[9].
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<nprev2>.16b, v<nzero>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<nprev2>.2d, #31
    uzp1 v<npar0g1>.4s, v<na2>.4s, v<nzero>.4s
    umlal v<neven2>.2d, v<npar0g1>.2s, v<nb0>.s[0]
    zip1 v<tedge4>.4s, v<nzero>.4s, v<na2>.4s
    umlal2 v<neven2>.2d, v<tedge4>.4s, v<nb0>.s[1]
    uzp1 v<npar0g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide0g1>.16b, v<npar0g0>.16b, v<npar0g1>.16b, #4
    umlal2 v<neven2>.2d, v<nslide0g1>.4s, v<nb0>.s[2]
    zip2 v<tedge3>.4s, v<nzero>.4s, v<na1>.4s
    umlal2 v<neven2>.2d, v<tedge3>.4s, v<nb0>.s[3]
    umlal2 v<neven2>.2d, v<npar0g0>.4s, v<nb1>.s[0]
    zip1 v<tedge2>.4s, v<nzero>.4s, v<na1>.4s
    umlal2 v<neven2>.2d, v<tedge2>.4s, v<nb1>.s[1]
    umlal v<neven2>.2d, v<nslide0g1>.2s, v<nb1>.s[2]
    zip2 v<tedge1>.4s, v<nzero>.4s, v<na0>.4s
    umlal2 v<neven2>.2d, v<tedge1>.4s, v<nb1>.s[3]
    umlal v<neven2>.2d, v<npar0g0>.2s, v<nb2>.s[0]
    uzp2 v<npar1g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide1g0>.16b, v<nzero>.16b, v<npar1g0>.16b, #4
    umlal2 v<neven2>.2d, v<nslide1g0>.4s, v<nb2>.s[1]
    ext v<nslide0g0>.16b, v<nzero>.16b, v<npar0g0>.16b, #4
    umlal2 v<neven2>.2d, v<nslide0g0>.4s, v<nb2>.s[2]
    shl v<nodd2>.2d, v<nh2>.2d, #31
    uzp2 v<npar1g1>.4s, v<na2>.4s, v<nzero>.4s
    umlal v<nodd2>.2d, v<npar1g1>.2s, v<nb0>.s[0]
    umlal v<nodd2>.2d, v<npar0g1>.2s, v<nb0>.s[1]
    ext v<nslide1g1>.16b, v<npar1g0>.16b, v<npar1g1>.16b, #4
    umlal2 v<nodd2>.2d, v<nslide1g1>.4s, v<nb0>.s[2]
    umlal2 v<nodd2>.2d, v<nslide0g1>.4s, v<nb0>.s[3]
    umlal2 v<nodd2>.2d, v<npar1g0>.4s, v<nb1>.s[0]
    umlal2 v<nodd2>.2d, v<npar0g0>.4s, v<nb1>.s[1]
    umlal v<nodd2>.2d, v<nslide1g1>.2s, v<nb1>.s[2]
    umlal v<nodd2>.2d, v<nslide0g1>.2s, v<nb1>.s[3]
    umlal v<nodd2>.2d, v<npar1g0>.2s, v<nb2>.s[0]
    umlal v<nodd2>.2d, v<npar0g0>.2s, v<nb2>.s[1]
    umlal2 v<nodd2>.2d, v<nslide1g0>.4s, v<nb2>.s[2]
    umlal2 v<nodd2>.2d, v<nslide0g0>.4s, v<nb2>.s[3]
    ext v<njoined2>.16b, v<nzero>.16b, v<nodd2>.16b, #12
    stp q<neven2>, q<njoined2>, [sp, #256] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #256] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #272] // @slothy:reads=[neonpair0]
    add x<nc8>, x<nc8>, x<ngap>
    adds x<nproduct4>, x<nc8>, x<nc9>
    adcs x<nproduct5>, x<nc10>, x<nc11>
    ldp x<zn0>, x<zn1>, [x26, #32] // @slothy:reads=[neonconstants]
    mul x<zp2>, x<nproduct4>, x<zn0>
    madd x<zp2>, x<nproduct5>, x<zn1>, x<zp2>
    lsr x<zhi>, x<nproduct4>, #32
    add x<zp2>, x<zp2>, x<zhi>, lsl #31
    add x<zp0>, x<zp0>, x<zp2>
    lsr x<bdtop>, x<nproduct5>, #32
    stp x<nproduct4>, x<zp0>, [sp, #160] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[lowpair2]
    umov w<bspill>, v<nodd2>.s[3]
    adc x<bspill>, x<bspill>, xzr
    // Accumulate raw high columns 12..15 modulo W.
    ext v<nslide1g2>.16b, v<npar1g1>.16b, v<nzero>.16b, #4
    umull v<nre0a0>.2d, v<nslide1g2>.2s, v<nb0>.s[1]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<nre0a0>.2d, v<nslide0g2>.2s, v<nb0>.s[2]
    umlal v<nre0a0>.2d, v<npar1g1>.2s, v<nb0>.s[3]
    umlal v<nre0a0>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    umlal2 v<nre0a0>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal2 v<nre0a0>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<nre0a0>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<nre0a0>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal v<nre0a0>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal v<nre0a0>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<nre0a0>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umull v<nro0a0>.2d, v<nslide1g2>.2s, v<nb0>.s[2]
    umlal v<nro0a0>.2d, v<nslide0g2>.2s, v<nb0>.s[3]
    umlal v<nro0a0>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    umlal v<nro0a0>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal2 v<nro0a0>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal2 v<nro0a0>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<nro0a0>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<nro0a0>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal v<nro0a0>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal v<nro0a0>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
    // Accumulate raw high columns 16..19 modulo W.
    umull v<nre1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[1]
    umlal v<nre1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[2]
    umlal v<nre1a0>.2d, v<npar1g1>.2s, v<nb1>.s[3]
    umlal v<nre1a0>.2d, v<npar0g1>.2s, v<nb2>.s[0]
    umlal2 v<nre1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[1]
    umlal2 v<nre1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[2]
    umlal2 v<nre1a0>.2d, v<npar1g0>.4s, v<nb2>.s[3]
    umull v<nro1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[2]
    umlal v<nro1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[3]
    umlal v<nro1a0>.2d, v<npar1g1>.2s, v<nb2>.s[0]
    umlal v<nro1a0>.2d, v<npar0g1>.2s, v<nb2>.s[1]
    umlal2 v<nro1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[2]
    umlal2 v<nro1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[3]
    // Accumulate raw high columns 20..23 modulo W.
    umull v<nre2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[1]
    umlal v<nre2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[2]
    umlal v<nre2a0>.2d, v<npar1g1>.2s, v<nb2>.s[3]
    umull v<nro2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[2]
    umlal v<nro2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[3]
    umov x<nrsc0>, v<nre0a0>.d[0]
    umov x<nrsc1>, v<nro0a0>.d[0]
    zip2 v<apair>.2d, v<nre0a0>.2d, v<nro0a0>.2d
    add x<nrsc0>, x<nrsc0>, x<bspill>
    umov w<aprev>, v<nh2>.s[3]
    add x<nrsc0>, x<nrsc0>, x<aprev>, lsl #31
    zip1 v<atop>.2d, v<nre2a0>.2d, v<nro2a0>.2d
    umov x<atopword>, v<nre2a0>.d[1]
    // H1,H2,H3,H12 remain in scalar registers through the final pack.
    ldp w<ma>, w<mb>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #48] // @slothy:reads=[neonconstants]
    umull x<braw>, w<ma>, w<mn>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #96] // @slothy:reads=[neonconstants]
    umaddl x<atopword>, w<mb>, w<mu0>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<atopword>, w<mb>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<atopword>, w<mb>, w<mu0>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #152] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<atopword>, w<mb>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #160] // @slothy:reads=[lowpair2]
    ldp w<mn>, w<mm>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<atopword>, w<mb>, w<mu0>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #192] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #200] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #168] // @slothy:reads=[lowpair2]
    ldp w<mn>, w<mm>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<atopword>, w<mb>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #208] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    zip1 v<napprox5>.2d, v<napprox5>.2d, v<nzero>.2d
    uzp2 v<bh>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<bhi>.8h, v<nrl2>.8h, v<nrl2>.8h
    uzp2 v<bbytes>.16b, v<bh>.16b, v<bhi>.16b
    ldp q<nrk37>, q<nrk38>, [x26, #592] // @slothy:reads=[neonconstants]
    ldr q<nrk39>, [x26, #624] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk37>.16b, v<bbytes>.4b[0]
    udot v<napprox4>.4s, v<nrk38>.16b, v<bbytes>.4b[0]
    udot v<napprox5>.4s, v<nrk39>.16b, v<bbytes>.4b[0]
    ldp q<nrk40>, q<nrk41>, [x26, #640] // @slothy:reads=[neonconstants]
    ldr q<nrk42>, [x26, #672] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk40>.16b, v<bbytes>.4b[1]
    udot v<napprox4>.4s, v<nrk41>.16b, v<bbytes>.4b[1]
    udot v<napprox5>.4s, v<nrk42>.16b, v<bbytes>.4b[1]
    ldp q<nrk43>, q<nrk44>, [x26, #688] // @slothy:reads=[neonconstants]
    ldr q<nrk45>, [x26, #720] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk43>.16b, v<bbytes>.4b[2]
    udot v<napprox4>.4s, v<nrk44>.16b, v<bbytes>.4b[2]
    udot v<napprox5>.4s, v<nrk45>.16b, v<bbytes>.4b[2]
    ldp q<nrk14>, q<nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    ldp q<nrk16>, q<nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    ldp q<nrk18>, q<nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    ldp q<nrk20>, q<nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<apair>.2d, v<nrk14>.2s, v<nrl0>.s[0]
    umlal2 v<nre1a0>.2d, v<nrk14>.4s, v<nrl0>.s[0]
    umlal v<nro1a0>.2d, v<nrk15>.2s, v<nrl0>.s[0]
    umlal2 v<atop>.2d, v<nrk15>.4s, v<nrl0>.s[0]
    umlal v<apair>.2d, v<nrk16>.2s, v<nrl0>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk16>.4s, v<nrl0>.s[1]
    umlal v<nro1a0>.2d, v<nrk17>.2s, v<nrl0>.s[1]
    umlal2 v<atop>.2d, v<nrk17>.4s, v<nrl0>.s[1]
    umlal v<apair>.2d, v<nrk18>.2s, v<nrl0>.s[2]
    umlal2 v<nre1a0>.2d, v<nrk18>.4s, v<nrl0>.s[2]
    umlal v<nro1a0>.2d, v<nrk19>.2s, v<nrl0>.s[2]
    umlal2 v<atop>.2d, v<nrk19>.4s, v<nrl0>.s[2]
    umlal v<apair>.2d, v<nrk20>.2s, v<nrl0>.s[3]
    umlal2 v<nre1a0>.2d, v<nrk20>.4s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl0>.s[3]
    umlal v<atop>.2d, v<nrk21>.2s, v<nrl0>.s[3]
    ldp q<nrk22>, q<nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    ldp q<nrk24>, q<nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    ldp q<nrk26>, q<nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    ldr q<nrk28>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<apair>.2d, v<nrk22>.2s, v<nrl1>.s[0]
    umlal2 v<nre1a0>.2d, v<nrk22>.4s, v<nrl1>.s[0]
    umlal v<nro1a0>.2d, v<nrk23>.2s, v<nrl1>.s[0]
    umlal2 v<atop>.2d, v<nrk23>.4s, v<nrl1>.s[0]
    umlal v<apair>.2d, v<nrk24>.2s, v<nrl1>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk24>.4s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl1>.s[1]
    umlal v<atop>.2d, v<nrk25>.2s, v<nrl1>.s[1]
    umlal2 v<apair>.2d, v<nrk25>.4s, v<nrl1>.s[2]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl1>.s[2]
    umlal v<atop>.2d, v<nrk27>.2s, v<nrl1>.s[2]
    umlal2 v<apair>.2d, v<nrk27>.4s, v<nrl1>.s[3]
    umlal v<nre1a0>.2d, v<nrk28>.2s, v<nrl1>.s[3]
    umlal v<nro1a0>.2d, v<nrk26>.2s, v<nrl1>.s[3]
    umlal2 v<atop>.2d, v<nrk28>.4s, v<nrl1>.s[3]
    ldp q<nrk29>, q<nrk30>, [x26, #464] // @slothy:reads=[neonconstants]
    ldp q<nrk31>, q<nrk32>, [x26, #496] // @slothy:reads=[neonconstants]
    ldp q<nrk33>, q<nrk34>, [x26, #528] // @slothy:reads=[neonconstants]
    ldp q<nrk35>, q<nrk36>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<apair>.2d, v<nrk29>.2s, v<nrl2>.s[0]
    umlal2 v<nre1a0>.2d, v<nrk29>.4s, v<nrl2>.s[0]
    umlal v<nro1a0>.2d, v<nrk30>.2s, v<nrl2>.s[0]
    umlal2 v<atop>.2d, v<nrk30>.4s, v<nrl2>.s[0]
    umlal v<apair>.2d, v<nrk31>.2s, v<nrl2>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk31>.4s, v<nrl2>.s[1]
    umlal v<nro1a0>.2d, v<nrk32>.2s, v<nrl2>.s[1]
    umlal2 v<atop>.2d, v<nrk32>.4s, v<nrl2>.s[1]
    umlal v<apair>.2d, v<nrk33>.2s, v<nrl2>.s[2]
    umlal2 v<nre1a0>.2d, v<nrk33>.4s, v<nrl2>.s[2]
    umlal v<nro1a0>.2d, v<nrk34>.2s, v<nrl2>.s[2]
    umlal2 v<atop>.2d, v<nrk34>.4s, v<nrl2>.s[2]
    umlal v<apair>.2d, v<nrk35>.2s, v<nrl2>.s[3]
    umlal2 v<nre1a0>.2d, v<nrk35>.4s, v<nrl2>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk33>.4s, v<nrl2>.s[3]
    umlal v<atop>.2d, v<nrk36>.2s, v<nrl2>.s[3]
    ushr v<ah0>.4s, v<napprox3>.4s, #15
    ushr v<ah1>.4s, v<napprox4>.4s, #15
    ushr v<ah2>.4s, v<napprox5>.4s, #15
    // The missing H0 fraction is below 0.563. Recover the exact carry by ceiling.
    umov x<ahlo>, v<ah2>.d[1]
    add x<braw>, x<braw>, x<bdtop>
    add x<low>, x<braw>, x<ahlo>, lsl #31
    mov x<mask>, #4294967295
    add x<low>, x<low>, x<mask>
    add x<nrsc0>, x<nrsc0>, x<low>, lsr #32
    umov x<ahg0>, v<ah0>.d[0]
    umov x<ahg1>, v<ah0>.d[1]
    extr x<ahd0>, x<ahg0>, x<ahlo>, #32
    extr x<ahd2>, x<ahg1>, x<ahg0>, #32
    add x<nrsc0>, x<nrsc0>, x<ahd0>, lsl #31
    add x<nrsc1>, x<nrsc1>, x<ahg0>, lsl #31
    ext v<apast>.16b, v<ah0>.16b, v<ah1>.16b, #12
    shl v<aes>.2d, v<apast>.2d, #31
    shl v<aos>.2d, v<ah1>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<aes>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<aos>.2d
    ext v<atprev>.16b, v<ah1>.16b, v<ah2>.16b, #12
    zip1 v<atadj>.2d, v<atprev>.2d, v<ah2>.2d
    shl v<atadj>.2d, v<atadj>.2d, #31
    add v<atop>.2d, v<atop>.2d, v<atadj>.2d
    umov w<atcarry>, v<ah2>.s[1]
    add x<atopword>, x<atopword>, x<atcarry>, lsl #31
    str q<apair>, [sp, #176] // @slothy:writes=[apair0]
    ldp x<a2>, x<a3>, [sp, #176] // @slothy:reads=[apair0]
    add x<a2>, x<a2>, x<ahd2>, lsl #31
    add x<a3>, x<a3>, x<ahg1>, lsl #31
    str q<nre1a0>, [sp, #208] // @slothy:writes=[apair2]
    ldp x<a4>, x<a6>, [sp, #208] // @slothy:reads=[apair2]
    str q<nro1a0>, [sp, #224] // @slothy:writes=[apair3]
    ldp x<a5>, x<a7>, [sp, #224] // @slothy:reads=[apair3]
    str q<atop>, [sp, #240] // @slothy:writes=[apair4]
    ldp x<a8>, x<a9>, [sp, #240] // @slothy:reads=[apair4]
    lsl x<ashift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<ashift>
    extr x<ashift>, x<a3>, x<nrsc1>, #32
    adcs x<nrword1>, x<a2>, x<ashift>
    extr x<ashift>, x<a5>, x<a3>, #32
    adcs x<nrword2>, x<a4>, x<ashift>
    extr x<ashift>, x<a7>, x<a5>, #32
    adcs x<nrword3>, x<a6>, x<ashift>
    extr x<ashift>, x<a9>, x<a7>, #32
    adcs x<nrword4>, x<a8>, x<ashift>
    lsr x<ashift>, x<a9>, #32
    adc x<nrword5>, x<atopword>, x<ashift>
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
slothy_zone0_end:

slothy_zone1_begin:
    // Compute A[i]*B[j] for i+j<4 modulo W^5. Keep word 4 as a residue.
    ldp x<tb0>, x<tb1>, [x2, #48] // @slothy:reads=[formd]
    ldp x<tb2>, x<tb3>, [x2, #64] // @slothy:reads=[formd]
    ldp x<ta0>, x<ta1>, [x2, #0] // @slothy:reads=[forms]
    mul x<nproduct0>, x<ta0>, x<tb0>
    mul x<nproduct1>, x<ta0>, x<tb1>
    mul x<nproduct2>, x<ta0>, x<tb2>
    mul x<nproduct3>, x<ta0>, x<tb3>
    umulh x<thi>, x<ta0>, x<tb0>
    adds x<nproduct1>, x<thi>, x<nproduct1>
    umulh x<thi>, x<ta0>, x<tb1>
    adcs x<nproduct2>, x<thi>, x<nproduct2>
    umulh x<thi>, x<ta0>, x<tb2>
    adcs x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<ta0>, x<tb3>
    adc x<ngap>, x<thi>, xzr
    mul x<tlo>, x<ta1>, x<tb0>
    adds x<nproduct1>, x<nproduct1>, x<tlo>
    mul x<tlo>, x<ta1>, x<tb1>
    adcs x<nproduct2>, x<nproduct2>, x<tlo>
    mul x<tlo>, x<ta1>, x<tb2>
    adcs x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<ngap>, x<ngap>, xzr
    umulh x<thi>, x<ta1>, x<tb0>
    adds x<nproduct2>, x<thi>, x<nproduct2>
    umulh x<thi>, x<ta1>, x<tb1>
    adcs x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<ta1>, x<tb2>
    adc x<ngap>, x<thi>, x<ngap>
    ldp x<ta2>, x<ta3>, [x2, #16] // @slothy:reads=[forms]
    mul x<tlo>, x<ta2>, x<tb0>
    adds x<nproduct2>, x<nproduct2>, x<tlo>
    mul x<tlo>, x<ta2>, x<tb1>
    adcs x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<ngap>, x<ngap>, xzr
    umulh x<thi>, x<ta2>, x<tb0>
    adds x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<ta2>, x<tb1>
    adc x<ngap>, x<thi>, x<ngap>
    mul x<tlo>, x<ta3>, x<tb0>
    adds x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<ngap>, x<ngap>, xzr
    umulh x<thi>, x<ta3>, x<tb0>
    add x<ngap>, x<thi>, x<ngap>
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<nzero>.16b, #0
    ldp q<na0>, q<na1>, [x2, #0] // @slothy:reads=[forms]
    ldr q<na2>, [x2, #32] // @slothy:reads=[forms]
    uzp2 v<nahi0>.8h, v<na0>.8h, v<na1>.8h
    uzp2 v<nahi1>.8h, v<na2>.8h, v<nzero>.8h
    uzp2 v<natop>.16b, v<nahi0>.16b, v<nahi1>.16b
    ldp q<nb0>, q<nb1>, [x2, #48] // @slothy:reads=[formd]
    ldr q<nb2>, [x2, #80] // @slothy:reads=[formd]
    uzp2 v<nbhi0>.8h, v<nb0>.8h, v<nb1>.8h
    uzp2 v<nbhi1>.8h, v<nb2>.8h, v<nzero>.8h
    uzp2 v<nbtop>.16b, v<nbhi0>.16b, v<nbhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<nset0>.16b, {v<nbtop>.16b}, v<npick0>.16b
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<nset0>.16b, v<natop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<nset1>.16b, {v<nbtop>.16b}, v<npick1>.16b
    udot v<napprox2>.4s, v<nset1>.16b, v<natop>.4b[1]
    movi v<napprox3>.16b, #0
    udot v<napprox3>.4s, v<nset1>.16b, v<natop>.4b[2]
    ldr q<npick2>, .Lbls_neon_pick2
    tbl v<nset2>.16b, {v<nbtop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<nset2>.16b, v<natop>.4b[0]
    udot v<napprox3>.4s, v<nset2>.16b, v<natop>.4b[1]
    movi v<napprox4>.16b, #0
    udot v<napprox4>.4s, v<nset2>.16b, v<natop>.4b[2]
    ldr q<npick3>, .Lbls_neon_pick3
    tbl v<nset3>.16b, {v<nbtop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<nset3>.16b, v<natop>.4b[0]
    udot v<napprox4>.4s, v<nset3>.16b, v<natop>.4b[1]
    movi v<napprox5>.16b, #0
    udot v<napprox5>.4s, v<nset3>.16b, v<natop>.4b[2]
    ldp x<zn0>, x<zn1>, [x26, #0] // @slothy:reads=[neonconstants]
    mul x<zp0>, x<nproduct0>, x<zn0>
    madd x<zp0>, x<nproduct1>, x<zn1>, x<zp0>
    lsr x<zhi>, x<nproduct0>, #32
    add x<zp0>, x<zp0>, x<zhi>, lsl #30
    stp x<nproduct0>, x<nproduct1>, [sp, #128] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp x<zn0>, x<zn1>, [x26, #16] // @slothy:reads=[neonconstants]
    mul x<zp1>, x<nproduct2>, x<zn0>
    madd x<zp1>, x<nproduct3>, x<zn1>, x<zp1>
    add x<zp0>, x<zp0>, x<zp1>
    stp x<nproduct2>, x<nproduct3>, [sp, #144] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[lowpair1]
    // C[8] excludes the odd/odd terms held in ngap. Keep both lanes of C[9].
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<nprev2>.16b, v<nzero>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<nprev2>.2d, #31
    uzp1 v<npar0g1>.4s, v<na2>.4s, v<nzero>.4s
    umlal v<neven2>.2d, v<npar0g1>.2s, v<nb0>.s[0]
    zip1 v<tedge4>.4s, v<nzero>.4s, v<na2>.4s
    umlal2 v<neven2>.2d, v<tedge4>.4s, v<nb0>.s[1]
    uzp1 v<npar0g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide0g1>.16b, v<npar0g0>.16b, v<npar0g1>.16b, #4
    umlal2 v<neven2>.2d, v<nslide0g1>.4s, v<nb0>.s[2]
    zip2 v<tedge3>.4s, v<nzero>.4s, v<na1>.4s
    umlal2 v<neven2>.2d, v<tedge3>.4s, v<nb0>.s[3]
    umlal2 v<neven2>.2d, v<npar0g0>.4s, v<nb1>.s[0]
    zip1 v<tedge2>.4s, v<nzero>.4s, v<na1>.4s
    umlal2 v<neven2>.2d, v<tedge2>.4s, v<nb1>.s[1]
    umlal v<neven2>.2d, v<nslide0g1>.2s, v<nb1>.s[2]
    zip2 v<tedge1>.4s, v<nzero>.4s, v<na0>.4s
    umlal2 v<neven2>.2d, v<tedge1>.4s, v<nb1>.s[3]
    umlal v<neven2>.2d, v<npar0g0>.2s, v<nb2>.s[0]
    uzp2 v<npar1g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide1g0>.16b, v<nzero>.16b, v<npar1g0>.16b, #4
    umlal2 v<neven2>.2d, v<nslide1g0>.4s, v<nb2>.s[1]
    ext v<nslide0g0>.16b, v<nzero>.16b, v<npar0g0>.16b, #4
    umlal2 v<neven2>.2d, v<nslide0g0>.4s, v<nb2>.s[2]
    shl v<nodd2>.2d, v<nh2>.2d, #31
    uzp2 v<npar1g1>.4s, v<na2>.4s, v<nzero>.4s
    umlal v<nodd2>.2d, v<npar1g1>.2s, v<nb0>.s[0]
    umlal v<nodd2>.2d, v<npar0g1>.2s, v<nb0>.s[1]
    ext v<nslide1g1>.16b, v<npar1g0>.16b, v<npar1g1>.16b, #4
    umlal2 v<nodd2>.2d, v<nslide1g1>.4s, v<nb0>.s[2]
    umlal2 v<nodd2>.2d, v<nslide0g1>.4s, v<nb0>.s[3]
    umlal2 v<nodd2>.2d, v<npar1g0>.4s, v<nb1>.s[0]
    umlal2 v<nodd2>.2d, v<npar0g0>.4s, v<nb1>.s[1]
    umlal v<nodd2>.2d, v<nslide1g1>.2s, v<nb1>.s[2]
    umlal v<nodd2>.2d, v<nslide0g1>.2s, v<nb1>.s[3]
    umlal v<nodd2>.2d, v<npar1g0>.2s, v<nb2>.s[0]
    umlal v<nodd2>.2d, v<npar0g0>.2s, v<nb2>.s[1]
    umlal2 v<nodd2>.2d, v<nslide1g0>.4s, v<nb2>.s[2]
    umlal2 v<nodd2>.2d, v<nslide0g0>.4s, v<nb2>.s[3]
    ext v<njoined2>.16b, v<nzero>.16b, v<nodd2>.16b, #12
    stp q<neven2>, q<njoined2>, [sp, #256] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #256] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #272] // @slothy:reads=[neonpair0]
    add x<nc8>, x<nc8>, x<ngap>
    adds x<nproduct4>, x<nc8>, x<nc9>
    adcs x<nproduct5>, x<nc10>, x<nc11>
    ldp x<zn0>, x<zn1>, [x26, #32] // @slothy:reads=[neonconstants]
    mul x<zp2>, x<nproduct4>, x<zn0>
    madd x<zp2>, x<nproduct5>, x<zn1>, x<zp2>
    lsr x<zhi>, x<nproduct4>, #32
    add x<zp2>, x<zp2>, x<zhi>, lsl #31
    add x<zp0>, x<zp0>, x<zp2>
    lsr x<bdtop>, x<nproduct5>, #32
    stp x<nproduct4>, x<zp0>, [sp, #160] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[lowpair2]
    umov w<bspill>, v<nodd2>.s[3]
    adc x<bspill>, x<bspill>, xzr
    // Accumulate raw high columns 12..15 modulo W.
    ext v<nslide1g2>.16b, v<npar1g1>.16b, v<nzero>.16b, #4
    umull v<nre0a0>.2d, v<nslide1g2>.2s, v<nb0>.s[1]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<nre0a0>.2d, v<nslide0g2>.2s, v<nb0>.s[2]
    umlal v<nre0a0>.2d, v<npar1g1>.2s, v<nb0>.s[3]
    umlal v<nre0a0>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    umlal2 v<nre0a0>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal2 v<nre0a0>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<nre0a0>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<nre0a0>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal v<nre0a0>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal v<nre0a0>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<nre0a0>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umull v<nro0a0>.2d, v<nslide1g2>.2s, v<nb0>.s[2]
    umlal v<nro0a0>.2d, v<nslide0g2>.2s, v<nb0>.s[3]
    umlal v<nro0a0>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    umlal v<nro0a0>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal2 v<nro0a0>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal2 v<nro0a0>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<nro0a0>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<nro0a0>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal v<nro0a0>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal v<nro0a0>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
    // Accumulate raw high columns 16..19 modulo W.
    umull v<nre1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[1]
    umlal v<nre1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[2]
    umlal v<nre1a0>.2d, v<npar1g1>.2s, v<nb1>.s[3]
    umlal v<nre1a0>.2d, v<npar0g1>.2s, v<nb2>.s[0]
    umlal2 v<nre1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[1]
    umlal2 v<nre1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[2]
    umlal2 v<nre1a0>.2d, v<npar1g0>.4s, v<nb2>.s[3]
    umull v<nro1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[2]
    umlal v<nro1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[3]
    umlal v<nro1a0>.2d, v<npar1g1>.2s, v<nb2>.s[0]
    umlal v<nro1a0>.2d, v<npar0g1>.2s, v<nb2>.s[1]
    umlal2 v<nro1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[2]
    umlal2 v<nro1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[3]
    // Accumulate raw high columns 20..23 modulo W.
    umull v<nre2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[1]
    umlal v<nre2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[2]
    umlal v<nre2a0>.2d, v<npar1g1>.2s, v<nb2>.s[3]
    umull v<nro2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[2]
    umlal v<nro2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[3]
    umov x<nrsc0>, v<nre0a0>.d[0]
    umov x<nrsc1>, v<nro0a0>.d[0]
    zip2 v<apair>.2d, v<nre0a0>.2d, v<nro0a0>.2d
    add x<nrsc0>, x<nrsc0>, x<bspill>
    umov w<aprev>, v<nh2>.s[3]
    add x<nrsc0>, x<nrsc0>, x<aprev>, lsl #31
    zip1 v<atop>.2d, v<nre2a0>.2d, v<nro2a0>.2d
    umov x<atopword>, v<nre2a0>.d[1]
    // H1,H2,H3,H12 remain in scalar registers through the final pack.
    ldp w<ma>, w<mb>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #48] // @slothy:reads=[neonconstants]
    umull x<braw>, w<ma>, w<mn>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #96] // @slothy:reads=[neonconstants]
    umaddl x<atopword>, w<mb>, w<mu0>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<atopword>, w<mb>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<atopword>, w<mb>, w<mu0>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #152] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<atopword>, w<mb>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #160] // @slothy:reads=[lowpair2]
    ldp w<mn>, w<mm>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<atopword>, w<mb>, w<mu0>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #192] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #200] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    ldp w<ma>, w<mb>, [sp, #168] // @slothy:reads=[lowpair2]
    ldp w<mn>, w<mm>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<atopword>, w<mb>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #208] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<ma>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<ma>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<mb>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<mb>, w<mm>, x<nrsc1>
    zip1 v<napprox5>.2d, v<napprox5>.2d, v<nzero>.2d
    uzp2 v<bh>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<bhi>.8h, v<nrl2>.8h, v<nrl2>.8h
    uzp2 v<bbytes>.16b, v<bh>.16b, v<bhi>.16b
    ldp q<nrk37>, q<nrk38>, [x26, #592] // @slothy:reads=[neonconstants]
    ldr q<nrk39>, [x26, #624] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk37>.16b, v<bbytes>.4b[0]
    udot v<napprox4>.4s, v<nrk38>.16b, v<bbytes>.4b[0]
    udot v<napprox5>.4s, v<nrk39>.16b, v<bbytes>.4b[0]
    ldp q<nrk40>, q<nrk41>, [x26, #640] // @slothy:reads=[neonconstants]
    ldr q<nrk42>, [x26, #672] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk40>.16b, v<bbytes>.4b[1]
    udot v<napprox4>.4s, v<nrk41>.16b, v<bbytes>.4b[1]
    udot v<napprox5>.4s, v<nrk42>.16b, v<bbytes>.4b[1]
    ldp q<nrk43>, q<nrk44>, [x26, #688] // @slothy:reads=[neonconstants]
    ldr q<nrk45>, [x26, #720] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk43>.16b, v<bbytes>.4b[2]
    udot v<napprox4>.4s, v<nrk44>.16b, v<bbytes>.4b[2]
    udot v<napprox5>.4s, v<nrk45>.16b, v<bbytes>.4b[2]
    ldp q<nrk14>, q<nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    ldp q<nrk16>, q<nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    ldp q<nrk18>, q<nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    ldp q<nrk20>, q<nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<apair>.2d, v<nrk14>.2s, v<nrl0>.s[0]
    umlal2 v<nre1a0>.2d, v<nrk14>.4s, v<nrl0>.s[0]
    umlal v<nro1a0>.2d, v<nrk15>.2s, v<nrl0>.s[0]
    umlal2 v<atop>.2d, v<nrk15>.4s, v<nrl0>.s[0]
    umlal v<apair>.2d, v<nrk16>.2s, v<nrl0>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk16>.4s, v<nrl0>.s[1]
    umlal v<nro1a0>.2d, v<nrk17>.2s, v<nrl0>.s[1]
    umlal2 v<atop>.2d, v<nrk17>.4s, v<nrl0>.s[1]
    umlal v<apair>.2d, v<nrk18>.2s, v<nrl0>.s[2]
    umlal2 v<nre1a0>.2d, v<nrk18>.4s, v<nrl0>.s[2]
    umlal v<nro1a0>.2d, v<nrk19>.2s, v<nrl0>.s[2]
    umlal2 v<atop>.2d, v<nrk19>.4s, v<nrl0>.s[2]
    umlal v<apair>.2d, v<nrk20>.2s, v<nrl0>.s[3]
    umlal2 v<nre1a0>.2d, v<nrk20>.4s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl0>.s[3]
    umlal v<atop>.2d, v<nrk21>.2s, v<nrl0>.s[3]
    ldp q<nrk22>, q<nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    ldp q<nrk24>, q<nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    ldp q<nrk26>, q<nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    ldr q<nrk28>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<apair>.2d, v<nrk22>.2s, v<nrl1>.s[0]
    umlal2 v<nre1a0>.2d, v<nrk22>.4s, v<nrl1>.s[0]
    umlal v<nro1a0>.2d, v<nrk23>.2s, v<nrl1>.s[0]
    umlal2 v<atop>.2d, v<nrk23>.4s, v<nrl1>.s[0]
    umlal v<apair>.2d, v<nrk24>.2s, v<nrl1>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk24>.4s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl1>.s[1]
    umlal v<atop>.2d, v<nrk25>.2s, v<nrl1>.s[1]
    umlal2 v<apair>.2d, v<nrk25>.4s, v<nrl1>.s[2]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl1>.s[2]
    umlal v<atop>.2d, v<nrk27>.2s, v<nrl1>.s[2]
    umlal2 v<apair>.2d, v<nrk27>.4s, v<nrl1>.s[3]
    umlal v<nre1a0>.2d, v<nrk28>.2s, v<nrl1>.s[3]
    umlal v<nro1a0>.2d, v<nrk26>.2s, v<nrl1>.s[3]
    umlal2 v<atop>.2d, v<nrk28>.4s, v<nrl1>.s[3]
    ldp q<nrk29>, q<nrk30>, [x26, #464] // @slothy:reads=[neonconstants]
    ldp q<nrk31>, q<nrk32>, [x26, #496] // @slothy:reads=[neonconstants]
    ldp q<nrk33>, q<nrk34>, [x26, #528] // @slothy:reads=[neonconstants]
    ldp q<nrk35>, q<nrk36>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<apair>.2d, v<nrk29>.2s, v<nrl2>.s[0]
    umlal2 v<nre1a0>.2d, v<nrk29>.4s, v<nrl2>.s[0]
    umlal v<nro1a0>.2d, v<nrk30>.2s, v<nrl2>.s[0]
    umlal2 v<atop>.2d, v<nrk30>.4s, v<nrl2>.s[0]
    umlal v<apair>.2d, v<nrk31>.2s, v<nrl2>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk31>.4s, v<nrl2>.s[1]
    umlal v<nro1a0>.2d, v<nrk32>.2s, v<nrl2>.s[1]
    umlal2 v<atop>.2d, v<nrk32>.4s, v<nrl2>.s[1]
    umlal v<apair>.2d, v<nrk33>.2s, v<nrl2>.s[2]
    umlal2 v<nre1a0>.2d, v<nrk33>.4s, v<nrl2>.s[2]
    umlal v<nro1a0>.2d, v<nrk34>.2s, v<nrl2>.s[2]
    umlal2 v<atop>.2d, v<nrk34>.4s, v<nrl2>.s[2]
    umlal v<apair>.2d, v<nrk35>.2s, v<nrl2>.s[3]
    umlal2 v<nre1a0>.2d, v<nrk35>.4s, v<nrl2>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk33>.4s, v<nrl2>.s[3]
    umlal v<atop>.2d, v<nrk36>.2s, v<nrl2>.s[3]
    ushr v<ah0>.4s, v<napprox3>.4s, #15
    ushr v<ah1>.4s, v<napprox4>.4s, #15
    ushr v<ah2>.4s, v<napprox5>.4s, #15
    // The missing H0 fraction is below 0.563. Recover the exact carry by ceiling.
    umov x<ahlo>, v<ah2>.d[1]
    add x<braw>, x<braw>, x<bdtop>
    add x<low>, x<braw>, x<ahlo>, lsl #31
    mov x<mask>, #4294967295
    add x<low>, x<low>, x<mask>
    add x<nrsc0>, x<nrsc0>, x<low>, lsr #32
    umov x<ahg0>, v<ah0>.d[0]
    umov x<ahg1>, v<ah0>.d[1]
    extr x<ahd0>, x<ahg0>, x<ahlo>, #32
    extr x<ahd2>, x<ahg1>, x<ahg0>, #32
    add x<nrsc0>, x<nrsc0>, x<ahd0>, lsl #31
    add x<nrsc1>, x<nrsc1>, x<ahg0>, lsl #31
    ext v<apast>.16b, v<ah0>.16b, v<ah1>.16b, #12
    shl v<aes>.2d, v<apast>.2d, #31
    shl v<aos>.2d, v<ah1>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<aes>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<aos>.2d
    ext v<atprev>.16b, v<ah1>.16b, v<ah2>.16b, #12
    zip1 v<atadj>.2d, v<atprev>.2d, v<ah2>.2d
    shl v<atadj>.2d, v<atadj>.2d, #31
    add v<atop>.2d, v<atop>.2d, v<atadj>.2d
    umov w<atcarry>, v<ah2>.s[1]
    add x<atopword>, x<atopword>, x<atcarry>, lsl #31
    str q<apair>, [sp, #176] // @slothy:writes=[apair0]
    ldp x<a2>, x<a3>, [sp, #176] // @slothy:reads=[apair0]
    add x<a2>, x<a2>, x<ahd2>, lsl #31
    add x<a3>, x<a3>, x<ahg1>, lsl #31
    str q<nre1a0>, [sp, #208] // @slothy:writes=[apair2]
    ldp x<a4>, x<a6>, [sp, #208] // @slothy:reads=[apair2]
    str q<nro1a0>, [sp, #224] // @slothy:writes=[apair3]
    ldp x<a5>, x<a7>, [sp, #224] // @slothy:reads=[apair3]
    str q<atop>, [sp, #240] // @slothy:writes=[apair4]
    ldp x<a8>, x<a9>, [sp, #240] // @slothy:reads=[apair4]
    lsl x<ashift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<ashift>
    extr x<ashift>, x<a3>, x<nrsc1>, #32
    adcs x<nrword1>, x<a2>, x<ashift>
    extr x<ashift>, x<a5>, x<a3>, #32
    adcs x<nrword2>, x<a4>, x<ashift>
    extr x<ashift>, x<a7>, x<a5>, #32
    adcs x<nrword3>, x<a6>, x<ashift>
    extr x<ashift>, x<a9>, x<a7>, #32
    adcs x<nrword4>, x<a8>, x<ashift>
    lsr x<ashift>, x<a9>, #32
    adc x<nrword5>, x<atopword>, x<ashift>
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
slothy_zone1_end:
    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #464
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
    .word 4272618644, 3467665670, 3798519640, 1756567294
.Lbls_neonred_1:
    .word 2394086220, 434948622, 3370322760, 384773872
.Lbls_neonred_2:
    .word 3654357992, 678091666, 4294770685, 2314469372
.Lbls_neonred_3:
    .word 2774239713, 1419974265, 426853325, 4188344376
.Lbls_neonred_4:
    .word 3724667958, 3291679804, 3276310694, 371304168
.Lbls_neonred_5:
    .word 1783278100, 3188182706, 3120496639, 4294945451
.Lbls_neonred_6:
    .word 69360610, 44181570, 39084878, 68879755
.Lbls_neonred_7:
    .word 16962214, 436277738, 0, 0
.Lbls_neonred_8:
    .word 1311067328, 1927199740, 3067857377, 2714782912
.Lbls_neonred_9:
    .word 1017818917, 562153422, 426853325, 1017818917
.Lbls_neonred_10:
    .word 1036554117, 2708297539, 3724667958, 1036554117
.Lbls_neonred_11:
    .word 1316090329, 2412157759, 3276310694, 1316090329
.Lbls_neonred_12:
    .word 690207139, 1565460877, 2370513428, 3497638307
.Lbls_neonred_13:
    .word 2975072255, 514588670, 3120496639, 2975072255
.Lbls_neonred_14:
    .word 3888191177, 364675613, 2979350828, 4710497
.Lbls_neonred_15:
    .word 2536452168, 3582249682, 2847647938, 178430044
.Lbls_neonred_16:
    .word 1798552572, 2853493056, 1005604213, 3188809063
.Lbls_neonred_17:
    .word 1957954684, 1869935915, 1119740132, 458993436
.Lbls_neonred_18:
    .word 3670093309, 338106177, 3249514531, 1088348994
.Lbls_neonred_19:
    .word 507877737, 3191950707, 3057323664, 44181570
.Lbls_neonred_20:
    .word 562153422, 3670093309, 338106177, 507877737
.Lbls_neonred_21:
    .word 3191950707, 3057323664, 0, 0
.Lbls_neonred_22:
    .word 736908621, 1843451051, 1955188858, 677939066
.Lbls_neonred_23:
    .word 2785270033, 2946658775, 2168288315, 39084878
.Lbls_neonred_24:
    .word 2708297539, 736908621, 1843451051, 2785270033
.Lbls_neonred_25:
    .word 2946658775, 2168288315, 1009626489, 78874170
.Lbls_neonred_26:
    .word 3510782361, 803418254, 222395008, 2870821871
.Lbls_neonred_27:
    .word 3641149143, 68879755, 2412157759, 1009626489
.Lbls_neonred_28:
    .word 78874170, 222395008, 2870821871, 3641149143
.Lbls_neonred_29:
    .word 2635067056, 1646495204, 591084387, 572135259
.Lbls_neonred_30:
    .word 1605816722, 754961679, 503364750, 235101083
.Lbls_neonred_31:
    .word 1308166541, 565670814, 2928352404, 2910530511
.Lbls_neonred_32:
    .word 2843259395, 7618799, 124909876, 21023041
.Lbls_neonred_33:
    .word 4138792484, 1731252896, 4085584575, 1129032919
.Lbls_neonred_34:
    .word 1685539716, 1260103606, 964683418, 436277738
.Lbls_neonred_35:
    .word 514588670, 4138792484, 1731252896, 1685539716
.Lbls_neonred_36:
    .word 1260103606, 964683418, 0, 0
.Lbls_neonred_37:
    .word 423409230, 1008836978, 567962599, 3658787349
.Lbls_neonred_38:
    .word 348208049, 3239998615, 507559424, 1086222293
.Lbls_neonred_39:
    .word 3199615657, 3053591306, 16334932, 4179186853
.Lbls_neonred_40:
    .word 3276725821, 1318010273, 2403115307, 1006906221
.Lbls_neonred_41:
    .word 80833908, 3507319974, 221226536, 799746223
.Lbls_neonred_42:
    .word 2883170177, 3640951042, 1441988, 381928670
.Lbls_neonred_43:
    .word 3115420969, 2971586653, 519458205, 4133953890
.Lbls_neonred_44:
    .word 1744023075, 4083460447, 1682156834, 1128988716
.Lbls_neonred_45:
    .word 1262028574, 958005518, 16744638, 4290362986
.section .note.GNU-stack,"",%progbits
