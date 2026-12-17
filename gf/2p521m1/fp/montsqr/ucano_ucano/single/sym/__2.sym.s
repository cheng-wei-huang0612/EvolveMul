// @id: gf_sat64_2p521m1_fp_montsqr__2
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p521m1_fp_montsqr__1
// @sat64-recipe: nist-orbit-pick262143-aside
// @note: Paired cyclic columns, cached diagonal scales and a 55-bit rotation before carrying, P-521 Montgomery reduction.
// @sat64-frame: 16
// @sat64-save-x19-x20: yes
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a. Each buffer holds 9 little-endian words.
// Coefficients are canonical modulo 2^521-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p521m1_montsqr
.type fe2p521m1_montsqr, %function
fe2p521m1_montsqr:
    sub sp, sp, #16
    stp x19, x20, [sp, #0]

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    // B=2^29, B^18=2 mod p. The largest column has weight 35.
    // 36*B^2+70*B fits one word, including the folded carry.
    mvni v<mask>.4s, #224, lsl #24
    ldr d<lo>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr d<hi>, [x1, #7] // @slothy:reads=[field_buffers]
    ushr v<hi>.2d, v<hi>.2d, #2
    zip1 v<lo>.2d, v<lo>.2d, v<hi>.2d
    ushr v<odd>.2d, v<lo>.2d, #29
    trn1 v<digits>.4s, v<lo>.4s, v<odd>.4s
    and v<left0>.16b, v<digits>.16b, v<mask>.16b
    ldr d<lo>, [x1, #14] // @slothy:reads=[field_buffers]
    ushr v<lo>.2d, v<lo>.2d, #4
    ldr d<hi>, [x1, #21] // @slothy:reads=[field_buffers]
    ushr v<hi>.2d, v<hi>.2d, #6
    zip1 v<lo>.2d, v<lo>.2d, v<hi>.2d
    ushr v<odd>.2d, v<lo>.2d, #29
    trn1 v<digits>.4s, v<lo>.4s, v<odd>.4s
    and v<left1>.16b, v<digits>.16b, v<mask>.16b
    ldr d<lo>, [x1, #29] // @slothy:reads=[field_buffers]
    ldr d<hi>, [x1, #36] // @slothy:reads=[field_buffers]
    ushr v<hi>.2d, v<hi>.2d, #2
    zip1 v<lo>.2d, v<lo>.2d, v<hi>.2d
    ushr v<odd>.2d, v<lo>.2d, #29
    trn1 v<digits>.4s, v<lo>.4s, v<odd>.4s
    and v<left2>.16b, v<digits>.16b, v<mask>.16b
    ldr d<lo>, [x1, #43] // @slothy:reads=[field_buffers]
    ushr v<lo>.2d, v<lo>.2d, #4
    ldr d<hi>, [x1, #50] // @slothy:reads=[field_buffers]
    ushr v<hi>.2d, v<hi>.2d, #6
    zip1 v<lo>.2d, v<lo>.2d, v<hi>.2d
    ushr v<odd>.2d, v<lo>.2d, #29
    trn1 v<digits>.4s, v<lo>.4s, v<odd>.4s
    and v<left3>.16b, v<digits>.16b, v<mask>.16b
    ldr d<lo>, [x1, #58] // @slothy:reads=[field_buffers]
    ushr v<odd>.2d, v<lo>.2d, #29
    trn1 v<digits>.4s, v<lo>.4s, v<odd>.4s
    and v<left4>.16b, v<digits>.16b, v<mask>.16b
    // Coefficients 0 and 1, before carry propagation.
    ext v<shift4>.16b, v<left4>.16b, v<left4>.16b, #4
    shl v<left0by4>.4s, v<left0>.4s, #2
    umull v<sum>.2d, v<shift4>.2s, v<left0by4>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<left0by4>.s[2]
    ext v<shift3>.16b, v<left3>.16b, v<left4>.16b, #4
    umlal2 v<sum>.2d, v<shift3>.4s, v<left0by4>.s[3]
    shl v<left1by4>.4s, v<left1>.4s, #2
    umlal2 v<sum>.2d, v<left3>.4s, v<left1by4>.s[0]
    umlal v<sum>.2d, v<shift3>.2s, v<left1by4>.s[1]
    umlal v<sum>.2d, v<left3>.2s, v<left1by4>.s[2]
    ext v<shift2>.16b, v<left2>.16b, v<left3>.16b, #4
    umlal2 v<sum>.2d, v<shift2>.4s, v<left1by4>.s[3]
    shl v<left2by4>.4s, v<left2>.4s, #2
    umlal2 v<sum>.2d, v<left2>.4s, v<left2by4>.s[0]
    umov x<even>, v<sum>.d[0]
    umov x<odd0>, v<sum>.d[1]
    ldr x<slice>, [x1, #0] // @slothy:reads=[field_buffers]
    ubfx x<a0>, x<slice>, #0, #29
    ubfx x<a1>, x<slice>, #29, #29
    umull x<column0>, w<a0>, w<a0>
    lsl x<a0by2>, x<a0>, #1
    umull x<column1>, w<a1>, w<a0by2>
    ldr x<slice>, [x1, #29] // @slothy:reads=[field_buffers]
    ubfx x<a8>, x<slice>, #0, #29
    ubfx x<a9>, x<slice>, #29, #29
    lsl x<a9by2>, x<a9>, #1
    umaddl x<column0>, w<a9>, w<a9by2>, x<column0>
    ldr x<slice>, [x1, #36] // @slothy:reads=[field_buffers]
    ubfx x<a10>, x<slice>, #2, #29
    ubfx x<a11>, x<slice>, #31, #29
    lsl x<a9by4>, x<a9>, #2
    umaddl x<column1>, w<a10>, w<a9by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd0>, x<odd0>, x<column1>
    and x<lo29>, x<odd0>, #0x1fffffff
    add x<pair0>, x<even>, x<lo29>, lsl #29
    // Coefficients 2 and 3, before carry propagation.
    shl v<left0by2>.4s, v<left0>.4s, #1
    umull2 v<sum>.2d, v<left0>.4s, v<left0by2>.s[0]
    umlal v<sum>.2d, v<shift4>.2s, v<left0by4>.s[3]
    umlal v<sum>.2d, v<left4>.2s, v<left1by4>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<left1by4>.s[1]
    umlal2 v<sum>.2d, v<left3>.4s, v<left1by4>.s[2]
    umlal v<sum>.2d, v<shift3>.2s, v<left1by4>.s[3]
    umlal v<sum>.2d, v<left3>.2s, v<left2by4>.s[0]
    umlal2 v<sum>.2d, v<shift2>.4s, v<left2by4>.s[1]
    umov x<even>, v<sum>.d[0]
    umov x<odd1>, v<sum>.d[1]
    umull x<column0>, w<a1>, w<a1>
    ldr x<slice>, [x1, #7] // @slothy:reads=[field_buffers]
    ubfx x<a2>, x<slice>, #2, #29
    ubfx x<a3>, x<slice>, #31, #29
    lsl x<a1by2>, x<a1>, #1
    umull x<column1>, w<a2>, w<a1by2>
    lsl x<a10by2>, x<a10>, #1
    umaddl x<column0>, w<a10>, w<a10by2>, x<column0>
    lsl x<a10by4>, x<a10>, #2
    umaddl x<column1>, w<a11>, w<a10by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd1>, x<odd1>, x<column1>
    and x<lo29>, x<odd1>, #0x1fffffff
    add x<pair1>, x<even>, x<lo29>, lsl #29
    add x<pair1>, x<pair1>, x<odd0>, lsr #29
    // Coefficients 4 and 5, before carry propagation.
    umull v<sum>.2d, v<left1>.2s, v<left0by2>.s[0]
    ext v<shift0>.16b, v<left0>.16b, v<left1>.16b, #4
    umlal2 v<sum>.2d, v<shift0>.4s, v<left0by2>.s[1]
    umlal v<sum>.2d, v<shift4>.2s, v<left1by4>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<left1by4>.s[2]
    umlal2 v<sum>.2d, v<shift3>.4s, v<left1by4>.s[3]
    umlal2 v<sum>.2d, v<left3>.4s, v<left2by4>.s[0]
    umlal v<sum>.2d, v<shift3>.2s, v<left2by4>.s[1]
    umlal v<sum>.2d, v<left3>.2s, v<left2by4>.s[2]
    umov x<even>, v<sum>.d[0]
    umov x<odd2>, v<sum>.d[1]
    umull x<column0>, w<a2>, w<a2>
    lsl x<a2by2>, x<a2>, #1
    umull x<column1>, w<a3>, w<a2by2>
    lsl x<a11by2>, x<a11>, #1
    umaddl x<column0>, w<a11>, w<a11by2>, x<column0>
    ldr x<slice>, [x1, #43] // @slothy:reads=[field_buffers]
    ubfx x<a12>, x<slice>, #4, #29
    ubfx x<a13>, x<slice>, #33, #29
    lsl x<a11by4>, x<a11>, #2
    umaddl x<column1>, w<a12>, w<a11by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd2>, x<odd2>, x<column1>
    and x<lo29>, x<odd2>, #0x1fffffff
    add x<pair2>, x<even>, x<lo29>, lsl #29
    add x<pair2>, x<pair2>, x<odd1>, lsr #29
    // Coefficients 6 and 7, before carry propagation.
    umull2 v<sum>.2d, v<left1>.4s, v<left0by2>.s[0]
    ext v<shift1>.16b, v<left1>.16b, v<left2>.16b, #4
    umlal v<sum>.2d, v<shift1>.2s, v<left0by2>.s[1]
    umlal v<sum>.2d, v<left1>.2s, v<left0by2>.s[2]
    umlal v<sum>.2d, v<shift4>.2s, v<left1by4>.s[3]
    umlal v<sum>.2d, v<left4>.2s, v<left2by4>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<left2by4>.s[1]
    umlal2 v<sum>.2d, v<left3>.4s, v<left2by4>.s[2]
    umlal v<sum>.2d, v<shift3>.2s, v<left2by4>.s[3]
    umov x<even>, v<sum>.d[0]
    umov x<odd3>, v<sum>.d[1]
    umull x<column0>, w<a3>, w<a3>
    ldr x<slice>, [x1, #14] // @slothy:reads=[field_buffers]
    ubfx x<a4>, x<slice>, #4, #29
    ubfx x<a5>, x<slice>, #33, #29
    lsl x<a3by2>, x<a3>, #1
    umull x<column1>, w<a4>, w<a3by2>
    lsl x<a12by2>, x<a12>, #1
    umaddl x<column0>, w<a12>, w<a12by2>, x<column0>
    lsl x<a12by4>, x<a12>, #2
    umaddl x<column1>, w<a13>, w<a12by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd3>, x<odd3>, x<column1>
    and x<lo29>, x<odd3>, #0x1fffffff
    add x<pair3>, x<even>, x<lo29>, lsl #29
    add x<pair3>, x<pair3>, x<odd2>, lsr #29
    // Coefficients 8 and 9, before carry propagation.
    umull v<sum>.2d, v<left2>.2s, v<left0by2>.s[0]
    umlal2 v<sum>.2d, v<shift1>.4s, v<left0by2>.s[1]
    umlal2 v<sum>.2d, v<left1>.4s, v<left0by2>.s[2]
    umlal v<sum>.2d, v<shift1>.2s, v<left0by2>.s[3]
    umlal v<sum>.2d, v<shift4>.2s, v<left2by4>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<left2by4>.s[2]
    umlal2 v<sum>.2d, v<shift3>.4s, v<left2by4>.s[3]
    shl v<left3by4>.4s, v<left3>.4s, #2
    umlal2 v<sum>.2d, v<left3>.4s, v<left3by4>.s[0]
    umov x<even>, v<sum>.d[0]
    umov x<odd4>, v<sum>.d[1]
    umull x<column0>, w<a4>, w<a4>
    lsl x<a4by2>, x<a4>, #1
    umull x<column1>, w<a5>, w<a4by2>
    lsl x<a13by2>, x<a13>, #1
    umaddl x<column0>, w<a13>, w<a13by2>, x<column0>
    ldr x<slice>, [x1, #50] // @slothy:reads=[field_buffers]
    ubfx x<a14>, x<slice>, #6, #29
    ubfx x<a15>, x<slice>, #35, #29
    lsl x<a13by4>, x<a13>, #2
    umaddl x<column1>, w<a14>, w<a13by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd4>, x<odd4>, x<column1>
    and x<lo29>, x<odd4>, #0x1fffffff
    add x<pair4>, x<even>, x<lo29>, lsl #29
    add x<pair4>, x<pair4>, x<odd3>, lsr #29
    // Coefficients 10 and 11, before carry propagation.
    umull2 v<sum>.2d, v<left2>.4s, v<left0by2>.s[0]
    umlal v<sum>.2d, v<shift2>.2s, v<left0by2>.s[1]
    umlal v<sum>.2d, v<left2>.2s, v<left0by2>.s[2]
    umlal2 v<sum>.2d, v<shift1>.4s, v<left0by2>.s[3]
    shl v<left1by2>.4s, v<left1>.4s, #1
    umlal2 v<sum>.2d, v<left1>.4s, v<left1by2>.s[0]
    umlal v<sum>.2d, v<shift4>.2s, v<left2by4>.s[3]
    umlal v<sum>.2d, v<left4>.2s, v<left3by4>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<left3by4>.s[1]
    umov x<even>, v<sum>.d[0]
    umov x<odd5>, v<sum>.d[1]
    umull x<column0>, w<a5>, w<a5>
    ldr x<slice>, [x1, #21] // @slothy:reads=[field_buffers]
    ubfx x<a6>, x<slice>, #6, #29
    ubfx x<a7>, x<slice>, #35, #29
    lsl x<a5by2>, x<a5>, #1
    umull x<column1>, w<a6>, w<a5by2>
    lsl x<a14by2>, x<a14>, #1
    umaddl x<column0>, w<a14>, w<a14by2>, x<column0>
    lsl x<a14by4>, x<a14>, #2
    umaddl x<column1>, w<a15>, w<a14by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd5>, x<odd5>, x<column1>
    and x<lo29>, x<odd5>, #0x1fffffff
    add x<pair5>, x<even>, x<lo29>, lsl #29
    add x<pair5>, x<pair5>, x<odd4>, lsr #29
    // Coefficients 12 and 13, before carry propagation.
    umull v<sum>.2d, v<left3>.2s, v<left0by2>.s[0]
    umlal2 v<sum>.2d, v<shift2>.4s, v<left0by2>.s[1]
    umlal2 v<sum>.2d, v<left2>.4s, v<left0by2>.s[2]
    umlal v<sum>.2d, v<shift2>.2s, v<left0by2>.s[3]
    umlal v<sum>.2d, v<left2>.2s, v<left1by2>.s[0]
    umlal2 v<sum>.2d, v<shift1>.4s, v<left1by2>.s[1]
    umlal v<sum>.2d, v<shift4>.2s, v<left3by4>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<left3by4>.s[2]
    umov x<even>, v<sum>.d[0]
    umov x<odd6>, v<sum>.d[1]
    umull x<column0>, w<a6>, w<a6>
    lsl x<a6by2>, x<a6>, #1
    umull x<column1>, w<a7>, w<a6by2>
    lsl x<a15by2>, x<a15>, #1
    umaddl x<column0>, w<a15>, w<a15by2>, x<column0>
    ldr x<slice>, [x1, #58] // @slothy:reads=[field_buffers]
    ubfx x<a16>, x<slice>, #0, #29
    ubfx x<a17>, x<slice>, #29, #29
    lsl x<a15by4>, x<a15>, #2
    umaddl x<column1>, w<a16>, w<a15by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd6>, x<odd6>, x<column1>
    and x<lo29>, x<odd6>, #0x1fffffff
    add x<pair6>, x<even>, x<lo29>, lsl #29
    add x<pair6>, x<pair6>, x<odd5>, lsr #29
    // Coefficients 14 and 15, before carry propagation.
    umull2 v<sum>.2d, v<left3>.4s, v<left0by2>.s[0]
    umlal v<sum>.2d, v<shift3>.2s, v<left0by2>.s[1]
    umlal v<sum>.2d, v<left3>.2s, v<left0by2>.s[2]
    umlal2 v<sum>.2d, v<shift2>.4s, v<left0by2>.s[3]
    umlal2 v<sum>.2d, v<left2>.4s, v<left1by2>.s[0]
    umlal v<sum>.2d, v<shift2>.2s, v<left1by2>.s[1]
    umlal v<sum>.2d, v<left2>.2s, v<left1by2>.s[2]
    umlal v<sum>.2d, v<shift4>.2s, v<left3by4>.s[3]
    umov x<even>, v<sum>.d[0]
    umov x<odd7>, v<sum>.d[1]
    umull x<column0>, w<a7>, w<a7>
    lsl x<a7by2>, x<a7>, #1
    umull x<column1>, w<a8>, w<a7by2>
    lsl x<a16by2>, x<a16>, #1
    umaddl x<column0>, w<a16>, w<a16by2>, x<column0>
    lsl x<a16by4>, x<a16>, #2
    umaddl x<column1>, w<a17>, w<a16by4>, x<column1>
    add x<even>, x<even>, x<column0>
    add x<odd7>, x<odd7>, x<column1>
    and x<lo29>, x<odd7>, #0x1fffffff
    add x<pair7>, x<even>, x<lo29>, lsl #29
    add x<pair7>, x<pair7>, x<odd6>, lsr #29
    // Coefficients 16 and 17, before carry propagation.
    umull v<sum>.2d, v<left4>.2s, v<left0by2>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<left0by2>.s[1]
    umlal2 v<sum>.2d, v<left3>.4s, v<left0by2>.s[2]
    umlal v<sum>.2d, v<shift3>.2s, v<left0by2>.s[3]
    umlal v<sum>.2d, v<left3>.2s, v<left1by2>.s[0]
    umlal2 v<sum>.2d, v<shift2>.4s, v<left1by2>.s[1]
    umlal2 v<sum>.2d, v<left2>.4s, v<left1by2>.s[2]
    umlal v<sum>.2d, v<shift2>.2s, v<left1by2>.s[3]
    umov x<even>, v<sum>.d[0]
    umov x<odd8>, v<sum>.d[1]
    umull x<column0>, w<a8>, w<a8>
    lsl x<a8by2>, x<a8>, #1
    umull x<column1>, w<a9>, w<a8by2>
    lsl x<a17by2>, x<a17>, #1
    umaddl x<column0>, w<a17>, w<a17by2>, x<column0>
    add x<even>, x<even>, x<column0>
    add x<odd8>, x<odd8>, x<column1>
    and x<lo29>, x<odd8>, #0x1fffffff
    add x<pair8>, x<even>, x<lo29>, lsl #29
    add x<pair8>, x<pair8>, x<odd7>, lsr #29
    lsr x<wrap>, x<odd8>, #29
    add x<pair0>, x<pair0>, x<wrap>, lsl #1
    // Multiply the redundant sum by 2^-55 before carrying.
    add x<pair2>, x<pair2>, x<pair1>, lsr #58
    and x<low58>, x<pair1>, #0x3ffffffffffffff
    lsr x<lead>, x<pair0>, #55
    add x<lead>, x<lead>, #1
    add x<lead>, x<lead>, x<low58>, lsl #3
    adds x<out0>, x<lead>, x<pair2>, lsl #61
    lsr x<hi>, x<pair2>, #3
    lsl x<lo>, x<pair3>, #55
    adcs x<out1>, x<hi>, x<lo>
    lsr x<hi>, x<pair3>, #9
    lsl x<lo>, x<pair4>, #49
    adcs x<out2>, x<hi>, x<lo>
    lsr x<hi>, x<pair4>, #15
    lsl x<lo>, x<pair5>, #43
    adcs x<out3>, x<hi>, x<lo>
    lsr x<hi>, x<pair5>, #21
    lsl x<lo>, x<pair6>, #37
    adcs x<out4>, x<hi>, x<lo>
    lsr x<hi>, x<pair6>, #27
    lsl x<lo>, x<pair7>, #31
    adcs x<out5>, x<hi>, x<lo>
    lsr x<hi>, x<pair7>, #33
    lsl x<lo>, x<pair8>, #25
    adcs x<out6>, x<hi>, x<lo>
    lsr x<hi>, x<pair8>, #39
    lsl x<lo>, x<pair0>, #18
    adcs x<out7>, x<hi>, x<lo>
    ubfx x<wrap>, x<pair0>, #46, #9
    adc x<out8>, x<wrap>, xzr
    // The sum before bias lies in [0,2p). Undo the bias if below p.
    cmp x<out8>, #512
    sbcs x<out0>, x<out0>, xzr
    sbcs x<out1>, x<out1>, xzr
    sbcs x<out2>, x<out2>, xzr
    sbcs x<out3>, x<out3>, xzr
    sbcs x<out4>, x<out4>, xzr
    sbcs x<out5>, x<out5>, xzr
    sbcs x<out6>, x<out6>, xzr
    sbcs x<out7>, x<out7>, xzr
    sbc x<out8>, x<out8>, xzr
    and x<out8>, x<out8>, #0x1ff
    stp x<out0>, x<out1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<out2>, x<out3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<out4>, x<out5>, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<out6>, x<out7>, [x0, #48] // @slothy:writes=[field_buffers]
    str x<out8>, [x0, #64] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp x19, x20, [sp, #0]
    add sp, sp, #16
    ret
.size fe2p521m1_montsqr, .-fe2p521m1_montsqr
.section .note.GNU-stack,"",%progbits
