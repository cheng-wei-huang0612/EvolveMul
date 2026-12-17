// @id: gf_bls12_m0xd201000000010000_fp2_montsqr__4
// @tags: bls12-381, fp2, montsqr, ucano-ucano, fused
// @parent: __0
// @note: Two projected matrix products with independent scalar prefixes.
// @frame-bytes: 560

// x0 = out, x1 = a + bu. Canonical Montgomery inputs with R = 2^384 and u^2 = -1.
// Form s = a+b, d = a+p-b and t = 2a privately before either output store.
// Both s*d and t*b are below 4p^2. Only b may still be read after storing the real coefficient.
.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montsqr
.type febls12_m0xd201000000010000_fp2_montsqr, %function
febls12_m0xd201000000010000_fp2_montsqr:
    sub sp, sp, #560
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
    add x2, sp, #416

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
    subs x<prepd0>, x19, x<prepb0>
    sbcs x<prepd1>, x20, x<prepb1>
    sbcs x<prepd2>, x21, x<prepb2>
    sbcs x<prepd3>, x22, x<prepb3>
    sbcs x<prepd4>, x23, x<prepb4>
    sbc x<prepd5>, x24, x<prepb5>
    adds x<prepd0>, x<prepd0>, x<prepa0>
    adcs x<prepd1>, x<prepd1>, x<prepa1>
    stp x<prepd0>, x<prepd1>, [x2, #48] // @slothy:writes=[formd]
    adcs x<prepd2>, x<prepd2>, x<prepa2>
    adcs x<prepd3>, x<prepd3>, x<prepa3>
    stp x<prepd2>, x<prepd3>, [x2, #64] // @slothy:writes=[formd]
    adcs x<prepd4>, x<prepd4>, x<prepa4>
    adc x<prepd5>, x<prepd5>, x<prepa5>
    stp x<prepd4>, x<prepd5>, [x2, #80] // @slothy:writes=[formd]
    adds x<prept0>, x<prepa0>, x<prepa0>
    adcs x<prept1>, x<prepa1>, x<prepa1>
    stp x<prept0>, x<prept1>, [x2, #96] // @slothy:writes=[formt]
    adcs x<prept2>, x<prepa2>, x<prepa2>
    adcs x<prept3>, x<prepa3>, x<prepa3>
    stp x<prept2>, x<prept3>, [x2, #112] // @slothy:writes=[formt]
    adcs x<prept4>, x<prepa4>, x<prepa4>
    adc x<prept5>, x<prepa5>, x<prepa5>
    stp x<prept4>, x<prept5>, [x2, #128] // @slothy:writes=[formt]
    // Compute A[i]*B[j] for i+j<4 modulo W^5. Keep word 4 as a residue.
    ldp x<tb0>, x<tb1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<tb2>, x<tb3>, [x1, #64] // @slothy:reads=[field_buffers]
    mul x<nproduct0>, x<prept0>, x<tb0>
    mul x<nproduct1>, x<prept0>, x<tb1>
    mul x<nproduct2>, x<prept0>, x<tb2>
    mul x<nproduct3>, x<prept0>, x<tb3>
    umulh x<thi>, x<prept0>, x<tb0>
    adds x<nproduct1>, x<thi>, x<nproduct1>
    umulh x<thi>, x<prept0>, x<tb1>
    adcs x<nproduct2>, x<thi>, x<nproduct2>
    umulh x<thi>, x<prept0>, x<tb2>
    adcs x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<prept0>, x<tb3>
    adc x<nrsc0>, x<thi>, xzr
    mul x<tlo>, x<prept1>, x<tb0>
    adds x<nproduct1>, x<nproduct1>, x<tlo>
    mul x<tlo>, x<prept1>, x<tb1>
    adcs x<nproduct2>, x<nproduct2>, x<tlo>
    mul x<tlo>, x<prept1>, x<tb2>
    adcs x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<nrsc0>, x<nrsc0>, xzr
    umulh x<thi>, x<prept1>, x<tb0>
    adds x<nproduct2>, x<thi>, x<nproduct2>
    umulh x<thi>, x<prept1>, x<tb1>
    adcs x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<prept1>, x<tb2>
    adc x<nrsc0>, x<thi>, x<nrsc0>
    mul x<tlo>, x<prept2>, x<tb0>
    adds x<nproduct2>, x<nproduct2>, x<tlo>
    mul x<tlo>, x<prept2>, x<tb1>
    adcs x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<nrsc0>, x<nrsc0>, xzr
    umulh x<thi>, x<prept2>, x<tb0>
    adds x<nproduct3>, x<thi>, x<nproduct3>
    umulh x<thi>, x<prept2>, x<tb1>
    adc x<nrsc0>, x<thi>, x<nrsc0>
    mul x<tlo>, x<prept3>, x<tb0>
    adds x<nproduct3>, x<nproduct3>, x<tlo>
    adc x<nrsc0>, x<nrsc0>, xzr
    umulh x<thi>, x<prept3>, x<tb0>
    add x<nrsc0>, x<thi>, x<nrsc0>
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
    ldp q<nb0>, q<nb1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<nb2>, [x1, #80] // @slothy:reads=[field_buffers]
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
    add x<nc8>, x<nc8>, x<nrsc0>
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
    umull v<ae0>.2d, v<nslide1g2>.2s, v<nb0>.s[1]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<ae0>.2d, v<nslide0g2>.2s, v<nb0>.s[2]
    umlal v<ae0>.2d, v<npar1g1>.2s, v<nb0>.s[3]
    umlal v<ae0>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    umlal2 v<ae0>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal2 v<ae0>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<ae0>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<ae0>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal v<ae0>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal v<ae0>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<ae0>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umull v<ao0>.2d, v<nslide1g2>.2s, v<nb0>.s[2]
    umlal v<ao0>.2d, v<nslide0g2>.2s, v<nb0>.s[3]
    umlal v<ao0>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    umlal v<ao0>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal2 v<ao0>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal2 v<ao0>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<ao0>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<ao0>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal v<ao0>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal v<ao0>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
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
    zip1 v<atop>.2d, v<nre2a0>.2d, v<nro2a0>.2d
    umov x<atopword>, v<nre2a0>.d[1]
    umov w<aprev>, v<nh2>.s[3]
    add x<nrsc0>, x<bspill>, x<aprev>, lsl #31
    // Project UMULH for 1 extracted rows and retain 10 vector rows.
    ldp w<ma>, w<mb>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #48] // @slothy:reads=[neonconstants]
    ldr w<mu>, [x26, #96] // @slothy:reads=[neonconstants]
    umull x<braw>, w<ma>, w<mn>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umull x<medge>, w<mb>, w<mu>
    ldp w<ma>, w<mb>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #56] // @slothy:reads=[neonconstants]
    ldr w<mu>, [x26, #100] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<medge>, w<mb>, w<mu>, x<medge>
    ldp w<ma>, w<mb>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #64] // @slothy:reads=[neonconstants]
    ldr w<mu>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<medge>, w<mb>, w<mu>, x<medge>
    ldp w<ma>, w<mb>, [sp, #152] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #72] // @slothy:reads=[neonconstants]
    ldr w<mu>, [x26, #108] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<medge>, w<mb>, w<mu>, x<medge>
    ldp w<ma>, w<mb>, [sp, #160] // @slothy:reads=[lowpair2]
    ldp w<mn>, w<mm>, [x26, #80] // @slothy:reads=[neonconstants]
    ldr w<mu>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<medge>, w<mb>, w<mu>, x<medge>
    zip1 v<napprox5>.2d, v<napprox5>.2d, v<nzero>.2d
    uzp2 v<bh>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<bhi>.8h, v<nrl2>.8h, v<nrl2>.8h
    uzp2 v<bbytes>.16b, v<bh>.16b, v<bhi>.16b
    ldp q<nrk30>, q<nrk31>, [x26, #480] // @slothy:reads=[neonconstants]
    ldr q<nrk32>, [x26, #512] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk30>.16b, v<bbytes>.4b[0]
    udot v<napprox4>.4s, v<nrk31>.16b, v<bbytes>.4b[0]
    udot v<napprox5>.4s, v<nrk32>.16b, v<bbytes>.4b[0]
    ldp q<nrk33>, q<nrk34>, [x26, #528] // @slothy:reads=[neonconstants]
    ldr q<nrk35>, [x26, #560] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk33>.16b, v<bbytes>.4b[1]
    udot v<napprox4>.4s, v<nrk34>.16b, v<bbytes>.4b[1]
    udot v<napprox5>.4s, v<nrk35>.16b, v<bbytes>.4b[1]
    ldp q<nrk36>, q<nrk37>, [x26, #576] // @slothy:reads=[neonconstants]
    ldr q<nrk38>, [x26, #608] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk36>.16b, v<bbytes>.4b[2]
    udot v<napprox4>.4s, v<nrk37>.16b, v<bbytes>.4b[2]
    udot v<napprox5>.4s, v<nrk38>.16b, v<bbytes>.4b[2]
    ldp q<nrk8>, q<nrk9>, [x26, #128] // @slothy:reads=[neonconstants]
    ldp q<nrk10>, q<nrk11>, [x26, #160] // @slothy:reads=[neonconstants]
    ldp q<nrk12>, q<nrk13>, [x26, #192] // @slothy:reads=[neonconstants]
    ldp q<nrk14>, q<nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    ldr q<nrk16>, [x26, #256] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk8>.2s, v<nrl0>.s[0]
    umlal2 v<ao0>.2d, v<nrk8>.4s, v<nrl0>.s[0]
    umlal v<nre1a0>.2d, v<nrk9>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk9>.4s, v<nrl0>.s[0]
    umlal v<atop>.2d, v<nrk10>.2s, v<nrl0>.s[0]
    umlal2 v<ae0>.2d, v<nrk10>.4s, v<nrl0>.s[1]
    umlal v<ao0>.2d, v<nrk11>.2s, v<nrl0>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk11>.4s, v<nrl0>.s[1]
    umlal v<nro1a0>.2d, v<nrk12>.2s, v<nrl0>.s[1]
    umlal2 v<atop>.2d, v<nrk12>.4s, v<nrl0>.s[1]
    umlal v<ae0>.2d, v<nrk13>.2s, v<nrl0>.s[2]
    umlal2 v<ao0>.2d, v<nrk13>.4s, v<nrl0>.s[2]
    umlal v<nre1a0>.2d, v<nrk14>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk14>.4s, v<nrl0>.s[2]
    umlal v<atop>.2d, v<nrk15>.2s, v<nrl0>.s[2]
    umlal2 v<ae0>.2d, v<nrk15>.4s, v<nrl0>.s[3]
    umlal v<ao0>.2d, v<nrk13>.2s, v<nrl0>.s[3]
    umlal v<nre1a0>.2d, v<nrk16>.2s, v<nrl0>.s[3]
    umlal v<nro1a0>.2d, v<nrk14>.2s, v<nrl0>.s[3]
    umlal2 v<atop>.2d, v<nrk16>.4s, v<nrl0>.s[3]
    ldp q<nrk17>, q<nrk18>, [x26, #272] // @slothy:reads=[neonconstants]
    ldp q<nrk19>, q<nrk20>, [x26, #304] // @slothy:reads=[neonconstants]
    ldp q<nrk21>, q<nrk22>, [x26, #336] // @slothy:reads=[neonconstants]
    ldp q<nrk23>, q<nrk24>, [x26, #368] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk17>.2s, v<nrl1>.s[0]
    umlal2 v<ao0>.2d, v<nrk17>.4s, v<nrl1>.s[0]
    umlal v<nre1a0>.2d, v<nrk18>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl1>.s[0]
    umlal v<atop>.2d, v<nrk19>.2s, v<nrl1>.s[0]
    umlal2 v<ae0>.2d, v<nrk19>.4s, v<nrl1>.s[1]
    umlal v<ao0>.2d, v<nrk17>.2s, v<nrl1>.s[1]
    umlal v<nre1a0>.2d, v<nrk20>.2s, v<nrl1>.s[1]
    umlal v<nro1a0>.2d, v<nrk18>.2s, v<nrl1>.s[1]
    umlal2 v<atop>.2d, v<nrk20>.4s, v<nrl1>.s[1]
    umlal v<ae0>.2d, v<nrk21>.2s, v<nrl1>.s[2]
    umlal2 v<ao0>.2d, v<nrk21>.4s, v<nrl1>.s[2]
    umlal v<nre1a0>.2d, v<nrk22>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl1>.s[2]
    umlal v<atop>.2d, v<nrk23>.2s, v<nrl1>.s[2]
    umlal2 v<ae0>.2d, v<nrk23>.4s, v<nrl1>.s[3]
    umlal v<ao0>.2d, v<nrk21>.2s, v<nrl1>.s[3]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrl1>.s[3]
    umlal v<nro1a0>.2d, v<nrk22>.2s, v<nrl1>.s[3]
    umlal2 v<atop>.2d, v<nrk24>.4s, v<nrl1>.s[3]
    ldp q<nrk25>, q<nrk26>, [x26, #400] // @slothy:reads=[neonconstants]
    ldp q<nrk27>, q<nrk28>, [x26, #432] // @slothy:reads=[neonconstants]
    ldr q<nrk29>, [x26, #464] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk25>.2s, v<nrl2>.s[0]
    umlal2 v<ao0>.2d, v<nrk25>.4s, v<nrl2>.s[0]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl2>.s[0]
    umlal v<atop>.2d, v<nrk27>.2s, v<nrl2>.s[0]
    umlal2 v<ae0>.2d, v<nrk27>.4s, v<nrl2>.s[1]
    umlal v<ao0>.2d, v<nrk28>.2s, v<nrl2>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk28>.4s, v<nrl2>.s[1]
    umlal v<nro1a0>.2d, v<nrk29>.2s, v<nrl2>.s[1]
    umlal2 v<atop>.2d, v<nrk29>.4s, v<nrl2>.s[1]
    mul x<rfirst>, x<zp0>, x19
    add x<bdtop>, x<bdtop>, x<rfirst>, lsr #32
    add x<atopword>, x<atopword>, x<medge>
    ushr v<ah0>.4s, v<napprox3>.4s, #15
    ushr v<ah1>.4s, v<napprox4>.4s, #15
    ushr v<ah2>.4s, v<napprox5>.4s, #15
    umov x<ahlo>, v<ah2>.d[1]
    add x<braw>, x<braw>, x<bdtop>
    add x<low>, x<braw>, x<ahlo>, lsl #31
    mov x<mask>, #4294967295
    add x<low>, x<low>, x<mask>
    add x<nrsc0>, x<nrsc0>, x<low>, lsr #32
    ext v<apast>.16b, v<ah2>.16b, v<ah0>.16b, #12
    shl v<aes>.2d, v<apast>.2d, #31
    shl v<aos>.2d, v<ah0>.2d, #31
    add v<ae0>.2d, v<ae0>.2d, v<aes>.2d
    add v<ao0>.2d, v<ao0>.2d, v<aos>.2d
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
    // UDOT projected each scalar high half. Add it before the ordinary pack.
    str q<ae0>, [sp, #176] // @slothy:writes=[apair0]
    ldp x<a0>, x<a2>, [sp, #176] // @slothy:reads=[apair0]
    str q<ao0>, [sp, #192] // @slothy:writes=[apair1]
    ldp x<a1>, x<a3>, [sp, #192] // @slothy:reads=[apair1]
    add x<nrsc0>, x<nrsc0>, x<a0>
    umulh x<rpart>, x<zp0>, x19
    add x<nrsc0>, x<nrsc0>, x<rpart>
    lsl x<ashift>, x<a1>, #32
    adds x<nrword0>, x<nrsc0>, x<ashift>
    umulh x<rpart>, x<zp0>, x20
    add x<a2>, x<a2>, x<rpart>
    extr x<ashift>, x<a3>, x<a1>, #32
    adcs x<nrword1>, x<a2>, x<ashift>
    str q<nre1a0>, [sp, #208] // @slothy:writes=[apair2]
    ldp x<a4>, x<a6>, [sp, #208] // @slothy:reads=[apair2]
    str q<nro1a0>, [sp, #224] // @slothy:writes=[apair3]
    ldp x<a5>, x<a7>, [sp, #224] // @slothy:reads=[apair3]
    umulh x<rpart>, x<zp0>, x21
    add x<a4>, x<a4>, x<rpart>
    extr x<ashift>, x<a5>, x<a3>, #32
    adcs x<nrword2>, x<a4>, x<ashift>
    umulh x<rpart>, x<zp0>, x22
    add x<a6>, x<a6>, x<rpart>
    extr x<ashift>, x<a7>, x<a5>, #32
    adcs x<nrword3>, x<a6>, x<ashift>
    str q<atop>, [sp, #240] // @slothy:writes=[apair4]
    ldp x<a8>, x<a9>, [sp, #240] // @slothy:reads=[apair4]
    umulh x<rpart>, x<zp0>, x23
    add x<a8>, x<a8>, x<rpart>
    extr x<ashift>, x<a9>, x<a7>, #32
    adcs x<nrword4>, x<a8>, x<ashift>
    umulh x<rpart>, x<zp0>, x24
    add x<atopword>, x<atopword>, x<rpart>
    lsr x<ashift>, x<a9>, #32
    adc x<nrword5>, x<atopword>, x<ashift>
    mul x<rpart>, x<zp0>, x20
    adds x<nrword0>, x<nrword0>, x<rpart>
    mul x<rpart>, x<zp0>, x21
    adcs x<nrword1>, x<nrword1>, x<rpart>
    mul x<rpart>, x<zp0>, x22
    adcs x<nrword2>, x<nrword2>, x<rpart>
    mul x<rpart>, x<zp0>, x23
    adcs x<nrword3>, x<nrword3>, x<rpart>
    mul x<rpart>, x<zp0>, x24
    adcs x<nrword4>, x<nrword4>, x<rpart>
    adc x<nrword5>, x<nrword5>, xzr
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
    adrp x26, .Lotherred
    add x26, x26, :lo12:.Lotherred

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
    // Six W-words with two upper-half adjustments. H1 and H12 use GPRs.
    // The discarded H0 needs only the byte estimate. H1 supplies the exact ceiling.
    ldp w<ma>, w<mb>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #48] // @slothy:reads=[neonconstants]
    umull x<braw>, w<ma>, w<mn>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #96] // @slothy:reads=[neonconstants]
    umull x<medge>, w<mb>, w<mu0>
    ldp w<ma>, w<mb>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp w<mn>, w<mm>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<medge>, w<mb>, w<mu1>, x<medge>
    ldp w<ma>, w<mb>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<medge>, w<mb>, w<mu0>, x<medge>
    ldp w<ma>, w<mb>, [sp, #152] // @slothy:reads=[lowpair1]
    ldp w<mn>, w<mm>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<medge>, w<mb>, w<mu1>, x<medge>
    ldp w<ma>, w<mb>, [sp, #160] // @slothy:reads=[lowpair2]
    ldp w<mn>, w<mm>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    ldp w<mu0>, w<mu1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<medge>, w<mb>, w<mu0>, x<medge>
    ldp w<ma>, w<mb>, [sp, #168] // @slothy:reads=[lowpair2]
    ldp w<mn>, w<mm>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<ma>, w<mn>, x<braw>
    umaddl x<braw>, w<mb>, w<mm>, x<braw>
    umaddl x<medge>, w<mb>, w<mu1>, x<medge>
    zip1 v<napprox5>.2d, v<napprox5>.2d, v<nzero>.2d
    uzp2 v<bh>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<bhi>.8h, v<nrl2>.8h, v<nrl2>.8h
    uzp2 v<bbytes>.16b, v<bh>.16b, v<bhi>.16b
    ldp q<nrk34>, q<nrk35>, [x26, #544] // @slothy:reads=[neonconstants]
    ldr q<nrk36>, [x26, #576] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk34>.16b, v<bbytes>.4b[0]
    udot v<napprox4>.4s, v<nrk35>.16b, v<bbytes>.4b[0]
    udot v<napprox5>.4s, v<nrk36>.16b, v<bbytes>.4b[0]
    ldp q<nrk37>, q<nrk38>, [x26, #592] // @slothy:reads=[neonconstants]
    ldr q<nrk39>, [x26, #624] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk37>.16b, v<bbytes>.4b[1]
    udot v<napprox4>.4s, v<nrk38>.16b, v<bbytes>.4b[1]
    udot v<napprox5>.4s, v<nrk39>.16b, v<bbytes>.4b[1]
    ldp q<nrk40>, q<nrk41>, [x26, #640] // @slothy:reads=[neonconstants]
    ldr q<nrk42>, [x26, #672] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk40>.16b, v<bbytes>.4b[2]
    udot v<napprox4>.4s, v<nrk41>.16b, v<bbytes>.4b[2]
    udot v<napprox5>.4s, v<nrk42>.16b, v<bbytes>.4b[2]
    zip1 v<btops>.2d, v<nre2a0>.2d, v<nro2a0>.2d
    umov x<mytop>, v<nre2a0>.d[1]
    add x<medge>, x<medge>, x<mytop>
    ldp q<nrk8>, q<nrk9>, [x26, #128] // @slothy:reads=[neonconstants]
    ldp q<nrk10>, q<nrk11>, [x26, #160] // @slothy:reads=[neonconstants]
    ldp q<nrk12>, q<nrk13>, [x26, #192] // @slothy:reads=[neonconstants]
    ldp q<nrk14>, q<nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    ldr q<nrk16>, [x26, #256] // @slothy:reads=[neonconstants]
    umlal v<nre0a0>.2d, v<nrk8>.2s, v<nrl0>.s[0]
    umlal2 v<nro0a0>.2d, v<nrk8>.4s, v<nrl0>.s[0]
    umlal v<nre1a0>.2d, v<nrk9>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk9>.4s, v<nrl0>.s[0]
    umlal v<btops>.2d, v<nrk10>.2s, v<nrl0>.s[0]
    umlal2 v<nre0a0>.2d, v<nrk10>.4s, v<nrl0>.s[1]
    umlal v<nro0a0>.2d, v<nrk11>.2s, v<nrl0>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk11>.4s, v<nrl0>.s[1]
    umlal v<nro1a0>.2d, v<nrk12>.2s, v<nrl0>.s[1]
    umlal2 v<btops>.2d, v<nrk12>.4s, v<nrl0>.s[1]
    umlal v<nre0a0>.2d, v<nrk13>.2s, v<nrl0>.s[2]
    umlal2 v<nro0a0>.2d, v<nrk13>.4s, v<nrl0>.s[2]
    umlal v<nre1a0>.2d, v<nrk14>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk14>.4s, v<nrl0>.s[2]
    umlal v<btops>.2d, v<nrk15>.2s, v<nrl0>.s[2]
    umlal2 v<nre0a0>.2d, v<nrk15>.4s, v<nrl0>.s[3]
    umlal v<nro0a0>.2d, v<nrk13>.2s, v<nrl0>.s[3]
    umlal v<nre1a0>.2d, v<nrk16>.2s, v<nrl0>.s[3]
    umlal v<nro1a0>.2d, v<nrk14>.2s, v<nrl0>.s[3]
    umlal2 v<btops>.2d, v<nrk16>.4s, v<nrl0>.s[3]
    ldp q<nrk17>, q<nrk18>, [x26, #272] // @slothy:reads=[neonconstants]
    ldp q<nrk19>, q<nrk20>, [x26, #304] // @slothy:reads=[neonconstants]
    ldp q<nrk21>, q<nrk22>, [x26, #336] // @slothy:reads=[neonconstants]
    ldp q<nrk23>, q<nrk24>, [x26, #368] // @slothy:reads=[neonconstants]
    umlal v<nre0a0>.2d, v<nrk17>.2s, v<nrl1>.s[0]
    umlal2 v<nro0a0>.2d, v<nrk17>.4s, v<nrl1>.s[0]
    umlal v<nre1a0>.2d, v<nrk18>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl1>.s[0]
    umlal v<btops>.2d, v<nrk19>.2s, v<nrl1>.s[0]
    umlal2 v<nre0a0>.2d, v<nrk19>.4s, v<nrl1>.s[1]
    umlal v<nro0a0>.2d, v<nrk17>.2s, v<nrl1>.s[1]
    umlal v<nre1a0>.2d, v<nrk20>.2s, v<nrl1>.s[1]
    umlal v<nro1a0>.2d, v<nrk18>.2s, v<nrl1>.s[1]
    umlal2 v<btops>.2d, v<nrk20>.4s, v<nrl1>.s[1]
    umlal v<nre0a0>.2d, v<nrk21>.2s, v<nrl1>.s[2]
    umlal2 v<nro0a0>.2d, v<nrk21>.4s, v<nrl1>.s[2]
    umlal v<nre1a0>.2d, v<nrk22>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl1>.s[2]
    umlal v<btops>.2d, v<nrk23>.2s, v<nrl1>.s[2]
    umlal2 v<nre0a0>.2d, v<nrk23>.4s, v<nrl1>.s[3]
    umlal v<nro0a0>.2d, v<nrk21>.2s, v<nrl1>.s[3]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrl1>.s[3]
    umlal v<nro1a0>.2d, v<nrk22>.2s, v<nrl1>.s[3]
    umlal2 v<btops>.2d, v<nrk24>.4s, v<nrl1>.s[3]
    ldp q<nrk25>, q<nrk26>, [x26, #400] // @slothy:reads=[neonconstants]
    ldp q<nrk27>, q<nrk28>, [x26, #432] // @slothy:reads=[neonconstants]
    ldp q<nrk29>, q<nrk30>, [x26, #464] // @slothy:reads=[neonconstants]
    ldp q<nrk31>, q<nrk32>, [x26, #496] // @slothy:reads=[neonconstants]
    ldr q<nrk33>, [x26, #528] // @slothy:reads=[neonconstants]
    umlal v<nre0a0>.2d, v<nrk25>.2s, v<nrl2>.s[0]
    umlal2 v<nro0a0>.2d, v<nrk25>.4s, v<nrl2>.s[0]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl2>.s[0]
    umlal v<btops>.2d, v<nrk27>.2s, v<nrl2>.s[0]
    umlal2 v<nre0a0>.2d, v<nrk27>.4s, v<nrl2>.s[1]
    umlal v<nro0a0>.2d, v<nrk28>.2s, v<nrl2>.s[1]
    umlal2 v<nre1a0>.2d, v<nrk28>.4s, v<nrl2>.s[1]
    umlal v<nro1a0>.2d, v<nrk29>.2s, v<nrl2>.s[1]
    umlal2 v<btops>.2d, v<nrk29>.4s, v<nrl2>.s[1]
    umlal v<nre0a0>.2d, v<nrk30>.2s, v<nrl2>.s[2]
    umlal2 v<nro0a0>.2d, v<nrk30>.4s, v<nrl2>.s[2]
    umlal v<nre1a0>.2d, v<nrk31>.2s, v<nrl2>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk31>.4s, v<nrl2>.s[2]
    umlal v<btops>.2d, v<nrk32>.2s, v<nrl2>.s[2]
    umlal2 v<nre0a0>.2d, v<nrk32>.4s, v<nrl2>.s[3]
    umlal v<nro0a0>.2d, v<nrk30>.2s, v<nrl2>.s[3]
    umlal v<nre1a0>.2d, v<nrk33>.2s, v<nrl2>.s[3]
    umlal v<nro1a0>.2d, v<nrk31>.2s, v<nrl2>.s[3]
    umlal2 v<btops>.2d, v<nrk33>.4s, v<nrl2>.s[3]
    ext v<nro2a0>.16b, v<btops>.16b, v<nzero>.16b, #8
    str x<medge>, [sp, #192] // @slothy:writes=[mixtop]
    ldr d<medgev>, [sp, #192] // @slothy:reads=[mixtop]
    zip1 v<nre2a0>.2d, v<btops>.2d, v<medgev>.2d
    // H1 is exact modulo W. Lower omitted columns cost <0.563.
    // The lost fractional carry is therefore recovered by ceiling.
    add x<braw>, x<braw>, x<bdtop>
    ushr v<bh0>.4s, v<napprox3>.4s, #15
    ushr v<bh1>.4s, v<napprox4>.4s, #15
    ushr v<bh2>.4s, v<napprox5>.4s, #15
    umov x<bh23>, v<bh2>.d[1]
    add x<bp3>, x<braw>, x<bh23>, lsl #31
    mov x<bmask>, #4294967295
    add x<bp3>, x<bp3>, x<bmask>
    umov w<bold>, v<nh2>.s[3]
    add x<bspill>, x<bspill>, x<bold>, lsl #31
    add x<bspill>, x<bspill>, x<bp3>, lsr #32
    ext v<bpast>.16b, v<bh2>.16b, v<bh0>.16b, #12
    shl v<beven>.2d, v<bpast>.2d, #31
    shl v<bodd>.2d, v<bh0>.2d, #31
    add v<nre0a0>.2d, v<nre0a0>.2d, v<beven>.2d
    add v<nro0a0>.2d, v<nro0a0>.2d, v<bodd>.2d
    ext v<bpast>.16b, v<bh0>.16b, v<bh1>.16b, #12
    shl v<beven>.2d, v<bpast>.2d, #31
    shl v<bodd>.2d, v<bh1>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<beven>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<bodd>.2d
    zip1 v<bh2>.2d, v<bh2>.2d, v<nzero>.2d
    ext v<bpast>.16b, v<bh1>.16b, v<bh2>.16b, #12
    shl v<beven>.2d, v<bpast>.2d, #31
    shl v<bodd>.2d, v<bh2>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<beven>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<bodd>.2d
    // Join the shifted odd columns and add to the even columns modulo R.
    ext v<nrshift0>.16b, v<nzero>.16b, v<nro0a0>.16b, #12
    stp q<nre0a0>, q<nrshift0>, [sp, #320] // @slothy:writes=[redcpair0]
    ldp x<nreLo>, x<nreHi>, [sp, #320] // @slothy:reads=[redcpair0]
    ldp x<nroLo>, x<nroHi>, [sp, #336] // @slothy:reads=[redcpair0]
    add x<nreLo>, x<nreLo>, x<bspill>
    adds x<nrword0>, x<nreLo>, x<nroLo>
    adcs x<nrword1>, x<nreHi>, x<nroHi>
    ext v<nrshift1>.16b, v<nro0a0>.16b, v<nro1a0>.16b, #12
    stp q<nre1a0>, q<nrshift1>, [sp, #352] // @slothy:writes=[redcpair1]
    ldp x<nreLo>, x<nreHi>, [sp, #352] // @slothy:reads=[redcpair1]
    ldp x<nroLo>, x<nroHi>, [sp, #368] // @slothy:reads=[redcpair1]
    adcs x<nrword2>, x<nreLo>, x<nroLo>
    adcs x<nrword3>, x<nreHi>, x<nroHi>
    ext v<nrshift2>.16b, v<nro1a0>.16b, v<nro2a0>.16b, #12
    stp q<nre2a0>, q<nrshift2>, [sp, #384] // @slothy:writes=[redcpair2]
    ldp x<nreLo>, x<nreHi>, [sp, #384] // @slothy:reads=[redcpair2]
    ldp x<nroLo>, x<nroHi>, [sp, #400] // @slothy:reads=[redcpair2]
    adcs x<nrword4>, x<nreLo>, x<nroLo>
    adc x<nrword5>, x<nreHi>, x<nroHi>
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
    add sp, sp, #560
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
    .word 1311067328, 3888191177, 1927199740, 364675613
.Lbls_neonred_9:
    .word 2979350828, 4710497, 2536452168, 3582249682
.Lbls_neonred_10:
    .word 2847647938, 178430044, 3067857377, 1798552572
.Lbls_neonred_11:
    .word 2714782912, 2853493056, 1005604213, 3188809063
.Lbls_neonred_12:
    .word 1957954684, 1869935915, 1119740132, 458993436
.Lbls_neonred_13:
    .word 1017818917, 3670093309, 562153422, 338106177
.Lbls_neonred_14:
    .word 3249514531, 1088348994, 507877737, 3191950707
.Lbls_neonred_15:
    .word 3057323664, 44181570, 426853325, 562153422
.Lbls_neonred_16:
    .word 338106177, 507877737, 3191950707, 3057323664
.Lbls_neonred_17:
    .word 1036554117, 736908621, 2708297539, 1843451051
.Lbls_neonred_18:
    .word 1955188858, 677939066, 2785270033, 2946658775
.Lbls_neonred_19:
    .word 2168288315, 39084878, 3724667958, 2708297539
.Lbls_neonred_20:
    .word 1843451051, 2785270033, 2946658775, 2168288315
.Lbls_neonred_21:
    .word 1316090329, 1009626489, 2412157759, 78874170
.Lbls_neonred_22:
    .word 3510782361, 803418254, 222395008, 2870821871
.Lbls_neonred_23:
    .word 3641149143, 68879755, 3276310694, 2412157759
.Lbls_neonred_24:
    .word 78874170, 222395008, 2870821871, 3641149143
.Lbls_neonred_25:
    .word 690207139, 2635067056, 1565460877, 1646495204
.Lbls_neonred_26:
    .word 591084387, 572135259, 1605816722, 754961679
.Lbls_neonred_27:
    .word 503364750, 235101083, 2370513428, 1308166541
.Lbls_neonred_28:
    .word 3497638307, 565670814, 2928352404, 2910530511
.Lbls_neonred_29:
    .word 2843259395, 7618799, 124909876, 21023041
.Lbls_neonred_30:
    .word 423409230, 1008836978, 567962599, 3658787349
.Lbls_neonred_31:
    .word 348208049, 3239998615, 507559424, 1086222293
.Lbls_neonred_32:
    .word 3199615657, 3053591306, 16334932, 4179186853
.Lbls_neonred_33:
    .word 3276725821, 1318010273, 2403115307, 1006906221
.Lbls_neonred_34:
    .word 80833908, 3507319974, 221226536, 799746223
.Lbls_neonred_35:
    .word 2883170177, 3640951042, 1441988, 381928670
.Lbls_neonred_36:
    .word 3103821097, 53341, 503336349, 8546
.Lbls_neonred_37:
    .word 1728097827, 43359, 1677765922, 44
.Lbls_neonred_38:
    .word 1258293022, 270, 32958, 48746
.Lotherred:
.Lotherred_0:
    .word 4272618644, 3467665670, 3798519640, 1756567294
.Lotherred_1:
    .word 2394086220, 434948622, 3370322760, 384773872
.Lotherred_2:
    .word 3654357992, 678091666, 4294770685, 2314469372
.Lotherred_3:
    .word 2774239713, 1419974265, 426853325, 4188344376
.Lotherred_4:
    .word 3724667958, 3291679804, 3276310694, 371304168
.Lotherred_5:
    .word 1783278100, 3188182706, 3120496639, 4294945451
.Lotherred_6:
    .word 69360610, 44181570, 39084878, 68879755
.Lotherred_7:
    .word 16962214, 436277738, 0, 0
.Lotherred_8:
    .word 1311067328, 3888191177, 1927199740, 364675613
.Lotherred_9:
    .word 2979350828, 4710497, 2536452168, 3582249682
.Lotherred_10:
    .word 2847647938, 178430044, 3067857377, 1798552572
.Lotherred_11:
    .word 2714782912, 2853493056, 1005604213, 3188809063
.Lotherred_12:
    .word 1957954684, 1869935915, 1119740132, 458993436
.Lotherred_13:
    .word 1017818917, 3670093309, 562153422, 338106177
.Lotherred_14:
    .word 3249514531, 1088348994, 507877737, 3191950707
.Lotherred_15:
    .word 3057323664, 44181570, 426853325, 562153422
.Lotherred_16:
    .word 338106177, 507877737, 3191950707, 3057323664
.Lotherred_17:
    .word 1036554117, 736908621, 2708297539, 1843451051
.Lotherred_18:
    .word 1955188858, 677939066, 2785270033, 2946658775
.Lotherred_19:
    .word 2168288315, 39084878, 3724667958, 2708297539
.Lotherred_20:
    .word 1843451051, 2785270033, 2946658775, 2168288315
.Lotherred_21:
    .word 1316090329, 1009626489, 2412157759, 78874170
.Lotherred_22:
    .word 3510782361, 803418254, 222395008, 2870821871
.Lotherred_23:
    .word 3641149143, 68879755, 3276310694, 2412157759
.Lotherred_24:
    .word 78874170, 222395008, 2870821871, 3641149143
.Lotherred_25:
    .word 690207139, 2635067056, 1565460877, 1646495204
.Lotherred_26:
    .word 591084387, 572135259, 1605816722, 754961679
.Lotherred_27:
    .word 503364750, 235101083, 2370513428, 1308166541
.Lotherred_28:
    .word 3497638307, 565670814, 2928352404, 2910530511
.Lotherred_29:
    .word 2843259395, 7618799, 124909876, 21023041
.Lotherred_30:
    .word 2975072255, 4138792484, 514588670, 1731252896
.Lotherred_31:
    .word 4085584575, 1129032919, 1685539716, 1260103606
.Lotherred_32:
    .word 964683418, 436277738, 3120496639, 514588670
.Lotherred_33:
    .word 1731252896, 1685539716, 1260103606, 964683418
.Lotherred_34:
    .word 423409230, 1008836978, 567962599, 3658787349
.Lotherred_35:
    .word 348208049, 3239998615, 507559424, 1086222293
.Lotherred_36:
    .word 3199615657, 3053591306, 16334932, 4179186853
.Lotherred_37:
    .word 3276725821, 1318010273, 2403115307, 1006906221
.Lotherred_38:
    .word 80833908, 3507319974, 221226536, 799746223
.Lotherred_39:
    .word 2883170177, 3640951042, 1441988, 381928670
.Lotherred_40:
    .word 3115420969, 2971586653, 519458205, 4133953890
.Lotherred_41:
    .word 1744023075, 4083460447, 1682156834, 1128988716
.Lotherred_42:
    .word 1262028574, 958005518, 16744638, 4290362986
.section .note.GNU-stack,"",%progbits
