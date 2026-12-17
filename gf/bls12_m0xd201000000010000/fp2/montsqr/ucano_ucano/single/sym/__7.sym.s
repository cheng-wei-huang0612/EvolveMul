// @id: gf_bls12_m0xd201000000010000_fp2_montsqr__7
// @tags: bls12-381, fp2, montsqr, ucano-ucano, fused
// @parent: __0
// @note: Forward lift digits to the scalar strip and project two cancellation columns together.
// @frame-bytes: 464

// x0 = out, x1 = a + bu. Canonical Montgomery inputs with R = 2^384 and u^2 = -1.
// Form s = a+b, d = a+p-b and t = 2a privately before either output store.
// Both s*d and t*b are below 4p^2. Only b may still be read after storing the real coefficient.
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
    movi v<napprox0>.16b, #0
    udot v<napprox0>.4s, v<nset0>.16b, v<natop>.4b[0]
    movi v<napprox1>.16b, #0
    udot v<napprox1>.4s, v<nset0>.16b, v<natop>.4b[1]
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<nset0>.16b, v<natop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<nset1>.16b, {v<nbtop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<nset1>.16b, v<natop>.4b[0]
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
    // X=high64(A0*B0)+a2*b0+a0*b2 < 3W for 64-bit A0,B0.
    // Keep both carry bits. Column 3 absorbs floor(X/S).
    ldr x<nleft>, [x2, #96] // @slothy:reads=[formt]
    ldr x<nright>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<nproduct0>, x<nleft>, x<nright>
    umulh x<nupper>, x<nleft>, x<nright>
    ldp w<nsa0>, w<nsa1>, [x2, #96] // @slothy:reads=[formt]
    ldp w<nsa2>, w<nsa3>, [x2, #104] // @slothy:reads=[formt]
    ldp w<nsb0>, w<nsb1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<nsb2>, w<nsb3>, [x1, #56] // @slothy:reads=[field_buffers]
    umull x<nterm>, w<nsa2>, w<nsb0>
    adds x<nupper>, x<nupper>, x<nterm>
    cset x<nwide>, cs
    umull x<nterm>, w<nsa0>, w<nsb2>
    adds x<nupper>, x<nupper>, x<nterm>
    adc x<nwide>, x<nwide>, xzr
    extr x<nwide>, x<nwide>, x<nupper>, #32
    umull x<nraw3>, w<nsa3>, w<nsb0>
    umaddl x<nraw3>, w<nsa2>, w<nsb1>, x<nraw3>
    umaddl x<nraw3>, w<nsa1>, w<nsb2>, x<nraw3>
    umaddl x<nraw3>, w<nsa0>, w<nsb3>, x<nraw3>
    add x<nproduct1>, x<nupper>, x<nraw3>, lsl #32
    ushr v<nh0>.4s, v<napprox0>.4s, #15
    umov w<nadjust>, v<nh0>.s[3]
    add x<nc3>, x<nraw3>, x<nwide>
    add x<nc3>, x<nc3>, x<nadjust>, lsl #63
    stp x<nproduct0>, x<nproduct1>, [sp, #128] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[lowpair0]
    // Project columns 4..7 as even and odd pairs.
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<nprev1>.16b, v<nh0>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<nprev1>.2d, #31
    uzp1 v<npar0g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide0g0>.16b, v<nzero>.16b, v<npar0g0>.16b, #4
    umull2 v<nmac4b0>.2d, v<nslide0g0>.4s, v<nb1>.s[2]
    uzp2 v<npar1g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide1g0>.16b, v<nzero>.16b, v<npar1g0>.16b, #4
    umlal2 v<nmac4b0>.2d, v<nslide1g0>.4s, v<nb1>.s[1]
    umlal v<nmac4b0>.2d, v<npar0g0>.2s, v<nb1>.s[0]
    add v<neven1>.2d, v<neven1>.2d, v<nmac4b0>.2d
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umull2 v<nmac5b0>.2d, v<nslide0g0>.4s, v<nb1>.s[3]
    umlal2 v<nmac5b0>.2d, v<nslide1g0>.4s, v<nb1>.s[2]
    umlal v<nmac5b0>.2d, v<npar0g0>.2s, v<nb1>.s[1]
    umlal v<nmac5b0>.2d, v<npar1g0>.2s, v<nb1>.s[0]
    add v<nodd1>.2d, v<nodd1>.2d, v<nmac5b0>.2d
    stp q<neven1>, q<nodd1>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #304] // @slothy:reads=[neonpair1]
    ldp w<nsa4>, w<nsa5>, [x2, #112] // @slothy:reads=[formt]
    umaddl x<nc4>, w<nsa4>, w<nsb0>, x<nc4>
    umaddl x<nc4>, w<nsa3>, w<nsb1>, x<nc4>
    umaddl x<nc4>, w<nsa2>, w<nsb2>, x<nc4>
    umaddl x<nc4>, w<nsa1>, w<nsb3>, x<nc4>
    umaddl x<nc5>, w<nsa5>, w<nsb0>, x<nc5>
    umaddl x<nc5>, w<nsa4>, w<nsb1>, x<nc5>
    umaddl x<nc5>, w<nsa3>, w<nsb2>, x<nc5>
    umaddl x<nc5>, w<nsa2>, w<nsb3>, x<nc5>
    extr x<nshift>, x<nc5>, x<nc3>, #32
    adds x<nproduct2>, x<nc4>, x<nshift>
    ldp w<nsa6>, w<nsa7>, [x2, #120] // @slothy:reads=[formt]
    umaddl x<nc6>, w<nsa6>, w<nsb0>, x<nc6>
    umaddl x<nc6>, w<nsa5>, w<nsb1>, x<nc6>
    umaddl x<nc6>, w<nsa4>, w<nsb2>, x<nc6>
    umaddl x<nc6>, w<nsa3>, w<nsb3>, x<nc6>
    umaddl x<nc7>, w<nsa7>, w<nsb0>, x<nc7>
    umaddl x<nc7>, w<nsa6>, w<nsb1>, x<nc7>
    umaddl x<nc7>, w<nsa5>, w<nsb2>, x<nc7>
    umaddl x<nc7>, w<nsa4>, w<nsb3>, x<nc7>
    extr x<nshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<nshift>
    stp x<nproduct2>, x<nproduct3>, [sp, #144] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[lowpair1]
    // Project columns 8..11 as even and odd pairs.
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<nprev2>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<nprev2>.2d, #31
    umull2 v<nmac8b0>.2d, v<nslide0g0>.4s, v<nb2>.s[2]
    umlal2 v<nmac8b0>.2d, v<nslide1g0>.4s, v<nb2>.s[1]
    umlal v<nmac8b0>.2d, v<npar0g0>.2s, v<nb2>.s[0]
    umlal v<nmac8b0>.2d, v<npar1g0>.2s, v<nb1>.s[3]
    uzp1 v<npar0g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide0g1>.16b, v<npar0g0>.16b, v<npar0g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide0g1>.2s, v<nb1>.s[2]
    uzp2 v<npar1g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide1g1>.16b, v<npar1g0>.16b, v<npar1g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide1g1>.2s, v<nb1>.s[1]
    umlal2 v<nmac8b0>.2d, v<npar0g0>.4s, v<nb1>.s[0]
    add v<neven2>.2d, v<neven2>.2d, v<nmac8b0>.2d
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umull2 v<nmac9b0>.2d, v<nslide0g0>.4s, v<nb2>.s[3]
    umlal2 v<nmac9b0>.2d, v<nslide1g0>.4s, v<nb2>.s[2]
    umlal v<nmac9b0>.2d, v<npar0g0>.2s, v<nb2>.s[1]
    umlal v<nmac9b0>.2d, v<npar1g0>.2s, v<nb2>.s[0]
    umlal v<nmac9b0>.2d, v<nslide0g1>.2s, v<nb1>.s[3]
    umlal v<nmac9b0>.2d, v<nslide1g1>.2s, v<nb1>.s[2]
    umlal2 v<nmac9b0>.2d, v<npar0g0>.4s, v<nb1>.s[1]
    umlal2 v<nmac9b0>.2d, v<npar1g0>.4s, v<nb1>.s[0]
    add v<nodd2>.2d, v<nodd2>.2d, v<nmac9b0>.2d
    stp q<neven2>, q<nodd2>, [sp, #256] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #256] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #272] // @slothy:reads=[neonpair0]
    ldp w<nsa8>, w<nsa9>, [x2, #128] // @slothy:reads=[formt]
    umaddl x<nc8>, w<nsa8>, w<nsb0>, x<nc8>
    umaddl x<nc8>, w<nsa7>, w<nsb1>, x<nc8>
    umaddl x<nc8>, w<nsa6>, w<nsb2>, x<nc8>
    umaddl x<nc8>, w<nsa5>, w<nsb3>, x<nc8>
    umaddl x<nc9>, w<nsa9>, w<nsb0>, x<nc9>
    umaddl x<nc9>, w<nsa8>, w<nsb1>, x<nc9>
    umaddl x<nc9>, w<nsa7>, w<nsb2>, x<nc9>
    umaddl x<nc9>, w<nsa6>, w<nsb3>, x<nc9>
    extr x<nshift>, x<nc9>, x<nc7>, #32
    adcs x<nproduct4>, x<nc8>, x<nshift>
    ldp w<nsa10>, w<nsa11>, [x2, #136] // @slothy:reads=[formt]
    umaddl x<nc10>, w<nsa10>, w<nsb0>, x<nc10>
    umaddl x<nc10>, w<nsa9>, w<nsb1>, x<nc10>
    umaddl x<nc10>, w<nsa8>, w<nsb2>, x<nc10>
    umaddl x<nc10>, w<nsa7>, w<nsb3>, x<nc10>
    umaddl x<nc11>, w<nsa11>, w<nsb0>, x<nc11>
    umaddl x<nc11>, w<nsa10>, w<nsb1>, x<nc11>
    umaddl x<nc11>, w<nsa9>, w<nsb2>, x<nc11>
    umaddl x<nc11>, w<nsa8>, w<nsb3>, x<nc11>
    extr x<nshift>, x<nc11>, x<nc9>, #32
    adcs x<nproduct5>, x<nc10>, x<nshift>
    stp x<nproduct4>, x<nproduct5>, [sp, #160] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[lowpair2]
    // Accumulate raw high columns 12..15 modulo W.
    umull v<neven3>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umlal v<neven3>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<neven3>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal2 v<neven3>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal2 v<neven3>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<neven3>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<neven3>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal v<neven3>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    umull v<nodd3>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
    umlal v<nodd3>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal2 v<nodd3>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal2 v<nodd3>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<nodd3>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<nodd3>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal v<nodd3>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal v<nodd3>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    stp q<neven3>, q<nodd3>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nrsc0>, x<nrsc2>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nrsc1>, x<nrsc3>, [sp, #304] // @slothy:reads=[neonpair1]
    umaddl x<nrsc0>, w<nsa11>, w<nsb1>, x<nrsc0>
    umaddl x<nrsc0>, w<nsa10>, w<nsb2>, x<nrsc0>
    umaddl x<nrsc0>, w<nsa9>, w<nsb3>, x<nrsc0>
    umaddl x<nrsc1>, w<nsa11>, w<nsb2>, x<nrsc1>
    umaddl x<nrsc1>, w<nsa10>, w<nsb3>, x<nrsc1>
    umaddl x<nrsc2>, w<nsa11>, w<nsb3>, x<nrsc2>
    // P11>>32 crosses R. Include the low addition carry exactly once.
    lsr x<nspill>, x<nc11>, #32
    adc x<nrsc0>, x<nrsc0>, x<nspill>
    // Accumulate raw high columns 16..19 modulo W.
    umull2 v<nre1a0>.2d, v<npar1g0>.4s, v<nb2>.s[3]
    umlal2 v<nre1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[2]
    umlal2 v<nre1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[1]
    umlal v<nre1a0>.2d, v<npar0g1>.2s, v<nb2>.s[0]
    umlal v<nre1a0>.2d, v<npar1g1>.2s, v<nb1>.s[3]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[2]
    ext v<nslide1g2>.16b, v<npar1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[1]
    umull2 v<nro1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[3]
    umlal2 v<nro1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[2]
    umlal v<nro1a0>.2d, v<npar0g1>.2s, v<nb2>.s[1]
    umlal v<nro1a0>.2d, v<npar1g1>.2s, v<nb2>.s[0]
    umlal v<nro1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[3]
    umlal v<nro1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[2]
    // Accumulate raw high columns 20..23 modulo W.
    umull v<nre2a0>.2d, v<npar1g1>.2s, v<nb2>.s[3]
    umlal v<nre2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[2]
    umlal v<nre2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[1]
    umull v<nro2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[3]
    umlal v<nro2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[2]
    // The last two projection lanes now track the low discarded pair.
    zip1 v<atop>.2d, v<nre2a0>.2d, v<nro2a0>.2d
    umov x<atopword>, v<nre2a0>.d[1]
    zip1 v<napprox5>.2d, v<napprox5>.2d, v<nzero>.2d
    umov w<aprev>, v<nh2>.s[3]
    add x<nrsc0>, x<nrsc0>, x<aprev>, lsl #31
    ldr x<ainverse>, [x26, #80] // @slothy:reads=[neonconstants]
    ldp w<al0>, w<al1>, [sp, #168] // @slothy:reads=[lowpair2]
    // Treat each pair of matrix columns as a vector. All products here are modulo W.
    ldp w<ax0>, w<ax1>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp w<ac0>, w<ac1>, [x26, #0] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #8] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    ldp w<ax0>, w<ax1>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp w<ac0>, w<ac1>, [x26, #16] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #24] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    ldp w<ax0>, w<ax1>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp w<ac0>, w<ac1>, [x26, #32] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #40] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    ldr q<pricecoef>, [x26, #64] // @slothy:reads=[neonconstants]
    umull v<price0>.2d, v<pricecoef>.2s, v<nrl2>.s[0]
    umlal2 v<price0>.2d, v<pricecoef>.4s, v<nrl2>.s[1]
    ldr q<pricecoef>, [x26, #48] // @slothy:reads=[neonconstants]
    umlal v<price0>.2d, v<pricecoef>.2s, v<nrl1>.s[2]
    umlal2 v<price0>.2d, v<pricecoef>.4s, v<nrl1>.s[3]
    umov x<more>, v<price0>.d[0]
    add x<al0>, x<al0>, x<more>
    umov x<more>, v<price0>.d[1]
    add x<al1>, x<al1>, x<more>
    // One 64-bit Montgomery cancellation instead of a large quotient.
    add x<alow>, x<al0>, x<al1>, lsl #32
    mul x<az>, x<alow>, x<ainverse>
    dup v<azv>.2d, x<az>
    lsr x<azh>, x<az>, #32
    ldp q<nrk6>, q<nrk7>, [x26, #96] // @slothy:reads=[neonconstants]
    umull v<ae0>.2d, v<nrk6>.2s, v<nrl0>.s[0]
    umull2 v<ao0>.2d, v<nrk6>.4s, v<nrl0>.s[0]
    ldr q<nrk30>, [x26, #480] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk30>.2s, v<nrl0>.s[0]
    umlal v<nre1a0>.2d, v<nrk7>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk7>.4s, v<nrl0>.s[0]
    ldp q<nrk8>, q<nrk9>, [x26, #128] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk8>.2s, v<nrl0>.s[1]
    umlal2 v<ao0>.2d, v<nrk8>.4s, v<nrl0>.s[1]
    umlal2 v<atop>.2d, v<nrk30>.4s, v<nrl0>.s[1]
    umlal v<nre1a0>.2d, v<nrk9>.2s, v<nrl0>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk9>.4s, v<nrl0>.s[1]
    ldp q<nrk10>, q<nrk11>, [x26, #160] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk10>.2s, v<nrl0>.s[2]
    umlal2 v<ao0>.2d, v<nrk10>.4s, v<nrl0>.s[2]
    ldr q<nrk31>, [x26, #496] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk31>.2s, v<nrl0>.s[2]
    umlal v<nre1a0>.2d, v<nrk11>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk11>.4s, v<nrl0>.s[2]
    ldp q<nrk12>, q<nrk13>, [x26, #192] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk12>.2s, v<nrl0>.s[3]
    umlal2 v<ao0>.2d, v<nrk12>.4s, v<nrl0>.s[3]
    umlal2 v<atop>.2d, v<nrk31>.4s, v<nrl0>.s[3]
    umlal v<nre1a0>.2d, v<nrk13>.2s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk13>.4s, v<nrl0>.s[3]
    ldp q<nrk14>, q<nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk14>.2s, v<nrl1>.s[0]
    umlal2 v<ao0>.2d, v<nrk14>.4s, v<nrl1>.s[0]
    ldr q<nrk32>, [x26, #512] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk32>.2s, v<nrl1>.s[0]
    umlal v<nre1a0>.2d, v<nrk15>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk15>.4s, v<nrl1>.s[0]
    ldp q<nrk16>, q<nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk16>.2s, v<nrl1>.s[1]
    umlal2 v<ao0>.2d, v<nrk16>.4s, v<nrl1>.s[1]
    umlal2 v<atop>.2d, v<nrk32>.4s, v<nrl1>.s[1]
    umlal v<nre1a0>.2d, v<nrk17>.2s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk17>.4s, v<nrl1>.s[1]
    ldp q<nrk18>, q<nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk18>.2s, v<nrl1>.s[2]
    umlal2 v<ao0>.2d, v<nrk18>.4s, v<nrl1>.s[2]
    ldr q<nrk33>, [x26, #528] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk33>.2s, v<nrl1>.s[2]
    umlal v<nre1a0>.2d, v<nrk19>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk19>.4s, v<nrl1>.s[2]
    ldp q<nrk20>, q<nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk20>.2s, v<nrl1>.s[3]
    umlal2 v<ao0>.2d, v<nrk20>.4s, v<nrl1>.s[3]
    umlal2 v<atop>.2d, v<nrk33>.4s, v<nrl1>.s[3]
    umlal v<nre1a0>.2d, v<nrk21>.2s, v<nrl1>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk21>.4s, v<nrl1>.s[3]
    ldp q<nrk22>, q<nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk22>.2s, v<nrl2>.s[0]
    umlal2 v<ao0>.2d, v<nrk22>.4s, v<nrl2>.s[0]
    ldr q<nrk34>, [x26, #544] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk34>.2s, v<nrl2>.s[0]
    umlal v<nre1a0>.2d, v<nrk23>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk23>.4s, v<nrl2>.s[0]
    ldp q<nrk24>, q<nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk24>.2s, v<nrl2>.s[1]
    umlal2 v<ao0>.2d, v<nrk24>.4s, v<nrl2>.s[1]
    umlal2 v<atop>.2d, v<nrk34>.4s, v<nrl2>.s[1]
    umlal v<nre1a0>.2d, v<nrk25>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk25>.4s, v<nrl2>.s[1]
    ldp q<nrk26>, q<nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk26>.2s, v<azv>.s[0]
    umlal2 v<ao0>.2d, v<nrk26>.4s, v<azv>.s[0]
    ldr q<nrk35>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk35>.2s, v<azv>.s[0]
    umlal v<nre1a0>.2d, v<nrk27>.2s, v<azv>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk27>.4s, v<azv>.s[0]
    ldp q<nrk28>, q<nrk29>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk28>.2s, v<azv>.s[1]
    umlal2 v<ao0>.2d, v<nrk28>.4s, v<azv>.s[1]
    umlal2 v<atop>.2d, v<nrk35>.4s, v<azv>.s[1]
    umlal v<nre1a0>.2d, v<nrk29>.2s, v<azv>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk29>.4s, v<azv>.s[1]
    lsr x<ap1>, x19, #32
    umaddl x<al0>, w<az>, w19, x<al0>
    umaddl x<al1>, w<az>, w<ap1>, x<al1>
    umaddl x<al1>, w<azh>, w19, x<al1>
    lsr x<ap11>, x24, #32
    umaddl x<atopword>, w<azh>, w<ap11>, x<atopword>
    // Dot the top bytes of x0..x9 and the two digits of z.
    uzp2 v<ah0>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<abytes>.16b, v<ah0>.16b, v<ah0>.16b
    ldp q<nrk36>, q<nrk37>, [x26, #576] // @slothy:reads=[neonconstants]
    ldr q<nrk38>, [x26, #608] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk36>.16b, v<abytes>.4b[0]
    udot v<napprox4>.4s, v<nrk37>.16b, v<abytes>.4b[0]
    udot v<napprox5>.4s, v<nrk38>.16b, v<abytes>.4b[0]
    ldp q<nrk39>, q<nrk40>, [x26, #624] // @slothy:reads=[neonconstants]
    ldr q<nrk41>, [x26, #656] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk39>.16b, v<abytes>.4b[1]
    udot v<napprox4>.4s, v<nrk40>.16b, v<abytes>.4b[1]
    udot v<napprox5>.4s, v<nrk41>.16b, v<abytes>.4b[1]
    zip1 v<alast>.2d, v<nrl2>.2d, v<azv>.2d
    uzp2 v<ah1>.8h, v<alast>.8h, v<alast>.8h
    uzp2 v<abytes>.16b, v<ah1>.16b, v<ah1>.16b
    ldp q<nrk42>, q<nrk43>, [x26, #672] // @slothy:reads=[neonconstants]
    ldr q<nrk44>, [x26, #704] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk42>.16b, v<abytes>.4b[0]
    udot v<napprox4>.4s, v<nrk43>.16b, v<abytes>.4b[0]
    udot v<napprox5>.4s, v<nrk44>.16b, v<abytes>.4b[0]
    ushr v<ah0>.4s, v<napprox3>.4s, #15
    ushr v<ah1>.4s, v<napprox4>.4s, #15
    ushr v<ah2>.4s, v<napprox5>.4s, #15
    // H0+S*H1 is divisible by W. Carry its full floor into H2.
    umov x<ahlo>, v<ah2>.d[1]
    add x<al0>, x<al0>, x<ahlo>, lsl #63
    add x<al1>, x<al1>, x<ahlo>, lsl #31
    cmp x<al0>, #1
    lsr x<across>, x<al1>, #32
    adc x<nrsc0>, x<nrsc0>, x<across>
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
    str q<ae0>, [sp, #176] // @slothy:writes=[apair0]
    ldp x<a0>, x<a2>, [sp, #176] // @slothy:reads=[apair0]
    str q<ao0>, [sp, #192] // @slothy:writes=[apair1]
    ldp x<a1>, x<a3>, [sp, #192] // @slothy:reads=[apair1]
    add x<nrsc0>, x<nrsc0>, x<a0>
    add x<nrsc1>, x<nrsc1>, x<a1>
    add x<nrsc2>, x<nrsc2>, x<a2>
    add x<nrsc3>, x<nrsc3>, x<a3>
    str q<nre1a0>, [sp, #208] // @slothy:writes=[apair2]
    ldp x<a4>, x<a6>, [sp, #208] // @slothy:reads=[apair2]
    str q<nro1a0>, [sp, #224] // @slothy:writes=[apair3]
    ldp x<a5>, x<a7>, [sp, #224] // @slothy:reads=[apair3]
    str q<atop>, [sp, #240] // @slothy:writes=[apair4]
    ldp x<a8>, x<a9>, [sp, #240] // @slothy:reads=[apair4]
    lsl x<ashift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<ashift>
    extr x<ashift>, x<nrsc3>, x<nrsc1>, #32
    adcs x<nrword1>, x<nrsc2>, x<ashift>
    extr x<ashift>, x<a5>, x<nrsc3>, #32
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
    movi v<napprox0>.16b, #0
    udot v<napprox0>.4s, v<nset0>.16b, v<natop>.4b[0]
    movi v<napprox1>.16b, #0
    udot v<napprox1>.4s, v<nset0>.16b, v<natop>.4b[1]
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<nset0>.16b, v<natop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<nset1>.16b, {v<nbtop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<nset1>.16b, v<natop>.4b[0]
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
    // X=high64(A0*B0)+a2*b0+a0*b2 < 3W for 64-bit A0,B0.
    // Keep both carry bits. Column 3 absorbs floor(X/S).
    ldr x<nleft>, [x2, #0] // @slothy:reads=[forms]
    ldr x<nright>, [x2, #48] // @slothy:reads=[formd]
    mul x<nproduct0>, x<nleft>, x<nright>
    umulh x<nupper>, x<nleft>, x<nright>
    ldp w<nsa0>, w<nsa1>, [x2, #0] // @slothy:reads=[forms]
    ldp w<nsa2>, w<nsa3>, [x2, #8] // @slothy:reads=[forms]
    ldp w<nsb0>, w<nsb1>, [x2, #48] // @slothy:reads=[formd]
    ldp w<nsb2>, w<nsb3>, [x2, #56] // @slothy:reads=[formd]
    umull x<nterm>, w<nsa2>, w<nsb0>
    adds x<nupper>, x<nupper>, x<nterm>
    cset x<nwide>, cs
    umull x<nterm>, w<nsa0>, w<nsb2>
    adds x<nupper>, x<nupper>, x<nterm>
    adc x<nwide>, x<nwide>, xzr
    extr x<nwide>, x<nwide>, x<nupper>, #32
    umull x<nraw3>, w<nsa3>, w<nsb0>
    umaddl x<nraw3>, w<nsa2>, w<nsb1>, x<nraw3>
    umaddl x<nraw3>, w<nsa1>, w<nsb2>, x<nraw3>
    umaddl x<nraw3>, w<nsa0>, w<nsb3>, x<nraw3>
    add x<nproduct1>, x<nupper>, x<nraw3>, lsl #32
    ushr v<nh0>.4s, v<napprox0>.4s, #15
    umov w<nadjust>, v<nh0>.s[3]
    add x<nc3>, x<nraw3>, x<nwide>
    add x<nc3>, x<nc3>, x<nadjust>, lsl #63
    stp x<nproduct0>, x<nproduct1>, [sp, #128] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[lowpair0]
    // Project columns 4..7 as even and odd pairs.
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<nprev1>.16b, v<nh0>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<nprev1>.2d, #31
    uzp1 v<npar0g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide0g0>.16b, v<nzero>.16b, v<npar0g0>.16b, #4
    umull2 v<nmac4b0>.2d, v<nslide0g0>.4s, v<nb1>.s[2]
    uzp2 v<npar1g0>.4s, v<na0>.4s, v<na1>.4s
    ext v<nslide1g0>.16b, v<nzero>.16b, v<npar1g0>.16b, #4
    umlal2 v<nmac4b0>.2d, v<nslide1g0>.4s, v<nb1>.s[1]
    umlal v<nmac4b0>.2d, v<npar0g0>.2s, v<nb1>.s[0]
    add v<neven1>.2d, v<neven1>.2d, v<nmac4b0>.2d
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umull2 v<nmac5b0>.2d, v<nslide0g0>.4s, v<nb1>.s[3]
    umlal2 v<nmac5b0>.2d, v<nslide1g0>.4s, v<nb1>.s[2]
    umlal v<nmac5b0>.2d, v<npar0g0>.2s, v<nb1>.s[1]
    umlal v<nmac5b0>.2d, v<npar1g0>.2s, v<nb1>.s[0]
    add v<nodd1>.2d, v<nodd1>.2d, v<nmac5b0>.2d
    stp q<neven1>, q<nodd1>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #304] // @slothy:reads=[neonpair1]
    ldp w<nsa4>, w<nsa5>, [x2, #16] // @slothy:reads=[forms]
    umaddl x<nc4>, w<nsa4>, w<nsb0>, x<nc4>
    umaddl x<nc4>, w<nsa3>, w<nsb1>, x<nc4>
    umaddl x<nc4>, w<nsa2>, w<nsb2>, x<nc4>
    umaddl x<nc4>, w<nsa1>, w<nsb3>, x<nc4>
    umaddl x<nc5>, w<nsa5>, w<nsb0>, x<nc5>
    umaddl x<nc5>, w<nsa4>, w<nsb1>, x<nc5>
    umaddl x<nc5>, w<nsa3>, w<nsb2>, x<nc5>
    umaddl x<nc5>, w<nsa2>, w<nsb3>, x<nc5>
    extr x<nshift>, x<nc5>, x<nc3>, #32
    adds x<nproduct2>, x<nc4>, x<nshift>
    ldp w<nsa6>, w<nsa7>, [x2, #24] // @slothy:reads=[forms]
    umaddl x<nc6>, w<nsa6>, w<nsb0>, x<nc6>
    umaddl x<nc6>, w<nsa5>, w<nsb1>, x<nc6>
    umaddl x<nc6>, w<nsa4>, w<nsb2>, x<nc6>
    umaddl x<nc6>, w<nsa3>, w<nsb3>, x<nc6>
    umaddl x<nc7>, w<nsa7>, w<nsb0>, x<nc7>
    umaddl x<nc7>, w<nsa6>, w<nsb1>, x<nc7>
    umaddl x<nc7>, w<nsa5>, w<nsb2>, x<nc7>
    umaddl x<nc7>, w<nsa4>, w<nsb3>, x<nc7>
    extr x<nshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<nshift>
    stp x<nproduct2>, x<nproduct3>, [sp, #144] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[lowpair1]
    // Project columns 8..11 as even and odd pairs.
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<nprev2>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<nprev2>.2d, #31
    umull2 v<nmac8b0>.2d, v<nslide0g0>.4s, v<nb2>.s[2]
    umlal2 v<nmac8b0>.2d, v<nslide1g0>.4s, v<nb2>.s[1]
    umlal v<nmac8b0>.2d, v<npar0g0>.2s, v<nb2>.s[0]
    umlal v<nmac8b0>.2d, v<npar1g0>.2s, v<nb1>.s[3]
    uzp1 v<npar0g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide0g1>.16b, v<npar0g0>.16b, v<npar0g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide0g1>.2s, v<nb1>.s[2]
    uzp2 v<npar1g1>.4s, v<na2>.4s, v<nzero>.4s
    ext v<nslide1g1>.16b, v<npar1g0>.16b, v<npar1g1>.16b, #4
    umlal v<nmac8b0>.2d, v<nslide1g1>.2s, v<nb1>.s[1]
    umlal2 v<nmac8b0>.2d, v<npar0g0>.4s, v<nb1>.s[0]
    add v<neven2>.2d, v<neven2>.2d, v<nmac8b0>.2d
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umull2 v<nmac9b0>.2d, v<nslide0g0>.4s, v<nb2>.s[3]
    umlal2 v<nmac9b0>.2d, v<nslide1g0>.4s, v<nb2>.s[2]
    umlal v<nmac9b0>.2d, v<npar0g0>.2s, v<nb2>.s[1]
    umlal v<nmac9b0>.2d, v<npar1g0>.2s, v<nb2>.s[0]
    umlal v<nmac9b0>.2d, v<nslide0g1>.2s, v<nb1>.s[3]
    umlal v<nmac9b0>.2d, v<nslide1g1>.2s, v<nb1>.s[2]
    umlal2 v<nmac9b0>.2d, v<npar0g0>.4s, v<nb1>.s[1]
    umlal2 v<nmac9b0>.2d, v<npar1g0>.4s, v<nb1>.s[0]
    add v<nodd2>.2d, v<nodd2>.2d, v<nmac9b0>.2d
    stp q<neven2>, q<nodd2>, [sp, #256] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #256] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #272] // @slothy:reads=[neonpair0]
    ldp w<nsa8>, w<nsa9>, [x2, #32] // @slothy:reads=[forms]
    umaddl x<nc8>, w<nsa8>, w<nsb0>, x<nc8>
    umaddl x<nc8>, w<nsa7>, w<nsb1>, x<nc8>
    umaddl x<nc8>, w<nsa6>, w<nsb2>, x<nc8>
    umaddl x<nc8>, w<nsa5>, w<nsb3>, x<nc8>
    umaddl x<nc9>, w<nsa9>, w<nsb0>, x<nc9>
    umaddl x<nc9>, w<nsa8>, w<nsb1>, x<nc9>
    umaddl x<nc9>, w<nsa7>, w<nsb2>, x<nc9>
    umaddl x<nc9>, w<nsa6>, w<nsb3>, x<nc9>
    extr x<nshift>, x<nc9>, x<nc7>, #32
    adcs x<nproduct4>, x<nc8>, x<nshift>
    ldp w<nsa10>, w<nsa11>, [x2, #40] // @slothy:reads=[forms]
    umaddl x<nc10>, w<nsa10>, w<nsb0>, x<nc10>
    umaddl x<nc10>, w<nsa9>, w<nsb1>, x<nc10>
    umaddl x<nc10>, w<nsa8>, w<nsb2>, x<nc10>
    umaddl x<nc10>, w<nsa7>, w<nsb3>, x<nc10>
    umaddl x<nc11>, w<nsa11>, w<nsb0>, x<nc11>
    umaddl x<nc11>, w<nsa10>, w<nsb1>, x<nc11>
    umaddl x<nc11>, w<nsa9>, w<nsb2>, x<nc11>
    umaddl x<nc11>, w<nsa8>, w<nsb3>, x<nc11>
    extr x<nshift>, x<nc11>, x<nc9>, #32
    adcs x<nproduct5>, x<nc10>, x<nshift>
    stp x<nproduct4>, x<nproduct5>, [sp, #160] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[lowpair2]
    // Accumulate raw high columns 12..15 modulo W.
    umull v<neven3>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umlal v<neven3>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<neven3>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal2 v<neven3>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal2 v<neven3>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<neven3>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<neven3>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal v<neven3>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    umull v<nodd3>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
    umlal v<nodd3>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal2 v<nodd3>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal2 v<nodd3>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<nodd3>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<nodd3>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal v<nodd3>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal v<nodd3>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    stp q<neven3>, q<nodd3>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nrsc0>, x<nrsc2>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nrsc1>, x<nrsc3>, [sp, #304] // @slothy:reads=[neonpair1]
    umaddl x<nrsc0>, w<nsa11>, w<nsb1>, x<nrsc0>
    umaddl x<nrsc0>, w<nsa10>, w<nsb2>, x<nrsc0>
    umaddl x<nrsc0>, w<nsa9>, w<nsb3>, x<nrsc0>
    umaddl x<nrsc1>, w<nsa11>, w<nsb2>, x<nrsc1>
    umaddl x<nrsc1>, w<nsa10>, w<nsb3>, x<nrsc1>
    umaddl x<nrsc2>, w<nsa11>, w<nsb3>, x<nrsc2>
    // P11>>32 crosses R. Include the low addition carry exactly once.
    lsr x<nspill>, x<nc11>, #32
    adc x<nrsc0>, x<nrsc0>, x<nspill>
    // Accumulate raw high columns 16..19 modulo W.
    umull2 v<nre1a0>.2d, v<npar1g0>.4s, v<nb2>.s[3]
    umlal2 v<nre1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[2]
    umlal2 v<nre1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[1]
    umlal v<nre1a0>.2d, v<npar0g1>.2s, v<nb2>.s[0]
    umlal v<nre1a0>.2d, v<npar1g1>.2s, v<nb1>.s[3]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[2]
    ext v<nslide1g2>.16b, v<npar1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[1]
    umull2 v<nro1a0>.2d, v<nslide0g1>.4s, v<nb2>.s[3]
    umlal2 v<nro1a0>.2d, v<nslide1g1>.4s, v<nb2>.s[2]
    umlal v<nro1a0>.2d, v<npar0g1>.2s, v<nb2>.s[1]
    umlal v<nro1a0>.2d, v<npar1g1>.2s, v<nb2>.s[0]
    umlal v<nro1a0>.2d, v<nslide0g2>.2s, v<nb1>.s[3]
    umlal v<nro1a0>.2d, v<nslide1g2>.2s, v<nb1>.s[2]
    // Accumulate raw high columns 20..23 modulo W.
    umull v<nre2a0>.2d, v<npar1g1>.2s, v<nb2>.s[3]
    umlal v<nre2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[2]
    umlal v<nre2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[1]
    umull v<nro2a0>.2d, v<nslide0g2>.2s, v<nb2>.s[3]
    umlal v<nro2a0>.2d, v<nslide1g2>.2s, v<nb2>.s[2]
    // The last two projection lanes now track the low discarded pair.
    zip1 v<atop>.2d, v<nre2a0>.2d, v<nro2a0>.2d
    umov x<atopword>, v<nre2a0>.d[1]
    zip1 v<napprox5>.2d, v<napprox5>.2d, v<nzero>.2d
    umov w<aprev>, v<nh2>.s[3]
    add x<nrsc0>, x<nrsc0>, x<aprev>, lsl #31
    ldr x<ainverse>, [x26, #80] // @slothy:reads=[neonconstants]
    ldp w<al0>, w<al1>, [sp, #168] // @slothy:reads=[lowpair2]
    // Treat each pair of matrix columns as a vector. All products here are modulo W.
    ldp w<ax0>, w<ax1>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp w<ac0>, w<ac1>, [x26, #0] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #8] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    ldp w<ax0>, w<ax1>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp w<ac0>, w<ac1>, [x26, #16] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #24] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    ldp w<ax0>, w<ax1>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp w<ac0>, w<ac1>, [x26, #32] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #40] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    ldr q<pricecoef>, [x26, #64] // @slothy:reads=[neonconstants]
    umull v<price0>.2d, v<pricecoef>.2s, v<nrl2>.s[0]
    umlal2 v<price0>.2d, v<pricecoef>.4s, v<nrl2>.s[1]
    ldr q<pricecoef>, [x26, #48] // @slothy:reads=[neonconstants]
    umlal v<price0>.2d, v<pricecoef>.2s, v<nrl1>.s[2]
    umlal2 v<price0>.2d, v<pricecoef>.4s, v<nrl1>.s[3]
    umov x<more>, v<price0>.d[0]
    add x<al0>, x<al0>, x<more>
    umov x<more>, v<price0>.d[1]
    add x<al1>, x<al1>, x<more>
    // One 64-bit Montgomery cancellation instead of a large quotient.
    add x<alow>, x<al0>, x<al1>, lsl #32
    mul x<az>, x<alow>, x<ainverse>
    dup v<azv>.2d, x<az>
    lsr x<azh>, x<az>, #32
    ldp q<nrk6>, q<nrk7>, [x26, #96] // @slothy:reads=[neonconstants]
    umull v<ae0>.2d, v<nrk6>.2s, v<nrl0>.s[0]
    umull2 v<ao0>.2d, v<nrk6>.4s, v<nrl0>.s[0]
    ldr q<nrk30>, [x26, #480] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk30>.2s, v<nrl0>.s[0]
    umlal v<nre1a0>.2d, v<nrk7>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk7>.4s, v<nrl0>.s[0]
    ldp q<nrk8>, q<nrk9>, [x26, #128] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk8>.2s, v<nrl0>.s[1]
    umlal2 v<ao0>.2d, v<nrk8>.4s, v<nrl0>.s[1]
    umlal2 v<atop>.2d, v<nrk30>.4s, v<nrl0>.s[1]
    umlal v<nre1a0>.2d, v<nrk9>.2s, v<nrl0>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk9>.4s, v<nrl0>.s[1]
    ldp q<nrk10>, q<nrk11>, [x26, #160] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk10>.2s, v<nrl0>.s[2]
    umlal2 v<ao0>.2d, v<nrk10>.4s, v<nrl0>.s[2]
    ldr q<nrk31>, [x26, #496] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk31>.2s, v<nrl0>.s[2]
    umlal v<nre1a0>.2d, v<nrk11>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk11>.4s, v<nrl0>.s[2]
    ldp q<nrk12>, q<nrk13>, [x26, #192] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk12>.2s, v<nrl0>.s[3]
    umlal2 v<ao0>.2d, v<nrk12>.4s, v<nrl0>.s[3]
    umlal2 v<atop>.2d, v<nrk31>.4s, v<nrl0>.s[3]
    umlal v<nre1a0>.2d, v<nrk13>.2s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk13>.4s, v<nrl0>.s[3]
    ldp q<nrk14>, q<nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk14>.2s, v<nrl1>.s[0]
    umlal2 v<ao0>.2d, v<nrk14>.4s, v<nrl1>.s[0]
    ldr q<nrk32>, [x26, #512] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk32>.2s, v<nrl1>.s[0]
    umlal v<nre1a0>.2d, v<nrk15>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk15>.4s, v<nrl1>.s[0]
    ldp q<nrk16>, q<nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk16>.2s, v<nrl1>.s[1]
    umlal2 v<ao0>.2d, v<nrk16>.4s, v<nrl1>.s[1]
    umlal2 v<atop>.2d, v<nrk32>.4s, v<nrl1>.s[1]
    umlal v<nre1a0>.2d, v<nrk17>.2s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk17>.4s, v<nrl1>.s[1]
    ldp q<nrk18>, q<nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk18>.2s, v<nrl1>.s[2]
    umlal2 v<ao0>.2d, v<nrk18>.4s, v<nrl1>.s[2]
    ldr q<nrk33>, [x26, #528] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk33>.2s, v<nrl1>.s[2]
    umlal v<nre1a0>.2d, v<nrk19>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk19>.4s, v<nrl1>.s[2]
    ldp q<nrk20>, q<nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk20>.2s, v<nrl1>.s[3]
    umlal2 v<ao0>.2d, v<nrk20>.4s, v<nrl1>.s[3]
    umlal2 v<atop>.2d, v<nrk33>.4s, v<nrl1>.s[3]
    umlal v<nre1a0>.2d, v<nrk21>.2s, v<nrl1>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk21>.4s, v<nrl1>.s[3]
    ldp q<nrk22>, q<nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk22>.2s, v<nrl2>.s[0]
    umlal2 v<ao0>.2d, v<nrk22>.4s, v<nrl2>.s[0]
    ldr q<nrk34>, [x26, #544] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk34>.2s, v<nrl2>.s[0]
    umlal v<nre1a0>.2d, v<nrk23>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk23>.4s, v<nrl2>.s[0]
    ldp q<nrk24>, q<nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk24>.2s, v<nrl2>.s[1]
    umlal2 v<ao0>.2d, v<nrk24>.4s, v<nrl2>.s[1]
    umlal2 v<atop>.2d, v<nrk34>.4s, v<nrl2>.s[1]
    umlal v<nre1a0>.2d, v<nrk25>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk25>.4s, v<nrl2>.s[1]
    ldp q<nrk26>, q<nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk26>.2s, v<azv>.s[0]
    umlal2 v<ao0>.2d, v<nrk26>.4s, v<azv>.s[0]
    ldr q<nrk35>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<atop>.2d, v<nrk35>.2s, v<azv>.s[0]
    umlal v<nre1a0>.2d, v<nrk27>.2s, v<azv>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk27>.4s, v<azv>.s[0]
    ldp q<nrk28>, q<nrk29>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk28>.2s, v<azv>.s[1]
    umlal2 v<ao0>.2d, v<nrk28>.4s, v<azv>.s[1]
    umlal2 v<atop>.2d, v<nrk35>.4s, v<azv>.s[1]
    umlal v<nre1a0>.2d, v<nrk29>.2s, v<azv>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk29>.4s, v<azv>.s[1]
    lsr x<ap1>, x19, #32
    umaddl x<al0>, w<az>, w19, x<al0>
    umaddl x<al1>, w<az>, w<ap1>, x<al1>
    umaddl x<al1>, w<azh>, w19, x<al1>
    lsr x<ap11>, x24, #32
    umaddl x<atopword>, w<azh>, w<ap11>, x<atopword>
    // Dot the top bytes of x0..x9 and the two digits of z.
    uzp2 v<ah0>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<abytes>.16b, v<ah0>.16b, v<ah0>.16b
    ldp q<nrk36>, q<nrk37>, [x26, #576] // @slothy:reads=[neonconstants]
    ldr q<nrk38>, [x26, #608] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk36>.16b, v<abytes>.4b[0]
    udot v<napprox4>.4s, v<nrk37>.16b, v<abytes>.4b[0]
    udot v<napprox5>.4s, v<nrk38>.16b, v<abytes>.4b[0]
    ldp q<nrk39>, q<nrk40>, [x26, #624] // @slothy:reads=[neonconstants]
    ldr q<nrk41>, [x26, #656] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk39>.16b, v<abytes>.4b[1]
    udot v<napprox4>.4s, v<nrk40>.16b, v<abytes>.4b[1]
    udot v<napprox5>.4s, v<nrk41>.16b, v<abytes>.4b[1]
    zip1 v<alast>.2d, v<nrl2>.2d, v<azv>.2d
    uzp2 v<ah1>.8h, v<alast>.8h, v<alast>.8h
    uzp2 v<abytes>.16b, v<ah1>.16b, v<ah1>.16b
    ldp q<nrk42>, q<nrk43>, [x26, #672] // @slothy:reads=[neonconstants]
    ldr q<nrk44>, [x26, #704] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk42>.16b, v<abytes>.4b[0]
    udot v<napprox4>.4s, v<nrk43>.16b, v<abytes>.4b[0]
    udot v<napprox5>.4s, v<nrk44>.16b, v<abytes>.4b[0]
    ushr v<ah0>.4s, v<napprox3>.4s, #15
    ushr v<ah1>.4s, v<napprox4>.4s, #15
    ushr v<ah2>.4s, v<napprox5>.4s, #15
    // H0+S*H1 is divisible by W. Carry its full floor into H2.
    umov x<ahlo>, v<ah2>.d[1]
    add x<al0>, x<al0>, x<ahlo>, lsl #63
    add x<al1>, x<al1>, x<ahlo>, lsl #31
    cmp x<al0>, #1
    lsr x<across>, x<al1>, #32
    adc x<nrsc0>, x<nrsc0>, x<across>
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
    str q<ae0>, [sp, #176] // @slothy:writes=[apair0]
    ldp x<a0>, x<a2>, [sp, #176] // @slothy:reads=[apair0]
    str q<ao0>, [sp, #192] // @slothy:writes=[apair1]
    ldp x<a1>, x<a3>, [sp, #192] // @slothy:reads=[apair1]
    add x<nrsc0>, x<nrsc0>, x<a0>
    add x<nrsc1>, x<nrsc1>, x<a1>
    add x<nrsc2>, x<nrsc2>, x<a2>
    add x<nrsc3>, x<nrsc3>, x<a3>
    str q<nre1a0>, [sp, #208] // @slothy:writes=[apair2]
    ldp x<a4>, x<a6>, [sp, #208] // @slothy:reads=[apair2]
    str q<nro1a0>, [sp, #224] // @slothy:writes=[apair3]
    ldp x<a5>, x<a7>, [sp, #224] // @slothy:reads=[apair3]
    str q<atop>, [sp, #240] // @slothy:writes=[apair4]
    ldp x<a8>, x<a9>, [sp, #240] // @slothy:reads=[apair4]
    lsl x<ashift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<ashift>
    extr x<ashift>, x<nrsc3>, x<nrsc1>, #32
    adcs x<nrword1>, x<nrsc2>, x<ashift>
    extr x<ashift>, x<a5>, x<nrsc3>, #32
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
