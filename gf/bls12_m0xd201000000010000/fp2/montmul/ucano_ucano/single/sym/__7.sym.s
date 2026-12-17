// @id: gf_bls12_m0xd201000000010000_fp2_montmul__7
// @tags: bls12-381, fp2, montmul, ucano-ucano, fused
// @parent: __0
// @note: Two independent sum-of-products, each with one carry projection and one REDC.
// @frame-bytes: 480

// u^2=-1, R=2^384. Inputs are canonical pairs (a,b) and (c,d).
// Lift ac-bd to ac+(p-b)d and keep ad+bc. Both are below 2p^2.
// The first result stays on the stack through the last input read.
.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montmul
.type febls12_m0xd201000000010000_fp2_montmul, %function
febls12_m0xd201000000010000_fp2_montmul:
    sub sp, sp, #480
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    stp x27, x28, [sp, #416]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    adrp x26, .Lbls_neonred
    add x26, x26, :lo12:.Lbls_neonred
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    mov x27, x0

    // Real coefficient.
    add x0, sp, #432
slothy_zone0_begin:
    // Compute p-b once in a fixed private slot. Here b<=p.
    ldp x<fblo>, x<fbhi>, [x2, #48] // @slothy:reads=[field_buffers]
    subs x<fblo>, x19, x<fblo>
    sbcs x<fbhi>, x20, x<fbhi>
    stp x<fblo>, x<fbhi>, [sp, #128] // @slothy:writes=[negativeb]
    ldp x<fblo>, x<fbhi>, [x2, #64] // @slothy:reads=[field_buffers]
    sbcs x<fblo>, x21, x<fblo>
    sbcs x<fbhi>, x22, x<fbhi>
    stp x<fblo>, x<fbhi>, [sp, #144] // @slothy:writes=[negativeb]
    ldp x<fblo>, x<fbhi>, [x2, #80] // @slothy:reads=[field_buffers]
    sbcs x<fblo>, x23, x<fblo>
    sbc x<fbhi>, x24, x<fbhi>
    stp x<fblo>, x<fbhi>, [sp, #160] // @slothy:writes=[negativeb]
    // Each cut word includes both odd-by-odd edge terms, modulo W.
    ldp x<fa>, x<fb>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<fc>, x<fd>, [x1, #0] // @slothy:reads=[field_buffers]
    mul x<h00>, x<fa>, x<fc>
    umulh x<h01>, x<fa>, x<fc>
    mul x<hlo>, x<fb>, x<fc>
    umulh x<hhi>, x<fb>, x<fc>
    adds x<h01>, x<h01>, x<hlo>
    adc x<h02>, x<hhi>, xzr
    mul x<hlo>, x<fa>, x<fd>
    umulh x<hhi>, x<fa>, x<fd>
    adds x<h01>, x<h01>, x<hlo>
    adc x<h02>, x<h02>, x<hhi>
    ldp x<fa>, x<fb>, [sp, #128] // @slothy:reads=[negativeb]
    ldp x<fc>, x<fd>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<h10>, x<fa>, x<fc>
    umulh x<h11>, x<fa>, x<fc>
    mul x<hlo>, x<fb>, x<fc>
    umulh x<hhi>, x<fb>, x<fc>
    adds x<h11>, x<h11>, x<hlo>
    adc x<h12>, x<hhi>, xzr
    mul x<hlo>, x<fa>, x<fd>
    umulh x<hhi>, x<fa>, x<fd>
    adds x<h11>, x<h11>, x<hlo>
    adc x<h12>, x<h12>, x<hhi>
    adds x<nproduct0>, x<h00>, x<h10>
    adcs x<nproduct1>, x<h01>, x<h11>
    adc x<headgap>, x<h02>, x<h12>
    // U is the sum of both top-byte convolutions, h=floor(U/2^15).
    // P_i=C_i-h_i*2^63+h_(i-1)*2^31 for the summed product columns.
    // The low columns have at most 24 terms. Carry only these twelve.
    movi v<nzero>.16b, #0
    ldp q<f0a0>, q<f0a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<f0a2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f0ahi0>.8h, v<f0a0>.8h, v<f0a1>.8h
    uzp2 v<f0ahi1>.8h, v<f0a2>.8h, v<nzero>.8h
    uzp2 v<f0atop>.16b, v<f0ahi0>.16b, v<f0ahi1>.16b
    ldp q<f0b0>, q<f0b1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<f0b2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f0bhi0>.8h, v<f0b0>.8h, v<f0b1>.8h
    uzp2 v<f0bhi1>.8h, v<f0b2>.8h, v<nzero>.8h
    uzp2 v<f0btop>.16b, v<f0bhi0>.16b, v<f0bhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<f0set0>.16b, {v<f0btop>.16b}, v<npick0>.16b
    movi v<napprox1>.16b, #0
    udot v<napprox1>.4s, v<f0set0>.16b, v<f0atop>.4b[1]
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<f0set0>.16b, v<f0atop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<f0set1>.16b, {v<f0btop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<f0set1>.16b, v<f0atop>.4b[0]
    udot v<napprox2>.4s, v<f0set1>.16b, v<f0atop>.4b[1]
    movi v<napprox3>.16b, #0
    udot v<napprox3>.4s, v<f0set1>.16b, v<f0atop>.4b[2]
    ldr q<npick2>, .Lbls_neon_pick2
    tbl v<f0set2>.16b, {v<f0btop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<f0set2>.16b, v<f0atop>.4b[0]
    udot v<napprox3>.4s, v<f0set2>.16b, v<f0atop>.4b[1]
    movi v<napprox4>.16b, #0
    udot v<napprox4>.4s, v<f0set2>.16b, v<f0atop>.4b[2]
    ldr q<npick3>, .Lbls_neon_pick3
    tbl v<f0set3>.16b, {v<f0btop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<f0set3>.16b, v<f0atop>.4b[0]
    udot v<napprox4>.4s, v<f0set3>.16b, v<f0atop>.4b[1]
    movi v<napprox5>.16b, #0
    udot v<napprox5>.4s, v<f0set3>.16b, v<f0atop>.4b[2]
    ldp q<f1a0>, q<f1a1>, [sp, #128] // @slothy:reads=[negativeb]
    ldr q<f1a2>, [sp, #160] // @slothy:reads=[negativeb]
    uzp2 v<f1ahi0>.8h, v<f1a0>.8h, v<f1a1>.8h
    uzp2 v<f1ahi1>.8h, v<f1a2>.8h, v<nzero>.8h
    uzp2 v<f1atop>.16b, v<f1ahi0>.16b, v<f1ahi1>.16b
    ldp q<f1b0>, q<f1b1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<f1b2>, [x1, #80] // @slothy:reads=[field_buffers]
    uzp2 v<f1bhi0>.8h, v<f1b0>.8h, v<f1b1>.8h
    uzp2 v<f1bhi1>.8h, v<f1b2>.8h, v<nzero>.8h
    uzp2 v<f1btop>.16b, v<f1bhi0>.16b, v<f1bhi1>.16b
    tbl v<f1set0>.16b, {v<f1btop>.16b}, v<npick0>.16b
    udot v<napprox1>.4s, v<f1set0>.16b, v<f1atop>.4b[1]
    udot v<napprox2>.4s, v<f1set0>.16b, v<f1atop>.4b[2]
    tbl v<f1set1>.16b, {v<f1btop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<f1set1>.16b, v<f1atop>.4b[0]
    udot v<napprox2>.4s, v<f1set1>.16b, v<f1atop>.4b[1]
    udot v<napprox3>.4s, v<f1set1>.16b, v<f1atop>.4b[2]
    tbl v<f1set2>.16b, {v<f1btop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<f1set2>.16b, v<f1atop>.4b[0]
    udot v<napprox3>.4s, v<f1set2>.16b, v<f1atop>.4b[1]
    udot v<napprox4>.4s, v<f1set2>.16b, v<f1atop>.4b[2]
    tbl v<f1set3>.16b, {v<f1btop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<f1set3>.16b, v<f1atop>.4b[0]
    udot v<napprox4>.4s, v<f1set3>.16b, v<f1atop>.4b[1]
    udot v<napprox5>.4s, v<f1set3>.16b, v<f1atop>.4b[2]
    ldp x<zn0>, x<zn1>, [x26, #0] // @slothy:reads=[neonconstants]
    mul x<zp0>, x<nproduct0>, x<zn0>
    madd x<zp0>, x<nproduct1>, x<zn1>, x<zp0>
    lsr x<zhi>, x<nproduct0>, #32
    add x<zp0>, x<zp0>, x<zhi>, lsl #30
    stp x<nproduct0>, x<nproduct1>, [sp, #176] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #176] // @slothy:reads=[lowpair0]
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<fprev>.16b, v<nzero>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<fprev>.2d, #31
    uzp1 v<f0par0g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    ext v<f0slide0g0>.16b, v<nzero>.16b, v<f0par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[2]
    uzp2 v<f0par1g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    ext v<f0slide1g0>.16b, v<nzero>.16b, v<f0par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[1]
    umlal v<neven1>.2d, v<f0par0g0>.2s, v<f0b1>.s[0]
    uzp1 v<f1par0g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    ext v<f1slide0g0>.16b, v<nzero>.16b, v<f1par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[2]
    uzp2 v<f1par1g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    ext v<f1slide1g0>.16b, v<nzero>.16b, v<f1par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[1]
    umlal v<neven1>.2d, v<f1par0g0>.2s, v<f1b1>.s[0]
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umlal2 v<nodd1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[3]
    umlal2 v<nodd1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[2]
    umlal v<nodd1>.2d, v<f0par0g0>.2s, v<f0b1>.s[1]
    umlal v<nodd1>.2d, v<f0par1g0>.2s, v<f0b1>.s[0]
    umlal2 v<nodd1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[3]
    umlal2 v<nodd1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[2]
    umlal v<nodd1>.2d, v<f1par0g0>.2s, v<f1b1>.s[1]
    umlal v<nodd1>.2d, v<f1par1g0>.2s, v<f1b1>.s[0]
    stp q<neven1>, q<nodd1>, [sp, #336] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #336] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #352] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #4] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [x2, #12] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr2>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr3>, x<nc6>
    umaddl x<nc4>, w<fl1>, w<fr0>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr1>, x<nc5>
    umaddl x<nc6>, w<fl1>, w<fr2>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr3>, x<nc7>
    ldp w<fl0>, w<fl1>, [x2, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr0>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr1>, x<nc6>
    umaddl x<nc7>, w<fl0>, w<fr2>, x<nc7>
    umaddl x<nc6>, w<fl1>, w<fr0>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr1>, x<nc7>
    ldr w<fl0>, [x2, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc7>, w<fl0>, w<fr0>, x<nc7>
    ldp w<fr0>, w<fr1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [sp, #132] // @slothy:reads=[negativeb]
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [sp, #140] // @slothy:reads=[negativeb]
    umaddl x<nc5>, w<fl0>, w<fr2>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr3>, x<nc6>
    umaddl x<nc4>, w<fl1>, w<fr0>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr1>, x<nc5>
    umaddl x<nc6>, w<fl1>, w<fr2>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr3>, x<nc7>
    ldp w<fl0>, w<fl1>, [sp, #148] // @slothy:reads=[negativeb]
    umaddl x<nc5>, w<fl0>, w<fr0>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr1>, x<nc6>
    umaddl x<nc7>, w<fl0>, w<fr2>, x<nc7>
    umaddl x<nc6>, w<fl1>, w<fr0>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr1>, x<nc7>
    ldr w<fl0>, [sp, #156] // @slothy:reads=[negativeb]
    umaddl x<nc7>, w<fl0>, w<fr0>, x<nc7>
    add x<nc4>, x<nc4>, x<headgap>
    lsl x<fshift>, x<nc5>, #32
    adds x<nproduct2>, x<nc4>, x<fshift>
    extr x<fshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<fshift>
    ldp x<zn0>, x<zn1>, [x26, #16] // @slothy:reads=[neonconstants]
    mul x<zp1>, x<nproduct2>, x<zn0>
    madd x<zp1>, x<nproduct3>, x<zn1>, x<zp1>
    add x<zp0>, x<zp0>, x<zp1>
    stp x<nproduct2>, x<nproduct3>, [sp, #192] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #192] // @slothy:reads=[lowpair1]
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<fprev>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<fprev>.2d, #31
    umlal2 v<neven2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[2]
    umlal2 v<neven2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[1]
    umlal v<neven2>.2d, v<f0par0g0>.2s, v<f0b2>.s[0]
    umlal v<neven2>.2d, v<f0par1g0>.2s, v<f0b1>.s[3]
    uzp1 v<f0par0g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide0g1>.16b, v<f0par0g0>.16b, v<f0par0g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[2]
    uzp2 v<f0par1g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide1g1>.16b, v<f0par1g0>.16b, v<f0par1g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[1]
    umlal2 v<neven2>.2d, v<f0par0g0>.4s, v<f0b1>.s[0]
    umlal2 v<neven2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[2]
    umlal2 v<neven2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[1]
    umlal v<neven2>.2d, v<f1par0g0>.2s, v<f1b2>.s[0]
    umlal v<neven2>.2d, v<f1par1g0>.2s, v<f1b1>.s[3]
    uzp1 v<f1par0g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide0g1>.16b, v<f1par0g0>.16b, v<f1par0g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[2]
    uzp2 v<f1par1g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide1g1>.16b, v<f1par1g0>.16b, v<f1par1g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[1]
    umlal2 v<neven2>.2d, v<f1par0g0>.4s, v<f1b1>.s[0]
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umlal2 v<nodd2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[3]
    umlal2 v<nodd2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[2]
    umlal v<nodd2>.2d, v<f0par0g0>.2s, v<f0b2>.s[1]
    umlal v<nodd2>.2d, v<f0par1g0>.2s, v<f0b2>.s[0]
    umlal v<nodd2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[3]
    umlal v<nodd2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[2]
    umlal2 v<nodd2>.2d, v<f0par0g0>.4s, v<f0b1>.s[1]
    umlal2 v<nodd2>.2d, v<f0par1g0>.4s, v<f0b1>.s[0]
    umlal2 v<nodd2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[3]
    umlal2 v<nodd2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[2]
    umlal v<nodd2>.2d, v<f1par0g0>.2s, v<f1b2>.s[1]
    umlal v<nodd2>.2d, v<f1par1g0>.2s, v<f1b2>.s[0]
    umlal v<nodd2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[3]
    umlal v<nodd2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[2]
    umlal2 v<nodd2>.2d, v<f1par0g0>.4s, v<f1b1>.s[1]
    umlal2 v<nodd2>.2d, v<f1par1g0>.4s, v<f1b1>.s[0]
    stp q<neven2>, q<nodd2>, [sp, #304] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #304] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #320] // @slothy:reads=[neonpair0]
    ldp w<fr0>, w<fr1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr3>, x<nc8>
    umaddl x<nc8>, w<fl1>, w<fr2>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr3>, x<nc9>
    ldp w<fl0>, w<fl1>, [x2, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr1>, x<nc8>
    umaddl x<nc9>, w<fl0>, w<fr2>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr3>, x<nc10>
    umaddl x<nc8>, w<fl1>, w<fr0>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr1>, x<nc9>
    umaddl x<nc10>, w<fl1>, w<fr2>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr3>, x<nc11>
    ldp w<fl0>, w<fl1>, [x2, #36] // @slothy:reads=[field_buffers]
    umaddl x<nc9>, w<fl0>, w<fr0>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr1>, x<nc10>
    umaddl x<nc11>, w<fl0>, w<fr2>, x<nc11>
    umaddl x<nc10>, w<fl1>, w<fr0>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr1>, x<nc11>
    ldr w<fl0>, [x2, #44] // @slothy:reads=[field_buffers]
    umaddl x<nc11>, w<fl0>, w<fr0>, x<nc11>
    ldp w<fr0>, w<fr1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [sp, #148] // @slothy:reads=[negativeb]
    umaddl x<nc8>, w<fl0>, w<fr3>, x<nc8>
    umaddl x<nc8>, w<fl1>, w<fr2>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr3>, x<nc9>
    ldp w<fl0>, w<fl1>, [sp, #156] // @slothy:reads=[negativeb]
    umaddl x<nc8>, w<fl0>, w<fr1>, x<nc8>
    umaddl x<nc9>, w<fl0>, w<fr2>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr3>, x<nc10>
    umaddl x<nc8>, w<fl1>, w<fr0>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr1>, x<nc9>
    umaddl x<nc10>, w<fl1>, w<fr2>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr3>, x<nc11>
    ldp w<fl0>, w<fl1>, [sp, #164] // @slothy:reads=[negativeb]
    umaddl x<nc9>, w<fl0>, w<fr0>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr1>, x<nc10>
    umaddl x<nc11>, w<fl0>, w<fr2>, x<nc11>
    umaddl x<nc10>, w<fl1>, w<fr0>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr1>, x<nc11>
    ldr w<fl0>, [sp, #172] // @slothy:reads=[negativeb]
    umaddl x<nc11>, w<fl0>, w<fr0>, x<nc11>
    extr x<fshift>, x<nc9>, x<nc7>, #32
    adcs x<nproduct4>, x<nc8>, x<fshift>
    extr x<fshift>, x<nc11>, x<nc9>, #32
    adcs x<nproduct5>, x<nc10>, x<fshift>
    ldp x<zn0>, x<zn1>, [x26, #32] // @slothy:reads=[neonconstants]
    lsr x<zhi>, x<nproduct4>, #32
    add x<zp0>, x<zp0>, x<zhi>, lsl #31
    mul x<zp2>, x<nproduct4>, x<zn0>
    madd x<zp2>, x<nproduct5>, x<zn1>, x<zp2>
    add x<zp0>, x<zp0>, x<zp2>
    lsr x<bdtop>, x<nproduct5>, #32
    stp x<nproduct4>, x<zp0>, [sp, #208] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #208] // @slothy:reads=[lowpair2]
    umull v<neven3>.2d, v<f0par1g0>.2s, v<f0b2>.s[3]
    umlal v<neven3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[2]
    umlal v<neven3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[1]
    umlal2 v<neven3>.2d, v<f0par0g0>.4s, v<f0b2>.s[0]
    umlal2 v<neven3>.2d, v<f0par1g0>.4s, v<f0b1>.s[3]
    umlal2 v<neven3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[2]
    umlal2 v<neven3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[1]
    umlal v<neven3>.2d, v<f0par0g1>.2s, v<f0b1>.s[0]
    umlal v<neven3>.2d, v<f1par1g0>.2s, v<f1b2>.s[3]
    umlal v<neven3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[2]
    umlal v<neven3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[1]
    umlal2 v<neven3>.2d, v<f1par0g0>.4s, v<f1b2>.s[0]
    umlal2 v<neven3>.2d, v<f1par1g0>.4s, v<f1b1>.s[3]
    umlal2 v<neven3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[2]
    umlal2 v<neven3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[1]
    umlal v<neven3>.2d, v<f1par0g1>.2s, v<f1b1>.s[0]
    umull v<nodd3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[3]
    umlal v<nodd3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[2]
    umlal2 v<nodd3>.2d, v<f0par0g0>.4s, v<f0b2>.s[1]
    umlal2 v<nodd3>.2d, v<f0par1g0>.4s, v<f0b2>.s[0]
    umlal2 v<nodd3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[3]
    umlal2 v<nodd3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[2]
    umlal v<nodd3>.2d, v<f0par0g1>.2s, v<f0b1>.s[1]
    umlal v<nodd3>.2d, v<f0par1g1>.2s, v<f0b1>.s[0]
    umlal v<nodd3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[3]
    umlal v<nodd3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[2]
    umlal2 v<nodd3>.2d, v<f1par0g0>.4s, v<f1b2>.s[1]
    umlal2 v<nodd3>.2d, v<f1par1g0>.4s, v<f1b2>.s[0]
    umlal2 v<nodd3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[3]
    umlal2 v<nodd3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[2]
    umlal v<nodd3>.2d, v<f1par0g1>.2s, v<f1b1>.s[1]
    umlal v<nodd3>.2d, v<f1par1g1>.2s, v<f1b1>.s[0]
    stp q<neven3>, q<nodd3>, [sp, #336] // @slothy:writes=[neonpair1]
    ldp x<nrsc0>, x<nrsc2>, [sp, #336] // @slothy:reads=[neonpair1]
    ldp x<nrsc1>, x<nrsc3>, [sp, #352] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #36] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr3>, x<nrsc0>
    umaddl x<nrsc0>, w<fl1>, w<fr2>, x<nrsc0>
    umaddl x<nrsc1>, w<fl1>, w<fr3>, x<nrsc1>
    ldr w<fl0>, [x2, #44] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr1>, x<nrsc0>
    umaddl x<nrsc1>, w<fl0>, w<fr2>, x<nrsc1>
    umaddl x<nrsc2>, w<fl0>, w<fr3>, x<nrsc2>
    ldp w<fr0>, w<fr1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [sp, #164] // @slothy:reads=[negativeb]
    umaddl x<nrsc0>, w<fl0>, w<fr3>, x<nrsc0>
    umaddl x<nrsc0>, w<fl1>, w<fr2>, x<nrsc0>
    umaddl x<nrsc1>, w<fl1>, w<fr3>, x<nrsc1>
    ldr w<fl0>, [sp, #172] // @slothy:reads=[negativeb]
    umaddl x<nrsc0>, w<fl0>, w<fr1>, x<nrsc0>
    umaddl x<nrsc1>, w<fl0>, w<fr2>, x<nrsc1>
    umaddl x<nrsc2>, w<fl0>, w<fr3>, x<nrsc2>
    lsr x<fcarry>, x<nc11>, #32
    adc x<nrsc0>, x<nrsc0>, x<fcarry>
    fmov d<apair>, x<nrsc2>
    ins v<apair>.d[1], x<nrsc3>
    umov w<lat>, v<nh2>.s[3]
    add x<nrsc0>, x<nrsc0>, x<lat>, lsl #31
    umull2 v<nre1a0>.2d, v<f0par1g0>.4s, v<f0b2>.s[3]
    umlal2 v<nre1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[1]
    umlal v<nre1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[0]
    umlal v<nre1a0>.2d, v<f0par1g1>.2s, v<f0b1>.s[3]
    ext v<f0slide0g2>.16b, v<f0par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[2]
    ext v<f0slide1g2>.16b, v<f0par1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[1]
    umlal2 v<nre1a0>.2d, v<f1par1g0>.4s, v<f1b2>.s[3]
    umlal2 v<nre1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[1]
    umlal v<nre1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[0]
    umlal v<nre1a0>.2d, v<f1par1g1>.2s, v<f1b1>.s[3]
    ext v<f1slide0g2>.16b, v<f1par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[2]
    ext v<f1slide1g2>.16b, v<f1par1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[1]
    umull2 v<nro1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[3]
    umlal2 v<nro1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[2]
    umlal v<nro1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[1]
    umlal v<nro1a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[0]
    umlal v<nro1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[3]
    umlal v<nro1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[2]
    umlal2 v<nro1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[3]
    umlal2 v<nro1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[2]
    umlal v<nro1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[1]
    umlal v<nro1a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[0]
    umlal v<nro1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[3]
    umlal v<nro1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[2]
    umull v<nre2a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[3]
    umlal v<nre2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[2]
    umlal v<nre2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[1]
    umlal v<nre2a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[3]
    umlal v<nre2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[2]
    umlal v<nre2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[1]
    umull v<nro2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[3]
    umlal v<nro2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[2]
    umlal v<nro2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[3]
    umlal v<nro2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[2]
    zip1 v<atop>.2d, v<nre2a0>.2d, v<nro2a0>.2d
    umov x<atopword>, v<nre2a0>.d[1]
    // H1,H2,H3,H12 remain in scalar registers through the final pack.
    ldp w<ma>, w<mb>, [sp, #176] // @slothy:reads=[lowpair0]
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
    ldp w<ma>, w<mb>, [sp, #184] // @slothy:reads=[lowpair0]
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
    ldp w<ma>, w<mb>, [sp, #192] // @slothy:reads=[lowpair1]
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
    ldp w<ma>, w<mb>, [sp, #200] // @slothy:reads=[lowpair1]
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
    ldp w<ma>, w<mb>, [sp, #208] // @slothy:reads=[lowpair2]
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
    lsr x<zupper>, x<zp0>, #32
    ldp w<mn>, w<mm>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<zp0>, w<mn>, x<braw>
    umaddl x<braw>, w<zupper>, w<mm>, x<braw>
    umaddl x<atopword>, w<zupper>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #208] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<zp0>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<zp0>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<zupper>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<zupper>, w<mm>, x<nrsc1>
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
    mov x<mask>, #4294967295
    add x<bdtop>, x<bdtop>, x<mask>
    add x<braw>, x<braw>, x<bdtop>
    add x<low>, x<braw>, x<ahlo>, lsl #31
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
    str q<apair>, [sp, #224] // @slothy:writes=[apair0]
    ldp x<a2>, x<a3>, [sp, #224] // @slothy:reads=[apair0]
    add x<a2>, x<a2>, x<ahd2>, lsl #31
    add x<a3>, x<a3>, x<ahg1>, lsl #31
    str q<nre1a0>, [sp, #256] // @slothy:writes=[apair2]
    ldp x<a4>, x<a6>, [sp, #256] // @slothy:reads=[apair2]
    str q<nro1a0>, [sp, #272] // @slothy:writes=[apair3]
    ldp x<a5>, x<a7>, [sp, #272] // @slothy:reads=[apair3]
    str q<atop>, [sp, #288] // @slothy:writes=[apair4]
    ldp x<a8>, x<a9>, [sp, #288] // @slothy:reads=[apair4]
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
slothy_zone0_end:

    // Imaginary coefficient.
    add x0, x27, #48
slothy_zone1_begin:
    // Each cut word includes both odd-by-odd edge terms, modulo W.
    ldp x<fa>, x<fb>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<fc>, x<fd>, [x1, #48] // @slothy:reads=[field_buffers]
    mul x<h00>, x<fa>, x<fc>
    umulh x<h01>, x<fa>, x<fc>
    mul x<hlo>, x<fb>, x<fc>
    umulh x<hhi>, x<fb>, x<fc>
    adds x<h01>, x<h01>, x<hlo>
    adc x<h02>, x<hhi>, xzr
    mul x<hlo>, x<fa>, x<fd>
    umulh x<hhi>, x<fa>, x<fd>
    adds x<h01>, x<h01>, x<hlo>
    adc x<h02>, x<h02>, x<hhi>
    ldp x<fa>, x<fb>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<fc>, x<fd>, [x1, #0] // @slothy:reads=[field_buffers]
    mul x<h10>, x<fa>, x<fc>
    umulh x<h11>, x<fa>, x<fc>
    mul x<hlo>, x<fb>, x<fc>
    umulh x<hhi>, x<fb>, x<fc>
    adds x<h11>, x<h11>, x<hlo>
    adc x<h12>, x<hhi>, xzr
    mul x<hlo>, x<fa>, x<fd>
    umulh x<hhi>, x<fa>, x<fd>
    adds x<h11>, x<h11>, x<hlo>
    adc x<h12>, x<h12>, x<hhi>
    adds x<nproduct0>, x<h00>, x<h10>
    adcs x<nproduct1>, x<h01>, x<h11>
    adc x<headgap>, x<h02>, x<h12>
    // U is the sum of both top-byte convolutions, h=floor(U/2^15).
    // P_i=C_i-h_i*2^63+h_(i-1)*2^31 for the summed product columns.
    // The low columns have at most 24 terms. Carry only these twelve.
    movi v<nzero>.16b, #0
    ldp q<f0a0>, q<f0a1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<f0a2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f0ahi0>.8h, v<f0a0>.8h, v<f0a1>.8h
    uzp2 v<f0ahi1>.8h, v<f0a2>.8h, v<nzero>.8h
    uzp2 v<f0atop>.16b, v<f0ahi0>.16b, v<f0ahi1>.16b
    ldp q<f0b0>, q<f0b1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<f0b2>, [x1, #80] // @slothy:reads=[field_buffers]
    uzp2 v<f0bhi0>.8h, v<f0b0>.8h, v<f0b1>.8h
    uzp2 v<f0bhi1>.8h, v<f0b2>.8h, v<nzero>.8h
    uzp2 v<f0btop>.16b, v<f0bhi0>.16b, v<f0bhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<f0set0>.16b, {v<f0btop>.16b}, v<npick0>.16b
    movi v<napprox1>.16b, #0
    udot v<napprox1>.4s, v<f0set0>.16b, v<f0atop>.4b[1]
    movi v<napprox2>.16b, #0
    udot v<napprox2>.4s, v<f0set0>.16b, v<f0atop>.4b[2]
    ldr q<npick1>, .Lbls_neon_pick1
    tbl v<f0set1>.16b, {v<f0btop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<f0set1>.16b, v<f0atop>.4b[0]
    udot v<napprox2>.4s, v<f0set1>.16b, v<f0atop>.4b[1]
    movi v<napprox3>.16b, #0
    udot v<napprox3>.4s, v<f0set1>.16b, v<f0atop>.4b[2]
    ldr q<npick2>, .Lbls_neon_pick2
    tbl v<f0set2>.16b, {v<f0btop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<f0set2>.16b, v<f0atop>.4b[0]
    udot v<napprox3>.4s, v<f0set2>.16b, v<f0atop>.4b[1]
    movi v<napprox4>.16b, #0
    udot v<napprox4>.4s, v<f0set2>.16b, v<f0atop>.4b[2]
    ldr q<npick3>, .Lbls_neon_pick3
    tbl v<f0set3>.16b, {v<f0btop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<f0set3>.16b, v<f0atop>.4b[0]
    udot v<napprox4>.4s, v<f0set3>.16b, v<f0atop>.4b[1]
    movi v<napprox5>.16b, #0
    udot v<napprox5>.4s, v<f0set3>.16b, v<f0atop>.4b[2]
    ldp q<f1a0>, q<f1a1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<f1a2>, [x2, #80] // @slothy:reads=[field_buffers]
    uzp2 v<f1ahi0>.8h, v<f1a0>.8h, v<f1a1>.8h
    uzp2 v<f1ahi1>.8h, v<f1a2>.8h, v<nzero>.8h
    uzp2 v<f1atop>.16b, v<f1ahi0>.16b, v<f1ahi1>.16b
    ldp q<f1b0>, q<f1b1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<f1b2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f1bhi0>.8h, v<f1b0>.8h, v<f1b1>.8h
    uzp2 v<f1bhi1>.8h, v<f1b2>.8h, v<nzero>.8h
    uzp2 v<f1btop>.16b, v<f1bhi0>.16b, v<f1bhi1>.16b
    tbl v<f1set0>.16b, {v<f1btop>.16b}, v<npick0>.16b
    udot v<napprox1>.4s, v<f1set0>.16b, v<f1atop>.4b[1]
    udot v<napprox2>.4s, v<f1set0>.16b, v<f1atop>.4b[2]
    tbl v<f1set1>.16b, {v<f1btop>.16b}, v<npick1>.16b
    udot v<napprox1>.4s, v<f1set1>.16b, v<f1atop>.4b[0]
    udot v<napprox2>.4s, v<f1set1>.16b, v<f1atop>.4b[1]
    udot v<napprox3>.4s, v<f1set1>.16b, v<f1atop>.4b[2]
    tbl v<f1set2>.16b, {v<f1btop>.16b}, v<npick2>.16b
    udot v<napprox2>.4s, v<f1set2>.16b, v<f1atop>.4b[0]
    udot v<napprox3>.4s, v<f1set2>.16b, v<f1atop>.4b[1]
    udot v<napprox4>.4s, v<f1set2>.16b, v<f1atop>.4b[2]
    tbl v<f1set3>.16b, {v<f1btop>.16b}, v<npick3>.16b
    udot v<napprox3>.4s, v<f1set3>.16b, v<f1atop>.4b[0]
    udot v<napprox4>.4s, v<f1set3>.16b, v<f1atop>.4b[1]
    udot v<napprox5>.4s, v<f1set3>.16b, v<f1atop>.4b[2]
    ldp x<zn0>, x<zn1>, [x26, #0] // @slothy:reads=[neonconstants]
    mul x<zp0>, x<nproduct0>, x<zn0>
    madd x<zp0>, x<nproduct1>, x<zn1>, x<zp0>
    lsr x<zhi>, x<nproduct0>, #32
    add x<zp0>, x<zp0>, x<zhi>, lsl #30
    stp x<nproduct0>, x<nproduct1>, [sp, #128] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[lowpair0]
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<fprev>.16b, v<nzero>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<fprev>.2d, #31
    uzp1 v<f0par0g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    ext v<f0slide0g0>.16b, v<nzero>.16b, v<f0par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[2]
    uzp2 v<f0par1g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    ext v<f0slide1g0>.16b, v<nzero>.16b, v<f0par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[1]
    umlal v<neven1>.2d, v<f0par0g0>.2s, v<f0b1>.s[0]
    uzp1 v<f1par0g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    ext v<f1slide0g0>.16b, v<nzero>.16b, v<f1par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[2]
    uzp2 v<f1par1g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    ext v<f1slide1g0>.16b, v<nzero>.16b, v<f1par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[1]
    umlal v<neven1>.2d, v<f1par0g0>.2s, v<f1b1>.s[0]
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umlal2 v<nodd1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[3]
    umlal2 v<nodd1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[2]
    umlal v<nodd1>.2d, v<f0par0g0>.2s, v<f0b1>.s[1]
    umlal v<nodd1>.2d, v<f0par1g0>.2s, v<f0b1>.s[0]
    umlal2 v<nodd1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[3]
    umlal2 v<nodd1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[2]
    umlal v<nodd1>.2d, v<f1par0g0>.2s, v<f1b1>.s[1]
    umlal v<nodd1>.2d, v<f1par1g0>.2s, v<f1b1>.s[0]
    stp q<neven1>, q<nodd1>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #304] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #4] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [x2, #12] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr2>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr3>, x<nc6>
    umaddl x<nc4>, w<fl1>, w<fr0>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr1>, x<nc5>
    umaddl x<nc6>, w<fl1>, w<fr2>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr3>, x<nc7>
    ldp w<fl0>, w<fl1>, [x2, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr0>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr1>, x<nc6>
    umaddl x<nc7>, w<fl0>, w<fr2>, x<nc7>
    umaddl x<nc6>, w<fl1>, w<fr0>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr1>, x<nc7>
    ldr w<fl0>, [x2, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc7>, w<fl0>, w<fr0>, x<nc7>
    ldp w<fr0>, w<fr1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #52] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [x2, #60] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr2>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr3>, x<nc6>
    umaddl x<nc4>, w<fl1>, w<fr0>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr1>, x<nc5>
    umaddl x<nc6>, w<fl1>, w<fr2>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr3>, x<nc7>
    ldp w<fl0>, w<fl1>, [x2, #68] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr0>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr1>, x<nc6>
    umaddl x<nc7>, w<fl0>, w<fr2>, x<nc7>
    umaddl x<nc6>, w<fl1>, w<fr0>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr1>, x<nc7>
    ldr w<fl0>, [x2, #76] // @slothy:reads=[field_buffers]
    umaddl x<nc7>, w<fl0>, w<fr0>, x<nc7>
    add x<nc4>, x<nc4>, x<headgap>
    lsl x<fshift>, x<nc5>, #32
    adds x<nproduct2>, x<nc4>, x<fshift>
    extr x<fshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<fshift>
    ldp x<zn0>, x<zn1>, [x26, #16] // @slothy:reads=[neonconstants]
    mul x<zp1>, x<nproduct2>, x<zn0>
    madd x<zp1>, x<nproduct3>, x<zn1>, x<zp1>
    add x<zp0>, x<zp0>, x<zp1>
    stp x<nproduct2>, x<nproduct3>, [sp, #144] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[lowpair1]
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<fprev>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<fprev>.2d, #31
    umlal2 v<neven2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[2]
    umlal2 v<neven2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[1]
    umlal v<neven2>.2d, v<f0par0g0>.2s, v<f0b2>.s[0]
    umlal v<neven2>.2d, v<f0par1g0>.2s, v<f0b1>.s[3]
    uzp1 v<f0par0g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide0g1>.16b, v<f0par0g0>.16b, v<f0par0g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[2]
    uzp2 v<f0par1g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide1g1>.16b, v<f0par1g0>.16b, v<f0par1g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[1]
    umlal2 v<neven2>.2d, v<f0par0g0>.4s, v<f0b1>.s[0]
    umlal2 v<neven2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[2]
    umlal2 v<neven2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[1]
    umlal v<neven2>.2d, v<f1par0g0>.2s, v<f1b2>.s[0]
    umlal v<neven2>.2d, v<f1par1g0>.2s, v<f1b1>.s[3]
    uzp1 v<f1par0g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide0g1>.16b, v<f1par0g0>.16b, v<f1par0g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[2]
    uzp2 v<f1par1g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide1g1>.16b, v<f1par1g0>.16b, v<f1par1g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[1]
    umlal2 v<neven2>.2d, v<f1par0g0>.4s, v<f1b1>.s[0]
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umlal2 v<nodd2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[3]
    umlal2 v<nodd2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[2]
    umlal v<nodd2>.2d, v<f0par0g0>.2s, v<f0b2>.s[1]
    umlal v<nodd2>.2d, v<f0par1g0>.2s, v<f0b2>.s[0]
    umlal v<nodd2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[3]
    umlal v<nodd2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[2]
    umlal2 v<nodd2>.2d, v<f0par0g0>.4s, v<f0b1>.s[1]
    umlal2 v<nodd2>.2d, v<f0par1g0>.4s, v<f0b1>.s[0]
    umlal2 v<nodd2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[3]
    umlal2 v<nodd2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[2]
    umlal v<nodd2>.2d, v<f1par0g0>.2s, v<f1b2>.s[1]
    umlal v<nodd2>.2d, v<f1par1g0>.2s, v<f1b2>.s[0]
    umlal v<nodd2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[3]
    umlal v<nodd2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[2]
    umlal2 v<nodd2>.2d, v<f1par0g0>.4s, v<f1b1>.s[1]
    umlal2 v<nodd2>.2d, v<f1par1g0>.4s, v<f1b1>.s[0]
    stp q<neven2>, q<nodd2>, [sp, #256] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #256] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #272] // @slothy:reads=[neonpair0]
    ldp w<fr0>, w<fr1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr3>, x<nc8>
    umaddl x<nc8>, w<fl1>, w<fr2>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr3>, x<nc9>
    ldp w<fl0>, w<fl1>, [x2, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr1>, x<nc8>
    umaddl x<nc9>, w<fl0>, w<fr2>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr3>, x<nc10>
    umaddl x<nc8>, w<fl1>, w<fr0>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr1>, x<nc9>
    umaddl x<nc10>, w<fl1>, w<fr2>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr3>, x<nc11>
    ldp w<fl0>, w<fl1>, [x2, #36] // @slothy:reads=[field_buffers]
    umaddl x<nc9>, w<fl0>, w<fr0>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr1>, x<nc10>
    umaddl x<nc11>, w<fl0>, w<fr2>, x<nc11>
    umaddl x<nc10>, w<fl1>, w<fr0>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr1>, x<nc11>
    ldr w<fl0>, [x2, #44] // @slothy:reads=[field_buffers]
    umaddl x<nc11>, w<fl0>, w<fr0>, x<nc11>
    ldp w<fr0>, w<fr1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #68] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr3>, x<nc8>
    umaddl x<nc8>, w<fl1>, w<fr2>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr3>, x<nc9>
    ldp w<fl0>, w<fl1>, [x2, #76] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr1>, x<nc8>
    umaddl x<nc9>, w<fl0>, w<fr2>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr3>, x<nc10>
    umaddl x<nc8>, w<fl1>, w<fr0>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr1>, x<nc9>
    umaddl x<nc10>, w<fl1>, w<fr2>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr3>, x<nc11>
    ldp w<fl0>, w<fl1>, [x2, #84] // @slothy:reads=[field_buffers]
    umaddl x<nc9>, w<fl0>, w<fr0>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr1>, x<nc10>
    umaddl x<nc11>, w<fl0>, w<fr2>, x<nc11>
    umaddl x<nc10>, w<fl1>, w<fr0>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr1>, x<nc11>
    ldr w<fl0>, [x2, #92] // @slothy:reads=[field_buffers]
    umaddl x<nc11>, w<fl0>, w<fr0>, x<nc11>
    extr x<fshift>, x<nc9>, x<nc7>, #32
    adcs x<nproduct4>, x<nc8>, x<fshift>
    extr x<fshift>, x<nc11>, x<nc9>, #32
    adcs x<nproduct5>, x<nc10>, x<fshift>
    ldp x<zn0>, x<zn1>, [x26, #32] // @slothy:reads=[neonconstants]
    lsr x<zhi>, x<nproduct4>, #32
    add x<zp0>, x<zp0>, x<zhi>, lsl #31
    mul x<zp2>, x<nproduct4>, x<zn0>
    madd x<zp2>, x<nproduct5>, x<zn1>, x<zp2>
    add x<zp0>, x<zp0>, x<zp2>
    lsr x<bdtop>, x<nproduct5>, #32
    stp x<nproduct4>, x<zp0>, [sp, #160] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[lowpair2]
    umull v<neven3>.2d, v<f0par1g0>.2s, v<f0b2>.s[3]
    umlal v<neven3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[2]
    umlal v<neven3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[1]
    umlal2 v<neven3>.2d, v<f0par0g0>.4s, v<f0b2>.s[0]
    umlal2 v<neven3>.2d, v<f0par1g0>.4s, v<f0b1>.s[3]
    umlal2 v<neven3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[2]
    umlal2 v<neven3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[1]
    umlal v<neven3>.2d, v<f0par0g1>.2s, v<f0b1>.s[0]
    umlal v<neven3>.2d, v<f1par1g0>.2s, v<f1b2>.s[3]
    umlal v<neven3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[2]
    umlal v<neven3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[1]
    umlal2 v<neven3>.2d, v<f1par0g0>.4s, v<f1b2>.s[0]
    umlal2 v<neven3>.2d, v<f1par1g0>.4s, v<f1b1>.s[3]
    umlal2 v<neven3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[2]
    umlal2 v<neven3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[1]
    umlal v<neven3>.2d, v<f1par0g1>.2s, v<f1b1>.s[0]
    umull v<nodd3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[3]
    umlal v<nodd3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[2]
    umlal2 v<nodd3>.2d, v<f0par0g0>.4s, v<f0b2>.s[1]
    umlal2 v<nodd3>.2d, v<f0par1g0>.4s, v<f0b2>.s[0]
    umlal2 v<nodd3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[3]
    umlal2 v<nodd3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[2]
    umlal v<nodd3>.2d, v<f0par0g1>.2s, v<f0b1>.s[1]
    umlal v<nodd3>.2d, v<f0par1g1>.2s, v<f0b1>.s[0]
    umlal v<nodd3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[3]
    umlal v<nodd3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[2]
    umlal2 v<nodd3>.2d, v<f1par0g0>.4s, v<f1b2>.s[1]
    umlal2 v<nodd3>.2d, v<f1par1g0>.4s, v<f1b2>.s[0]
    umlal2 v<nodd3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[3]
    umlal2 v<nodd3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[2]
    umlal v<nodd3>.2d, v<f1par0g1>.2s, v<f1b1>.s[1]
    umlal v<nodd3>.2d, v<f1par1g1>.2s, v<f1b1>.s[0]
    stp q<neven3>, q<nodd3>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nrsc0>, x<nrsc2>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nrsc1>, x<nrsc3>, [sp, #304] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #36] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr3>, x<nrsc0>
    umaddl x<nrsc0>, w<fl1>, w<fr2>, x<nrsc0>
    umaddl x<nrsc1>, w<fl1>, w<fr3>, x<nrsc1>
    ldr w<fl0>, [x2, #44] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr1>, x<nrsc0>
    umaddl x<nrsc1>, w<fl0>, w<fr2>, x<nrsc1>
    umaddl x<nrsc2>, w<fl0>, w<fr3>, x<nrsc2>
    ldp w<fr0>, w<fr1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x2, #84] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr3>, x<nrsc0>
    umaddl x<nrsc0>, w<fl1>, w<fr2>, x<nrsc0>
    umaddl x<nrsc1>, w<fl1>, w<fr3>, x<nrsc1>
    ldr w<fl0>, [x2, #92] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr1>, x<nrsc0>
    umaddl x<nrsc1>, w<fl0>, w<fr2>, x<nrsc1>
    umaddl x<nrsc2>, w<fl0>, w<fr3>, x<nrsc2>
    lsr x<fcarry>, x<nc11>, #32
    adc x<nrsc0>, x<nrsc0>, x<fcarry>
    fmov d<apair>, x<nrsc2>
    ins v<apair>.d[1], x<nrsc3>
    umov w<lat>, v<nh2>.s[3]
    add x<nrsc0>, x<nrsc0>, x<lat>, lsl #31
    umull2 v<nre1a0>.2d, v<f0par1g0>.4s, v<f0b2>.s[3]
    umlal2 v<nre1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[1]
    umlal v<nre1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[0]
    umlal v<nre1a0>.2d, v<f0par1g1>.2s, v<f0b1>.s[3]
    ext v<f0slide0g2>.16b, v<f0par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[2]
    ext v<f0slide1g2>.16b, v<f0par1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[1]
    umlal2 v<nre1a0>.2d, v<f1par1g0>.4s, v<f1b2>.s[3]
    umlal2 v<nre1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[1]
    umlal v<nre1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[0]
    umlal v<nre1a0>.2d, v<f1par1g1>.2s, v<f1b1>.s[3]
    ext v<f1slide0g2>.16b, v<f1par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[2]
    ext v<f1slide1g2>.16b, v<f1par1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[1]
    umull2 v<nro1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[3]
    umlal2 v<nro1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[2]
    umlal v<nro1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[1]
    umlal v<nro1a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[0]
    umlal v<nro1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[3]
    umlal v<nro1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[2]
    umlal2 v<nro1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[3]
    umlal2 v<nro1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[2]
    umlal v<nro1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[1]
    umlal v<nro1a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[0]
    umlal v<nro1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[3]
    umlal v<nro1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[2]
    umull v<nre2a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[3]
    umlal v<nre2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[2]
    umlal v<nre2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[1]
    umlal v<nre2a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[3]
    umlal v<nre2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[2]
    umlal v<nre2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[1]
    umull v<nro2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[3]
    umlal v<nro2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[2]
    umlal v<nro2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[3]
    umlal v<nro2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[2]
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
    lsr x<zupper>, x<zp0>, #32
    ldp w<mn>, w<mm>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<braw>, w<zp0>, w<mn>, x<braw>
    umaddl x<braw>, w<zupper>, w<mm>, x<braw>
    umaddl x<atopword>, w<zupper>, w<mu1>, x<atopword>
    ldp w<mn>, w<mm>, [x26, #208] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<zp0>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<zp0>, w<mm>, x<nrsc1>
    ldp w<mn>, w<mm>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<zupper>, w<mn>, x<nrsc0>
    umaddl x<nrsc1>, w<zupper>, w<mm>, x<nrsc1>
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
    mov x<mask>, #4294967295
    add x<bdtop>, x<bdtop>, x<mask>
    add x<braw>, x<braw>, x<bdtop>
    add x<low>, x<braw>, x<ahlo>, lsl #31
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
    ldr q0, [sp, #432]
    str q0, [x27, #0]
    ldr q0, [sp, #448]
    str q0, [x27, #16]
    ldr q0, [sp, #464]
    str q0, [x27, #32]
    ldp x27, x28, [sp, #416]
    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #480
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
