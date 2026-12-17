// @id: gf_bls12_m0xd201000000010000_fp2_montsqr__6
// @tags: bls12-381, fp2, montsqr, ucano-ucano, fused
// @parent: __0
// @note: One scheduling region for both square components.
// @frame-bytes: 656

// x0 = out, x1 = a + bu. R=2^384. Canonical Montgomery coefficients.
// Prepare a+b and a+p-b privately. Each wide product is below 4p^2.
// Double b and use a first.
.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montsqr
.type febls12_m0xd201000000010000_fp2_montsqr, %function
febls12_m0xd201000000010000_fp2_montsqr:
    sub sp, sp, #656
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
    adds x<prept0>, x<prepb0>, x<prepb0>
    adcs x<prept1>, x<prepb1>, x<prepb1>
    stp x<prept0>, x<prept1>, [x2, #96] // @slothy:writes=[formt]
    adcs x<prept2>, x<prepb2>, x<prepb2>
    adcs x<prept3>, x<prepb3>, x<prepb3>
    stp x<prept2>, x<prept3>, [x2, #112] // @slothy:writes=[formt]
    adcs x<prept4>, x<prepb4>, x<prepb4>
    adc x<prept5>, x<prepb5>, x<prepb5>
    stp x<prept4>, x<prept5>, [x2, #128] // @slothy:writes=[formt]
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
slothy_zone0_end:

slothy_zone1_begin:
    // Imaginary coefficient.
    // Compute A[i]*B[j] for i+j<4 modulo W^5. Keep word 4 as a residue.
    ldp x<k0_tb0>, x<k0_tb1>, [x2, #96] // @slothy:reads=[formt]
    ldp x<k0_tb2>, x<k0_tb3>, [x2, #112] // @slothy:reads=[formt]
    ldp x<k0_ta0>, x<k0_ta1>, [x1, #0] // @slothy:reads=[field_buffers]
    mul x<k0_nproduct0>, x<k0_ta0>, x<k0_tb0>
    mul x<k0_nproduct1>, x<k0_ta0>, x<k0_tb1>
    mul x<k0_nproduct2>, x<k0_ta0>, x<k0_tb2>
    mul x<k0_nproduct3>, x<k0_ta0>, x<k0_tb3>
    umulh x<k0_thi>, x<k0_ta0>, x<k0_tb0>
    adds x<k0_nproduct1>, x<k0_thi>, x<k0_nproduct1>
    umulh x<k0_thi>, x<k0_ta0>, x<k0_tb1>
    adcs x<k0_nproduct2>, x<k0_thi>, x<k0_nproduct2>
    umulh x<k0_thi>, x<k0_ta0>, x<k0_tb2>
    adcs x<k0_nproduct3>, x<k0_thi>, x<k0_nproduct3>
    umulh x<k0_thi>, x<k0_ta0>, x<k0_tb3>
    adc x<k0_ngap>, x<k0_thi>, xzr
    mul x<k0_tlo>, x<k0_ta1>, x<k0_tb0>
    adds x<k0_nproduct1>, x<k0_nproduct1>, x<k0_tlo>
    mul x<k0_tlo>, x<k0_ta1>, x<k0_tb1>
    adcs x<k0_nproduct2>, x<k0_nproduct2>, x<k0_tlo>
    mul x<k0_tlo>, x<k0_ta1>, x<k0_tb2>
    adcs x<k0_nproduct3>, x<k0_nproduct3>, x<k0_tlo>
    adc x<k0_ngap>, x<k0_ngap>, xzr
    umulh x<k0_thi>, x<k0_ta1>, x<k0_tb0>
    adds x<k0_nproduct2>, x<k0_thi>, x<k0_nproduct2>
    umulh x<k0_thi>, x<k0_ta1>, x<k0_tb1>
    adcs x<k0_nproduct3>, x<k0_thi>, x<k0_nproduct3>
    umulh x<k0_thi>, x<k0_ta1>, x<k0_tb2>
    adc x<k0_ngap>, x<k0_thi>, x<k0_ngap>
    ldp x<k0_ta2>, x<k0_ta3>, [x1, #16] // @slothy:reads=[field_buffers]
    mul x<k0_tlo>, x<k0_ta2>, x<k0_tb0>
    adds x<k0_nproduct2>, x<k0_nproduct2>, x<k0_tlo>
    mul x<k0_tlo>, x<k0_ta2>, x<k0_tb1>
    adcs x<k0_nproduct3>, x<k0_nproduct3>, x<k0_tlo>
    adc x<k0_ngap>, x<k0_ngap>, xzr
    umulh x<k0_thi>, x<k0_ta2>, x<k0_tb0>
    adds x<k0_nproduct3>, x<k0_thi>, x<k0_nproduct3>
    umulh x<k0_thi>, x<k0_ta2>, x<k0_tb1>
    adc x<k0_ngap>, x<k0_thi>, x<k0_ngap>
    mul x<k0_tlo>, x<k0_ta3>, x<k0_tb0>
    adds x<k0_nproduct3>, x<k0_nproduct3>, x<k0_tlo>
    adc x<k0_ngap>, x<k0_ngap>, xzr
    umulh x<k0_thi>, x<k0_ta3>, x<k0_tb0>
    add x<k0_ngap>, x<k0_thi>, x<k0_ngap>
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<k0_nzero>.16b, #0
    ldp q<k0_na0>, q<k0_na1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<k0_na2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<k0_nahi0>.8h, v<k0_na0>.8h, v<k0_na1>.8h
    uzp2 v<k0_nahi1>.8h, v<k0_na2>.8h, v<k0_nzero>.8h
    uzp2 v<k0_natop>.16b, v<k0_nahi0>.16b, v<k0_nahi1>.16b
    ldp q<k0_nb0>, q<k0_nb1>, [x2, #96] // @slothy:reads=[formt]
    ldr q<k0_nb2>, [x2, #128] // @slothy:reads=[formt]
    uzp2 v<k0_nbhi0>.8h, v<k0_nb0>.8h, v<k0_nb1>.8h
    uzp2 v<k0_nbhi1>.8h, v<k0_nb2>.8h, v<k0_nzero>.8h
    uzp2 v<k0_nbtop>.16b, v<k0_nbhi0>.16b, v<k0_nbhi1>.16b
    ldr q<k0_npick0>, .Lbls_neon_pick0
    tbl v<k0_nset0>.16b, {v<k0_nbtop>.16b}, v<k0_npick0>.16b
    movi v<k0_napprox2>.16b, #0
    udot v<k0_napprox2>.4s, v<k0_nset0>.16b, v<k0_natop>.4b[2]
    ldr q<k0_npick1>, .Lbls_neon_pick1
    tbl v<k0_nset1>.16b, {v<k0_nbtop>.16b}, v<k0_npick1>.16b
    udot v<k0_napprox2>.4s, v<k0_nset1>.16b, v<k0_natop>.4b[1]
    movi v<k0_napprox3>.16b, #0
    udot v<k0_napprox3>.4s, v<k0_nset1>.16b, v<k0_natop>.4b[2]
    ldr q<k0_npick2>, .Lbls_neon_pick2
    tbl v<k0_nset2>.16b, {v<k0_nbtop>.16b}, v<k0_npick2>.16b
    udot v<k0_napprox2>.4s, v<k0_nset2>.16b, v<k0_natop>.4b[0]
    udot v<k0_napprox3>.4s, v<k0_nset2>.16b, v<k0_natop>.4b[1]
    movi v<k0_napprox4>.16b, #0
    udot v<k0_napprox4>.4s, v<k0_nset2>.16b, v<k0_natop>.4b[2]
    ldr q<k0_npick3>, .Lbls_neon_pick3
    tbl v<k0_nset3>.16b, {v<k0_nbtop>.16b}, v<k0_npick3>.16b
    udot v<k0_napprox3>.4s, v<k0_nset3>.16b, v<k0_natop>.4b[0]
    udot v<k0_napprox4>.4s, v<k0_nset3>.16b, v<k0_natop>.4b[1]
    movi v<k0_napprox5>.16b, #0
    udot v<k0_napprox5>.4s, v<k0_nset3>.16b, v<k0_natop>.4b[2]
    ldp x<k0_zn0>, x<k0_zn1>, [x26, #0] // @slothy:reads=[neonconstants]
    mul x<k0_zp0>, x<k0_nproduct0>, x<k0_zn0>
    madd x<k0_zp0>, x<k0_nproduct1>, x<k0_zn1>, x<k0_zp0>
    lsr x<k0_zhi>, x<k0_nproduct0>, #32
    add x<k0_zp0>, x<k0_zp0>, x<k0_zhi>, lsl #30
    stp x<k0_nproduct0>, x<k0_nproduct1>, [sp, #128] // @slothy:writes=[k0_lowpair0]
    ldr q<k0_nrl0>, [sp, #128] // @slothy:reads=[k0_lowpair0]
    ldp x<k0_zn0>, x<k0_zn1>, [x26, #16] // @slothy:reads=[neonconstants]
    mul x<k0_zp1>, x<k0_nproduct2>, x<k0_zn0>
    madd x<k0_zp1>, x<k0_nproduct3>, x<k0_zn1>, x<k0_zp1>
    add x<k0_zp0>, x<k0_zp0>, x<k0_zp1>
    stp x<k0_nproduct2>, x<k0_nproduct3>, [sp, #144] // @slothy:writes=[k0_lowpair1]
    ldr q<k0_nrl1>, [sp, #144] // @slothy:reads=[k0_lowpair1]
    // C[8] excludes the odd/odd terms held in ngap. Keep both lanes of C[9].
    ushr v<k0_nh2>.4s, v<k0_napprox2>.4s, #15
    ext v<k0_nprev2>.16b, v<k0_nzero>.16b, v<k0_nh2>.16b, #12
    shl v<k0_neven2>.2d, v<k0_nprev2>.2d, #31
    uzp1 v<k0_npar0g1>.4s, v<k0_na2>.4s, v<k0_nzero>.4s
    umlal v<k0_neven2>.2d, v<k0_npar0g1>.2s, v<k0_nb0>.s[0]
    zip1 v<k0_tedge4>.4s, v<k0_nzero>.4s, v<k0_na2>.4s
    umlal2 v<k0_neven2>.2d, v<k0_tedge4>.4s, v<k0_nb0>.s[1]
    uzp1 v<k0_npar0g0>.4s, v<k0_na0>.4s, v<k0_na1>.4s
    ext v<k0_nslide0g1>.16b, v<k0_npar0g0>.16b, v<k0_npar0g1>.16b, #4
    umlal2 v<k0_neven2>.2d, v<k0_nslide0g1>.4s, v<k0_nb0>.s[2]
    zip2 v<k0_tedge3>.4s, v<k0_nzero>.4s, v<k0_na1>.4s
    umlal2 v<k0_neven2>.2d, v<k0_tedge3>.4s, v<k0_nb0>.s[3]
    umlal2 v<k0_neven2>.2d, v<k0_npar0g0>.4s, v<k0_nb1>.s[0]
    zip1 v<k0_tedge2>.4s, v<k0_nzero>.4s, v<k0_na1>.4s
    umlal2 v<k0_neven2>.2d, v<k0_tedge2>.4s, v<k0_nb1>.s[1]
    umlal v<k0_neven2>.2d, v<k0_nslide0g1>.2s, v<k0_nb1>.s[2]
    zip2 v<k0_tedge1>.4s, v<k0_nzero>.4s, v<k0_na0>.4s
    umlal2 v<k0_neven2>.2d, v<k0_tedge1>.4s, v<k0_nb1>.s[3]
    umlal v<k0_neven2>.2d, v<k0_npar0g0>.2s, v<k0_nb2>.s[0]
    uzp2 v<k0_npar1g0>.4s, v<k0_na0>.4s, v<k0_na1>.4s
    ext v<k0_nslide1g0>.16b, v<k0_nzero>.16b, v<k0_npar1g0>.16b, #4
    umlal2 v<k0_neven2>.2d, v<k0_nslide1g0>.4s, v<k0_nb2>.s[1]
    ext v<k0_nslide0g0>.16b, v<k0_nzero>.16b, v<k0_npar0g0>.16b, #4
    umlal2 v<k0_neven2>.2d, v<k0_nslide0g0>.4s, v<k0_nb2>.s[2]
    shl v<k0_nodd2>.2d, v<k0_nh2>.2d, #31
    uzp2 v<k0_npar1g1>.4s, v<k0_na2>.4s, v<k0_nzero>.4s
    umlal v<k0_nodd2>.2d, v<k0_npar1g1>.2s, v<k0_nb0>.s[0]
    umlal v<k0_nodd2>.2d, v<k0_npar0g1>.2s, v<k0_nb0>.s[1]
    ext v<k0_nslide1g1>.16b, v<k0_npar1g0>.16b, v<k0_npar1g1>.16b, #4
    umlal2 v<k0_nodd2>.2d, v<k0_nslide1g1>.4s, v<k0_nb0>.s[2]
    umlal2 v<k0_nodd2>.2d, v<k0_nslide0g1>.4s, v<k0_nb0>.s[3]
    umlal2 v<k0_nodd2>.2d, v<k0_npar1g0>.4s, v<k0_nb1>.s[0]
    umlal2 v<k0_nodd2>.2d, v<k0_npar0g0>.4s, v<k0_nb1>.s[1]
    umlal v<k0_nodd2>.2d, v<k0_nslide1g1>.2s, v<k0_nb1>.s[2]
    umlal v<k0_nodd2>.2d, v<k0_nslide0g1>.2s, v<k0_nb1>.s[3]
    umlal v<k0_nodd2>.2d, v<k0_npar1g0>.2s, v<k0_nb2>.s[0]
    umlal v<k0_nodd2>.2d, v<k0_npar0g0>.2s, v<k0_nb2>.s[1]
    umlal2 v<k0_nodd2>.2d, v<k0_nslide1g0>.4s, v<k0_nb2>.s[2]
    umlal2 v<k0_nodd2>.2d, v<k0_nslide0g0>.4s, v<k0_nb2>.s[3]
    ext v<k0_njoined2>.16b, v<k0_nzero>.16b, v<k0_nodd2>.16b, #12
    stp q<k0_neven2>, q<k0_njoined2>, [sp, #256] // @slothy:writes=[k0_neonpair0]
    ldp x<k0_nc8>, x<k0_nc10>, [sp, #256] // @slothy:reads=[k0_neonpair0]
    ldp x<k0_nc9>, x<k0_nc11>, [sp, #272] // @slothy:reads=[k0_neonpair0]
    add x<k0_nc8>, x<k0_nc8>, x<k0_ngap>
    adds x<k0_nproduct4>, x<k0_nc8>, x<k0_nc9>
    adcs x<k0_nproduct5>, x<k0_nc10>, x<k0_nc11>
    ldp x<k0_zn0>, x<k0_zn1>, [x26, #32] // @slothy:reads=[neonconstants]
    mul x<k0_zp2>, x<k0_nproduct4>, x<k0_zn0>
    madd x<k0_zp2>, x<k0_nproduct5>, x<k0_zn1>, x<k0_zp2>
    lsr x<k0_zhi>, x<k0_nproduct4>, #32
    add x<k0_zp2>, x<k0_zp2>, x<k0_zhi>, lsl #31
    add x<k0_zp0>, x<k0_zp0>, x<k0_zp2>
    lsr x<k0_bdtop>, x<k0_nproduct5>, #32
    stp x<k0_nproduct4>, x<k0_zp0>, [sp, #160] // @slothy:writes=[k0_lowpair2]
    ldr q<k0_nrl2>, [sp, #160] // @slothy:reads=[k0_lowpair2]
    umov w<k0_bspill>, v<k0_nodd2>.s[3]
    adc x<k0_bspill>, x<k0_bspill>, xzr
    // Accumulate raw high columns 12..15 modulo W.
    ext v<k0_nslide1g2>.16b, v<k0_npar1g1>.16b, v<k0_nzero>.16b, #4
    umull v<k0_nre0a0>.2d, v<k0_nslide1g2>.2s, v<k0_nb0>.s[1]
    ext v<k0_nslide0g2>.16b, v<k0_npar0g1>.16b, v<k0_nzero>.16b, #4
    umlal v<k0_nre0a0>.2d, v<k0_nslide0g2>.2s, v<k0_nb0>.s[2]
    umlal v<k0_nre0a0>.2d, v<k0_npar1g1>.2s, v<k0_nb0>.s[3]
    umlal v<k0_nre0a0>.2d, v<k0_npar0g1>.2s, v<k0_nb1>.s[0]
    umlal2 v<k0_nre0a0>.2d, v<k0_nslide1g1>.4s, v<k0_nb1>.s[1]
    umlal2 v<k0_nre0a0>.2d, v<k0_nslide0g1>.4s, v<k0_nb1>.s[2]
    umlal2 v<k0_nre0a0>.2d, v<k0_npar1g0>.4s, v<k0_nb1>.s[3]
    umlal2 v<k0_nre0a0>.2d, v<k0_npar0g0>.4s, v<k0_nb2>.s[0]
    umlal v<k0_nre0a0>.2d, v<k0_nslide1g1>.2s, v<k0_nb2>.s[1]
    umlal v<k0_nre0a0>.2d, v<k0_nslide0g1>.2s, v<k0_nb2>.s[2]
    umlal v<k0_nre0a0>.2d, v<k0_npar1g0>.2s, v<k0_nb2>.s[3]
    umull v<k0_nro0a0>.2d, v<k0_nslide1g2>.2s, v<k0_nb0>.s[2]
    umlal v<k0_nro0a0>.2d, v<k0_nslide0g2>.2s, v<k0_nb0>.s[3]
    umlal v<k0_nro0a0>.2d, v<k0_npar1g1>.2s, v<k0_nb1>.s[0]
    umlal v<k0_nro0a0>.2d, v<k0_npar0g1>.2s, v<k0_nb1>.s[1]
    umlal2 v<k0_nro0a0>.2d, v<k0_nslide1g1>.4s, v<k0_nb1>.s[2]
    umlal2 v<k0_nro0a0>.2d, v<k0_nslide0g1>.4s, v<k0_nb1>.s[3]
    umlal2 v<k0_nro0a0>.2d, v<k0_npar1g0>.4s, v<k0_nb2>.s[0]
    umlal2 v<k0_nro0a0>.2d, v<k0_npar0g0>.4s, v<k0_nb2>.s[1]
    umlal v<k0_nro0a0>.2d, v<k0_nslide1g1>.2s, v<k0_nb2>.s[2]
    umlal v<k0_nro0a0>.2d, v<k0_nslide0g1>.2s, v<k0_nb2>.s[3]
    // Accumulate raw high columns 16..19 modulo W.
    umull v<k0_nre1a0>.2d, v<k0_nslide1g2>.2s, v<k0_nb1>.s[1]
    umlal v<k0_nre1a0>.2d, v<k0_nslide0g2>.2s, v<k0_nb1>.s[2]
    umlal v<k0_nre1a0>.2d, v<k0_npar1g1>.2s, v<k0_nb1>.s[3]
    umlal v<k0_nre1a0>.2d, v<k0_npar0g1>.2s, v<k0_nb2>.s[0]
    umlal2 v<k0_nre1a0>.2d, v<k0_nslide1g1>.4s, v<k0_nb2>.s[1]
    umlal2 v<k0_nre1a0>.2d, v<k0_nslide0g1>.4s, v<k0_nb2>.s[2]
    umlal2 v<k0_nre1a0>.2d, v<k0_npar1g0>.4s, v<k0_nb2>.s[3]
    umull v<k0_nro1a0>.2d, v<k0_nslide1g2>.2s, v<k0_nb1>.s[2]
    umlal v<k0_nro1a0>.2d, v<k0_nslide0g2>.2s, v<k0_nb1>.s[3]
    umlal v<k0_nro1a0>.2d, v<k0_npar1g1>.2s, v<k0_nb2>.s[0]
    umlal v<k0_nro1a0>.2d, v<k0_npar0g1>.2s, v<k0_nb2>.s[1]
    umlal2 v<k0_nro1a0>.2d, v<k0_nslide1g1>.4s, v<k0_nb2>.s[2]
    umlal2 v<k0_nro1a0>.2d, v<k0_nslide0g1>.4s, v<k0_nb2>.s[3]
    // Accumulate raw high columns 20..23 modulo W.
    umull v<k0_nre2a0>.2d, v<k0_nslide1g2>.2s, v<k0_nb2>.s[1]
    umlal v<k0_nre2a0>.2d, v<k0_nslide0g2>.2s, v<k0_nb2>.s[2]
    umlal v<k0_nre2a0>.2d, v<k0_npar1g1>.2s, v<k0_nb2>.s[3]
    umull v<k0_nro2a0>.2d, v<k0_nslide1g2>.2s, v<k0_nb2>.s[2]
    umlal v<k0_nro2a0>.2d, v<k0_nslide0g2>.2s, v<k0_nb2>.s[3]
    umov x<k0_nrsc0>, v<k0_nre0a0>.d[0]
    umov x<k0_nrsc1>, v<k0_nro0a0>.d[0]
    zip2 v<k0_apair>.2d, v<k0_nre0a0>.2d, v<k0_nro0a0>.2d
    add x<k0_nrsc0>, x<k0_nrsc0>, x<k0_bspill>
    umov w<k0_aprev>, v<k0_nh2>.s[3]
    add x<k0_nrsc0>, x<k0_nrsc0>, x<k0_aprev>, lsl #31
    zip1 v<k0_atop>.2d, v<k0_nre2a0>.2d, v<k0_nro2a0>.2d
    umov x<k0_atopword>, v<k0_nre2a0>.d[1]
    // H1,H2,H3,H12 remain in scalar registers through the final pack.
    ldp w<k0_ma>, w<k0_mb>, [sp, #128] // @slothy:reads=[k0_lowpair0]
    ldp w<k0_mn>, w<k0_mm>, [x26, #48] // @slothy:reads=[neonconstants]
    umull x<k0_braw>, w<k0_ma>, w<k0_mn>
    umaddl x<k0_braw>, w<k0_mb>, w<k0_mm>, x<k0_braw>
    ldp w<k0_mu0>, w<k0_mu1>, [x26, #96] // @slothy:reads=[neonconstants]
    umaddl x<k0_atopword>, w<k0_mb>, w<k0_mu0>, x<k0_atopword>
    ldp w<k0_mn>, w<k0_mm>, [x26, #128] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_ma>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_ma>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_mn>, w<k0_mm>, [x26, #136] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_mb>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_mb>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_ma>, w<k0_mb>, [sp, #136] // @slothy:reads=[k0_lowpair0]
    ldp w<k0_mn>, w<k0_mm>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<k0_braw>, w<k0_ma>, w<k0_mn>, x<k0_braw>
    umaddl x<k0_braw>, w<k0_mb>, w<k0_mm>, x<k0_braw>
    umaddl x<k0_atopword>, w<k0_mb>, w<k0_mu1>, x<k0_atopword>
    ldp w<k0_mn>, w<k0_mm>, [x26, #144] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_ma>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_ma>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_mn>, w<k0_mm>, [x26, #152] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_mb>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_mb>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_ma>, w<k0_mb>, [sp, #144] // @slothy:reads=[k0_lowpair1]
    ldp w<k0_mn>, w<k0_mm>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<k0_braw>, w<k0_ma>, w<k0_mn>, x<k0_braw>
    umaddl x<k0_braw>, w<k0_mb>, w<k0_mm>, x<k0_braw>
    ldp w<k0_mu0>, w<k0_mu1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<k0_atopword>, w<k0_mb>, w<k0_mu0>, x<k0_atopword>
    ldp w<k0_mn>, w<k0_mm>, [x26, #160] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_ma>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_ma>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_mn>, w<k0_mm>, [x26, #168] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_mb>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_mb>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_ma>, w<k0_mb>, [sp, #152] // @slothy:reads=[k0_lowpair1]
    ldp w<k0_mn>, w<k0_mm>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<k0_braw>, w<k0_ma>, w<k0_mn>, x<k0_braw>
    umaddl x<k0_braw>, w<k0_mb>, w<k0_mm>, x<k0_braw>
    umaddl x<k0_atopword>, w<k0_mb>, w<k0_mu1>, x<k0_atopword>
    ldp w<k0_mn>, w<k0_mm>, [x26, #176] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_ma>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_ma>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_mn>, w<k0_mm>, [x26, #184] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_mb>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_mb>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_ma>, w<k0_mb>, [sp, #160] // @slothy:reads=[k0_lowpair2]
    ldp w<k0_mn>, w<k0_mm>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<k0_braw>, w<k0_ma>, w<k0_mn>, x<k0_braw>
    umaddl x<k0_braw>, w<k0_mb>, w<k0_mm>, x<k0_braw>
    ldp w<k0_mu0>, w<k0_mu1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<k0_atopword>, w<k0_mb>, w<k0_mu0>, x<k0_atopword>
    ldp w<k0_mn>, w<k0_mm>, [x26, #192] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_ma>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_ma>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_mn>, w<k0_mm>, [x26, #200] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_mb>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_mb>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_ma>, w<k0_mb>, [sp, #168] // @slothy:reads=[k0_lowpair2]
    ldp w<k0_mn>, w<k0_mm>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<k0_braw>, w<k0_ma>, w<k0_mn>, x<k0_braw>
    umaddl x<k0_braw>, w<k0_mb>, w<k0_mm>, x<k0_braw>
    umaddl x<k0_atopword>, w<k0_mb>, w<k0_mu1>, x<k0_atopword>
    ldp w<k0_mn>, w<k0_mm>, [x26, #208] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_ma>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_ma>, w<k0_mm>, x<k0_nrsc1>
    ldp w<k0_mn>, w<k0_mm>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<k0_nrsc0>, w<k0_mb>, w<k0_mn>, x<k0_nrsc0>
    umaddl x<k0_nrsc1>, w<k0_mb>, w<k0_mm>, x<k0_nrsc1>
    zip1 v<k0_napprox5>.2d, v<k0_napprox5>.2d, v<k0_nzero>.2d
    uzp2 v<k0_bh>.8h, v<k0_nrl0>.8h, v<k0_nrl1>.8h
    uzp2 v<k0_bhi>.8h, v<k0_nrl2>.8h, v<k0_nrl2>.8h
    uzp2 v<k0_bbytes>.16b, v<k0_bh>.16b, v<k0_bhi>.16b
    ldp q<k0_nrk37>, q<k0_nrk38>, [x26, #592] // @slothy:reads=[neonconstants]
    ldr q<k0_nrk39>, [x26, #624] // @slothy:reads=[neonconstants]
    udot v<k0_napprox3>.4s, v<k0_nrk37>.16b, v<k0_bbytes>.4b[0]
    udot v<k0_napprox4>.4s, v<k0_nrk38>.16b, v<k0_bbytes>.4b[0]
    udot v<k0_napprox5>.4s, v<k0_nrk39>.16b, v<k0_bbytes>.4b[0]
    ldp q<k0_nrk40>, q<k0_nrk41>, [x26, #640] // @slothy:reads=[neonconstants]
    ldr q<k0_nrk42>, [x26, #672] // @slothy:reads=[neonconstants]
    udot v<k0_napprox3>.4s, v<k0_nrk40>.16b, v<k0_bbytes>.4b[1]
    udot v<k0_napprox4>.4s, v<k0_nrk41>.16b, v<k0_bbytes>.4b[1]
    udot v<k0_napprox5>.4s, v<k0_nrk42>.16b, v<k0_bbytes>.4b[1]
    ldp q<k0_nrk43>, q<k0_nrk44>, [x26, #688] // @slothy:reads=[neonconstants]
    ldr q<k0_nrk45>, [x26, #720] // @slothy:reads=[neonconstants]
    udot v<k0_napprox3>.4s, v<k0_nrk43>.16b, v<k0_bbytes>.4b[2]
    udot v<k0_napprox4>.4s, v<k0_nrk44>.16b, v<k0_bbytes>.4b[2]
    udot v<k0_napprox5>.4s, v<k0_nrk45>.16b, v<k0_bbytes>.4b[2]
    ldp q<k0_nrk14>, q<k0_nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk16>, q<k0_nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk18>, q<k0_nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk20>, q<k0_nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<k0_apair>.2d, v<k0_nrk14>.2s, v<k0_nrl0>.s[0]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk14>.4s, v<k0_nrl0>.s[0]
    umlal v<k0_nro1a0>.2d, v<k0_nrk15>.2s, v<k0_nrl0>.s[0]
    umlal2 v<k0_atop>.2d, v<k0_nrk15>.4s, v<k0_nrl0>.s[0]
    umlal v<k0_apair>.2d, v<k0_nrk16>.2s, v<k0_nrl0>.s[1]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk16>.4s, v<k0_nrl0>.s[1]
    umlal v<k0_nro1a0>.2d, v<k0_nrk17>.2s, v<k0_nrl0>.s[1]
    umlal2 v<k0_atop>.2d, v<k0_nrk17>.4s, v<k0_nrl0>.s[1]
    umlal v<k0_apair>.2d, v<k0_nrk18>.2s, v<k0_nrl0>.s[2]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk18>.4s, v<k0_nrl0>.s[2]
    umlal v<k0_nro1a0>.2d, v<k0_nrk19>.2s, v<k0_nrl0>.s[2]
    umlal2 v<k0_atop>.2d, v<k0_nrk19>.4s, v<k0_nrl0>.s[2]
    umlal v<k0_apair>.2d, v<k0_nrk20>.2s, v<k0_nrl0>.s[3]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk20>.4s, v<k0_nrl0>.s[3]
    umlal2 v<k0_nro1a0>.2d, v<k0_nrk18>.4s, v<k0_nrl0>.s[3]
    umlal v<k0_atop>.2d, v<k0_nrk21>.2s, v<k0_nrl0>.s[3]
    ldp q<k0_nrk22>, q<k0_nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk24>, q<k0_nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk26>, q<k0_nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    ldr q<k0_nrk28>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<k0_apair>.2d, v<k0_nrk22>.2s, v<k0_nrl1>.s[0]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk22>.4s, v<k0_nrl1>.s[0]
    umlal v<k0_nro1a0>.2d, v<k0_nrk23>.2s, v<k0_nrl1>.s[0]
    umlal2 v<k0_atop>.2d, v<k0_nrk23>.4s, v<k0_nrl1>.s[0]
    umlal v<k0_apair>.2d, v<k0_nrk24>.2s, v<k0_nrl1>.s[1]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk24>.4s, v<k0_nrl1>.s[1]
    umlal2 v<k0_nro1a0>.2d, v<k0_nrk22>.4s, v<k0_nrl1>.s[1]
    umlal v<k0_atop>.2d, v<k0_nrk25>.2s, v<k0_nrl1>.s[1]
    umlal2 v<k0_apair>.2d, v<k0_nrk25>.4s, v<k0_nrl1>.s[2]
    umlal v<k0_nre1a0>.2d, v<k0_nrk26>.2s, v<k0_nrl1>.s[2]
    umlal2 v<k0_nro1a0>.2d, v<k0_nrk26>.4s, v<k0_nrl1>.s[2]
    umlal v<k0_atop>.2d, v<k0_nrk27>.2s, v<k0_nrl1>.s[2]
    umlal2 v<k0_apair>.2d, v<k0_nrk27>.4s, v<k0_nrl1>.s[3]
    umlal v<k0_nre1a0>.2d, v<k0_nrk28>.2s, v<k0_nrl1>.s[3]
    umlal v<k0_nro1a0>.2d, v<k0_nrk26>.2s, v<k0_nrl1>.s[3]
    umlal2 v<k0_atop>.2d, v<k0_nrk28>.4s, v<k0_nrl1>.s[3]
    ldp q<k0_nrk29>, q<k0_nrk30>, [x26, #464] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk31>, q<k0_nrk32>, [x26, #496] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk33>, q<k0_nrk34>, [x26, #528] // @slothy:reads=[neonconstants]
    ldp q<k0_nrk35>, q<k0_nrk36>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<k0_apair>.2d, v<k0_nrk29>.2s, v<k0_nrl2>.s[0]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk29>.4s, v<k0_nrl2>.s[0]
    umlal v<k0_nro1a0>.2d, v<k0_nrk30>.2s, v<k0_nrl2>.s[0]
    umlal2 v<k0_atop>.2d, v<k0_nrk30>.4s, v<k0_nrl2>.s[0]
    umlal v<k0_apair>.2d, v<k0_nrk31>.2s, v<k0_nrl2>.s[1]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk31>.4s, v<k0_nrl2>.s[1]
    umlal v<k0_nro1a0>.2d, v<k0_nrk32>.2s, v<k0_nrl2>.s[1]
    umlal2 v<k0_atop>.2d, v<k0_nrk32>.4s, v<k0_nrl2>.s[1]
    umlal v<k0_apair>.2d, v<k0_nrk33>.2s, v<k0_nrl2>.s[2]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk33>.4s, v<k0_nrl2>.s[2]
    umlal v<k0_nro1a0>.2d, v<k0_nrk34>.2s, v<k0_nrl2>.s[2]
    umlal2 v<k0_atop>.2d, v<k0_nrk34>.4s, v<k0_nrl2>.s[2]
    umlal v<k0_apair>.2d, v<k0_nrk35>.2s, v<k0_nrl2>.s[3]
    umlal2 v<k0_nre1a0>.2d, v<k0_nrk35>.4s, v<k0_nrl2>.s[3]
    umlal2 v<k0_nro1a0>.2d, v<k0_nrk33>.4s, v<k0_nrl2>.s[3]
    umlal v<k0_atop>.2d, v<k0_nrk36>.2s, v<k0_nrl2>.s[3]
    ushr v<k0_ah0>.4s, v<k0_napprox3>.4s, #15
    ushr v<k0_ah1>.4s, v<k0_napprox4>.4s, #15
    ushr v<k0_ah2>.4s, v<k0_napprox5>.4s, #15
    // The missing H0 fraction is below 0.563. Recover the exact carry by ceiling.
    umov x<k0_ahlo>, v<k0_ah2>.d[1]
    add x<k0_braw>, x<k0_braw>, x<k0_bdtop>
    add x<k0_low>, x<k0_braw>, x<k0_ahlo>, lsl #31
    mov x<k0_mask>, #4294967295
    add x<k0_low>, x<k0_low>, x<k0_mask>
    add x<k0_nrsc0>, x<k0_nrsc0>, x<k0_low>, lsr #32
    umov x<k0_ahg0>, v<k0_ah0>.d[0]
    umov x<k0_ahg1>, v<k0_ah0>.d[1]
    extr x<k0_ahd0>, x<k0_ahg0>, x<k0_ahlo>, #32
    extr x<k0_ahd2>, x<k0_ahg1>, x<k0_ahg0>, #32
    add x<k0_nrsc0>, x<k0_nrsc0>, x<k0_ahd0>, lsl #31
    add x<k0_nrsc1>, x<k0_nrsc1>, x<k0_ahg0>, lsl #31
    ext v<k0_apast>.16b, v<k0_ah0>.16b, v<k0_ah1>.16b, #12
    shl v<k0_aes>.2d, v<k0_apast>.2d, #31
    shl v<k0_aos>.2d, v<k0_ah1>.2d, #31
    add v<k0_nre1a0>.2d, v<k0_nre1a0>.2d, v<k0_aes>.2d
    add v<k0_nro1a0>.2d, v<k0_nro1a0>.2d, v<k0_aos>.2d
    ext v<k0_atprev>.16b, v<k0_ah1>.16b, v<k0_ah2>.16b, #12
    zip1 v<k0_atadj>.2d, v<k0_atprev>.2d, v<k0_ah2>.2d
    shl v<k0_atadj>.2d, v<k0_atadj>.2d, #31
    add v<k0_atop>.2d, v<k0_atop>.2d, v<k0_atadj>.2d
    umov w<k0_atcarry>, v<k0_ah2>.s[1]
    add x<k0_atopword>, x<k0_atopword>, x<k0_atcarry>, lsl #31
    str q<k0_apair>, [sp, #176] // @slothy:writes=[k0_apair0]
    ldp x<k0_a2>, x<k0_a3>, [sp, #176] // @slothy:reads=[k0_apair0]
    add x<k0_a2>, x<k0_a2>, x<k0_ahd2>, lsl #31
    add x<k0_a3>, x<k0_a3>, x<k0_ahg1>, lsl #31
    str q<k0_nre1a0>, [sp, #208] // @slothy:writes=[k0_apair2]
    ldp x<k0_a4>, x<k0_a6>, [sp, #208] // @slothy:reads=[k0_apair2]
    str q<k0_nro1a0>, [sp, #224] // @slothy:writes=[k0_apair3]
    ldp x<k0_a5>, x<k0_a7>, [sp, #224] // @slothy:reads=[k0_apair3]
    str q<k0_atop>, [sp, #240] // @slothy:writes=[k0_apair4]
    ldp x<k0_a8>, x<k0_a9>, [sp, #240] // @slothy:reads=[k0_apair4]
    lsl x<k0_ashift>, x<k0_nrsc1>, #32
    adds x<k0_nrword0>, x<k0_nrsc0>, x<k0_ashift>
    extr x<k0_ashift>, x<k0_a3>, x<k0_nrsc1>, #32
    adcs x<k0_nrword1>, x<k0_a2>, x<k0_ashift>
    extr x<k0_ashift>, x<k0_a5>, x<k0_a3>, #32
    adcs x<k0_nrword2>, x<k0_a4>, x<k0_ashift>
    extr x<k0_ashift>, x<k0_a7>, x<k0_a5>, #32
    adcs x<k0_nrword3>, x<k0_a6>, x<k0_ashift>
    extr x<k0_ashift>, x<k0_a9>, x<k0_a7>, #32
    adcs x<k0_nrword4>, x<k0_a8>, x<k0_ashift>
    lsr x<k0_ashift>, x<k0_a9>, #32
    adc x<k0_nrword5>, x<k0_atopword>, x<k0_ashift>
    // Conditionally subtract 1*p.
    subs x<k0_nrdiff0>, x<k0_nrword0>, x19
    sbcs x<k0_nrdiff1>, x<k0_nrword1>, x20
    sbcs x<k0_nrdiff2>, x<k0_nrword2>, x21
    sbcs x<k0_nrdiff3>, x<k0_nrword3>, x22
    sbcs x<k0_nrdiff4>, x<k0_nrword4>, x23
    sbcs x<k0_nrdiff5>, x<k0_nrword5>, x24
    csel x<k0_nrword0>, x<k0_nrdiff0>, x<k0_nrword0>, cs
    csel x<k0_nrword1>, x<k0_nrdiff1>, x<k0_nrword1>, cs
    csel x<k0_nrword2>, x<k0_nrdiff2>, x<k0_nrword2>, cs
    csel x<k0_nrword3>, x<k0_nrdiff3>, x<k0_nrword3>, cs
    csel x<k0_nrword4>, x<k0_nrdiff4>, x<k0_nrword4>, cs
    csel x<k0_nrword5>, x<k0_nrdiff5>, x<k0_nrword5>, cs
    stp x<k0_nrword0>, x<k0_nrword1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<k0_nrword2>, x<k0_nrword3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<k0_nrword4>, x<k0_nrword5>, [x0, #80] // @slothy:writes=[field_buffers]
    // Real coefficient.
    // Compute A[i]*B[j] for i+j<2 modulo W^3. Keep word 2 as a residue.
    ldp x<k1_tb0>, x<k1_tb1>, [x2, #48] // @slothy:reads=[formd]
    ldp x<k1_ta0>, x<k1_ta1>, [x2, #0] // @slothy:reads=[forms]
    mul x<k1_nproduct0>, x<k1_ta0>, x<k1_tb0>
    mul x<k1_nproduct1>, x<k1_ta0>, x<k1_tb1>
    umulh x<k1_thi>, x<k1_ta0>, x<k1_tb0>
    adds x<k1_nproduct1>, x<k1_thi>, x<k1_nproduct1>
    umulh x<k1_thi>, x<k1_ta0>, x<k1_tb1>
    adc x<k1_ngap>, x<k1_thi>, xzr
    mul x<k1_tlo>, x<k1_ta1>, x<k1_tb0>
    adds x<k1_nproduct1>, x<k1_nproduct1>, x<k1_tlo>
    adc x<k1_ngap>, x<k1_ngap>, xzr
    umulh x<k1_thi>, x<k1_ta1>, x<k1_tb0>
    add x<k1_ngap>, x<k1_thi>, x<k1_ngap>
    // S=2^32, W=S^2. Let C be the unsigned S-digit convolution.
    // U convolves the top bytes. With h=floor(U/2^15), project
    // P[i]=C[i]-h[i]*W/2+h[i-1]*S/2. The two shifts telescope.
    // Each omitted part is <511*2^48. Thus 0<=P[i]<W/2+12*511*2^48+24*S/2<W.
    // The last digit P[23]=h[22]*S/2 is below S. Accumulate modulo W.
    movi v<k1_nzero>.16b, #0
    ldp q<k1_na0>, q<k1_na1>, [x2, #0] // @slothy:reads=[forms]
    ldr q<k1_na2>, [x2, #32] // @slothy:reads=[forms]
    uzp2 v<k1_nahi0>.8h, v<k1_na0>.8h, v<k1_na1>.8h
    uzp2 v<k1_nahi1>.8h, v<k1_na2>.8h, v<k1_nzero>.8h
    uzp2 v<k1_natop>.16b, v<k1_nahi0>.16b, v<k1_nahi1>.16b
    ldp q<k1_nb0>, q<k1_nb1>, [x2, #48] // @slothy:reads=[formd]
    ldr q<k1_nb2>, [x2, #80] // @slothy:reads=[formd]
    uzp2 v<k1_nbhi0>.8h, v<k1_nb0>.8h, v<k1_nb1>.8h
    uzp2 v<k1_nbhi1>.8h, v<k1_nb2>.8h, v<k1_nzero>.8h
    uzp2 v<k1_nbtop>.16b, v<k1_nbhi0>.16b, v<k1_nbhi1>.16b
    ldr q<k1_npick0>, .Lbls_neon_pick0
    tbl v<k1_nset0>.16b, {v<k1_nbtop>.16b}, v<k1_npick0>.16b
    movi v<k1_napprox1>.16b, #0
    udot v<k1_napprox1>.4s, v<k1_nset0>.16b, v<k1_natop>.4b[1]
    movi v<k1_napprox2>.16b, #0
    udot v<k1_napprox2>.4s, v<k1_nset0>.16b, v<k1_natop>.4b[2]
    ldr q<k1_npick1>, .Lbls_neon_pick1
    tbl v<k1_nset1>.16b, {v<k1_nbtop>.16b}, v<k1_npick1>.16b
    udot v<k1_napprox1>.4s, v<k1_nset1>.16b, v<k1_natop>.4b[0]
    udot v<k1_napprox2>.4s, v<k1_nset1>.16b, v<k1_natop>.4b[1]
    movi v<k1_napprox3>.16b, #0
    udot v<k1_napprox3>.4s, v<k1_nset1>.16b, v<k1_natop>.4b[2]
    ldr q<k1_npick2>, .Lbls_neon_pick2
    tbl v<k1_nset2>.16b, {v<k1_nbtop>.16b}, v<k1_npick2>.16b
    udot v<k1_napprox2>.4s, v<k1_nset2>.16b, v<k1_natop>.4b[0]
    udot v<k1_napprox3>.4s, v<k1_nset2>.16b, v<k1_natop>.4b[1]
    movi v<k1_napprox4>.16b, #0
    udot v<k1_napprox4>.4s, v<k1_nset2>.16b, v<k1_natop>.4b[2]
    ldr q<k1_npick3>, .Lbls_neon_pick3
    tbl v<k1_nset3>.16b, {v<k1_nbtop>.16b}, v<k1_npick3>.16b
    udot v<k1_napprox3>.4s, v<k1_nset3>.16b, v<k1_natop>.4b[0]
    udot v<k1_napprox4>.4s, v<k1_nset3>.16b, v<k1_natop>.4b[1]
    movi v<k1_napprox5>.16b, #0
    udot v<k1_napprox5>.4s, v<k1_nset3>.16b, v<k1_natop>.4b[2]
    ldp x<k1_zn0>, x<k1_zn1>, [x26, #0] // @slothy:reads=[neonconstants]
    mul x<k1_zp0>, x<k1_nproduct0>, x<k1_zn0>
    madd x<k1_zp0>, x<k1_nproduct1>, x<k1_zn1>, x<k1_zp0>
    lsr x<k1_zhi>, x<k1_nproduct0>, #32
    add x<k1_zp0>, x<k1_zp0>, x<k1_zhi>, lsl #30
    stp x<k1_nproduct0>, x<k1_nproduct1>, [x2, #144] // @slothy:writes=[k1_lowpair0]
    ldr q<k1_nrl0>, [x2, #144] // @slothy:reads=[k1_lowpair0]
    // C[4] excludes the odd/odd terms held in ngap. Keep both lanes of C[5].
    ushr v<k1_nh1>.4s, v<k1_napprox1>.4s, #15
    ext v<k1_nprev1>.16b, v<k1_nzero>.16b, v<k1_nh1>.16b, #12
    shl v<k1_neven1>.2d, v<k1_nprev1>.2d, #31
    uzp1 v<k1_npar0g0>.4s, v<k1_na0>.4s, v<k1_na1>.4s
    umlal2 v<k1_neven1>.2d, v<k1_npar0g0>.4s, v<k1_nb0>.s[0]
    zip1 v<k1_tedge2>.4s, v<k1_nzero>.4s, v<k1_na1>.4s
    umlal2 v<k1_neven1>.2d, v<k1_tedge2>.4s, v<k1_nb0>.s[1]
    uzp1 v<k1_npar0g1>.4s, v<k1_na2>.4s, v<k1_nzero>.4s
    ext v<k1_nslide0g1>.16b, v<k1_npar0g0>.16b, v<k1_npar0g1>.16b, #4
    umlal v<k1_neven1>.2d, v<k1_nslide0g1>.2s, v<k1_nb0>.s[2]
    zip2 v<k1_tedge1>.4s, v<k1_nzero>.4s, v<k1_na0>.4s
    umlal2 v<k1_neven1>.2d, v<k1_tedge1>.4s, v<k1_nb0>.s[3]
    umlal v<k1_neven1>.2d, v<k1_npar0g0>.2s, v<k1_nb1>.s[0]
    uzp2 v<k1_npar1g0>.4s, v<k1_na0>.4s, v<k1_na1>.4s
    ext v<k1_nslide1g0>.16b, v<k1_nzero>.16b, v<k1_npar1g0>.16b, #4
    umlal2 v<k1_neven1>.2d, v<k1_nslide1g0>.4s, v<k1_nb1>.s[1]
    ext v<k1_nslide0g0>.16b, v<k1_nzero>.16b, v<k1_npar0g0>.16b, #4
    umlal2 v<k1_neven1>.2d, v<k1_nslide0g0>.4s, v<k1_nb1>.s[2]
    shl v<k1_nodd1>.2d, v<k1_nh1>.2d, #31
    umlal2 v<k1_nodd1>.2d, v<k1_npar1g0>.4s, v<k1_nb0>.s[0]
    umlal2 v<k1_nodd1>.2d, v<k1_npar0g0>.4s, v<k1_nb0>.s[1]
    uzp2 v<k1_npar1g1>.4s, v<k1_na2>.4s, v<k1_nzero>.4s
    ext v<k1_nslide1g1>.16b, v<k1_npar1g0>.16b, v<k1_npar1g1>.16b, #4
    umlal v<k1_nodd1>.2d, v<k1_nslide1g1>.2s, v<k1_nb0>.s[2]
    umlal v<k1_nodd1>.2d, v<k1_nslide0g1>.2s, v<k1_nb0>.s[3]
    umlal v<k1_nodd1>.2d, v<k1_npar1g0>.2s, v<k1_nb1>.s[0]
    umlal v<k1_nodd1>.2d, v<k1_npar0g0>.2s, v<k1_nb1>.s[1]
    umlal2 v<k1_nodd1>.2d, v<k1_nslide1g0>.4s, v<k1_nb1>.s[2]
    umlal2 v<k1_nodd1>.2d, v<k1_nslide0g0>.4s, v<k1_nb1>.s[3]
    ext v<k1_njoined1>.16b, v<k1_nzero>.16b, v<k1_nodd1>.16b, #12
    stp q<k1_neven1>, q<k1_njoined1>, [x2, #304] // @slothy:writes=[k1_neonpair1]
    ldp x<k1_nc4>, x<k1_nc6>, [x2, #304] // @slothy:reads=[k1_neonpair1]
    ldp x<k1_nc5>, x<k1_nc7>, [x2, #320] // @slothy:reads=[k1_neonpair1]
    add x<k1_nc4>, x<k1_nc4>, x<k1_ngap>
    adds x<k1_nproduct2>, x<k1_nc4>, x<k1_nc5>
    adcs x<k1_nproduct3>, x<k1_nc6>, x<k1_nc7>
    ldp x<k1_zn0>, x<k1_zn1>, [x26, #16] // @slothy:reads=[neonconstants]
    mul x<k1_zp1>, x<k1_nproduct2>, x<k1_zn0>
    madd x<k1_zp1>, x<k1_nproduct3>, x<k1_zn1>, x<k1_zp1>
    add x<k1_zp0>, x<k1_zp0>, x<k1_zp1>
    stp x<k1_nproduct2>, x<k1_nproduct3>, [x2, #160] // @slothy:writes=[k1_lowpair1]
    ldr q<k1_nrl1>, [x2, #160] // @slothy:reads=[k1_lowpair1]
    // Project columns 8..11 as even and odd pairs.
    ushr v<k1_nh2>.4s, v<k1_napprox2>.4s, #15
    ext v<k1_nprev2>.16b, v<k1_nh1>.16b, v<k1_nh2>.16b, #12
    shl v<k1_neven2>.2d, v<k1_nprev2>.2d, #31
    umlal v<k1_neven2>.2d, v<k1_npar0g1>.2s, v<k1_nb0>.s[0]
    umlal2 v<k1_neven2>.2d, v<k1_nslide1g1>.4s, v<k1_nb0>.s[1]
    umlal2 v<k1_neven2>.2d, v<k1_nslide0g1>.4s, v<k1_nb0>.s[2]
    umlal2 v<k1_neven2>.2d, v<k1_npar1g0>.4s, v<k1_nb0>.s[3]
    umlal2 v<k1_neven2>.2d, v<k1_npar0g0>.4s, v<k1_nb1>.s[0]
    umlal v<k1_neven2>.2d, v<k1_nslide1g1>.2s, v<k1_nb1>.s[1]
    umlal v<k1_neven2>.2d, v<k1_nslide0g1>.2s, v<k1_nb1>.s[2]
    umlal v<k1_neven2>.2d, v<k1_npar1g0>.2s, v<k1_nb1>.s[3]
    umlal v<k1_neven2>.2d, v<k1_npar0g0>.2s, v<k1_nb2>.s[0]
    umlal2 v<k1_neven2>.2d, v<k1_nslide1g0>.4s, v<k1_nb2>.s[1]
    umlal2 v<k1_neven2>.2d, v<k1_nslide0g0>.4s, v<k1_nb2>.s[2]
    shl v<k1_nodd2>.2d, v<k1_nh2>.2d, #31
    umlal v<k1_nodd2>.2d, v<k1_npar1g1>.2s, v<k1_nb0>.s[0]
    umlal v<k1_nodd2>.2d, v<k1_npar0g1>.2s, v<k1_nb0>.s[1]
    umlal2 v<k1_nodd2>.2d, v<k1_nslide1g1>.4s, v<k1_nb0>.s[2]
    umlal2 v<k1_nodd2>.2d, v<k1_nslide0g1>.4s, v<k1_nb0>.s[3]
    umlal2 v<k1_nodd2>.2d, v<k1_npar1g0>.4s, v<k1_nb1>.s[0]
    umlal2 v<k1_nodd2>.2d, v<k1_npar0g0>.4s, v<k1_nb1>.s[1]
    umlal v<k1_nodd2>.2d, v<k1_nslide1g1>.2s, v<k1_nb1>.s[2]
    umlal v<k1_nodd2>.2d, v<k1_nslide0g1>.2s, v<k1_nb1>.s[3]
    umlal v<k1_nodd2>.2d, v<k1_npar1g0>.2s, v<k1_nb2>.s[0]
    umlal v<k1_nodd2>.2d, v<k1_npar0g0>.2s, v<k1_nb2>.s[1]
    umlal2 v<k1_nodd2>.2d, v<k1_nslide1g0>.4s, v<k1_nb2>.s[2]
    umlal2 v<k1_nodd2>.2d, v<k1_nslide0g0>.4s, v<k1_nb2>.s[3]
    ext v<k1_njoined2>.16b, v<k1_nodd1>.16b, v<k1_nodd2>.16b, #12
    stp q<k1_neven2>, q<k1_njoined2>, [x2, #272] // @slothy:writes=[k1_neonpair0]
    ldp x<k1_nc8>, x<k1_nc10>, [x2, #272] // @slothy:reads=[k1_neonpair0]
    ldp x<k1_nc9>, x<k1_nc11>, [x2, #288] // @slothy:reads=[k1_neonpair0]
    adcs x<k1_nproduct4>, x<k1_nc8>, x<k1_nc9>
    adcs x<k1_nproduct5>, x<k1_nc10>, x<k1_nc11>
    ldp x<k1_zn0>, x<k1_zn1>, [x26, #32] // @slothy:reads=[neonconstants]
    mul x<k1_zp2>, x<k1_nproduct4>, x<k1_zn0>
    madd x<k1_zp2>, x<k1_nproduct5>, x<k1_zn1>, x<k1_zp2>
    lsr x<k1_zhi>, x<k1_nproduct4>, #32
    add x<k1_zp2>, x<k1_zp2>, x<k1_zhi>, lsl #31
    add x<k1_zp0>, x<k1_zp0>, x<k1_zp2>
    lsr x<k1_bdtop>, x<k1_nproduct5>, #32
    stp x<k1_nproduct4>, x<k1_zp0>, [x2, #176] // @slothy:writes=[k1_lowpair2]
    ldr q<k1_nrl2>, [x2, #176] // @slothy:reads=[k1_lowpair2]
    umov w<k1_bspill>, v<k1_nodd2>.s[3]
    adc x<k1_bspill>, x<k1_bspill>, xzr
    // The first two high columns use GPRs modulo W. The scalar low carry is still pending.
    ldp w<k1_nsa10>, w<k1_nsa11>, [x2, #40] // @slothy:reads=[forms]
    ldp w<k1_nsb0>, w<k1_nsb1>, [x2, #48] // @slothy:reads=[formd]
    umull x<k1_nrsc0>, w<k1_nsa11>, w<k1_nsb1>
    ldp w<k1_nsb2>, w<k1_nsb3>, [x2, #56] // @slothy:reads=[formd]
    umaddl x<k1_nrsc0>, w<k1_nsa10>, w<k1_nsb2>, x<k1_nrsc0>
    umull x<k1_nrsc1>, w<k1_nsa11>, w<k1_nsb2>
    ldp w<k1_nsa8>, w<k1_nsa9>, [x2, #32] // @slothy:reads=[forms]
    umaddl x<k1_nrsc0>, w<k1_nsa9>, w<k1_nsb3>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa10>, w<k1_nsb3>, x<k1_nrsc1>
    ldp w<k1_nsb4>, w<k1_nsb5>, [x2, #64] // @slothy:reads=[formd]
    umaddl x<k1_nrsc0>, w<k1_nsa8>, w<k1_nsb4>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa9>, w<k1_nsb4>, x<k1_nrsc1>
    ldp w<k1_nsa6>, w<k1_nsa7>, [x2, #24] // @slothy:reads=[forms]
    umaddl x<k1_nrsc0>, w<k1_nsa7>, w<k1_nsb5>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa8>, w<k1_nsb5>, x<k1_nrsc1>
    ldp w<k1_nsb6>, w<k1_nsb7>, [x2, #72] // @slothy:reads=[formd]
    umaddl x<k1_nrsc0>, w<k1_nsa6>, w<k1_nsb6>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa7>, w<k1_nsb6>, x<k1_nrsc1>
    ldp w<k1_nsa4>, w<k1_nsa5>, [x2, #16] // @slothy:reads=[forms]
    umaddl x<k1_nrsc0>, w<k1_nsa5>, w<k1_nsb7>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa6>, w<k1_nsb7>, x<k1_nrsc1>
    ldp w<k1_nsb8>, w<k1_nsb9>, [x2, #80] // @slothy:reads=[formd]
    umaddl x<k1_nrsc0>, w<k1_nsa4>, w<k1_nsb8>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa5>, w<k1_nsb8>, x<k1_nrsc1>
    ldp w<k1_nsa2>, w<k1_nsa3>, [x2, #8] // @slothy:reads=[forms]
    umaddl x<k1_nrsc0>, w<k1_nsa3>, w<k1_nsb9>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa4>, w<k1_nsb9>, x<k1_nrsc1>
    ldp w<k1_nsb10>, w<k1_nsb11>, [x2, #88] // @slothy:reads=[formd]
    umaddl x<k1_nrsc0>, w<k1_nsa2>, w<k1_nsb10>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa3>, w<k1_nsb10>, x<k1_nrsc1>
    ldp w<k1_nsa0>, w<k1_nsa1>, [x2, #0] // @slothy:reads=[forms]
    umaddl x<k1_nrsc0>, w<k1_nsa1>, w<k1_nsb11>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_nsa2>, w<k1_nsb11>, x<k1_nrsc1>
    // C14 and C15 share one consecutive two-lane view.
    ext v<k1_yc2>.16b, v<k1_na2>.16b, v<k1_nzero>.16b, #4
    umull2 v<k1_apair>.2d, v<k1_yc2>.4s, v<k1_nb0>.s[3]
    umlal2 v<k1_apair>.2d, v<k1_na2>.4s, v<k1_nb1>.s[0]
    umlal v<k1_apair>.2d, v<k1_yc2>.2s, v<k1_nb1>.s[1]
    umlal v<k1_apair>.2d, v<k1_na2>.2s, v<k1_nb1>.s[2]
    ext v<k1_yc1>.16b, v<k1_na1>.16b, v<k1_na2>.16b, #4
    umlal2 v<k1_apair>.2d, v<k1_yc1>.4s, v<k1_nb1>.s[3]
    umlal2 v<k1_apair>.2d, v<k1_na1>.4s, v<k1_nb2>.s[0]
    umlal v<k1_apair>.2d, v<k1_yc1>.2s, v<k1_nb2>.s[1]
    umlal v<k1_apair>.2d, v<k1_na1>.2s, v<k1_nb2>.s[2]
    ext v<k1_yc0>.16b, v<k1_na0>.16b, v<k1_na1>.16b, #4
    umlal2 v<k1_apair>.2d, v<k1_yc0>.4s, v<k1_nb2>.s[3]
    // Accumulate raw high columns 16..19 modulo W.
    ext v<k1_nslide1g2>.16b, v<k1_npar1g1>.16b, v<k1_nzero>.16b, #4
    umull v<k1_nre1a0>.2d, v<k1_nslide1g2>.2s, v<k1_nb1>.s[1]
    ext v<k1_nslide0g2>.16b, v<k1_npar0g1>.16b, v<k1_nzero>.16b, #4
    umlal v<k1_nre1a0>.2d, v<k1_nslide0g2>.2s, v<k1_nb1>.s[2]
    umlal v<k1_nre1a0>.2d, v<k1_npar1g1>.2s, v<k1_nb1>.s[3]
    umlal v<k1_nre1a0>.2d, v<k1_npar0g1>.2s, v<k1_nb2>.s[0]
    umlal2 v<k1_nre1a0>.2d, v<k1_nslide1g1>.4s, v<k1_nb2>.s[1]
    umlal2 v<k1_nre1a0>.2d, v<k1_nslide0g1>.4s, v<k1_nb2>.s[2]
    umlal2 v<k1_nre1a0>.2d, v<k1_npar1g0>.4s, v<k1_nb2>.s[3]
    umull v<k1_nro1a0>.2d, v<k1_nslide1g2>.2s, v<k1_nb1>.s[2]
    umlal v<k1_nro1a0>.2d, v<k1_nslide0g2>.2s, v<k1_nb1>.s[3]
    umlal v<k1_nro1a0>.2d, v<k1_npar1g1>.2s, v<k1_nb2>.s[0]
    umlal v<k1_nro1a0>.2d, v<k1_npar0g1>.2s, v<k1_nb2>.s[1]
    umlal2 v<k1_nro1a0>.2d, v<k1_nslide1g1>.4s, v<k1_nb2>.s[2]
    umlal2 v<k1_nro1a0>.2d, v<k1_nslide0g1>.4s, v<k1_nb2>.s[3]
    // Accumulate raw high columns 20..23 modulo W.
    umull v<k1_nre2a0>.2d, v<k1_nslide1g2>.2s, v<k1_nb2>.s[1]
    umlal v<k1_nre2a0>.2d, v<k1_nslide0g2>.2s, v<k1_nb2>.s[2]
    umlal v<k1_nre2a0>.2d, v<k1_npar1g1>.2s, v<k1_nb2>.s[3]
    umull v<k1_nro2a0>.2d, v<k1_nslide1g2>.2s, v<k1_nb2>.s[2]
    umlal v<k1_nro2a0>.2d, v<k1_nslide0g2>.2s, v<k1_nb2>.s[3]
    add x<k1_nrsc0>, x<k1_nrsc0>, x<k1_bspill>
    umov w<k1_aprev>, v<k1_nh2>.s[3]
    add x<k1_nrsc0>, x<k1_nrsc0>, x<k1_aprev>, lsl #31
    zip1 v<k1_atop>.2d, v<k1_nre2a0>.2d, v<k1_nro2a0>.2d
    umov x<k1_atopword>, v<k1_nre2a0>.d[1]
    // H1,H2,H3,H12 remain in scalar registers through the final pack.
    ldp w<k1_ma>, w<k1_mb>, [x2, #144] // @slothy:reads=[k1_lowpair0]
    ldp w<k1_mn>, w<k1_mm>, [x26, #48] // @slothy:reads=[neonconstants]
    umull x<k1_braw>, w<k1_ma>, w<k1_mn>
    umaddl x<k1_braw>, w<k1_mb>, w<k1_mm>, x<k1_braw>
    ldp w<k1_mu0>, w<k1_mu1>, [x26, #96] // @slothy:reads=[neonconstants]
    umaddl x<k1_atopword>, w<k1_mb>, w<k1_mu0>, x<k1_atopword>
    ldp w<k1_mn>, w<k1_mm>, [x26, #128] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_ma>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_ma>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_mn>, w<k1_mm>, [x26, #136] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_mb>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_mb>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_ma>, w<k1_mb>, [x2, #152] // @slothy:reads=[k1_lowpair0]
    ldp w<k1_mn>, w<k1_mm>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<k1_braw>, w<k1_ma>, w<k1_mn>, x<k1_braw>
    umaddl x<k1_braw>, w<k1_mb>, w<k1_mm>, x<k1_braw>
    umaddl x<k1_atopword>, w<k1_mb>, w<k1_mu1>, x<k1_atopword>
    ldp w<k1_mn>, w<k1_mm>, [x26, #144] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_ma>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_ma>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_mn>, w<k1_mm>, [x26, #152] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_mb>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_mb>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_ma>, w<k1_mb>, [x2, #160] // @slothy:reads=[k1_lowpair1]
    ldp w<k1_mn>, w<k1_mm>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<k1_braw>, w<k1_ma>, w<k1_mn>, x<k1_braw>
    umaddl x<k1_braw>, w<k1_mb>, w<k1_mm>, x<k1_braw>
    ldp w<k1_mu0>, w<k1_mu1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<k1_atopword>, w<k1_mb>, w<k1_mu0>, x<k1_atopword>
    ldp w<k1_mn>, w<k1_mm>, [x26, #160] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_ma>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_ma>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_mn>, w<k1_mm>, [x26, #168] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_mb>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_mb>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_ma>, w<k1_mb>, [x2, #168] // @slothy:reads=[k1_lowpair1]
    ldp w<k1_mn>, w<k1_mm>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<k1_braw>, w<k1_ma>, w<k1_mn>, x<k1_braw>
    umaddl x<k1_braw>, w<k1_mb>, w<k1_mm>, x<k1_braw>
    umaddl x<k1_atopword>, w<k1_mb>, w<k1_mu1>, x<k1_atopword>
    ldp w<k1_mn>, w<k1_mm>, [x26, #176] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_ma>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_ma>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_mn>, w<k1_mm>, [x26, #184] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_mb>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_mb>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_ma>, w<k1_mb>, [x2, #176] // @slothy:reads=[k1_lowpair2]
    ldp w<k1_mn>, w<k1_mm>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<k1_braw>, w<k1_ma>, w<k1_mn>, x<k1_braw>
    umaddl x<k1_braw>, w<k1_mb>, w<k1_mm>, x<k1_braw>
    ldp w<k1_mu0>, w<k1_mu1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<k1_atopword>, w<k1_mb>, w<k1_mu0>, x<k1_atopword>
    ldp w<k1_mn>, w<k1_mm>, [x26, #192] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_ma>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_ma>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_mn>, w<k1_mm>, [x26, #200] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_mb>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_mb>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_ma>, w<k1_mb>, [x2, #184] // @slothy:reads=[k1_lowpair2]
    ldp w<k1_mn>, w<k1_mm>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<k1_braw>, w<k1_ma>, w<k1_mn>, x<k1_braw>
    umaddl x<k1_braw>, w<k1_mb>, w<k1_mm>, x<k1_braw>
    umaddl x<k1_atopword>, w<k1_mb>, w<k1_mu1>, x<k1_atopword>
    ldp w<k1_mn>, w<k1_mm>, [x26, #208] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_ma>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_ma>, w<k1_mm>, x<k1_nrsc1>
    ldp w<k1_mn>, w<k1_mm>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<k1_nrsc0>, w<k1_mb>, w<k1_mn>, x<k1_nrsc0>
    umaddl x<k1_nrsc1>, w<k1_mb>, w<k1_mm>, x<k1_nrsc1>
    zip1 v<k1_napprox5>.2d, v<k1_napprox5>.2d, v<k1_nzero>.2d
    uzp2 v<k1_bh>.8h, v<k1_nrl0>.8h, v<k1_nrl1>.8h
    uzp2 v<k1_bhi>.8h, v<k1_nrl2>.8h, v<k1_nrl2>.8h
    uzp2 v<k1_bbytes>.16b, v<k1_bh>.16b, v<k1_bhi>.16b
    ldp q<k1_nrk37>, q<k1_nrk38>, [x26, #592] // @slothy:reads=[neonconstants]
    ldr q<k1_nrk39>, [x26, #624] // @slothy:reads=[neonconstants]
    udot v<k1_napprox3>.4s, v<k1_nrk37>.16b, v<k1_bbytes>.4b[0]
    udot v<k1_napprox4>.4s, v<k1_nrk38>.16b, v<k1_bbytes>.4b[0]
    udot v<k1_napprox5>.4s, v<k1_nrk39>.16b, v<k1_bbytes>.4b[0]
    ldp q<k1_nrk40>, q<k1_nrk41>, [x26, #640] // @slothy:reads=[neonconstants]
    ldr q<k1_nrk42>, [x26, #672] // @slothy:reads=[neonconstants]
    udot v<k1_napprox3>.4s, v<k1_nrk40>.16b, v<k1_bbytes>.4b[1]
    udot v<k1_napprox4>.4s, v<k1_nrk41>.16b, v<k1_bbytes>.4b[1]
    udot v<k1_napprox5>.4s, v<k1_nrk42>.16b, v<k1_bbytes>.4b[1]
    ldp q<k1_nrk43>, q<k1_nrk44>, [x26, #688] // @slothy:reads=[neonconstants]
    ldr q<k1_nrk45>, [x26, #720] // @slothy:reads=[neonconstants]
    udot v<k1_napprox3>.4s, v<k1_nrk43>.16b, v<k1_bbytes>.4b[2]
    udot v<k1_napprox4>.4s, v<k1_nrk44>.16b, v<k1_bbytes>.4b[2]
    udot v<k1_napprox5>.4s, v<k1_nrk45>.16b, v<k1_bbytes>.4b[2]
    ldp q<k1_nrk14>, q<k1_nrk15>, [x26, #224] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk16>, q<k1_nrk17>, [x26, #256] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk18>, q<k1_nrk19>, [x26, #288] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk20>, q<k1_nrk21>, [x26, #320] // @slothy:reads=[neonconstants]
    umlal v<k1_apair>.2d, v<k1_nrk14>.2s, v<k1_nrl0>.s[0]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk14>.4s, v<k1_nrl0>.s[0]
    umlal v<k1_nro1a0>.2d, v<k1_nrk15>.2s, v<k1_nrl0>.s[0]
    umlal2 v<k1_atop>.2d, v<k1_nrk15>.4s, v<k1_nrl0>.s[0]
    umlal v<k1_apair>.2d, v<k1_nrk16>.2s, v<k1_nrl0>.s[1]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk16>.4s, v<k1_nrl0>.s[1]
    umlal v<k1_nro1a0>.2d, v<k1_nrk17>.2s, v<k1_nrl0>.s[1]
    umlal2 v<k1_atop>.2d, v<k1_nrk17>.4s, v<k1_nrl0>.s[1]
    umlal v<k1_apair>.2d, v<k1_nrk18>.2s, v<k1_nrl0>.s[2]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk18>.4s, v<k1_nrl0>.s[2]
    umlal v<k1_nro1a0>.2d, v<k1_nrk19>.2s, v<k1_nrl0>.s[2]
    umlal2 v<k1_atop>.2d, v<k1_nrk19>.4s, v<k1_nrl0>.s[2]
    umlal v<k1_apair>.2d, v<k1_nrk20>.2s, v<k1_nrl0>.s[3]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk20>.4s, v<k1_nrl0>.s[3]
    umlal2 v<k1_nro1a0>.2d, v<k1_nrk18>.4s, v<k1_nrl0>.s[3]
    umlal v<k1_atop>.2d, v<k1_nrk21>.2s, v<k1_nrl0>.s[3]
    ldp q<k1_nrk22>, q<k1_nrk23>, [x26, #352] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk24>, q<k1_nrk25>, [x26, #384] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk26>, q<k1_nrk27>, [x26, #416] // @slothy:reads=[neonconstants]
    ldr q<k1_nrk28>, [x26, #448] // @slothy:reads=[neonconstants]
    umlal v<k1_apair>.2d, v<k1_nrk22>.2s, v<k1_nrl1>.s[0]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk22>.4s, v<k1_nrl1>.s[0]
    umlal v<k1_nro1a0>.2d, v<k1_nrk23>.2s, v<k1_nrl1>.s[0]
    umlal2 v<k1_atop>.2d, v<k1_nrk23>.4s, v<k1_nrl1>.s[0]
    umlal v<k1_apair>.2d, v<k1_nrk24>.2s, v<k1_nrl1>.s[1]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk24>.4s, v<k1_nrl1>.s[1]
    umlal2 v<k1_nro1a0>.2d, v<k1_nrk22>.4s, v<k1_nrl1>.s[1]
    umlal v<k1_atop>.2d, v<k1_nrk25>.2s, v<k1_nrl1>.s[1]
    umlal2 v<k1_apair>.2d, v<k1_nrk25>.4s, v<k1_nrl1>.s[2]
    umlal v<k1_nre1a0>.2d, v<k1_nrk26>.2s, v<k1_nrl1>.s[2]
    umlal2 v<k1_nro1a0>.2d, v<k1_nrk26>.4s, v<k1_nrl1>.s[2]
    umlal v<k1_atop>.2d, v<k1_nrk27>.2s, v<k1_nrl1>.s[2]
    umlal2 v<k1_apair>.2d, v<k1_nrk27>.4s, v<k1_nrl1>.s[3]
    umlal v<k1_nre1a0>.2d, v<k1_nrk28>.2s, v<k1_nrl1>.s[3]
    umlal v<k1_nro1a0>.2d, v<k1_nrk26>.2s, v<k1_nrl1>.s[3]
    umlal2 v<k1_atop>.2d, v<k1_nrk28>.4s, v<k1_nrl1>.s[3]
    ldp q<k1_nrk29>, q<k1_nrk30>, [x26, #464] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk31>, q<k1_nrk32>, [x26, #496] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk33>, q<k1_nrk34>, [x26, #528] // @slothy:reads=[neonconstants]
    ldp q<k1_nrk35>, q<k1_nrk36>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<k1_apair>.2d, v<k1_nrk29>.2s, v<k1_nrl2>.s[0]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk29>.4s, v<k1_nrl2>.s[0]
    umlal v<k1_nro1a0>.2d, v<k1_nrk30>.2s, v<k1_nrl2>.s[0]
    umlal2 v<k1_atop>.2d, v<k1_nrk30>.4s, v<k1_nrl2>.s[0]
    umlal v<k1_apair>.2d, v<k1_nrk31>.2s, v<k1_nrl2>.s[1]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk31>.4s, v<k1_nrl2>.s[1]
    umlal v<k1_nro1a0>.2d, v<k1_nrk32>.2s, v<k1_nrl2>.s[1]
    umlal2 v<k1_atop>.2d, v<k1_nrk32>.4s, v<k1_nrl2>.s[1]
    umlal v<k1_apair>.2d, v<k1_nrk33>.2s, v<k1_nrl2>.s[2]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk33>.4s, v<k1_nrl2>.s[2]
    umlal v<k1_nro1a0>.2d, v<k1_nrk34>.2s, v<k1_nrl2>.s[2]
    umlal2 v<k1_atop>.2d, v<k1_nrk34>.4s, v<k1_nrl2>.s[2]
    umlal v<k1_apair>.2d, v<k1_nrk35>.2s, v<k1_nrl2>.s[3]
    umlal2 v<k1_nre1a0>.2d, v<k1_nrk35>.4s, v<k1_nrl2>.s[3]
    umlal2 v<k1_nro1a0>.2d, v<k1_nrk33>.4s, v<k1_nrl2>.s[3]
    umlal v<k1_atop>.2d, v<k1_nrk36>.2s, v<k1_nrl2>.s[3]
    ushr v<k1_ah0>.4s, v<k1_napprox3>.4s, #15
    ushr v<k1_ah1>.4s, v<k1_napprox4>.4s, #15
    ushr v<k1_ah2>.4s, v<k1_napprox5>.4s, #15
    // The missing H0 fraction is below 0.563. Recover the exact carry by ceiling.
    umov x<k1_ahlo>, v<k1_ah2>.d[1]
    add x<k1_braw>, x<k1_braw>, x<k1_bdtop>
    add x<k1_low>, x<k1_braw>, x<k1_ahlo>, lsl #31
    mov x<k1_mask>, #4294967295
    add x<k1_low>, x<k1_low>, x<k1_mask>
    add x<k1_nrsc0>, x<k1_nrsc0>, x<k1_low>, lsr #32
    umov x<k1_ahg0>, v<k1_ah0>.d[0]
    umov x<k1_ahg1>, v<k1_ah0>.d[1]
    extr x<k1_ahd0>, x<k1_ahg0>, x<k1_ahlo>, #32
    extr x<k1_ahd2>, x<k1_ahg1>, x<k1_ahg0>, #32
    add x<k1_nrsc0>, x<k1_nrsc0>, x<k1_ahd0>, lsl #31
    add x<k1_nrsc1>, x<k1_nrsc1>, x<k1_ahg0>, lsl #31
    ext v<k1_apast>.16b, v<k1_ah0>.16b, v<k1_ah1>.16b, #12
    shl v<k1_aes>.2d, v<k1_apast>.2d, #31
    shl v<k1_aos>.2d, v<k1_ah1>.2d, #31
    add v<k1_nre1a0>.2d, v<k1_nre1a0>.2d, v<k1_aes>.2d
    add v<k1_nro1a0>.2d, v<k1_nro1a0>.2d, v<k1_aos>.2d
    ext v<k1_atprev>.16b, v<k1_ah1>.16b, v<k1_ah2>.16b, #12
    zip1 v<k1_atadj>.2d, v<k1_atprev>.2d, v<k1_ah2>.2d
    shl v<k1_atadj>.2d, v<k1_atadj>.2d, #31
    add v<k1_atop>.2d, v<k1_atop>.2d, v<k1_atadj>.2d
    umov w<k1_atcarry>, v<k1_ah2>.s[1]
    add x<k1_atopword>, x<k1_atopword>, x<k1_atcarry>, lsl #31
    str q<k1_apair>, [x2, #192] // @slothy:writes=[k1_apair0]
    ldp x<k1_a2>, x<k1_a3>, [x2, #192] // @slothy:reads=[k1_apair0]
    add x<k1_a2>, x<k1_a2>, x<k1_ahd2>, lsl #31
    add x<k1_a3>, x<k1_a3>, x<k1_ahg1>, lsl #31
    str q<k1_nre1a0>, [x2, #224] // @slothy:writes=[k1_apair2]
    ldp x<k1_a4>, x<k1_a6>, [x2, #224] // @slothy:reads=[k1_apair2]
    str q<k1_nro1a0>, [x2, #240] // @slothy:writes=[k1_apair3]
    ldp x<k1_a5>, x<k1_a7>, [x2, #240] // @slothy:reads=[k1_apair3]
    str q<k1_atop>, [x2, #256] // @slothy:writes=[k1_apair4]
    ldp x<k1_a8>, x<k1_a9>, [x2, #256] // @slothy:reads=[k1_apair4]
    lsl x<k1_ashift>, x<k1_nrsc1>, #32
    adds x<k1_nrword0>, x<k1_nrsc0>, x<k1_ashift>
    extr x<k1_ashift>, x<k1_a3>, x<k1_nrsc1>, #32
    adcs x<k1_nrword1>, x<k1_a2>, x<k1_ashift>
    extr x<k1_ashift>, x<k1_a5>, x<k1_a3>, #32
    adcs x<k1_nrword2>, x<k1_a4>, x<k1_ashift>
    extr x<k1_ashift>, x<k1_a7>, x<k1_a5>, #32
    adcs x<k1_nrword3>, x<k1_a6>, x<k1_ashift>
    extr x<k1_ashift>, x<k1_a9>, x<k1_a7>, #32
    adcs x<k1_nrword4>, x<k1_a8>, x<k1_ashift>
    lsr x<k1_ashift>, x<k1_a9>, #32
    adc x<k1_nrword5>, x<k1_atopword>, x<k1_ashift>
    // Conditionally subtract 1*p.
    subs x<k1_nrdiff0>, x<k1_nrword0>, x19
    sbcs x<k1_nrdiff1>, x<k1_nrword1>, x20
    sbcs x<k1_nrdiff2>, x<k1_nrword2>, x21
    sbcs x<k1_nrdiff3>, x<k1_nrword3>, x22
    sbcs x<k1_nrdiff4>, x<k1_nrword4>, x23
    sbcs x<k1_nrdiff5>, x<k1_nrword5>, x24
    csel x<k1_nrword0>, x<k1_nrdiff0>, x<k1_nrword0>, cs
    csel x<k1_nrword1>, x<k1_nrdiff1>, x<k1_nrword1>, cs
    csel x<k1_nrword2>, x<k1_nrdiff2>, x<k1_nrword2>, cs
    csel x<k1_nrword3>, x<k1_nrdiff3>, x<k1_nrword3>, cs
    csel x<k1_nrword4>, x<k1_nrdiff4>, x<k1_nrword4>, cs
    csel x<k1_nrword5>, x<k1_nrdiff5>, x<k1_nrword5>, cs
    stp x<k1_nrword0>, x<k1_nrword1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<k1_nrword2>, x<k1_nrword3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<k1_nrword4>, x<k1_nrword5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:
    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #656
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
