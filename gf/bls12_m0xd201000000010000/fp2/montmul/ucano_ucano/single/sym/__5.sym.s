// @id: gf_bls12_m0xd201000000010000_fp2_montmul__5
// @tags: bls12-381, fp2, montmul, ucano-ucano, fused
// @parent: __0
// @note: Two independent sum-of-products, each with one carry projection and one REDC.
// @frame-bytes: 432

// u^2=-1, R=2^384. Inputs are canonical pairs (a,b) and (c,d).
// Lift ac-bd to ac+(p-b)d and keep ad+bc. Both are below 2p^2.
// The first result stays on the stack through the last input read.
.text
.p2align 4
.global febls12_m0xd201000000010000_fp2_montmul
.type febls12_m0xd201000000010000_fp2_montmul, %function
febls12_m0xd201000000010000_fp2_montmul:
    sub sp, sp, #432
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
    stp x27, x28, [sp, #368]
    adrp x16, .Lconstants
    add x16, x16, :lo12:.Lconstants
    adrp x26, .Lbls_neonred
    add x26, x26, :lo12:.Lbls_neonred
    ldp x19, x20, [x16, #0]
    ldp x21, x22, [x16, #16]
    ldp x23, x24, [x16, #32]
    mov x27, x0

    // Real coefficient.
    add x0, sp, #384
slothy_zone0_begin:
    // Compute p-b once in a fixed private slot. Here b<=p.
    ldp x<fblo>, x<fbhi>, [x1, #48] // @slothy:reads=[field_buffers]
    subs x<fblo>, x19, x<fblo>
    sbcs x<fbhi>, x20, x<fbhi>
    stp x<fblo>, x<fbhi>, [sp, #128] // @slothy:writes=[negativeb]
    ldp x<fblo>, x<fbhi>, [x1, #64] // @slothy:reads=[field_buffers]
    sbcs x<fblo>, x21, x<fblo>
    sbcs x<fbhi>, x22, x<fbhi>
    stp x<fblo>, x<fbhi>, [sp, #144] // @slothy:writes=[negativeb]
    ldp x<fblo>, x<fbhi>, [x1, #80] // @slothy:reads=[field_buffers]
    sbcs x<fblo>, x23, x<fblo>
    sbc x<fbhi>, x24, x<fbhi>
    stp x<fblo>, x<fbhi>, [sp, #160] // @slothy:writes=[negativeb]
    // U is the sum of both top-byte convolutions, h=floor(U/2^15).
    // P_i=C_i-h_i*2^63+h_(i-1)*2^31 for the summed product columns.
    // The low columns have at most 24 terms. Carry only these twelve.
    movi v<nzero>.16b, #0
    ldp q<f0a0>, q<f0a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<f0a2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f0ahi0>.8h, v<f0a0>.8h, v<f0a1>.8h
    uzp2 v<f0ahi1>.8h, v<f0a2>.8h, v<nzero>.8h
    uzp2 v<f0atop>.16b, v<f0ahi0>.16b, v<f0ahi1>.16b
    ldp q<f0b0>, q<f0b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<f0b2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f0bhi0>.8h, v<f0b0>.8h, v<f0b1>.8h
    uzp2 v<f0bhi1>.8h, v<f0b2>.8h, v<nzero>.8h
    uzp2 v<f0btop>.16b, v<f0bhi0>.16b, v<f0bhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<f0set0>.16b, {v<f0btop>.16b}, v<npick0>.16b
    movi v<napprox0>.16b, #0
    udot v<napprox0>.4s, v<f0set0>.16b, v<f0atop>.4b[0]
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
    ldp q<f1b0>, q<f1b1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<f1b2>, [x2, #80] // @slothy:reads=[field_buffers]
    uzp2 v<f1bhi0>.8h, v<f1b0>.8h, v<f1b1>.8h
    uzp2 v<f1bhi1>.8h, v<f1b2>.8h, v<nzero>.8h
    uzp2 v<f1btop>.16b, v<f1bhi0>.16b, v<f1bhi1>.16b
    tbl v<f1set0>.16b, {v<f1btop>.16b}, v<npick0>.16b
    udot v<napprox0>.4s, v<f1set0>.16b, v<f1atop>.4b[0]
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
    ldr x<fhead0la>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<fhead0lb>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<fhead00>, x<fhead0la>, x<fhead0lb>
    umulh x<fupper>, x<fhead0la>, x<fhead0lb>
    ldp w<fa0>, w<fa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fb0>, w<fb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fa2>, w<fa3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fb2>, w<fb3>, [x2, #8] // @slothy:reads=[field_buffers]
    umull x<fterm>, w<fa2>, w<fb0>
    adds x<fupper>, x<fupper>, x<fterm>
    cset x<fwide>, cs
    umull x<fterm>, w<fa0>, w<fb2>
    adds x<fupper>, x<fupper>, x<fterm>
    adc x<fwide>, x<fwide>, xzr
    extr x<fwide>, x<fwide>, x<fupper>, #32
    umull x<fraw3>, w<fa3>, w<fb0>
    umaddl x<fraw3>, w<fa2>, w<fb1>, x<fraw3>
    umaddl x<fraw3>, w<fa1>, w<fb2>, x<fraw3>
    umaddl x<fraw3>, w<fa0>, w<fb3>, x<fraw3>
    add x<fhead01>, x<fupper>, x<fraw3>, lsl #32
    add x<fhead03>, x<fraw3>, x<fwide>
    ldr x<fhead1la>, [sp, #128] // @slothy:reads=[negativeb]
    ldr x<fhead1lb>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<fhead10>, x<fhead1la>, x<fhead1lb>
    umulh x<fupper>, x<fhead1la>, x<fhead1lb>
    ldp w<fa0>, w<fa1>, [sp, #128] // @slothy:reads=[negativeb]
    ldp w<fb0>, w<fb1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fa2>, w<fa3>, [sp, #136] // @slothy:reads=[negativeb]
    ldp w<fb2>, w<fb3>, [x2, #56] // @slothy:reads=[field_buffers]
    umull x<fterm>, w<fa2>, w<fb0>
    adds x<fupper>, x<fupper>, x<fterm>
    cset x<fwide>, cs
    umull x<fterm>, w<fa0>, w<fb2>
    adds x<fupper>, x<fupper>, x<fterm>
    adc x<fwide>, x<fwide>, xzr
    extr x<fwide>, x<fwide>, x<fupper>, #32
    umull x<fraw3>, w<fa3>, w<fb0>
    umaddl x<fraw3>, w<fa2>, w<fb1>, x<fraw3>
    umaddl x<fraw3>, w<fa1>, w<fb2>, x<fraw3>
    umaddl x<fraw3>, w<fa0>, w<fb3>, x<fraw3>
    add x<fhead11>, x<fupper>, x<fraw3>, lsl #32
    add x<fhead13>, x<fraw3>, x<fwide>
    // Clear one low half of column 3. Its overflow is already in the
    // carry from adding the two complete 128-bit heads.
    and x<nc3>, x<fhead03>, #0xffffffff00000000
    add x<nc3>, x<nc3>, x<fhead13>
    ushr v<nh0>.4s, v<napprox0>.4s, #15
    umov w<fadj>, v<nh0>.s[3]
    add x<nc3>, x<nc3>, x<fadj>, lsl #63
    adds x<nproduct0>, x<fhead00>, x<fhead10>
    adcs x<nproduct1>, x<fhead01>, x<fhead11>
    stp x<nproduct0>, x<nproduct1>, [sp, #176] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #176] // @slothy:reads=[lowpair0]
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<fprev>.16b, v<nh0>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<fprev>.2d, #31
    uzp1 v<f0par0g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    umlal v<neven1>.2d, v<f0par0g0>.2s, v<f0b1>.s[0]
    uzp2 v<f0par1g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    ext v<f0slide1g0>.16b, v<nzero>.16b, v<f0par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[1]
    ext v<f0slide0g0>.16b, v<nzero>.16b, v<f0par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[2]
    uzp1 v<f1par0g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    umlal v<neven1>.2d, v<f1par0g0>.2s, v<f1b1>.s[0]
    uzp2 v<f1par1g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    ext v<f1slide1g0>.16b, v<nzero>.16b, v<f1par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[1]
    ext v<f1slide0g0>.16b, v<nzero>.16b, v<f1par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[2]
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umlal v<nodd1>.2d, v<f0par1g0>.2s, v<f0b1>.s[0]
    umlal v<nodd1>.2d, v<f0par0g0>.2s, v<f0b1>.s[1]
    umlal2 v<nodd1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[2]
    umlal2 v<nodd1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[3]
    umlal v<nodd1>.2d, v<f1par1g0>.2s, v<f1b1>.s[0]
    umlal v<nodd1>.2d, v<f1par0g0>.2s, v<f1b1>.s[1]
    umlal2 v<nodd1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[2]
    umlal2 v<nodd1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[3]
    stp q<neven1>, q<nodd1>, [sp, #336] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #336] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #352] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #4] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl0>, w<fr3>, x<nc4>
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [x1, #12] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl0>, w<fr1>, x<nc4>
    umaddl x<nc5>, w<fl0>, w<fr2>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr3>, x<nc6>
    umaddl x<nc4>, w<fl1>, w<fr0>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr1>, x<nc5>
    umaddl x<nc6>, w<fl1>, w<fr2>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr3>, x<nc7>
    ldp w<fl0>, w<fl1>, [x1, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr0>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr1>, x<nc6>
    umaddl x<nc7>, w<fl0>, w<fr2>, x<nc7>
    umaddl x<nc6>, w<fl1>, w<fr0>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr1>, x<nc7>
    ldr w<fl0>, [x1, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc7>, w<fl0>, w<fr0>, x<nc7>
    ldp w<fr0>, w<fr1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [sp, #132] // @slothy:reads=[negativeb]
    umaddl x<nc4>, w<fl0>, w<fr3>, x<nc4>
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [sp, #140] // @slothy:reads=[negativeb]
    umaddl x<nc4>, w<fl0>, w<fr1>, x<nc4>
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
    extr x<fshift>, x<nc5>, x<nc3>, #32
    adcs x<nproduct2>, x<nc4>, x<fshift>
    extr x<fshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<fshift>
    stp x<nproduct2>, x<nproduct3>, [sp, #192] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #192] // @slothy:reads=[lowpair1]
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<fprev>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<fprev>.2d, #31
    umlal2 v<neven2>.2d, v<f0par0g0>.4s, v<f0b1>.s[0]
    uzp2 v<f0par1g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide1g1>.16b, v<f0par1g0>.16b, v<f0par1g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[1]
    uzp1 v<f0par0g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide0g1>.16b, v<f0par0g0>.16b, v<f0par0g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[2]
    umlal v<neven2>.2d, v<f0par1g0>.2s, v<f0b1>.s[3]
    umlal v<neven2>.2d, v<f0par0g0>.2s, v<f0b2>.s[0]
    umlal2 v<neven2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[1]
    umlal2 v<neven2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[2]
    umlal2 v<neven2>.2d, v<f1par0g0>.4s, v<f1b1>.s[0]
    uzp2 v<f1par1g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide1g1>.16b, v<f1par1g0>.16b, v<f1par1g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[1]
    uzp1 v<f1par0g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide0g1>.16b, v<f1par0g0>.16b, v<f1par0g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[2]
    umlal v<neven2>.2d, v<f1par1g0>.2s, v<f1b1>.s[3]
    umlal v<neven2>.2d, v<f1par0g0>.2s, v<f1b2>.s[0]
    umlal2 v<neven2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[1]
    umlal2 v<neven2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[2]
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umlal2 v<nodd2>.2d, v<f0par1g0>.4s, v<f0b1>.s[0]
    umlal2 v<nodd2>.2d, v<f0par0g0>.4s, v<f0b1>.s[1]
    umlal v<nodd2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[2]
    umlal v<nodd2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[3]
    umlal v<nodd2>.2d, v<f0par1g0>.2s, v<f0b2>.s[0]
    umlal v<nodd2>.2d, v<f0par0g0>.2s, v<f0b2>.s[1]
    umlal2 v<nodd2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[2]
    umlal2 v<nodd2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[3]
    umlal2 v<nodd2>.2d, v<f1par1g0>.4s, v<f1b1>.s[0]
    umlal2 v<nodd2>.2d, v<f1par0g0>.4s, v<f1b1>.s[1]
    umlal v<nodd2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[2]
    umlal v<nodd2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[3]
    umlal v<nodd2>.2d, v<f1par1g0>.2s, v<f1b2>.s[0]
    umlal v<nodd2>.2d, v<f1par0g0>.2s, v<f1b2>.s[1]
    umlal2 v<nodd2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[2]
    umlal2 v<nodd2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[3]
    stp q<neven2>, q<nodd2>, [sp, #304] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #304] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #320] // @slothy:reads=[neonpair0]
    ldp w<fr0>, w<fr1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr3>, x<nc8>
    umaddl x<nc8>, w<fl1>, w<fr2>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr3>, x<nc9>
    ldp w<fl0>, w<fl1>, [x1, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr1>, x<nc8>
    umaddl x<nc9>, w<fl0>, w<fr2>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr3>, x<nc10>
    umaddl x<nc8>, w<fl1>, w<fr0>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr1>, x<nc9>
    umaddl x<nc10>, w<fl1>, w<fr2>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr3>, x<nc11>
    ldp w<fl0>, w<fl1>, [x1, #36] // @slothy:reads=[field_buffers]
    umaddl x<nc9>, w<fl0>, w<fr0>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr1>, x<nc10>
    umaddl x<nc11>, w<fl0>, w<fr2>, x<nc11>
    umaddl x<nc10>, w<fl1>, w<fr0>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr1>, x<nc11>
    ldr w<fl0>, [x1, #44] // @slothy:reads=[field_buffers]
    umaddl x<nc11>, w<fl0>, w<fr0>, x<nc11>
    ldp w<fr0>, w<fr1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #56] // @slothy:reads=[field_buffers]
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
    stp x<nproduct4>, x<nproduct5>, [sp, #208] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #208] // @slothy:reads=[lowpair2]
    umull v<neven3>.2d, v<f0par0g1>.2s, v<f0b1>.s[0]
    umlal2 v<neven3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[1]
    umlal2 v<neven3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[2]
    umlal2 v<neven3>.2d, v<f0par1g0>.4s, v<f0b1>.s[3]
    umlal2 v<neven3>.2d, v<f0par0g0>.4s, v<f0b2>.s[0]
    umlal v<neven3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[1]
    umlal v<neven3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[2]
    umlal v<neven3>.2d, v<f0par1g0>.2s, v<f0b2>.s[3]
    umlal v<neven3>.2d, v<f1par0g1>.2s, v<f1b1>.s[0]
    umlal2 v<neven3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[1]
    umlal2 v<neven3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[2]
    umlal2 v<neven3>.2d, v<f1par1g0>.4s, v<f1b1>.s[3]
    umlal2 v<neven3>.2d, v<f1par0g0>.4s, v<f1b2>.s[0]
    umlal v<neven3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[1]
    umlal v<neven3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[2]
    umlal v<neven3>.2d, v<f1par1g0>.2s, v<f1b2>.s[3]
    umull v<nodd3>.2d, v<f0par1g1>.2s, v<f0b1>.s[0]
    umlal v<nodd3>.2d, v<f0par0g1>.2s, v<f0b1>.s[1]
    umlal2 v<nodd3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[2]
    umlal2 v<nodd3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[3]
    umlal2 v<nodd3>.2d, v<f0par1g0>.4s, v<f0b2>.s[0]
    umlal2 v<nodd3>.2d, v<f0par0g0>.4s, v<f0b2>.s[1]
    umlal v<nodd3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[2]
    umlal v<nodd3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[3]
    umlal v<nodd3>.2d, v<f1par1g1>.2s, v<f1b1>.s[0]
    umlal v<nodd3>.2d, v<f1par0g1>.2s, v<f1b1>.s[1]
    umlal2 v<nodd3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[2]
    umlal2 v<nodd3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[3]
    umlal2 v<nodd3>.2d, v<f1par1g0>.4s, v<f1b2>.s[0]
    umlal2 v<nodd3>.2d, v<f1par0g0>.4s, v<f1b2>.s[1]
    umlal v<nodd3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[2]
    umlal v<nodd3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[3]
    stp q<neven3>, q<nodd3>, [sp, #336] // @slothy:writes=[neonpair1]
    ldp x<nrsc0>, x<nrsc2>, [sp, #336] // @slothy:reads=[neonpair1]
    ldp x<nrsc1>, x<nrsc3>, [sp, #352] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #36] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr3>, x<nrsc0>
    umaddl x<nrsc0>, w<fl1>, w<fr2>, x<nrsc0>
    umaddl x<nrsc1>, w<fl1>, w<fr3>, x<nrsc1>
    ldr w<fl0>, [x1, #44] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr1>, x<nrsc0>
    umaddl x<nrsc1>, w<fl0>, w<fr2>, x<nrsc1>
    umaddl x<nrsc2>, w<fl0>, w<fr3>, x<nrsc2>
    ldp w<fr0>, w<fr1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #56] // @slothy:reads=[field_buffers]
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
    ext v<f0slide1g2>.16b, v<f0par1g1>.16b, v<nzero>.16b, #4
    umull v<nre1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[1]
    ext v<f0slide0g2>.16b, v<f0par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[2]
    umlal v<nre1a0>.2d, v<f0par1g1>.2s, v<f0b1>.s[3]
    umlal v<nre1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[0]
    umlal2 v<nre1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[1]
    umlal2 v<nre1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f0par1g0>.4s, v<f0b2>.s[3]
    ext v<f1slide1g2>.16b, v<f1par1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[1]
    ext v<f1slide0g2>.16b, v<f1par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[2]
    umlal v<nre1a0>.2d, v<f1par1g1>.2s, v<f1b1>.s[3]
    umlal v<nre1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[0]
    umlal2 v<nre1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[1]
    umlal2 v<nre1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f1par1g0>.4s, v<f1b2>.s[3]
    umull v<nro1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[2]
    umlal v<nro1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[3]
    umlal v<nro1a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[0]
    umlal v<nro1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[1]
    umlal2 v<nro1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[2]
    umlal2 v<nro1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[3]
    umlal v<nro1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[2]
    umlal v<nro1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[3]
    umlal v<nro1a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[0]
    umlal v<nro1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[1]
    umlal2 v<nro1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[2]
    umlal2 v<nro1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[3]
    umull v<nre2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[1]
    umlal v<nre2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[2]
    umlal v<nre2a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[3]
    umlal v<nre2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[1]
    umlal v<nre2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[2]
    umlal v<nre2a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[3]
    umull v<nro2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[2]
    umlal v<nro2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[3]
    umlal v<nro2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[2]
    umlal v<nro2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[3]
    // V=sum(x_i*d_i)+2^16*sum(top8(x_i)*e_i). Compute both byte dots.
    uzp2 v<rxh0>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<rxh1>.8h, v<nrl2>.8h, v<nzero>.8h
    uzp2 v<rxtop>.16b, v<rxh0>.16b, v<rxh1>.16b
    movi v<rqbytes>.16b, #0
    ldp q<nrk56>, q<nrk57>, [x26, #864] // @slothy:reads=[neonconstants]
    ldr q<nrk58>, [x26, #896] // @slothy:reads=[neonconstants]
    udot v<rqbytes>.4s, v<nrk56>.16b, v<rxtop>.4b[0]
    udot v<rqbytes>.4s, v<nrk57>.16b, v<rxtop>.4b[1]
    udot v<rqbytes>.4s, v<nrk58>.16b, v<rxtop>.4b[2]
    umov w<rdot>, v<rqbytes>.s[0]
    umov w<repsilon>, v<rqbytes>.s[1]
    ldp q<nrk12>, q<nrk13>, [x26, #224] // @slothy:reads=[neonconstants]
    ldr q<nrk14>, [x26, #256] // @slothy:reads=[neonconstants]
    umull v<rqeven>.2d, v<nrl0>.2s, v<nrk12>.2s
    umull2 v<rqodd>.2d, v<nrl0>.4s, v<nrk12>.4s
    umlal v<rqeven>.2d, v<nrl1>.2s, v<nrk13>.2s
    umlal2 v<rqodd>.2d, v<nrl1>.4s, v<nrk13>.4s
    umlal v<rqeven>.2d, v<nrl2>.2s, v<nrk14>.2s
    umlal2 v<rqodd>.2d, v<nrl2>.4s, v<nrk14>.4s
    addp v<rqsum>.2d, v<rqeven>.2d, v<rqodd>.2d
    addp v<rqall>.2d, v<rqsum>.2d, v<rqsum>.2d
    umov x<rraw>, v<rqall>.d[0]
    // Recover V/S with the top-byte correction, then split 30+5.
    sub x<rqtail>, x<rraw>, x<rdot>, lsl #48
    add x<rqtail>, x<rqtail>, x<repsilon>, lsl #16
    lsr x<rqpre>, x<rqtail>, #32
    add x<rqfull>, x<rqpre>, x<rdot>, lsl #16
    and x<rqword>, x<rqfull>, #1073741823
    lsr x<rqhigh>, x<rqfull>, #30
    add x<rqjoined>, x<rqword>, x<rqhigh>, lsl #32
    dup v<rqpair>.2d, x<rqjoined>
    ldp q<nrk50>, q<nrk51>, [x26, #816] // @slothy:reads=[neonconstants]
    ldr q<nrk52>, [x26, #848] // @slothy:reads=[neonconstants]
    udot v<napprox5>.4s, v<nrk50>.16b, v<rxtop>.4b[0]
    udot v<napprox5>.4s, v<nrk51>.16b, v<rxtop>.4b[1]
    udot v<napprox5>.4s, v<nrk52>.16b, v<rxtop>.4b[2]
    ldp q<nrk44>, q<nrk45>, [x26, #720] // @slothy:reads=[neonconstants]
    ldr q<nrk46>, [x26, #752] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk44>.16b, v<rxtop>.4b[0]
    udot v<napprox3>.4s, v<nrk45>.16b, v<rxtop>.4b[1]
    udot v<napprox3>.4s, v<nrk46>.16b, v<rxtop>.4b[2]
    ldp q<nrk47>, q<nrk48>, [x26, #768] // @slothy:reads=[neonconstants]
    ldr q<nrk49>, [x26, #800] // @slothy:reads=[neonconstants]
    udot v<napprox4>.4s, v<nrk47>.16b, v<rxtop>.4b[0]
    udot v<napprox4>.4s, v<nrk48>.16b, v<rxtop>.4b[1]
    udot v<napprox4>.4s, v<nrk49>.16b, v<rxtop>.4b[2]
    // Add x_i*C_i to the raw upper product before projection.
    ldp w<nrxs0>, w<nrxs1>, [sp, #176] // @slothy:reads=[lowpair0]
    ldp q<nrk16>, q<nrk17>, [x26, #272] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk16>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk16>.4s, v<nrl0>.s[0]
    umlal v<nre2a0>.2d, v<nrk17>.2s, v<nrl0>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk17>.4s, v<nrl0>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #0] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs0>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs0>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #8] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs0>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs0>, w<nrcol1>, x<nrsc3>
    ldp q<nrk18>, q<nrk19>, [x26, #304] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk18>.2s, v<nrl0>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl0>.s[1]
    umlal v<nre2a0>.2d, v<nrk19>.2s, v<nrl0>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk19>.4s, v<nrl0>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #16] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs1>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs1>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #24] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs1>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs1>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs2>, w<nrxs3>, [sp, #184] // @slothy:reads=[lowpair0]
    ldp q<nrk20>, q<nrk21>, [x26, #336] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk20>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk20>.4s, v<nrl0>.s[2]
    umlal v<nre2a0>.2d, v<nrk21>.2s, v<nrl0>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk21>.4s, v<nrl0>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #32] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs2>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs2>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #40] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs2>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs2>, w<nrcol1>, x<nrsc3>
    ldp q<nrk22>, q<nrk23>, [x26, #368] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk22>.2s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl0>.s[3]
    umlal v<nre2a0>.2d, v<nrk23>.2s, v<nrl0>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk23>.4s, v<nrl0>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #48] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs3>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs3>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs3>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs3>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs4>, w<nrxs5>, [sp, #192] // @slothy:reads=[lowpair1]
    ldp q<nrk24>, q<nrk25>, [x26, #400] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk24>.4s, v<nrl1>.s[0]
    umlal v<nre2a0>.2d, v<nrk25>.2s, v<nrl1>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk25>.4s, v<nrl1>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs4>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs4>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs4>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs4>, w<nrcol1>, x<nrsc3>
    ldp q<nrk26>, q<nrk27>, [x26, #432] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl1>.s[1]
    umlal v<nre2a0>.2d, v<nrk27>.2s, v<nrl1>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk27>.4s, v<nrl1>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs5>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs5>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs5>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs5>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs6>, w<nrxs7>, [sp, #200] // @slothy:reads=[lowpair1]
    ldp q<nrk28>, q<nrk29>, [x26, #464] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk28>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk28>.4s, v<nrl1>.s[2]
    umlal v<nre2a0>.2d, v<nrk29>.2s, v<nrl1>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk29>.4s, v<nrl1>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #96] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs6>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs6>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs6>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs6>, w<nrcol1>, x<nrsc3>
    ldp q<nrk30>, q<nrk31>, [x26, #496] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk30>.2s, v<nrl1>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk30>.4s, v<nrl1>.s[3]
    umlal v<nre2a0>.2d, v<nrk31>.2s, v<nrl1>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk31>.4s, v<nrl1>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs7>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs7>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #120] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs7>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs7>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs8>, w<nrxs9>, [sp, #208] // @slothy:reads=[lowpair2]
    ldp q<nrk32>, q<nrk33>, [x26, #528] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk32>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk32>.4s, v<nrl2>.s[0]
    umlal v<nre2a0>.2d, v<nrk33>.2s, v<nrl2>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk33>.4s, v<nrl2>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs8>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs8>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs8>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs8>, w<nrcol1>, x<nrsc3>
    ldp q<nrk34>, q<nrk35>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk34>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk34>.4s, v<nrl2>.s[1]
    umlal v<nre2a0>.2d, v<nrk35>.2s, v<nrl2>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk35>.4s, v<nrl2>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs9>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs9>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs9>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs9>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs10>, w<nrxs11>, [sp, #216] // @slothy:reads=[lowpair2]
    ldp q<nrk36>, q<nrk37>, [x26, #592] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk36>.2s, v<nrl2>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk36>.4s, v<nrl2>.s[2]
    umlal v<nre2a0>.2d, v<nrk37>.2s, v<nrl2>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk37>.4s, v<nrl2>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs10>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs10>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs10>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs10>, w<nrcol1>, x<nrsc3>
    ldp q<nrk38>, q<nrk39>, [x26, #624] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk38>.2s, v<nrl2>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk38>.4s, v<nrl2>.s[3]
    umlal v<nre2a0>.2d, v<nrk39>.2s, v<nrl2>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk39>.4s, v<nrl2>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs11>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs11>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs11>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs11>, w<nrcol1>, x<nrsc3>
    // Up to 34 raw product and matrix terms share a byte projection.
    // max digit of R-p = 0xe5feee15. With the 30+5 correction the
    // total column is bounded by 0.989712*2^64.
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
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<rprevh>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh4>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<radje>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<radjo>.2d
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<rprevh>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh5>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<radje>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<radjo>.2d
    // The two corrections use C = R-p and (C << 30) mod R.
    ldp w<bl0>, w<bl2>, [x26, #192] // @slothy:reads=[neonconstants]
    ldp w<bl1>, w<bl3>, [x26, #200] // @slothy:reads=[neonconstants]
    ldp w<bh0>, w<bh2>, [x26, #208] // @slothy:reads=[neonconstants]
    ldp w<bh1>, w<bh3>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<rqword>, w<bl0>, x<nrsc0>
    umaddl x<nrsc0>, w<rqhigh>, w<bh0>, x<nrsc0>
    umaddl x<nrsc1>, w<rqword>, w<bl1>, x<nrsc1>
    umaddl x<nrsc1>, w<rqhigh>, w<bh1>, x<nrsc1>
    umaddl x<nrsc2>, w<rqword>, w<bl2>, x<nrsc2>
    umaddl x<nrsc2>, w<rqhigh>, w<bh2>, x<nrsc2>
    umaddl x<nrsc3>, w<rqword>, w<bl3>, x<nrsc3>
    umaddl x<nrsc3>, w<rqhigh>, w<bh3>, x<nrsc3>
    ldp q<nrk40>, q<nrk41>, [x26, #656] // @slothy:reads=[neonconstants]
    ldp q<nrk42>, q<nrk43>, [x26, #688] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk40>.2s, v<rqpair>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk40>.4s, v<rqpair>.s[0]
    umlal v<nre1a0>.2d, v<nrk42>.2s, v<rqpair>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk42>.4s, v<rqpair>.s[1]
    umlal v<nre2a0>.2d, v<nrk41>.2s, v<rqpair>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk41>.4s, v<rqpair>.s[0]
    umlal v<nre2a0>.2d, v<nrk43>.2s, v<rqpair>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk43>.4s, v<rqpair>.s[1]
    // Combine all twelve columns in one scalar carry sweep.
    lsl x<nrshift>, x<nrsc1>, #32
    adds x<nrword0>, x<nrsc0>, x<nrshift>
    extr x<nrshift>, x<nrsc3>, x<nrsc1>, #32
    adcs x<nrword1>, x<nrsc2>, x<nrshift>
    stp q<nre1a0>, q<nro1a0>, [sp, #240] // @slothy:writes=[redcpair0]
    ldp x<nrv1d0>, x<nrv1d2>, [sp, #240] // @slothy:reads=[redcpair0]
    ldp x<nrv1d1>, x<nrv1d3>, [sp, #256] // @slothy:reads=[redcpair0]
    extr x<nrshift>, x<nrv1d1>, x<nrsc3>, #32
    adcs x<nrword2>, x<nrv1d0>, x<nrshift>
    extr x<nrshift>, x<nrv1d3>, x<nrv1d1>, #32
    adcs x<nrword3>, x<nrv1d2>, x<nrshift>
    stp q<nre2a0>, q<nro2a0>, [sp, #272] // @slothy:writes=[redcpair1]
    ldp x<nrv2d0>, x<nrv2d2>, [sp, #272] // @slothy:reads=[redcpair1]
    ldp x<nrv2d1>, x<nrv2d3>, [sp, #288] // @slothy:reads=[redcpair1]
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
slothy_zone0_end:

    // Imaginary coefficient.
    add x0, x27, #48
slothy_zone1_begin:
    // U is the sum of both top-byte convolutions, h=floor(U/2^15).
    // P_i=C_i-h_i*2^63+h_(i-1)*2^31 for the summed product columns.
    // The low columns have at most 24 terms. Carry only these twelve.
    movi v<nzero>.16b, #0
    ldp q<f0a0>, q<f0a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<f0a2>, [x1, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f0ahi0>.8h, v<f0a0>.8h, v<f0a1>.8h
    uzp2 v<f0ahi1>.8h, v<f0a2>.8h, v<nzero>.8h
    uzp2 v<f0atop>.16b, v<f0ahi0>.16b, v<f0ahi1>.16b
    ldp q<f0b0>, q<f0b1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<f0b2>, [x2, #80] // @slothy:reads=[field_buffers]
    uzp2 v<f0bhi0>.8h, v<f0b0>.8h, v<f0b1>.8h
    uzp2 v<f0bhi1>.8h, v<f0b2>.8h, v<nzero>.8h
    uzp2 v<f0btop>.16b, v<f0bhi0>.16b, v<f0bhi1>.16b
    ldr q<npick0>, .Lbls_neon_pick0
    tbl v<f0set0>.16b, {v<f0btop>.16b}, v<npick0>.16b
    movi v<napprox0>.16b, #0
    udot v<napprox0>.4s, v<f0set0>.16b, v<f0atop>.4b[0]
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
    ldp q<f1a0>, q<f1a1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<f1a2>, [x1, #80] // @slothy:reads=[field_buffers]
    uzp2 v<f1ahi0>.8h, v<f1a0>.8h, v<f1a1>.8h
    uzp2 v<f1ahi1>.8h, v<f1a2>.8h, v<nzero>.8h
    uzp2 v<f1atop>.16b, v<f1ahi0>.16b, v<f1ahi1>.16b
    ldp q<f1b0>, q<f1b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<f1b2>, [x2, #32] // @slothy:reads=[field_buffers]
    uzp2 v<f1bhi0>.8h, v<f1b0>.8h, v<f1b1>.8h
    uzp2 v<f1bhi1>.8h, v<f1b2>.8h, v<nzero>.8h
    uzp2 v<f1btop>.16b, v<f1bhi0>.16b, v<f1bhi1>.16b
    tbl v<f1set0>.16b, {v<f1btop>.16b}, v<npick0>.16b
    udot v<napprox0>.4s, v<f1set0>.16b, v<f1atop>.4b[0]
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
    ldr x<fhead0la>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr x<fhead0lb>, [x2, #48] // @slothy:reads=[field_buffers]
    mul x<fhead00>, x<fhead0la>, x<fhead0lb>
    umulh x<fupper>, x<fhead0la>, x<fhead0lb>
    ldp w<fa0>, w<fa1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp w<fb0>, w<fb1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fa2>, w<fa3>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp w<fb2>, w<fb3>, [x2, #56] // @slothy:reads=[field_buffers]
    umull x<fterm>, w<fa2>, w<fb0>
    adds x<fupper>, x<fupper>, x<fterm>
    cset x<fwide>, cs
    umull x<fterm>, w<fa0>, w<fb2>
    adds x<fupper>, x<fupper>, x<fterm>
    adc x<fwide>, x<fwide>, xzr
    extr x<fwide>, x<fwide>, x<fupper>, #32
    umull x<fraw3>, w<fa3>, w<fb0>
    umaddl x<fraw3>, w<fa2>, w<fb1>, x<fraw3>
    umaddl x<fraw3>, w<fa1>, w<fb2>, x<fraw3>
    umaddl x<fraw3>, w<fa0>, w<fb3>, x<fraw3>
    add x<fhead01>, x<fupper>, x<fraw3>, lsl #32
    add x<fhead03>, x<fraw3>, x<fwide>
    ldr x<fhead1la>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr x<fhead1lb>, [x2, #0] // @slothy:reads=[field_buffers]
    mul x<fhead10>, x<fhead1la>, x<fhead1lb>
    umulh x<fupper>, x<fhead1la>, x<fhead1lb>
    ldp w<fa0>, w<fa1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp w<fb0>, w<fb1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fa2>, w<fa3>, [x1, #56] // @slothy:reads=[field_buffers]
    ldp w<fb2>, w<fb3>, [x2, #8] // @slothy:reads=[field_buffers]
    umull x<fterm>, w<fa2>, w<fb0>
    adds x<fupper>, x<fupper>, x<fterm>
    cset x<fwide>, cs
    umull x<fterm>, w<fa0>, w<fb2>
    adds x<fupper>, x<fupper>, x<fterm>
    adc x<fwide>, x<fwide>, xzr
    extr x<fwide>, x<fwide>, x<fupper>, #32
    umull x<fraw3>, w<fa3>, w<fb0>
    umaddl x<fraw3>, w<fa2>, w<fb1>, x<fraw3>
    umaddl x<fraw3>, w<fa1>, w<fb2>, x<fraw3>
    umaddl x<fraw3>, w<fa0>, w<fb3>, x<fraw3>
    add x<fhead11>, x<fupper>, x<fraw3>, lsl #32
    add x<fhead13>, x<fraw3>, x<fwide>
    // Clear one low half of column 3. Its overflow is already in the
    // carry from adding the two complete 128-bit heads.
    and x<nc3>, x<fhead03>, #0xffffffff00000000
    add x<nc3>, x<nc3>, x<fhead13>
    ushr v<nh0>.4s, v<napprox0>.4s, #15
    umov w<fadj>, v<nh0>.s[3]
    add x<nc3>, x<nc3>, x<fadj>, lsl #63
    adds x<nproduct0>, x<fhead00>, x<fhead10>
    adcs x<nproduct1>, x<fhead01>, x<fhead11>
    stp x<nproduct0>, x<nproduct1>, [sp, #128] // @slothy:writes=[lowpair0]
    ldr q<nrl0>, [sp, #128] // @slothy:reads=[lowpair0]
    ushr v<nh1>.4s, v<napprox1>.4s, #15
    ext v<fprev>.16b, v<nh0>.16b, v<nh1>.16b, #12
    shl v<neven1>.2d, v<fprev>.2d, #31
    uzp1 v<f0par0g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    umlal v<neven1>.2d, v<f0par0g0>.2s, v<f0b1>.s[0]
    uzp2 v<f0par1g0>.4s, v<f0a0>.4s, v<f0a1>.4s
    ext v<f0slide1g0>.16b, v<nzero>.16b, v<f0par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[1]
    ext v<f0slide0g0>.16b, v<nzero>.16b, v<f0par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[2]
    uzp1 v<f1par0g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    umlal v<neven1>.2d, v<f1par0g0>.2s, v<f1b1>.s[0]
    uzp2 v<f1par1g0>.4s, v<f1a0>.4s, v<f1a1>.4s
    ext v<f1slide1g0>.16b, v<nzero>.16b, v<f1par1g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[1]
    ext v<f1slide0g0>.16b, v<nzero>.16b, v<f1par0g0>.16b, #4
    umlal2 v<neven1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[2]
    shl v<nodd1>.2d, v<nh1>.2d, #31
    umlal v<nodd1>.2d, v<f0par1g0>.2s, v<f0b1>.s[0]
    umlal v<nodd1>.2d, v<f0par0g0>.2s, v<f0b1>.s[1]
    umlal2 v<nodd1>.2d, v<f0slide1g0>.4s, v<f0b1>.s[2]
    umlal2 v<nodd1>.2d, v<f0slide0g0>.4s, v<f0b1>.s[3]
    umlal v<nodd1>.2d, v<f1par1g0>.2s, v<f1b1>.s[0]
    umlal v<nodd1>.2d, v<f1par0g0>.2s, v<f1b1>.s[1]
    umlal2 v<nodd1>.2d, v<f1slide1g0>.4s, v<f1b1>.s[2]
    umlal2 v<nodd1>.2d, v<f1slide0g0>.4s, v<f1b1>.s[3]
    stp q<neven1>, q<nodd1>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nc4>, x<nc6>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nc5>, x<nc7>, [sp, #304] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #4] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl0>, w<fr3>, x<nc4>
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [x1, #12] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl0>, w<fr1>, x<nc4>
    umaddl x<nc5>, w<fl0>, w<fr2>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr3>, x<nc6>
    umaddl x<nc4>, w<fl1>, w<fr0>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr1>, x<nc5>
    umaddl x<nc6>, w<fl1>, w<fr2>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr3>, x<nc7>
    ldp w<fl0>, w<fl1>, [x1, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr0>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr1>, x<nc6>
    umaddl x<nc7>, w<fl0>, w<fr2>, x<nc7>
    umaddl x<nc6>, w<fl1>, w<fr0>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr1>, x<nc7>
    ldr w<fl0>, [x1, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc7>, w<fl0>, w<fr0>, x<nc7>
    ldp w<fr0>, w<fr1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #52] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl0>, w<fr3>, x<nc4>
    umaddl x<nc4>, w<fl1>, w<fr2>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr3>, x<nc5>
    ldp w<fl0>, w<fl1>, [x1, #60] // @slothy:reads=[field_buffers]
    umaddl x<nc4>, w<fl0>, w<fr1>, x<nc4>
    umaddl x<nc5>, w<fl0>, w<fr2>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr3>, x<nc6>
    umaddl x<nc4>, w<fl1>, w<fr0>, x<nc4>
    umaddl x<nc5>, w<fl1>, w<fr1>, x<nc5>
    umaddl x<nc6>, w<fl1>, w<fr2>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr3>, x<nc7>
    ldp w<fl0>, w<fl1>, [x1, #68] // @slothy:reads=[field_buffers]
    umaddl x<nc5>, w<fl0>, w<fr0>, x<nc5>
    umaddl x<nc6>, w<fl0>, w<fr1>, x<nc6>
    umaddl x<nc7>, w<fl0>, w<fr2>, x<nc7>
    umaddl x<nc6>, w<fl1>, w<fr0>, x<nc6>
    umaddl x<nc7>, w<fl1>, w<fr1>, x<nc7>
    ldr w<fl0>, [x1, #76] // @slothy:reads=[field_buffers]
    umaddl x<nc7>, w<fl0>, w<fr0>, x<nc7>
    extr x<fshift>, x<nc5>, x<nc3>, #32
    adcs x<nproduct2>, x<nc4>, x<fshift>
    extr x<fshift>, x<nc7>, x<nc5>, #32
    adcs x<nproduct3>, x<nc6>, x<fshift>
    stp x<nproduct2>, x<nproduct3>, [sp, #144] // @slothy:writes=[lowpair1]
    ldr q<nrl1>, [sp, #144] // @slothy:reads=[lowpair1]
    ushr v<nh2>.4s, v<napprox2>.4s, #15
    ext v<fprev>.16b, v<nh1>.16b, v<nh2>.16b, #12
    shl v<neven2>.2d, v<fprev>.2d, #31
    umlal2 v<neven2>.2d, v<f0par0g0>.4s, v<f0b1>.s[0]
    uzp2 v<f0par1g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide1g1>.16b, v<f0par1g0>.16b, v<f0par1g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[1]
    uzp1 v<f0par0g1>.4s, v<f0a2>.4s, v<nzero>.4s
    ext v<f0slide0g1>.16b, v<f0par0g0>.16b, v<f0par0g1>.16b, #4
    umlal v<neven2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[2]
    umlal v<neven2>.2d, v<f0par1g0>.2s, v<f0b1>.s[3]
    umlal v<neven2>.2d, v<f0par0g0>.2s, v<f0b2>.s[0]
    umlal2 v<neven2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[1]
    umlal2 v<neven2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[2]
    umlal2 v<neven2>.2d, v<f1par0g0>.4s, v<f1b1>.s[0]
    uzp2 v<f1par1g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide1g1>.16b, v<f1par1g0>.16b, v<f1par1g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[1]
    uzp1 v<f1par0g1>.4s, v<f1a2>.4s, v<nzero>.4s
    ext v<f1slide0g1>.16b, v<f1par0g0>.16b, v<f1par0g1>.16b, #4
    umlal v<neven2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[2]
    umlal v<neven2>.2d, v<f1par1g0>.2s, v<f1b1>.s[3]
    umlal v<neven2>.2d, v<f1par0g0>.2s, v<f1b2>.s[0]
    umlal2 v<neven2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[1]
    umlal2 v<neven2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[2]
    shl v<nodd2>.2d, v<nh2>.2d, #31
    umlal2 v<nodd2>.2d, v<f0par1g0>.4s, v<f0b1>.s[0]
    umlal2 v<nodd2>.2d, v<f0par0g0>.4s, v<f0b1>.s[1]
    umlal v<nodd2>.2d, v<f0slide1g1>.2s, v<f0b1>.s[2]
    umlal v<nodd2>.2d, v<f0slide0g1>.2s, v<f0b1>.s[3]
    umlal v<nodd2>.2d, v<f0par1g0>.2s, v<f0b2>.s[0]
    umlal v<nodd2>.2d, v<f0par0g0>.2s, v<f0b2>.s[1]
    umlal2 v<nodd2>.2d, v<f0slide1g0>.4s, v<f0b2>.s[2]
    umlal2 v<nodd2>.2d, v<f0slide0g0>.4s, v<f0b2>.s[3]
    umlal2 v<nodd2>.2d, v<f1par1g0>.4s, v<f1b1>.s[0]
    umlal2 v<nodd2>.2d, v<f1par0g0>.4s, v<f1b1>.s[1]
    umlal v<nodd2>.2d, v<f1slide1g1>.2s, v<f1b1>.s[2]
    umlal v<nodd2>.2d, v<f1slide0g1>.2s, v<f1b1>.s[3]
    umlal v<nodd2>.2d, v<f1par1g0>.2s, v<f1b2>.s[0]
    umlal v<nodd2>.2d, v<f1par0g0>.2s, v<f1b2>.s[1]
    umlal2 v<nodd2>.2d, v<f1slide1g0>.4s, v<f1b2>.s[2]
    umlal2 v<nodd2>.2d, v<f1slide0g0>.4s, v<f1b2>.s[3]
    stp q<neven2>, q<nodd2>, [sp, #256] // @slothy:writes=[neonpair0]
    ldp x<nc8>, x<nc10>, [sp, #256] // @slothy:reads=[neonpair0]
    ldp x<nc9>, x<nc11>, [sp, #272] // @slothy:reads=[neonpair0]
    ldp w<fr0>, w<fr1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #20] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr3>, x<nc8>
    umaddl x<nc8>, w<fl1>, w<fr2>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr3>, x<nc9>
    ldp w<fl0>, w<fl1>, [x1, #28] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr1>, x<nc8>
    umaddl x<nc9>, w<fl0>, w<fr2>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr3>, x<nc10>
    umaddl x<nc8>, w<fl1>, w<fr0>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr1>, x<nc9>
    umaddl x<nc10>, w<fl1>, w<fr2>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr3>, x<nc11>
    ldp w<fl0>, w<fl1>, [x1, #36] // @slothy:reads=[field_buffers]
    umaddl x<nc9>, w<fl0>, w<fr0>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr1>, x<nc10>
    umaddl x<nc11>, w<fl0>, w<fr2>, x<nc11>
    umaddl x<nc10>, w<fl1>, w<fr0>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr1>, x<nc11>
    ldr w<fl0>, [x1, #44] // @slothy:reads=[field_buffers]
    umaddl x<nc11>, w<fl0>, w<fr0>, x<nc11>
    ldp w<fr0>, w<fr1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #68] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr3>, x<nc8>
    umaddl x<nc8>, w<fl1>, w<fr2>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr3>, x<nc9>
    ldp w<fl0>, w<fl1>, [x1, #76] // @slothy:reads=[field_buffers]
    umaddl x<nc8>, w<fl0>, w<fr1>, x<nc8>
    umaddl x<nc9>, w<fl0>, w<fr2>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr3>, x<nc10>
    umaddl x<nc8>, w<fl1>, w<fr0>, x<nc8>
    umaddl x<nc9>, w<fl1>, w<fr1>, x<nc9>
    umaddl x<nc10>, w<fl1>, w<fr2>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr3>, x<nc11>
    ldp w<fl0>, w<fl1>, [x1, #84] // @slothy:reads=[field_buffers]
    umaddl x<nc9>, w<fl0>, w<fr0>, x<nc9>
    umaddl x<nc10>, w<fl0>, w<fr1>, x<nc10>
    umaddl x<nc11>, w<fl0>, w<fr2>, x<nc11>
    umaddl x<nc10>, w<fl1>, w<fr0>, x<nc10>
    umaddl x<nc11>, w<fl1>, w<fr1>, x<nc11>
    ldr w<fl0>, [x1, #92] // @slothy:reads=[field_buffers]
    umaddl x<nc11>, w<fl0>, w<fr0>, x<nc11>
    extr x<fshift>, x<nc9>, x<nc7>, #32
    adcs x<nproduct4>, x<nc8>, x<fshift>
    extr x<fshift>, x<nc11>, x<nc9>, #32
    adcs x<nproduct5>, x<nc10>, x<fshift>
    stp x<nproduct4>, x<nproduct5>, [sp, #160] // @slothy:writes=[lowpair2]
    ldr q<nrl2>, [sp, #160] // @slothy:reads=[lowpair2]
    umull v<neven3>.2d, v<f0par0g1>.2s, v<f0b1>.s[0]
    umlal2 v<neven3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[1]
    umlal2 v<neven3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[2]
    umlal2 v<neven3>.2d, v<f0par1g0>.4s, v<f0b1>.s[3]
    umlal2 v<neven3>.2d, v<f0par0g0>.4s, v<f0b2>.s[0]
    umlal v<neven3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[1]
    umlal v<neven3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[2]
    umlal v<neven3>.2d, v<f0par1g0>.2s, v<f0b2>.s[3]
    umlal v<neven3>.2d, v<f1par0g1>.2s, v<f1b1>.s[0]
    umlal2 v<neven3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[1]
    umlal2 v<neven3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[2]
    umlal2 v<neven3>.2d, v<f1par1g0>.4s, v<f1b1>.s[3]
    umlal2 v<neven3>.2d, v<f1par0g0>.4s, v<f1b2>.s[0]
    umlal v<neven3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[1]
    umlal v<neven3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[2]
    umlal v<neven3>.2d, v<f1par1g0>.2s, v<f1b2>.s[3]
    umull v<nodd3>.2d, v<f0par1g1>.2s, v<f0b1>.s[0]
    umlal v<nodd3>.2d, v<f0par0g1>.2s, v<f0b1>.s[1]
    umlal2 v<nodd3>.2d, v<f0slide1g1>.4s, v<f0b1>.s[2]
    umlal2 v<nodd3>.2d, v<f0slide0g1>.4s, v<f0b1>.s[3]
    umlal2 v<nodd3>.2d, v<f0par1g0>.4s, v<f0b2>.s[0]
    umlal2 v<nodd3>.2d, v<f0par0g0>.4s, v<f0b2>.s[1]
    umlal v<nodd3>.2d, v<f0slide1g1>.2s, v<f0b2>.s[2]
    umlal v<nodd3>.2d, v<f0slide0g1>.2s, v<f0b2>.s[3]
    umlal v<nodd3>.2d, v<f1par1g1>.2s, v<f1b1>.s[0]
    umlal v<nodd3>.2d, v<f1par0g1>.2s, v<f1b1>.s[1]
    umlal2 v<nodd3>.2d, v<f1slide1g1>.4s, v<f1b1>.s[2]
    umlal2 v<nodd3>.2d, v<f1slide0g1>.4s, v<f1b1>.s[3]
    umlal2 v<nodd3>.2d, v<f1par1g0>.4s, v<f1b2>.s[0]
    umlal2 v<nodd3>.2d, v<f1par0g0>.4s, v<f1b2>.s[1]
    umlal v<nodd3>.2d, v<f1slide1g1>.2s, v<f1b2>.s[2]
    umlal v<nodd3>.2d, v<f1slide0g1>.2s, v<f1b2>.s[3]
    stp q<neven3>, q<nodd3>, [sp, #288] // @slothy:writes=[neonpair1]
    ldp x<nrsc0>, x<nrsc2>, [sp, #288] // @slothy:reads=[neonpair1]
    ldp x<nrsc1>, x<nrsc3>, [sp, #304] // @slothy:reads=[neonpair1]
    ldp w<fr0>, w<fr1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #56] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #36] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr3>, x<nrsc0>
    umaddl x<nrsc0>, w<fl1>, w<fr2>, x<nrsc0>
    umaddl x<nrsc1>, w<fl1>, w<fr3>, x<nrsc1>
    ldr w<fl0>, [x1, #44] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr1>, x<nrsc0>
    umaddl x<nrsc1>, w<fl0>, w<fr2>, x<nrsc1>
    umaddl x<nrsc2>, w<fl0>, w<fr3>, x<nrsc2>
    ldp w<fr0>, w<fr1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp w<fr2>, w<fr3>, [x2, #8] // @slothy:reads=[field_buffers]
    ldp w<fl0>, w<fl1>, [x1, #84] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr3>, x<nrsc0>
    umaddl x<nrsc0>, w<fl1>, w<fr2>, x<nrsc0>
    umaddl x<nrsc1>, w<fl1>, w<fr3>, x<nrsc1>
    ldr w<fl0>, [x1, #92] // @slothy:reads=[field_buffers]
    umaddl x<nrsc0>, w<fl0>, w<fr1>, x<nrsc0>
    umaddl x<nrsc1>, w<fl0>, w<fr2>, x<nrsc1>
    umaddl x<nrsc2>, w<fl0>, w<fr3>, x<nrsc2>
    lsr x<fcarry>, x<nc11>, #32
    adc x<nrsc0>, x<nrsc0>, x<fcarry>
    ext v<f0slide1g2>.16b, v<f0par1g1>.16b, v<nzero>.16b, #4
    umull v<nre1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[1]
    ext v<f0slide0g2>.16b, v<f0par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[2]
    umlal v<nre1a0>.2d, v<f0par1g1>.2s, v<f0b1>.s[3]
    umlal v<nre1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[0]
    umlal2 v<nre1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[1]
    umlal2 v<nre1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f0par1g0>.4s, v<f0b2>.s[3]
    ext v<f1slide1g2>.16b, v<f1par1g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[1]
    ext v<f1slide0g2>.16b, v<f1par0g1>.16b, v<nzero>.16b, #4
    umlal v<nre1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[2]
    umlal v<nre1a0>.2d, v<f1par1g1>.2s, v<f1b1>.s[3]
    umlal v<nre1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[0]
    umlal2 v<nre1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[1]
    umlal2 v<nre1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[2]
    umlal2 v<nre1a0>.2d, v<f1par1g0>.4s, v<f1b2>.s[3]
    umull v<nro1a0>.2d, v<f0slide1g2>.2s, v<f0b1>.s[2]
    umlal v<nro1a0>.2d, v<f0slide0g2>.2s, v<f0b1>.s[3]
    umlal v<nro1a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[0]
    umlal v<nro1a0>.2d, v<f0par0g1>.2s, v<f0b2>.s[1]
    umlal2 v<nro1a0>.2d, v<f0slide1g1>.4s, v<f0b2>.s[2]
    umlal2 v<nro1a0>.2d, v<f0slide0g1>.4s, v<f0b2>.s[3]
    umlal v<nro1a0>.2d, v<f1slide1g2>.2s, v<f1b1>.s[2]
    umlal v<nro1a0>.2d, v<f1slide0g2>.2s, v<f1b1>.s[3]
    umlal v<nro1a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[0]
    umlal v<nro1a0>.2d, v<f1par0g1>.2s, v<f1b2>.s[1]
    umlal2 v<nro1a0>.2d, v<f1slide1g1>.4s, v<f1b2>.s[2]
    umlal2 v<nro1a0>.2d, v<f1slide0g1>.4s, v<f1b2>.s[3]
    umull v<nre2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[1]
    umlal v<nre2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[2]
    umlal v<nre2a0>.2d, v<f0par1g1>.2s, v<f0b2>.s[3]
    umlal v<nre2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[1]
    umlal v<nre2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[2]
    umlal v<nre2a0>.2d, v<f1par1g1>.2s, v<f1b2>.s[3]
    umull v<nro2a0>.2d, v<f0slide1g2>.2s, v<f0b2>.s[2]
    umlal v<nro2a0>.2d, v<f0slide0g2>.2s, v<f0b2>.s[3]
    umlal v<nro2a0>.2d, v<f1slide1g2>.2s, v<f1b2>.s[2]
    umlal v<nro2a0>.2d, v<f1slide0g2>.2s, v<f1b2>.s[3]
    // V=sum(x_i*d_i)+2^16*sum(top8(x_i)*e_i). Compute both byte dots.
    uzp2 v<rxh0>.8h, v<nrl0>.8h, v<nrl1>.8h
    uzp2 v<rxh1>.8h, v<nrl2>.8h, v<nzero>.8h
    uzp2 v<rxtop>.16b, v<rxh0>.16b, v<rxh1>.16b
    movi v<rqbytes>.16b, #0
    ldp q<nrk56>, q<nrk57>, [x26, #864] // @slothy:reads=[neonconstants]
    ldr q<nrk58>, [x26, #896] // @slothy:reads=[neonconstants]
    udot v<rqbytes>.4s, v<nrk56>.16b, v<rxtop>.4b[0]
    udot v<rqbytes>.4s, v<nrk57>.16b, v<rxtop>.4b[1]
    udot v<rqbytes>.4s, v<nrk58>.16b, v<rxtop>.4b[2]
    umov w<rdot>, v<rqbytes>.s[0]
    umov w<repsilon>, v<rqbytes>.s[1]
    ldp q<nrk12>, q<nrk13>, [x26, #224] // @slothy:reads=[neonconstants]
    ldr q<nrk14>, [x26, #256] // @slothy:reads=[neonconstants]
    umull v<rqeven>.2d, v<nrl0>.2s, v<nrk12>.2s
    umull2 v<rqodd>.2d, v<nrl0>.4s, v<nrk12>.4s
    umlal v<rqeven>.2d, v<nrl1>.2s, v<nrk13>.2s
    umlal2 v<rqodd>.2d, v<nrl1>.4s, v<nrk13>.4s
    umlal v<rqeven>.2d, v<nrl2>.2s, v<nrk14>.2s
    umlal2 v<rqodd>.2d, v<nrl2>.4s, v<nrk14>.4s
    addp v<rqsum>.2d, v<rqeven>.2d, v<rqodd>.2d
    addp v<rqall>.2d, v<rqsum>.2d, v<rqsum>.2d
    umov x<rraw>, v<rqall>.d[0]
    // Recover V/S with the top-byte correction, then split 30+5.
    sub x<rqtail>, x<rraw>, x<rdot>, lsl #48
    add x<rqtail>, x<rqtail>, x<repsilon>, lsl #16
    lsr x<rqpre>, x<rqtail>, #32
    add x<rqfull>, x<rqpre>, x<rdot>, lsl #16
    and x<rqword>, x<rqfull>, #1073741823
    lsr x<rqhigh>, x<rqfull>, #30
    add x<rqjoined>, x<rqword>, x<rqhigh>, lsl #32
    dup v<rqpair>.2d, x<rqjoined>
    ldp q<nrk50>, q<nrk51>, [x26, #816] // @slothy:reads=[neonconstants]
    ldr q<nrk52>, [x26, #848] // @slothy:reads=[neonconstants]
    udot v<napprox5>.4s, v<nrk50>.16b, v<rxtop>.4b[0]
    udot v<napprox5>.4s, v<nrk51>.16b, v<rxtop>.4b[1]
    udot v<napprox5>.4s, v<nrk52>.16b, v<rxtop>.4b[2]
    ldp q<nrk44>, q<nrk45>, [x26, #720] // @slothy:reads=[neonconstants]
    ldr q<nrk46>, [x26, #752] // @slothy:reads=[neonconstants]
    udot v<napprox3>.4s, v<nrk44>.16b, v<rxtop>.4b[0]
    udot v<napprox3>.4s, v<nrk45>.16b, v<rxtop>.4b[1]
    udot v<napprox3>.4s, v<nrk46>.16b, v<rxtop>.4b[2]
    ldp q<nrk47>, q<nrk48>, [x26, #768] // @slothy:reads=[neonconstants]
    ldr q<nrk49>, [x26, #800] // @slothy:reads=[neonconstants]
    udot v<napprox4>.4s, v<nrk47>.16b, v<rxtop>.4b[0]
    udot v<napprox4>.4s, v<nrk48>.16b, v<rxtop>.4b[1]
    udot v<napprox4>.4s, v<nrk49>.16b, v<rxtop>.4b[2]
    // Add x_i*C_i to the raw upper product before projection.
    ldp w<nrxs0>, w<nrxs1>, [sp, #128] // @slothy:reads=[lowpair0]
    ldp q<nrk16>, q<nrk17>, [x26, #272] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk16>.2s, v<nrl0>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk16>.4s, v<nrl0>.s[0]
    umlal v<nre2a0>.2d, v<nrk17>.2s, v<nrl0>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk17>.4s, v<nrl0>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #0] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs0>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs0>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #8] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs0>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs0>, w<nrcol1>, x<nrsc3>
    ldp q<nrk18>, q<nrk19>, [x26, #304] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk18>.2s, v<nrl0>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk18>.4s, v<nrl0>.s[1]
    umlal v<nre2a0>.2d, v<nrk19>.2s, v<nrl0>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk19>.4s, v<nrl0>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #16] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs1>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs1>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #24] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs1>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs1>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs2>, w<nrxs3>, [sp, #136] // @slothy:reads=[lowpair0]
    ldp q<nrk20>, q<nrk21>, [x26, #336] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk20>.2s, v<nrl0>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk20>.4s, v<nrl0>.s[2]
    umlal v<nre2a0>.2d, v<nrk21>.2s, v<nrl0>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk21>.4s, v<nrl0>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #32] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs2>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs2>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #40] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs2>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs2>, w<nrcol1>, x<nrsc3>
    ldp q<nrk22>, q<nrk23>, [x26, #368] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk22>.2s, v<nrl0>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk22>.4s, v<nrl0>.s[3]
    umlal v<nre2a0>.2d, v<nrk23>.2s, v<nrl0>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk23>.4s, v<nrl0>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #48] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs3>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs3>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #56] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs3>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs3>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs4>, w<nrxs5>, [sp, #144] // @slothy:reads=[lowpair1]
    ldp q<nrk24>, q<nrk25>, [x26, #400] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk24>.2s, v<nrl1>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk24>.4s, v<nrl1>.s[0]
    umlal v<nre2a0>.2d, v<nrk25>.2s, v<nrl1>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk25>.4s, v<nrl1>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #64] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs4>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs4>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #72] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs4>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs4>, w<nrcol1>, x<nrsc3>
    ldp q<nrk26>, q<nrk27>, [x26, #432] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk26>.2s, v<nrl1>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk26>.4s, v<nrl1>.s[1]
    umlal v<nre2a0>.2d, v<nrk27>.2s, v<nrl1>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk27>.4s, v<nrl1>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #80] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs5>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs5>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #88] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs5>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs5>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs6>, w<nrxs7>, [sp, #152] // @slothy:reads=[lowpair1]
    ldp q<nrk28>, q<nrk29>, [x26, #464] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk28>.2s, v<nrl1>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk28>.4s, v<nrl1>.s[2]
    umlal v<nre2a0>.2d, v<nrk29>.2s, v<nrl1>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk29>.4s, v<nrl1>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #96] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs6>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs6>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #104] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs6>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs6>, w<nrcol1>, x<nrsc3>
    ldp q<nrk30>, q<nrk31>, [x26, #496] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk30>.2s, v<nrl1>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk30>.4s, v<nrl1>.s[3]
    umlal v<nre2a0>.2d, v<nrk31>.2s, v<nrl1>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk31>.4s, v<nrl1>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #112] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs7>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs7>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #120] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs7>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs7>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs8>, w<nrxs9>, [sp, #160] // @slothy:reads=[lowpair2]
    ldp q<nrk32>, q<nrk33>, [x26, #528] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk32>.2s, v<nrl2>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk32>.4s, v<nrl2>.s[0]
    umlal v<nre2a0>.2d, v<nrk33>.2s, v<nrl2>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk33>.4s, v<nrl2>.s[0]
    ldp w<nrcol0>, w<nrcol1>, [x26, #128] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs8>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs8>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #136] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs8>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs8>, w<nrcol1>, x<nrsc3>
    ldp q<nrk34>, q<nrk35>, [x26, #560] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk34>.2s, v<nrl2>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk34>.4s, v<nrl2>.s[1]
    umlal v<nre2a0>.2d, v<nrk35>.2s, v<nrl2>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk35>.4s, v<nrl2>.s[1]
    ldp w<nrcol0>, w<nrcol1>, [x26, #144] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs9>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs9>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #152] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs9>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs9>, w<nrcol1>, x<nrsc3>
    ldp w<nrxs10>, w<nrxs11>, [sp, #168] // @slothy:reads=[lowpair2]
    ldp q<nrk36>, q<nrk37>, [x26, #592] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk36>.2s, v<nrl2>.s[2]
    umlal2 v<nro1a0>.2d, v<nrk36>.4s, v<nrl2>.s[2]
    umlal v<nre2a0>.2d, v<nrk37>.2s, v<nrl2>.s[2]
    umlal2 v<nro2a0>.2d, v<nrk37>.4s, v<nrl2>.s[2]
    ldp w<nrcol0>, w<nrcol1>, [x26, #160] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs10>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs10>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #168] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs10>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs10>, w<nrcol1>, x<nrsc3>
    ldp q<nrk38>, q<nrk39>, [x26, #624] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk38>.2s, v<nrl2>.s[3]
    umlal2 v<nro1a0>.2d, v<nrk38>.4s, v<nrl2>.s[3]
    umlal v<nre2a0>.2d, v<nrk39>.2s, v<nrl2>.s[3]
    umlal2 v<nro2a0>.2d, v<nrk39>.4s, v<nrl2>.s[3]
    ldp w<nrcol0>, w<nrcol1>, [x26, #176] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<nrxs11>, w<nrcol0>, x<nrsc0>
    umaddl x<nrsc2>, w<nrxs11>, w<nrcol1>, x<nrsc2>
    ldp w<nrcol0>, w<nrcol1>, [x26, #184] // @slothy:reads=[neonconstants]
    umaddl x<nrsc1>, w<nrxs11>, w<nrcol0>, x<nrsc1>
    umaddl x<nrsc3>, w<nrxs11>, w<nrcol1>, x<nrsc3>
    // Up to 34 raw product and matrix terms share a byte projection.
    // max digit of R-p = 0xe5feee15. With the 30+5 correction the
    // total column is bounded by 0.989712*2^64.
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
    ushr v<nh4>.4s, v<napprox4>.4s, #15
    ext v<rprevh>.16b, v<nh3>.16b, v<nh4>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh4>.2d, #31
    add v<nre1a0>.2d, v<nre1a0>.2d, v<radje>.2d
    add v<nro1a0>.2d, v<nro1a0>.2d, v<radjo>.2d
    ushr v<nh5>.4s, v<napprox5>.4s, #15
    ext v<rprevh>.16b, v<nh4>.16b, v<nh5>.16b, #12
    shl v<radje>.2d, v<rprevh>.2d, #31
    shl v<radjo>.2d, v<nh5>.2d, #31
    add v<nre2a0>.2d, v<nre2a0>.2d, v<radje>.2d
    add v<nro2a0>.2d, v<nro2a0>.2d, v<radjo>.2d
    // The two corrections use C = R-p and (C << 30) mod R.
    ldp w<bl0>, w<bl2>, [x26, #192] // @slothy:reads=[neonconstants]
    ldp w<bl1>, w<bl3>, [x26, #200] // @slothy:reads=[neonconstants]
    ldp w<bh0>, w<bh2>, [x26, #208] // @slothy:reads=[neonconstants]
    ldp w<bh1>, w<bh3>, [x26, #216] // @slothy:reads=[neonconstants]
    umaddl x<nrsc0>, w<rqword>, w<bl0>, x<nrsc0>
    umaddl x<nrsc0>, w<rqhigh>, w<bh0>, x<nrsc0>
    umaddl x<nrsc1>, w<rqword>, w<bl1>, x<nrsc1>
    umaddl x<nrsc1>, w<rqhigh>, w<bh1>, x<nrsc1>
    umaddl x<nrsc2>, w<rqword>, w<bl2>, x<nrsc2>
    umaddl x<nrsc2>, w<rqhigh>, w<bh2>, x<nrsc2>
    umaddl x<nrsc3>, w<rqword>, w<bl3>, x<nrsc3>
    umaddl x<nrsc3>, w<rqhigh>, w<bh3>, x<nrsc3>
    ldp q<nrk40>, q<nrk41>, [x26, #656] // @slothy:reads=[neonconstants]
    ldp q<nrk42>, q<nrk43>, [x26, #688] // @slothy:reads=[neonconstants]
    umlal v<nre1a0>.2d, v<nrk40>.2s, v<rqpair>.s[0]
    umlal2 v<nro1a0>.2d, v<nrk40>.4s, v<rqpair>.s[0]
    umlal v<nre1a0>.2d, v<nrk42>.2s, v<rqpair>.s[1]
    umlal2 v<nro1a0>.2d, v<nrk42>.4s, v<rqpair>.s[1]
    umlal v<nre2a0>.2d, v<nrk41>.2s, v<rqpair>.s[0]
    umlal2 v<nro2a0>.2d, v<nrk41>.4s, v<rqpair>.s[0]
    umlal v<nre2a0>.2d, v<nrk43>.2s, v<rqpair>.s[1]
    umlal2 v<nro2a0>.2d, v<nrk43>.4s, v<rqpair>.s[1]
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
slothy_zone1_end:
    ldr q0, [sp, #384]
    str q0, [x27, #0]
    ldr q0, [sp, #400]
    str q0, [x27, #16]
    ldr q0, [sp, #416]
    str q0, [x27, #32]
    ldp x27, x28, [sp, #368]
    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp, #0]
    add sp, sp, #432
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
    .word 21845, 1319895040, 1174470656, 3780378625
.Lbls_neonred_13:
    .word 1073741824, 293617664, 5461, 1403715584
.Lbls_neonred_14:
    .word 3467665670, 4272618644, 1756567294, 3798519640
.Lbls_neonred_15:
    .word 434948622, 2394086220, 384773872, 3370322760
.Lbls_neonred_16:
    .word 678091666, 3654357992, 2314469372, 4294770685
.Lbls_neonred_17:
    .word 345337288, 1487441385, 876521849, 395815700
.Lbls_neonred_18:
    .word 1011831691, 3908766953, 3982386215, 352241409
.Lbls_neonred_19:
    .word 1626611646, 711292884, 3564470479, 3806521331
.Lbls_neonred_20:
    .word 2959536173, 1803199004, 128461993, 434007588
.Lbls_neonred_21:
    .word 3888191177, 2979350828, 364675613, 2536452168
.Lbls_neonred_22:
    .word 4710497, 2847647938, 3582249682, 178430044
.Lbls_neonred_23:
    .word 2993428287, 710310050, 2826036262, 4057372843
.Lbls_neonred_24:
    .word 4124277208, 3731290830, 3399877536, 385849167
.Lbls_neonred_25:
    .word 3670093309, 3249514531, 338106177, 507877737
.Lbls_neonred_26:
    .word 1088348994, 3057323664, 3191950707, 44181570
.Lbls_neonred_27:
    .word 2437988112, 3364758473, 3412587355, 2268733748
.Lbls_neonred_28:
    .word 1516235778, 96075999, 3933042828, 243188469
.Lbls_neonred_29:
    .word 736908621, 1955188858, 1843451051, 2785270033
.Lbls_neonred_30:
    .word 677939066, 2168288315, 2946658775, 39084878
.Lbls_neonred_31:
    .word 2834345295, 1144083457, 785673653, 3876869947
.Lbls_neonred_32:
    .word 373952312, 1070205046, 2305243139, 342353431
.Lbls_neonred_33:
    .word 1009626489, 3510782361, 78874170, 222395008
.Lbls_neonred_34:
    .word 803418254, 3641149143, 2870821871, 68879755
.Lbls_neonred_35:
    .word 3968450864, 2690956458, 1089736423, 1820646251
.Lbls_neonred_36:
    .word 3059378053, 3729151495, 3316182706, 371205396
.Lbls_neonred_37:
    .word 2635067056, 591084387, 1646495204, 1605816722
.Lbls_neonred_38:
    .word 572135259, 503364750, 754961679, 235101083
.Lbls_neonred_39:
    .word 1228642862, 3817887137, 1415800016, 2483951512
.Lbls_neonred_40:
    .word 1792404433, 3049129051, 3939308180, 436257766
.Lbls_neonred_41:
    .word 156174811, 209382720, 2563714399, 2609427579
.Lbls_neonred_42:
    .word 3165934376, 3330283877, 3034863689, 3858689557
.Lbls_neonred_43:
    .word 4166320128, 640928599, 3260269174, 3273571152
.Lbls_neonred_44:
    .word 652356894, 1832457746, 1865225418, 1906312793
.Lbls_neonred_45:
    .word 978595896, 3752148468, 2555261400, 2691826303
.Lbls_neonred_46:
    .word 147077881, 2480838425, 2369594684, 2996959521
.Lbls_neonred_47:
    .word 3535726102, 2792021443, 1428803662, 1482547599
.Lbls_neonred_48:
    .word 3001507860, 2820002868, 716253784, 4053262871
.Lbls_neonred_49:
    .word 2821427674, 778947348, 1148504257, 3886450462
.Lbls_neonred_50:
    .word 1235086396, 1415725060, 3810762961, 2489281549
.Lbls_neonred_51:
    .word 4110463036, 3402958829, 3735645160, 369760532
.Lbls_neonred_52:
    .word 371743296, 2310007486, 1065420214, 335678978
.Lbls_neonred_53:
    .word 1780659759, 3928802731, 3038699225, 437130756
.Lbls_neonred_54:
    .word 3798531790, 434268414, 0, 0
.Lbls_neonred_55:
    .word 3356921369, 684201614, 0, 0
.Lbls_neonred_56:
    .word 4287224104, 16746969, 0, 0
.section .note.GNU-stack,"",%progbits
