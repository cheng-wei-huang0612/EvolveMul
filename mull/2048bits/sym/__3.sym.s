// @id: mull_2048bits__3
// @tags: schoolbook, neon, radix28, fixed-workspace, fmov-pack
// @parent: mull_2048bits__0
// @note: Full-width radix-28 convolution with cached B and streamed A windows.
// @region-live-gprs: x3, x4, x5, x6
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18

// ABI: x0 = out[64], x1 = a[32], x2 = b[32]. Inputs are preserved.
.text
.p2align 6
.global mul2048
.type mul2048, %function
mul2048:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
    sub sp, sp, #608
    add x3, sp, #0

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone0_begin:
    ldr x<word0>, [x1, #0]
    ubfx x<digit0>, x<word0>, #0, #28
    ubfx x<digit1>, x<word0>, #28, #28
    orr x<pair0>, x<digit0>, x<digit1>, lsl #32
    ldr x<word1>, [x1, #8]
    extr x<digit2>, x<word1>, x<word0>, #56
    and x<digit2>, x<digit2>, #0xfffffff
    ubfx x<digit3>, x<word1>, #20, #28
    orr x<pair1>, x<digit2>, x<digit3>, lsl #32
    fmov d<packed0>, x<pair0>
    ins v<packed0>.d[1], x<pair1>
    str q<packed0>, [x3, #0]
    ldr x<word2>, [x1, #16]
    extr x<digit4>, x<word2>, x<word1>, #48
    and x<digit4>, x<digit4>, #0xfffffff
    ubfx x<digit5>, x<word2>, #12, #28
    orr x<pair2>, x<digit4>, x<digit5>, lsl #32
    ldr x<word3>, [x1, #24]
    extr x<digit6>, x<word3>, x<word2>, #40
    and x<digit6>, x<digit6>, #0xfffffff
    ubfx x<digit7>, x<word3>, #4, #28
    orr x<pair3>, x<digit6>, x<digit7>, lsl #32
    fmov d<packed1>, x<pair2>
    ins v<packed1>.d[1], x<pair3>
    str q<packed1>, [x3, #16]
    ubfx x<digit8>, x<word3>, #32, #28
    ldr x<word4>, [x1, #32]
    extr x<digit9>, x<word4>, x<word3>, #60
    and x<digit9>, x<digit9>, #0xfffffff
    orr x<pair4>, x<digit8>, x<digit9>, lsl #32
    ubfx x<digit10>, x<word4>, #24, #28
    ldr x<word5>, [x1, #40]
    extr x<digit11>, x<word5>, x<word4>, #52
    and x<digit11>, x<digit11>, #0xfffffff
    orr x<pair5>, x<digit10>, x<digit11>, lsl #32
    fmov d<packed2>, x<pair4>
    ins v<packed2>.d[1], x<pair5>
    str q<packed2>, [x3, #32]
slothy_zone0_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone1_begin:
    ldr x<word5>, [x1, #40]
    ubfx x<digit12>, x<word5>, #16, #28
    ldr x<word6>, [x1, #48]
    extr x<digit13>, x<word6>, x<word5>, #44
    and x<digit13>, x<digit13>, #0xfffffff
    orr x<pair6>, x<digit12>, x<digit13>, lsl #32
    ubfx x<digit14>, x<word6>, #8, #28
    ubfx x<digit15>, x<word6>, #36, #28
    orr x<pair7>, x<digit14>, x<digit15>, lsl #32
    fmov d<packed3>, x<pair6>
    ins v<packed3>.d[1], x<pair7>
    str q<packed3>, [x3, #48]
    ldr x<word7>, [x1, #56]
    ubfx x<digit16>, x<word7>, #0, #28
    ubfx x<digit17>, x<word7>, #28, #28
    orr x<pair8>, x<digit16>, x<digit17>, lsl #32
    ldr x<word8>, [x1, #64]
    extr x<digit18>, x<word8>, x<word7>, #56
    and x<digit18>, x<digit18>, #0xfffffff
    ubfx x<digit19>, x<word8>, #20, #28
    orr x<pair9>, x<digit18>, x<digit19>, lsl #32
    fmov d<packed4>, x<pair8>
    ins v<packed4>.d[1], x<pair9>
    str q<packed4>, [x3, #64]
    ldr x<word9>, [x1, #72]
    extr x<digit20>, x<word9>, x<word8>, #48
    and x<digit20>, x<digit20>, #0xfffffff
    ubfx x<digit21>, x<word9>, #12, #28
    orr x<pair10>, x<digit20>, x<digit21>, lsl #32
    ldr x<word10>, [x1, #80]
    extr x<digit22>, x<word10>, x<word9>, #40
    and x<digit22>, x<digit22>, #0xfffffff
    ubfx x<digit23>, x<word10>, #4, #28
    orr x<pair11>, x<digit22>, x<digit23>, lsl #32
    fmov d<packed5>, x<pair10>
    ins v<packed5>.d[1], x<pair11>
    str q<packed5>, [x3, #80]
slothy_zone1_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone2_begin:
    ldr x<word10>, [x1, #80]
    ubfx x<digit24>, x<word10>, #32, #28
    ldr x<word11>, [x1, #88]
    extr x<digit25>, x<word11>, x<word10>, #60
    and x<digit25>, x<digit25>, #0xfffffff
    orr x<pair12>, x<digit24>, x<digit25>, lsl #32
    ubfx x<digit26>, x<word11>, #24, #28
    ldr x<word12>, [x1, #96]
    extr x<digit27>, x<word12>, x<word11>, #52
    and x<digit27>, x<digit27>, #0xfffffff
    orr x<pair13>, x<digit26>, x<digit27>, lsl #32
    fmov d<packed6>, x<pair12>
    ins v<packed6>.d[1], x<pair13>
    str q<packed6>, [x3, #96]
    ubfx x<digit28>, x<word12>, #16, #28
    ldr x<word13>, [x1, #104]
    extr x<digit29>, x<word13>, x<word12>, #44
    and x<digit29>, x<digit29>, #0xfffffff
    orr x<pair14>, x<digit28>, x<digit29>, lsl #32
    ubfx x<digit30>, x<word13>, #8, #28
    ubfx x<digit31>, x<word13>, #36, #28
    orr x<pair15>, x<digit30>, x<digit31>, lsl #32
    fmov d<packed7>, x<pair14>
    ins v<packed7>.d[1], x<pair15>
    str q<packed7>, [x3, #112]
    ldr x<word14>, [x1, #112]
    ubfx x<digit32>, x<word14>, #0, #28
    ubfx x<digit33>, x<word14>, #28, #28
    orr x<pair16>, x<digit32>, x<digit33>, lsl #32
    ldr x<word15>, [x1, #120]
    extr x<digit34>, x<word15>, x<word14>, #56
    and x<digit34>, x<digit34>, #0xfffffff
    ubfx x<digit35>, x<word15>, #20, #28
    orr x<pair17>, x<digit34>, x<digit35>, lsl #32
    fmov d<packed8>, x<pair16>
    ins v<packed8>.d[1], x<pair17>
    str q<packed8>, [x3, #128]
slothy_zone2_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone3_begin:
    ldr x<word15>, [x1, #120]
    ldr x<word16>, [x1, #128]
    extr x<digit36>, x<word16>, x<word15>, #48
    and x<digit36>, x<digit36>, #0xfffffff
    ubfx x<digit37>, x<word16>, #12, #28
    orr x<pair18>, x<digit36>, x<digit37>, lsl #32
    ldr x<word17>, [x1, #136]
    extr x<digit38>, x<word17>, x<word16>, #40
    and x<digit38>, x<digit38>, #0xfffffff
    ubfx x<digit39>, x<word17>, #4, #28
    orr x<pair19>, x<digit38>, x<digit39>, lsl #32
    fmov d<packed9>, x<pair18>
    ins v<packed9>.d[1], x<pair19>
    str q<packed9>, [x3, #144]
    ubfx x<digit40>, x<word17>, #32, #28
    ldr x<word18>, [x1, #144]
    extr x<digit41>, x<word18>, x<word17>, #60
    and x<digit41>, x<digit41>, #0xfffffff
    orr x<pair20>, x<digit40>, x<digit41>, lsl #32
    ubfx x<digit42>, x<word18>, #24, #28
    ldr x<word19>, [x1, #152]
    extr x<digit43>, x<word19>, x<word18>, #52
    and x<digit43>, x<digit43>, #0xfffffff
    orr x<pair21>, x<digit42>, x<digit43>, lsl #32
    fmov d<packed10>, x<pair20>
    ins v<packed10>.d[1], x<pair21>
    str q<packed10>, [x3, #160]
    ubfx x<digit44>, x<word19>, #16, #28
    ldr x<word20>, [x1, #160]
    extr x<digit45>, x<word20>, x<word19>, #44
    and x<digit45>, x<digit45>, #0xfffffff
    orr x<pair22>, x<digit44>, x<digit45>, lsl #32
    ubfx x<digit46>, x<word20>, #8, #28
    ubfx x<digit47>, x<word20>, #36, #28
    orr x<pair23>, x<digit46>, x<digit47>, lsl #32
    fmov d<packed11>, x<pair22>
    ins v<packed11>.d[1], x<pair23>
    str q<packed11>, [x3, #176]
slothy_zone3_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone4_begin:
    ldr x<word21>, [x1, #168]
    ubfx x<digit48>, x<word21>, #0, #28
    ubfx x<digit49>, x<word21>, #28, #28
    orr x<pair24>, x<digit48>, x<digit49>, lsl #32
    ldr x<word22>, [x1, #176]
    extr x<digit50>, x<word22>, x<word21>, #56
    and x<digit50>, x<digit50>, #0xfffffff
    ubfx x<digit51>, x<word22>, #20, #28
    orr x<pair25>, x<digit50>, x<digit51>, lsl #32
    fmov d<packed12>, x<pair24>
    ins v<packed12>.d[1], x<pair25>
    str q<packed12>, [x3, #192]
    ldr x<word23>, [x1, #184]
    extr x<digit52>, x<word23>, x<word22>, #48
    and x<digit52>, x<digit52>, #0xfffffff
    ubfx x<digit53>, x<word23>, #12, #28
    orr x<pair26>, x<digit52>, x<digit53>, lsl #32
    ldr x<word24>, [x1, #192]
    extr x<digit54>, x<word24>, x<word23>, #40
    and x<digit54>, x<digit54>, #0xfffffff
    ubfx x<digit55>, x<word24>, #4, #28
    orr x<pair27>, x<digit54>, x<digit55>, lsl #32
    fmov d<packed13>, x<pair26>
    ins v<packed13>.d[1], x<pair27>
    str q<packed13>, [x3, #208]
    ubfx x<digit56>, x<word24>, #32, #28
    ldr x<word25>, [x1, #200]
    extr x<digit57>, x<word25>, x<word24>, #60
    and x<digit57>, x<digit57>, #0xfffffff
    orr x<pair28>, x<digit56>, x<digit57>, lsl #32
    ubfx x<digit58>, x<word25>, #24, #28
    ldr x<word26>, [x1, #208]
    extr x<digit59>, x<word26>, x<word25>, #52
    and x<digit59>, x<digit59>, #0xfffffff
    orr x<pair29>, x<digit58>, x<digit59>, lsl #32
    fmov d<packed14>, x<pair28>
    ins v<packed14>.d[1], x<pair29>
    str q<packed14>, [x3, #224]
slothy_zone4_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone5_begin:
    ldr x<word26>, [x1, #208]
    ubfx x<digit60>, x<word26>, #16, #28
    ldr x<word27>, [x1, #216]
    extr x<digit61>, x<word27>, x<word26>, #44
    and x<digit61>, x<digit61>, #0xfffffff
    orr x<pair30>, x<digit60>, x<digit61>, lsl #32
    ubfx x<digit62>, x<word27>, #8, #28
    ubfx x<digit63>, x<word27>, #36, #28
    orr x<pair31>, x<digit62>, x<digit63>, lsl #32
    fmov d<packed15>, x<pair30>
    ins v<packed15>.d[1], x<pair31>
    str q<packed15>, [x3, #240]
    ldr x<word28>, [x1, #224]
    ubfx x<digit64>, x<word28>, #0, #28
    ubfx x<digit65>, x<word28>, #28, #28
    orr x<pair32>, x<digit64>, x<digit65>, lsl #32
    ldr x<word29>, [x1, #232]
    extr x<digit66>, x<word29>, x<word28>, #56
    and x<digit66>, x<digit66>, #0xfffffff
    ubfx x<digit67>, x<word29>, #20, #28
    orr x<pair33>, x<digit66>, x<digit67>, lsl #32
    fmov d<packed16>, x<pair32>
    ins v<packed16>.d[1], x<pair33>
    str q<packed16>, [x3, #256]
    ldr x<word30>, [x1, #240]
    extr x<digit68>, x<word30>, x<word29>, #48
    and x<digit68>, x<digit68>, #0xfffffff
    ubfx x<digit69>, x<word30>, #12, #28
    orr x<pair34>, x<digit68>, x<digit69>, lsl #32
    ldr x<word31>, [x1, #248]
    extr x<digit70>, x<word31>, x<word30>, #40
    and x<digit70>, x<digit70>, #0xfffffff
    ubfx x<digit71>, x<word31>, #4, #28
    orr x<pair35>, x<digit70>, x<digit71>, lsl #32
    fmov d<packed17>, x<pair34>
    ins v<packed17>.d[1], x<pair35>
    str q<packed17>, [x3, #272]
slothy_zone5_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone6_begin:
    ldr x<word31>, [x1, #248]
    ubfx x<digit72>, x<word31>, #32, #28
    ubfx x<digit73>, x<word31>, #60, #4
    orr x<pair36>, x<digit72>, x<digit73>, lsl #32
    movi v<packed18>.16b, #0
    ins v<packed18>.d[0], x<pair36>
    str q<packed18>, [x3, #288]
slothy_zone6_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone7_begin:
    ldr x<word0>, [x2, #0]
    ubfx x<digit0>, x<word0>, #0, #28
    ubfx x<digit1>, x<word0>, #28, #28
    orr x<pair0>, x<digit0>, x<digit1>, lsl #32
    ldr x<word1>, [x2, #8]
    extr x<digit2>, x<word1>, x<word0>, #56
    and x<digit2>, x<digit2>, #0xfffffff
    ubfx x<digit3>, x<word1>, #20, #28
    orr x<pair1>, x<digit2>, x<digit3>, lsl #32
    fmov d0, x<pair0>
    ins v0.d[1], x<pair1>
    ldr x<word2>, [x2, #16]
    extr x<digit4>, x<word2>, x<word1>, #48
    and x<digit4>, x<digit4>, #0xfffffff
    ubfx x<digit5>, x<word2>, #12, #28
    orr x<pair2>, x<digit4>, x<digit5>, lsl #32
    ldr x<word3>, [x2, #24]
    extr x<digit6>, x<word3>, x<word2>, #40
    and x<digit6>, x<digit6>, #0xfffffff
    ubfx x<digit7>, x<word3>, #4, #28
    orr x<pair3>, x<digit6>, x<digit7>, lsl #32
    fmov d1, x<pair2>
    ins v1.d[1], x<pair3>
    ubfx x<digit8>, x<word3>, #32, #28
    ldr x<word4>, [x2, #32]
    extr x<digit9>, x<word4>, x<word3>, #60
    and x<digit9>, x<digit9>, #0xfffffff
    orr x<pair4>, x<digit8>, x<digit9>, lsl #32
    ubfx x<digit10>, x<word4>, #24, #28
    ldr x<word5>, [x2, #40]
    extr x<digit11>, x<word5>, x<word4>, #52
    and x<digit11>, x<digit11>, #0xfffffff
    orr x<pair5>, x<digit10>, x<digit11>, lsl #32
    fmov d2, x<pair4>
    ins v2.d[1], x<pair5>
slothy_zone7_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone8_begin:
    ldr x<word5>, [x2, #40]
    ubfx x<digit12>, x<word5>, #16, #28
    ldr x<word6>, [x2, #48]
    extr x<digit13>, x<word6>, x<word5>, #44
    and x<digit13>, x<digit13>, #0xfffffff
    orr x<pair6>, x<digit12>, x<digit13>, lsl #32
    ubfx x<digit14>, x<word6>, #8, #28
    ubfx x<digit15>, x<word6>, #36, #28
    orr x<pair7>, x<digit14>, x<digit15>, lsl #32
    fmov d3, x<pair6>
    ins v3.d[1], x<pair7>
    ldr x<word7>, [x2, #56]
    ubfx x<digit16>, x<word7>, #0, #28
    ubfx x<digit17>, x<word7>, #28, #28
    orr x<pair8>, x<digit16>, x<digit17>, lsl #32
    ldr x<word8>, [x2, #64]
    extr x<digit18>, x<word8>, x<word7>, #56
    and x<digit18>, x<digit18>, #0xfffffff
    ubfx x<digit19>, x<word8>, #20, #28
    orr x<pair9>, x<digit18>, x<digit19>, lsl #32
    fmov d4, x<pair8>
    ins v4.d[1], x<pair9>
    ldr x<word9>, [x2, #72]
    extr x<digit20>, x<word9>, x<word8>, #48
    and x<digit20>, x<digit20>, #0xfffffff
    ubfx x<digit21>, x<word9>, #12, #28
    orr x<pair10>, x<digit20>, x<digit21>, lsl #32
    ldr x<word10>, [x2, #80]
    extr x<digit22>, x<word10>, x<word9>, #40
    and x<digit22>, x<digit22>, #0xfffffff
    ubfx x<digit23>, x<word10>, #4, #28
    orr x<pair11>, x<digit22>, x<digit23>, lsl #32
    fmov d5, x<pair10>
    ins v5.d[1], x<pair11>
slothy_zone8_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone9_begin:
    ldr x<word10>, [x2, #80]
    ubfx x<digit24>, x<word10>, #32, #28
    ldr x<word11>, [x2, #88]
    extr x<digit25>, x<word11>, x<word10>, #60
    and x<digit25>, x<digit25>, #0xfffffff
    orr x<pair12>, x<digit24>, x<digit25>, lsl #32
    ubfx x<digit26>, x<word11>, #24, #28
    ldr x<word12>, [x2, #96]
    extr x<digit27>, x<word12>, x<word11>, #52
    and x<digit27>, x<digit27>, #0xfffffff
    orr x<pair13>, x<digit26>, x<digit27>, lsl #32
    fmov d6, x<pair12>
    ins v6.d[1], x<pair13>
    ubfx x<digit28>, x<word12>, #16, #28
    ldr x<word13>, [x2, #104]
    extr x<digit29>, x<word13>, x<word12>, #44
    and x<digit29>, x<digit29>, #0xfffffff
    orr x<pair14>, x<digit28>, x<digit29>, lsl #32
    ubfx x<digit30>, x<word13>, #8, #28
    ubfx x<digit31>, x<word13>, #36, #28
    orr x<pair15>, x<digit30>, x<digit31>, lsl #32
    fmov d7, x<pair14>
    ins v7.d[1], x<pair15>
    ldr x<word14>, [x2, #112]
    ubfx x<digit32>, x<word14>, #0, #28
    ubfx x<digit33>, x<word14>, #28, #28
    orr x<pair16>, x<digit32>, x<digit33>, lsl #32
    ldr x<word15>, [x2, #120]
    extr x<digit34>, x<word15>, x<word14>, #56
    and x<digit34>, x<digit34>, #0xfffffff
    ubfx x<digit35>, x<word15>, #20, #28
    orr x<pair17>, x<digit34>, x<digit35>, lsl #32
    fmov d8, x<pair16>
    ins v8.d[1], x<pair17>
slothy_zone9_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone10_begin:
    ldr x<word15>, [x2, #120]
    ldr x<word16>, [x2, #128]
    extr x<digit36>, x<word16>, x<word15>, #48
    and x<digit36>, x<digit36>, #0xfffffff
    ubfx x<digit37>, x<word16>, #12, #28
    orr x<pair18>, x<digit36>, x<digit37>, lsl #32
    ldr x<word17>, [x2, #136]
    extr x<digit38>, x<word17>, x<word16>, #40
    and x<digit38>, x<digit38>, #0xfffffff
    ubfx x<digit39>, x<word17>, #4, #28
    orr x<pair19>, x<digit38>, x<digit39>, lsl #32
    fmov d9, x<pair18>
    ins v9.d[1], x<pair19>
    ubfx x<digit40>, x<word17>, #32, #28
    ldr x<word18>, [x2, #144]
    extr x<digit41>, x<word18>, x<word17>, #60
    and x<digit41>, x<digit41>, #0xfffffff
    orr x<pair20>, x<digit40>, x<digit41>, lsl #32
    ubfx x<digit42>, x<word18>, #24, #28
    ldr x<word19>, [x2, #152]
    extr x<digit43>, x<word19>, x<word18>, #52
    and x<digit43>, x<digit43>, #0xfffffff
    orr x<pair21>, x<digit42>, x<digit43>, lsl #32
    fmov d10, x<pair20>
    ins v10.d[1], x<pair21>
    ubfx x<digit44>, x<word19>, #16, #28
    ldr x<word20>, [x2, #160]
    extr x<digit45>, x<word20>, x<word19>, #44
    and x<digit45>, x<digit45>, #0xfffffff
    orr x<pair22>, x<digit44>, x<digit45>, lsl #32
    ubfx x<digit46>, x<word20>, #8, #28
    ubfx x<digit47>, x<word20>, #36, #28
    orr x<pair23>, x<digit46>, x<digit47>, lsl #32
    fmov d11, x<pair22>
    ins v11.d[1], x<pair23>
slothy_zone10_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone11_begin:
    ldr x<word21>, [x2, #168]
    ubfx x<digit48>, x<word21>, #0, #28
    ubfx x<digit49>, x<word21>, #28, #28
    orr x<pair24>, x<digit48>, x<digit49>, lsl #32
    ldr x<word22>, [x2, #176]
    extr x<digit50>, x<word22>, x<word21>, #56
    and x<digit50>, x<digit50>, #0xfffffff
    ubfx x<digit51>, x<word22>, #20, #28
    orr x<pair25>, x<digit50>, x<digit51>, lsl #32
    fmov d12, x<pair24>
    ins v12.d[1], x<pair25>
    ldr x<word23>, [x2, #184]
    extr x<digit52>, x<word23>, x<word22>, #48
    and x<digit52>, x<digit52>, #0xfffffff
    ubfx x<digit53>, x<word23>, #12, #28
    orr x<pair26>, x<digit52>, x<digit53>, lsl #32
    ldr x<word24>, [x2, #192]
    extr x<digit54>, x<word24>, x<word23>, #40
    and x<digit54>, x<digit54>, #0xfffffff
    ubfx x<digit55>, x<word24>, #4, #28
    orr x<pair27>, x<digit54>, x<digit55>, lsl #32
    fmov d13, x<pair26>
    ins v13.d[1], x<pair27>
    ubfx x<digit56>, x<word24>, #32, #28
    ldr x<word25>, [x2, #200]
    extr x<digit57>, x<word25>, x<word24>, #60
    and x<digit57>, x<digit57>, #0xfffffff
    orr x<pair28>, x<digit56>, x<digit57>, lsl #32
    ubfx x<digit58>, x<word25>, #24, #28
    ldr x<word26>, [x2, #208]
    extr x<digit59>, x<word26>, x<word25>, #52
    and x<digit59>, x<digit59>, #0xfffffff
    orr x<pair29>, x<digit58>, x<digit59>, lsl #32
    fmov d14, x<pair28>
    ins v14.d[1], x<pair29>
slothy_zone11_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone12_begin:
    ldr x<word26>, [x2, #208]
    ubfx x<digit60>, x<word26>, #16, #28
    ldr x<word27>, [x2, #216]
    extr x<digit61>, x<word27>, x<word26>, #44
    and x<digit61>, x<digit61>, #0xfffffff
    orr x<pair30>, x<digit60>, x<digit61>, lsl #32
    ubfx x<digit62>, x<word27>, #8, #28
    ubfx x<digit63>, x<word27>, #36, #28
    orr x<pair31>, x<digit62>, x<digit63>, lsl #32
    fmov d15, x<pair30>
    ins v15.d[1], x<pair31>
    ldr x<word28>, [x2, #224]
    ubfx x<digit64>, x<word28>, #0, #28
    ubfx x<digit65>, x<word28>, #28, #28
    orr x<pair32>, x<digit64>, x<digit65>, lsl #32
    ldr x<word29>, [x2, #232]
    extr x<digit66>, x<word29>, x<word28>, #56
    and x<digit66>, x<digit66>, #0xfffffff
    ubfx x<digit67>, x<word29>, #20, #28
    orr x<pair33>, x<digit66>, x<digit67>, lsl #32
    fmov d16, x<pair32>
    ins v16.d[1], x<pair33>
    ldr x<word30>, [x2, #240]
    extr x<digit68>, x<word30>, x<word29>, #48
    and x<digit68>, x<digit68>, #0xfffffff
    ubfx x<digit69>, x<word30>, #12, #28
    orr x<pair34>, x<digit68>, x<digit69>, lsl #32
    ldr x<word31>, [x2, #248]
    extr x<digit70>, x<word31>, x<word30>, #40
    and x<digit70>, x<digit70>, #0xfffffff
    ubfx x<digit71>, x<word31>, #4, #28
    orr x<pair35>, x<digit70>, x<digit71>, lsl #32
    fmov d17, x<pair34>
    ins v17.d[1], x<pair35>
slothy_zone12_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone13_begin:
    ldr x<word31>, [x2, #248]
    ubfx x<digit72>, x<word31>, #32, #28
    ubfx x<digit73>, x<word31>, #60, #4
    orr x<pair36>, x<digit72>, x<digit73>, lsl #32
    movi v18.16b, #0
    ins v18.d[0], x<pair36>
slothy_zone13_end:

    // Store odd-aligned windows of the packed A coefficients.
slothy_zone14_begin:
    movi v<zero>.16b, #0
    ldr q<aligned0>, [x3, #0]
    ext v<odd>.16b, v<zero>.16b, v<aligned0>.16b, #12
    str q<odd>, [x3, #304]
    ldr q<aligned1>, [x3, #16]
    ext v<odd>.16b, v<aligned0>.16b, v<aligned1>.16b, #12
    str q<odd>, [x3, #320]
    ldr q<aligned2>, [x3, #32]
    ext v<odd>.16b, v<aligned1>.16b, v<aligned2>.16b, #12
    str q<odd>, [x3, #336]
    ldr q<aligned3>, [x3, #48]
    ext v<odd>.16b, v<aligned2>.16b, v<aligned3>.16b, #12
    str q<odd>, [x3, #352]
    ldr q<aligned4>, [x3, #64]
    ext v<odd>.16b, v<aligned3>.16b, v<aligned4>.16b, #12
    str q<odd>, [x3, #368]
    ldr q<aligned5>, [x3, #80]
    ext v<odd>.16b, v<aligned4>.16b, v<aligned5>.16b, #12
    str q<odd>, [x3, #384]
    ldr q<aligned6>, [x3, #96]
    ext v<odd>.16b, v<aligned5>.16b, v<aligned6>.16b, #12
    str q<odd>, [x3, #400]
    ldr q<aligned7>, [x3, #112]
    ext v<odd>.16b, v<aligned6>.16b, v<aligned7>.16b, #12
    str q<odd>, [x3, #416]
    ldr q<aligned8>, [x3, #128]
    ext v<odd>.16b, v<aligned7>.16b, v<aligned8>.16b, #12
    str q<odd>, [x3, #432]
    ldr q<aligned9>, [x3, #144]
    ext v<odd>.16b, v<aligned8>.16b, v<aligned9>.16b, #12
    str q<odd>, [x3, #448]
    ldr q<aligned10>, [x3, #160]
    ext v<odd>.16b, v<aligned9>.16b, v<aligned10>.16b, #12
    str q<odd>, [x3, #464]
    ldr q<aligned11>, [x3, #176]
    ext v<odd>.16b, v<aligned10>.16b, v<aligned11>.16b, #12
    str q<odd>, [x3, #480]
    ldr q<aligned12>, [x3, #192]
    ext v<odd>.16b, v<aligned11>.16b, v<aligned12>.16b, #12
    str q<odd>, [x3, #496]
    ldr q<aligned13>, [x3, #208]
    ext v<odd>.16b, v<aligned12>.16b, v<aligned13>.16b, #12
    str q<odd>, [x3, #512]
    ldr q<aligned14>, [x3, #224]
    ext v<odd>.16b, v<aligned13>.16b, v<aligned14>.16b, #12
    str q<odd>, [x3, #528]
    ldr q<aligned15>, [x3, #240]
    ext v<odd>.16b, v<aligned14>.16b, v<aligned15>.16b, #12
    str q<odd>, [x3, #544]
    ldr q<aligned16>, [x3, #256]
    ext v<odd>.16b, v<aligned15>.16b, v<aligned16>.16b, #12
    str q<odd>, [x3, #560]
    ldr q<aligned17>, [x3, #272]
    ext v<odd>.16b, v<aligned16>.16b, v<aligned17>.16b, #12
    str q<odd>, [x3, #576]
    ldr q<aligned18>, [x3, #288]
    ext v<odd>.16b, v<aligned17>.16b, v<aligned18>.16b, #12
    str q<odd>, [x3, #592]
slothy_zone14_end:

    // Initialize the integer carry and output word packers.
slothy_zone15_begin:
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone15_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone16_begin:
    ldr q<window0>, [x3, #0]
    umull v<pair0>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair1>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #304]
    umlal v<pair0>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair1>.2d, v<window1>.4s, v0.s[1]
    umlal v<pair1>.2d, v<window0>.2s, v0.s[2]
    umlal v<pair1>.2d, v<window1>.2s, v0.s[3]
    umov x<coefficient>, v<pair0>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair0>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair1>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #0]
    lsr x6, x<digit_out>, #8
    umov x<coefficient>, v<pair1>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
slothy_zone16_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone17_begin:
    ldr q<window0>, [x3, #16]
    umull v<pair2>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair3>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #320]
    umlal v<pair2>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair3>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #0]
    umlal2 v<pair2>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair3>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #304]
    umlal2 v<pair2>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair3>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair2>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair3>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair2>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair3>.2d, v<window3>.4s, v1.s[1]
    umlal v<pair3>.2d, v<window2>.2s, v1.s[2]
    umlal v<pair3>.2d, v<window3>.2s, v1.s[3]
    umov x<coefficient>, v<pair2>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #8]
    lsr x5, x<digit_out>, #16
    umov x<coefficient>, v<pair2>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair3>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #16]
    lsr x6, x<digit_out>, #24
    umov x<coefficient>, v<pair3>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
slothy_zone17_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone18_begin:
    ldr q<window0>, [x3, #32]
    umull v<pair4>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair5>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #336]
    umlal v<pair4>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair5>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #16]
    umlal2 v<pair4>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair5>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #320]
    umlal2 v<pair4>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair5>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair4>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair5>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair4>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair5>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #0]
    umlal2 v<pair4>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair5>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #304]
    umlal2 v<pair4>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair5>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair4>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair5>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair4>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair5>.2d, v<window5>.4s, v2.s[1]
    umlal v<pair5>.2d, v<window4>.2s, v2.s[2]
    umlal v<pair5>.2d, v<window5>.2s, v2.s[3]
    umov x<coefficient>, v<pair4>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair4>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #24]
    lsr x5, x<digit_out>, #4
    umov x<coefficient>, v<pair5>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair5>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #32]
    lsr x6, x<digit_out>, #12
slothy_zone18_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone19_begin:
    ldr q<window0>, [x3, #48]
    umull v<pair6>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair7>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #352]
    umlal v<pair6>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair7>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #32]
    umlal2 v<pair6>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair7>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #336]
    umlal2 v<pair6>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair7>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair6>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair7>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair6>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair7>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #16]
    umlal2 v<pair6>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair7>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #320]
    umlal2 v<pair6>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair7>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair6>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair7>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair6>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair7>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #0]
    umlal2 v<pair6>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair7>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #304]
    umlal2 v<pair6>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair7>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair6>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair7>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair6>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair7>.2d, v<window7>.4s, v3.s[1]
    umlal v<pair7>.2d, v<window6>.2s, v3.s[2]
    umlal v<pair7>.2d, v<window7>.2s, v3.s[3]
    umov x<coefficient>, v<pair6>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair6>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #40]
    lsr x5, x<digit_out>, #20
    umov x<coefficient>, v<pair7>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair7>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #48]
    lsr x6, x<digit_out>, #28
slothy_zone19_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone20_begin:
    ldr q<window0>, [x3, #64]
    umull v<pair8>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair9>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #368]
    umlal v<pair8>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair9>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #48]
    umlal2 v<pair8>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair9>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #352]
    umlal2 v<pair8>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair9>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair8>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair9>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair8>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair9>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #32]
    umlal2 v<pair8>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair9>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #336]
    umlal2 v<pair8>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair9>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair8>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair9>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair8>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair9>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #16]
    umlal2 v<pair8>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair9>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #320]
    umlal2 v<pair8>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair9>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair8>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair9>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair8>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair9>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #0]
    umlal2 v<pair8>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair9>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #304]
    umlal2 v<pair8>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair9>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair8>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair9>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair8>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair9>.2d, v<window9>.4s, v4.s[1]
    umlal v<pair9>.2d, v<window8>.2s, v4.s[2]
    umlal v<pair9>.2d, v<window9>.2s, v4.s[3]
    umov x<coefficient>, v<pair8>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair8>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair9>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #56]
    lsr x5, x<digit_out>, #8
    umov x<coefficient>, v<pair9>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
slothy_zone20_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone21_begin:
    ldr q<window0>, [x3, #80]
    umull v<pair10>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair11>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #384]
    umlal v<pair10>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair11>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #64]
    umlal2 v<pair10>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair11>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #368]
    umlal2 v<pair10>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair11>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair10>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair11>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair10>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair11>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #48]
    umlal2 v<pair10>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair11>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #352]
    umlal2 v<pair10>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair11>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair10>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair11>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair10>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair11>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #32]
    umlal2 v<pair10>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair11>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #336]
    umlal2 v<pair10>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair11>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair10>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair11>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair10>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair11>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #16]
    umlal2 v<pair10>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair11>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #320]
    umlal2 v<pair10>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair11>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair10>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair11>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair10>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair11>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #0]
    umlal2 v<pair10>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair11>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #304]
    umlal2 v<pair10>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair11>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair10>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair11>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair10>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair11>.2d, v<window11>.4s, v5.s[1]
    umlal v<pair11>.2d, v<window10>.2s, v5.s[2]
    umlal v<pair11>.2d, v<window11>.2s, v5.s[3]
    umov x<coefficient>, v<pair10>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #64]
    lsr x6, x<digit_out>, #16
    umov x<coefficient>, v<pair10>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair11>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #72]
    lsr x5, x<digit_out>, #24
    umov x<coefficient>, v<pair11>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
slothy_zone21_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone22_begin:
    ldr q<window0>, [x3, #96]
    umull v<pair12>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair13>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #400]
    umlal v<pair12>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair13>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #80]
    umlal2 v<pair12>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair13>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #384]
    umlal2 v<pair12>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair13>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair12>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair13>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair12>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair13>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #64]
    umlal2 v<pair12>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair13>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #368]
    umlal2 v<pair12>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair13>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair12>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair13>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair12>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair13>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #48]
    umlal2 v<pair12>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair13>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #352]
    umlal2 v<pair12>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair13>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair12>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair13>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair12>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair13>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #32]
    umlal2 v<pair12>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair13>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #336]
    umlal2 v<pair12>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair13>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair12>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair13>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair12>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair13>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #16]
    umlal2 v<pair12>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair13>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #320]
    umlal2 v<pair12>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair13>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair12>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair13>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair12>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair13>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #0]
    umlal2 v<pair12>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair13>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #304]
    umlal2 v<pair12>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair13>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair12>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair13>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair12>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair13>.2d, v<window13>.4s, v6.s[1]
    umlal v<pair13>.2d, v<window12>.2s, v6.s[2]
    umlal v<pair13>.2d, v<window13>.2s, v6.s[3]
    umov x<coefficient>, v<pair12>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair12>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #80]
    lsr x6, x<digit_out>, #4
    umov x<coefficient>, v<pair13>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair13>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #88]
    lsr x5, x<digit_out>, #12
slothy_zone22_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone23_begin:
    ldr q<window0>, [x3, #112]
    umull v<pair14>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair15>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #416]
    umlal v<pair14>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair15>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #96]
    umlal2 v<pair14>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair15>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #400]
    umlal2 v<pair14>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair15>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair14>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair15>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair14>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair15>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #80]
    umlal2 v<pair14>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair15>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #384]
    umlal2 v<pair14>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair15>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair14>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair15>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair14>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair15>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #64]
    umlal2 v<pair14>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair15>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #368]
    umlal2 v<pair14>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair15>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair14>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair15>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair14>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair15>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #48]
    umlal2 v<pair14>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair15>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #352]
    umlal2 v<pair14>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair15>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair14>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair15>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair14>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair15>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #32]
    umlal2 v<pair14>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair15>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #336]
    umlal2 v<pair14>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair15>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair14>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair15>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair14>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair15>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #16]
    umlal2 v<pair14>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair15>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #320]
    umlal2 v<pair14>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair15>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair14>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair15>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair14>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair15>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #0]
    umlal2 v<pair14>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair15>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #304]
    umlal2 v<pair14>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair15>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair14>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair15>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair14>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair15>.2d, v<window15>.4s, v7.s[1]
    umlal v<pair15>.2d, v<window14>.2s, v7.s[2]
    umlal v<pair15>.2d, v<window15>.2s, v7.s[3]
    umov x<coefficient>, v<pair14>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair14>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #96]
    lsr x6, x<digit_out>, #20
    umov x<coefficient>, v<pair15>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair15>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #104]
    lsr x5, x<digit_out>, #28
slothy_zone23_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone24_begin:
    ldr q<window0>, [x3, #128]
    umull v<pair16>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair17>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #432]
    umlal v<pair16>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair17>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #112]
    umlal2 v<pair16>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair17>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #416]
    umlal2 v<pair16>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair17>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair16>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair17>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair16>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair17>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #96]
    umlal2 v<pair16>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair17>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #400]
    umlal2 v<pair16>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair17>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair16>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair17>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair16>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair17>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #80]
    umlal2 v<pair16>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair17>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #384]
    umlal2 v<pair16>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair17>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair16>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair17>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair16>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair17>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #64]
    umlal2 v<pair16>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair17>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #368]
    umlal2 v<pair16>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair17>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair16>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair17>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair16>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair17>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #48]
    umlal2 v<pair16>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair17>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #352]
    umlal2 v<pair16>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair17>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair16>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair17>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair16>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair17>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #32]
    umlal2 v<pair16>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair17>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #336]
    umlal2 v<pair16>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair17>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair16>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair17>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair16>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair17>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #16]
    umlal2 v<pair16>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair17>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #320]
    umlal2 v<pair16>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair17>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair16>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair17>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair16>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair17>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #0]
    umlal2 v<pair16>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair17>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #304]
    umlal2 v<pair16>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair17>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair16>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair17>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair16>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair17>.2d, v<window17>.4s, v8.s[1]
    umlal v<pair17>.2d, v<window16>.2s, v8.s[2]
    umlal v<pair17>.2d, v<window17>.2s, v8.s[3]
    umov x<coefficient>, v<pair16>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair16>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair17>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #112]
    lsr x6, x<digit_out>, #8
    umov x<coefficient>, v<pair17>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
slothy_zone24_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone25_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair18>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair19>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #448]
    umlal v<pair18>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair19>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair18>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair19>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #432]
    umlal2 v<pair18>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair19>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair18>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair19>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair18>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair19>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair18>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair19>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #416]
    umlal2 v<pair18>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair19>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair18>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair19>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair18>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair19>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair18>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair19>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #400]
    umlal2 v<pair18>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair19>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair18>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair19>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair18>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair19>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #80]
    umlal2 v<pair18>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair19>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #384]
    umlal2 v<pair18>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair19>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair18>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair19>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair18>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair19>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #64]
    umlal2 v<pair18>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair19>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #368]
    umlal2 v<pair18>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair19>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair18>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair19>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair18>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair19>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #48]
    umlal2 v<pair18>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair19>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #352]
    umlal2 v<pair18>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair19>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair18>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair19>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair18>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair19>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #32]
    umlal2 v<pair18>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair19>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #336]
    umlal2 v<pair18>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair19>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair18>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair19>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair18>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair19>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #16]
    umlal2 v<pair18>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair19>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #320]
    umlal2 v<pair18>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair19>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair18>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair19>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair18>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair19>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #0]
    umlal2 v<pair18>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair19>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #304]
    umlal2 v<pair18>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair19>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair18>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair19>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair18>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair19>.2d, v<window19>.4s, v9.s[1]
    umlal v<pair19>.2d, v<window18>.2s, v9.s[2]
    umlal v<pair19>.2d, v<window19>.2s, v9.s[3]
    umov x<coefficient>, v<pair18>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #120]
    lsr x5, x<digit_out>, #16
    umov x<coefficient>, v<pair18>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair19>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #128]
    lsr x6, x<digit_out>, #24
    umov x<coefficient>, v<pair19>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
slothy_zone25_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone26_begin:
    ldr q<window0>, [x3, #160]
    umull v<pair20>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair21>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #464]
    umlal v<pair20>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair21>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #144]
    umlal2 v<pair20>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair21>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #448]
    umlal2 v<pair20>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair21>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair20>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair21>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair20>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair21>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #128]
    umlal2 v<pair20>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair21>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #432]
    umlal2 v<pair20>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair21>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair20>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair21>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair20>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair21>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #112]
    umlal2 v<pair20>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair21>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #416]
    umlal2 v<pair20>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair21>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair20>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair21>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair20>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair21>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #96]
    umlal2 v<pair20>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair21>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #400]
    umlal2 v<pair20>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair21>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair20>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair21>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair20>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair21>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #80]
    umlal2 v<pair20>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair21>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #384]
    umlal2 v<pair20>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair21>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair20>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair21>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair20>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair21>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #64]
    umlal2 v<pair20>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair21>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #368]
    umlal2 v<pair20>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair21>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair20>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair21>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair20>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair21>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #48]
    umlal2 v<pair20>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair21>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #352]
    umlal2 v<pair20>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair21>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair20>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair21>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair20>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair21>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #32]
    umlal2 v<pair20>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair21>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #336]
    umlal2 v<pair20>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair21>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair20>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair21>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair20>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair21>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #16]
    umlal2 v<pair20>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair21>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #320]
    umlal2 v<pair20>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair21>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair20>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair21>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair20>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair21>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #0]
    umlal2 v<pair20>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair21>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #304]
    umlal2 v<pair20>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair21>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair20>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair21>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair20>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair21>.2d, v<window21>.4s, v10.s[1]
    umlal v<pair21>.2d, v<window20>.2s, v10.s[2]
    umlal v<pair21>.2d, v<window21>.2s, v10.s[3]
    umov x<coefficient>, v<pair20>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair20>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #136]
    lsr x5, x<digit_out>, #4
    umov x<coefficient>, v<pair21>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair21>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #144]
    lsr x6, x<digit_out>, #12
slothy_zone26_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone27_begin:
    ldr q<window0>, [x3, #176]
    umull v<pair22>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair23>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #480]
    umlal v<pair22>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair23>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #160]
    umlal2 v<pair22>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair23>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #464]
    umlal2 v<pair22>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair23>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair22>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair23>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair22>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair23>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #144]
    umlal2 v<pair22>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair23>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #448]
    umlal2 v<pair22>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair23>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair22>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair23>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair22>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair23>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #128]
    umlal2 v<pair22>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair23>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #432]
    umlal2 v<pair22>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair23>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair22>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair23>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair22>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair23>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #112]
    umlal2 v<pair22>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair23>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #416]
    umlal2 v<pair22>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair23>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair22>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair23>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair22>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair23>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #96]
    umlal2 v<pair22>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair23>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #400]
    umlal2 v<pair22>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair23>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair22>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair23>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair22>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair23>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #80]
    umlal2 v<pair22>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair23>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #384]
    umlal2 v<pair22>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair23>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair22>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair23>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair22>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair23>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #64]
    umlal2 v<pair22>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair23>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #368]
    umlal2 v<pair22>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair23>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair22>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair23>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair22>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair23>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #48]
    umlal2 v<pair22>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair23>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #352]
    umlal2 v<pair22>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair23>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair22>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair23>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair22>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair23>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #32]
    umlal2 v<pair22>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair23>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #336]
    umlal2 v<pair22>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair23>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair22>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair23>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair22>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair23>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #16]
    umlal2 v<pair22>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair23>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #320]
    umlal2 v<pair22>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair23>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair22>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair23>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair22>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair23>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #0]
    umlal2 v<pair22>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair23>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #304]
    umlal2 v<pair22>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair23>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair22>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair23>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair22>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair23>.2d, v<window23>.4s, v11.s[1]
    umlal v<pair23>.2d, v<window22>.2s, v11.s[2]
    umlal v<pair23>.2d, v<window23>.2s, v11.s[3]
    umov x<coefficient>, v<pair22>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair22>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #152]
    lsr x5, x<digit_out>, #20
    umov x<coefficient>, v<pair23>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair23>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #160]
    lsr x6, x<digit_out>, #28
slothy_zone27_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone28_begin:
    ldr q<window0>, [x3, #192]
    umull v<pair24>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair25>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #496]
    umlal v<pair24>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair25>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #176]
    umlal2 v<pair24>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair25>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #480]
    umlal2 v<pair24>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair25>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair24>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair25>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair24>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair25>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #160]
    umlal2 v<pair24>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair25>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #464]
    umlal2 v<pair24>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair25>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair24>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair25>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair24>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair25>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #144]
    umlal2 v<pair24>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair25>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #448]
    umlal2 v<pair24>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair25>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair24>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair25>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair24>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair25>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #128]
    umlal2 v<pair24>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair25>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #432]
    umlal2 v<pair24>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair25>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair24>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair25>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair24>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair25>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #112]
    umlal2 v<pair24>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair25>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #416]
    umlal2 v<pair24>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair25>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair24>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair25>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair24>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair25>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #96]
    umlal2 v<pair24>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair25>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #400]
    umlal2 v<pair24>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair25>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair24>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair25>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair24>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair25>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #80]
    umlal2 v<pair24>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair25>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #384]
    umlal2 v<pair24>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair25>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair24>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair25>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair24>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair25>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #64]
    umlal2 v<pair24>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair25>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #368]
    umlal2 v<pair24>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair25>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair24>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair25>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair24>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair25>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #48]
    umlal2 v<pair24>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair25>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #352]
    umlal2 v<pair24>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair25>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair24>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair25>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair24>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair25>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #32]
    umlal2 v<pair24>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair25>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #336]
    umlal2 v<pair24>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair25>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair24>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair25>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair24>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair25>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #16]
    umlal2 v<pair24>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair25>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #320]
    umlal2 v<pair24>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair25>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair24>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair25>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair24>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair25>.2d, v<window23>.4s, v11.s[1]
    ldr q<window24>, [x3, #0]
    umlal2 v<pair24>.2d, v<window24>.4s, v11.s[2]
    umlal v<pair25>.2d, v<window22>.2s, v11.s[2]
    ldr q<window25>, [x3, #304]
    umlal2 v<pair24>.2d, v<window25>.4s, v11.s[3]
    umlal v<pair25>.2d, v<window23>.2s, v11.s[3]
    umlal v<pair24>.2d, v<window24>.2s, v12.s[0]
    umlal2 v<pair25>.2d, v<window24>.4s, v12.s[0]
    umlal v<pair24>.2d, v<window25>.2s, v12.s[1]
    umlal2 v<pair25>.2d, v<window25>.4s, v12.s[1]
    umlal v<pair25>.2d, v<window24>.2s, v12.s[2]
    umlal v<pair25>.2d, v<window25>.2s, v12.s[3]
    umov x<coefficient>, v<pair24>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair24>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair25>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #168]
    lsr x5, x<digit_out>, #8
    umov x<coefficient>, v<pair25>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
slothy_zone28_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone29_begin:
    ldr q<window0>, [x3, #208]
    umull v<pair26>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair27>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #512]
    umlal v<pair26>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair27>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #192]
    umlal2 v<pair26>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair27>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #496]
    umlal2 v<pair26>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair27>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair26>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair27>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair26>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair27>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #176]
    umlal2 v<pair26>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair27>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #480]
    umlal2 v<pair26>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair27>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair26>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair27>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair26>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair27>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #160]
    umlal2 v<pair26>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair27>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #464]
    umlal2 v<pair26>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair27>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair26>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair27>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair26>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair27>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #144]
    umlal2 v<pair26>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair27>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #448]
    umlal2 v<pair26>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair27>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair26>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair27>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair26>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair27>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #128]
    umlal2 v<pair26>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair27>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #432]
    umlal2 v<pair26>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair27>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair26>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair27>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair26>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair27>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #112]
    umlal2 v<pair26>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair27>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #416]
    umlal2 v<pair26>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair27>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair26>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair27>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair26>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair27>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #96]
    umlal2 v<pair26>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair27>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #400]
    umlal2 v<pair26>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair27>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair26>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair27>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair26>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair27>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #80]
    umlal2 v<pair26>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair27>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #384]
    umlal2 v<pair26>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair27>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair26>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair27>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair26>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair27>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #64]
    umlal2 v<pair26>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair27>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #368]
    umlal2 v<pair26>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair27>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair26>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair27>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair26>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair27>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #48]
    umlal2 v<pair26>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair27>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #352]
    umlal2 v<pair26>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair27>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair26>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair27>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair26>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair27>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #32]
    umlal2 v<pair26>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair27>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #336]
    umlal2 v<pair26>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair27>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair26>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair27>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair26>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair27>.2d, v<window23>.4s, v11.s[1]
    ldr q<window24>, [x3, #16]
    umlal2 v<pair26>.2d, v<window24>.4s, v11.s[2]
    umlal v<pair27>.2d, v<window22>.2s, v11.s[2]
    ldr q<window25>, [x3, #320]
    umlal2 v<pair26>.2d, v<window25>.4s, v11.s[3]
    umlal v<pair27>.2d, v<window23>.2s, v11.s[3]
    umlal v<pair26>.2d, v<window24>.2s, v12.s[0]
    umlal2 v<pair27>.2d, v<window24>.4s, v12.s[0]
    umlal v<pair26>.2d, v<window25>.2s, v12.s[1]
    umlal2 v<pair27>.2d, v<window25>.4s, v12.s[1]
    ldr q<window26>, [x3, #0]
    umlal2 v<pair26>.2d, v<window26>.4s, v12.s[2]
    umlal v<pair27>.2d, v<window24>.2s, v12.s[2]
    ldr q<window27>, [x3, #304]
    umlal2 v<pair26>.2d, v<window27>.4s, v12.s[3]
    umlal v<pair27>.2d, v<window25>.2s, v12.s[3]
    umlal v<pair26>.2d, v<window26>.2s, v13.s[0]
    umlal2 v<pair27>.2d, v<window26>.4s, v13.s[0]
    umlal v<pair26>.2d, v<window27>.2s, v13.s[1]
    umlal2 v<pair27>.2d, v<window27>.4s, v13.s[1]
    umlal v<pair27>.2d, v<window26>.2s, v13.s[2]
    umlal v<pair27>.2d, v<window27>.2s, v13.s[3]
    umov x<coefficient>, v<pair26>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #176]
    lsr x6, x<digit_out>, #16
    umov x<coefficient>, v<pair26>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair27>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #184]
    lsr x5, x<digit_out>, #24
    umov x<coefficient>, v<pair27>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
slothy_zone29_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone30_begin:
    ldr q<window0>, [x3, #224]
    umull v<pair28>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair29>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #528]
    umlal v<pair28>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair29>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #208]
    umlal2 v<pair28>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair29>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #512]
    umlal2 v<pair28>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair29>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair28>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair29>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair28>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair29>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #192]
    umlal2 v<pair28>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair29>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #496]
    umlal2 v<pair28>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair29>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair28>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair29>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair28>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair29>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #176]
    umlal2 v<pair28>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair29>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #480]
    umlal2 v<pair28>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair29>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair28>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair29>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair28>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair29>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #160]
    umlal2 v<pair28>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair29>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #464]
    umlal2 v<pair28>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair29>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair28>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair29>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair28>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair29>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #144]
    umlal2 v<pair28>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair29>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #448]
    umlal2 v<pair28>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair29>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair28>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair29>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair28>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair29>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #128]
    umlal2 v<pair28>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair29>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #432]
    umlal2 v<pair28>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair29>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair28>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair29>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair28>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair29>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #112]
    umlal2 v<pair28>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair29>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #416]
    umlal2 v<pair28>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair29>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair28>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair29>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair28>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair29>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #96]
    umlal2 v<pair28>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair29>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #400]
    umlal2 v<pair28>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair29>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair28>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair29>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair28>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair29>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #80]
    umlal2 v<pair28>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair29>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #384]
    umlal2 v<pair28>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair29>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair28>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair29>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair28>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair29>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #64]
    umlal2 v<pair28>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair29>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #368]
    umlal2 v<pair28>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair29>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair28>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair29>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair28>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair29>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #48]
    umlal2 v<pair28>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair29>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #352]
    umlal2 v<pair28>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair29>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair28>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair29>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair28>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair29>.2d, v<window23>.4s, v11.s[1]
    ldr q<window24>, [x3, #32]
    umlal2 v<pair28>.2d, v<window24>.4s, v11.s[2]
    umlal v<pair29>.2d, v<window22>.2s, v11.s[2]
    ldr q<window25>, [x3, #336]
    umlal2 v<pair28>.2d, v<window25>.4s, v11.s[3]
    umlal v<pair29>.2d, v<window23>.2s, v11.s[3]
    umlal v<pair28>.2d, v<window24>.2s, v12.s[0]
    umlal2 v<pair29>.2d, v<window24>.4s, v12.s[0]
    umlal v<pair28>.2d, v<window25>.2s, v12.s[1]
    umlal2 v<pair29>.2d, v<window25>.4s, v12.s[1]
    ldr q<window26>, [x3, #16]
    umlal2 v<pair28>.2d, v<window26>.4s, v12.s[2]
    umlal v<pair29>.2d, v<window24>.2s, v12.s[2]
    ldr q<window27>, [x3, #320]
    umlal2 v<pair28>.2d, v<window27>.4s, v12.s[3]
    umlal v<pair29>.2d, v<window25>.2s, v12.s[3]
    umlal v<pair28>.2d, v<window26>.2s, v13.s[0]
    umlal2 v<pair29>.2d, v<window26>.4s, v13.s[0]
    umlal v<pair28>.2d, v<window27>.2s, v13.s[1]
    umlal2 v<pair29>.2d, v<window27>.4s, v13.s[1]
    ldr q<window28>, [x3, #0]
    umlal2 v<pair28>.2d, v<window28>.4s, v13.s[2]
    umlal v<pair29>.2d, v<window26>.2s, v13.s[2]
    ldr q<window29>, [x3, #304]
    umlal2 v<pair28>.2d, v<window29>.4s, v13.s[3]
    umlal v<pair29>.2d, v<window27>.2s, v13.s[3]
    umlal v<pair28>.2d, v<window28>.2s, v14.s[0]
    umlal2 v<pair29>.2d, v<window28>.4s, v14.s[0]
    umlal v<pair28>.2d, v<window29>.2s, v14.s[1]
    umlal2 v<pair29>.2d, v<window29>.4s, v14.s[1]
    umlal v<pair29>.2d, v<window28>.2s, v14.s[2]
    umlal v<pair29>.2d, v<window29>.2s, v14.s[3]
    umov x<coefficient>, v<pair28>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair28>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #192]
    lsr x6, x<digit_out>, #4
    umov x<coefficient>, v<pair29>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair29>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #200]
    lsr x5, x<digit_out>, #12
slothy_zone30_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone31_begin:
    ldr q<window0>, [x3, #240]
    umull v<pair30>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair31>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #544]
    umlal v<pair30>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair31>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #224]
    umlal2 v<pair30>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair31>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #528]
    umlal2 v<pair30>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair31>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair30>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair31>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair30>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair31>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #208]
    umlal2 v<pair30>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair31>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #512]
    umlal2 v<pair30>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair31>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair30>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair31>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair30>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair31>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #192]
    umlal2 v<pair30>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair31>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #496]
    umlal2 v<pair30>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair31>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair30>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair31>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair30>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair31>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #176]
    umlal2 v<pair30>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair31>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #480]
    umlal2 v<pair30>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair31>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair30>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair31>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair30>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair31>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #160]
    umlal2 v<pair30>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair31>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #464]
    umlal2 v<pair30>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair31>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair30>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair31>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair30>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair31>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #144]
    umlal2 v<pair30>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair31>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #448]
    umlal2 v<pair30>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair31>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair30>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair31>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair30>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair31>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #128]
    umlal2 v<pair30>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair31>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #432]
    umlal2 v<pair30>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair31>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair30>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair31>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair30>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair31>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #112]
    umlal2 v<pair30>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair31>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #416]
    umlal2 v<pair30>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair31>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair30>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair31>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair30>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair31>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #96]
    umlal2 v<pair30>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair31>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #400]
    umlal2 v<pair30>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair31>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair30>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair31>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair30>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair31>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #80]
    umlal2 v<pair30>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair31>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #384]
    umlal2 v<pair30>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair31>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair30>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair31>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair30>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair31>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #64]
    umlal2 v<pair30>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair31>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #368]
    umlal2 v<pair30>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair31>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair30>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair31>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair30>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair31>.2d, v<window23>.4s, v11.s[1]
    ldr q<window24>, [x3, #48]
    umlal2 v<pair30>.2d, v<window24>.4s, v11.s[2]
    umlal v<pair31>.2d, v<window22>.2s, v11.s[2]
    ldr q<window25>, [x3, #352]
    umlal2 v<pair30>.2d, v<window25>.4s, v11.s[3]
    umlal v<pair31>.2d, v<window23>.2s, v11.s[3]
    umlal v<pair30>.2d, v<window24>.2s, v12.s[0]
    umlal2 v<pair31>.2d, v<window24>.4s, v12.s[0]
    umlal v<pair30>.2d, v<window25>.2s, v12.s[1]
    umlal2 v<pair31>.2d, v<window25>.4s, v12.s[1]
    ldr q<window26>, [x3, #32]
    umlal2 v<pair30>.2d, v<window26>.4s, v12.s[2]
    umlal v<pair31>.2d, v<window24>.2s, v12.s[2]
    ldr q<window27>, [x3, #336]
    umlal2 v<pair30>.2d, v<window27>.4s, v12.s[3]
    umlal v<pair31>.2d, v<window25>.2s, v12.s[3]
    umlal v<pair30>.2d, v<window26>.2s, v13.s[0]
    umlal2 v<pair31>.2d, v<window26>.4s, v13.s[0]
    umlal v<pair30>.2d, v<window27>.2s, v13.s[1]
    umlal2 v<pair31>.2d, v<window27>.4s, v13.s[1]
    ldr q<window28>, [x3, #16]
    umlal2 v<pair30>.2d, v<window28>.4s, v13.s[2]
    umlal v<pair31>.2d, v<window26>.2s, v13.s[2]
    ldr q<window29>, [x3, #320]
    umlal2 v<pair30>.2d, v<window29>.4s, v13.s[3]
    umlal v<pair31>.2d, v<window27>.2s, v13.s[3]
    umlal v<pair30>.2d, v<window28>.2s, v14.s[0]
    umlal2 v<pair31>.2d, v<window28>.4s, v14.s[0]
    umlal v<pair30>.2d, v<window29>.2s, v14.s[1]
    umlal2 v<pair31>.2d, v<window29>.4s, v14.s[1]
    ldr q<window30>, [x3, #0]
    umlal2 v<pair30>.2d, v<window30>.4s, v14.s[2]
    umlal v<pair31>.2d, v<window28>.2s, v14.s[2]
    ldr q<window31>, [x3, #304]
    umlal2 v<pair30>.2d, v<window31>.4s, v14.s[3]
    umlal v<pair31>.2d, v<window29>.2s, v14.s[3]
    umlal v<pair30>.2d, v<window30>.2s, v15.s[0]
    umlal2 v<pair31>.2d, v<window30>.4s, v15.s[0]
    umlal v<pair30>.2d, v<window31>.2s, v15.s[1]
    umlal2 v<pair31>.2d, v<window31>.4s, v15.s[1]
    umlal v<pair31>.2d, v<window30>.2s, v15.s[2]
    umlal v<pair31>.2d, v<window31>.2s, v15.s[3]
    umov x<coefficient>, v<pair30>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair30>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #208]
    lsr x6, x<digit_out>, #20
    umov x<coefficient>, v<pair31>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair31>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #216]
    lsr x5, x<digit_out>, #28
slothy_zone31_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone32_begin:
    ldr q<window0>, [x3, #256]
    umull v<pair32>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair33>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #560]
    umlal v<pair32>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair33>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #240]
    umlal2 v<pair32>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair33>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #544]
    umlal2 v<pair32>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair33>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair32>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair33>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair32>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair33>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #224]
    umlal2 v<pair32>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair33>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #528]
    umlal2 v<pair32>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair33>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair32>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair33>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair32>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair33>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #208]
    umlal2 v<pair32>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair33>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #512]
    umlal2 v<pair32>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair33>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair32>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair33>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair32>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair33>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #192]
    umlal2 v<pair32>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair33>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #496]
    umlal2 v<pair32>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair33>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair32>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair33>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair32>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair33>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #176]
    umlal2 v<pair32>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair33>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #480]
    umlal2 v<pair32>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair33>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair32>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair33>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair32>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair33>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #160]
    umlal2 v<pair32>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair33>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #464]
    umlal2 v<pair32>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair33>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair32>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair33>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair32>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair33>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #144]
    umlal2 v<pair32>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair33>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #448]
    umlal2 v<pair32>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair33>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair32>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair33>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair32>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair33>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #128]
    umlal2 v<pair32>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair33>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #432]
    umlal2 v<pair32>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair33>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair32>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair33>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair32>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair33>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #112]
    umlal2 v<pair32>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair33>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #416]
    umlal2 v<pair32>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair33>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair32>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair33>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair32>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair33>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #96]
    umlal2 v<pair32>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair33>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #400]
    umlal2 v<pair32>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair33>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair32>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair33>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair32>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair33>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #80]
    umlal2 v<pair32>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair33>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #384]
    umlal2 v<pair32>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair33>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair32>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair33>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair32>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair33>.2d, v<window23>.4s, v11.s[1]
    ldr q<window24>, [x3, #64]
    umlal2 v<pair32>.2d, v<window24>.4s, v11.s[2]
    umlal v<pair33>.2d, v<window22>.2s, v11.s[2]
    ldr q<window25>, [x3, #368]
    umlal2 v<pair32>.2d, v<window25>.4s, v11.s[3]
    umlal v<pair33>.2d, v<window23>.2s, v11.s[3]
    umlal v<pair32>.2d, v<window24>.2s, v12.s[0]
    umlal2 v<pair33>.2d, v<window24>.4s, v12.s[0]
    umlal v<pair32>.2d, v<window25>.2s, v12.s[1]
    umlal2 v<pair33>.2d, v<window25>.4s, v12.s[1]
    ldr q<window26>, [x3, #48]
    umlal2 v<pair32>.2d, v<window26>.4s, v12.s[2]
    umlal v<pair33>.2d, v<window24>.2s, v12.s[2]
    ldr q<window27>, [x3, #352]
    umlal2 v<pair32>.2d, v<window27>.4s, v12.s[3]
    umlal v<pair33>.2d, v<window25>.2s, v12.s[3]
    umlal v<pair32>.2d, v<window26>.2s, v13.s[0]
    umlal2 v<pair33>.2d, v<window26>.4s, v13.s[0]
    umlal v<pair32>.2d, v<window27>.2s, v13.s[1]
    umlal2 v<pair33>.2d, v<window27>.4s, v13.s[1]
    ldr q<window28>, [x3, #32]
    umlal2 v<pair32>.2d, v<window28>.4s, v13.s[2]
    umlal v<pair33>.2d, v<window26>.2s, v13.s[2]
    ldr q<window29>, [x3, #336]
    umlal2 v<pair32>.2d, v<window29>.4s, v13.s[3]
    umlal v<pair33>.2d, v<window27>.2s, v13.s[3]
    umlal v<pair32>.2d, v<window28>.2s, v14.s[0]
    umlal2 v<pair33>.2d, v<window28>.4s, v14.s[0]
    umlal v<pair32>.2d, v<window29>.2s, v14.s[1]
    umlal2 v<pair33>.2d, v<window29>.4s, v14.s[1]
    ldr q<window30>, [x3, #16]
    umlal2 v<pair32>.2d, v<window30>.4s, v14.s[2]
    umlal v<pair33>.2d, v<window28>.2s, v14.s[2]
    ldr q<window31>, [x3, #320]
    umlal2 v<pair32>.2d, v<window31>.4s, v14.s[3]
    umlal v<pair33>.2d, v<window29>.2s, v14.s[3]
    umlal v<pair32>.2d, v<window30>.2s, v15.s[0]
    umlal2 v<pair33>.2d, v<window30>.4s, v15.s[0]
    umlal v<pair32>.2d, v<window31>.2s, v15.s[1]
    umlal2 v<pair33>.2d, v<window31>.4s, v15.s[1]
    ldr q<window32>, [x3, #0]
    umlal2 v<pair32>.2d, v<window32>.4s, v15.s[2]
    umlal v<pair33>.2d, v<window30>.2s, v15.s[2]
    ldr q<window33>, [x3, #304]
    umlal2 v<pair32>.2d, v<window33>.4s, v15.s[3]
    umlal v<pair33>.2d, v<window31>.2s, v15.s[3]
    umlal v<pair32>.2d, v<window32>.2s, v16.s[0]
    umlal2 v<pair33>.2d, v<window32>.4s, v16.s[0]
    umlal v<pair32>.2d, v<window33>.2s, v16.s[1]
    umlal2 v<pair33>.2d, v<window33>.4s, v16.s[1]
    umlal v<pair33>.2d, v<window32>.2s, v16.s[2]
    umlal v<pair33>.2d, v<window33>.2s, v16.s[3]
    umov x<coefficient>, v<pair32>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair32>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair33>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #224]
    lsr x6, x<digit_out>, #8
    umov x<coefficient>, v<pair33>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
slothy_zone32_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone33_begin:
    ldr q<window0>, [x3, #272]
    umull v<pair34>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair35>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #576]
    umlal v<pair34>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair35>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #256]
    umlal2 v<pair34>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair35>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #560]
    umlal2 v<pair34>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair35>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair34>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair35>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair34>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair35>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #240]
    umlal2 v<pair34>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair35>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #544]
    umlal2 v<pair34>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair35>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair34>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair35>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair34>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair35>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #224]
    umlal2 v<pair34>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair35>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #528]
    umlal2 v<pair34>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair35>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair34>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair35>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair34>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair35>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #208]
    umlal2 v<pair34>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair35>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #512]
    umlal2 v<pair34>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair35>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair34>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair35>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair34>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair35>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #192]
    umlal2 v<pair34>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair35>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #496]
    umlal2 v<pair34>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair35>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair34>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair35>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair34>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair35>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #176]
    umlal2 v<pair34>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair35>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #480]
    umlal2 v<pair34>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair35>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair34>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair35>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair34>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair35>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #160]
    umlal2 v<pair34>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair35>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #464]
    umlal2 v<pair34>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair35>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair34>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair35>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair34>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair35>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #144]
    umlal2 v<pair34>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair35>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #448]
    umlal2 v<pair34>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair35>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair34>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair35>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair34>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair35>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #128]
    umlal2 v<pair34>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair35>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #432]
    umlal2 v<pair34>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair35>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair34>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair35>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair34>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair35>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #112]
    umlal2 v<pair34>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair35>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #416]
    umlal2 v<pair34>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair35>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair34>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair35>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair34>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair35>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #96]
    umlal2 v<pair34>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair35>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #400]
    umlal2 v<pair34>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair35>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair34>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair35>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair34>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair35>.2d, v<window23>.4s, v11.s[1]
    ldr q<window24>, [x3, #80]
    umlal2 v<pair34>.2d, v<window24>.4s, v11.s[2]
    umlal v<pair35>.2d, v<window22>.2s, v11.s[2]
    ldr q<window25>, [x3, #384]
    umlal2 v<pair34>.2d, v<window25>.4s, v11.s[3]
    umlal v<pair35>.2d, v<window23>.2s, v11.s[3]
    umlal v<pair34>.2d, v<window24>.2s, v12.s[0]
    umlal2 v<pair35>.2d, v<window24>.4s, v12.s[0]
    umlal v<pair34>.2d, v<window25>.2s, v12.s[1]
    umlal2 v<pair35>.2d, v<window25>.4s, v12.s[1]
    ldr q<window26>, [x3, #64]
    umlal2 v<pair34>.2d, v<window26>.4s, v12.s[2]
    umlal v<pair35>.2d, v<window24>.2s, v12.s[2]
    ldr q<window27>, [x3, #368]
    umlal2 v<pair34>.2d, v<window27>.4s, v12.s[3]
    umlal v<pair35>.2d, v<window25>.2s, v12.s[3]
    umlal v<pair34>.2d, v<window26>.2s, v13.s[0]
    umlal2 v<pair35>.2d, v<window26>.4s, v13.s[0]
    umlal v<pair34>.2d, v<window27>.2s, v13.s[1]
    umlal2 v<pair35>.2d, v<window27>.4s, v13.s[1]
    ldr q<window28>, [x3, #48]
    umlal2 v<pair34>.2d, v<window28>.4s, v13.s[2]
    umlal v<pair35>.2d, v<window26>.2s, v13.s[2]
    ldr q<window29>, [x3, #352]
    umlal2 v<pair34>.2d, v<window29>.4s, v13.s[3]
    umlal v<pair35>.2d, v<window27>.2s, v13.s[3]
    umlal v<pair34>.2d, v<window28>.2s, v14.s[0]
    umlal2 v<pair35>.2d, v<window28>.4s, v14.s[0]
    umlal v<pair34>.2d, v<window29>.2s, v14.s[1]
    umlal2 v<pair35>.2d, v<window29>.4s, v14.s[1]
    ldr q<window30>, [x3, #32]
    umlal2 v<pair34>.2d, v<window30>.4s, v14.s[2]
    umlal v<pair35>.2d, v<window28>.2s, v14.s[2]
    ldr q<window31>, [x3, #336]
    umlal2 v<pair34>.2d, v<window31>.4s, v14.s[3]
    umlal v<pair35>.2d, v<window29>.2s, v14.s[3]
    umlal v<pair34>.2d, v<window30>.2s, v15.s[0]
    umlal2 v<pair35>.2d, v<window30>.4s, v15.s[0]
    umlal v<pair34>.2d, v<window31>.2s, v15.s[1]
    umlal2 v<pair35>.2d, v<window31>.4s, v15.s[1]
    ldr q<window32>, [x3, #16]
    umlal2 v<pair34>.2d, v<window32>.4s, v15.s[2]
    umlal v<pair35>.2d, v<window30>.2s, v15.s[2]
    ldr q<window33>, [x3, #320]
    umlal2 v<pair34>.2d, v<window33>.4s, v15.s[3]
    umlal v<pair35>.2d, v<window31>.2s, v15.s[3]
    umlal v<pair34>.2d, v<window32>.2s, v16.s[0]
    umlal2 v<pair35>.2d, v<window32>.4s, v16.s[0]
    umlal v<pair34>.2d, v<window33>.2s, v16.s[1]
    umlal2 v<pair35>.2d, v<window33>.4s, v16.s[1]
    ldr q<window34>, [x3, #0]
    umlal2 v<pair34>.2d, v<window34>.4s, v16.s[2]
    umlal v<pair35>.2d, v<window32>.2s, v16.s[2]
    ldr q<window35>, [x3, #304]
    umlal2 v<pair34>.2d, v<window35>.4s, v16.s[3]
    umlal v<pair35>.2d, v<window33>.2s, v16.s[3]
    umlal v<pair34>.2d, v<window34>.2s, v17.s[0]
    umlal2 v<pair35>.2d, v<window34>.4s, v17.s[0]
    umlal v<pair34>.2d, v<window35>.2s, v17.s[1]
    umlal2 v<pair35>.2d, v<window35>.4s, v17.s[1]
    umlal v<pair35>.2d, v<window34>.2s, v17.s[2]
    umlal v<pair35>.2d, v<window35>.2s, v17.s[3]
    umov x<coefficient>, v<pair34>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #232]
    lsr x5, x<digit_out>, #16
    umov x<coefficient>, v<pair34>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair35>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #240]
    lsr x6, x<digit_out>, #24
    umov x<coefficient>, v<pair35>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
slothy_zone33_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone34_begin:
    ldr q<window0>, [x3, #288]
    umull v<pair36>.2d, v<window0>.2s, v0.s[0]
    ldr q<window1>, [x3, #592]
    umlal v<pair36>.2d, v<window1>.2s, v0.s[1]
    umull2 v<pair37>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair36>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair37>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair36>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair37>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair36>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair37>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair36>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair37>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair36>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair37>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair36>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair37>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair36>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair37>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair36>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair37>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair36>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair37>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair36>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair37>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair36>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair37>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair36>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair37>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair36>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair37>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair36>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair37>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair36>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair37>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair36>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair37>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair36>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair37>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair36>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair37>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair36>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair37>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair36>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair37>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair36>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair37>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair36>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair37>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair36>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair37>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair36>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair37>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair36>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair37>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair36>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair37>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair36>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair37>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair36>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair37>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair36>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair37>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair36>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair37>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair36>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair37>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair36>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair37>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair36>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair37>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair36>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair37>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair36>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair37>.2d, v<window18>.4s, v9.s[0]
    umlal v<pair36>.2d, v<window19>.2s, v9.s[1]
    umlal2 v<pair37>.2d, v<window19>.4s, v9.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair36>.2d, v<window20>.4s, v9.s[2]
    umlal v<pair37>.2d, v<window18>.2s, v9.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair36>.2d, v<window21>.4s, v9.s[3]
    umlal v<pair37>.2d, v<window19>.2s, v9.s[3]
    umlal v<pair36>.2d, v<window20>.2s, v10.s[0]
    umlal2 v<pair37>.2d, v<window20>.4s, v10.s[0]
    umlal v<pair36>.2d, v<window21>.2s, v10.s[1]
    umlal2 v<pair37>.2d, v<window21>.4s, v10.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair36>.2d, v<window22>.4s, v10.s[2]
    umlal v<pair37>.2d, v<window20>.2s, v10.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair36>.2d, v<window23>.4s, v10.s[3]
    umlal v<pair37>.2d, v<window21>.2s, v10.s[3]
    umlal v<pair36>.2d, v<window22>.2s, v11.s[0]
    umlal2 v<pair37>.2d, v<window22>.4s, v11.s[0]
    umlal v<pair36>.2d, v<window23>.2s, v11.s[1]
    umlal2 v<pair37>.2d, v<window23>.4s, v11.s[1]
    ldr q<window24>, [x3, #96]
    umlal2 v<pair36>.2d, v<window24>.4s, v11.s[2]
    umlal v<pair37>.2d, v<window22>.2s, v11.s[2]
    ldr q<window25>, [x3, #400]
    umlal2 v<pair36>.2d, v<window25>.4s, v11.s[3]
    umlal v<pair37>.2d, v<window23>.2s, v11.s[3]
    umlal v<pair36>.2d, v<window24>.2s, v12.s[0]
    umlal2 v<pair37>.2d, v<window24>.4s, v12.s[0]
    umlal v<pair36>.2d, v<window25>.2s, v12.s[1]
    umlal2 v<pair37>.2d, v<window25>.4s, v12.s[1]
    ldr q<window26>, [x3, #80]
    umlal2 v<pair36>.2d, v<window26>.4s, v12.s[2]
    umlal v<pair37>.2d, v<window24>.2s, v12.s[2]
    ldr q<window27>, [x3, #384]
    umlal2 v<pair36>.2d, v<window27>.4s, v12.s[3]
    umlal v<pair37>.2d, v<window25>.2s, v12.s[3]
    umlal v<pair36>.2d, v<window26>.2s, v13.s[0]
    umlal2 v<pair37>.2d, v<window26>.4s, v13.s[0]
    umlal v<pair36>.2d, v<window27>.2s, v13.s[1]
    umlal2 v<pair37>.2d, v<window27>.4s, v13.s[1]
    ldr q<window28>, [x3, #64]
    umlal2 v<pair36>.2d, v<window28>.4s, v13.s[2]
    umlal v<pair37>.2d, v<window26>.2s, v13.s[2]
    ldr q<window29>, [x3, #368]
    umlal2 v<pair36>.2d, v<window29>.4s, v13.s[3]
    umlal v<pair37>.2d, v<window27>.2s, v13.s[3]
    umlal v<pair36>.2d, v<window28>.2s, v14.s[0]
    umlal2 v<pair37>.2d, v<window28>.4s, v14.s[0]
    umlal v<pair36>.2d, v<window29>.2s, v14.s[1]
    umlal2 v<pair37>.2d, v<window29>.4s, v14.s[1]
    ldr q<window30>, [x3, #48]
    umlal2 v<pair36>.2d, v<window30>.4s, v14.s[2]
    umlal v<pair37>.2d, v<window28>.2s, v14.s[2]
    ldr q<window31>, [x3, #352]
    umlal2 v<pair36>.2d, v<window31>.4s, v14.s[3]
    umlal v<pair37>.2d, v<window29>.2s, v14.s[3]
    umlal v<pair36>.2d, v<window30>.2s, v15.s[0]
    umlal2 v<pair37>.2d, v<window30>.4s, v15.s[0]
    umlal v<pair36>.2d, v<window31>.2s, v15.s[1]
    umlal2 v<pair37>.2d, v<window31>.4s, v15.s[1]
    ldr q<window32>, [x3, #32]
    umlal2 v<pair36>.2d, v<window32>.4s, v15.s[2]
    umlal v<pair37>.2d, v<window30>.2s, v15.s[2]
    ldr q<window33>, [x3, #336]
    umlal2 v<pair36>.2d, v<window33>.4s, v15.s[3]
    umlal v<pair37>.2d, v<window31>.2s, v15.s[3]
    umlal v<pair36>.2d, v<window32>.2s, v16.s[0]
    umlal2 v<pair37>.2d, v<window32>.4s, v16.s[0]
    umlal v<pair36>.2d, v<window33>.2s, v16.s[1]
    umlal2 v<pair37>.2d, v<window33>.4s, v16.s[1]
    ldr q<window34>, [x3, #16]
    umlal2 v<pair36>.2d, v<window34>.4s, v16.s[2]
    umlal v<pair37>.2d, v<window32>.2s, v16.s[2]
    ldr q<window35>, [x3, #320]
    umlal2 v<pair36>.2d, v<window35>.4s, v16.s[3]
    umlal v<pair37>.2d, v<window33>.2s, v16.s[3]
    umlal v<pair36>.2d, v<window34>.2s, v17.s[0]
    umlal2 v<pair37>.2d, v<window34>.4s, v17.s[0]
    umlal v<pair36>.2d, v<window35>.2s, v17.s[1]
    umlal2 v<pair37>.2d, v<window35>.4s, v17.s[1]
    ldr q<window36>, [x3, #0]
    umlal2 v<pair36>.2d, v<window36>.4s, v17.s[2]
    umlal v<pair37>.2d, v<window34>.2s, v17.s[2]
    ldr q<window37>, [x3, #304]
    umlal2 v<pair36>.2d, v<window37>.4s, v17.s[3]
    umlal v<pair37>.2d, v<window35>.2s, v17.s[3]
    umlal v<pair36>.2d, v<window36>.2s, v18.s[0]
    umlal2 v<pair37>.2d, v<window36>.4s, v18.s[0]
    umlal v<pair36>.2d, v<window37>.2s, v18.s[1]
    umlal2 v<pair37>.2d, v<window37>.4s, v18.s[1]
    umov x<coefficient>, v<pair36>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair36>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #248]
    lsr x5, x<digit_out>, #4
    umov x<coefficient>, v<pair37>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair37>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #256]
    lsr x6, x<digit_out>, #12
slothy_zone34_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone35_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair38>.2d, v<window0>.4s, v0.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair38>.2d, v<window1>.2s, v1.s[0]
    umlal v<pair38>.2d, v<window0>.2s, v1.s[1]
    umull2 v<pair39>.2d, v<window0>.4s, v1.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair38>.2d, v<window2>.4s, v1.s[2]
    umlal v<pair39>.2d, v<window1>.2s, v1.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair38>.2d, v<window3>.4s, v1.s[3]
    umlal v<pair39>.2d, v<window0>.2s, v1.s[3]
    umlal v<pair38>.2d, v<window2>.2s, v2.s[0]
    umlal2 v<pair39>.2d, v<window2>.4s, v2.s[0]
    umlal v<pair38>.2d, v<window3>.2s, v2.s[1]
    umlal2 v<pair39>.2d, v<window3>.4s, v2.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair38>.2d, v<window4>.4s, v2.s[2]
    umlal v<pair39>.2d, v<window2>.2s, v2.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair38>.2d, v<window5>.4s, v2.s[3]
    umlal v<pair39>.2d, v<window3>.2s, v2.s[3]
    umlal v<pair38>.2d, v<window4>.2s, v3.s[0]
    umlal2 v<pair39>.2d, v<window4>.4s, v3.s[0]
    umlal v<pair38>.2d, v<window5>.2s, v3.s[1]
    umlal2 v<pair39>.2d, v<window5>.4s, v3.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair38>.2d, v<window6>.4s, v3.s[2]
    umlal v<pair39>.2d, v<window4>.2s, v3.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair38>.2d, v<window7>.4s, v3.s[3]
    umlal v<pair39>.2d, v<window5>.2s, v3.s[3]
    umlal v<pair38>.2d, v<window6>.2s, v4.s[0]
    umlal2 v<pair39>.2d, v<window6>.4s, v4.s[0]
    umlal v<pair38>.2d, v<window7>.2s, v4.s[1]
    umlal2 v<pair39>.2d, v<window7>.4s, v4.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair38>.2d, v<window8>.4s, v4.s[2]
    umlal v<pair39>.2d, v<window6>.2s, v4.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair38>.2d, v<window9>.4s, v4.s[3]
    umlal v<pair39>.2d, v<window7>.2s, v4.s[3]
    umlal v<pair38>.2d, v<window8>.2s, v5.s[0]
    umlal2 v<pair39>.2d, v<window8>.4s, v5.s[0]
    umlal v<pair38>.2d, v<window9>.2s, v5.s[1]
    umlal2 v<pair39>.2d, v<window9>.4s, v5.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair38>.2d, v<window10>.4s, v5.s[2]
    umlal v<pair39>.2d, v<window8>.2s, v5.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair38>.2d, v<window11>.4s, v5.s[3]
    umlal v<pair39>.2d, v<window9>.2s, v5.s[3]
    umlal v<pair38>.2d, v<window10>.2s, v6.s[0]
    umlal2 v<pair39>.2d, v<window10>.4s, v6.s[0]
    umlal v<pair38>.2d, v<window11>.2s, v6.s[1]
    umlal2 v<pair39>.2d, v<window11>.4s, v6.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair38>.2d, v<window12>.4s, v6.s[2]
    umlal v<pair39>.2d, v<window10>.2s, v6.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair38>.2d, v<window13>.4s, v6.s[3]
    umlal v<pair39>.2d, v<window11>.2s, v6.s[3]
    umlal v<pair38>.2d, v<window12>.2s, v7.s[0]
    umlal2 v<pair39>.2d, v<window12>.4s, v7.s[0]
    umlal v<pair38>.2d, v<window13>.2s, v7.s[1]
    umlal2 v<pair39>.2d, v<window13>.4s, v7.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair38>.2d, v<window14>.4s, v7.s[2]
    umlal v<pair39>.2d, v<window12>.2s, v7.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair38>.2d, v<window15>.4s, v7.s[3]
    umlal v<pair39>.2d, v<window13>.2s, v7.s[3]
    umlal v<pair38>.2d, v<window14>.2s, v8.s[0]
    umlal2 v<pair39>.2d, v<window14>.4s, v8.s[0]
    umlal v<pair38>.2d, v<window15>.2s, v8.s[1]
    umlal2 v<pair39>.2d, v<window15>.4s, v8.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair38>.2d, v<window16>.4s, v8.s[2]
    umlal v<pair39>.2d, v<window14>.2s, v8.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair38>.2d, v<window17>.4s, v8.s[3]
    umlal v<pair39>.2d, v<window15>.2s, v8.s[3]
    umlal v<pair38>.2d, v<window16>.2s, v9.s[0]
    umlal2 v<pair39>.2d, v<window16>.4s, v9.s[0]
    umlal v<pair38>.2d, v<window17>.2s, v9.s[1]
    umlal2 v<pair39>.2d, v<window17>.4s, v9.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair38>.2d, v<window18>.4s, v9.s[2]
    umlal v<pair39>.2d, v<window16>.2s, v9.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair38>.2d, v<window19>.4s, v9.s[3]
    umlal v<pair39>.2d, v<window17>.2s, v9.s[3]
    umlal v<pair38>.2d, v<window18>.2s, v10.s[0]
    umlal2 v<pair39>.2d, v<window18>.4s, v10.s[0]
    umlal v<pair38>.2d, v<window19>.2s, v10.s[1]
    umlal2 v<pair39>.2d, v<window19>.4s, v10.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair38>.2d, v<window20>.4s, v10.s[2]
    umlal v<pair39>.2d, v<window18>.2s, v10.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair38>.2d, v<window21>.4s, v10.s[3]
    umlal v<pair39>.2d, v<window19>.2s, v10.s[3]
    umlal v<pair38>.2d, v<window20>.2s, v11.s[0]
    umlal2 v<pair39>.2d, v<window20>.4s, v11.s[0]
    umlal v<pair38>.2d, v<window21>.2s, v11.s[1]
    umlal2 v<pair39>.2d, v<window21>.4s, v11.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair38>.2d, v<window22>.4s, v11.s[2]
    umlal v<pair39>.2d, v<window20>.2s, v11.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair38>.2d, v<window23>.4s, v11.s[3]
    umlal v<pair39>.2d, v<window21>.2s, v11.s[3]
    umlal v<pair38>.2d, v<window22>.2s, v12.s[0]
    umlal2 v<pair39>.2d, v<window22>.4s, v12.s[0]
    umlal v<pair38>.2d, v<window23>.2s, v12.s[1]
    umlal2 v<pair39>.2d, v<window23>.4s, v12.s[1]
    ldr q<window24>, [x3, #96]
    umlal2 v<pair38>.2d, v<window24>.4s, v12.s[2]
    umlal v<pair39>.2d, v<window22>.2s, v12.s[2]
    ldr q<window25>, [x3, #400]
    umlal2 v<pair38>.2d, v<window25>.4s, v12.s[3]
    umlal v<pair39>.2d, v<window23>.2s, v12.s[3]
    umlal v<pair38>.2d, v<window24>.2s, v13.s[0]
    umlal2 v<pair39>.2d, v<window24>.4s, v13.s[0]
    umlal v<pair38>.2d, v<window25>.2s, v13.s[1]
    umlal2 v<pair39>.2d, v<window25>.4s, v13.s[1]
    ldr q<window26>, [x3, #80]
    umlal2 v<pair38>.2d, v<window26>.4s, v13.s[2]
    umlal v<pair39>.2d, v<window24>.2s, v13.s[2]
    ldr q<window27>, [x3, #384]
    umlal2 v<pair38>.2d, v<window27>.4s, v13.s[3]
    umlal v<pair39>.2d, v<window25>.2s, v13.s[3]
    umlal v<pair38>.2d, v<window26>.2s, v14.s[0]
    umlal2 v<pair39>.2d, v<window26>.4s, v14.s[0]
    umlal v<pair38>.2d, v<window27>.2s, v14.s[1]
    umlal2 v<pair39>.2d, v<window27>.4s, v14.s[1]
    ldr q<window28>, [x3, #64]
    umlal2 v<pair38>.2d, v<window28>.4s, v14.s[2]
    umlal v<pair39>.2d, v<window26>.2s, v14.s[2]
    ldr q<window29>, [x3, #368]
    umlal2 v<pair38>.2d, v<window29>.4s, v14.s[3]
    umlal v<pair39>.2d, v<window27>.2s, v14.s[3]
    umlal v<pair38>.2d, v<window28>.2s, v15.s[0]
    umlal2 v<pair39>.2d, v<window28>.4s, v15.s[0]
    umlal v<pair38>.2d, v<window29>.2s, v15.s[1]
    umlal2 v<pair39>.2d, v<window29>.4s, v15.s[1]
    ldr q<window30>, [x3, #48]
    umlal2 v<pair38>.2d, v<window30>.4s, v15.s[2]
    umlal v<pair39>.2d, v<window28>.2s, v15.s[2]
    ldr q<window31>, [x3, #352]
    umlal2 v<pair38>.2d, v<window31>.4s, v15.s[3]
    umlal v<pair39>.2d, v<window29>.2s, v15.s[3]
    umlal v<pair38>.2d, v<window30>.2s, v16.s[0]
    umlal2 v<pair39>.2d, v<window30>.4s, v16.s[0]
    umlal v<pair38>.2d, v<window31>.2s, v16.s[1]
    umlal2 v<pair39>.2d, v<window31>.4s, v16.s[1]
    ldr q<window32>, [x3, #32]
    umlal2 v<pair38>.2d, v<window32>.4s, v16.s[2]
    umlal v<pair39>.2d, v<window30>.2s, v16.s[2]
    ldr q<window33>, [x3, #336]
    umlal2 v<pair38>.2d, v<window33>.4s, v16.s[3]
    umlal v<pair39>.2d, v<window31>.2s, v16.s[3]
    umlal v<pair38>.2d, v<window32>.2s, v17.s[0]
    umlal2 v<pair39>.2d, v<window32>.4s, v17.s[0]
    umlal v<pair38>.2d, v<window33>.2s, v17.s[1]
    umlal2 v<pair39>.2d, v<window33>.4s, v17.s[1]
    ldr q<window34>, [x3, #16]
    umlal2 v<pair38>.2d, v<window34>.4s, v17.s[2]
    umlal v<pair39>.2d, v<window32>.2s, v17.s[2]
    ldr q<window35>, [x3, #320]
    umlal2 v<pair38>.2d, v<window35>.4s, v17.s[3]
    umlal v<pair39>.2d, v<window33>.2s, v17.s[3]
    umlal v<pair38>.2d, v<window34>.2s, v18.s[0]
    umlal2 v<pair39>.2d, v<window34>.4s, v18.s[0]
    umlal v<pair38>.2d, v<window35>.2s, v18.s[1]
    umlal2 v<pair39>.2d, v<window35>.4s, v18.s[1]
    umov x<coefficient>, v<pair38>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair38>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #264]
    lsr x5, x<digit_out>, #20
    umov x<coefficient>, v<pair39>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair39>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #272]
    lsr x6, x<digit_out>, #28
slothy_zone35_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone36_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair40>.2d, v<window0>.4s, v1.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair40>.2d, v<window1>.2s, v2.s[0]
    umlal v<pair40>.2d, v<window0>.2s, v2.s[1]
    umull2 v<pair41>.2d, v<window0>.4s, v2.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair40>.2d, v<window2>.4s, v2.s[2]
    umlal v<pair41>.2d, v<window1>.2s, v2.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair40>.2d, v<window3>.4s, v2.s[3]
    umlal v<pair41>.2d, v<window0>.2s, v2.s[3]
    umlal v<pair40>.2d, v<window2>.2s, v3.s[0]
    umlal2 v<pair41>.2d, v<window2>.4s, v3.s[0]
    umlal v<pair40>.2d, v<window3>.2s, v3.s[1]
    umlal2 v<pair41>.2d, v<window3>.4s, v3.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair40>.2d, v<window4>.4s, v3.s[2]
    umlal v<pair41>.2d, v<window2>.2s, v3.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair40>.2d, v<window5>.4s, v3.s[3]
    umlal v<pair41>.2d, v<window3>.2s, v3.s[3]
    umlal v<pair40>.2d, v<window4>.2s, v4.s[0]
    umlal2 v<pair41>.2d, v<window4>.4s, v4.s[0]
    umlal v<pair40>.2d, v<window5>.2s, v4.s[1]
    umlal2 v<pair41>.2d, v<window5>.4s, v4.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair40>.2d, v<window6>.4s, v4.s[2]
    umlal v<pair41>.2d, v<window4>.2s, v4.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair40>.2d, v<window7>.4s, v4.s[3]
    umlal v<pair41>.2d, v<window5>.2s, v4.s[3]
    umlal v<pair40>.2d, v<window6>.2s, v5.s[0]
    umlal2 v<pair41>.2d, v<window6>.4s, v5.s[0]
    umlal v<pair40>.2d, v<window7>.2s, v5.s[1]
    umlal2 v<pair41>.2d, v<window7>.4s, v5.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair40>.2d, v<window8>.4s, v5.s[2]
    umlal v<pair41>.2d, v<window6>.2s, v5.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair40>.2d, v<window9>.4s, v5.s[3]
    umlal v<pair41>.2d, v<window7>.2s, v5.s[3]
    umlal v<pair40>.2d, v<window8>.2s, v6.s[0]
    umlal2 v<pair41>.2d, v<window8>.4s, v6.s[0]
    umlal v<pair40>.2d, v<window9>.2s, v6.s[1]
    umlal2 v<pair41>.2d, v<window9>.4s, v6.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair40>.2d, v<window10>.4s, v6.s[2]
    umlal v<pair41>.2d, v<window8>.2s, v6.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair40>.2d, v<window11>.4s, v6.s[3]
    umlal v<pair41>.2d, v<window9>.2s, v6.s[3]
    umlal v<pair40>.2d, v<window10>.2s, v7.s[0]
    umlal2 v<pair41>.2d, v<window10>.4s, v7.s[0]
    umlal v<pair40>.2d, v<window11>.2s, v7.s[1]
    umlal2 v<pair41>.2d, v<window11>.4s, v7.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair40>.2d, v<window12>.4s, v7.s[2]
    umlal v<pair41>.2d, v<window10>.2s, v7.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair40>.2d, v<window13>.4s, v7.s[3]
    umlal v<pair41>.2d, v<window11>.2s, v7.s[3]
    umlal v<pair40>.2d, v<window12>.2s, v8.s[0]
    umlal2 v<pair41>.2d, v<window12>.4s, v8.s[0]
    umlal v<pair40>.2d, v<window13>.2s, v8.s[1]
    umlal2 v<pair41>.2d, v<window13>.4s, v8.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair40>.2d, v<window14>.4s, v8.s[2]
    umlal v<pair41>.2d, v<window12>.2s, v8.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair40>.2d, v<window15>.4s, v8.s[3]
    umlal v<pair41>.2d, v<window13>.2s, v8.s[3]
    umlal v<pair40>.2d, v<window14>.2s, v9.s[0]
    umlal2 v<pair41>.2d, v<window14>.4s, v9.s[0]
    umlal v<pair40>.2d, v<window15>.2s, v9.s[1]
    umlal2 v<pair41>.2d, v<window15>.4s, v9.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair40>.2d, v<window16>.4s, v9.s[2]
    umlal v<pair41>.2d, v<window14>.2s, v9.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair40>.2d, v<window17>.4s, v9.s[3]
    umlal v<pair41>.2d, v<window15>.2s, v9.s[3]
    umlal v<pair40>.2d, v<window16>.2s, v10.s[0]
    umlal2 v<pair41>.2d, v<window16>.4s, v10.s[0]
    umlal v<pair40>.2d, v<window17>.2s, v10.s[1]
    umlal2 v<pair41>.2d, v<window17>.4s, v10.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair40>.2d, v<window18>.4s, v10.s[2]
    umlal v<pair41>.2d, v<window16>.2s, v10.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair40>.2d, v<window19>.4s, v10.s[3]
    umlal v<pair41>.2d, v<window17>.2s, v10.s[3]
    umlal v<pair40>.2d, v<window18>.2s, v11.s[0]
    umlal2 v<pair41>.2d, v<window18>.4s, v11.s[0]
    umlal v<pair40>.2d, v<window19>.2s, v11.s[1]
    umlal2 v<pair41>.2d, v<window19>.4s, v11.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair40>.2d, v<window20>.4s, v11.s[2]
    umlal v<pair41>.2d, v<window18>.2s, v11.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair40>.2d, v<window21>.4s, v11.s[3]
    umlal v<pair41>.2d, v<window19>.2s, v11.s[3]
    umlal v<pair40>.2d, v<window20>.2s, v12.s[0]
    umlal2 v<pair41>.2d, v<window20>.4s, v12.s[0]
    umlal v<pair40>.2d, v<window21>.2s, v12.s[1]
    umlal2 v<pair41>.2d, v<window21>.4s, v12.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair40>.2d, v<window22>.4s, v12.s[2]
    umlal v<pair41>.2d, v<window20>.2s, v12.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair40>.2d, v<window23>.4s, v12.s[3]
    umlal v<pair41>.2d, v<window21>.2s, v12.s[3]
    umlal v<pair40>.2d, v<window22>.2s, v13.s[0]
    umlal2 v<pair41>.2d, v<window22>.4s, v13.s[0]
    umlal v<pair40>.2d, v<window23>.2s, v13.s[1]
    umlal2 v<pair41>.2d, v<window23>.4s, v13.s[1]
    ldr q<window24>, [x3, #96]
    umlal2 v<pair40>.2d, v<window24>.4s, v13.s[2]
    umlal v<pair41>.2d, v<window22>.2s, v13.s[2]
    ldr q<window25>, [x3, #400]
    umlal2 v<pair40>.2d, v<window25>.4s, v13.s[3]
    umlal v<pair41>.2d, v<window23>.2s, v13.s[3]
    umlal v<pair40>.2d, v<window24>.2s, v14.s[0]
    umlal2 v<pair41>.2d, v<window24>.4s, v14.s[0]
    umlal v<pair40>.2d, v<window25>.2s, v14.s[1]
    umlal2 v<pair41>.2d, v<window25>.4s, v14.s[1]
    ldr q<window26>, [x3, #80]
    umlal2 v<pair40>.2d, v<window26>.4s, v14.s[2]
    umlal v<pair41>.2d, v<window24>.2s, v14.s[2]
    ldr q<window27>, [x3, #384]
    umlal2 v<pair40>.2d, v<window27>.4s, v14.s[3]
    umlal v<pair41>.2d, v<window25>.2s, v14.s[3]
    umlal v<pair40>.2d, v<window26>.2s, v15.s[0]
    umlal2 v<pair41>.2d, v<window26>.4s, v15.s[0]
    umlal v<pair40>.2d, v<window27>.2s, v15.s[1]
    umlal2 v<pair41>.2d, v<window27>.4s, v15.s[1]
    ldr q<window28>, [x3, #64]
    umlal2 v<pair40>.2d, v<window28>.4s, v15.s[2]
    umlal v<pair41>.2d, v<window26>.2s, v15.s[2]
    ldr q<window29>, [x3, #368]
    umlal2 v<pair40>.2d, v<window29>.4s, v15.s[3]
    umlal v<pair41>.2d, v<window27>.2s, v15.s[3]
    umlal v<pair40>.2d, v<window28>.2s, v16.s[0]
    umlal2 v<pair41>.2d, v<window28>.4s, v16.s[0]
    umlal v<pair40>.2d, v<window29>.2s, v16.s[1]
    umlal2 v<pair41>.2d, v<window29>.4s, v16.s[1]
    ldr q<window30>, [x3, #48]
    umlal2 v<pair40>.2d, v<window30>.4s, v16.s[2]
    umlal v<pair41>.2d, v<window28>.2s, v16.s[2]
    ldr q<window31>, [x3, #352]
    umlal2 v<pair40>.2d, v<window31>.4s, v16.s[3]
    umlal v<pair41>.2d, v<window29>.2s, v16.s[3]
    umlal v<pair40>.2d, v<window30>.2s, v17.s[0]
    umlal2 v<pair41>.2d, v<window30>.4s, v17.s[0]
    umlal v<pair40>.2d, v<window31>.2s, v17.s[1]
    umlal2 v<pair41>.2d, v<window31>.4s, v17.s[1]
    ldr q<window32>, [x3, #32]
    umlal2 v<pair40>.2d, v<window32>.4s, v17.s[2]
    umlal v<pair41>.2d, v<window30>.2s, v17.s[2]
    ldr q<window33>, [x3, #336]
    umlal2 v<pair40>.2d, v<window33>.4s, v17.s[3]
    umlal v<pair41>.2d, v<window31>.2s, v17.s[3]
    umlal v<pair40>.2d, v<window32>.2s, v18.s[0]
    umlal2 v<pair41>.2d, v<window32>.4s, v18.s[0]
    umlal v<pair40>.2d, v<window33>.2s, v18.s[1]
    umlal2 v<pair41>.2d, v<window33>.4s, v18.s[1]
    umov x<coefficient>, v<pair40>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair40>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair41>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #280]
    lsr x5, x<digit_out>, #8
    umov x<coefficient>, v<pair41>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
slothy_zone36_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone37_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair42>.2d, v<window0>.4s, v2.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair42>.2d, v<window1>.2s, v3.s[0]
    umlal v<pair42>.2d, v<window0>.2s, v3.s[1]
    umull2 v<pair43>.2d, v<window0>.4s, v3.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair42>.2d, v<window2>.4s, v3.s[2]
    umlal v<pair43>.2d, v<window1>.2s, v3.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair42>.2d, v<window3>.4s, v3.s[3]
    umlal v<pair43>.2d, v<window0>.2s, v3.s[3]
    umlal v<pair42>.2d, v<window2>.2s, v4.s[0]
    umlal2 v<pair43>.2d, v<window2>.4s, v4.s[0]
    umlal v<pair42>.2d, v<window3>.2s, v4.s[1]
    umlal2 v<pair43>.2d, v<window3>.4s, v4.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair42>.2d, v<window4>.4s, v4.s[2]
    umlal v<pair43>.2d, v<window2>.2s, v4.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair42>.2d, v<window5>.4s, v4.s[3]
    umlal v<pair43>.2d, v<window3>.2s, v4.s[3]
    umlal v<pair42>.2d, v<window4>.2s, v5.s[0]
    umlal2 v<pair43>.2d, v<window4>.4s, v5.s[0]
    umlal v<pair42>.2d, v<window5>.2s, v5.s[1]
    umlal2 v<pair43>.2d, v<window5>.4s, v5.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair42>.2d, v<window6>.4s, v5.s[2]
    umlal v<pair43>.2d, v<window4>.2s, v5.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair42>.2d, v<window7>.4s, v5.s[3]
    umlal v<pair43>.2d, v<window5>.2s, v5.s[3]
    umlal v<pair42>.2d, v<window6>.2s, v6.s[0]
    umlal2 v<pair43>.2d, v<window6>.4s, v6.s[0]
    umlal v<pair42>.2d, v<window7>.2s, v6.s[1]
    umlal2 v<pair43>.2d, v<window7>.4s, v6.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair42>.2d, v<window8>.4s, v6.s[2]
    umlal v<pair43>.2d, v<window6>.2s, v6.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair42>.2d, v<window9>.4s, v6.s[3]
    umlal v<pair43>.2d, v<window7>.2s, v6.s[3]
    umlal v<pair42>.2d, v<window8>.2s, v7.s[0]
    umlal2 v<pair43>.2d, v<window8>.4s, v7.s[0]
    umlal v<pair42>.2d, v<window9>.2s, v7.s[1]
    umlal2 v<pair43>.2d, v<window9>.4s, v7.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair42>.2d, v<window10>.4s, v7.s[2]
    umlal v<pair43>.2d, v<window8>.2s, v7.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair42>.2d, v<window11>.4s, v7.s[3]
    umlal v<pair43>.2d, v<window9>.2s, v7.s[3]
    umlal v<pair42>.2d, v<window10>.2s, v8.s[0]
    umlal2 v<pair43>.2d, v<window10>.4s, v8.s[0]
    umlal v<pair42>.2d, v<window11>.2s, v8.s[1]
    umlal2 v<pair43>.2d, v<window11>.4s, v8.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair42>.2d, v<window12>.4s, v8.s[2]
    umlal v<pair43>.2d, v<window10>.2s, v8.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair42>.2d, v<window13>.4s, v8.s[3]
    umlal v<pair43>.2d, v<window11>.2s, v8.s[3]
    umlal v<pair42>.2d, v<window12>.2s, v9.s[0]
    umlal2 v<pair43>.2d, v<window12>.4s, v9.s[0]
    umlal v<pair42>.2d, v<window13>.2s, v9.s[1]
    umlal2 v<pair43>.2d, v<window13>.4s, v9.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair42>.2d, v<window14>.4s, v9.s[2]
    umlal v<pair43>.2d, v<window12>.2s, v9.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair42>.2d, v<window15>.4s, v9.s[3]
    umlal v<pair43>.2d, v<window13>.2s, v9.s[3]
    umlal v<pair42>.2d, v<window14>.2s, v10.s[0]
    umlal2 v<pair43>.2d, v<window14>.4s, v10.s[0]
    umlal v<pair42>.2d, v<window15>.2s, v10.s[1]
    umlal2 v<pair43>.2d, v<window15>.4s, v10.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair42>.2d, v<window16>.4s, v10.s[2]
    umlal v<pair43>.2d, v<window14>.2s, v10.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair42>.2d, v<window17>.4s, v10.s[3]
    umlal v<pair43>.2d, v<window15>.2s, v10.s[3]
    umlal v<pair42>.2d, v<window16>.2s, v11.s[0]
    umlal2 v<pair43>.2d, v<window16>.4s, v11.s[0]
    umlal v<pair42>.2d, v<window17>.2s, v11.s[1]
    umlal2 v<pair43>.2d, v<window17>.4s, v11.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair42>.2d, v<window18>.4s, v11.s[2]
    umlal v<pair43>.2d, v<window16>.2s, v11.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair42>.2d, v<window19>.4s, v11.s[3]
    umlal v<pair43>.2d, v<window17>.2s, v11.s[3]
    umlal v<pair42>.2d, v<window18>.2s, v12.s[0]
    umlal2 v<pair43>.2d, v<window18>.4s, v12.s[0]
    umlal v<pair42>.2d, v<window19>.2s, v12.s[1]
    umlal2 v<pair43>.2d, v<window19>.4s, v12.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair42>.2d, v<window20>.4s, v12.s[2]
    umlal v<pair43>.2d, v<window18>.2s, v12.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair42>.2d, v<window21>.4s, v12.s[3]
    umlal v<pair43>.2d, v<window19>.2s, v12.s[3]
    umlal v<pair42>.2d, v<window20>.2s, v13.s[0]
    umlal2 v<pair43>.2d, v<window20>.4s, v13.s[0]
    umlal v<pair42>.2d, v<window21>.2s, v13.s[1]
    umlal2 v<pair43>.2d, v<window21>.4s, v13.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair42>.2d, v<window22>.4s, v13.s[2]
    umlal v<pair43>.2d, v<window20>.2s, v13.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair42>.2d, v<window23>.4s, v13.s[3]
    umlal v<pair43>.2d, v<window21>.2s, v13.s[3]
    umlal v<pair42>.2d, v<window22>.2s, v14.s[0]
    umlal2 v<pair43>.2d, v<window22>.4s, v14.s[0]
    umlal v<pair42>.2d, v<window23>.2s, v14.s[1]
    umlal2 v<pair43>.2d, v<window23>.4s, v14.s[1]
    ldr q<window24>, [x3, #96]
    umlal2 v<pair42>.2d, v<window24>.4s, v14.s[2]
    umlal v<pair43>.2d, v<window22>.2s, v14.s[2]
    ldr q<window25>, [x3, #400]
    umlal2 v<pair42>.2d, v<window25>.4s, v14.s[3]
    umlal v<pair43>.2d, v<window23>.2s, v14.s[3]
    umlal v<pair42>.2d, v<window24>.2s, v15.s[0]
    umlal2 v<pair43>.2d, v<window24>.4s, v15.s[0]
    umlal v<pair42>.2d, v<window25>.2s, v15.s[1]
    umlal2 v<pair43>.2d, v<window25>.4s, v15.s[1]
    ldr q<window26>, [x3, #80]
    umlal2 v<pair42>.2d, v<window26>.4s, v15.s[2]
    umlal v<pair43>.2d, v<window24>.2s, v15.s[2]
    ldr q<window27>, [x3, #384]
    umlal2 v<pair42>.2d, v<window27>.4s, v15.s[3]
    umlal v<pair43>.2d, v<window25>.2s, v15.s[3]
    umlal v<pair42>.2d, v<window26>.2s, v16.s[0]
    umlal2 v<pair43>.2d, v<window26>.4s, v16.s[0]
    umlal v<pair42>.2d, v<window27>.2s, v16.s[1]
    umlal2 v<pair43>.2d, v<window27>.4s, v16.s[1]
    ldr q<window28>, [x3, #64]
    umlal2 v<pair42>.2d, v<window28>.4s, v16.s[2]
    umlal v<pair43>.2d, v<window26>.2s, v16.s[2]
    ldr q<window29>, [x3, #368]
    umlal2 v<pair42>.2d, v<window29>.4s, v16.s[3]
    umlal v<pair43>.2d, v<window27>.2s, v16.s[3]
    umlal v<pair42>.2d, v<window28>.2s, v17.s[0]
    umlal2 v<pair43>.2d, v<window28>.4s, v17.s[0]
    umlal v<pair42>.2d, v<window29>.2s, v17.s[1]
    umlal2 v<pair43>.2d, v<window29>.4s, v17.s[1]
    ldr q<window30>, [x3, #48]
    umlal2 v<pair42>.2d, v<window30>.4s, v17.s[2]
    umlal v<pair43>.2d, v<window28>.2s, v17.s[2]
    ldr q<window31>, [x3, #352]
    umlal2 v<pair42>.2d, v<window31>.4s, v17.s[3]
    umlal v<pair43>.2d, v<window29>.2s, v17.s[3]
    umlal v<pair42>.2d, v<window30>.2s, v18.s[0]
    umlal2 v<pair43>.2d, v<window30>.4s, v18.s[0]
    umlal v<pair42>.2d, v<window31>.2s, v18.s[1]
    umlal2 v<pair43>.2d, v<window31>.4s, v18.s[1]
    umov x<coefficient>, v<pair42>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #288]
    lsr x6, x<digit_out>, #16
    umov x<coefficient>, v<pair42>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair43>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #296]
    lsr x5, x<digit_out>, #24
    umov x<coefficient>, v<pair43>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
slothy_zone37_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone38_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair44>.2d, v<window0>.4s, v3.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair44>.2d, v<window1>.2s, v4.s[0]
    umlal v<pair44>.2d, v<window0>.2s, v4.s[1]
    umull2 v<pair45>.2d, v<window0>.4s, v4.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair44>.2d, v<window2>.4s, v4.s[2]
    umlal v<pair45>.2d, v<window1>.2s, v4.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair44>.2d, v<window3>.4s, v4.s[3]
    umlal v<pair45>.2d, v<window0>.2s, v4.s[3]
    umlal v<pair44>.2d, v<window2>.2s, v5.s[0]
    umlal2 v<pair45>.2d, v<window2>.4s, v5.s[0]
    umlal v<pair44>.2d, v<window3>.2s, v5.s[1]
    umlal2 v<pair45>.2d, v<window3>.4s, v5.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair44>.2d, v<window4>.4s, v5.s[2]
    umlal v<pair45>.2d, v<window2>.2s, v5.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair44>.2d, v<window5>.4s, v5.s[3]
    umlal v<pair45>.2d, v<window3>.2s, v5.s[3]
    umlal v<pair44>.2d, v<window4>.2s, v6.s[0]
    umlal2 v<pair45>.2d, v<window4>.4s, v6.s[0]
    umlal v<pair44>.2d, v<window5>.2s, v6.s[1]
    umlal2 v<pair45>.2d, v<window5>.4s, v6.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair44>.2d, v<window6>.4s, v6.s[2]
    umlal v<pair45>.2d, v<window4>.2s, v6.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair44>.2d, v<window7>.4s, v6.s[3]
    umlal v<pair45>.2d, v<window5>.2s, v6.s[3]
    umlal v<pair44>.2d, v<window6>.2s, v7.s[0]
    umlal2 v<pair45>.2d, v<window6>.4s, v7.s[0]
    umlal v<pair44>.2d, v<window7>.2s, v7.s[1]
    umlal2 v<pair45>.2d, v<window7>.4s, v7.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair44>.2d, v<window8>.4s, v7.s[2]
    umlal v<pair45>.2d, v<window6>.2s, v7.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair44>.2d, v<window9>.4s, v7.s[3]
    umlal v<pair45>.2d, v<window7>.2s, v7.s[3]
    umlal v<pair44>.2d, v<window8>.2s, v8.s[0]
    umlal2 v<pair45>.2d, v<window8>.4s, v8.s[0]
    umlal v<pair44>.2d, v<window9>.2s, v8.s[1]
    umlal2 v<pair45>.2d, v<window9>.4s, v8.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair44>.2d, v<window10>.4s, v8.s[2]
    umlal v<pair45>.2d, v<window8>.2s, v8.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair44>.2d, v<window11>.4s, v8.s[3]
    umlal v<pair45>.2d, v<window9>.2s, v8.s[3]
    umlal v<pair44>.2d, v<window10>.2s, v9.s[0]
    umlal2 v<pair45>.2d, v<window10>.4s, v9.s[0]
    umlal v<pair44>.2d, v<window11>.2s, v9.s[1]
    umlal2 v<pair45>.2d, v<window11>.4s, v9.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair44>.2d, v<window12>.4s, v9.s[2]
    umlal v<pair45>.2d, v<window10>.2s, v9.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair44>.2d, v<window13>.4s, v9.s[3]
    umlal v<pair45>.2d, v<window11>.2s, v9.s[3]
    umlal v<pair44>.2d, v<window12>.2s, v10.s[0]
    umlal2 v<pair45>.2d, v<window12>.4s, v10.s[0]
    umlal v<pair44>.2d, v<window13>.2s, v10.s[1]
    umlal2 v<pair45>.2d, v<window13>.4s, v10.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair44>.2d, v<window14>.4s, v10.s[2]
    umlal v<pair45>.2d, v<window12>.2s, v10.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair44>.2d, v<window15>.4s, v10.s[3]
    umlal v<pair45>.2d, v<window13>.2s, v10.s[3]
    umlal v<pair44>.2d, v<window14>.2s, v11.s[0]
    umlal2 v<pair45>.2d, v<window14>.4s, v11.s[0]
    umlal v<pair44>.2d, v<window15>.2s, v11.s[1]
    umlal2 v<pair45>.2d, v<window15>.4s, v11.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair44>.2d, v<window16>.4s, v11.s[2]
    umlal v<pair45>.2d, v<window14>.2s, v11.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair44>.2d, v<window17>.4s, v11.s[3]
    umlal v<pair45>.2d, v<window15>.2s, v11.s[3]
    umlal v<pair44>.2d, v<window16>.2s, v12.s[0]
    umlal2 v<pair45>.2d, v<window16>.4s, v12.s[0]
    umlal v<pair44>.2d, v<window17>.2s, v12.s[1]
    umlal2 v<pair45>.2d, v<window17>.4s, v12.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair44>.2d, v<window18>.4s, v12.s[2]
    umlal v<pair45>.2d, v<window16>.2s, v12.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair44>.2d, v<window19>.4s, v12.s[3]
    umlal v<pair45>.2d, v<window17>.2s, v12.s[3]
    umlal v<pair44>.2d, v<window18>.2s, v13.s[0]
    umlal2 v<pair45>.2d, v<window18>.4s, v13.s[0]
    umlal v<pair44>.2d, v<window19>.2s, v13.s[1]
    umlal2 v<pair45>.2d, v<window19>.4s, v13.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair44>.2d, v<window20>.4s, v13.s[2]
    umlal v<pair45>.2d, v<window18>.2s, v13.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair44>.2d, v<window21>.4s, v13.s[3]
    umlal v<pair45>.2d, v<window19>.2s, v13.s[3]
    umlal v<pair44>.2d, v<window20>.2s, v14.s[0]
    umlal2 v<pair45>.2d, v<window20>.4s, v14.s[0]
    umlal v<pair44>.2d, v<window21>.2s, v14.s[1]
    umlal2 v<pair45>.2d, v<window21>.4s, v14.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair44>.2d, v<window22>.4s, v14.s[2]
    umlal v<pair45>.2d, v<window20>.2s, v14.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair44>.2d, v<window23>.4s, v14.s[3]
    umlal v<pair45>.2d, v<window21>.2s, v14.s[3]
    umlal v<pair44>.2d, v<window22>.2s, v15.s[0]
    umlal2 v<pair45>.2d, v<window22>.4s, v15.s[0]
    umlal v<pair44>.2d, v<window23>.2s, v15.s[1]
    umlal2 v<pair45>.2d, v<window23>.4s, v15.s[1]
    ldr q<window24>, [x3, #96]
    umlal2 v<pair44>.2d, v<window24>.4s, v15.s[2]
    umlal v<pair45>.2d, v<window22>.2s, v15.s[2]
    ldr q<window25>, [x3, #400]
    umlal2 v<pair44>.2d, v<window25>.4s, v15.s[3]
    umlal v<pair45>.2d, v<window23>.2s, v15.s[3]
    umlal v<pair44>.2d, v<window24>.2s, v16.s[0]
    umlal2 v<pair45>.2d, v<window24>.4s, v16.s[0]
    umlal v<pair44>.2d, v<window25>.2s, v16.s[1]
    umlal2 v<pair45>.2d, v<window25>.4s, v16.s[1]
    ldr q<window26>, [x3, #80]
    umlal2 v<pair44>.2d, v<window26>.4s, v16.s[2]
    umlal v<pair45>.2d, v<window24>.2s, v16.s[2]
    ldr q<window27>, [x3, #384]
    umlal2 v<pair44>.2d, v<window27>.4s, v16.s[3]
    umlal v<pair45>.2d, v<window25>.2s, v16.s[3]
    umlal v<pair44>.2d, v<window26>.2s, v17.s[0]
    umlal2 v<pair45>.2d, v<window26>.4s, v17.s[0]
    umlal v<pair44>.2d, v<window27>.2s, v17.s[1]
    umlal2 v<pair45>.2d, v<window27>.4s, v17.s[1]
    ldr q<window28>, [x3, #64]
    umlal2 v<pair44>.2d, v<window28>.4s, v17.s[2]
    umlal v<pair45>.2d, v<window26>.2s, v17.s[2]
    ldr q<window29>, [x3, #368]
    umlal2 v<pair44>.2d, v<window29>.4s, v17.s[3]
    umlal v<pair45>.2d, v<window27>.2s, v17.s[3]
    umlal v<pair44>.2d, v<window28>.2s, v18.s[0]
    umlal2 v<pair45>.2d, v<window28>.4s, v18.s[0]
    umlal v<pair44>.2d, v<window29>.2s, v18.s[1]
    umlal2 v<pair45>.2d, v<window29>.4s, v18.s[1]
    umov x<coefficient>, v<pair44>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair44>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #304]
    lsr x6, x<digit_out>, #4
    umov x<coefficient>, v<pair45>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair45>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #312]
    lsr x5, x<digit_out>, #12
slothy_zone38_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone39_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair46>.2d, v<window0>.4s, v4.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair46>.2d, v<window1>.2s, v5.s[0]
    umlal v<pair46>.2d, v<window0>.2s, v5.s[1]
    umull2 v<pair47>.2d, v<window0>.4s, v5.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair46>.2d, v<window2>.4s, v5.s[2]
    umlal v<pair47>.2d, v<window1>.2s, v5.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair46>.2d, v<window3>.4s, v5.s[3]
    umlal v<pair47>.2d, v<window0>.2s, v5.s[3]
    umlal v<pair46>.2d, v<window2>.2s, v6.s[0]
    umlal2 v<pair47>.2d, v<window2>.4s, v6.s[0]
    umlal v<pair46>.2d, v<window3>.2s, v6.s[1]
    umlal2 v<pair47>.2d, v<window3>.4s, v6.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair46>.2d, v<window4>.4s, v6.s[2]
    umlal v<pair47>.2d, v<window2>.2s, v6.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair46>.2d, v<window5>.4s, v6.s[3]
    umlal v<pair47>.2d, v<window3>.2s, v6.s[3]
    umlal v<pair46>.2d, v<window4>.2s, v7.s[0]
    umlal2 v<pair47>.2d, v<window4>.4s, v7.s[0]
    umlal v<pair46>.2d, v<window5>.2s, v7.s[1]
    umlal2 v<pair47>.2d, v<window5>.4s, v7.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair46>.2d, v<window6>.4s, v7.s[2]
    umlal v<pair47>.2d, v<window4>.2s, v7.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair46>.2d, v<window7>.4s, v7.s[3]
    umlal v<pair47>.2d, v<window5>.2s, v7.s[3]
    umlal v<pair46>.2d, v<window6>.2s, v8.s[0]
    umlal2 v<pair47>.2d, v<window6>.4s, v8.s[0]
    umlal v<pair46>.2d, v<window7>.2s, v8.s[1]
    umlal2 v<pair47>.2d, v<window7>.4s, v8.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair46>.2d, v<window8>.4s, v8.s[2]
    umlal v<pair47>.2d, v<window6>.2s, v8.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair46>.2d, v<window9>.4s, v8.s[3]
    umlal v<pair47>.2d, v<window7>.2s, v8.s[3]
    umlal v<pair46>.2d, v<window8>.2s, v9.s[0]
    umlal2 v<pair47>.2d, v<window8>.4s, v9.s[0]
    umlal v<pair46>.2d, v<window9>.2s, v9.s[1]
    umlal2 v<pair47>.2d, v<window9>.4s, v9.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair46>.2d, v<window10>.4s, v9.s[2]
    umlal v<pair47>.2d, v<window8>.2s, v9.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair46>.2d, v<window11>.4s, v9.s[3]
    umlal v<pair47>.2d, v<window9>.2s, v9.s[3]
    umlal v<pair46>.2d, v<window10>.2s, v10.s[0]
    umlal2 v<pair47>.2d, v<window10>.4s, v10.s[0]
    umlal v<pair46>.2d, v<window11>.2s, v10.s[1]
    umlal2 v<pair47>.2d, v<window11>.4s, v10.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair46>.2d, v<window12>.4s, v10.s[2]
    umlal v<pair47>.2d, v<window10>.2s, v10.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair46>.2d, v<window13>.4s, v10.s[3]
    umlal v<pair47>.2d, v<window11>.2s, v10.s[3]
    umlal v<pair46>.2d, v<window12>.2s, v11.s[0]
    umlal2 v<pair47>.2d, v<window12>.4s, v11.s[0]
    umlal v<pair46>.2d, v<window13>.2s, v11.s[1]
    umlal2 v<pair47>.2d, v<window13>.4s, v11.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair46>.2d, v<window14>.4s, v11.s[2]
    umlal v<pair47>.2d, v<window12>.2s, v11.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair46>.2d, v<window15>.4s, v11.s[3]
    umlal v<pair47>.2d, v<window13>.2s, v11.s[3]
    umlal v<pair46>.2d, v<window14>.2s, v12.s[0]
    umlal2 v<pair47>.2d, v<window14>.4s, v12.s[0]
    umlal v<pair46>.2d, v<window15>.2s, v12.s[1]
    umlal2 v<pair47>.2d, v<window15>.4s, v12.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair46>.2d, v<window16>.4s, v12.s[2]
    umlal v<pair47>.2d, v<window14>.2s, v12.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair46>.2d, v<window17>.4s, v12.s[3]
    umlal v<pair47>.2d, v<window15>.2s, v12.s[3]
    umlal v<pair46>.2d, v<window16>.2s, v13.s[0]
    umlal2 v<pair47>.2d, v<window16>.4s, v13.s[0]
    umlal v<pair46>.2d, v<window17>.2s, v13.s[1]
    umlal2 v<pair47>.2d, v<window17>.4s, v13.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair46>.2d, v<window18>.4s, v13.s[2]
    umlal v<pair47>.2d, v<window16>.2s, v13.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair46>.2d, v<window19>.4s, v13.s[3]
    umlal v<pair47>.2d, v<window17>.2s, v13.s[3]
    umlal v<pair46>.2d, v<window18>.2s, v14.s[0]
    umlal2 v<pair47>.2d, v<window18>.4s, v14.s[0]
    umlal v<pair46>.2d, v<window19>.2s, v14.s[1]
    umlal2 v<pair47>.2d, v<window19>.4s, v14.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair46>.2d, v<window20>.4s, v14.s[2]
    umlal v<pair47>.2d, v<window18>.2s, v14.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair46>.2d, v<window21>.4s, v14.s[3]
    umlal v<pair47>.2d, v<window19>.2s, v14.s[3]
    umlal v<pair46>.2d, v<window20>.2s, v15.s[0]
    umlal2 v<pair47>.2d, v<window20>.4s, v15.s[0]
    umlal v<pair46>.2d, v<window21>.2s, v15.s[1]
    umlal2 v<pair47>.2d, v<window21>.4s, v15.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair46>.2d, v<window22>.4s, v15.s[2]
    umlal v<pair47>.2d, v<window20>.2s, v15.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair46>.2d, v<window23>.4s, v15.s[3]
    umlal v<pair47>.2d, v<window21>.2s, v15.s[3]
    umlal v<pair46>.2d, v<window22>.2s, v16.s[0]
    umlal2 v<pair47>.2d, v<window22>.4s, v16.s[0]
    umlal v<pair46>.2d, v<window23>.2s, v16.s[1]
    umlal2 v<pair47>.2d, v<window23>.4s, v16.s[1]
    ldr q<window24>, [x3, #96]
    umlal2 v<pair46>.2d, v<window24>.4s, v16.s[2]
    umlal v<pair47>.2d, v<window22>.2s, v16.s[2]
    ldr q<window25>, [x3, #400]
    umlal2 v<pair46>.2d, v<window25>.4s, v16.s[3]
    umlal v<pair47>.2d, v<window23>.2s, v16.s[3]
    umlal v<pair46>.2d, v<window24>.2s, v17.s[0]
    umlal2 v<pair47>.2d, v<window24>.4s, v17.s[0]
    umlal v<pair46>.2d, v<window25>.2s, v17.s[1]
    umlal2 v<pair47>.2d, v<window25>.4s, v17.s[1]
    ldr q<window26>, [x3, #80]
    umlal2 v<pair46>.2d, v<window26>.4s, v17.s[2]
    umlal v<pair47>.2d, v<window24>.2s, v17.s[2]
    ldr q<window27>, [x3, #384]
    umlal2 v<pair46>.2d, v<window27>.4s, v17.s[3]
    umlal v<pair47>.2d, v<window25>.2s, v17.s[3]
    umlal v<pair46>.2d, v<window26>.2s, v18.s[0]
    umlal2 v<pair47>.2d, v<window26>.4s, v18.s[0]
    umlal v<pair46>.2d, v<window27>.2s, v18.s[1]
    umlal2 v<pair47>.2d, v<window27>.4s, v18.s[1]
    umov x<coefficient>, v<pair46>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair46>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #320]
    lsr x6, x<digit_out>, #20
    umov x<coefficient>, v<pair47>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair47>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #328]
    lsr x5, x<digit_out>, #28
slothy_zone39_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone40_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair48>.2d, v<window0>.4s, v5.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair48>.2d, v<window1>.2s, v6.s[0]
    umlal v<pair48>.2d, v<window0>.2s, v6.s[1]
    umull2 v<pair49>.2d, v<window0>.4s, v6.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair48>.2d, v<window2>.4s, v6.s[2]
    umlal v<pair49>.2d, v<window1>.2s, v6.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair48>.2d, v<window3>.4s, v6.s[3]
    umlal v<pair49>.2d, v<window0>.2s, v6.s[3]
    umlal v<pair48>.2d, v<window2>.2s, v7.s[0]
    umlal2 v<pair49>.2d, v<window2>.4s, v7.s[0]
    umlal v<pair48>.2d, v<window3>.2s, v7.s[1]
    umlal2 v<pair49>.2d, v<window3>.4s, v7.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair48>.2d, v<window4>.4s, v7.s[2]
    umlal v<pair49>.2d, v<window2>.2s, v7.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair48>.2d, v<window5>.4s, v7.s[3]
    umlal v<pair49>.2d, v<window3>.2s, v7.s[3]
    umlal v<pair48>.2d, v<window4>.2s, v8.s[0]
    umlal2 v<pair49>.2d, v<window4>.4s, v8.s[0]
    umlal v<pair48>.2d, v<window5>.2s, v8.s[1]
    umlal2 v<pair49>.2d, v<window5>.4s, v8.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair48>.2d, v<window6>.4s, v8.s[2]
    umlal v<pair49>.2d, v<window4>.2s, v8.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair48>.2d, v<window7>.4s, v8.s[3]
    umlal v<pair49>.2d, v<window5>.2s, v8.s[3]
    umlal v<pair48>.2d, v<window6>.2s, v9.s[0]
    umlal2 v<pair49>.2d, v<window6>.4s, v9.s[0]
    umlal v<pair48>.2d, v<window7>.2s, v9.s[1]
    umlal2 v<pair49>.2d, v<window7>.4s, v9.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair48>.2d, v<window8>.4s, v9.s[2]
    umlal v<pair49>.2d, v<window6>.2s, v9.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair48>.2d, v<window9>.4s, v9.s[3]
    umlal v<pair49>.2d, v<window7>.2s, v9.s[3]
    umlal v<pair48>.2d, v<window8>.2s, v10.s[0]
    umlal2 v<pair49>.2d, v<window8>.4s, v10.s[0]
    umlal v<pair48>.2d, v<window9>.2s, v10.s[1]
    umlal2 v<pair49>.2d, v<window9>.4s, v10.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair48>.2d, v<window10>.4s, v10.s[2]
    umlal v<pair49>.2d, v<window8>.2s, v10.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair48>.2d, v<window11>.4s, v10.s[3]
    umlal v<pair49>.2d, v<window9>.2s, v10.s[3]
    umlal v<pair48>.2d, v<window10>.2s, v11.s[0]
    umlal2 v<pair49>.2d, v<window10>.4s, v11.s[0]
    umlal v<pair48>.2d, v<window11>.2s, v11.s[1]
    umlal2 v<pair49>.2d, v<window11>.4s, v11.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair48>.2d, v<window12>.4s, v11.s[2]
    umlal v<pair49>.2d, v<window10>.2s, v11.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair48>.2d, v<window13>.4s, v11.s[3]
    umlal v<pair49>.2d, v<window11>.2s, v11.s[3]
    umlal v<pair48>.2d, v<window12>.2s, v12.s[0]
    umlal2 v<pair49>.2d, v<window12>.4s, v12.s[0]
    umlal v<pair48>.2d, v<window13>.2s, v12.s[1]
    umlal2 v<pair49>.2d, v<window13>.4s, v12.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair48>.2d, v<window14>.4s, v12.s[2]
    umlal v<pair49>.2d, v<window12>.2s, v12.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair48>.2d, v<window15>.4s, v12.s[3]
    umlal v<pair49>.2d, v<window13>.2s, v12.s[3]
    umlal v<pair48>.2d, v<window14>.2s, v13.s[0]
    umlal2 v<pair49>.2d, v<window14>.4s, v13.s[0]
    umlal v<pair48>.2d, v<window15>.2s, v13.s[1]
    umlal2 v<pair49>.2d, v<window15>.4s, v13.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair48>.2d, v<window16>.4s, v13.s[2]
    umlal v<pair49>.2d, v<window14>.2s, v13.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair48>.2d, v<window17>.4s, v13.s[3]
    umlal v<pair49>.2d, v<window15>.2s, v13.s[3]
    umlal v<pair48>.2d, v<window16>.2s, v14.s[0]
    umlal2 v<pair49>.2d, v<window16>.4s, v14.s[0]
    umlal v<pair48>.2d, v<window17>.2s, v14.s[1]
    umlal2 v<pair49>.2d, v<window17>.4s, v14.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair48>.2d, v<window18>.4s, v14.s[2]
    umlal v<pair49>.2d, v<window16>.2s, v14.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair48>.2d, v<window19>.4s, v14.s[3]
    umlal v<pair49>.2d, v<window17>.2s, v14.s[3]
    umlal v<pair48>.2d, v<window18>.2s, v15.s[0]
    umlal2 v<pair49>.2d, v<window18>.4s, v15.s[0]
    umlal v<pair48>.2d, v<window19>.2s, v15.s[1]
    umlal2 v<pair49>.2d, v<window19>.4s, v15.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair48>.2d, v<window20>.4s, v15.s[2]
    umlal v<pair49>.2d, v<window18>.2s, v15.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair48>.2d, v<window21>.4s, v15.s[3]
    umlal v<pair49>.2d, v<window19>.2s, v15.s[3]
    umlal v<pair48>.2d, v<window20>.2s, v16.s[0]
    umlal2 v<pair49>.2d, v<window20>.4s, v16.s[0]
    umlal v<pair48>.2d, v<window21>.2s, v16.s[1]
    umlal2 v<pair49>.2d, v<window21>.4s, v16.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair48>.2d, v<window22>.4s, v16.s[2]
    umlal v<pair49>.2d, v<window20>.2s, v16.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair48>.2d, v<window23>.4s, v16.s[3]
    umlal v<pair49>.2d, v<window21>.2s, v16.s[3]
    umlal v<pair48>.2d, v<window22>.2s, v17.s[0]
    umlal2 v<pair49>.2d, v<window22>.4s, v17.s[0]
    umlal v<pair48>.2d, v<window23>.2s, v17.s[1]
    umlal2 v<pair49>.2d, v<window23>.4s, v17.s[1]
    ldr q<window24>, [x3, #96]
    umlal2 v<pair48>.2d, v<window24>.4s, v17.s[2]
    umlal v<pair49>.2d, v<window22>.2s, v17.s[2]
    ldr q<window25>, [x3, #400]
    umlal2 v<pair48>.2d, v<window25>.4s, v17.s[3]
    umlal v<pair49>.2d, v<window23>.2s, v17.s[3]
    umlal v<pair48>.2d, v<window24>.2s, v18.s[0]
    umlal2 v<pair49>.2d, v<window24>.4s, v18.s[0]
    umlal v<pair48>.2d, v<window25>.2s, v18.s[1]
    umlal2 v<pair49>.2d, v<window25>.4s, v18.s[1]
    umov x<coefficient>, v<pair48>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair48>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair49>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #336]
    lsr x6, x<digit_out>, #8
    umov x<coefficient>, v<pair49>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
slothy_zone40_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone41_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair50>.2d, v<window0>.4s, v6.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair50>.2d, v<window1>.2s, v7.s[0]
    umlal v<pair50>.2d, v<window0>.2s, v7.s[1]
    umull2 v<pair51>.2d, v<window0>.4s, v7.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair50>.2d, v<window2>.4s, v7.s[2]
    umlal v<pair51>.2d, v<window1>.2s, v7.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair50>.2d, v<window3>.4s, v7.s[3]
    umlal v<pair51>.2d, v<window0>.2s, v7.s[3]
    umlal v<pair50>.2d, v<window2>.2s, v8.s[0]
    umlal2 v<pair51>.2d, v<window2>.4s, v8.s[0]
    umlal v<pair50>.2d, v<window3>.2s, v8.s[1]
    umlal2 v<pair51>.2d, v<window3>.4s, v8.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair50>.2d, v<window4>.4s, v8.s[2]
    umlal v<pair51>.2d, v<window2>.2s, v8.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair50>.2d, v<window5>.4s, v8.s[3]
    umlal v<pair51>.2d, v<window3>.2s, v8.s[3]
    umlal v<pair50>.2d, v<window4>.2s, v9.s[0]
    umlal2 v<pair51>.2d, v<window4>.4s, v9.s[0]
    umlal v<pair50>.2d, v<window5>.2s, v9.s[1]
    umlal2 v<pair51>.2d, v<window5>.4s, v9.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair50>.2d, v<window6>.4s, v9.s[2]
    umlal v<pair51>.2d, v<window4>.2s, v9.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair50>.2d, v<window7>.4s, v9.s[3]
    umlal v<pair51>.2d, v<window5>.2s, v9.s[3]
    umlal v<pair50>.2d, v<window6>.2s, v10.s[0]
    umlal2 v<pair51>.2d, v<window6>.4s, v10.s[0]
    umlal v<pair50>.2d, v<window7>.2s, v10.s[1]
    umlal2 v<pair51>.2d, v<window7>.4s, v10.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair50>.2d, v<window8>.4s, v10.s[2]
    umlal v<pair51>.2d, v<window6>.2s, v10.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair50>.2d, v<window9>.4s, v10.s[3]
    umlal v<pair51>.2d, v<window7>.2s, v10.s[3]
    umlal v<pair50>.2d, v<window8>.2s, v11.s[0]
    umlal2 v<pair51>.2d, v<window8>.4s, v11.s[0]
    umlal v<pair50>.2d, v<window9>.2s, v11.s[1]
    umlal2 v<pair51>.2d, v<window9>.4s, v11.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair50>.2d, v<window10>.4s, v11.s[2]
    umlal v<pair51>.2d, v<window8>.2s, v11.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair50>.2d, v<window11>.4s, v11.s[3]
    umlal v<pair51>.2d, v<window9>.2s, v11.s[3]
    umlal v<pair50>.2d, v<window10>.2s, v12.s[0]
    umlal2 v<pair51>.2d, v<window10>.4s, v12.s[0]
    umlal v<pair50>.2d, v<window11>.2s, v12.s[1]
    umlal2 v<pair51>.2d, v<window11>.4s, v12.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair50>.2d, v<window12>.4s, v12.s[2]
    umlal v<pair51>.2d, v<window10>.2s, v12.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair50>.2d, v<window13>.4s, v12.s[3]
    umlal v<pair51>.2d, v<window11>.2s, v12.s[3]
    umlal v<pair50>.2d, v<window12>.2s, v13.s[0]
    umlal2 v<pair51>.2d, v<window12>.4s, v13.s[0]
    umlal v<pair50>.2d, v<window13>.2s, v13.s[1]
    umlal2 v<pair51>.2d, v<window13>.4s, v13.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair50>.2d, v<window14>.4s, v13.s[2]
    umlal v<pair51>.2d, v<window12>.2s, v13.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair50>.2d, v<window15>.4s, v13.s[3]
    umlal v<pair51>.2d, v<window13>.2s, v13.s[3]
    umlal v<pair50>.2d, v<window14>.2s, v14.s[0]
    umlal2 v<pair51>.2d, v<window14>.4s, v14.s[0]
    umlal v<pair50>.2d, v<window15>.2s, v14.s[1]
    umlal2 v<pair51>.2d, v<window15>.4s, v14.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair50>.2d, v<window16>.4s, v14.s[2]
    umlal v<pair51>.2d, v<window14>.2s, v14.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair50>.2d, v<window17>.4s, v14.s[3]
    umlal v<pair51>.2d, v<window15>.2s, v14.s[3]
    umlal v<pair50>.2d, v<window16>.2s, v15.s[0]
    umlal2 v<pair51>.2d, v<window16>.4s, v15.s[0]
    umlal v<pair50>.2d, v<window17>.2s, v15.s[1]
    umlal2 v<pair51>.2d, v<window17>.4s, v15.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair50>.2d, v<window18>.4s, v15.s[2]
    umlal v<pair51>.2d, v<window16>.2s, v15.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair50>.2d, v<window19>.4s, v15.s[3]
    umlal v<pair51>.2d, v<window17>.2s, v15.s[3]
    umlal v<pair50>.2d, v<window18>.2s, v16.s[0]
    umlal2 v<pair51>.2d, v<window18>.4s, v16.s[0]
    umlal v<pair50>.2d, v<window19>.2s, v16.s[1]
    umlal2 v<pair51>.2d, v<window19>.4s, v16.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair50>.2d, v<window20>.4s, v16.s[2]
    umlal v<pair51>.2d, v<window18>.2s, v16.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair50>.2d, v<window21>.4s, v16.s[3]
    umlal v<pair51>.2d, v<window19>.2s, v16.s[3]
    umlal v<pair50>.2d, v<window20>.2s, v17.s[0]
    umlal2 v<pair51>.2d, v<window20>.4s, v17.s[0]
    umlal v<pair50>.2d, v<window21>.2s, v17.s[1]
    umlal2 v<pair51>.2d, v<window21>.4s, v17.s[1]
    ldr q<window22>, [x3, #112]
    umlal2 v<pair50>.2d, v<window22>.4s, v17.s[2]
    umlal v<pair51>.2d, v<window20>.2s, v17.s[2]
    ldr q<window23>, [x3, #416]
    umlal2 v<pair50>.2d, v<window23>.4s, v17.s[3]
    umlal v<pair51>.2d, v<window21>.2s, v17.s[3]
    umlal v<pair50>.2d, v<window22>.2s, v18.s[0]
    umlal2 v<pair51>.2d, v<window22>.4s, v18.s[0]
    umlal v<pair50>.2d, v<window23>.2s, v18.s[1]
    umlal2 v<pair51>.2d, v<window23>.4s, v18.s[1]
    umov x<coefficient>, v<pair50>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #344]
    lsr x5, x<digit_out>, #16
    umov x<coefficient>, v<pair50>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair51>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #352]
    lsr x6, x<digit_out>, #24
    umov x<coefficient>, v<pair51>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
slothy_zone41_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone42_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair52>.2d, v<window0>.4s, v7.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair52>.2d, v<window1>.2s, v8.s[0]
    umlal v<pair52>.2d, v<window0>.2s, v8.s[1]
    umull2 v<pair53>.2d, v<window0>.4s, v8.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair52>.2d, v<window2>.4s, v8.s[2]
    umlal v<pair53>.2d, v<window1>.2s, v8.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair52>.2d, v<window3>.4s, v8.s[3]
    umlal v<pair53>.2d, v<window0>.2s, v8.s[3]
    umlal v<pair52>.2d, v<window2>.2s, v9.s[0]
    umlal2 v<pair53>.2d, v<window2>.4s, v9.s[0]
    umlal v<pair52>.2d, v<window3>.2s, v9.s[1]
    umlal2 v<pair53>.2d, v<window3>.4s, v9.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair52>.2d, v<window4>.4s, v9.s[2]
    umlal v<pair53>.2d, v<window2>.2s, v9.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair52>.2d, v<window5>.4s, v9.s[3]
    umlal v<pair53>.2d, v<window3>.2s, v9.s[3]
    umlal v<pair52>.2d, v<window4>.2s, v10.s[0]
    umlal2 v<pair53>.2d, v<window4>.4s, v10.s[0]
    umlal v<pair52>.2d, v<window5>.2s, v10.s[1]
    umlal2 v<pair53>.2d, v<window5>.4s, v10.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair52>.2d, v<window6>.4s, v10.s[2]
    umlal v<pair53>.2d, v<window4>.2s, v10.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair52>.2d, v<window7>.4s, v10.s[3]
    umlal v<pair53>.2d, v<window5>.2s, v10.s[3]
    umlal v<pair52>.2d, v<window6>.2s, v11.s[0]
    umlal2 v<pair53>.2d, v<window6>.4s, v11.s[0]
    umlal v<pair52>.2d, v<window7>.2s, v11.s[1]
    umlal2 v<pair53>.2d, v<window7>.4s, v11.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair52>.2d, v<window8>.4s, v11.s[2]
    umlal v<pair53>.2d, v<window6>.2s, v11.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair52>.2d, v<window9>.4s, v11.s[3]
    umlal v<pair53>.2d, v<window7>.2s, v11.s[3]
    umlal v<pair52>.2d, v<window8>.2s, v12.s[0]
    umlal2 v<pair53>.2d, v<window8>.4s, v12.s[0]
    umlal v<pair52>.2d, v<window9>.2s, v12.s[1]
    umlal2 v<pair53>.2d, v<window9>.4s, v12.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair52>.2d, v<window10>.4s, v12.s[2]
    umlal v<pair53>.2d, v<window8>.2s, v12.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair52>.2d, v<window11>.4s, v12.s[3]
    umlal v<pair53>.2d, v<window9>.2s, v12.s[3]
    umlal v<pair52>.2d, v<window10>.2s, v13.s[0]
    umlal2 v<pair53>.2d, v<window10>.4s, v13.s[0]
    umlal v<pair52>.2d, v<window11>.2s, v13.s[1]
    umlal2 v<pair53>.2d, v<window11>.4s, v13.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair52>.2d, v<window12>.4s, v13.s[2]
    umlal v<pair53>.2d, v<window10>.2s, v13.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair52>.2d, v<window13>.4s, v13.s[3]
    umlal v<pair53>.2d, v<window11>.2s, v13.s[3]
    umlal v<pair52>.2d, v<window12>.2s, v14.s[0]
    umlal2 v<pair53>.2d, v<window12>.4s, v14.s[0]
    umlal v<pair52>.2d, v<window13>.2s, v14.s[1]
    umlal2 v<pair53>.2d, v<window13>.4s, v14.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair52>.2d, v<window14>.4s, v14.s[2]
    umlal v<pair53>.2d, v<window12>.2s, v14.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair52>.2d, v<window15>.4s, v14.s[3]
    umlal v<pair53>.2d, v<window13>.2s, v14.s[3]
    umlal v<pair52>.2d, v<window14>.2s, v15.s[0]
    umlal2 v<pair53>.2d, v<window14>.4s, v15.s[0]
    umlal v<pair52>.2d, v<window15>.2s, v15.s[1]
    umlal2 v<pair53>.2d, v<window15>.4s, v15.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair52>.2d, v<window16>.4s, v15.s[2]
    umlal v<pair53>.2d, v<window14>.2s, v15.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair52>.2d, v<window17>.4s, v15.s[3]
    umlal v<pair53>.2d, v<window15>.2s, v15.s[3]
    umlal v<pair52>.2d, v<window16>.2s, v16.s[0]
    umlal2 v<pair53>.2d, v<window16>.4s, v16.s[0]
    umlal v<pair52>.2d, v<window17>.2s, v16.s[1]
    umlal2 v<pair53>.2d, v<window17>.4s, v16.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair52>.2d, v<window18>.4s, v16.s[2]
    umlal v<pair53>.2d, v<window16>.2s, v16.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair52>.2d, v<window19>.4s, v16.s[3]
    umlal v<pair53>.2d, v<window17>.2s, v16.s[3]
    umlal v<pair52>.2d, v<window18>.2s, v17.s[0]
    umlal2 v<pair53>.2d, v<window18>.4s, v17.s[0]
    umlal v<pair52>.2d, v<window19>.2s, v17.s[1]
    umlal2 v<pair53>.2d, v<window19>.4s, v17.s[1]
    ldr q<window20>, [x3, #128]
    umlal2 v<pair52>.2d, v<window20>.4s, v17.s[2]
    umlal v<pair53>.2d, v<window18>.2s, v17.s[2]
    ldr q<window21>, [x3, #432]
    umlal2 v<pair52>.2d, v<window21>.4s, v17.s[3]
    umlal v<pair53>.2d, v<window19>.2s, v17.s[3]
    umlal v<pair52>.2d, v<window20>.2s, v18.s[0]
    umlal2 v<pair53>.2d, v<window20>.4s, v18.s[0]
    umlal v<pair52>.2d, v<window21>.2s, v18.s[1]
    umlal2 v<pair53>.2d, v<window21>.4s, v18.s[1]
    umov x<coefficient>, v<pair52>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair52>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #360]
    lsr x5, x<digit_out>, #4
    umov x<coefficient>, v<pair53>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair53>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #368]
    lsr x6, x<digit_out>, #12
slothy_zone42_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone43_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair54>.2d, v<window0>.4s, v8.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair54>.2d, v<window1>.2s, v9.s[0]
    umlal v<pair54>.2d, v<window0>.2s, v9.s[1]
    umull2 v<pair55>.2d, v<window0>.4s, v9.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair54>.2d, v<window2>.4s, v9.s[2]
    umlal v<pair55>.2d, v<window1>.2s, v9.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair54>.2d, v<window3>.4s, v9.s[3]
    umlal v<pair55>.2d, v<window0>.2s, v9.s[3]
    umlal v<pair54>.2d, v<window2>.2s, v10.s[0]
    umlal2 v<pair55>.2d, v<window2>.4s, v10.s[0]
    umlal v<pair54>.2d, v<window3>.2s, v10.s[1]
    umlal2 v<pair55>.2d, v<window3>.4s, v10.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair54>.2d, v<window4>.4s, v10.s[2]
    umlal v<pair55>.2d, v<window2>.2s, v10.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair54>.2d, v<window5>.4s, v10.s[3]
    umlal v<pair55>.2d, v<window3>.2s, v10.s[3]
    umlal v<pair54>.2d, v<window4>.2s, v11.s[0]
    umlal2 v<pair55>.2d, v<window4>.4s, v11.s[0]
    umlal v<pair54>.2d, v<window5>.2s, v11.s[1]
    umlal2 v<pair55>.2d, v<window5>.4s, v11.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair54>.2d, v<window6>.4s, v11.s[2]
    umlal v<pair55>.2d, v<window4>.2s, v11.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair54>.2d, v<window7>.4s, v11.s[3]
    umlal v<pair55>.2d, v<window5>.2s, v11.s[3]
    umlal v<pair54>.2d, v<window6>.2s, v12.s[0]
    umlal2 v<pair55>.2d, v<window6>.4s, v12.s[0]
    umlal v<pair54>.2d, v<window7>.2s, v12.s[1]
    umlal2 v<pair55>.2d, v<window7>.4s, v12.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair54>.2d, v<window8>.4s, v12.s[2]
    umlal v<pair55>.2d, v<window6>.2s, v12.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair54>.2d, v<window9>.4s, v12.s[3]
    umlal v<pair55>.2d, v<window7>.2s, v12.s[3]
    umlal v<pair54>.2d, v<window8>.2s, v13.s[0]
    umlal2 v<pair55>.2d, v<window8>.4s, v13.s[0]
    umlal v<pair54>.2d, v<window9>.2s, v13.s[1]
    umlal2 v<pair55>.2d, v<window9>.4s, v13.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair54>.2d, v<window10>.4s, v13.s[2]
    umlal v<pair55>.2d, v<window8>.2s, v13.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair54>.2d, v<window11>.4s, v13.s[3]
    umlal v<pair55>.2d, v<window9>.2s, v13.s[3]
    umlal v<pair54>.2d, v<window10>.2s, v14.s[0]
    umlal2 v<pair55>.2d, v<window10>.4s, v14.s[0]
    umlal v<pair54>.2d, v<window11>.2s, v14.s[1]
    umlal2 v<pair55>.2d, v<window11>.4s, v14.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair54>.2d, v<window12>.4s, v14.s[2]
    umlal v<pair55>.2d, v<window10>.2s, v14.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair54>.2d, v<window13>.4s, v14.s[3]
    umlal v<pair55>.2d, v<window11>.2s, v14.s[3]
    umlal v<pair54>.2d, v<window12>.2s, v15.s[0]
    umlal2 v<pair55>.2d, v<window12>.4s, v15.s[0]
    umlal v<pair54>.2d, v<window13>.2s, v15.s[1]
    umlal2 v<pair55>.2d, v<window13>.4s, v15.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair54>.2d, v<window14>.4s, v15.s[2]
    umlal v<pair55>.2d, v<window12>.2s, v15.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair54>.2d, v<window15>.4s, v15.s[3]
    umlal v<pair55>.2d, v<window13>.2s, v15.s[3]
    umlal v<pair54>.2d, v<window14>.2s, v16.s[0]
    umlal2 v<pair55>.2d, v<window14>.4s, v16.s[0]
    umlal v<pair54>.2d, v<window15>.2s, v16.s[1]
    umlal2 v<pair55>.2d, v<window15>.4s, v16.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair54>.2d, v<window16>.4s, v16.s[2]
    umlal v<pair55>.2d, v<window14>.2s, v16.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair54>.2d, v<window17>.4s, v16.s[3]
    umlal v<pair55>.2d, v<window15>.2s, v16.s[3]
    umlal v<pair54>.2d, v<window16>.2s, v17.s[0]
    umlal2 v<pair55>.2d, v<window16>.4s, v17.s[0]
    umlal v<pair54>.2d, v<window17>.2s, v17.s[1]
    umlal2 v<pair55>.2d, v<window17>.4s, v17.s[1]
    ldr q<window18>, [x3, #144]
    umlal2 v<pair54>.2d, v<window18>.4s, v17.s[2]
    umlal v<pair55>.2d, v<window16>.2s, v17.s[2]
    ldr q<window19>, [x3, #448]
    umlal2 v<pair54>.2d, v<window19>.4s, v17.s[3]
    umlal v<pair55>.2d, v<window17>.2s, v17.s[3]
    umlal v<pair54>.2d, v<window18>.2s, v18.s[0]
    umlal2 v<pair55>.2d, v<window18>.4s, v18.s[0]
    umlal v<pair54>.2d, v<window19>.2s, v18.s[1]
    umlal2 v<pair55>.2d, v<window19>.4s, v18.s[1]
    umov x<coefficient>, v<pair54>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair54>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #376]
    lsr x5, x<digit_out>, #20
    umov x<coefficient>, v<pair55>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair55>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #384]
    lsr x6, x<digit_out>, #28
slothy_zone43_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone44_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair56>.2d, v<window0>.4s, v9.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair56>.2d, v<window1>.2s, v10.s[0]
    umlal v<pair56>.2d, v<window0>.2s, v10.s[1]
    umull2 v<pair57>.2d, v<window0>.4s, v10.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair56>.2d, v<window2>.4s, v10.s[2]
    umlal v<pair57>.2d, v<window1>.2s, v10.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair56>.2d, v<window3>.4s, v10.s[3]
    umlal v<pair57>.2d, v<window0>.2s, v10.s[3]
    umlal v<pair56>.2d, v<window2>.2s, v11.s[0]
    umlal2 v<pair57>.2d, v<window2>.4s, v11.s[0]
    umlal v<pair56>.2d, v<window3>.2s, v11.s[1]
    umlal2 v<pair57>.2d, v<window3>.4s, v11.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair56>.2d, v<window4>.4s, v11.s[2]
    umlal v<pair57>.2d, v<window2>.2s, v11.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair56>.2d, v<window5>.4s, v11.s[3]
    umlal v<pair57>.2d, v<window3>.2s, v11.s[3]
    umlal v<pair56>.2d, v<window4>.2s, v12.s[0]
    umlal2 v<pair57>.2d, v<window4>.4s, v12.s[0]
    umlal v<pair56>.2d, v<window5>.2s, v12.s[1]
    umlal2 v<pair57>.2d, v<window5>.4s, v12.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair56>.2d, v<window6>.4s, v12.s[2]
    umlal v<pair57>.2d, v<window4>.2s, v12.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair56>.2d, v<window7>.4s, v12.s[3]
    umlal v<pair57>.2d, v<window5>.2s, v12.s[3]
    umlal v<pair56>.2d, v<window6>.2s, v13.s[0]
    umlal2 v<pair57>.2d, v<window6>.4s, v13.s[0]
    umlal v<pair56>.2d, v<window7>.2s, v13.s[1]
    umlal2 v<pair57>.2d, v<window7>.4s, v13.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair56>.2d, v<window8>.4s, v13.s[2]
    umlal v<pair57>.2d, v<window6>.2s, v13.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair56>.2d, v<window9>.4s, v13.s[3]
    umlal v<pair57>.2d, v<window7>.2s, v13.s[3]
    umlal v<pair56>.2d, v<window8>.2s, v14.s[0]
    umlal2 v<pair57>.2d, v<window8>.4s, v14.s[0]
    umlal v<pair56>.2d, v<window9>.2s, v14.s[1]
    umlal2 v<pair57>.2d, v<window9>.4s, v14.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair56>.2d, v<window10>.4s, v14.s[2]
    umlal v<pair57>.2d, v<window8>.2s, v14.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair56>.2d, v<window11>.4s, v14.s[3]
    umlal v<pair57>.2d, v<window9>.2s, v14.s[3]
    umlal v<pair56>.2d, v<window10>.2s, v15.s[0]
    umlal2 v<pair57>.2d, v<window10>.4s, v15.s[0]
    umlal v<pair56>.2d, v<window11>.2s, v15.s[1]
    umlal2 v<pair57>.2d, v<window11>.4s, v15.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair56>.2d, v<window12>.4s, v15.s[2]
    umlal v<pair57>.2d, v<window10>.2s, v15.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair56>.2d, v<window13>.4s, v15.s[3]
    umlal v<pair57>.2d, v<window11>.2s, v15.s[3]
    umlal v<pair56>.2d, v<window12>.2s, v16.s[0]
    umlal2 v<pair57>.2d, v<window12>.4s, v16.s[0]
    umlal v<pair56>.2d, v<window13>.2s, v16.s[1]
    umlal2 v<pair57>.2d, v<window13>.4s, v16.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair56>.2d, v<window14>.4s, v16.s[2]
    umlal v<pair57>.2d, v<window12>.2s, v16.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair56>.2d, v<window15>.4s, v16.s[3]
    umlal v<pair57>.2d, v<window13>.2s, v16.s[3]
    umlal v<pair56>.2d, v<window14>.2s, v17.s[0]
    umlal2 v<pair57>.2d, v<window14>.4s, v17.s[0]
    umlal v<pair56>.2d, v<window15>.2s, v17.s[1]
    umlal2 v<pair57>.2d, v<window15>.4s, v17.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair56>.2d, v<window16>.4s, v17.s[2]
    umlal v<pair57>.2d, v<window14>.2s, v17.s[2]
    ldr q<window17>, [x3, #464]
    umlal2 v<pair56>.2d, v<window17>.4s, v17.s[3]
    umlal v<pair57>.2d, v<window15>.2s, v17.s[3]
    umlal v<pair56>.2d, v<window16>.2s, v18.s[0]
    umlal2 v<pair57>.2d, v<window16>.4s, v18.s[0]
    umlal v<pair56>.2d, v<window17>.2s, v18.s[1]
    umlal2 v<pair57>.2d, v<window17>.4s, v18.s[1]
    umov x<coefficient>, v<pair56>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair56>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair57>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #392]
    lsr x5, x<digit_out>, #8
    umov x<coefficient>, v<pair57>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
slothy_zone44_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone45_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair58>.2d, v<window0>.4s, v10.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair58>.2d, v<window1>.2s, v11.s[0]
    umlal v<pair58>.2d, v<window0>.2s, v11.s[1]
    umull2 v<pair59>.2d, v<window0>.4s, v11.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair58>.2d, v<window2>.4s, v11.s[2]
    umlal v<pair59>.2d, v<window1>.2s, v11.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair58>.2d, v<window3>.4s, v11.s[3]
    umlal v<pair59>.2d, v<window0>.2s, v11.s[3]
    umlal v<pair58>.2d, v<window2>.2s, v12.s[0]
    umlal2 v<pair59>.2d, v<window2>.4s, v12.s[0]
    umlal v<pair58>.2d, v<window3>.2s, v12.s[1]
    umlal2 v<pair59>.2d, v<window3>.4s, v12.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair58>.2d, v<window4>.4s, v12.s[2]
    umlal v<pair59>.2d, v<window2>.2s, v12.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair58>.2d, v<window5>.4s, v12.s[3]
    umlal v<pair59>.2d, v<window3>.2s, v12.s[3]
    umlal v<pair58>.2d, v<window4>.2s, v13.s[0]
    umlal2 v<pair59>.2d, v<window4>.4s, v13.s[0]
    umlal v<pair58>.2d, v<window5>.2s, v13.s[1]
    umlal2 v<pair59>.2d, v<window5>.4s, v13.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair58>.2d, v<window6>.4s, v13.s[2]
    umlal v<pair59>.2d, v<window4>.2s, v13.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair58>.2d, v<window7>.4s, v13.s[3]
    umlal v<pair59>.2d, v<window5>.2s, v13.s[3]
    umlal v<pair58>.2d, v<window6>.2s, v14.s[0]
    umlal2 v<pair59>.2d, v<window6>.4s, v14.s[0]
    umlal v<pair58>.2d, v<window7>.2s, v14.s[1]
    umlal2 v<pair59>.2d, v<window7>.4s, v14.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair58>.2d, v<window8>.4s, v14.s[2]
    umlal v<pair59>.2d, v<window6>.2s, v14.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair58>.2d, v<window9>.4s, v14.s[3]
    umlal v<pair59>.2d, v<window7>.2s, v14.s[3]
    umlal v<pair58>.2d, v<window8>.2s, v15.s[0]
    umlal2 v<pair59>.2d, v<window8>.4s, v15.s[0]
    umlal v<pair58>.2d, v<window9>.2s, v15.s[1]
    umlal2 v<pair59>.2d, v<window9>.4s, v15.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair58>.2d, v<window10>.4s, v15.s[2]
    umlal v<pair59>.2d, v<window8>.2s, v15.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair58>.2d, v<window11>.4s, v15.s[3]
    umlal v<pair59>.2d, v<window9>.2s, v15.s[3]
    umlal v<pair58>.2d, v<window10>.2s, v16.s[0]
    umlal2 v<pair59>.2d, v<window10>.4s, v16.s[0]
    umlal v<pair58>.2d, v<window11>.2s, v16.s[1]
    umlal2 v<pair59>.2d, v<window11>.4s, v16.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair58>.2d, v<window12>.4s, v16.s[2]
    umlal v<pair59>.2d, v<window10>.2s, v16.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair58>.2d, v<window13>.4s, v16.s[3]
    umlal v<pair59>.2d, v<window11>.2s, v16.s[3]
    umlal v<pair58>.2d, v<window12>.2s, v17.s[0]
    umlal2 v<pair59>.2d, v<window12>.4s, v17.s[0]
    umlal v<pair58>.2d, v<window13>.2s, v17.s[1]
    umlal2 v<pair59>.2d, v<window13>.4s, v17.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair58>.2d, v<window14>.4s, v17.s[2]
    umlal v<pair59>.2d, v<window12>.2s, v17.s[2]
    ldr q<window15>, [x3, #480]
    umlal2 v<pair58>.2d, v<window15>.4s, v17.s[3]
    umlal v<pair59>.2d, v<window13>.2s, v17.s[3]
    umlal v<pair58>.2d, v<window14>.2s, v18.s[0]
    umlal2 v<pair59>.2d, v<window14>.4s, v18.s[0]
    umlal v<pair58>.2d, v<window15>.2s, v18.s[1]
    umlal2 v<pair59>.2d, v<window15>.4s, v18.s[1]
    umov x<coefficient>, v<pair58>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #400]
    lsr x6, x<digit_out>, #16
    umov x<coefficient>, v<pair58>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair59>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #408]
    lsr x5, x<digit_out>, #24
    umov x<coefficient>, v<pair59>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
slothy_zone45_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone46_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair60>.2d, v<window0>.4s, v11.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair60>.2d, v<window1>.2s, v12.s[0]
    umlal v<pair60>.2d, v<window0>.2s, v12.s[1]
    umull2 v<pair61>.2d, v<window0>.4s, v12.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair60>.2d, v<window2>.4s, v12.s[2]
    umlal v<pair61>.2d, v<window1>.2s, v12.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair60>.2d, v<window3>.4s, v12.s[3]
    umlal v<pair61>.2d, v<window0>.2s, v12.s[3]
    umlal v<pair60>.2d, v<window2>.2s, v13.s[0]
    umlal2 v<pair61>.2d, v<window2>.4s, v13.s[0]
    umlal v<pair60>.2d, v<window3>.2s, v13.s[1]
    umlal2 v<pair61>.2d, v<window3>.4s, v13.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair60>.2d, v<window4>.4s, v13.s[2]
    umlal v<pair61>.2d, v<window2>.2s, v13.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair60>.2d, v<window5>.4s, v13.s[3]
    umlal v<pair61>.2d, v<window3>.2s, v13.s[3]
    umlal v<pair60>.2d, v<window4>.2s, v14.s[0]
    umlal2 v<pair61>.2d, v<window4>.4s, v14.s[0]
    umlal v<pair60>.2d, v<window5>.2s, v14.s[1]
    umlal2 v<pair61>.2d, v<window5>.4s, v14.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair60>.2d, v<window6>.4s, v14.s[2]
    umlal v<pair61>.2d, v<window4>.2s, v14.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair60>.2d, v<window7>.4s, v14.s[3]
    umlal v<pair61>.2d, v<window5>.2s, v14.s[3]
    umlal v<pair60>.2d, v<window6>.2s, v15.s[0]
    umlal2 v<pair61>.2d, v<window6>.4s, v15.s[0]
    umlal v<pair60>.2d, v<window7>.2s, v15.s[1]
    umlal2 v<pair61>.2d, v<window7>.4s, v15.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair60>.2d, v<window8>.4s, v15.s[2]
    umlal v<pair61>.2d, v<window6>.2s, v15.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair60>.2d, v<window9>.4s, v15.s[3]
    umlal v<pair61>.2d, v<window7>.2s, v15.s[3]
    umlal v<pair60>.2d, v<window8>.2s, v16.s[0]
    umlal2 v<pair61>.2d, v<window8>.4s, v16.s[0]
    umlal v<pair60>.2d, v<window9>.2s, v16.s[1]
    umlal2 v<pair61>.2d, v<window9>.4s, v16.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair60>.2d, v<window10>.4s, v16.s[2]
    umlal v<pair61>.2d, v<window8>.2s, v16.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair60>.2d, v<window11>.4s, v16.s[3]
    umlal v<pair61>.2d, v<window9>.2s, v16.s[3]
    umlal v<pair60>.2d, v<window10>.2s, v17.s[0]
    umlal2 v<pair61>.2d, v<window10>.4s, v17.s[0]
    umlal v<pair60>.2d, v<window11>.2s, v17.s[1]
    umlal2 v<pair61>.2d, v<window11>.4s, v17.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair60>.2d, v<window12>.4s, v17.s[2]
    umlal v<pair61>.2d, v<window10>.2s, v17.s[2]
    ldr q<window13>, [x3, #496]
    umlal2 v<pair60>.2d, v<window13>.4s, v17.s[3]
    umlal v<pair61>.2d, v<window11>.2s, v17.s[3]
    umlal v<pair60>.2d, v<window12>.2s, v18.s[0]
    umlal2 v<pair61>.2d, v<window12>.4s, v18.s[0]
    umlal v<pair60>.2d, v<window13>.2s, v18.s[1]
    umlal2 v<pair61>.2d, v<window13>.4s, v18.s[1]
    umov x<coefficient>, v<pair60>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair60>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #416]
    lsr x6, x<digit_out>, #4
    umov x<coefficient>, v<pair61>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair61>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #424]
    lsr x5, x<digit_out>, #12
slothy_zone46_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone47_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair62>.2d, v<window0>.4s, v12.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair62>.2d, v<window1>.2s, v13.s[0]
    umlal v<pair62>.2d, v<window0>.2s, v13.s[1]
    umull2 v<pair63>.2d, v<window0>.4s, v13.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair62>.2d, v<window2>.4s, v13.s[2]
    umlal v<pair63>.2d, v<window1>.2s, v13.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair62>.2d, v<window3>.4s, v13.s[3]
    umlal v<pair63>.2d, v<window0>.2s, v13.s[3]
    umlal v<pair62>.2d, v<window2>.2s, v14.s[0]
    umlal2 v<pair63>.2d, v<window2>.4s, v14.s[0]
    umlal v<pair62>.2d, v<window3>.2s, v14.s[1]
    umlal2 v<pair63>.2d, v<window3>.4s, v14.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair62>.2d, v<window4>.4s, v14.s[2]
    umlal v<pair63>.2d, v<window2>.2s, v14.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair62>.2d, v<window5>.4s, v14.s[3]
    umlal v<pair63>.2d, v<window3>.2s, v14.s[3]
    umlal v<pair62>.2d, v<window4>.2s, v15.s[0]
    umlal2 v<pair63>.2d, v<window4>.4s, v15.s[0]
    umlal v<pair62>.2d, v<window5>.2s, v15.s[1]
    umlal2 v<pair63>.2d, v<window5>.4s, v15.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair62>.2d, v<window6>.4s, v15.s[2]
    umlal v<pair63>.2d, v<window4>.2s, v15.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair62>.2d, v<window7>.4s, v15.s[3]
    umlal v<pair63>.2d, v<window5>.2s, v15.s[3]
    umlal v<pair62>.2d, v<window6>.2s, v16.s[0]
    umlal2 v<pair63>.2d, v<window6>.4s, v16.s[0]
    umlal v<pair62>.2d, v<window7>.2s, v16.s[1]
    umlal2 v<pair63>.2d, v<window7>.4s, v16.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair62>.2d, v<window8>.4s, v16.s[2]
    umlal v<pair63>.2d, v<window6>.2s, v16.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair62>.2d, v<window9>.4s, v16.s[3]
    umlal v<pair63>.2d, v<window7>.2s, v16.s[3]
    umlal v<pair62>.2d, v<window8>.2s, v17.s[0]
    umlal2 v<pair63>.2d, v<window8>.4s, v17.s[0]
    umlal v<pair62>.2d, v<window9>.2s, v17.s[1]
    umlal2 v<pair63>.2d, v<window9>.4s, v17.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair62>.2d, v<window10>.4s, v17.s[2]
    umlal v<pair63>.2d, v<window8>.2s, v17.s[2]
    ldr q<window11>, [x3, #512]
    umlal2 v<pair62>.2d, v<window11>.4s, v17.s[3]
    umlal v<pair63>.2d, v<window9>.2s, v17.s[3]
    umlal v<pair62>.2d, v<window10>.2s, v18.s[0]
    umlal2 v<pair63>.2d, v<window10>.4s, v18.s[0]
    umlal v<pair62>.2d, v<window11>.2s, v18.s[1]
    umlal2 v<pair63>.2d, v<window11>.4s, v18.s[1]
    umov x<coefficient>, v<pair62>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair62>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #432]
    lsr x6, x<digit_out>, #20
    umov x<coefficient>, v<pair63>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair63>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #440]
    lsr x5, x<digit_out>, #28
slothy_zone47_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone48_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair64>.2d, v<window0>.4s, v13.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair64>.2d, v<window1>.2s, v14.s[0]
    umlal v<pair64>.2d, v<window0>.2s, v14.s[1]
    umull2 v<pair65>.2d, v<window0>.4s, v14.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair64>.2d, v<window2>.4s, v14.s[2]
    umlal v<pair65>.2d, v<window1>.2s, v14.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair64>.2d, v<window3>.4s, v14.s[3]
    umlal v<pair65>.2d, v<window0>.2s, v14.s[3]
    umlal v<pair64>.2d, v<window2>.2s, v15.s[0]
    umlal2 v<pair65>.2d, v<window2>.4s, v15.s[0]
    umlal v<pair64>.2d, v<window3>.2s, v15.s[1]
    umlal2 v<pair65>.2d, v<window3>.4s, v15.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair64>.2d, v<window4>.4s, v15.s[2]
    umlal v<pair65>.2d, v<window2>.2s, v15.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair64>.2d, v<window5>.4s, v15.s[3]
    umlal v<pair65>.2d, v<window3>.2s, v15.s[3]
    umlal v<pair64>.2d, v<window4>.2s, v16.s[0]
    umlal2 v<pair65>.2d, v<window4>.4s, v16.s[0]
    umlal v<pair64>.2d, v<window5>.2s, v16.s[1]
    umlal2 v<pair65>.2d, v<window5>.4s, v16.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair64>.2d, v<window6>.4s, v16.s[2]
    umlal v<pair65>.2d, v<window4>.2s, v16.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair64>.2d, v<window7>.4s, v16.s[3]
    umlal v<pair65>.2d, v<window5>.2s, v16.s[3]
    umlal v<pair64>.2d, v<window6>.2s, v17.s[0]
    umlal2 v<pair65>.2d, v<window6>.4s, v17.s[0]
    umlal v<pair64>.2d, v<window7>.2s, v17.s[1]
    umlal2 v<pair65>.2d, v<window7>.4s, v17.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair64>.2d, v<window8>.4s, v17.s[2]
    umlal v<pair65>.2d, v<window6>.2s, v17.s[2]
    ldr q<window9>, [x3, #528]
    umlal2 v<pair64>.2d, v<window9>.4s, v17.s[3]
    umlal v<pair65>.2d, v<window7>.2s, v17.s[3]
    umlal v<pair64>.2d, v<window8>.2s, v18.s[0]
    umlal2 v<pair65>.2d, v<window8>.4s, v18.s[0]
    umlal v<pair64>.2d, v<window9>.2s, v18.s[1]
    umlal2 v<pair65>.2d, v<window9>.4s, v18.s[1]
    umov x<coefficient>, v<pair64>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair64>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair65>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #448]
    lsr x6, x<digit_out>, #8
    umov x<coefficient>, v<pair65>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
slothy_zone48_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone49_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair66>.2d, v<window0>.4s, v14.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair66>.2d, v<window1>.2s, v15.s[0]
    umlal v<pair66>.2d, v<window0>.2s, v15.s[1]
    umull2 v<pair67>.2d, v<window0>.4s, v15.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair66>.2d, v<window2>.4s, v15.s[2]
    umlal v<pair67>.2d, v<window1>.2s, v15.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair66>.2d, v<window3>.4s, v15.s[3]
    umlal v<pair67>.2d, v<window0>.2s, v15.s[3]
    umlal v<pair66>.2d, v<window2>.2s, v16.s[0]
    umlal2 v<pair67>.2d, v<window2>.4s, v16.s[0]
    umlal v<pair66>.2d, v<window3>.2s, v16.s[1]
    umlal2 v<pair67>.2d, v<window3>.4s, v16.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair66>.2d, v<window4>.4s, v16.s[2]
    umlal v<pair67>.2d, v<window2>.2s, v16.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair66>.2d, v<window5>.4s, v16.s[3]
    umlal v<pair67>.2d, v<window3>.2s, v16.s[3]
    umlal v<pair66>.2d, v<window4>.2s, v17.s[0]
    umlal2 v<pair67>.2d, v<window4>.4s, v17.s[0]
    umlal v<pair66>.2d, v<window5>.2s, v17.s[1]
    umlal2 v<pair67>.2d, v<window5>.4s, v17.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair66>.2d, v<window6>.4s, v17.s[2]
    umlal v<pair67>.2d, v<window4>.2s, v17.s[2]
    ldr q<window7>, [x3, #544]
    umlal2 v<pair66>.2d, v<window7>.4s, v17.s[3]
    umlal v<pair67>.2d, v<window5>.2s, v17.s[3]
    umlal v<pair66>.2d, v<window6>.2s, v18.s[0]
    umlal2 v<pair67>.2d, v<window6>.4s, v18.s[0]
    umlal v<pair66>.2d, v<window7>.2s, v18.s[1]
    umlal2 v<pair67>.2d, v<window7>.4s, v18.s[1]
    umov x<coefficient>, v<pair66>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #456]
    lsr x5, x<digit_out>, #16
    umov x<coefficient>, v<pair66>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    umov x<coefficient>, v<pair67>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #464]
    lsr x6, x<digit_out>, #24
    umov x<coefficient>, v<pair67>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
slothy_zone49_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone50_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair68>.2d, v<window0>.4s, v15.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair68>.2d, v<window1>.2s, v16.s[0]
    umlal v<pair68>.2d, v<window0>.2s, v16.s[1]
    umull2 v<pair69>.2d, v<window0>.4s, v16.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair68>.2d, v<window2>.4s, v16.s[2]
    umlal v<pair69>.2d, v<window1>.2s, v16.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair68>.2d, v<window3>.4s, v16.s[3]
    umlal v<pair69>.2d, v<window0>.2s, v16.s[3]
    umlal v<pair68>.2d, v<window2>.2s, v17.s[0]
    umlal2 v<pair69>.2d, v<window2>.4s, v17.s[0]
    umlal v<pair68>.2d, v<window3>.2s, v17.s[1]
    umlal2 v<pair69>.2d, v<window3>.4s, v17.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair68>.2d, v<window4>.4s, v17.s[2]
    umlal v<pair69>.2d, v<window2>.2s, v17.s[2]
    ldr q<window5>, [x3, #560]
    umlal2 v<pair68>.2d, v<window5>.4s, v17.s[3]
    umlal v<pair69>.2d, v<window3>.2s, v17.s[3]
    umlal v<pair68>.2d, v<window4>.2s, v18.s[0]
    umlal2 v<pair69>.2d, v<window4>.4s, v18.s[0]
    umlal v<pair68>.2d, v<window5>.2s, v18.s[1]
    umlal2 v<pair69>.2d, v<window5>.4s, v18.s[1]
    umov x<coefficient>, v<pair68>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    umov x<coefficient>, v<pair68>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #472]
    lsr x5, x<digit_out>, #4
    umov x<coefficient>, v<pair69>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    umov x<coefficient>, v<pair69>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #480]
    lsr x6, x<digit_out>, #12
slothy_zone50_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone51_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair70>.2d, v<window0>.4s, v16.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair70>.2d, v<window1>.2s, v17.s[0]
    umlal v<pair70>.2d, v<window0>.2s, v17.s[1]
    umull2 v<pair71>.2d, v<window0>.4s, v17.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair70>.2d, v<window2>.4s, v17.s[2]
    umlal v<pair71>.2d, v<window1>.2s, v17.s[2]
    ldr q<window3>, [x3, #576]
    umlal2 v<pair70>.2d, v<window3>.4s, v17.s[3]
    umlal v<pair71>.2d, v<window0>.2s, v17.s[3]
    umlal v<pair70>.2d, v<window2>.2s, v18.s[0]
    umlal2 v<pair71>.2d, v<window2>.4s, v18.s[0]
    umlal v<pair70>.2d, v<window3>.2s, v18.s[1]
    umlal2 v<pair71>.2d, v<window3>.4s, v18.s[1]
    umov x<coefficient>, v<pair70>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    umov x<coefficient>, v<pair70>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #488]
    lsr x5, x<digit_out>, #20
    umov x<coefficient>, v<pair71>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    umov x<coefficient>, v<pair71>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #496]
    lsr x6, x<digit_out>, #28
slothy_zone51_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone52_begin:
    ldr q<window0>, [x3, #592]
    umull2 v<pair72>.2d, v<window0>.4s, v17.s[3]
    ldr q<window1>, [x3, #288]
    umlal v<pair72>.2d, v<window1>.2s, v18.s[0]
    umlal v<pair72>.2d, v<window0>.2s, v18.s[1]
    umull2 v<pair73>.2d, v<window0>.4s, v18.s[1]
    umov x<coefficient>, v<pair72>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    umov x<coefficient>, v<pair72>.d[1]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    umov x<coefficient>, v<pair73>.d[0]
    add x4, x<coefficient>, x4, lsr #28
    orr x6, x6, x4, lsl #56
    str x6, [x0, #504]
slothy_zone52_end:
    add sp, sp, #608
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
