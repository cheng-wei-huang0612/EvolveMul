// @id: gf_bls12_m0xd201000000010000_fp_montsqr__2
// @tags: bls12-381, fp, montsqr, ucano-ucano, fused
// @parent: __0
// @note: Carry only the low six limbs. Reuse projected upper columns inside the residue matrix.
// @frame-bytes: 320

// x0 = out, x1 = a. Canonical Montgomery residues, R = 2^384.
// The combined high projection leaves every corrected column below 2^64.
// Preserve x19-x26 and d8-d15 in the first 128 bytes, then use fixed local scratch.
.text
.p2align 4
.global febls12_m0xd201000000010000_montsqr
.type febls12_m0xd201000000010000_montsqr, %function
febls12_m0xd201000000010000_montsqr:
    sub sp, sp, #320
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
    // X = L + T M + T^2 H, T = 2^128. Project just the middle 16 columns.
    // Input X < 4p. Thus H < T/2.
    ldp x<block_lo>, x<block_hi>, [x1, #0] // @slothy:reads=[field_buffers]
    mul x<diag0>, x<block_lo>, x<block_lo>
    umulh x<diag1>, x<block_lo>, x<block_lo>
    mul x<diag2>, x<block_hi>, x<block_hi>
    umulh x<diag3>, x<block_hi>, x<block_hi>
    mul x<cl>, x<block_lo>, x<block_hi>
    umulh x<ch>, x<block_lo>, x<block_hi>
    adds x<diag1>, x<diag1>, x<cl>
    adcs x<diag2>, x<diag2>, x<ch>
    adc x<diag3>, x<diag3>, xzr
    adds x<diag1>, x<diag1>, x<cl>
    adcs x<diag2>, x<diag2>, x<ch>
    adc x<diag3>, x<diag3>, xzr
    stp x<diag0>, x<diag1>, [sp, #128] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[lowpair0]
    // For h = floor(top-byte convolution / 2^15), use
    // P[k] = C[k] - h[k]*W/2 + h[k-1]*S/2 modulo W.
    movi v<nzero>.16b, #0
    ldp q<sq0>, q<sq1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<sq2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<sqhi0>.8h, v<sq0>.8h, v<sq1>.8h
    uzp2 v<sqhi1>.8h, v<sq2>.8h, v<nzero>.8h
    uzp2 v<sqtop>.16b, v<sqhi0>.16b, v<sqhi1>.16b
    ldr q<mpick0>, .Lbls_neon_pick0
    tbl v<mplot0>.16b, {v<sqtop>.16b}, v<mpick0>.16b
    ldr q<mpick1>, .Lbls_neon_pick1
    tbl v<mplot1>.16b, {v<sqtop>.16b}, v<mpick1>.16b
    ldr q<mpick2>, .Lbls_neon_pick2
    tbl v<mplot2>.16b, {v<sqtop>.16b}, v<mpick2>.16b
    ldr q<mpick3>, .Lbls_neon_pick3
    tbl v<mplot3>.16b, {v<sqtop>.16b}, v<mpick3>.16b
    movi v<mapprox0>.16b, #0
    udot v<mapprox0>.4s, v<mplot0>.16b, v<sqtop>.4b[1]
    ushr v<mh0>.4s, v<mapprox0>.4s, #14
    movi v<mapprox1>.16b, #0
    udot v<mapprox1>.4s, v<mplot2>.16b, v<sqtop>.4b[0]
    udot v<mapprox1>.4s, v<mplot1>.16b, v<sqtop>.4b[1]
    udot v<mapprox1>.4s, v<mplot0>.16b, v<sqtop>.4b[2]
    ushr v<mh1>.4s, v<mapprox1>.4s, #15
    movi v<napprox3>.16b, #0
    udot v<napprox3>.4s, v<mplot3>.16b, v<sqtop>.4b[0]
    udot v<napprox3>.4s, v<mplot2>.16b, v<sqtop>.4b[1]
    udot v<napprox3>.4s, v<mplot1>.16b, v<sqtop>.4b[2]
    // Fold the upper eight raw column dots into REDC.
    movi v<mapprox3>.16b, #0
    udot v<mapprox3>.4s, v<mplot3>.16b, v<sqtop>.4b[1]
    add v<napprox4>.4s, v<mapprox3>.4s, v<mapprox3>.4s
    uzp1 v<me>.4s, v<sq0>.4s, v<sq1>.4s
    uzp1 v<mf>.4s, v<sq1>.4s, v<sq2>.4s
    ext v<mep>.16b, v<me>.16b, v<nzero>.16b, #4
    ext v<mfm>.16b, v<nzero>.16b, v<mf>.16b, #12
    uzp2 v<mo>.4s, v<sq0>.4s, v<sq1>.4s
    uzp2 v<mg>.4s, v<sq1>.4s, v<sq2>.4s
    ext v<mop>.16b, v<mo>.16b, v<nzero>.16b, #4
    ext v<mgm>.16b, v<nzero>.16b, v<mg>.16b, #12
    ext v<mprior0>.16b, v<nzero>.16b, v<mh0>.16b, #12
    shl v<ms00>.2d, v<mprior0>.2d, #30
    umull v<mfree00>.2d, v<mf>.2s, v<sq0>.s[0]
    umlal v<mfree00>.2d, v<mgm>.2s, v<sq0>.s[1]
    umlal v<mfree00>.2d, v<mfm>.2s, v<sq0>.s[2]
    add v<ms00>.2d, v<ms00>.2d, v<mfree00>.2d
    shl v<ms00>.2d, v<ms00>.2d, #1
    shl v<ms01>.2d, v<mh0>.2d, #30
    umull v<mfree01>.2d, v<mg>.2s, v<sq0>.s[0]
    umlal v<mfree01>.2d, v<mf>.2s, v<sq0>.s[1]
    umlal v<mfree01>.2d, v<mgm>.2s, v<sq0>.s[2]
    umlal v<mfree01>.2d, v<mfm>.2s, v<sq0>.s[3]
    add v<ms01>.2d, v<ms01>.2d, v<mfree01>.2d
    shl v<ms01>.2d, v<ms01>.2d, #1
    ext v<mjoin0>.16b, v<nzero>.16b, v<ms01>.16b, #12
    stp q<ms00>, q<mjoin0>, [sp, #256] // @slothy:writes=[sqpair0]
    ext v<mprior1>.16b, v<mh0>.16b, v<mh1>.16b, #12
    shl v<ms10>.2d, v<mprior1>.2d, #30
    umull2 v<mfree10>.2d, v<mf>.4s, v<sq0>.s[0]
    umlal2 v<mfree10>.2d, v<mgm>.4s, v<sq0>.s[1]
    umlal2 v<mfree10>.2d, v<mfm>.4s, v<sq0>.s[2]
    umlal v<mfree10>.2d, v<mg>.2s, v<sq0>.s[3]
    umlal v<mfree10>.2d, v<mfm>.2s, v<sq1>.s[2]
    add v<ms10>.2d, v<ms10>.2d, v<mfree10>.2d
    shl v<ms10>.2d, v<ms10>.2d, #1
    umlal v<ms10>.2d, v<sq1>.2s, v<sq1>.2s
    shl v<ms11>.2d, v<mh1>.2d, #30
    umull2 v<mfree11>.2d, v<mg>.4s, v<sq0>.s[0]
    umlal2 v<mfree11>.2d, v<mf>.4s, v<sq0>.s[1]
    umlal2 v<mfree11>.2d, v<mgm>.4s, v<sq0>.s[2]
    umlal2 v<mfree11>.2d, v<mfm>.4s, v<sq0>.s[3]
    umlal v<mfree11>.2d, v<mg>.2s, v<sq1>.s[0]
    umlal v<mfree11>.2d, v<mgm>.2s, v<sq1>.s[2]
    add v<ms11>.2d, v<ms11>.2d, v<mfree11>.2d
    shl v<ms11>.2d, v<ms11>.2d, #1
    ext v<mjoin1>.16b, v<ms01>.16b, v<ms11>.16b, #12
    stp q<ms10>, q<mjoin1>, [sp, #288] // @slothy:writes=[sqpair1]
    ldp x<ec0>, x<ec1>, [sp, #256] // @slothy:reads=[sqpair0]
    ldp x<ec2>, x<ec3>, [sp, #288] // @slothy:reads=[sqpair1]
    adds x<ec0>, x<ec0>, x<diag2>
    adcs x<ec1>, x<ec1>, x<diag3>
    adc x<ec2>, x<ec2>, xzr
    ldp x<oc0>, x<oc1>, [sp, #272] // @slothy:reads=[sqpair0]
    adds x<lo0>, x<ec0>, x<oc0>
    adcs x<lo1>, x<ec1>, x<oc1>
    stp x<lo0>, x<lo1>, [sp, #144] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp x<oc2>, x<oc3>, [sp, #304] // @slothy:reads=[sqpair1]
    adcs x<lo2>, x<ec2>, x<oc2>
    adcs x<lo3>, x<ec3>, x<oc3>
    stp x<lo2>, x<lo3>, [sp, #160] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[lowpair2]
    // Keep C[8..15] unnormalized and seed the matrix accumulators.
    umull2 v<ae0>.2d, v<me>.4s, v<sq2>.s[0]
    umlal v<ae0>.2d, v<mop>.2s, v<sq2>.s[1]
    umlal v<ae0>.2d, v<mep>.2s, v<sq2>.s[2]
    umlal v<ae0>.2d, v<mo>.2s, v<sq2>.s[3]
    umlal2 v<ae0>.2d, v<mop>.4s, v<sq1>.s[1]
    shl v<ae0>.2d, v<ae0>.2d, #1
    umlal2 v<ae0>.2d, v<sq1>.4s, v<sq1>.4s
    umull2 v<ao0>.2d, v<mo>.4s, v<sq2>.s[0]
    umlal2 v<ao0>.2d, v<me>.4s, v<sq2>.s[1]
    umlal v<ao0>.2d, v<mop>.2s, v<sq2>.s[2]
    umlal v<ao0>.2d, v<mep>.2s, v<sq2>.s[3]
    umlal2 v<ao0>.2d, v<mep>.4s, v<sq1>.s[3]
    shl v<ao0>.2d, v<ao0>.2d, #1
    umull2 v<nre1a0>.2d, v<mop>.4s, v<sq2>.s[1]
    umlal2 v<nre1a0>.2d, v<mep>.4s, v<sq2>.s[2]
    umlal2 v<nre1a0>.2d, v<mo>.4s, v<sq2>.s[3]
    shl v<nre1a0>.2d, v<nre1a0>.2d, #1
    umull2 v<nro1a0>.2d, v<mop>.4s, v<sq2>.s[2]
    umlal2 v<nro1a0>.2d, v<mep>.4s, v<sq2>.s[3]
    shl v<nro1a0>.2d, v<nro1a0>.2d, #1
    // Carry (P7>>32) + c + h7*S/2 over the 384-bit boundary.
    umov w<foldspill>, v<ms11>.s[3]
    adc x<nrsc0>, x<foldspill>, xzr
    umov w<aprev>, v<mh1>.s[3]
    add x<nrsc0>, x<nrsc0>, x<aprev>, lsl #31
    movi v<napprox5>.16b, #0
    ldr x<ainverse>, [x26, #80] // @slothy:reads=[neonconstants]
    ldp w<al0>, w<al1>, [sp, #168] // @slothy:reads=[lowpair2]
    // L = x10 + S*x11 + sum_{i<10} x_i*(S^(i-10) mod p).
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
    ldp w<ax0>, w<ax1>, [sp, #152] // @slothy:reads=[lowpair1]
    ldp w<ac0>, w<ac1>, [x26, #48] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    ldp w<ax0>, w<ax1>, [sp, #160] // @slothy:reads=[lowpair2]
    ldp w<ac0>, w<ac1>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax0>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax0>, w<ac1>, x<al1>
    ldp w<ac0>, w<ac1>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<al0>, w<ax1>, w<ac0>, x<al0>
    umaddl x<al1>, w<ax1>, w<ac1>, x<al1>
    // One 64-bit Montgomery cancellation instead of a large quotient.
    add x<alow>, x<al0>, x<al1>, lsl #32
    mul x<az>, x<alow>, x<ainverse>
    dup v<azv>.2d, x<az>
    lsr x<azh>, x<az>, #32
    ldp q<nrk6>, q<nrk7>, [x26, #96] // @slothy:reads=[neonconstants]
    umlal v<ae0>.2d, v<nrk6>.2s, v<nrl0>.s[0]
    umlal2 v<ao0>.2d, v<nrk6>.4s, v<nrl0>.s[0]
    ldr q<nrk30>, [x26, #480] // @slothy:reads=[neonconstants]
    umull v<atop>.2d, v<nrk30>.2s, v<nrl0>.s[0]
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
    umull x<atopword>, w<azh>, w<ap11>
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
    str q<nre1a0>, [sp, #208] // @slothy:writes=[apair2]
    ldp x<a4>, x<a6>, [sp, #208] // @slothy:reads=[apair2]
    str q<nro1a0>, [sp, #224] // @slothy:writes=[apair3]
    ldp x<a5>, x<a7>, [sp, #224] // @slothy:reads=[apair3]
    str q<atop>, [sp, #240] // @slothy:writes=[apair4]
    ldp x<a8>, x<a9>, [sp, #240] // @slothy:reads=[apair4]
    lsl x<ashift>, x<a1>, #32
    adds x<nrword0>, x<nrsc0>, x<ashift>
    extr x<ashift>, x<a3>, x<a1>, #32
    adcs x<nrword1>, x<a2>, x<ashift>
    extr x<ashift>, x<a5>, x<a3>, #32
    adcs x<nrword2>, x<a4>, x<ashift>
    extr x<ashift>, x<a7>, x<a5>, #32
    adcs x<nrword3>, x<a6>, x<ashift>
    extr x<ashift>, x<a9>, x<a7>, #32
    adcs x<nrword4>, x<a8>, x<ashift>
    lsr x<ashift>, x<a9>, #32
    adc x<nrword5>, x<atopword>, x<ashift>
    // Add T*H^2 after packing. Neither the cancellation nor its dots need it.
    ldp x<block_lo>, x<block_hi>, [x1, #32] // @slothy:reads=[field_buffers]
    mul x<diag8>, x<block_lo>, x<block_lo>
    umulh x<diag9>, x<block_lo>, x<block_lo>
    mul x<diag10>, x<block_hi>, x<block_hi>
    umulh x<diag11>, x<block_hi>, x<block_hi>
    add x<block_hi>, x<block_hi>, x<block_hi>
    mul x<cl>, x<block_lo>, x<block_hi>
    umulh x<ch>, x<block_lo>, x<block_hi>
    adds x<diag9>, x<diag9>, x<cl>
    adcs x<diag10>, x<diag10>, x<ch>
    adc x<diag11>, x<diag11>, xzr
    adds x<nrword2>, x<nrword2>, x<diag8>
    adcs x<nrword3>, x<nrword3>, x<diag9>
    adcs x<nrword4>, x<nrword4>, x<diag10>
    adc x<nrword5>, x<nrword5>, x<diag11>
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
    add sp, sp, #320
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
