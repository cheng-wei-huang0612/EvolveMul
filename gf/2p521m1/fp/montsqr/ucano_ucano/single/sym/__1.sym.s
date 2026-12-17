// @id: gf_sat64_2p521m1_fp_montsqr__1
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p521m1_fp_montsqr__0
// @sat64-recipe: nist-cyclic-rotate-lean-band-x1-twin
// @note: 18 radix-2^29 digits, folded during convolution, then rotate by 55, P-521 Montgomery reduction.
// @sat64-frame: 0
// @sat64-memory: bytes

// ABI: x0 = out, x1 = a. Each buffer holds 9 little-endian words.
// Coefficients are canonical modulo 2^521-1.
// R is 2^576. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p521m1_montsqr
.type fe2p521m1_montsqr, %function
fe2p521m1_montsqr:

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    // Each pair of digits fits in an eight-byte window.
    mvni v<mask>.4s, #224, lsl #24
    movi v<zero>.16b, #0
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
    ldr q<tail>, [x1, #56] // @slothy:reads=[field_buffers]
    ext v<lo>.16b, v<tail>.16b, v<zero>.16b, #2
    ushr v<odd>.2d, v<lo>.2d, #29
    trn1 v<digits>.4s, v<lo>.4s, v<odd>.4s
    and v<left4>.16b, v<digits>.16b, v<mask>.16b
    ext v<shift0>.16b, v<left0>.16b, v<left1>.16b, #4
    ext v<shift1>.16b, v<left1>.16b, v<left2>.16b, #4
    ext v<shift2>.16b, v<left2>.16b, v<left3>.16b, #4
    ext v<shift3>.16b, v<left3>.16b, v<left4>.16b, #4
    ext v<shift4>.16b, v<left4>.16b, v<left4>.16b, #4
    shl v<double0>.4s, v<left0>.4s, #1
    shl v<quad0>.4s, v<left0>.4s, #2
    shl v<double1>.4s, v<left1>.4s, #1
    shl v<quad1>.4s, v<left1>.4s, #2
    shl v<double2>.4s, v<left2>.4s, #1
    shl v<quad2>.4s, v<left2>.4s, #2
    shl v<double3>.4s, v<left3>.4s, #1
    shl v<quad3>.4s, v<left3>.4s, #2
    shl v<double4>.4s, v<left4>.4s, #1
    shl v<quad4>.4s, v<left4>.4s, #2
    // Coefficients 0, 1. Wrapped products have weight two.
    umull v<sum>.2d, v<shift4>.2s, v<quad0>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<quad0>.s[2]
    umlal2 v<sum>.2d, v<shift3>.4s, v<quad0>.s[3]
    umlal2 v<sum>.2d, v<left3>.4s, v<quad1>.s[0]
    umlal v<sum>.2d, v<shift3>.2s, v<quad1>.s[1]
    umlal v<sum>.2d, v<left3>.2s, v<quad1>.s[2]
    umlal2 v<sum>.2d, v<shift2>.4s, v<quad1>.s[3]
    umlal2 v<sum>.2d, v<left2>.4s, v<quad2>.s[0]
    umov x<even>, v<sum>.d[0]
    umov x<odd0>, v<sum>.d[1]
    ldr x<slice>, [x1, #0] // @slothy:reads=[field_buffers]
    ubfx x<raw0>, x<slice>, #0, #29
    ubfx x<raw1>, x<slice>, #29, #29
    umaddl x<even>, w<raw0>, w<raw0>, x<even>
    lsl x<factor0w1>, x<raw0>, #1
    umaddl x<odd0>, w<raw1>, w<factor0w1>, x<odd0>
    ldr x<slice>, [x1, #29] // @slothy:reads=[field_buffers]
    ubfx x<raw8>, x<slice>, #0, #29
    ubfx x<raw9>, x<slice>, #29, #29
    lsl x<factor9w1>, x<raw9>, #1
    umaddl x<even>, w<raw9>, w<factor9w1>, x<even>
    ldr x<slice>, [x1, #36] // @slothy:reads=[field_buffers]
    ubfx x<raw10>, x<slice>, #2, #29
    ubfx x<raw11>, x<slice>, #31, #29
    lsl x<factor9w2>, x<raw9>, #2
    umaddl x<odd0>, w<raw10>, w<factor9w2>, x<odd0>
    and x<lo29>, x<odd0>, #0x1fffffff
    add x<pair0>, x<even>, x<lo29>, lsl #29
    // Coefficients 2, 3. Wrapped products have weight two.
    umull2 v<sum>.2d, v<left0>.4s, v<double0>.s[0]
    umlal v<sum>.2d, v<shift4>.2s, v<quad0>.s[3]
    umlal v<sum>.2d, v<left4>.2s, v<quad1>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<quad1>.s[1]
    umlal2 v<sum>.2d, v<left3>.4s, v<quad1>.s[2]
    umlal v<sum>.2d, v<shift3>.2s, v<quad1>.s[3]
    umlal v<sum>.2d, v<left3>.2s, v<quad2>.s[0]
    umlal2 v<sum>.2d, v<shift2>.4s, v<quad2>.s[1]
    umov x<even>, v<sum>.d[0]
    umov x<odd1>, v<sum>.d[1]
    umaddl x<even>, w<raw1>, w<raw1>, x<even>
    ldr x<slice>, [x1, #7] // @slothy:reads=[field_buffers]
    ubfx x<raw2>, x<slice>, #2, #29
    ubfx x<raw3>, x<slice>, #31, #29
    lsl x<factor1w1>, x<raw1>, #1
    umaddl x<odd1>, w<raw2>, w<factor1w1>, x<odd1>
    lsl x<factor10w1>, x<raw10>, #1
    umaddl x<even>, w<raw10>, w<factor10w1>, x<even>
    lsl x<factor10w2>, x<raw10>, #2
    umaddl x<odd1>, w<raw11>, w<factor10w2>, x<odd1>
    and x<lo29>, x<odd1>, #0x1fffffff
    add x<pair1>, x<even>, x<lo29>, lsl #29
    add x<pair1>, x<pair1>, x<odd0>, lsr #29
    // Coefficients 4, 5. Wrapped products have weight two.
    umull v<sum>.2d, v<left1>.2s, v<double0>.s[0]
    umlal2 v<sum>.2d, v<shift0>.4s, v<double0>.s[1]
    umlal v<sum>.2d, v<shift4>.2s, v<quad1>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<quad1>.s[2]
    umlal2 v<sum>.2d, v<shift3>.4s, v<quad1>.s[3]
    umlal2 v<sum>.2d, v<left3>.4s, v<quad2>.s[0]
    umlal v<sum>.2d, v<shift3>.2s, v<quad2>.s[1]
    umlal v<sum>.2d, v<left3>.2s, v<quad2>.s[2]
    umov x<even>, v<sum>.d[0]
    umov x<odd2>, v<sum>.d[1]
    umaddl x<even>, w<raw2>, w<raw2>, x<even>
    lsl x<factor2w1>, x<raw2>, #1
    umaddl x<odd2>, w<raw3>, w<factor2w1>, x<odd2>
    lsl x<factor11w1>, x<raw11>, #1
    umaddl x<even>, w<raw11>, w<factor11w1>, x<even>
    ldr x<slice>, [x1, #43] // @slothy:reads=[field_buffers]
    ubfx x<raw12>, x<slice>, #4, #29
    ubfx x<raw13>, x<slice>, #33, #29
    lsl x<factor11w2>, x<raw11>, #2
    umaddl x<odd2>, w<raw12>, w<factor11w2>, x<odd2>
    and x<lo29>, x<odd2>, #0x1fffffff
    add x<pair2>, x<even>, x<lo29>, lsl #29
    add x<pair2>, x<pair2>, x<odd1>, lsr #29
    // Coefficients 6, 7. Wrapped products have weight two.
    umull2 v<sum>.2d, v<left1>.4s, v<double0>.s[0]
    umlal v<sum>.2d, v<shift1>.2s, v<double0>.s[1]
    umlal v<sum>.2d, v<left1>.2s, v<double0>.s[2]
    umlal v<sum>.2d, v<shift4>.2s, v<quad1>.s[3]
    umlal v<sum>.2d, v<left4>.2s, v<quad2>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<quad2>.s[1]
    umlal2 v<sum>.2d, v<left3>.4s, v<quad2>.s[2]
    umlal v<sum>.2d, v<shift3>.2s, v<quad2>.s[3]
    umov x<even>, v<sum>.d[0]
    umov x<odd3>, v<sum>.d[1]
    umaddl x<even>, w<raw3>, w<raw3>, x<even>
    ldr x<slice>, [x1, #14] // @slothy:reads=[field_buffers]
    ubfx x<raw4>, x<slice>, #4, #29
    ubfx x<raw5>, x<slice>, #33, #29
    lsl x<factor3w1>, x<raw3>, #1
    umaddl x<odd3>, w<raw4>, w<factor3w1>, x<odd3>
    lsl x<factor12w1>, x<raw12>, #1
    umaddl x<even>, w<raw12>, w<factor12w1>, x<even>
    lsl x<factor12w2>, x<raw12>, #2
    umaddl x<odd3>, w<raw13>, w<factor12w2>, x<odd3>
    and x<lo29>, x<odd3>, #0x1fffffff
    add x<pair3>, x<even>, x<lo29>, lsl #29
    add x<pair3>, x<pair3>, x<odd2>, lsr #29
    // Coefficients 8, 9. Wrapped products have weight two.
    umull v<sum>.2d, v<left2>.2s, v<double0>.s[0]
    umlal2 v<sum>.2d, v<shift1>.4s, v<double0>.s[1]
    umlal2 v<sum>.2d, v<left1>.4s, v<double0>.s[2]
    umlal v<sum>.2d, v<shift1>.2s, v<double0>.s[3]
    umlal v<sum>.2d, v<shift4>.2s, v<quad2>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<quad2>.s[2]
    umlal2 v<sum>.2d, v<shift3>.4s, v<quad2>.s[3]
    umlal2 v<sum>.2d, v<left3>.4s, v<quad3>.s[0]
    umov x<even>, v<sum>.d[0]
    umov x<odd4>, v<sum>.d[1]
    umaddl x<even>, w<raw4>, w<raw4>, x<even>
    lsl x<factor4w1>, x<raw4>, #1
    umaddl x<odd4>, w<raw5>, w<factor4w1>, x<odd4>
    lsl x<factor13w1>, x<raw13>, #1
    umaddl x<even>, w<raw13>, w<factor13w1>, x<even>
    ldr x<slice>, [x1, #50] // @slothy:reads=[field_buffers]
    ubfx x<raw14>, x<slice>, #6, #29
    ubfx x<raw15>, x<slice>, #35, #29
    lsl x<factor13w2>, x<raw13>, #2
    umaddl x<odd4>, w<raw14>, w<factor13w2>, x<odd4>
    and x<lo29>, x<odd4>, #0x1fffffff
    add x<pair4>, x<even>, x<lo29>, lsl #29
    add x<pair4>, x<pair4>, x<odd3>, lsr #29
    // Coefficients 10, 11. Wrapped products have weight two.
    umull2 v<sum>.2d, v<left2>.4s, v<double0>.s[0]
    umlal v<sum>.2d, v<shift2>.2s, v<double0>.s[1]
    umlal v<sum>.2d, v<left2>.2s, v<double0>.s[2]
    umlal2 v<sum>.2d, v<shift1>.4s, v<double0>.s[3]
    umlal2 v<sum>.2d, v<left1>.4s, v<double1>.s[0]
    umlal v<sum>.2d, v<shift4>.2s, v<quad2>.s[3]
    umlal v<sum>.2d, v<left4>.2s, v<quad3>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<quad3>.s[1]
    umov x<even>, v<sum>.d[0]
    umov x<odd5>, v<sum>.d[1]
    umaddl x<even>, w<raw5>, w<raw5>, x<even>
    ldr x<slice>, [x1, #21] // @slothy:reads=[field_buffers]
    ubfx x<raw6>, x<slice>, #6, #29
    ubfx x<raw7>, x<slice>, #35, #29
    lsl x<factor5w1>, x<raw5>, #1
    umaddl x<odd5>, w<raw6>, w<factor5w1>, x<odd5>
    lsl x<factor14w1>, x<raw14>, #1
    umaddl x<even>, w<raw14>, w<factor14w1>, x<even>
    lsl x<factor14w2>, x<raw14>, #2
    umaddl x<odd5>, w<raw15>, w<factor14w2>, x<odd5>
    and x<lo29>, x<odd5>, #0x1fffffff
    add x<pair5>, x<even>, x<lo29>, lsl #29
    add x<pair5>, x<pair5>, x<odd4>, lsr #29
    // Coefficients 12, 13. Wrapped products have weight two.
    umull v<sum>.2d, v<left3>.2s, v<double0>.s[0]
    umlal2 v<sum>.2d, v<shift2>.4s, v<double0>.s[1]
    umlal2 v<sum>.2d, v<left2>.4s, v<double0>.s[2]
    umlal v<sum>.2d, v<shift2>.2s, v<double0>.s[3]
    umlal v<sum>.2d, v<left2>.2s, v<double1>.s[0]
    umlal2 v<sum>.2d, v<shift1>.4s, v<double1>.s[1]
    umlal v<sum>.2d, v<shift4>.2s, v<quad3>.s[1]
    umlal v<sum>.2d, v<left4>.2s, v<quad3>.s[2]
    umov x<even>, v<sum>.d[0]
    umov x<odd6>, v<sum>.d[1]
    umaddl x<even>, w<raw6>, w<raw6>, x<even>
    lsl x<factor6w1>, x<raw6>, #1
    umaddl x<odd6>, w<raw7>, w<factor6w1>, x<odd6>
    lsl x<factor15w1>, x<raw15>, #1
    umaddl x<even>, w<raw15>, w<factor15w1>, x<even>
    ldr x<slice>, [x1, #58] // @slothy:reads=[field_buffers]
    ubfx x<raw16>, x<slice>, #0, #29
    ubfx x<raw17>, x<slice>, #29, #29
    lsl x<factor15w2>, x<raw15>, #2
    umaddl x<odd6>, w<raw16>, w<factor15w2>, x<odd6>
    and x<lo29>, x<odd6>, #0x1fffffff
    add x<pair6>, x<even>, x<lo29>, lsl #29
    add x<pair6>, x<pair6>, x<odd5>, lsr #29
    // Coefficients 14, 15. Wrapped products have weight two.
    umull2 v<sum>.2d, v<left3>.4s, v<double0>.s[0]
    umlal v<sum>.2d, v<shift3>.2s, v<double0>.s[1]
    umlal v<sum>.2d, v<left3>.2s, v<double0>.s[2]
    umlal2 v<sum>.2d, v<shift2>.4s, v<double0>.s[3]
    umlal2 v<sum>.2d, v<left2>.4s, v<double1>.s[0]
    umlal v<sum>.2d, v<shift2>.2s, v<double1>.s[1]
    umlal v<sum>.2d, v<left2>.2s, v<double1>.s[2]
    umlal v<sum>.2d, v<shift4>.2s, v<quad3>.s[3]
    umov x<even>, v<sum>.d[0]
    umov x<odd7>, v<sum>.d[1]
    umaddl x<even>, w<raw7>, w<raw7>, x<even>
    lsl x<factor7w1>, x<raw7>, #1
    umaddl x<odd7>, w<raw8>, w<factor7w1>, x<odd7>
    lsl x<factor16w1>, x<raw16>, #1
    umaddl x<even>, w<raw16>, w<factor16w1>, x<even>
    lsl x<factor16w2>, x<raw16>, #2
    umaddl x<odd7>, w<raw17>, w<factor16w2>, x<odd7>
    and x<lo29>, x<odd7>, #0x1fffffff
    add x<pair7>, x<even>, x<lo29>, lsl #29
    add x<pair7>, x<pair7>, x<odd6>, lsr #29
    // Coefficients 16, 17. Wrapped products have weight two.
    umull v<sum>.2d, v<left4>.2s, v<double0>.s[0]
    umlal2 v<sum>.2d, v<shift3>.4s, v<double0>.s[1]
    umlal2 v<sum>.2d, v<left3>.4s, v<double0>.s[2]
    umlal v<sum>.2d, v<shift3>.2s, v<double0>.s[3]
    umlal v<sum>.2d, v<left3>.2s, v<double1>.s[0]
    umlal2 v<sum>.2d, v<shift2>.4s, v<double1>.s[1]
    umlal2 v<sum>.2d, v<left2>.4s, v<double1>.s[2]
    umlal v<sum>.2d, v<shift2>.2s, v<double1>.s[3]
    umov x<even>, v<sum>.d[0]
    umov x<odd8>, v<sum>.d[1]
    umaddl x<even>, w<raw8>, w<raw8>, x<even>
    lsl x<factor8w1>, x<raw8>, #1
    umaddl x<odd8>, w<raw9>, w<factor8w1>, x<odd8>
    lsl x<factor17w1>, x<raw17>, #1
    umaddl x<even>, w<raw17>, w<factor17w1>, x<even>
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

    ret
.size fe2p521m1_montsqr, .-fe2p521m1_montsqr
.section .note.GNU-stack,"",%progbits
