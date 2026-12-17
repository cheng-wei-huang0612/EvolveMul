// @id: gf_bls12_m0xd201000000010000_fp2_montmul__3
// @tags: bls12-381, fp2, montmul, ucano-ucano
// @parent: __0
// @note: Fused product with a shared upper-column projection.
// @frame-bytes: 672

// x0 = out, x1 = a, x2 = b. R = 2^384. Canonical Montgomery coefficients.
// Constants x19-x24 hold little-endian p.
// Each raw product fits 12 words. Wide sums and differences wrap modulo 2^768.
// wbiasK adds K*p^2 before REDC. A single correction accepts up to 9p^2, two up to 27p^2.
// Slot lifetime ends at the last read. Output stores follow all caller operand reads.
// u^2=-1, v^3=1+u, w^2=v. Ascending u, then v, then w exponents.
// C=(a+b)c, then reduce C+(p-b)(c+d) and C+a(p-c+d). Both lifts are below 3p^2.

.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montmul
.type febls12_m0xd201000000010000_fp2_montmul, %function
febls12_m0xd201000000010000_fp2_montmul:
    sub sp, sp, #672
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #320]
    stp d10, d11, [sp, #336]
    stp d12, d13, [sp, #352]
    stp d14, d15, [sp, #368]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    mov x29, x0
    mov x27, x1
    mov x28, x2
    adrp x26, .Lbls_neonred
    add x26, x26, :lo12:.Lbls_neonred

    // n0 = plus(a0, a1)
    add x0, sp, #384
    add x1, x27, #0
    add x2, x27, #48
    bl .Lleaf_plus

    // n1 = rawmul(n0, b0)
    add x0, sp, #432
    add x1, sp, #384
    add x2, x28, #0
slothy_zone0_begin:
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<nzero>.16b, #0
    ldp q<na0>, q<na1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<na2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<nahi0>.8h, v<na0>.8h, v<na1>.8h
    uzp2 v<nahi1>.8h, v<na2>.8h, v<nzero>.8h
    uzp2 v<natop>.16b, v<nahi0>.16b, v<nahi1>.16b
    ldp q<nb0>, q<nb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<nb2>, [x2, #32] // @slothy:reads=[field_buffers]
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
    ldr x<nleft>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<nright>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<nproduct0>, x<nleft>, x<nright>
    umulh x<nupper>, x<nleft>, x<nright>
    ldp w<nsa0>, w<nsa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<nsa2>, w<nsa3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<nsb0>, w<nsb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<nsb2>, w<nsb3>, [x2, #8] // @slothy:reads=[field_buffers]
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
    stp x<nproduct0>, x<nproduct1>, [x0, #0] // @slothy:writes=[field_buffers]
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
    stp q<neven1>, q<nodd1>, [sp, #160] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #160] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #176] // @slothy:reads=[neonpair1]
    ldp w<nsa4>, w<nsa5>, [x1, #16] // @slothy:reads=[field_buffers]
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
    ldp w<nsa6>, w<nsa7>, [x1, #24] // @slothy:reads=[field_buffers]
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
    stp x<nproduct2>, x<nproduct3>, [x0, #16] // @slothy:writes=[field_buffers]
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
    stp q<neven2>, q<nodd2>, [sp, #192] // @slothy:writes=[neonpair2]
    ldp x<nc8>, x<nc10>, [sp, #192] // @slothy:reads=[neonpair2]
    ldp x<nc9>, x<nc11>, [sp, #208] // @slothy:reads=[neonpair2]
    ldp w<nsa8>, w<nsa9>, [x1, #32] // @slothy:reads=[field_buffers]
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
    ldp w<nsa10>, w<nsa11>, [x1, #40] // @slothy:reads=[field_buffers]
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
    stp x<nproduct4>, x<nproduct5>, [x0, #32] // @slothy:writes=[field_buffers]
    // Project columns 12..15 as even and odd pairs.
    ushr v<nh3>.4s, v<napprox3>.4s, #15
    ext v<nprev3>.16b, v<nh2>.16b, v<nh3>.16b, #12
    shl v<neven3>.2d, v<nprev3>.2d, #31
    umull v<nmac12b0>.2d, v<npar1g0>.2s, v<nb2>.s[3]
    umlal v<nmac12b0>.2d, v<nslide0g1>.2s, v<nb2>.s[2]
    umlal v<nmac12b0>.2d, v<nslide1g1>.2s, v<nb2>.s[1]
    umlal2 v<nmac12b0>.2d, v<npar0g0>.4s, v<nb2>.s[0]
    umlal2 v<nmac12b0>.2d, v<npar1g0>.4s, v<nb1>.s[3]
    umlal2 v<nmac12b0>.2d, v<nslide0g1>.4s, v<nb1>.s[2]
    umlal2 v<nmac12b0>.2d, v<nslide1g1>.4s, v<nb1>.s[1]
    umlal v<nmac12b0>.2d, v<npar0g1>.2s, v<nb1>.s[0]
    add v<neven3>.2d, v<neven3>.2d, v<nmac12b0>.2d
    shl v<nodd3>.2d, v<nh3>.2d, #31
    umull v<nmac13b0>.2d, v<nslide0g1>.2s, v<nb2>.s[3]
    umlal v<nmac13b0>.2d, v<nslide1g1>.2s, v<nb2>.s[2]
    umlal2 v<nmac13b0>.2d, v<npar0g0>.4s, v<nb2>.s[1]
    umlal2 v<nmac13b0>.2d, v<npar1g0>.4s, v<nb2>.s[0]
    umlal2 v<nmac13b0>.2d, v<nslide0g1>.4s, v<nb1>.s[3]
    umlal2 v<nmac13b0>.2d, v<nslide1g1>.4s, v<nb1>.s[2]
    umlal v<nmac13b0>.2d, v<npar0g1>.2s, v<nb1>.s[1]
    umlal v<nmac13b0>.2d, v<npar1g1>.2s, v<nb1>.s[0]
    add v<nodd3>.2d, v<nodd3>.2d, v<nmac13b0>.2d
    stp q<neven3>, q<nodd3>, [sp, #224] // @slothy:writes=[neonpair3]
    ldp x<nc12>, x<nc14>, [sp, #224] // @slothy:reads=[neonpair3]
    ldp x<nc13>, x<nc15>, [sp, #240] // @slothy:reads=[neonpair3]
    umaddl x<nc12>, w<nsa11>, w<nsb1>, x<nc12>
    umaddl x<nc12>, w<nsa10>, w<nsb2>, x<nc12>
    umaddl x<nc12>, w<nsa9>, w<nsb3>, x<nc12>
    umaddl x<nc13>, w<nsa11>, w<nsb2>, x<nc13>
    umaddl x<nc13>, w<nsa10>, w<nsb3>, x<nc13>
    extr x<nshift>, x<nc13>, x<nc11>, #32
    adcs x<nproduct6>, x<nc12>, x<nshift>
    umaddl x<nc14>, w<nsa11>, w<nsb3>, x<nc14>
    extr x<nshift>, x<nc15>, x<nc13>, #32
    adcs x<nproduct7>, x<nc14>, x<nshift>
    stp x<nproduct6>, x<nproduct7>, [x0, #48] // @slothy:writes=[field_buffers]
    // Project columns 16..19 as even and odd pairs.
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<nprev4>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<neven4>.2d, v<nprev4>.2d, #31
    umull2 v<nmac16b0>.2d, v<npar1g0>.4s, v<nb2>.s[3]
    umlal2 v<nmac16b0>.2d, v<nslide0g1>.4s, v<nb2>.s[2]
    umlal2 v<nmac16b0>.2d, v<nslide1g1>.4s, v<nb2>.s[1]
    umlal v<nmac16b0>.2d, v<npar0g1>.2s, v<nb2>.s[0]
    umlal v<nmac16b0>.2d, v<npar1g1>.2s, v<nb1>.s[3]
    ext v<nslide0g2>.16b, v<npar0g1>.16b, v<nzero>.16b, #4
    umlal v<nmac16b0>.2d, v<nslide0g2>.2s, v<nb1>.s[2]
    ext v<nslide1g2>.16b, v<npar1g1>.16b, v<nzero>.16b, #4
    umlal v<nmac16b0>.2d, v<nslide1g2>.2s, v<nb1>.s[1]
    add v<neven4>.2d, v<neven4>.2d, v<nmac16b0>.2d
    shl v<nodd4>.2d, v<nh4>.2d, #31
    umull2 v<nmac17b0>.2d, v<nslide0g1>.4s, v<nb2>.s[3]
    umlal2 v<nmac17b0>.2d, v<nslide1g1>.4s, v<nb2>.s[2]
    umlal v<nmac17b0>.2d, v<npar0g1>.2s, v<nb2>.s[1]
    umlal v<nmac17b0>.2d, v<npar1g1>.2s, v<nb2>.s[0]
    umlal v<nmac17b0>.2d, v<nslide0g2>.2s, v<nb1>.s[3]
    umlal v<nmac17b0>.2d, v<nslide1g2>.2s, v<nb1>.s[2]
    add v<nodd4>.2d, v<nodd4>.2d, v<nmac17b0>.2d
    stp q<neven4>, q<nodd4>, [sp, #256] // @slothy:writes=[neonpair4]
    ldp x<nc16>, x<nc18>, [sp, #256] // @slothy:reads=[neonpair4]
    ldp x<nc17>, x<nc19>, [sp, #272] // @slothy:reads=[neonpair4]
    extr x<nshift>, x<nc17>, x<nc15>, #32
    adcs x<nproduct8>, x<nc16>, x<nshift>
    extr x<nshift>, x<nc19>, x<nc17>, #32
    adcs x<nproduct9>, x<nc18>, x<nshift>
    stp x<nproduct8>, x<nproduct9>, [x0, #64] // @slothy:writes=[field_buffers]
    // Project columns 20..23 as even and odd pairs.
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<nprev5>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<neven5>.2d, v<nprev5>.2d, #31
    umull v<nmac20b0>.2d, v<npar1g1>.2s, v<nb2>.s[3]
    umlal v<nmac20b0>.2d, v<nslide0g2>.2s, v<nb2>.s[2]
    umlal v<nmac20b0>.2d, v<nslide1g2>.2s, v<nb2>.s[1]
    add v<neven5>.2d, v<neven5>.2d, v<nmac20b0>.2d
    shl v<nodd5>.2d, v<nh5>.2d, #31
    umull v<nmac21b0>.2d, v<nslide0g2>.2s, v<nb2>.s[3]
    umlal v<nmac21b0>.2d, v<nslide1g2>.2s, v<nb2>.s[2]
    add v<nodd5>.2d, v<nodd5>.2d, v<nmac21b0>.2d
    stp q<neven5>, q<nodd5>, [sp, #288] // @slothy:writes=[neonpair5]
    ldp x<nc20>, x<nc22>, [sp, #288] // @slothy:reads=[neonpair5]
    ldp x<nc21>, x<nc23>, [sp, #304] // @slothy:reads=[neonpair5]
    extr x<nshift>, x<nc21>, x<nc19>, #32
    adcs x<nproduct10>, x<nc20>, x<nshift>
    extr x<nshift>, x<nc23>, x<nc21>, #32
    adc x<nproduct11>, x<nc22>, x<nshift>
    stp x<nproduct10>, x<nproduct11>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    // n2 = neg(a1)
    add x0, sp, #384
    add x1, x27, #48
slothy_zone1_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x19, x<lin_a_0>
    sbcs x<lin_c_1>, x20, x<lin_a_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x21, x<lin_a_2>
    sbcs x<lin_c_3>, x22, x<lin_a_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x23, x<lin_a_4>
    sbc x<lin_c_5>, x24, x<lin_a_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:

    // n3 = plus(b0, b1)
    add x0, sp, #528
    add x1, x28, #0
    add x2, x28, #48
    bl .Lleaf_plus

    // n6 = diff(b1, b0)
    add x0, sp, #576
    add x1, x28, #48
    add x2, x28, #0
slothy_zone2_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    subs x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    sbcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    sbcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    sbcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    sbc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    adds x<lin_c_0>, x<lin_c_0>, x19
    adcs x<lin_c_1>, x<lin_c_1>, x20
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    adcs x<lin_c_2>, x<lin_c_2>, x21
    adcs x<lin_c_3>, x<lin_c_3>, x22
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    adcs x<lin_c_4>, x<lin_c_4>, x23
    adc x<lin_c_5>, x<lin_c_5>, x24
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone2_end:

    // n9 = fusedmul1(n2, n3, n1)
    add x0, sp, #624
    add x1, sp, #384
    add x2, sp, #528
    add x25, sp, #432
    bl .Lleaf_fusedmul1

    // n10 = fusedmul1(n6, a0, n1)
    add x0, sp, #384
    add x1, sp, #576
    add x2, x27, #0
    add x25, sp, #432
    bl .Lleaf_fusedmul1
    // Commit n9 to coefficient 0 after the last input read.
    ldr q0, [sp, #624]
    str q0, [x29, #0]
    ldr q0, [sp, #640]
    str q0, [x29, #16]
    ldr q0, [sp, #656]
    str q0, [x29, #32]
    // Commit n10 to coefficient 1 after the last input read.
    ldr q0, [sp, #384]
    str q0, [x29, #48]
    ldr q0, [sp, #400]
    str q0, [x29, #64]
    ldr q0, [sp, #416]
    str q0, [x29, #80]

    ldp d14, d15, [sp, #368]
    ldp d12, d13, [sp, #352]
    ldp d10, d11, [sp, #336]
    ldp d8, d9, [sp, #320]
    ldp x29, x30, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #672
    ret

.p2align 4
.Lleaf_plus:
slothy_zone3_begin:
    ldp x<lin_a_0>, x<lin_a_1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<lin_b_0>, x<lin_b_1>, [x2, #0] // @slothy:reads=[field_buffers]
    adds x<lin_c_0>, x<lin_a_0>, x<lin_b_0>
    adcs x<lin_c_1>, x<lin_a_1>, x<lin_b_1>
    stp x<lin_c_0>, x<lin_c_1>, [x0, #0] // @slothy:writes=[field_buffers]
    ldp x<lin_a_2>, x<lin_a_3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<lin_b_2>, x<lin_b_3>, [x2, #16] // @slothy:reads=[field_buffers]
    adcs x<lin_c_2>, x<lin_a_2>, x<lin_b_2>
    adcs x<lin_c_3>, x<lin_a_3>, x<lin_b_3>
    stp x<lin_c_2>, x<lin_c_3>, [x0, #16] // @slothy:writes=[field_buffers]
    ldp x<lin_a_4>, x<lin_a_5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<lin_b_4>, x<lin_b_5>, [x2, #32] // @slothy:reads=[field_buffers]
    adcs x<lin_c_4>, x<lin_a_4>, x<lin_b_4>
    adc x<lin_c_5>, x<lin_a_5>, x<lin_b_5>
    stp x<lin_c_4>, x<lin_c_5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone3_end:
    ret

.p2align 4
.Lleaf_fusedmul1:
slothy_zone4_begin:
    // C at x25 is the exact 12-limb shared product, disjoint from output.
    // Add the first 384 bits during carry propagation and the rest as radix-32 digits.
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<nzero>.16b, #0
    ldp q<na0>, q<na1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<na2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<nahi0>.8h, v<na0>.8h, v<na1>.8h
    uzp2 v<nahi1>.8h, v<na2>.8h, v<nzero>.8h
    uzp2 v<natop>.16b, v<nahi0>.16b, v<nahi1>.16b
    ldp q<nb0>, q<nb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<nb2>, [x2, #32] // @slothy:reads=[field_buffers]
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
    ldr x<nleft>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<nright>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<nproduct0>, x<nleft>, x<nright>
    umulh x<nupper>, x<nleft>, x<nright>
    ldp w<nsa0>, w<nsa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<nsa2>, w<nsa3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<nsb0>, w<nsb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<nsb2>, w<nsb3>, [x2, #8] // @slothy:reads=[field_buffers]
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
    ldp x<klo0>, x<klo1>, [x25, #0] // @slothy:reads=[common]
    adds x<nproduct0>, x<nproduct0>, x<klo0>
    adcs x<nproduct1>, x<nproduct1>, x<klo1>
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
    ldp w<nsa4>, w<nsa5>, [x1, #16] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<nsa4>, w<nsb0>, x<nc4>
    umaddl x<nc4>, w<nsa3>, w<nsb1>, x<nc4>
    umaddl x<nc4>, w<nsa2>, w<nsb2>, x<nc4>
    umaddl x<nc4>, w<nsa1>, w<nsb3>, x<nc4>
    umaddl x<nc5>, w<nsa5>, w<nsb0>, x<nc5>
    umaddl x<nc5>, w<nsa4>, w<nsb1>, x<nc5>
    umaddl x<nc5>, w<nsa3>, w<nsb2>, x<nc5>
    umaddl x<nc5>, w<nsa2>, w<nsb3>, x<nc5>
    ldp w<k4>, w<k5>, [x25, #16] // @slothy:reads=[common]
    add x<nc5>, x<nc5>, x<k5>
    extr x<nshift>, x<nc5>, x<nc3>, #32
    add x<nc4>, x<nc4>, x<k4>
    adcs x<nproduct2>, x<nc4>, x<nshift>
    ldp w<nsa6>, w<nsa7>, [x1, #24] // @slothy:reads=[field_buffers]
    umaddl x<nc6>, w<nsa6>, w<nsb0>, x<nc6>
    umaddl x<nc6>, w<nsa5>, w<nsb1>, x<nc6>
    umaddl x<nc6>, w<nsa4>, w<nsb2>, x<nc6>
    umaddl x<nc6>, w<nsa3>, w<nsb3>, x<nc6>
    umaddl x<nc7>, w<nsa7>, w<nsb0>, x<nc7>
    umaddl x<nc7>, w<nsa6>, w<nsb1>, x<nc7>
    umaddl x<nc7>, w<nsa5>, w<nsb2>, x<nc7>
    umaddl x<nc7>, w<nsa4>, w<nsb3>, x<nc7>
    ldp w<k6>, w<k7>, [x25, #24] // @slothy:reads=[common]
    add x<nc7>, x<nc7>, x<k7>
    extr x<nshift>, x<nc7>, x<nc5>, #32
    add x<nc6>, x<nc6>, x<k6>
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
    ldp w<nsa8>, w<nsa9>, [x1, #32] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<nsa8>, w<nsb0>, x<nc8>
    umaddl x<nc8>, w<nsa7>, w<nsb1>, x<nc8>
    umaddl x<nc8>, w<nsa6>, w<nsb2>, x<nc8>
    umaddl x<nc8>, w<nsa5>, w<nsb3>, x<nc8>
    umaddl x<nc9>, w<nsa9>, w<nsb0>, x<nc9>
    umaddl x<nc9>, w<nsa8>, w<nsb1>, x<nc9>
    umaddl x<nc9>, w<nsa7>, w<nsb2>, x<nc9>
    umaddl x<nc9>, w<nsa6>, w<nsb3>, x<nc9>
    ldp w<k8>, w<k9>, [x25, #32] // @slothy:reads=[common]
    add x<nc9>, x<nc9>, x<k9>
    extr x<nshift>, x<nc9>, x<nc7>, #32
    add x<nc8>, x<nc8>, x<k8>
    adcs x<nproduct4>, x<nc8>, x<nshift>
    ldp w<nsa10>, w<nsa11>, [x1, #40] // @slothy:reads=[field_buffers]
    umaddl x<nc10>, w<nsa10>, w<nsb0>, x<nc10>
    umaddl x<nc10>, w<nsa9>, w<nsb1>, x<nc10>
    umaddl x<nc10>, w<nsa8>, w<nsb2>, x<nc10>
    umaddl x<nc10>, w<nsa7>, w<nsb3>, x<nc10>
    umaddl x<nc11>, w<nsa11>, w<nsb0>, x<nc11>
    umaddl x<nc11>, w<nsa10>, w<nsb1>, x<nc11>
    umaddl x<nc11>, w<nsa9>, w<nsb2>, x<nc11>
    umaddl x<nc11>, w<nsa8>, w<nsb3>, x<nc11>
    ldp w<k10>, w<k11>, [x25, #40] // @slothy:reads=[common]
    add x<nc11>, x<nc11>, x<k11>
    extr x<nshift>, x<nc11>, x<nc9>, #32
    add x<nc10>, x<nc10>, x<k10>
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
    ldp w<ks0>, w<ks1>, [x25, #48] // @slothy:reads=[common]
    add x<nrsc0>, x<nrsc0>, x<ks0>
    add x<nrsc1>, x<nrsc1>, x<ks1>
    ldp w<ks2>, w<ks3>, [x25, #56] // @slothy:reads=[common]
    add x<nrsc2>, x<nrsc2>, x<ks2>
    add x<nrsc3>, x<nrsc3>, x<ks3>
    movi v<kmask>.2d, #0xffffffff
    ldr q<k1>, [x25, #64] // @slothy:reads=[common]
    and v<shift>.16b, v<k1>.16b, v<kmask>.16b
    add v<nre1a0>.2d, v<nre1a0>.2d, v<shift>.2d
    ushr v<shift>.2d, v<k1>.2d, #32
    add v<nro1a0>.2d, v<nro1a0>.2d, v<shift>.2d
    ldr q<k2>, [x25, #80] // @slothy:reads=[common]
    and v<shift>.16b, v<k2>.16b, v<kmask>.16b
    add v<nre2a0>.2d, v<nre2a0>.2d, v<shift>.2d
    ushr v<shift>.2d, v<k2>.2d, #32
    add v<nro2a0>.2d, v<nro2a0>.2d, v<shift>.2d
    // V=sum(x_i*d_i)+2^16*sum(top8(x_i)*e_i). Compute both byte dots.
    uzp2 v<rxh0>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<rxh1>.8h, v<nrl2>.8h, v<nzero>.8h
    uzp2 v<rxtop>.16b, v<rxh0>.16b, v<rxh1>.16b
    movi v<rqbytes>.16b, #0
    ldp q<nrk56>, q<nrk57>, [x26, #896] // @slothy:reads=[neonconstants]
    ldr q<nrk58>, [x26, #928] // @slothy:reads=[neonconstants]
    udot v<rqbytes>.4s, v<nrk56>.16b, v<rxtop>.4b[0]
    udot v<rqbytes>.4s, v<nrk57>.16b, v<rxtop>.4b[1]
    udot v<rqbytes>.4s, v<nrk58>.16b, v<rxtop>.4b[2]
    umov w<rdot>, v<rqbytes>.s[0]
    umov w<repsilon>, v<rqbytes>.s[1]
    ldp q<nrk12>, q<nrk13>, [x26, #192] // @slothy:reads=[neonconstants]
    ldr q<nrk14>, [x26, #224] // @slothy:reads=[neonconstants]
    umull v<rqeven>.2d, v<nrl0>.2s, v<nrk12>.2s
    umull2 v<rqodd>.2d, v<nrl0>.4s, v<nrk12>.4s
    umlal v<rqeven>.2d, v<nrl1>.2s, v<nrk13>.2s
    umlal2 v<rqodd>.2d, v<nrl1>.4s, v<nrk13>.4s
    umlal v<rqeven>.2d, v<nrl2>.2s, v<nrk14>.2s
    umlal2 v<rqodd>.2d, v<nrl2>.4s, v<nrk14>.4s
    addp v<rqsum>.2d, v<rqeven>.2d, v<rqodd>.2d
    addp v<rqall>.2d, v<rqsum>.2d, v<rqsum>.2d
    umov x<rraw>, v<rqall>.d[0]
    // Recover V - rdot*2^48 exactly in W before reattaching the high part.
    // q=floor(V/S), 0<=sum(x_i*C_i)-q*p<1.057552*p, q<12*S.
    sub x<rqtail>, x<rraw>, x<rdot>, lsl #48
    add x<rqtail>, x<rqtail>, x<repsilon>, lsl #16
    lsr x<rqword>, x<rqtail>, #32
    add x<rqword>, x<rqword>, x<rdot>, lsl #16
    lsr x<rqhigh>, x<rqword>, #32
    dup v<rqpair>.2d, x<rqword>
    // Add x_i*C_i to the raw upper product before projection.
    ldp w<nrxs10>, w<nrxs11>, [sp, #168] // @slothy:reads=[lowpair2]
    ldp q<nrk38>, q<nrk39>, [x26, #608] // @slothy:reads=[neonconstants]
    umull v<nre1a1>.2d, v<nrk38>.2s, v<nrl2>.s[3]
    umull2 v<nro1a1>.2d, v<nrk38>.4s, v<nrl2>.s[3]
    umull v<nre2a1>.2d, v<nrk39>.2s, v<nrl2>.s[3]
    umull2 v<nro2a1>.2d, v<nrk39>.4s, v<nrl2>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs11>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs11>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs11>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs11>, w<nrcol1>, x<nrsc3>
    ldp q<nrk36>, q<nrk37>, [x26, #576] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk36>.2s, v<nrl2>.s[2]
    umlal2 v<nro1a1>.2d, v<nrk36>.4s, v<nrl2>.s[2]
    umlal v<nre2a1>.2d, v<nrk37>.2s, v<nrl2>.s[2]
    umlal2 v<nro2a1>.2d, v<nrk37>.4s, v<nrl2>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs10>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs10>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs10>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs10>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs8>, w<nrxs9>, [sp, #160] // @slothy:reads=[lowpair2]
    ldp q<nrk34>, q<nrk35>, [x26, #544] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk34>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a1>.2d, v<nrk34>.4s, v<nrl2>.s[1]
    umlal v<nre2a1>.2d, v<nrk35>.2s, v<nrl2>.s[1]
    umlal2 v<nro2a1>.2d, v<nrk35>.4s, v<nrl2>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs9>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs9>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs9>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs9>, w<nrcol1>, x<nrsc3>
    ldp q<nrk32>, q<nrk33>, [x26, #512] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk32>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a1>.2d, v<nrk32>.4s, v<nrl2>.s[0]
    umlal v<nre2a1>.2d, v<nrk33>.2s, v<nrl2>.s[0]
    umlal2 v<nro2a1>.2d, v<nrk33>.4s, v<nrl2>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs8>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs8>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs8>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs8>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs6>, w<nrxs7>, [sp, #152] // @slothy:reads=[lowpair1]
    ldp q<nrk30>, q<nrk31>, [x26, #480] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk30>.2s, v<nrl1>.s[3]
    umlal2 v<nro1a1>.2d, v<nrk30>.4s, v<nrl1>.s[3]
    umlal v<nre2a1>.2d, v<nrk31>.2s, v<nrl1>.s[3]
    umlal2 v<nro2a1>.2d, v<nrk31>.4s, v<nrl1>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs7>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs7>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #120] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs7>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs7>, w<nrcol1>, x<nrsc3>
    ldp q<nrk28>, q<nrk29>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk28>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a1>.2d, v<nrk28>.4s, v<nrl1>.s[2]
    umlal v<nre2a1>.2d, v<nrk29>.2s, v<nrl1>.s[2]
    umlal2 v<nro2a1>.2d, v<nrk29>.4s, v<nrl1>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #96] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs6>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs6>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs6>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs6>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs4>, w<nrxs5>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp q<nrk26>, q<nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk26>.2s, v<nrl1>.s[1]
    umlal2 v<nro1a1>.2d, v<nrk26>.4s, v<nrl1>.s[1]
    umlal v<nre2a1>.2d, v<nrk27>.2s, v<nrl1>.s[1]
    umlal2 v<nro2a1>.2d, v<nrk27>.4s, v<nrl1>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs5>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs5>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs5>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs5>, w<nrcol1>, x<nrsc3>
    ldp q<nrk24>, q<nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk24>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a1>.2d, v<nrk24>.4s, v<nrl1>.s[0]
    umlal v<nre2a1>.2d, v<nrk25>.2s, v<nrl1>.s[0]
    umlal2 v<nro2a1>.2d, v<nrk25>.4s, v<nrl1>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs4>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs4>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs4>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs4>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs2>, w<nrxs3>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp q<nrk22>, q<nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk22>.2s, v<nrl0>.s[3]
    umlal2 v<nro1a1>.2d, v<nrk22>.4s, v<nrl0>.s[3]
    umlal v<nre2a1>.2d, v<nrk23>.2s, v<nrl0>.s[3]
    umlal2 v<nro2a1>.2d, v<nrk23>.4s, v<nrl0>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #48] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs3>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs3>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs3>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs3>, w<nrcol1>, x<nrsc3>
    ldp q<nrk20>, q<nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk20>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a1>.2d, v<nrk20>.4s, v<nrl0>.s[2]
    umlal v<nre2a1>.2d, v<nrk21>.2s, v<nrl0>.s[2]
    umlal2 v<nro2a1>.2d, v<nrk21>.4s, v<nrl0>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #32] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs2>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs2>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #40] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs2>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs2>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs0>, w<nrxs1>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp q<nrk18>, q<nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk18>.2s, v<nrl0>.s[1]
    umlal2 v<nro1a1>.2d, v<nrk18>.4s, v<nrl0>.s[1]
    umlal v<nre2a1>.2d, v<nrk19>.2s, v<nrl0>.s[1]
    umlal2 v<nro2a1>.2d, v<nrk19>.4s, v<nrl0>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #16] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs1>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs1>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #24] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs1>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs1>, w<nrcol1>, x<nrsc3>
    ldp q<nrk16>, q<nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    umlal v<nre1a1>.2d, v<nrk16>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a1>.2d, v<nrk16>.4s, v<nrl0>.s[0]
    umlal v<nre2a1>.2d, v<nrk17>.2s, v<nrl0>.s[0]
    umlal2 v<nro2a1>.2d, v<nrk17>.4s, v<nrl0>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #0] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs0>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs0>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #8] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs0>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs0>, w<nrcol1>, x<nrsc3>
    add v<nre1a0>.2d, v<nre1a0>.2d, v<nre1a1>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<nro1a1>.2d
    add v<nre2a0>.2d, v<nre2a0>.2d, v<nre2a1>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<nro2a1>.2d
    // q*(R-p) adds a whole multiple of R that will be discarded.
    ldp w<rcomp0>, w<rcomp2>, [x26, #240] // @slothy:reads=[neonconstants]
    ldp w<rcomp1>, w<rcomp3>, [x26, #248] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<rqword>, w<rcomp0>, x<nrsc0>
    umaddl x<nrsc1>, w<rqword>, w<rcomp1>, x<nrsc1>
    umaddl x<nrsc1>, w<rqhigh>, w<rcomp0>, x<nrsc1>
    umaddl x<nrsc2>, w<rqword>, w<rcomp2>, x<nrsc2>
    umaddl x<nrsc2>, w<rqhigh>, w<rcomp1>, x<nrsc2>
    umaddl x<nrsc3>, w<rqword>, w<rcomp3>, x<nrsc3>
    umaddl x<nrsc3>, w<rqhigh>, w<rcomp2>, x<nrsc3>
    ldp q<nrk40>, q<nrk41>, [x26, #640] // @slothy:reads=[neonconstants]
    ldp q<nrk42>, q<nrk43>, [x26, #672] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk40>.2s, v<rqpair>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk40>.4s, v<rqpair>.s[0]
    umlal v<nre1a0>.2d, v<nrk42>.2s, v<rqpair>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk42>.4s, v<rqpair>.s[1]
    umlal v<nre2a0>.2d, v<nrk41>.2s, v<rqpair>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk41>.4s, v<rqpair>.s[0]
    umlal v<nre2a0>.2d, v<nrk43>.2s, v<rqpair>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk43>.4s, v<rqpair>.s[1]
    // The shared high projection includes product, x_i*C_i and q_lo*(R-p).
    // At most 25 terms lose <511*2^48 each. q_hi<12 and the boundary
    // carry contribute <13*S. Thus 0<=each projected column<W.
    ldp q<nrk44>, q<nrk45>, [x26, #704] // @slothy:reads=[neonconstants]
    ldr q<nrk46>, [x26, #736] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk44>.16b, v<rxtop>.4b[0]
    udot v<napprox3>.4s, v<nrk45>.16b, v<rxtop>.4b[1]
    udot v<napprox3>.4s, v<nrk46>.16b, v<rxtop>.4b[2]
    ldp q<nrk47>, q<nrk48>, [x26, #752] // @slothy:reads=[neonconstants]
    ldr q<nrk49>, [x26, #784] // @slothy:reads=[neonconstants]
    udot v<napprox4>.4s, v<nrk47>.16b, v<rxtop>.4b[0]
    udot v<napprox4>.4s, v<nrk48>.16b, v<rxtop>.4b[1]
    udot v<napprox4>.4s, v<nrk49>.16b, v<rxtop>.4b[2]
    ldp q<nrk50>, q<nrk51>, [x26, #800] // @slothy:reads=[neonconstants]
    ldr q<nrk52>, [x26, #832] // @slothy:reads=[neonconstants]
    udot v<napprox5>.4s, v<nrk50>.16b, v<rxtop>.4b[0]
    udot v<napprox5>.4s, v<nrk51>.16b, v<rxtop>.4b[1]
    udot v<napprox5>.4s, v<nrk52>.16b, v<rxtop>.4b[2]
    ldp q<nrk53>, q<nrk54>, [x26, #848] // @slothy:reads=[neonconstants]
    ldr q<nrk55>, [x26, #880] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk53>.16b, v<rqpair>.4b[0]
    ushr v<nh3>.4s, v<napprox3>.4s, #15
    umov x<rprev>, v<nh2>.d[1]
    umov x<radja>, v<nh3>.d[0]
    umov x<radjb>, v<nh3>.d[1]
    extr x<radj0>, x<radja>, x<rprev>, #32
    extr x<radj2>, x<radjb>, x<radja>, #32
    add x<nrsc0>, x<nrsc0>, x<radj0>, lsl #31
    add x<nrsc1>, x<nrsc1>, x<radja>, lsl #31
    add x<nrsc2>, x<nrsc2>, x<radj2>, lsl #31
    add x<nrsc3>, x<nrsc3>, x<radjb>, lsl #31
    udot v<napprox4>.4s, v<nrk54>.16b, v<rqpair>.4b[0]
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<rprevh>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh4>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<radje>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<radjo>.2d
    udot v<napprox5>.4s, v<nrk55>.16b, v<rqpair>.4b[0]
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<rprevh>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh5>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<radje>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<radjo>.2d
    // Combine all twelve columns in one scalar carry sweep.
    lsl x<nrshift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<nrshift>
    extr x<nrshift>, x<nrsc3>, x<nrsc1>, #32
    adcs x<nrword1>, x<nrsc2>, x<nrshift>
    stp q<nre1a0>, q<nro1a0>, [sp, #192] // @slothy:writes=[redcpair0]
    ldp x<nrv1d0>, x<nrv1d2>, [sp, #192] // @slothy:reads=[redcpair0]
    ldp x<nrv1d1>, x<nrv1d3>, [sp, #208] // @slothy:reads=[redcpair0]
    extr x<nrshift>, x<nrv1d1>, x<nrsc3>, #32
    adcs x<nrword2>, x<nrv1d0>, x<nrshift>
    extr x<nrshift>, x<nrv1d3>, x<nrv1d1>, #32
    adcs x<nrword3>, x<nrv1d2>, x<nrshift>
    stp q<nre2a0>, q<nro2a0>, [sp, #224] // @slothy:writes=[redcpair1]
    ldp x<nrv2d0>, x<nrv2d2>, [sp, #224] // @slothy:reads=[redcpair1]
    ldp x<nrv2d1>, x<nrv2d3>, [sp, #240] // @slothy:reads=[redcpair1]
    extr x<nrshift>, x<nrv2d1>, x<nrv1d3>, #32
    adcs x<nrword4>, x<nrv2d0>, x<nrshift>
    extr x<nrshift>, x<nrv2d3>, x<nrv2d1>, #32
    adc x<nrword5>, x<nrv2d2>, x<nrshift>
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
slothy_zone4_end:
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
.quad 0x89f3fffcfffcfffd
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
    .word 940263456, 3633904379, 4107502169, 2145456756
.Lbls_neonred_1:
    .word 818361598, 828410769, 1024560389, 46528531
.Lbls_neonred_2:
    .word 1419968804, 1311067328, 2774239713, 1927199740
.Lbls_neonred_3:
    .word 974714966, 2560944861, 3751879690, 2690469139
.Lbls_neonred_4:
    .word 4188344376, 1017818917, 426853325, 562153422
.Lbls_neonred_5:
    .word 984988838, 636493050, 2545096924, 4180085211
.Lbls_neonred_6:
    .word 3291679804, 1036554117, 3724667958, 2708297539
.Lbls_neonred_7:
    .word 134235568, 2374461947, 2468549601, 2994997110
.Lbls_neonred_8:
    .word 371304168, 1316090329, 3276310694, 2412157759
.Lbls_neonred_9:
    .word 3865207162, 3496864026, 3719541856, 3778053149
.Lbls_neonred_10:
    .word 3188171784, 690207139, 1783278100, 1565460877
.Lbls_neonred_11:
    .word 3523390124, 1431563271, 2785268227, 1479328142
.Lbls_neonred_12:
    .word 3467665670, 4272618644, 1756567294, 3798519640
.Lbls_neonred_13:
    .word 434948622, 2394086220, 384773872, 3370322760
.Lbls_neonred_14:
    .word 678091666, 3654357992, 2314469372, 4294770685
.Lbls_neonred_15:
    .word 21845, 1319895040, 1174470656, 3780378625
.Lbls_neonred_16:
    .word 345337288, 1487441385, 876521849, 395815700
.Lbls_neonred_17:
    .word 1011831691, 3908766953, 3982386215, 352241409
.Lbls_neonred_18:
    .word 1626611646, 711292884, 3564470479, 3806521331
.Lbls_neonred_19:
    .word 2959536173, 1803199004, 128461993, 434007588
.Lbls_neonred_20:
    .word 3888191177, 2979350828, 364675613, 2536452168
.Lbls_neonred_21:
    .word 4710497, 2847647938, 3582249682, 178430044
.Lbls_neonred_22:
    .word 2993428287, 710310050, 2826036262, 4057372843
.Lbls_neonred_23:
    .word 4124277208, 3731290830, 3399877536, 385849167
.Lbls_neonred_24:
    .word 3670093309, 3249514531, 338106177, 507877737
.Lbls_neonred_25:
    .word 1088348994, 3057323664, 3191950707, 44181570
.Lbls_neonred_26:
    .word 2437988112, 3364758473, 3412587355, 2268733748
.Lbls_neonred_27:
    .word 1516235778, 96075999, 3933042828, 243188469
.Lbls_neonred_28:
    .word 736908621, 1955188858, 1843451051, 2785270033
.Lbls_neonred_29:
    .word 677939066, 2168288315, 2946658775, 39084878
.Lbls_neonred_30:
    .word 2834345295, 1144083457, 785673653, 3876869947
.Lbls_neonred_31:
    .word 373952312, 1070205046, 2305243139, 342353431
.Lbls_neonred_32:
    .word 1009626489, 3510782361, 78874170, 222395008
.Lbls_neonred_33:
    .word 803418254, 3641149143, 2870821871, 68879755
.Lbls_neonred_34:
    .word 3968450864, 2690956458, 1089736423, 1820646251
.Lbls_neonred_35:
    .word 3059378053, 3729151495, 3316182706, 371205396
.Lbls_neonred_36:
    .word 2635067056, 591084387, 1646495204, 1605816722
.Lbls_neonred_37:
    .word 572135259, 503364750, 754961679, 235101083
.Lbls_neonred_38:
    .word 1228642862, 3817887137, 1415800016, 2483951512
.Lbls_neonred_39:
    .word 1792404433, 3049129051, 3939308180, 436257766
.Lbls_neonred_40:
    .word 156174811, 209382720, 2563714399, 2609427579
.Lbls_neonred_41:
    .word 3165934376, 3330283877, 3034863689, 3858689557
.Lbls_neonred_42:
    .word 3780378625, 2563714399, 156174811, 209382720
.Lbls_neonred_43:
    .word 2609427579, 3034863689, 3165934376, 3330283877
.Lbls_neonred_44:
    .word 978595896, 3752148468, 2555261400, 2691826303
.Lbls_neonred_45:
    .word 147077881, 2480838425, 2369594684, 2996959521
.Lbls_neonred_46:
    .word 3535726102, 2792021443, 1428803662, 1482547599
.Lbls_neonred_47:
    .word 3001507860, 2820002868, 716253784, 4053262871
.Lbls_neonred_48:
    .word 2821427674, 778947348, 1148504257, 3886450462
.Lbls_neonred_49:
    .word 1235086396, 1415725060, 3810762961, 2489281549
.Lbls_neonred_50:
    .word 4110463036, 3402958829, 3735645160, 369760532
.Lbls_neonred_51:
    .word 371743296, 2310007486, 1065420214, 335678978
.Lbls_neonred_52:
    .word 1780659759, 3928802731, 3038699225, 437130756
.Lbls_neonred_53:
    .word 0, 1174405120, 1308622848, 3774873600
.Lbls_neonred_54:
    .word 150994944, 2550136832, 201326592, 2600468480
.Lbls_neonred_55:
    .word 3154116608, 3019898880, 3321888768, 3841982464
.Lbls_neonred_56:
    .word 3798531790, 434268414, 0, 0
.Lbls_neonred_57:
    .word 3356921369, 684201614, 0, 0
.Lbls_neonred_58:
    .word 4287224104, 16746969, 0, 0
.section .note.GNU-stack,"",%progbits
