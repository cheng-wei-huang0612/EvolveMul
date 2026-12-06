// @id: mull_2048bits__4
// @tags: karatsuba, neon, radix28, coefficient-domain, fixed-workspace, fmov-pack
// @parent: mull_2048bits__3
// @note: Three 37-digit convolutions with signed differences and a single carry pass.
// @region-live-gprs: x3, x4, x5, x6
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9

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
    sub sp, sp, #2576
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
    movi v<packed9>.16b, #0
    ins v<packed9>.d[0], x<digit36>
    str q<packed9>, [x3, #144]
slothy_zone3_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone4_begin:
    ldr x<word0>, [x2, #0]
    ubfx x<digit0>, x<word0>, #0, #28
    ubfx x<digit1>, x<word0>, #28, #28
    orr x<pair0>, x<digit0>, x<digit1>, lsl #32
    ldr x<word1>, [x2, #8]
    extr x<digit2>, x<word1>, x<word0>, #56
    and x<digit2>, x<digit2>, #0xfffffff
    ubfx x<digit3>, x<word1>, #20, #28
    orr x<pair1>, x<digit2>, x<digit3>, lsl #32
    fmov d<packed0>, x<pair0>
    ins v<packed0>.d[1], x<pair1>
    str q<packed0>, [x3, #320]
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
    fmov d<packed1>, x<pair2>
    ins v<packed1>.d[1], x<pair3>
    str q<packed1>, [x3, #336]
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
    fmov d<packed2>, x<pair4>
    ins v<packed2>.d[1], x<pair5>
    str q<packed2>, [x3, #352]
slothy_zone4_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone5_begin:
    ldr x<word5>, [x2, #40]
    ubfx x<digit12>, x<word5>, #16, #28
    ldr x<word6>, [x2, #48]
    extr x<digit13>, x<word6>, x<word5>, #44
    and x<digit13>, x<digit13>, #0xfffffff
    orr x<pair6>, x<digit12>, x<digit13>, lsl #32
    ubfx x<digit14>, x<word6>, #8, #28
    ubfx x<digit15>, x<word6>, #36, #28
    orr x<pair7>, x<digit14>, x<digit15>, lsl #32
    fmov d<packed3>, x<pair6>
    ins v<packed3>.d[1], x<pair7>
    str q<packed3>, [x3, #368]
    ldr x<word7>, [x2, #56]
    ubfx x<digit16>, x<word7>, #0, #28
    ubfx x<digit17>, x<word7>, #28, #28
    orr x<pair8>, x<digit16>, x<digit17>, lsl #32
    ldr x<word8>, [x2, #64]
    extr x<digit18>, x<word8>, x<word7>, #56
    and x<digit18>, x<digit18>, #0xfffffff
    ubfx x<digit19>, x<word8>, #20, #28
    orr x<pair9>, x<digit18>, x<digit19>, lsl #32
    fmov d<packed4>, x<pair8>
    ins v<packed4>.d[1], x<pair9>
    str q<packed4>, [x3, #384]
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
    fmov d<packed5>, x<pair10>
    ins v<packed5>.d[1], x<pair11>
    str q<packed5>, [x3, #400]
slothy_zone5_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone6_begin:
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
    fmov d<packed6>, x<pair12>
    ins v<packed6>.d[1], x<pair13>
    str q<packed6>, [x3, #416]
    ubfx x<digit28>, x<word12>, #16, #28
    ldr x<word13>, [x2, #104]
    extr x<digit29>, x<word13>, x<word12>, #44
    and x<digit29>, x<digit29>, #0xfffffff
    orr x<pair14>, x<digit28>, x<digit29>, lsl #32
    ubfx x<digit30>, x<word13>, #8, #28
    ubfx x<digit31>, x<word13>, #36, #28
    orr x<pair15>, x<digit30>, x<digit31>, lsl #32
    fmov d<packed7>, x<pair14>
    ins v<packed7>.d[1], x<pair15>
    str q<packed7>, [x3, #432]
    ldr x<word14>, [x2, #112]
    ubfx x<digit32>, x<word14>, #0, #28
    ubfx x<digit33>, x<word14>, #28, #28
    orr x<pair16>, x<digit32>, x<digit33>, lsl #32
    ldr x<word15>, [x2, #120]
    extr x<digit34>, x<word15>, x<word14>, #56
    and x<digit34>, x<digit34>, #0xfffffff
    ubfx x<digit35>, x<word15>, #20, #28
    orr x<pair17>, x<digit34>, x<digit35>, lsl #32
    fmov d<packed8>, x<pair16>
    ins v<packed8>.d[1], x<pair17>
    str q<packed8>, [x3, #448]
slothy_zone6_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone7_begin:
    ldr x<word15>, [x2, #120]
    ldr x<word16>, [x2, #128]
    extr x<digit36>, x<word16>, x<word15>, #48
    and x<digit36>, x<digit36>, #0xfffffff
    movi v<packed9>.16b, #0
    ins v<packed9>.d[0], x<digit36>
    str q<packed9>, [x3, #464]
slothy_zone7_end:

    // Cache the packed B vector operand across coefficient slices.
slothy_zone8_begin:
    ldr q0, [x3, #320]
    ldr q1, [x3, #336]
    ldr q2, [x3, #352]
    ldr q3, [x3, #368]
    ldr q4, [x3, #384]
    ldr q5, [x3, #400]
    ldr q6, [x3, #416]
    ldr q7, [x3, #432]
    ldr q8, [x3, #448]
    ldr q9, [x3, #464]
slothy_zone8_end:

    // Store odd-aligned windows of the packed A coefficients.
slothy_zone9_begin:
    movi v<zero>.16b, #0
    ldr q<aligned0>, [x3, #0]
    ext v<odd>.16b, v<zero>.16b, v<aligned0>.16b, #12
    str q<odd>, [x3, #2416]
    ldr q<aligned1>, [x3, #16]
    ext v<odd>.16b, v<aligned0>.16b, v<aligned1>.16b, #12
    str q<odd>, [x3, #2432]
    ldr q<aligned2>, [x3, #32]
    ext v<odd>.16b, v<aligned1>.16b, v<aligned2>.16b, #12
    str q<odd>, [x3, #2448]
    ldr q<aligned3>, [x3, #48]
    ext v<odd>.16b, v<aligned2>.16b, v<aligned3>.16b, #12
    str q<odd>, [x3, #2464]
    ldr q<aligned4>, [x3, #64]
    ext v<odd>.16b, v<aligned3>.16b, v<aligned4>.16b, #12
    str q<odd>, [x3, #2480]
    ldr q<aligned5>, [x3, #80]
    ext v<odd>.16b, v<aligned4>.16b, v<aligned5>.16b, #12
    str q<odd>, [x3, #2496]
    ldr q<aligned6>, [x3, #96]
    ext v<odd>.16b, v<aligned5>.16b, v<aligned6>.16b, #12
    str q<odd>, [x3, #2512]
    ldr q<aligned7>, [x3, #112]
    ext v<odd>.16b, v<aligned6>.16b, v<aligned7>.16b, #12
    str q<odd>, [x3, #2528]
    ldr q<aligned8>, [x3, #128]
    ext v<odd>.16b, v<aligned7>.16b, v<aligned8>.16b, #12
    str q<odd>, [x3, #2544]
    ldr q<aligned9>, [x3, #144]
    ext v<odd>.16b, v<aligned8>.16b, v<aligned9>.16b, #12
    str q<odd>, [x3, #2560]
slothy_zone9_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone10_begin:
    ldr q<window0>, [x3, #0]
    umull v<pair0>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair1>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2416]
    umlal v<pair0>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair1>.2d, v<window1>.4s, v0.s[1]
    umlal v<pair1>.2d, v<window0>.2s, v0.s[2]
    umlal v<pair1>.2d, v<window1>.2s, v0.s[3]
    str q<pair0>, [x3, #640]
    str q<pair1>, [x3, #656]
slothy_zone10_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone11_begin:
    ldr q<window0>, [x3, #16]
    umull v<pair2>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair3>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2432]
    umlal v<pair2>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair3>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #0]
    umlal2 v<pair2>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair3>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2416]
    umlal2 v<pair2>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair3>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair2>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair3>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair2>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair3>.2d, v<window3>.4s, v1.s[1]
    umlal v<pair3>.2d, v<window2>.2s, v1.s[2]
    umlal v<pair3>.2d, v<window3>.2s, v1.s[3]
    str q<pair2>, [x3, #672]
    str q<pair3>, [x3, #688]
slothy_zone11_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone12_begin:
    ldr q<window0>, [x3, #32]
    umull v<pair4>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair5>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2448]
    umlal v<pair4>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair5>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #16]
    umlal2 v<pair4>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair5>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2432]
    umlal2 v<pair4>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair5>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair4>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair5>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair4>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair5>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #0]
    umlal2 v<pair4>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair5>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2416]
    umlal2 v<pair4>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair5>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair4>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair5>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair4>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair5>.2d, v<window5>.4s, v2.s[1]
    umlal v<pair5>.2d, v<window4>.2s, v2.s[2]
    umlal v<pair5>.2d, v<window5>.2s, v2.s[3]
    str q<pair4>, [x3, #704]
    str q<pair5>, [x3, #720]
slothy_zone12_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone13_begin:
    ldr q<window0>, [x3, #48]
    umull v<pair6>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair7>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2464]
    umlal v<pair6>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair7>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #32]
    umlal2 v<pair6>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair7>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2448]
    umlal2 v<pair6>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair7>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair6>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair7>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair6>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair7>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #16]
    umlal2 v<pair6>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair7>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2432]
    umlal2 v<pair6>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair7>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair6>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair7>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair6>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair7>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #0]
    umlal2 v<pair6>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair7>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2416]
    umlal2 v<pair6>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair7>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair6>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair7>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair6>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair7>.2d, v<window7>.4s, v3.s[1]
    umlal v<pair7>.2d, v<window6>.2s, v3.s[2]
    umlal v<pair7>.2d, v<window7>.2s, v3.s[3]
    str q<pair6>, [x3, #736]
    str q<pair7>, [x3, #752]
slothy_zone13_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone14_begin:
    ldr q<window0>, [x3, #64]
    umull v<pair8>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair9>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2480]
    umlal v<pair8>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair9>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #48]
    umlal2 v<pair8>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair9>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2464]
    umlal2 v<pair8>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair9>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair8>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair9>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair8>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair9>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #32]
    umlal2 v<pair8>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair9>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2448]
    umlal2 v<pair8>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair9>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair8>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair9>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair8>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair9>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #16]
    umlal2 v<pair8>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair9>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2432]
    umlal2 v<pair8>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair9>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair8>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair9>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair8>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair9>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #0]
    umlal2 v<pair8>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair9>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2416]
    umlal2 v<pair8>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair9>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair8>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair9>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair8>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair9>.2d, v<window9>.4s, v4.s[1]
    umlal v<pair9>.2d, v<window8>.2s, v4.s[2]
    umlal v<pair9>.2d, v<window9>.2s, v4.s[3]
    str q<pair8>, [x3, #768]
    str q<pair9>, [x3, #784]
slothy_zone14_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone15_begin:
    ldr q<window0>, [x3, #80]
    umull v<pair10>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair11>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2496]
    umlal v<pair10>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair11>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #64]
    umlal2 v<pair10>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair11>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2480]
    umlal2 v<pair10>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair11>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair10>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair11>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair10>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair11>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #48]
    umlal2 v<pair10>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair11>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2464]
    umlal2 v<pair10>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair11>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair10>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair11>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair10>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair11>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #32]
    umlal2 v<pair10>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair11>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2448]
    umlal2 v<pair10>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair11>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair10>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair11>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair10>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair11>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #16]
    umlal2 v<pair10>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair11>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2432]
    umlal2 v<pair10>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair11>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair10>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair11>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair10>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair11>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #0]
    umlal2 v<pair10>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair11>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2416]
    umlal2 v<pair10>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair11>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair10>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair11>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair10>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair11>.2d, v<window11>.4s, v5.s[1]
    umlal v<pair11>.2d, v<window10>.2s, v5.s[2]
    umlal v<pair11>.2d, v<window11>.2s, v5.s[3]
    str q<pair10>, [x3, #800]
    str q<pair11>, [x3, #816]
slothy_zone15_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone16_begin:
    ldr q<window0>, [x3, #96]
    umull v<pair12>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair13>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2512]
    umlal v<pair12>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair13>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #80]
    umlal2 v<pair12>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair13>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2496]
    umlal2 v<pair12>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair13>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair12>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair13>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair12>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair13>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #64]
    umlal2 v<pair12>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair13>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2480]
    umlal2 v<pair12>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair13>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair12>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair13>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair12>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair13>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #48]
    umlal2 v<pair12>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair13>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2464]
    umlal2 v<pair12>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair13>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair12>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair13>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair12>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair13>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #32]
    umlal2 v<pair12>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair13>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2448]
    umlal2 v<pair12>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair13>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair12>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair13>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair12>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair13>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #16]
    umlal2 v<pair12>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair13>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2432]
    umlal2 v<pair12>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair13>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair12>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair13>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair12>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair13>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #0]
    umlal2 v<pair12>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair13>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2416]
    umlal2 v<pair12>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair13>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair12>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair13>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair12>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair13>.2d, v<window13>.4s, v6.s[1]
    umlal v<pair13>.2d, v<window12>.2s, v6.s[2]
    umlal v<pair13>.2d, v<window13>.2s, v6.s[3]
    str q<pair12>, [x3, #832]
    str q<pair13>, [x3, #848]
slothy_zone16_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone17_begin:
    ldr q<window0>, [x3, #112]
    umull v<pair14>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair15>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2528]
    umlal v<pair14>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair15>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #96]
    umlal2 v<pair14>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair15>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2512]
    umlal2 v<pair14>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair15>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair14>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair15>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair14>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair15>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #80]
    umlal2 v<pair14>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair15>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2496]
    umlal2 v<pair14>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair15>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair14>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair15>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair14>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair15>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #64]
    umlal2 v<pair14>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair15>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2480]
    umlal2 v<pair14>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair15>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair14>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair15>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair14>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair15>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #48]
    umlal2 v<pair14>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair15>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2464]
    umlal2 v<pair14>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair15>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair14>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair15>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair14>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair15>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #32]
    umlal2 v<pair14>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair15>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2448]
    umlal2 v<pair14>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair15>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair14>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair15>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair14>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair15>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #16]
    umlal2 v<pair14>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair15>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2432]
    umlal2 v<pair14>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair15>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair14>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair15>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair14>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair15>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #0]
    umlal2 v<pair14>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair15>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2416]
    umlal2 v<pair14>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair15>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair14>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair15>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair14>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair15>.2d, v<window15>.4s, v7.s[1]
    umlal v<pair15>.2d, v<window14>.2s, v7.s[2]
    umlal v<pair15>.2d, v<window15>.2s, v7.s[3]
    str q<pair14>, [x3, #864]
    str q<pair15>, [x3, #880]
slothy_zone17_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone18_begin:
    ldr q<window0>, [x3, #128]
    umull v<pair16>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair17>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2544]
    umlal v<pair16>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair17>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #112]
    umlal2 v<pair16>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair17>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2528]
    umlal2 v<pair16>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair17>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair16>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair17>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair16>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair17>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #96]
    umlal2 v<pair16>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair17>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2512]
    umlal2 v<pair16>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair17>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair16>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair17>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair16>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair17>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #80]
    umlal2 v<pair16>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair17>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2496]
    umlal2 v<pair16>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair17>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair16>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair17>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair16>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair17>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #64]
    umlal2 v<pair16>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair17>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2480]
    umlal2 v<pair16>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair17>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair16>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair17>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair16>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair17>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #48]
    umlal2 v<pair16>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair17>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2464]
    umlal2 v<pair16>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair17>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair16>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair17>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair16>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair17>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #32]
    umlal2 v<pair16>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair17>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2448]
    umlal2 v<pair16>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair17>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair16>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair17>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair16>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair17>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #16]
    umlal2 v<pair16>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair17>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2432]
    umlal2 v<pair16>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair17>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair16>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair17>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair16>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair17>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #0]
    umlal2 v<pair16>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair17>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #2416]
    umlal2 v<pair16>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair17>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair16>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair17>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair16>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair17>.2d, v<window17>.4s, v8.s[1]
    umlal v<pair17>.2d, v<window16>.2s, v8.s[2]
    umlal v<pair17>.2d, v<window17>.2s, v8.s[3]
    str q<pair16>, [x3, #896]
    str q<pair17>, [x3, #912]
slothy_zone18_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone19_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair18>.2d, v<window0>.2s, v0.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair18>.2d, v<window1>.2s, v0.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair18>.2d, v<window2>.4s, v0.s[2]
    umull v<pair19>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair18>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair19>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair18>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair19>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair18>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair19>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair18>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair19>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair18>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair19>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair18>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair19>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair18>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair19>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair18>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair19>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair18>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair19>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair18>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair19>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair18>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair19>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #80]
    umlal2 v<pair18>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair19>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair18>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair19>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair18>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair19>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair18>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair19>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #64]
    umlal2 v<pair18>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair19>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair18>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair19>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair18>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair19>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair18>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair19>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #48]
    umlal2 v<pair18>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair19>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair18>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair19>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair18>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair19>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair18>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair19>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #32]
    umlal2 v<pair18>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair19>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2448]
    umlal2 v<pair18>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair19>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair18>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair19>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair18>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair19>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #16]
    umlal2 v<pair18>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair19>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #2432]
    umlal2 v<pair18>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair19>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair18>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair19>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair18>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair19>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #0]
    umlal2 v<pair18>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair19>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #2416]
    umlal2 v<pair18>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair19>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair18>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair19>.2d, v<window18>.4s, v9.s[0]
    str q<pair18>, [x3, #928]
    str q<pair19>, [x3, #944]
slothy_zone19_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone20_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair20>.2d, v<window0>.2s, v1.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair20>.2d, v<window1>.2s, v1.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair20>.2d, v<window2>.4s, v1.s[2]
    umull v<pair21>.2d, v<window0>.2s, v1.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair20>.2d, v<window3>.4s, v1.s[3]
    umlal v<pair21>.2d, v<window1>.2s, v1.s[3]
    umlal v<pair20>.2d, v<window2>.2s, v2.s[0]
    umlal2 v<pair21>.2d, v<window2>.4s, v2.s[0]
    umlal v<pair20>.2d, v<window3>.2s, v2.s[1]
    umlal2 v<pair21>.2d, v<window3>.4s, v2.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair20>.2d, v<window4>.4s, v2.s[2]
    umlal v<pair21>.2d, v<window2>.2s, v2.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair20>.2d, v<window5>.4s, v2.s[3]
    umlal v<pair21>.2d, v<window3>.2s, v2.s[3]
    umlal v<pair20>.2d, v<window4>.2s, v3.s[0]
    umlal2 v<pair21>.2d, v<window4>.4s, v3.s[0]
    umlal v<pair20>.2d, v<window5>.2s, v3.s[1]
    umlal2 v<pair21>.2d, v<window5>.4s, v3.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair20>.2d, v<window6>.4s, v3.s[2]
    umlal v<pair21>.2d, v<window4>.2s, v3.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair20>.2d, v<window7>.4s, v3.s[3]
    umlal v<pair21>.2d, v<window5>.2s, v3.s[3]
    umlal v<pair20>.2d, v<window6>.2s, v4.s[0]
    umlal2 v<pair21>.2d, v<window6>.4s, v4.s[0]
    umlal v<pair20>.2d, v<window7>.2s, v4.s[1]
    umlal2 v<pair21>.2d, v<window7>.4s, v4.s[1]
    ldr q<window8>, [x3, #80]
    umlal2 v<pair20>.2d, v<window8>.4s, v4.s[2]
    umlal v<pair21>.2d, v<window6>.2s, v4.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair20>.2d, v<window9>.4s, v4.s[3]
    umlal v<pair21>.2d, v<window7>.2s, v4.s[3]
    umlal v<pair20>.2d, v<window8>.2s, v5.s[0]
    umlal2 v<pair21>.2d, v<window8>.4s, v5.s[0]
    umlal v<pair20>.2d, v<window9>.2s, v5.s[1]
    umlal2 v<pair21>.2d, v<window9>.4s, v5.s[1]
    ldr q<window10>, [x3, #64]
    umlal2 v<pair20>.2d, v<window10>.4s, v5.s[2]
    umlal v<pair21>.2d, v<window8>.2s, v5.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair20>.2d, v<window11>.4s, v5.s[3]
    umlal v<pair21>.2d, v<window9>.2s, v5.s[3]
    umlal v<pair20>.2d, v<window10>.2s, v6.s[0]
    umlal2 v<pair21>.2d, v<window10>.4s, v6.s[0]
    umlal v<pair20>.2d, v<window11>.2s, v6.s[1]
    umlal2 v<pair21>.2d, v<window11>.4s, v6.s[1]
    ldr q<window12>, [x3, #48]
    umlal2 v<pair20>.2d, v<window12>.4s, v6.s[2]
    umlal v<pair21>.2d, v<window10>.2s, v6.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair20>.2d, v<window13>.4s, v6.s[3]
    umlal v<pair21>.2d, v<window11>.2s, v6.s[3]
    umlal v<pair20>.2d, v<window12>.2s, v7.s[0]
    umlal2 v<pair21>.2d, v<window12>.4s, v7.s[0]
    umlal v<pair20>.2d, v<window13>.2s, v7.s[1]
    umlal2 v<pair21>.2d, v<window13>.4s, v7.s[1]
    ldr q<window14>, [x3, #32]
    umlal2 v<pair20>.2d, v<window14>.4s, v7.s[2]
    umlal v<pair21>.2d, v<window12>.2s, v7.s[2]
    ldr q<window15>, [x3, #2448]
    umlal2 v<pair20>.2d, v<window15>.4s, v7.s[3]
    umlal v<pair21>.2d, v<window13>.2s, v7.s[3]
    umlal v<pair20>.2d, v<window14>.2s, v8.s[0]
    umlal2 v<pair21>.2d, v<window14>.4s, v8.s[0]
    umlal v<pair20>.2d, v<window15>.2s, v8.s[1]
    umlal2 v<pair21>.2d, v<window15>.4s, v8.s[1]
    ldr q<window16>, [x3, #16]
    umlal2 v<pair20>.2d, v<window16>.4s, v8.s[2]
    umlal v<pair21>.2d, v<window14>.2s, v8.s[2]
    ldr q<window17>, [x3, #2432]
    umlal2 v<pair20>.2d, v<window17>.4s, v8.s[3]
    umlal v<pair21>.2d, v<window15>.2s, v8.s[3]
    umlal v<pair20>.2d, v<window16>.2s, v9.s[0]
    umlal2 v<pair21>.2d, v<window16>.4s, v9.s[0]
    str q<pair20>, [x3, #960]
    str q<pair21>, [x3, #976]
slothy_zone20_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone21_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair22>.2d, v<window0>.2s, v2.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair22>.2d, v<window1>.2s, v2.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair22>.2d, v<window2>.4s, v2.s[2]
    umull v<pair23>.2d, v<window0>.2s, v2.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair22>.2d, v<window3>.4s, v2.s[3]
    umlal v<pair23>.2d, v<window1>.2s, v2.s[3]
    umlal v<pair22>.2d, v<window2>.2s, v3.s[0]
    umlal2 v<pair23>.2d, v<window2>.4s, v3.s[0]
    umlal v<pair22>.2d, v<window3>.2s, v3.s[1]
    umlal2 v<pair23>.2d, v<window3>.4s, v3.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair22>.2d, v<window4>.4s, v3.s[2]
    umlal v<pair23>.2d, v<window2>.2s, v3.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair22>.2d, v<window5>.4s, v3.s[3]
    umlal v<pair23>.2d, v<window3>.2s, v3.s[3]
    umlal v<pair22>.2d, v<window4>.2s, v4.s[0]
    umlal2 v<pair23>.2d, v<window4>.4s, v4.s[0]
    umlal v<pair22>.2d, v<window5>.2s, v4.s[1]
    umlal2 v<pair23>.2d, v<window5>.4s, v4.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair22>.2d, v<window6>.4s, v4.s[2]
    umlal v<pair23>.2d, v<window4>.2s, v4.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair22>.2d, v<window7>.4s, v4.s[3]
    umlal v<pair23>.2d, v<window5>.2s, v4.s[3]
    umlal v<pair22>.2d, v<window6>.2s, v5.s[0]
    umlal2 v<pair23>.2d, v<window6>.4s, v5.s[0]
    umlal v<pair22>.2d, v<window7>.2s, v5.s[1]
    umlal2 v<pair23>.2d, v<window7>.4s, v5.s[1]
    ldr q<window8>, [x3, #80]
    umlal2 v<pair22>.2d, v<window8>.4s, v5.s[2]
    umlal v<pair23>.2d, v<window6>.2s, v5.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair22>.2d, v<window9>.4s, v5.s[3]
    umlal v<pair23>.2d, v<window7>.2s, v5.s[3]
    umlal v<pair22>.2d, v<window8>.2s, v6.s[0]
    umlal2 v<pair23>.2d, v<window8>.4s, v6.s[0]
    umlal v<pair22>.2d, v<window9>.2s, v6.s[1]
    umlal2 v<pair23>.2d, v<window9>.4s, v6.s[1]
    ldr q<window10>, [x3, #64]
    umlal2 v<pair22>.2d, v<window10>.4s, v6.s[2]
    umlal v<pair23>.2d, v<window8>.2s, v6.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair22>.2d, v<window11>.4s, v6.s[3]
    umlal v<pair23>.2d, v<window9>.2s, v6.s[3]
    umlal v<pair22>.2d, v<window10>.2s, v7.s[0]
    umlal2 v<pair23>.2d, v<window10>.4s, v7.s[0]
    umlal v<pair22>.2d, v<window11>.2s, v7.s[1]
    umlal2 v<pair23>.2d, v<window11>.4s, v7.s[1]
    ldr q<window12>, [x3, #48]
    umlal2 v<pair22>.2d, v<window12>.4s, v7.s[2]
    umlal v<pair23>.2d, v<window10>.2s, v7.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair22>.2d, v<window13>.4s, v7.s[3]
    umlal v<pair23>.2d, v<window11>.2s, v7.s[3]
    umlal v<pair22>.2d, v<window12>.2s, v8.s[0]
    umlal2 v<pair23>.2d, v<window12>.4s, v8.s[0]
    umlal v<pair22>.2d, v<window13>.2s, v8.s[1]
    umlal2 v<pair23>.2d, v<window13>.4s, v8.s[1]
    ldr q<window14>, [x3, #32]
    umlal2 v<pair22>.2d, v<window14>.4s, v8.s[2]
    umlal v<pair23>.2d, v<window12>.2s, v8.s[2]
    ldr q<window15>, [x3, #2448]
    umlal2 v<pair22>.2d, v<window15>.4s, v8.s[3]
    umlal v<pair23>.2d, v<window13>.2s, v8.s[3]
    umlal v<pair22>.2d, v<window14>.2s, v9.s[0]
    umlal2 v<pair23>.2d, v<window14>.4s, v9.s[0]
    str q<pair22>, [x3, #992]
    str q<pair23>, [x3, #1008]
slothy_zone21_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone22_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair24>.2d, v<window0>.2s, v3.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair24>.2d, v<window1>.2s, v3.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair24>.2d, v<window2>.4s, v3.s[2]
    umull v<pair25>.2d, v<window0>.2s, v3.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair24>.2d, v<window3>.4s, v3.s[3]
    umlal v<pair25>.2d, v<window1>.2s, v3.s[3]
    umlal v<pair24>.2d, v<window2>.2s, v4.s[0]
    umlal2 v<pair25>.2d, v<window2>.4s, v4.s[0]
    umlal v<pair24>.2d, v<window3>.2s, v4.s[1]
    umlal2 v<pair25>.2d, v<window3>.4s, v4.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair24>.2d, v<window4>.4s, v4.s[2]
    umlal v<pair25>.2d, v<window2>.2s, v4.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair24>.2d, v<window5>.4s, v4.s[3]
    umlal v<pair25>.2d, v<window3>.2s, v4.s[3]
    umlal v<pair24>.2d, v<window4>.2s, v5.s[0]
    umlal2 v<pair25>.2d, v<window4>.4s, v5.s[0]
    umlal v<pair24>.2d, v<window5>.2s, v5.s[1]
    umlal2 v<pair25>.2d, v<window5>.4s, v5.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair24>.2d, v<window6>.4s, v5.s[2]
    umlal v<pair25>.2d, v<window4>.2s, v5.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair24>.2d, v<window7>.4s, v5.s[3]
    umlal v<pair25>.2d, v<window5>.2s, v5.s[3]
    umlal v<pair24>.2d, v<window6>.2s, v6.s[0]
    umlal2 v<pair25>.2d, v<window6>.4s, v6.s[0]
    umlal v<pair24>.2d, v<window7>.2s, v6.s[1]
    umlal2 v<pair25>.2d, v<window7>.4s, v6.s[1]
    ldr q<window8>, [x3, #80]
    umlal2 v<pair24>.2d, v<window8>.4s, v6.s[2]
    umlal v<pair25>.2d, v<window6>.2s, v6.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair24>.2d, v<window9>.4s, v6.s[3]
    umlal v<pair25>.2d, v<window7>.2s, v6.s[3]
    umlal v<pair24>.2d, v<window8>.2s, v7.s[0]
    umlal2 v<pair25>.2d, v<window8>.4s, v7.s[0]
    umlal v<pair24>.2d, v<window9>.2s, v7.s[1]
    umlal2 v<pair25>.2d, v<window9>.4s, v7.s[1]
    ldr q<window10>, [x3, #64]
    umlal2 v<pair24>.2d, v<window10>.4s, v7.s[2]
    umlal v<pair25>.2d, v<window8>.2s, v7.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair24>.2d, v<window11>.4s, v7.s[3]
    umlal v<pair25>.2d, v<window9>.2s, v7.s[3]
    umlal v<pair24>.2d, v<window10>.2s, v8.s[0]
    umlal2 v<pair25>.2d, v<window10>.4s, v8.s[0]
    umlal v<pair24>.2d, v<window11>.2s, v8.s[1]
    umlal2 v<pair25>.2d, v<window11>.4s, v8.s[1]
    ldr q<window12>, [x3, #48]
    umlal2 v<pair24>.2d, v<window12>.4s, v8.s[2]
    umlal v<pair25>.2d, v<window10>.2s, v8.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair24>.2d, v<window13>.4s, v8.s[3]
    umlal v<pair25>.2d, v<window11>.2s, v8.s[3]
    umlal v<pair24>.2d, v<window12>.2s, v9.s[0]
    umlal2 v<pair25>.2d, v<window12>.4s, v9.s[0]
    str q<pair24>, [x3, #1024]
    str q<pair25>, [x3, #1040]
slothy_zone22_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone23_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair26>.2d, v<window0>.2s, v4.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair26>.2d, v<window1>.2s, v4.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair26>.2d, v<window2>.4s, v4.s[2]
    umull v<pair27>.2d, v<window0>.2s, v4.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair26>.2d, v<window3>.4s, v4.s[3]
    umlal v<pair27>.2d, v<window1>.2s, v4.s[3]
    umlal v<pair26>.2d, v<window2>.2s, v5.s[0]
    umlal2 v<pair27>.2d, v<window2>.4s, v5.s[0]
    umlal v<pair26>.2d, v<window3>.2s, v5.s[1]
    umlal2 v<pair27>.2d, v<window3>.4s, v5.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair26>.2d, v<window4>.4s, v5.s[2]
    umlal v<pair27>.2d, v<window2>.2s, v5.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair26>.2d, v<window5>.4s, v5.s[3]
    umlal v<pair27>.2d, v<window3>.2s, v5.s[3]
    umlal v<pair26>.2d, v<window4>.2s, v6.s[0]
    umlal2 v<pair27>.2d, v<window4>.4s, v6.s[0]
    umlal v<pair26>.2d, v<window5>.2s, v6.s[1]
    umlal2 v<pair27>.2d, v<window5>.4s, v6.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair26>.2d, v<window6>.4s, v6.s[2]
    umlal v<pair27>.2d, v<window4>.2s, v6.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair26>.2d, v<window7>.4s, v6.s[3]
    umlal v<pair27>.2d, v<window5>.2s, v6.s[3]
    umlal v<pair26>.2d, v<window6>.2s, v7.s[0]
    umlal2 v<pair27>.2d, v<window6>.4s, v7.s[0]
    umlal v<pair26>.2d, v<window7>.2s, v7.s[1]
    umlal2 v<pair27>.2d, v<window7>.4s, v7.s[1]
    ldr q<window8>, [x3, #80]
    umlal2 v<pair26>.2d, v<window8>.4s, v7.s[2]
    umlal v<pair27>.2d, v<window6>.2s, v7.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair26>.2d, v<window9>.4s, v7.s[3]
    umlal v<pair27>.2d, v<window7>.2s, v7.s[3]
    umlal v<pair26>.2d, v<window8>.2s, v8.s[0]
    umlal2 v<pair27>.2d, v<window8>.4s, v8.s[0]
    umlal v<pair26>.2d, v<window9>.2s, v8.s[1]
    umlal2 v<pair27>.2d, v<window9>.4s, v8.s[1]
    ldr q<window10>, [x3, #64]
    umlal2 v<pair26>.2d, v<window10>.4s, v8.s[2]
    umlal v<pair27>.2d, v<window8>.2s, v8.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair26>.2d, v<window11>.4s, v8.s[3]
    umlal v<pair27>.2d, v<window9>.2s, v8.s[3]
    umlal v<pair26>.2d, v<window10>.2s, v9.s[0]
    umlal2 v<pair27>.2d, v<window10>.4s, v9.s[0]
    str q<pair26>, [x3, #1056]
    str q<pair27>, [x3, #1072]
slothy_zone23_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone24_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair28>.2d, v<window0>.2s, v5.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair28>.2d, v<window1>.2s, v5.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair28>.2d, v<window2>.4s, v5.s[2]
    umull v<pair29>.2d, v<window0>.2s, v5.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair28>.2d, v<window3>.4s, v5.s[3]
    umlal v<pair29>.2d, v<window1>.2s, v5.s[3]
    umlal v<pair28>.2d, v<window2>.2s, v6.s[0]
    umlal2 v<pair29>.2d, v<window2>.4s, v6.s[0]
    umlal v<pair28>.2d, v<window3>.2s, v6.s[1]
    umlal2 v<pair29>.2d, v<window3>.4s, v6.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair28>.2d, v<window4>.4s, v6.s[2]
    umlal v<pair29>.2d, v<window2>.2s, v6.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair28>.2d, v<window5>.4s, v6.s[3]
    umlal v<pair29>.2d, v<window3>.2s, v6.s[3]
    umlal v<pair28>.2d, v<window4>.2s, v7.s[0]
    umlal2 v<pair29>.2d, v<window4>.4s, v7.s[0]
    umlal v<pair28>.2d, v<window5>.2s, v7.s[1]
    umlal2 v<pair29>.2d, v<window5>.4s, v7.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair28>.2d, v<window6>.4s, v7.s[2]
    umlal v<pair29>.2d, v<window4>.2s, v7.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair28>.2d, v<window7>.4s, v7.s[3]
    umlal v<pair29>.2d, v<window5>.2s, v7.s[3]
    umlal v<pair28>.2d, v<window6>.2s, v8.s[0]
    umlal2 v<pair29>.2d, v<window6>.4s, v8.s[0]
    umlal v<pair28>.2d, v<window7>.2s, v8.s[1]
    umlal2 v<pair29>.2d, v<window7>.4s, v8.s[1]
    ldr q<window8>, [x3, #80]
    umlal2 v<pair28>.2d, v<window8>.4s, v8.s[2]
    umlal v<pair29>.2d, v<window6>.2s, v8.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair28>.2d, v<window9>.4s, v8.s[3]
    umlal v<pair29>.2d, v<window7>.2s, v8.s[3]
    umlal v<pair28>.2d, v<window8>.2s, v9.s[0]
    umlal2 v<pair29>.2d, v<window8>.4s, v9.s[0]
    str q<pair28>, [x3, #1088]
    str q<pair29>, [x3, #1104]
slothy_zone24_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone25_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair30>.2d, v<window0>.2s, v6.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair30>.2d, v<window1>.2s, v6.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair30>.2d, v<window2>.4s, v6.s[2]
    umull v<pair31>.2d, v<window0>.2s, v6.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair30>.2d, v<window3>.4s, v6.s[3]
    umlal v<pair31>.2d, v<window1>.2s, v6.s[3]
    umlal v<pair30>.2d, v<window2>.2s, v7.s[0]
    umlal2 v<pair31>.2d, v<window2>.4s, v7.s[0]
    umlal v<pair30>.2d, v<window3>.2s, v7.s[1]
    umlal2 v<pair31>.2d, v<window3>.4s, v7.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair30>.2d, v<window4>.4s, v7.s[2]
    umlal v<pair31>.2d, v<window2>.2s, v7.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair30>.2d, v<window5>.4s, v7.s[3]
    umlal v<pair31>.2d, v<window3>.2s, v7.s[3]
    umlal v<pair30>.2d, v<window4>.2s, v8.s[0]
    umlal2 v<pair31>.2d, v<window4>.4s, v8.s[0]
    umlal v<pair30>.2d, v<window5>.2s, v8.s[1]
    umlal2 v<pair31>.2d, v<window5>.4s, v8.s[1]
    ldr q<window6>, [x3, #96]
    umlal2 v<pair30>.2d, v<window6>.4s, v8.s[2]
    umlal v<pair31>.2d, v<window4>.2s, v8.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair30>.2d, v<window7>.4s, v8.s[3]
    umlal v<pair31>.2d, v<window5>.2s, v8.s[3]
    umlal v<pair30>.2d, v<window6>.2s, v9.s[0]
    umlal2 v<pair31>.2d, v<window6>.4s, v9.s[0]
    str q<pair30>, [x3, #1120]
    str q<pair31>, [x3, #1136]
slothy_zone25_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone26_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair32>.2d, v<window0>.2s, v7.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair32>.2d, v<window1>.2s, v7.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair32>.2d, v<window2>.4s, v7.s[2]
    umull v<pair33>.2d, v<window0>.2s, v7.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair32>.2d, v<window3>.4s, v7.s[3]
    umlal v<pair33>.2d, v<window1>.2s, v7.s[3]
    umlal v<pair32>.2d, v<window2>.2s, v8.s[0]
    umlal2 v<pair33>.2d, v<window2>.4s, v8.s[0]
    umlal v<pair32>.2d, v<window3>.2s, v8.s[1]
    umlal2 v<pair33>.2d, v<window3>.4s, v8.s[1]
    ldr q<window4>, [x3, #112]
    umlal2 v<pair32>.2d, v<window4>.4s, v8.s[2]
    umlal v<pair33>.2d, v<window2>.2s, v8.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair32>.2d, v<window5>.4s, v8.s[3]
    umlal v<pair33>.2d, v<window3>.2s, v8.s[3]
    umlal v<pair32>.2d, v<window4>.2s, v9.s[0]
    umlal2 v<pair33>.2d, v<window4>.4s, v9.s[0]
    str q<pair32>, [x3, #1152]
    str q<pair33>, [x3, #1168]
slothy_zone26_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone27_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair34>.2d, v<window0>.2s, v8.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair34>.2d, v<window1>.2s, v8.s[1]
    ldr q<window2>, [x3, #128]
    umlal2 v<pair34>.2d, v<window2>.4s, v8.s[2]
    umull v<pair35>.2d, v<window0>.2s, v8.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair34>.2d, v<window3>.4s, v8.s[3]
    umlal v<pair35>.2d, v<window1>.2s, v8.s[3]
    umlal v<pair34>.2d, v<window2>.2s, v9.s[0]
    umlal2 v<pair35>.2d, v<window2>.4s, v9.s[0]
    str q<pair34>, [x3, #1184]
    str q<pair35>, [x3, #1200]
slothy_zone27_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone28_begin:
    ldr q<window0>, [x3, #144]
    umull v<pair36>.2d, v<window0>.2s, v9.s[0]
    str q<pair36>, [x3, #1216]
slothy_zone28_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone29_begin:
    ldr x<word16>, [x1, #128]
    ubfx x<digit0>, x<word16>, #12, #28
    ldr x<word17>, [x1, #136]
    extr x<digit1>, x<word17>, x<word16>, #40
    and x<digit1>, x<digit1>, #0xfffffff
    orr x<pair0>, x<digit0>, x<digit1>, lsl #32
    ubfx x<digit2>, x<word17>, #4, #28
    ubfx x<digit3>, x<word17>, #32, #28
    orr x<pair1>, x<digit2>, x<digit3>, lsl #32
    fmov d<packed0>, x<pair0>
    ins v<packed0>.d[1], x<pair1>
    str q<packed0>, [x3, #160]
    ldr x<word18>, [x1, #144]
    extr x<digit4>, x<word18>, x<word17>, #60
    and x<digit4>, x<digit4>, #0xfffffff
    ubfx x<digit5>, x<word18>, #24, #28
    orr x<pair2>, x<digit4>, x<digit5>, lsl #32
    ldr x<word19>, [x1, #152]
    extr x<digit6>, x<word19>, x<word18>, #52
    and x<digit6>, x<digit6>, #0xfffffff
    ubfx x<digit7>, x<word19>, #16, #28
    orr x<pair3>, x<digit6>, x<digit7>, lsl #32
    fmov d<packed1>, x<pair2>
    ins v<packed1>.d[1], x<pair3>
    str q<packed1>, [x3, #176]
    ldr x<word20>, [x1, #160]
    extr x<digit8>, x<word20>, x<word19>, #44
    and x<digit8>, x<digit8>, #0xfffffff
    ubfx x<digit9>, x<word20>, #8, #28
    orr x<pair4>, x<digit8>, x<digit9>, lsl #32
    ubfx x<digit10>, x<word20>, #36, #28
    ldr x<word21>, [x1, #168]
    ubfx x<digit11>, x<word21>, #0, #28
    orr x<pair5>, x<digit10>, x<digit11>, lsl #32
    fmov d<packed2>, x<pair4>
    ins v<packed2>.d[1], x<pair5>
    str q<packed2>, [x3, #192]
slothy_zone29_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone30_begin:
    ldr x<word21>, [x1, #168]
    ubfx x<digit12>, x<word21>, #28, #28
    ldr x<word22>, [x1, #176]
    extr x<digit13>, x<word22>, x<word21>, #56
    and x<digit13>, x<digit13>, #0xfffffff
    orr x<pair6>, x<digit12>, x<digit13>, lsl #32
    ubfx x<digit14>, x<word22>, #20, #28
    ldr x<word23>, [x1, #184]
    extr x<digit15>, x<word23>, x<word22>, #48
    and x<digit15>, x<digit15>, #0xfffffff
    orr x<pair7>, x<digit14>, x<digit15>, lsl #32
    fmov d<packed3>, x<pair6>
    ins v<packed3>.d[1], x<pair7>
    str q<packed3>, [x3, #208]
    ubfx x<digit16>, x<word23>, #12, #28
    ldr x<word24>, [x1, #192]
    extr x<digit17>, x<word24>, x<word23>, #40
    and x<digit17>, x<digit17>, #0xfffffff
    orr x<pair8>, x<digit16>, x<digit17>, lsl #32
    ubfx x<digit18>, x<word24>, #4, #28
    ubfx x<digit19>, x<word24>, #32, #28
    orr x<pair9>, x<digit18>, x<digit19>, lsl #32
    fmov d<packed4>, x<pair8>
    ins v<packed4>.d[1], x<pair9>
    str q<packed4>, [x3, #224]
    ldr x<word25>, [x1, #200]
    extr x<digit20>, x<word25>, x<word24>, #60
    and x<digit20>, x<digit20>, #0xfffffff
    ubfx x<digit21>, x<word25>, #24, #28
    orr x<pair10>, x<digit20>, x<digit21>, lsl #32
    ldr x<word26>, [x1, #208]
    extr x<digit22>, x<word26>, x<word25>, #52
    and x<digit22>, x<digit22>, #0xfffffff
    ubfx x<digit23>, x<word26>, #16, #28
    orr x<pair11>, x<digit22>, x<digit23>, lsl #32
    fmov d<packed5>, x<pair10>
    ins v<packed5>.d[1], x<pair11>
    str q<packed5>, [x3, #240]
slothy_zone30_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone31_begin:
    ldr x<word26>, [x1, #208]
    ldr x<word27>, [x1, #216]
    extr x<digit24>, x<word27>, x<word26>, #44
    and x<digit24>, x<digit24>, #0xfffffff
    ubfx x<digit25>, x<word27>, #8, #28
    orr x<pair12>, x<digit24>, x<digit25>, lsl #32
    ubfx x<digit26>, x<word27>, #36, #28
    ldr x<word28>, [x1, #224]
    ubfx x<digit27>, x<word28>, #0, #28
    orr x<pair13>, x<digit26>, x<digit27>, lsl #32
    fmov d<packed6>, x<pair12>
    ins v<packed6>.d[1], x<pair13>
    str q<packed6>, [x3, #256]
    ubfx x<digit28>, x<word28>, #28, #28
    ldr x<word29>, [x1, #232]
    extr x<digit29>, x<word29>, x<word28>, #56
    and x<digit29>, x<digit29>, #0xfffffff
    orr x<pair14>, x<digit28>, x<digit29>, lsl #32
    ubfx x<digit30>, x<word29>, #20, #28
    ldr x<word30>, [x1, #240]
    extr x<digit31>, x<word30>, x<word29>, #48
    and x<digit31>, x<digit31>, #0xfffffff
    orr x<pair15>, x<digit30>, x<digit31>, lsl #32
    fmov d<packed7>, x<pair14>
    ins v<packed7>.d[1], x<pair15>
    str q<packed7>, [x3, #272]
    ubfx x<digit32>, x<word30>, #12, #28
    ldr x<word31>, [x1, #248]
    extr x<digit33>, x<word31>, x<word30>, #40
    and x<digit33>, x<digit33>, #0xfffffff
    orr x<pair16>, x<digit32>, x<digit33>, lsl #32
    ubfx x<digit34>, x<word31>, #4, #28
    ubfx x<digit35>, x<word31>, #32, #28
    orr x<pair17>, x<digit34>, x<digit35>, lsl #32
    fmov d<packed8>, x<pair16>
    ins v<packed8>.d[1], x<pair17>
    str q<packed8>, [x3, #288]
slothy_zone31_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone32_begin:
    ldr x<word31>, [x1, #248]
    ubfx x<digit36>, x<word31>, #60, #4
    movi v<packed9>.16b, #0
    ins v<packed9>.d[0], x<digit36>
    str q<packed9>, [x3, #304]
slothy_zone32_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone33_begin:
    ldr x<word16>, [x2, #128]
    ubfx x<digit0>, x<word16>, #12, #28
    ldr x<word17>, [x2, #136]
    extr x<digit1>, x<word17>, x<word16>, #40
    and x<digit1>, x<digit1>, #0xfffffff
    orr x<pair0>, x<digit0>, x<digit1>, lsl #32
    ubfx x<digit2>, x<word17>, #4, #28
    ubfx x<digit3>, x<word17>, #32, #28
    orr x<pair1>, x<digit2>, x<digit3>, lsl #32
    fmov d<packed0>, x<pair0>
    ins v<packed0>.d[1], x<pair1>
    str q<packed0>, [x3, #480]
    ldr x<word18>, [x2, #144]
    extr x<digit4>, x<word18>, x<word17>, #60
    and x<digit4>, x<digit4>, #0xfffffff
    ubfx x<digit5>, x<word18>, #24, #28
    orr x<pair2>, x<digit4>, x<digit5>, lsl #32
    ldr x<word19>, [x2, #152]
    extr x<digit6>, x<word19>, x<word18>, #52
    and x<digit6>, x<digit6>, #0xfffffff
    ubfx x<digit7>, x<word19>, #16, #28
    orr x<pair3>, x<digit6>, x<digit7>, lsl #32
    fmov d<packed1>, x<pair2>
    ins v<packed1>.d[1], x<pair3>
    str q<packed1>, [x3, #496]
    ldr x<word20>, [x2, #160]
    extr x<digit8>, x<word20>, x<word19>, #44
    and x<digit8>, x<digit8>, #0xfffffff
    ubfx x<digit9>, x<word20>, #8, #28
    orr x<pair4>, x<digit8>, x<digit9>, lsl #32
    ubfx x<digit10>, x<word20>, #36, #28
    ldr x<word21>, [x2, #168]
    ubfx x<digit11>, x<word21>, #0, #28
    orr x<pair5>, x<digit10>, x<digit11>, lsl #32
    fmov d<packed2>, x<pair4>
    ins v<packed2>.d[1], x<pair5>
    str q<packed2>, [x3, #512]
slothy_zone33_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone34_begin:
    ldr x<word21>, [x2, #168]
    ubfx x<digit12>, x<word21>, #28, #28
    ldr x<word22>, [x2, #176]
    extr x<digit13>, x<word22>, x<word21>, #56
    and x<digit13>, x<digit13>, #0xfffffff
    orr x<pair6>, x<digit12>, x<digit13>, lsl #32
    ubfx x<digit14>, x<word22>, #20, #28
    ldr x<word23>, [x2, #184]
    extr x<digit15>, x<word23>, x<word22>, #48
    and x<digit15>, x<digit15>, #0xfffffff
    orr x<pair7>, x<digit14>, x<digit15>, lsl #32
    fmov d<packed3>, x<pair6>
    ins v<packed3>.d[1], x<pair7>
    str q<packed3>, [x3, #528]
    ubfx x<digit16>, x<word23>, #12, #28
    ldr x<word24>, [x2, #192]
    extr x<digit17>, x<word24>, x<word23>, #40
    and x<digit17>, x<digit17>, #0xfffffff
    orr x<pair8>, x<digit16>, x<digit17>, lsl #32
    ubfx x<digit18>, x<word24>, #4, #28
    ubfx x<digit19>, x<word24>, #32, #28
    orr x<pair9>, x<digit18>, x<digit19>, lsl #32
    fmov d<packed4>, x<pair8>
    ins v<packed4>.d[1], x<pair9>
    str q<packed4>, [x3, #544]
    ldr x<word25>, [x2, #200]
    extr x<digit20>, x<word25>, x<word24>, #60
    and x<digit20>, x<digit20>, #0xfffffff
    ubfx x<digit21>, x<word25>, #24, #28
    orr x<pair10>, x<digit20>, x<digit21>, lsl #32
    ldr x<word26>, [x2, #208]
    extr x<digit22>, x<word26>, x<word25>, #52
    and x<digit22>, x<digit22>, #0xfffffff
    ubfx x<digit23>, x<word26>, #16, #28
    orr x<pair11>, x<digit22>, x<digit23>, lsl #32
    fmov d<packed5>, x<pair10>
    ins v<packed5>.d[1], x<pair11>
    str q<packed5>, [x3, #560]
slothy_zone34_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone35_begin:
    ldr x<word26>, [x2, #208]
    ldr x<word27>, [x2, #216]
    extr x<digit24>, x<word27>, x<word26>, #44
    and x<digit24>, x<digit24>, #0xfffffff
    ubfx x<digit25>, x<word27>, #8, #28
    orr x<pair12>, x<digit24>, x<digit25>, lsl #32
    ubfx x<digit26>, x<word27>, #36, #28
    ldr x<word28>, [x2, #224]
    ubfx x<digit27>, x<word28>, #0, #28
    orr x<pair13>, x<digit26>, x<digit27>, lsl #32
    fmov d<packed6>, x<pair12>
    ins v<packed6>.d[1], x<pair13>
    str q<packed6>, [x3, #576]
    ubfx x<digit28>, x<word28>, #28, #28
    ldr x<word29>, [x2, #232]
    extr x<digit29>, x<word29>, x<word28>, #56
    and x<digit29>, x<digit29>, #0xfffffff
    orr x<pair14>, x<digit28>, x<digit29>, lsl #32
    ubfx x<digit30>, x<word29>, #20, #28
    ldr x<word30>, [x2, #240]
    extr x<digit31>, x<word30>, x<word29>, #48
    and x<digit31>, x<digit31>, #0xfffffff
    orr x<pair15>, x<digit30>, x<digit31>, lsl #32
    fmov d<packed7>, x<pair14>
    ins v<packed7>.d[1], x<pair15>
    str q<packed7>, [x3, #592]
    ubfx x<digit32>, x<word30>, #12, #28
    ldr x<word31>, [x2, #248]
    extr x<digit33>, x<word31>, x<word30>, #40
    and x<digit33>, x<digit33>, #0xfffffff
    orr x<pair16>, x<digit32>, x<digit33>, lsl #32
    ubfx x<digit34>, x<word31>, #4, #28
    ubfx x<digit35>, x<word31>, #32, #28
    orr x<pair17>, x<digit34>, x<digit35>, lsl #32
    fmov d<packed8>, x<pair16>
    ins v<packed8>.d[1], x<pair17>
    str q<packed8>, [x3, #608]
slothy_zone35_end:

    // Pack a fixed slice of 28-bit operand digits.
slothy_zone36_begin:
    ldr x<word31>, [x2, #248]
    ubfx x<digit36>, x<word31>, #60, #4
    movi v<packed9>.16b, #0
    ins v<packed9>.d[0], x<digit36>
    str q<packed9>, [x3, #624]
slothy_zone36_end:

    // Cache the packed B vector operand across coefficient slices.
slothy_zone37_begin:
    ldr q0, [x3, #480]
    ldr q1, [x3, #496]
    ldr q2, [x3, #512]
    ldr q3, [x3, #528]
    ldr q4, [x3, #544]
    ldr q5, [x3, #560]
    ldr q6, [x3, #576]
    ldr q7, [x3, #592]
    ldr q8, [x3, #608]
    ldr q9, [x3, #624]
slothy_zone37_end:

    // Store odd-aligned windows of the packed A coefficients.
slothy_zone38_begin:
    movi v<zero>.16b, #0
    ldr q<aligned0>, [x3, #160]
    ext v<odd>.16b, v<zero>.16b, v<aligned0>.16b, #12
    str q<odd>, [x3, #2416]
    ldr q<aligned1>, [x3, #176]
    ext v<odd>.16b, v<aligned0>.16b, v<aligned1>.16b, #12
    str q<odd>, [x3, #2432]
    ldr q<aligned2>, [x3, #192]
    ext v<odd>.16b, v<aligned1>.16b, v<aligned2>.16b, #12
    str q<odd>, [x3, #2448]
    ldr q<aligned3>, [x3, #208]
    ext v<odd>.16b, v<aligned2>.16b, v<aligned3>.16b, #12
    str q<odd>, [x3, #2464]
    ldr q<aligned4>, [x3, #224]
    ext v<odd>.16b, v<aligned3>.16b, v<aligned4>.16b, #12
    str q<odd>, [x3, #2480]
    ldr q<aligned5>, [x3, #240]
    ext v<odd>.16b, v<aligned4>.16b, v<aligned5>.16b, #12
    str q<odd>, [x3, #2496]
    ldr q<aligned6>, [x3, #256]
    ext v<odd>.16b, v<aligned5>.16b, v<aligned6>.16b, #12
    str q<odd>, [x3, #2512]
    ldr q<aligned7>, [x3, #272]
    ext v<odd>.16b, v<aligned6>.16b, v<aligned7>.16b, #12
    str q<odd>, [x3, #2528]
    ldr q<aligned8>, [x3, #288]
    ext v<odd>.16b, v<aligned7>.16b, v<aligned8>.16b, #12
    str q<odd>, [x3, #2544]
    ldr q<aligned9>, [x3, #304]
    ext v<odd>.16b, v<aligned8>.16b, v<aligned9>.16b, #12
    str q<odd>, [x3, #2560]
slothy_zone38_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone39_begin:
    ldr q<window0>, [x3, #160]
    umull v<pair0>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair1>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2416]
    umlal v<pair0>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair1>.2d, v<window1>.4s, v0.s[1]
    umlal v<pair1>.2d, v<window0>.2s, v0.s[2]
    umlal v<pair1>.2d, v<window1>.2s, v0.s[3]
    str q<pair0>, [x3, #1232]
    str q<pair1>, [x3, #1248]
slothy_zone39_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone40_begin:
    ldr q<window0>, [x3, #176]
    umull v<pair2>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair3>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2432]
    umlal v<pair2>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair3>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #160]
    umlal2 v<pair2>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair3>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2416]
    umlal2 v<pair2>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair3>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair2>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair3>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair2>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair3>.2d, v<window3>.4s, v1.s[1]
    umlal v<pair3>.2d, v<window2>.2s, v1.s[2]
    umlal v<pair3>.2d, v<window3>.2s, v1.s[3]
    str q<pair2>, [x3, #1264]
    str q<pair3>, [x3, #1280]
slothy_zone40_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone41_begin:
    ldr q<window0>, [x3, #192]
    umull v<pair4>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair5>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2448]
    umlal v<pair4>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair5>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #176]
    umlal2 v<pair4>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair5>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2432]
    umlal2 v<pair4>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair5>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair4>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair5>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair4>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair5>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #160]
    umlal2 v<pair4>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair5>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2416]
    umlal2 v<pair4>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair5>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair4>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair5>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair4>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair5>.2d, v<window5>.4s, v2.s[1]
    umlal v<pair5>.2d, v<window4>.2s, v2.s[2]
    umlal v<pair5>.2d, v<window5>.2s, v2.s[3]
    str q<pair4>, [x3, #1296]
    str q<pair5>, [x3, #1312]
slothy_zone41_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone42_begin:
    ldr q<window0>, [x3, #208]
    umull v<pair6>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair7>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2464]
    umlal v<pair6>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair7>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #192]
    umlal2 v<pair6>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair7>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2448]
    umlal2 v<pair6>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair7>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair6>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair7>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair6>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair7>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #176]
    umlal2 v<pair6>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair7>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2432]
    umlal2 v<pair6>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair7>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair6>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair7>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair6>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair7>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #160]
    umlal2 v<pair6>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair7>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2416]
    umlal2 v<pair6>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair7>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair6>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair7>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair6>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair7>.2d, v<window7>.4s, v3.s[1]
    umlal v<pair7>.2d, v<window6>.2s, v3.s[2]
    umlal v<pair7>.2d, v<window7>.2s, v3.s[3]
    str q<pair6>, [x3, #1328]
    str q<pair7>, [x3, #1344]
slothy_zone42_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone43_begin:
    ldr q<window0>, [x3, #224]
    umull v<pair8>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair9>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2480]
    umlal v<pair8>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair9>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #208]
    umlal2 v<pair8>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair9>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2464]
    umlal2 v<pair8>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair9>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair8>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair9>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair8>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair9>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #192]
    umlal2 v<pair8>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair9>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2448]
    umlal2 v<pair8>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair9>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair8>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair9>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair8>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair9>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #176]
    umlal2 v<pair8>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair9>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2432]
    umlal2 v<pair8>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair9>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair8>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair9>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair8>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair9>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #160]
    umlal2 v<pair8>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair9>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2416]
    umlal2 v<pair8>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair9>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair8>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair9>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair8>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair9>.2d, v<window9>.4s, v4.s[1]
    umlal v<pair9>.2d, v<window8>.2s, v4.s[2]
    umlal v<pair9>.2d, v<window9>.2s, v4.s[3]
    str q<pair8>, [x3, #1360]
    str q<pair9>, [x3, #1376]
slothy_zone43_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone44_begin:
    ldr q<window0>, [x3, #240]
    umull v<pair10>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair11>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2496]
    umlal v<pair10>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair11>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #224]
    umlal2 v<pair10>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair11>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2480]
    umlal2 v<pair10>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair11>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair10>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair11>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair10>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair11>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #208]
    umlal2 v<pair10>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair11>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2464]
    umlal2 v<pair10>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair11>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair10>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair11>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair10>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair11>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #192]
    umlal2 v<pair10>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair11>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2448]
    umlal2 v<pair10>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair11>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair10>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair11>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair10>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair11>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #176]
    umlal2 v<pair10>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair11>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2432]
    umlal2 v<pair10>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair11>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair10>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair11>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair10>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair11>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #160]
    umlal2 v<pair10>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair11>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2416]
    umlal2 v<pair10>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair11>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair10>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair11>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair10>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair11>.2d, v<window11>.4s, v5.s[1]
    umlal v<pair11>.2d, v<window10>.2s, v5.s[2]
    umlal v<pair11>.2d, v<window11>.2s, v5.s[3]
    str q<pair10>, [x3, #1392]
    str q<pair11>, [x3, #1408]
slothy_zone44_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone45_begin:
    ldr q<window0>, [x3, #256]
    umull v<pair12>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair13>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2512]
    umlal v<pair12>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair13>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #240]
    umlal2 v<pair12>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair13>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2496]
    umlal2 v<pair12>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair13>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair12>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair13>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair12>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair13>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #224]
    umlal2 v<pair12>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair13>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2480]
    umlal2 v<pair12>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair13>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair12>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair13>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair12>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair13>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #208]
    umlal2 v<pair12>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair13>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2464]
    umlal2 v<pair12>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair13>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair12>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair13>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair12>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair13>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #192]
    umlal2 v<pair12>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair13>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2448]
    umlal2 v<pair12>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair13>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair12>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair13>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair12>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair13>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #176]
    umlal2 v<pair12>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair13>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2432]
    umlal2 v<pair12>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair13>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair12>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair13>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair12>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair13>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #160]
    umlal2 v<pair12>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair13>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2416]
    umlal2 v<pair12>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair13>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair12>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair13>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair12>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair13>.2d, v<window13>.4s, v6.s[1]
    umlal v<pair13>.2d, v<window12>.2s, v6.s[2]
    umlal v<pair13>.2d, v<window13>.2s, v6.s[3]
    str q<pair12>, [x3, #1424]
    str q<pair13>, [x3, #1440]
slothy_zone45_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone46_begin:
    ldr q<window0>, [x3, #272]
    umull v<pair14>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair15>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2528]
    umlal v<pair14>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair15>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #256]
    umlal2 v<pair14>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair15>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2512]
    umlal2 v<pair14>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair15>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair14>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair15>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair14>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair15>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #240]
    umlal2 v<pair14>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair15>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2496]
    umlal2 v<pair14>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair15>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair14>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair15>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair14>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair15>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #224]
    umlal2 v<pair14>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair15>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2480]
    umlal2 v<pair14>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair15>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair14>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair15>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair14>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair15>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #208]
    umlal2 v<pair14>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair15>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2464]
    umlal2 v<pair14>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair15>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair14>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair15>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair14>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair15>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #192]
    umlal2 v<pair14>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair15>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2448]
    umlal2 v<pair14>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair15>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair14>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair15>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair14>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair15>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #176]
    umlal2 v<pair14>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair15>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2432]
    umlal2 v<pair14>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair15>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair14>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair15>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair14>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair15>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #160]
    umlal2 v<pair14>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair15>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2416]
    umlal2 v<pair14>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair15>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair14>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair15>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair14>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair15>.2d, v<window15>.4s, v7.s[1]
    umlal v<pair15>.2d, v<window14>.2s, v7.s[2]
    umlal v<pair15>.2d, v<window15>.2s, v7.s[3]
    str q<pair14>, [x3, #1456]
    str q<pair15>, [x3, #1472]
slothy_zone46_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone47_begin:
    ldr q<window0>, [x3, #288]
    umull v<pair16>.2d, v<window0>.2s, v0.s[0]
    umull2 v<pair17>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2544]
    umlal v<pair16>.2d, v<window1>.2s, v0.s[1]
    umlal2 v<pair17>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #272]
    umlal2 v<pair16>.2d, v<window2>.4s, v0.s[2]
    umlal v<pair17>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2528]
    umlal2 v<pair16>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair17>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair16>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair17>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair16>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair17>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #256]
    umlal2 v<pair16>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair17>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2512]
    umlal2 v<pair16>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair17>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair16>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair17>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair16>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair17>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #240]
    umlal2 v<pair16>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair17>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2496]
    umlal2 v<pair16>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair17>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair16>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair17>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair16>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair17>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #224]
    umlal2 v<pair16>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair17>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2480]
    umlal2 v<pair16>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair17>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair16>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair17>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair16>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair17>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #208]
    umlal2 v<pair16>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair17>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2464]
    umlal2 v<pair16>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair17>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair16>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair17>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair16>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair17>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #192]
    umlal2 v<pair16>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair17>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2448]
    umlal2 v<pair16>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair17>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair16>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair17>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair16>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair17>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #176]
    umlal2 v<pair16>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair17>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2432]
    umlal2 v<pair16>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair17>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair16>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair17>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair16>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair17>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #160]
    umlal2 v<pair16>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair17>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #2416]
    umlal2 v<pair16>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair17>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair16>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair17>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair16>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair17>.2d, v<window17>.4s, v8.s[1]
    umlal v<pair17>.2d, v<window16>.2s, v8.s[2]
    umlal v<pair17>.2d, v<window17>.2s, v8.s[3]
    str q<pair16>, [x3, #1488]
    str q<pair17>, [x3, #1504]
slothy_zone47_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone48_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair18>.2d, v<window0>.2s, v0.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair18>.2d, v<window1>.2s, v0.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair18>.2d, v<window2>.4s, v0.s[2]
    umull v<pair19>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair18>.2d, v<window3>.4s, v0.s[3]
    umlal v<pair19>.2d, v<window1>.2s, v0.s[3]
    umlal v<pair18>.2d, v<window2>.2s, v1.s[0]
    umlal2 v<pair19>.2d, v<window2>.4s, v1.s[0]
    umlal v<pair18>.2d, v<window3>.2s, v1.s[1]
    umlal2 v<pair19>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair18>.2d, v<window4>.4s, v1.s[2]
    umlal v<pair19>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair18>.2d, v<window5>.4s, v1.s[3]
    umlal v<pair19>.2d, v<window3>.2s, v1.s[3]
    umlal v<pair18>.2d, v<window4>.2s, v2.s[0]
    umlal2 v<pair19>.2d, v<window4>.4s, v2.s[0]
    umlal v<pair18>.2d, v<window5>.2s, v2.s[1]
    umlal2 v<pair19>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #256]
    umlal2 v<pair18>.2d, v<window6>.4s, v2.s[2]
    umlal v<pair19>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair18>.2d, v<window7>.4s, v2.s[3]
    umlal v<pair19>.2d, v<window5>.2s, v2.s[3]
    umlal v<pair18>.2d, v<window6>.2s, v3.s[0]
    umlal2 v<pair19>.2d, v<window6>.4s, v3.s[0]
    umlal v<pair18>.2d, v<window7>.2s, v3.s[1]
    umlal2 v<pair19>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #240]
    umlal2 v<pair18>.2d, v<window8>.4s, v3.s[2]
    umlal v<pair19>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair18>.2d, v<window9>.4s, v3.s[3]
    umlal v<pair19>.2d, v<window7>.2s, v3.s[3]
    umlal v<pair18>.2d, v<window8>.2s, v4.s[0]
    umlal2 v<pair19>.2d, v<window8>.4s, v4.s[0]
    umlal v<pair18>.2d, v<window9>.2s, v4.s[1]
    umlal2 v<pair19>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #224]
    umlal2 v<pair18>.2d, v<window10>.4s, v4.s[2]
    umlal v<pair19>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair18>.2d, v<window11>.4s, v4.s[3]
    umlal v<pair19>.2d, v<window9>.2s, v4.s[3]
    umlal v<pair18>.2d, v<window10>.2s, v5.s[0]
    umlal2 v<pair19>.2d, v<window10>.4s, v5.s[0]
    umlal v<pair18>.2d, v<window11>.2s, v5.s[1]
    umlal2 v<pair19>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #208]
    umlal2 v<pair18>.2d, v<window12>.4s, v5.s[2]
    umlal v<pair19>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair18>.2d, v<window13>.4s, v5.s[3]
    umlal v<pair19>.2d, v<window11>.2s, v5.s[3]
    umlal v<pair18>.2d, v<window12>.2s, v6.s[0]
    umlal2 v<pair19>.2d, v<window12>.4s, v6.s[0]
    umlal v<pair18>.2d, v<window13>.2s, v6.s[1]
    umlal2 v<pair19>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #192]
    umlal2 v<pair18>.2d, v<window14>.4s, v6.s[2]
    umlal v<pair19>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2448]
    umlal2 v<pair18>.2d, v<window15>.4s, v6.s[3]
    umlal v<pair19>.2d, v<window13>.2s, v6.s[3]
    umlal v<pair18>.2d, v<window14>.2s, v7.s[0]
    umlal2 v<pair19>.2d, v<window14>.4s, v7.s[0]
    umlal v<pair18>.2d, v<window15>.2s, v7.s[1]
    umlal2 v<pair19>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #176]
    umlal2 v<pair18>.2d, v<window16>.4s, v7.s[2]
    umlal v<pair19>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #2432]
    umlal2 v<pair18>.2d, v<window17>.4s, v7.s[3]
    umlal v<pair19>.2d, v<window15>.2s, v7.s[3]
    umlal v<pair18>.2d, v<window16>.2s, v8.s[0]
    umlal2 v<pair19>.2d, v<window16>.4s, v8.s[0]
    umlal v<pair18>.2d, v<window17>.2s, v8.s[1]
    umlal2 v<pair19>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #160]
    umlal2 v<pair18>.2d, v<window18>.4s, v8.s[2]
    umlal v<pair19>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #2416]
    umlal2 v<pair18>.2d, v<window19>.4s, v8.s[3]
    umlal v<pair19>.2d, v<window17>.2s, v8.s[3]
    umlal v<pair18>.2d, v<window18>.2s, v9.s[0]
    umlal2 v<pair19>.2d, v<window18>.4s, v9.s[0]
    str q<pair18>, [x3, #1520]
    str q<pair19>, [x3, #1536]
slothy_zone48_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone49_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair20>.2d, v<window0>.2s, v1.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair20>.2d, v<window1>.2s, v1.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair20>.2d, v<window2>.4s, v1.s[2]
    umull v<pair21>.2d, v<window0>.2s, v1.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair20>.2d, v<window3>.4s, v1.s[3]
    umlal v<pair21>.2d, v<window1>.2s, v1.s[3]
    umlal v<pair20>.2d, v<window2>.2s, v2.s[0]
    umlal2 v<pair21>.2d, v<window2>.4s, v2.s[0]
    umlal v<pair20>.2d, v<window3>.2s, v2.s[1]
    umlal2 v<pair21>.2d, v<window3>.4s, v2.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair20>.2d, v<window4>.4s, v2.s[2]
    umlal v<pair21>.2d, v<window2>.2s, v2.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair20>.2d, v<window5>.4s, v2.s[3]
    umlal v<pair21>.2d, v<window3>.2s, v2.s[3]
    umlal v<pair20>.2d, v<window4>.2s, v3.s[0]
    umlal2 v<pair21>.2d, v<window4>.4s, v3.s[0]
    umlal v<pair20>.2d, v<window5>.2s, v3.s[1]
    umlal2 v<pair21>.2d, v<window5>.4s, v3.s[1]
    ldr q<window6>, [x3, #256]
    umlal2 v<pair20>.2d, v<window6>.4s, v3.s[2]
    umlal v<pair21>.2d, v<window4>.2s, v3.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair20>.2d, v<window7>.4s, v3.s[3]
    umlal v<pair21>.2d, v<window5>.2s, v3.s[3]
    umlal v<pair20>.2d, v<window6>.2s, v4.s[0]
    umlal2 v<pair21>.2d, v<window6>.4s, v4.s[0]
    umlal v<pair20>.2d, v<window7>.2s, v4.s[1]
    umlal2 v<pair21>.2d, v<window7>.4s, v4.s[1]
    ldr q<window8>, [x3, #240]
    umlal2 v<pair20>.2d, v<window8>.4s, v4.s[2]
    umlal v<pair21>.2d, v<window6>.2s, v4.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair20>.2d, v<window9>.4s, v4.s[3]
    umlal v<pair21>.2d, v<window7>.2s, v4.s[3]
    umlal v<pair20>.2d, v<window8>.2s, v5.s[0]
    umlal2 v<pair21>.2d, v<window8>.4s, v5.s[0]
    umlal v<pair20>.2d, v<window9>.2s, v5.s[1]
    umlal2 v<pair21>.2d, v<window9>.4s, v5.s[1]
    ldr q<window10>, [x3, #224]
    umlal2 v<pair20>.2d, v<window10>.4s, v5.s[2]
    umlal v<pair21>.2d, v<window8>.2s, v5.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair20>.2d, v<window11>.4s, v5.s[3]
    umlal v<pair21>.2d, v<window9>.2s, v5.s[3]
    umlal v<pair20>.2d, v<window10>.2s, v6.s[0]
    umlal2 v<pair21>.2d, v<window10>.4s, v6.s[0]
    umlal v<pair20>.2d, v<window11>.2s, v6.s[1]
    umlal2 v<pair21>.2d, v<window11>.4s, v6.s[1]
    ldr q<window12>, [x3, #208]
    umlal2 v<pair20>.2d, v<window12>.4s, v6.s[2]
    umlal v<pair21>.2d, v<window10>.2s, v6.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair20>.2d, v<window13>.4s, v6.s[3]
    umlal v<pair21>.2d, v<window11>.2s, v6.s[3]
    umlal v<pair20>.2d, v<window12>.2s, v7.s[0]
    umlal2 v<pair21>.2d, v<window12>.4s, v7.s[0]
    umlal v<pair20>.2d, v<window13>.2s, v7.s[1]
    umlal2 v<pair21>.2d, v<window13>.4s, v7.s[1]
    ldr q<window14>, [x3, #192]
    umlal2 v<pair20>.2d, v<window14>.4s, v7.s[2]
    umlal v<pair21>.2d, v<window12>.2s, v7.s[2]
    ldr q<window15>, [x3, #2448]
    umlal2 v<pair20>.2d, v<window15>.4s, v7.s[3]
    umlal v<pair21>.2d, v<window13>.2s, v7.s[3]
    umlal v<pair20>.2d, v<window14>.2s, v8.s[0]
    umlal2 v<pair21>.2d, v<window14>.4s, v8.s[0]
    umlal v<pair20>.2d, v<window15>.2s, v8.s[1]
    umlal2 v<pair21>.2d, v<window15>.4s, v8.s[1]
    ldr q<window16>, [x3, #176]
    umlal2 v<pair20>.2d, v<window16>.4s, v8.s[2]
    umlal v<pair21>.2d, v<window14>.2s, v8.s[2]
    ldr q<window17>, [x3, #2432]
    umlal2 v<pair20>.2d, v<window17>.4s, v8.s[3]
    umlal v<pair21>.2d, v<window15>.2s, v8.s[3]
    umlal v<pair20>.2d, v<window16>.2s, v9.s[0]
    umlal2 v<pair21>.2d, v<window16>.4s, v9.s[0]
    str q<pair20>, [x3, #1552]
    str q<pair21>, [x3, #1568]
slothy_zone49_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone50_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair22>.2d, v<window0>.2s, v2.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair22>.2d, v<window1>.2s, v2.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair22>.2d, v<window2>.4s, v2.s[2]
    umull v<pair23>.2d, v<window0>.2s, v2.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair22>.2d, v<window3>.4s, v2.s[3]
    umlal v<pair23>.2d, v<window1>.2s, v2.s[3]
    umlal v<pair22>.2d, v<window2>.2s, v3.s[0]
    umlal2 v<pair23>.2d, v<window2>.4s, v3.s[0]
    umlal v<pair22>.2d, v<window3>.2s, v3.s[1]
    umlal2 v<pair23>.2d, v<window3>.4s, v3.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair22>.2d, v<window4>.4s, v3.s[2]
    umlal v<pair23>.2d, v<window2>.2s, v3.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair22>.2d, v<window5>.4s, v3.s[3]
    umlal v<pair23>.2d, v<window3>.2s, v3.s[3]
    umlal v<pair22>.2d, v<window4>.2s, v4.s[0]
    umlal2 v<pair23>.2d, v<window4>.4s, v4.s[0]
    umlal v<pair22>.2d, v<window5>.2s, v4.s[1]
    umlal2 v<pair23>.2d, v<window5>.4s, v4.s[1]
    ldr q<window6>, [x3, #256]
    umlal2 v<pair22>.2d, v<window6>.4s, v4.s[2]
    umlal v<pair23>.2d, v<window4>.2s, v4.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair22>.2d, v<window7>.4s, v4.s[3]
    umlal v<pair23>.2d, v<window5>.2s, v4.s[3]
    umlal v<pair22>.2d, v<window6>.2s, v5.s[0]
    umlal2 v<pair23>.2d, v<window6>.4s, v5.s[0]
    umlal v<pair22>.2d, v<window7>.2s, v5.s[1]
    umlal2 v<pair23>.2d, v<window7>.4s, v5.s[1]
    ldr q<window8>, [x3, #240]
    umlal2 v<pair22>.2d, v<window8>.4s, v5.s[2]
    umlal v<pair23>.2d, v<window6>.2s, v5.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair22>.2d, v<window9>.4s, v5.s[3]
    umlal v<pair23>.2d, v<window7>.2s, v5.s[3]
    umlal v<pair22>.2d, v<window8>.2s, v6.s[0]
    umlal2 v<pair23>.2d, v<window8>.4s, v6.s[0]
    umlal v<pair22>.2d, v<window9>.2s, v6.s[1]
    umlal2 v<pair23>.2d, v<window9>.4s, v6.s[1]
    ldr q<window10>, [x3, #224]
    umlal2 v<pair22>.2d, v<window10>.4s, v6.s[2]
    umlal v<pair23>.2d, v<window8>.2s, v6.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair22>.2d, v<window11>.4s, v6.s[3]
    umlal v<pair23>.2d, v<window9>.2s, v6.s[3]
    umlal v<pair22>.2d, v<window10>.2s, v7.s[0]
    umlal2 v<pair23>.2d, v<window10>.4s, v7.s[0]
    umlal v<pair22>.2d, v<window11>.2s, v7.s[1]
    umlal2 v<pair23>.2d, v<window11>.4s, v7.s[1]
    ldr q<window12>, [x3, #208]
    umlal2 v<pair22>.2d, v<window12>.4s, v7.s[2]
    umlal v<pair23>.2d, v<window10>.2s, v7.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair22>.2d, v<window13>.4s, v7.s[3]
    umlal v<pair23>.2d, v<window11>.2s, v7.s[3]
    umlal v<pair22>.2d, v<window12>.2s, v8.s[0]
    umlal2 v<pair23>.2d, v<window12>.4s, v8.s[0]
    umlal v<pair22>.2d, v<window13>.2s, v8.s[1]
    umlal2 v<pair23>.2d, v<window13>.4s, v8.s[1]
    ldr q<window14>, [x3, #192]
    umlal2 v<pair22>.2d, v<window14>.4s, v8.s[2]
    umlal v<pair23>.2d, v<window12>.2s, v8.s[2]
    ldr q<window15>, [x3, #2448]
    umlal2 v<pair22>.2d, v<window15>.4s, v8.s[3]
    umlal v<pair23>.2d, v<window13>.2s, v8.s[3]
    umlal v<pair22>.2d, v<window14>.2s, v9.s[0]
    umlal2 v<pair23>.2d, v<window14>.4s, v9.s[0]
    str q<pair22>, [x3, #1584]
    str q<pair23>, [x3, #1600]
slothy_zone50_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone51_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair24>.2d, v<window0>.2s, v3.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair24>.2d, v<window1>.2s, v3.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair24>.2d, v<window2>.4s, v3.s[2]
    umull v<pair25>.2d, v<window0>.2s, v3.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair24>.2d, v<window3>.4s, v3.s[3]
    umlal v<pair25>.2d, v<window1>.2s, v3.s[3]
    umlal v<pair24>.2d, v<window2>.2s, v4.s[0]
    umlal2 v<pair25>.2d, v<window2>.4s, v4.s[0]
    umlal v<pair24>.2d, v<window3>.2s, v4.s[1]
    umlal2 v<pair25>.2d, v<window3>.4s, v4.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair24>.2d, v<window4>.4s, v4.s[2]
    umlal v<pair25>.2d, v<window2>.2s, v4.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair24>.2d, v<window5>.4s, v4.s[3]
    umlal v<pair25>.2d, v<window3>.2s, v4.s[3]
    umlal v<pair24>.2d, v<window4>.2s, v5.s[0]
    umlal2 v<pair25>.2d, v<window4>.4s, v5.s[0]
    umlal v<pair24>.2d, v<window5>.2s, v5.s[1]
    umlal2 v<pair25>.2d, v<window5>.4s, v5.s[1]
    ldr q<window6>, [x3, #256]
    umlal2 v<pair24>.2d, v<window6>.4s, v5.s[2]
    umlal v<pair25>.2d, v<window4>.2s, v5.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair24>.2d, v<window7>.4s, v5.s[3]
    umlal v<pair25>.2d, v<window5>.2s, v5.s[3]
    umlal v<pair24>.2d, v<window6>.2s, v6.s[0]
    umlal2 v<pair25>.2d, v<window6>.4s, v6.s[0]
    umlal v<pair24>.2d, v<window7>.2s, v6.s[1]
    umlal2 v<pair25>.2d, v<window7>.4s, v6.s[1]
    ldr q<window8>, [x3, #240]
    umlal2 v<pair24>.2d, v<window8>.4s, v6.s[2]
    umlal v<pair25>.2d, v<window6>.2s, v6.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair24>.2d, v<window9>.4s, v6.s[3]
    umlal v<pair25>.2d, v<window7>.2s, v6.s[3]
    umlal v<pair24>.2d, v<window8>.2s, v7.s[0]
    umlal2 v<pair25>.2d, v<window8>.4s, v7.s[0]
    umlal v<pair24>.2d, v<window9>.2s, v7.s[1]
    umlal2 v<pair25>.2d, v<window9>.4s, v7.s[1]
    ldr q<window10>, [x3, #224]
    umlal2 v<pair24>.2d, v<window10>.4s, v7.s[2]
    umlal v<pair25>.2d, v<window8>.2s, v7.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair24>.2d, v<window11>.4s, v7.s[3]
    umlal v<pair25>.2d, v<window9>.2s, v7.s[3]
    umlal v<pair24>.2d, v<window10>.2s, v8.s[0]
    umlal2 v<pair25>.2d, v<window10>.4s, v8.s[0]
    umlal v<pair24>.2d, v<window11>.2s, v8.s[1]
    umlal2 v<pair25>.2d, v<window11>.4s, v8.s[1]
    ldr q<window12>, [x3, #208]
    umlal2 v<pair24>.2d, v<window12>.4s, v8.s[2]
    umlal v<pair25>.2d, v<window10>.2s, v8.s[2]
    ldr q<window13>, [x3, #2464]
    umlal2 v<pair24>.2d, v<window13>.4s, v8.s[3]
    umlal v<pair25>.2d, v<window11>.2s, v8.s[3]
    umlal v<pair24>.2d, v<window12>.2s, v9.s[0]
    umlal2 v<pair25>.2d, v<window12>.4s, v9.s[0]
    str q<pair24>, [x3, #1616]
    str q<pair25>, [x3, #1632]
slothy_zone51_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone52_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair26>.2d, v<window0>.2s, v4.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair26>.2d, v<window1>.2s, v4.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair26>.2d, v<window2>.4s, v4.s[2]
    umull v<pair27>.2d, v<window0>.2s, v4.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair26>.2d, v<window3>.4s, v4.s[3]
    umlal v<pair27>.2d, v<window1>.2s, v4.s[3]
    umlal v<pair26>.2d, v<window2>.2s, v5.s[0]
    umlal2 v<pair27>.2d, v<window2>.4s, v5.s[0]
    umlal v<pair26>.2d, v<window3>.2s, v5.s[1]
    umlal2 v<pair27>.2d, v<window3>.4s, v5.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair26>.2d, v<window4>.4s, v5.s[2]
    umlal v<pair27>.2d, v<window2>.2s, v5.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair26>.2d, v<window5>.4s, v5.s[3]
    umlal v<pair27>.2d, v<window3>.2s, v5.s[3]
    umlal v<pair26>.2d, v<window4>.2s, v6.s[0]
    umlal2 v<pair27>.2d, v<window4>.4s, v6.s[0]
    umlal v<pair26>.2d, v<window5>.2s, v6.s[1]
    umlal2 v<pair27>.2d, v<window5>.4s, v6.s[1]
    ldr q<window6>, [x3, #256]
    umlal2 v<pair26>.2d, v<window6>.4s, v6.s[2]
    umlal v<pair27>.2d, v<window4>.2s, v6.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair26>.2d, v<window7>.4s, v6.s[3]
    umlal v<pair27>.2d, v<window5>.2s, v6.s[3]
    umlal v<pair26>.2d, v<window6>.2s, v7.s[0]
    umlal2 v<pair27>.2d, v<window6>.4s, v7.s[0]
    umlal v<pair26>.2d, v<window7>.2s, v7.s[1]
    umlal2 v<pair27>.2d, v<window7>.4s, v7.s[1]
    ldr q<window8>, [x3, #240]
    umlal2 v<pair26>.2d, v<window8>.4s, v7.s[2]
    umlal v<pair27>.2d, v<window6>.2s, v7.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair26>.2d, v<window9>.4s, v7.s[3]
    umlal v<pair27>.2d, v<window7>.2s, v7.s[3]
    umlal v<pair26>.2d, v<window8>.2s, v8.s[0]
    umlal2 v<pair27>.2d, v<window8>.4s, v8.s[0]
    umlal v<pair26>.2d, v<window9>.2s, v8.s[1]
    umlal2 v<pair27>.2d, v<window9>.4s, v8.s[1]
    ldr q<window10>, [x3, #224]
    umlal2 v<pair26>.2d, v<window10>.4s, v8.s[2]
    umlal v<pair27>.2d, v<window8>.2s, v8.s[2]
    ldr q<window11>, [x3, #2480]
    umlal2 v<pair26>.2d, v<window11>.4s, v8.s[3]
    umlal v<pair27>.2d, v<window9>.2s, v8.s[3]
    umlal v<pair26>.2d, v<window10>.2s, v9.s[0]
    umlal2 v<pair27>.2d, v<window10>.4s, v9.s[0]
    str q<pair26>, [x3, #1648]
    str q<pair27>, [x3, #1664]
slothy_zone52_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone53_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair28>.2d, v<window0>.2s, v5.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair28>.2d, v<window1>.2s, v5.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair28>.2d, v<window2>.4s, v5.s[2]
    umull v<pair29>.2d, v<window0>.2s, v5.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair28>.2d, v<window3>.4s, v5.s[3]
    umlal v<pair29>.2d, v<window1>.2s, v5.s[3]
    umlal v<pair28>.2d, v<window2>.2s, v6.s[0]
    umlal2 v<pair29>.2d, v<window2>.4s, v6.s[0]
    umlal v<pair28>.2d, v<window3>.2s, v6.s[1]
    umlal2 v<pair29>.2d, v<window3>.4s, v6.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair28>.2d, v<window4>.4s, v6.s[2]
    umlal v<pair29>.2d, v<window2>.2s, v6.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair28>.2d, v<window5>.4s, v6.s[3]
    umlal v<pair29>.2d, v<window3>.2s, v6.s[3]
    umlal v<pair28>.2d, v<window4>.2s, v7.s[0]
    umlal2 v<pair29>.2d, v<window4>.4s, v7.s[0]
    umlal v<pair28>.2d, v<window5>.2s, v7.s[1]
    umlal2 v<pair29>.2d, v<window5>.4s, v7.s[1]
    ldr q<window6>, [x3, #256]
    umlal2 v<pair28>.2d, v<window6>.4s, v7.s[2]
    umlal v<pair29>.2d, v<window4>.2s, v7.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair28>.2d, v<window7>.4s, v7.s[3]
    umlal v<pair29>.2d, v<window5>.2s, v7.s[3]
    umlal v<pair28>.2d, v<window6>.2s, v8.s[0]
    umlal2 v<pair29>.2d, v<window6>.4s, v8.s[0]
    umlal v<pair28>.2d, v<window7>.2s, v8.s[1]
    umlal2 v<pair29>.2d, v<window7>.4s, v8.s[1]
    ldr q<window8>, [x3, #240]
    umlal2 v<pair28>.2d, v<window8>.4s, v8.s[2]
    umlal v<pair29>.2d, v<window6>.2s, v8.s[2]
    ldr q<window9>, [x3, #2496]
    umlal2 v<pair28>.2d, v<window9>.4s, v8.s[3]
    umlal v<pair29>.2d, v<window7>.2s, v8.s[3]
    umlal v<pair28>.2d, v<window8>.2s, v9.s[0]
    umlal2 v<pair29>.2d, v<window8>.4s, v9.s[0]
    str q<pair28>, [x3, #1680]
    str q<pair29>, [x3, #1696]
slothy_zone53_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone54_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair30>.2d, v<window0>.2s, v6.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair30>.2d, v<window1>.2s, v6.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair30>.2d, v<window2>.4s, v6.s[2]
    umull v<pair31>.2d, v<window0>.2s, v6.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair30>.2d, v<window3>.4s, v6.s[3]
    umlal v<pair31>.2d, v<window1>.2s, v6.s[3]
    umlal v<pair30>.2d, v<window2>.2s, v7.s[0]
    umlal2 v<pair31>.2d, v<window2>.4s, v7.s[0]
    umlal v<pair30>.2d, v<window3>.2s, v7.s[1]
    umlal2 v<pair31>.2d, v<window3>.4s, v7.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair30>.2d, v<window4>.4s, v7.s[2]
    umlal v<pair31>.2d, v<window2>.2s, v7.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair30>.2d, v<window5>.4s, v7.s[3]
    umlal v<pair31>.2d, v<window3>.2s, v7.s[3]
    umlal v<pair30>.2d, v<window4>.2s, v8.s[0]
    umlal2 v<pair31>.2d, v<window4>.4s, v8.s[0]
    umlal v<pair30>.2d, v<window5>.2s, v8.s[1]
    umlal2 v<pair31>.2d, v<window5>.4s, v8.s[1]
    ldr q<window6>, [x3, #256]
    umlal2 v<pair30>.2d, v<window6>.4s, v8.s[2]
    umlal v<pair31>.2d, v<window4>.2s, v8.s[2]
    ldr q<window7>, [x3, #2512]
    umlal2 v<pair30>.2d, v<window7>.4s, v8.s[3]
    umlal v<pair31>.2d, v<window5>.2s, v8.s[3]
    umlal v<pair30>.2d, v<window6>.2s, v9.s[0]
    umlal2 v<pair31>.2d, v<window6>.4s, v9.s[0]
    str q<pair30>, [x3, #1712]
    str q<pair31>, [x3, #1728]
slothy_zone54_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone55_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair32>.2d, v<window0>.2s, v7.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair32>.2d, v<window1>.2s, v7.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair32>.2d, v<window2>.4s, v7.s[2]
    umull v<pair33>.2d, v<window0>.2s, v7.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair32>.2d, v<window3>.4s, v7.s[3]
    umlal v<pair33>.2d, v<window1>.2s, v7.s[3]
    umlal v<pair32>.2d, v<window2>.2s, v8.s[0]
    umlal2 v<pair33>.2d, v<window2>.4s, v8.s[0]
    umlal v<pair32>.2d, v<window3>.2s, v8.s[1]
    umlal2 v<pair33>.2d, v<window3>.4s, v8.s[1]
    ldr q<window4>, [x3, #272]
    umlal2 v<pair32>.2d, v<window4>.4s, v8.s[2]
    umlal v<pair33>.2d, v<window2>.2s, v8.s[2]
    ldr q<window5>, [x3, #2528]
    umlal2 v<pair32>.2d, v<window5>.4s, v8.s[3]
    umlal v<pair33>.2d, v<window3>.2s, v8.s[3]
    umlal v<pair32>.2d, v<window4>.2s, v9.s[0]
    umlal2 v<pair33>.2d, v<window4>.4s, v9.s[0]
    str q<pair32>, [x3, #1744]
    str q<pair33>, [x3, #1760]
slothy_zone55_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone56_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair34>.2d, v<window0>.2s, v8.s[0]
    ldr q<window1>, [x3, #2560]
    umlal v<pair34>.2d, v<window1>.2s, v8.s[1]
    ldr q<window2>, [x3, #288]
    umlal2 v<pair34>.2d, v<window2>.4s, v8.s[2]
    umull v<pair35>.2d, v<window0>.2s, v8.s[2]
    ldr q<window3>, [x3, #2544]
    umlal2 v<pair34>.2d, v<window3>.4s, v8.s[3]
    umlal v<pair35>.2d, v<window1>.2s, v8.s[3]
    umlal v<pair34>.2d, v<window2>.2s, v9.s[0]
    umlal2 v<pair35>.2d, v<window2>.4s, v9.s[0]
    str q<pair34>, [x3, #1776]
    str q<pair35>, [x3, #1792]
slothy_zone56_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone57_begin:
    ldr q<window0>, [x3, #304]
    umull v<pair36>.2d, v<window0>.2s, v9.s[0]
    str q<pair36>, [x3, #1808]
slothy_zone57_end:

    // Keep the per-digit signed difference in the reused high array.
slothy_zone58_begin:
    ldr q<low>, [x3, #0]
    ldr q<high>, [x3, #160]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #160]
    ldr q<low>, [x3, #16]
    ldr q<high>, [x3, #176]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #176]
    ldr q<low>, [x3, #32]
    ldr q<high>, [x3, #192]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #192]
    ldr q<low>, [x3, #48]
    ldr q<high>, [x3, #208]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #208]
    ldr q<low>, [x3, #64]
    ldr q<high>, [x3, #224]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #224]
    ldr q<low>, [x3, #80]
    ldr q<high>, [x3, #240]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #240]
    ldr q<low>, [x3, #96]
    ldr q<high>, [x3, #256]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #256]
    ldr q<low>, [x3, #112]
    ldr q<high>, [x3, #272]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #272]
    ldr q<low>, [x3, #128]
    ldr q<high>, [x3, #288]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #288]
    ldr q<low>, [x3, #144]
    ldr q<high>, [x3, #304]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #304]
slothy_zone58_end:

    // Keep the per-digit signed difference in the reused high array.
slothy_zone59_begin:
    ldr q<low>, [x3, #320]
    ldr q<high>, [x3, #480]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #480]
    ldr q<low>, [x3, #336]
    ldr q<high>, [x3, #496]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #496]
    ldr q<low>, [x3, #352]
    ldr q<high>, [x3, #512]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #512]
    ldr q<low>, [x3, #368]
    ldr q<high>, [x3, #528]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #528]
    ldr q<low>, [x3, #384]
    ldr q<high>, [x3, #544]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #544]
    ldr q<low>, [x3, #400]
    ldr q<high>, [x3, #560]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #560]
    ldr q<low>, [x3, #416]
    ldr q<high>, [x3, #576]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #576]
    ldr q<low>, [x3, #432]
    ldr q<high>, [x3, #592]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #592]
    ldr q<low>, [x3, #448]
    ldr q<high>, [x3, #608]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #608]
    ldr q<low>, [x3, #464]
    ldr q<high>, [x3, #624]
    sub v<difference>.4s, v<high>.4s, v<low>.4s
    str q<difference>, [x3, #624]
slothy_zone59_end:

    // Cache the packed B vector operand across coefficient slices.
slothy_zone60_begin:
    ldr q0, [x3, #480]
    ldr q1, [x3, #496]
    ldr q2, [x3, #512]
    ldr q3, [x3, #528]
    ldr q4, [x3, #544]
    ldr q5, [x3, #560]
    ldr q6, [x3, #576]
    ldr q7, [x3, #592]
    ldr q8, [x3, #608]
    ldr q9, [x3, #624]
slothy_zone60_end:

    // Store odd-aligned windows of the packed A coefficients.
slothy_zone61_begin:
    movi v<zero>.16b, #0
    ldr q<aligned0>, [x3, #160]
    ext v<odd>.16b, v<zero>.16b, v<aligned0>.16b, #12
    str q<odd>, [x3, #2416]
    ldr q<aligned1>, [x3, #176]
    ext v<odd>.16b, v<aligned0>.16b, v<aligned1>.16b, #12
    str q<odd>, [x3, #2432]
    ldr q<aligned2>, [x3, #192]
    ext v<odd>.16b, v<aligned1>.16b, v<aligned2>.16b, #12
    str q<odd>, [x3, #2448]
    ldr q<aligned3>, [x3, #208]
    ext v<odd>.16b, v<aligned2>.16b, v<aligned3>.16b, #12
    str q<odd>, [x3, #2464]
    ldr q<aligned4>, [x3, #224]
    ext v<odd>.16b, v<aligned3>.16b, v<aligned4>.16b, #12
    str q<odd>, [x3, #2480]
    ldr q<aligned5>, [x3, #240]
    ext v<odd>.16b, v<aligned4>.16b, v<aligned5>.16b, #12
    str q<odd>, [x3, #2496]
    ldr q<aligned6>, [x3, #256]
    ext v<odd>.16b, v<aligned5>.16b, v<aligned6>.16b, #12
    str q<odd>, [x3, #2512]
    ldr q<aligned7>, [x3, #272]
    ext v<odd>.16b, v<aligned6>.16b, v<aligned7>.16b, #12
    str q<odd>, [x3, #2528]
    ldr q<aligned8>, [x3, #288]
    ext v<odd>.16b, v<aligned7>.16b, v<aligned8>.16b, #12
    str q<odd>, [x3, #2544]
    ldr q<aligned9>, [x3, #304]
    ext v<odd>.16b, v<aligned8>.16b, v<aligned9>.16b, #12
    str q<odd>, [x3, #2560]
slothy_zone61_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone62_begin:
    ldr q<window0>, [x3, #160]
    smull v<pair0>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair1>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2416]
    smlal v<pair0>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair1>.2d, v<window1>.4s, v0.s[1]
    smlal v<pair1>.2d, v<window0>.2s, v0.s[2]
    smlal v<pair1>.2d, v<window1>.2s, v0.s[3]
    str q<pair0>, [x3, #1824]
    str q<pair1>, [x3, #1840]
slothy_zone62_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone63_begin:
    ldr q<window0>, [x3, #176]
    smull v<pair2>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair3>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2432]
    smlal v<pair2>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair3>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #160]
    smlal2 v<pair2>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair3>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2416]
    smlal2 v<pair2>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair3>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair2>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair3>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair2>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair3>.2d, v<window3>.4s, v1.s[1]
    smlal v<pair3>.2d, v<window2>.2s, v1.s[2]
    smlal v<pair3>.2d, v<window3>.2s, v1.s[3]
    str q<pair2>, [x3, #1856]
    str q<pair3>, [x3, #1872]
slothy_zone63_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone64_begin:
    ldr q<window0>, [x3, #192]
    smull v<pair4>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair5>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2448]
    smlal v<pair4>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair5>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #176]
    smlal2 v<pair4>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair5>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2432]
    smlal2 v<pair4>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair5>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair4>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair5>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair4>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair5>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #160]
    smlal2 v<pair4>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair5>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2416]
    smlal2 v<pair4>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair5>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair4>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair5>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair4>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair5>.2d, v<window5>.4s, v2.s[1]
    smlal v<pair5>.2d, v<window4>.2s, v2.s[2]
    smlal v<pair5>.2d, v<window5>.2s, v2.s[3]
    str q<pair4>, [x3, #1888]
    str q<pair5>, [x3, #1904]
slothy_zone64_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone65_begin:
    ldr q<window0>, [x3, #208]
    smull v<pair6>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair7>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2464]
    smlal v<pair6>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair7>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #192]
    smlal2 v<pair6>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair7>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2448]
    smlal2 v<pair6>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair7>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair6>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair7>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair6>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair7>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #176]
    smlal2 v<pair6>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair7>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2432]
    smlal2 v<pair6>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair7>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair6>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair7>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair6>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair7>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #160]
    smlal2 v<pair6>.2d, v<window6>.4s, v2.s[2]
    smlal v<pair7>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2416]
    smlal2 v<pair6>.2d, v<window7>.4s, v2.s[3]
    smlal v<pair7>.2d, v<window5>.2s, v2.s[3]
    smlal v<pair6>.2d, v<window6>.2s, v3.s[0]
    smlal2 v<pair7>.2d, v<window6>.4s, v3.s[0]
    smlal v<pair6>.2d, v<window7>.2s, v3.s[1]
    smlal2 v<pair7>.2d, v<window7>.4s, v3.s[1]
    smlal v<pair7>.2d, v<window6>.2s, v3.s[2]
    smlal v<pair7>.2d, v<window7>.2s, v3.s[3]
    str q<pair6>, [x3, #1920]
    str q<pair7>, [x3, #1936]
slothy_zone65_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone66_begin:
    ldr q<window0>, [x3, #224]
    smull v<pair8>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair9>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2480]
    smlal v<pair8>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair9>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #208]
    smlal2 v<pair8>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair9>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2464]
    smlal2 v<pair8>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair9>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair8>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair9>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair8>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair9>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #192]
    smlal2 v<pair8>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair9>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2448]
    smlal2 v<pair8>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair9>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair8>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair9>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair8>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair9>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #176]
    smlal2 v<pair8>.2d, v<window6>.4s, v2.s[2]
    smlal v<pair9>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2432]
    smlal2 v<pair8>.2d, v<window7>.4s, v2.s[3]
    smlal v<pair9>.2d, v<window5>.2s, v2.s[3]
    smlal v<pair8>.2d, v<window6>.2s, v3.s[0]
    smlal2 v<pair9>.2d, v<window6>.4s, v3.s[0]
    smlal v<pair8>.2d, v<window7>.2s, v3.s[1]
    smlal2 v<pair9>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #160]
    smlal2 v<pair8>.2d, v<window8>.4s, v3.s[2]
    smlal v<pair9>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2416]
    smlal2 v<pair8>.2d, v<window9>.4s, v3.s[3]
    smlal v<pair9>.2d, v<window7>.2s, v3.s[3]
    smlal v<pair8>.2d, v<window8>.2s, v4.s[0]
    smlal2 v<pair9>.2d, v<window8>.4s, v4.s[0]
    smlal v<pair8>.2d, v<window9>.2s, v4.s[1]
    smlal2 v<pair9>.2d, v<window9>.4s, v4.s[1]
    smlal v<pair9>.2d, v<window8>.2s, v4.s[2]
    smlal v<pair9>.2d, v<window9>.2s, v4.s[3]
    str q<pair8>, [x3, #1952]
    str q<pair9>, [x3, #1968]
slothy_zone66_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone67_begin:
    ldr q<window0>, [x3, #240]
    smull v<pair10>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair11>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2496]
    smlal v<pair10>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair11>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #224]
    smlal2 v<pair10>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair11>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2480]
    smlal2 v<pair10>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair11>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair10>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair11>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair10>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair11>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #208]
    smlal2 v<pair10>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair11>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2464]
    smlal2 v<pair10>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair11>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair10>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair11>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair10>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair11>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #192]
    smlal2 v<pair10>.2d, v<window6>.4s, v2.s[2]
    smlal v<pair11>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2448]
    smlal2 v<pair10>.2d, v<window7>.4s, v2.s[3]
    smlal v<pair11>.2d, v<window5>.2s, v2.s[3]
    smlal v<pair10>.2d, v<window6>.2s, v3.s[0]
    smlal2 v<pair11>.2d, v<window6>.4s, v3.s[0]
    smlal v<pair10>.2d, v<window7>.2s, v3.s[1]
    smlal2 v<pair11>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #176]
    smlal2 v<pair10>.2d, v<window8>.4s, v3.s[2]
    smlal v<pair11>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2432]
    smlal2 v<pair10>.2d, v<window9>.4s, v3.s[3]
    smlal v<pair11>.2d, v<window7>.2s, v3.s[3]
    smlal v<pair10>.2d, v<window8>.2s, v4.s[0]
    smlal2 v<pair11>.2d, v<window8>.4s, v4.s[0]
    smlal v<pair10>.2d, v<window9>.2s, v4.s[1]
    smlal2 v<pair11>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #160]
    smlal2 v<pair10>.2d, v<window10>.4s, v4.s[2]
    smlal v<pair11>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2416]
    smlal2 v<pair10>.2d, v<window11>.4s, v4.s[3]
    smlal v<pair11>.2d, v<window9>.2s, v4.s[3]
    smlal v<pair10>.2d, v<window10>.2s, v5.s[0]
    smlal2 v<pair11>.2d, v<window10>.4s, v5.s[0]
    smlal v<pair10>.2d, v<window11>.2s, v5.s[1]
    smlal2 v<pair11>.2d, v<window11>.4s, v5.s[1]
    smlal v<pair11>.2d, v<window10>.2s, v5.s[2]
    smlal v<pair11>.2d, v<window11>.2s, v5.s[3]
    str q<pair10>, [x3, #1984]
    str q<pair11>, [x3, #2000]
slothy_zone67_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone68_begin:
    ldr q<window0>, [x3, #256]
    smull v<pair12>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair13>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2512]
    smlal v<pair12>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair13>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #240]
    smlal2 v<pair12>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair13>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2496]
    smlal2 v<pair12>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair13>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair12>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair13>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair12>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair13>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #224]
    smlal2 v<pair12>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair13>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2480]
    smlal2 v<pair12>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair13>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair12>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair13>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair12>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair13>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #208]
    smlal2 v<pair12>.2d, v<window6>.4s, v2.s[2]
    smlal v<pair13>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2464]
    smlal2 v<pair12>.2d, v<window7>.4s, v2.s[3]
    smlal v<pair13>.2d, v<window5>.2s, v2.s[3]
    smlal v<pair12>.2d, v<window6>.2s, v3.s[0]
    smlal2 v<pair13>.2d, v<window6>.4s, v3.s[0]
    smlal v<pair12>.2d, v<window7>.2s, v3.s[1]
    smlal2 v<pair13>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #192]
    smlal2 v<pair12>.2d, v<window8>.4s, v3.s[2]
    smlal v<pair13>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2448]
    smlal2 v<pair12>.2d, v<window9>.4s, v3.s[3]
    smlal v<pair13>.2d, v<window7>.2s, v3.s[3]
    smlal v<pair12>.2d, v<window8>.2s, v4.s[0]
    smlal2 v<pair13>.2d, v<window8>.4s, v4.s[0]
    smlal v<pair12>.2d, v<window9>.2s, v4.s[1]
    smlal2 v<pair13>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #176]
    smlal2 v<pair12>.2d, v<window10>.4s, v4.s[2]
    smlal v<pair13>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2432]
    smlal2 v<pair12>.2d, v<window11>.4s, v4.s[3]
    smlal v<pair13>.2d, v<window9>.2s, v4.s[3]
    smlal v<pair12>.2d, v<window10>.2s, v5.s[0]
    smlal2 v<pair13>.2d, v<window10>.4s, v5.s[0]
    smlal v<pair12>.2d, v<window11>.2s, v5.s[1]
    smlal2 v<pair13>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #160]
    smlal2 v<pair12>.2d, v<window12>.4s, v5.s[2]
    smlal v<pair13>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2416]
    smlal2 v<pair12>.2d, v<window13>.4s, v5.s[3]
    smlal v<pair13>.2d, v<window11>.2s, v5.s[3]
    smlal v<pair12>.2d, v<window12>.2s, v6.s[0]
    smlal2 v<pair13>.2d, v<window12>.4s, v6.s[0]
    smlal v<pair12>.2d, v<window13>.2s, v6.s[1]
    smlal2 v<pair13>.2d, v<window13>.4s, v6.s[1]
    smlal v<pair13>.2d, v<window12>.2s, v6.s[2]
    smlal v<pair13>.2d, v<window13>.2s, v6.s[3]
    str q<pair12>, [x3, #2016]
    str q<pair13>, [x3, #2032]
slothy_zone68_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone69_begin:
    ldr q<window0>, [x3, #272]
    smull v<pair14>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair15>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2528]
    smlal v<pair14>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair15>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #256]
    smlal2 v<pair14>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair15>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2512]
    smlal2 v<pair14>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair15>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair14>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair15>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair14>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair15>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #240]
    smlal2 v<pair14>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair15>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2496]
    smlal2 v<pair14>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair15>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair14>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair15>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair14>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair15>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #224]
    smlal2 v<pair14>.2d, v<window6>.4s, v2.s[2]
    smlal v<pair15>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2480]
    smlal2 v<pair14>.2d, v<window7>.4s, v2.s[3]
    smlal v<pair15>.2d, v<window5>.2s, v2.s[3]
    smlal v<pair14>.2d, v<window6>.2s, v3.s[0]
    smlal2 v<pair15>.2d, v<window6>.4s, v3.s[0]
    smlal v<pair14>.2d, v<window7>.2s, v3.s[1]
    smlal2 v<pair15>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #208]
    smlal2 v<pair14>.2d, v<window8>.4s, v3.s[2]
    smlal v<pair15>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2464]
    smlal2 v<pair14>.2d, v<window9>.4s, v3.s[3]
    smlal v<pair15>.2d, v<window7>.2s, v3.s[3]
    smlal v<pair14>.2d, v<window8>.2s, v4.s[0]
    smlal2 v<pair15>.2d, v<window8>.4s, v4.s[0]
    smlal v<pair14>.2d, v<window9>.2s, v4.s[1]
    smlal2 v<pair15>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #192]
    smlal2 v<pair14>.2d, v<window10>.4s, v4.s[2]
    smlal v<pair15>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2448]
    smlal2 v<pair14>.2d, v<window11>.4s, v4.s[3]
    smlal v<pair15>.2d, v<window9>.2s, v4.s[3]
    smlal v<pair14>.2d, v<window10>.2s, v5.s[0]
    smlal2 v<pair15>.2d, v<window10>.4s, v5.s[0]
    smlal v<pair14>.2d, v<window11>.2s, v5.s[1]
    smlal2 v<pair15>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #176]
    smlal2 v<pair14>.2d, v<window12>.4s, v5.s[2]
    smlal v<pair15>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2432]
    smlal2 v<pair14>.2d, v<window13>.4s, v5.s[3]
    smlal v<pair15>.2d, v<window11>.2s, v5.s[3]
    smlal v<pair14>.2d, v<window12>.2s, v6.s[0]
    smlal2 v<pair15>.2d, v<window12>.4s, v6.s[0]
    smlal v<pair14>.2d, v<window13>.2s, v6.s[1]
    smlal2 v<pair15>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #160]
    smlal2 v<pair14>.2d, v<window14>.4s, v6.s[2]
    smlal v<pair15>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2416]
    smlal2 v<pair14>.2d, v<window15>.4s, v6.s[3]
    smlal v<pair15>.2d, v<window13>.2s, v6.s[3]
    smlal v<pair14>.2d, v<window14>.2s, v7.s[0]
    smlal2 v<pair15>.2d, v<window14>.4s, v7.s[0]
    smlal v<pair14>.2d, v<window15>.2s, v7.s[1]
    smlal2 v<pair15>.2d, v<window15>.4s, v7.s[1]
    smlal v<pair15>.2d, v<window14>.2s, v7.s[2]
    smlal v<pair15>.2d, v<window15>.2s, v7.s[3]
    str q<pair14>, [x3, #2048]
    str q<pair15>, [x3, #2064]
slothy_zone69_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone70_begin:
    ldr q<window0>, [x3, #288]
    smull v<pair16>.2d, v<window0>.2s, v0.s[0]
    smull2 v<pair17>.2d, v<window0>.4s, v0.s[0]
    ldr q<window1>, [x3, #2544]
    smlal v<pair16>.2d, v<window1>.2s, v0.s[1]
    smlal2 v<pair17>.2d, v<window1>.4s, v0.s[1]
    ldr q<window2>, [x3, #272]
    smlal2 v<pair16>.2d, v<window2>.4s, v0.s[2]
    smlal v<pair17>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2528]
    smlal2 v<pair16>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair17>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair16>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair17>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair16>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair17>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #256]
    smlal2 v<pair16>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair17>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2512]
    smlal2 v<pair16>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair17>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair16>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair17>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair16>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair17>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #240]
    smlal2 v<pair16>.2d, v<window6>.4s, v2.s[2]
    smlal v<pair17>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2496]
    smlal2 v<pair16>.2d, v<window7>.4s, v2.s[3]
    smlal v<pair17>.2d, v<window5>.2s, v2.s[3]
    smlal v<pair16>.2d, v<window6>.2s, v3.s[0]
    smlal2 v<pair17>.2d, v<window6>.4s, v3.s[0]
    smlal v<pair16>.2d, v<window7>.2s, v3.s[1]
    smlal2 v<pair17>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #224]
    smlal2 v<pair16>.2d, v<window8>.4s, v3.s[2]
    smlal v<pair17>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2480]
    smlal2 v<pair16>.2d, v<window9>.4s, v3.s[3]
    smlal v<pair17>.2d, v<window7>.2s, v3.s[3]
    smlal v<pair16>.2d, v<window8>.2s, v4.s[0]
    smlal2 v<pair17>.2d, v<window8>.4s, v4.s[0]
    smlal v<pair16>.2d, v<window9>.2s, v4.s[1]
    smlal2 v<pair17>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #208]
    smlal2 v<pair16>.2d, v<window10>.4s, v4.s[2]
    smlal v<pair17>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2464]
    smlal2 v<pair16>.2d, v<window11>.4s, v4.s[3]
    smlal v<pair17>.2d, v<window9>.2s, v4.s[3]
    smlal v<pair16>.2d, v<window10>.2s, v5.s[0]
    smlal2 v<pair17>.2d, v<window10>.4s, v5.s[0]
    smlal v<pair16>.2d, v<window11>.2s, v5.s[1]
    smlal2 v<pair17>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #192]
    smlal2 v<pair16>.2d, v<window12>.4s, v5.s[2]
    smlal v<pair17>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2448]
    smlal2 v<pair16>.2d, v<window13>.4s, v5.s[3]
    smlal v<pair17>.2d, v<window11>.2s, v5.s[3]
    smlal v<pair16>.2d, v<window12>.2s, v6.s[0]
    smlal2 v<pair17>.2d, v<window12>.4s, v6.s[0]
    smlal v<pair16>.2d, v<window13>.2s, v6.s[1]
    smlal2 v<pair17>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #176]
    smlal2 v<pair16>.2d, v<window14>.4s, v6.s[2]
    smlal v<pair17>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2432]
    smlal2 v<pair16>.2d, v<window15>.4s, v6.s[3]
    smlal v<pair17>.2d, v<window13>.2s, v6.s[3]
    smlal v<pair16>.2d, v<window14>.2s, v7.s[0]
    smlal2 v<pair17>.2d, v<window14>.4s, v7.s[0]
    smlal v<pair16>.2d, v<window15>.2s, v7.s[1]
    smlal2 v<pair17>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #160]
    smlal2 v<pair16>.2d, v<window16>.4s, v7.s[2]
    smlal v<pair17>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #2416]
    smlal2 v<pair16>.2d, v<window17>.4s, v7.s[3]
    smlal v<pair17>.2d, v<window15>.2s, v7.s[3]
    smlal v<pair16>.2d, v<window16>.2s, v8.s[0]
    smlal2 v<pair17>.2d, v<window16>.4s, v8.s[0]
    smlal v<pair16>.2d, v<window17>.2s, v8.s[1]
    smlal2 v<pair17>.2d, v<window17>.4s, v8.s[1]
    smlal v<pair17>.2d, v<window16>.2s, v8.s[2]
    smlal v<pair17>.2d, v<window17>.2s, v8.s[3]
    str q<pair16>, [x3, #2080]
    str q<pair17>, [x3, #2096]
slothy_zone70_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone71_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair18>.2d, v<window0>.2s, v0.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair18>.2d, v<window1>.2s, v0.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair18>.2d, v<window2>.4s, v0.s[2]
    smull v<pair19>.2d, v<window0>.2s, v0.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair18>.2d, v<window3>.4s, v0.s[3]
    smlal v<pair19>.2d, v<window1>.2s, v0.s[3]
    smlal v<pair18>.2d, v<window2>.2s, v1.s[0]
    smlal2 v<pair19>.2d, v<window2>.4s, v1.s[0]
    smlal v<pair18>.2d, v<window3>.2s, v1.s[1]
    smlal2 v<pair19>.2d, v<window3>.4s, v1.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair18>.2d, v<window4>.4s, v1.s[2]
    smlal v<pair19>.2d, v<window2>.2s, v1.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair18>.2d, v<window5>.4s, v1.s[3]
    smlal v<pair19>.2d, v<window3>.2s, v1.s[3]
    smlal v<pair18>.2d, v<window4>.2s, v2.s[0]
    smlal2 v<pair19>.2d, v<window4>.4s, v2.s[0]
    smlal v<pair18>.2d, v<window5>.2s, v2.s[1]
    smlal2 v<pair19>.2d, v<window5>.4s, v2.s[1]
    ldr q<window6>, [x3, #256]
    smlal2 v<pair18>.2d, v<window6>.4s, v2.s[2]
    smlal v<pair19>.2d, v<window4>.2s, v2.s[2]
    ldr q<window7>, [x3, #2512]
    smlal2 v<pair18>.2d, v<window7>.4s, v2.s[3]
    smlal v<pair19>.2d, v<window5>.2s, v2.s[3]
    smlal v<pair18>.2d, v<window6>.2s, v3.s[0]
    smlal2 v<pair19>.2d, v<window6>.4s, v3.s[0]
    smlal v<pair18>.2d, v<window7>.2s, v3.s[1]
    smlal2 v<pair19>.2d, v<window7>.4s, v3.s[1]
    ldr q<window8>, [x3, #240]
    smlal2 v<pair18>.2d, v<window8>.4s, v3.s[2]
    smlal v<pair19>.2d, v<window6>.2s, v3.s[2]
    ldr q<window9>, [x3, #2496]
    smlal2 v<pair18>.2d, v<window9>.4s, v3.s[3]
    smlal v<pair19>.2d, v<window7>.2s, v3.s[3]
    smlal v<pair18>.2d, v<window8>.2s, v4.s[0]
    smlal2 v<pair19>.2d, v<window8>.4s, v4.s[0]
    smlal v<pair18>.2d, v<window9>.2s, v4.s[1]
    smlal2 v<pair19>.2d, v<window9>.4s, v4.s[1]
    ldr q<window10>, [x3, #224]
    smlal2 v<pair18>.2d, v<window10>.4s, v4.s[2]
    smlal v<pair19>.2d, v<window8>.2s, v4.s[2]
    ldr q<window11>, [x3, #2480]
    smlal2 v<pair18>.2d, v<window11>.4s, v4.s[3]
    smlal v<pair19>.2d, v<window9>.2s, v4.s[3]
    smlal v<pair18>.2d, v<window10>.2s, v5.s[0]
    smlal2 v<pair19>.2d, v<window10>.4s, v5.s[0]
    smlal v<pair18>.2d, v<window11>.2s, v5.s[1]
    smlal2 v<pair19>.2d, v<window11>.4s, v5.s[1]
    ldr q<window12>, [x3, #208]
    smlal2 v<pair18>.2d, v<window12>.4s, v5.s[2]
    smlal v<pair19>.2d, v<window10>.2s, v5.s[2]
    ldr q<window13>, [x3, #2464]
    smlal2 v<pair18>.2d, v<window13>.4s, v5.s[3]
    smlal v<pair19>.2d, v<window11>.2s, v5.s[3]
    smlal v<pair18>.2d, v<window12>.2s, v6.s[0]
    smlal2 v<pair19>.2d, v<window12>.4s, v6.s[0]
    smlal v<pair18>.2d, v<window13>.2s, v6.s[1]
    smlal2 v<pair19>.2d, v<window13>.4s, v6.s[1]
    ldr q<window14>, [x3, #192]
    smlal2 v<pair18>.2d, v<window14>.4s, v6.s[2]
    smlal v<pair19>.2d, v<window12>.2s, v6.s[2]
    ldr q<window15>, [x3, #2448]
    smlal2 v<pair18>.2d, v<window15>.4s, v6.s[3]
    smlal v<pair19>.2d, v<window13>.2s, v6.s[3]
    smlal v<pair18>.2d, v<window14>.2s, v7.s[0]
    smlal2 v<pair19>.2d, v<window14>.4s, v7.s[0]
    smlal v<pair18>.2d, v<window15>.2s, v7.s[1]
    smlal2 v<pair19>.2d, v<window15>.4s, v7.s[1]
    ldr q<window16>, [x3, #176]
    smlal2 v<pair18>.2d, v<window16>.4s, v7.s[2]
    smlal v<pair19>.2d, v<window14>.2s, v7.s[2]
    ldr q<window17>, [x3, #2432]
    smlal2 v<pair18>.2d, v<window17>.4s, v7.s[3]
    smlal v<pair19>.2d, v<window15>.2s, v7.s[3]
    smlal v<pair18>.2d, v<window16>.2s, v8.s[0]
    smlal2 v<pair19>.2d, v<window16>.4s, v8.s[0]
    smlal v<pair18>.2d, v<window17>.2s, v8.s[1]
    smlal2 v<pair19>.2d, v<window17>.4s, v8.s[1]
    ldr q<window18>, [x3, #160]
    smlal2 v<pair18>.2d, v<window18>.4s, v8.s[2]
    smlal v<pair19>.2d, v<window16>.2s, v8.s[2]
    ldr q<window19>, [x3, #2416]
    smlal2 v<pair18>.2d, v<window19>.4s, v8.s[3]
    smlal v<pair19>.2d, v<window17>.2s, v8.s[3]
    smlal v<pair18>.2d, v<window18>.2s, v9.s[0]
    smlal2 v<pair19>.2d, v<window18>.4s, v9.s[0]
    str q<pair18>, [x3, #2112]
    str q<pair19>, [x3, #2128]
slothy_zone71_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone72_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair20>.2d, v<window0>.2s, v1.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair20>.2d, v<window1>.2s, v1.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair20>.2d, v<window2>.4s, v1.s[2]
    smull v<pair21>.2d, v<window0>.2s, v1.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair20>.2d, v<window3>.4s, v1.s[3]
    smlal v<pair21>.2d, v<window1>.2s, v1.s[3]
    smlal v<pair20>.2d, v<window2>.2s, v2.s[0]
    smlal2 v<pair21>.2d, v<window2>.4s, v2.s[0]
    smlal v<pair20>.2d, v<window3>.2s, v2.s[1]
    smlal2 v<pair21>.2d, v<window3>.4s, v2.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair20>.2d, v<window4>.4s, v2.s[2]
    smlal v<pair21>.2d, v<window2>.2s, v2.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair20>.2d, v<window5>.4s, v2.s[3]
    smlal v<pair21>.2d, v<window3>.2s, v2.s[3]
    smlal v<pair20>.2d, v<window4>.2s, v3.s[0]
    smlal2 v<pair21>.2d, v<window4>.4s, v3.s[0]
    smlal v<pair20>.2d, v<window5>.2s, v3.s[1]
    smlal2 v<pair21>.2d, v<window5>.4s, v3.s[1]
    ldr q<window6>, [x3, #256]
    smlal2 v<pair20>.2d, v<window6>.4s, v3.s[2]
    smlal v<pair21>.2d, v<window4>.2s, v3.s[2]
    ldr q<window7>, [x3, #2512]
    smlal2 v<pair20>.2d, v<window7>.4s, v3.s[3]
    smlal v<pair21>.2d, v<window5>.2s, v3.s[3]
    smlal v<pair20>.2d, v<window6>.2s, v4.s[0]
    smlal2 v<pair21>.2d, v<window6>.4s, v4.s[0]
    smlal v<pair20>.2d, v<window7>.2s, v4.s[1]
    smlal2 v<pair21>.2d, v<window7>.4s, v4.s[1]
    ldr q<window8>, [x3, #240]
    smlal2 v<pair20>.2d, v<window8>.4s, v4.s[2]
    smlal v<pair21>.2d, v<window6>.2s, v4.s[2]
    ldr q<window9>, [x3, #2496]
    smlal2 v<pair20>.2d, v<window9>.4s, v4.s[3]
    smlal v<pair21>.2d, v<window7>.2s, v4.s[3]
    smlal v<pair20>.2d, v<window8>.2s, v5.s[0]
    smlal2 v<pair21>.2d, v<window8>.4s, v5.s[0]
    smlal v<pair20>.2d, v<window9>.2s, v5.s[1]
    smlal2 v<pair21>.2d, v<window9>.4s, v5.s[1]
    ldr q<window10>, [x3, #224]
    smlal2 v<pair20>.2d, v<window10>.4s, v5.s[2]
    smlal v<pair21>.2d, v<window8>.2s, v5.s[2]
    ldr q<window11>, [x3, #2480]
    smlal2 v<pair20>.2d, v<window11>.4s, v5.s[3]
    smlal v<pair21>.2d, v<window9>.2s, v5.s[3]
    smlal v<pair20>.2d, v<window10>.2s, v6.s[0]
    smlal2 v<pair21>.2d, v<window10>.4s, v6.s[0]
    smlal v<pair20>.2d, v<window11>.2s, v6.s[1]
    smlal2 v<pair21>.2d, v<window11>.4s, v6.s[1]
    ldr q<window12>, [x3, #208]
    smlal2 v<pair20>.2d, v<window12>.4s, v6.s[2]
    smlal v<pair21>.2d, v<window10>.2s, v6.s[2]
    ldr q<window13>, [x3, #2464]
    smlal2 v<pair20>.2d, v<window13>.4s, v6.s[3]
    smlal v<pair21>.2d, v<window11>.2s, v6.s[3]
    smlal v<pair20>.2d, v<window12>.2s, v7.s[0]
    smlal2 v<pair21>.2d, v<window12>.4s, v7.s[0]
    smlal v<pair20>.2d, v<window13>.2s, v7.s[1]
    smlal2 v<pair21>.2d, v<window13>.4s, v7.s[1]
    ldr q<window14>, [x3, #192]
    smlal2 v<pair20>.2d, v<window14>.4s, v7.s[2]
    smlal v<pair21>.2d, v<window12>.2s, v7.s[2]
    ldr q<window15>, [x3, #2448]
    smlal2 v<pair20>.2d, v<window15>.4s, v7.s[3]
    smlal v<pair21>.2d, v<window13>.2s, v7.s[3]
    smlal v<pair20>.2d, v<window14>.2s, v8.s[0]
    smlal2 v<pair21>.2d, v<window14>.4s, v8.s[0]
    smlal v<pair20>.2d, v<window15>.2s, v8.s[1]
    smlal2 v<pair21>.2d, v<window15>.4s, v8.s[1]
    ldr q<window16>, [x3, #176]
    smlal2 v<pair20>.2d, v<window16>.4s, v8.s[2]
    smlal v<pair21>.2d, v<window14>.2s, v8.s[2]
    ldr q<window17>, [x3, #2432]
    smlal2 v<pair20>.2d, v<window17>.4s, v8.s[3]
    smlal v<pair21>.2d, v<window15>.2s, v8.s[3]
    smlal v<pair20>.2d, v<window16>.2s, v9.s[0]
    smlal2 v<pair21>.2d, v<window16>.4s, v9.s[0]
    str q<pair20>, [x3, #2144]
    str q<pair21>, [x3, #2160]
slothy_zone72_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone73_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair22>.2d, v<window0>.2s, v2.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair22>.2d, v<window1>.2s, v2.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair22>.2d, v<window2>.4s, v2.s[2]
    smull v<pair23>.2d, v<window0>.2s, v2.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair22>.2d, v<window3>.4s, v2.s[3]
    smlal v<pair23>.2d, v<window1>.2s, v2.s[3]
    smlal v<pair22>.2d, v<window2>.2s, v3.s[0]
    smlal2 v<pair23>.2d, v<window2>.4s, v3.s[0]
    smlal v<pair22>.2d, v<window3>.2s, v3.s[1]
    smlal2 v<pair23>.2d, v<window3>.4s, v3.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair22>.2d, v<window4>.4s, v3.s[2]
    smlal v<pair23>.2d, v<window2>.2s, v3.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair22>.2d, v<window5>.4s, v3.s[3]
    smlal v<pair23>.2d, v<window3>.2s, v3.s[3]
    smlal v<pair22>.2d, v<window4>.2s, v4.s[0]
    smlal2 v<pair23>.2d, v<window4>.4s, v4.s[0]
    smlal v<pair22>.2d, v<window5>.2s, v4.s[1]
    smlal2 v<pair23>.2d, v<window5>.4s, v4.s[1]
    ldr q<window6>, [x3, #256]
    smlal2 v<pair22>.2d, v<window6>.4s, v4.s[2]
    smlal v<pair23>.2d, v<window4>.2s, v4.s[2]
    ldr q<window7>, [x3, #2512]
    smlal2 v<pair22>.2d, v<window7>.4s, v4.s[3]
    smlal v<pair23>.2d, v<window5>.2s, v4.s[3]
    smlal v<pair22>.2d, v<window6>.2s, v5.s[0]
    smlal2 v<pair23>.2d, v<window6>.4s, v5.s[0]
    smlal v<pair22>.2d, v<window7>.2s, v5.s[1]
    smlal2 v<pair23>.2d, v<window7>.4s, v5.s[1]
    ldr q<window8>, [x3, #240]
    smlal2 v<pair22>.2d, v<window8>.4s, v5.s[2]
    smlal v<pair23>.2d, v<window6>.2s, v5.s[2]
    ldr q<window9>, [x3, #2496]
    smlal2 v<pair22>.2d, v<window9>.4s, v5.s[3]
    smlal v<pair23>.2d, v<window7>.2s, v5.s[3]
    smlal v<pair22>.2d, v<window8>.2s, v6.s[0]
    smlal2 v<pair23>.2d, v<window8>.4s, v6.s[0]
    smlal v<pair22>.2d, v<window9>.2s, v6.s[1]
    smlal2 v<pair23>.2d, v<window9>.4s, v6.s[1]
    ldr q<window10>, [x3, #224]
    smlal2 v<pair22>.2d, v<window10>.4s, v6.s[2]
    smlal v<pair23>.2d, v<window8>.2s, v6.s[2]
    ldr q<window11>, [x3, #2480]
    smlal2 v<pair22>.2d, v<window11>.4s, v6.s[3]
    smlal v<pair23>.2d, v<window9>.2s, v6.s[3]
    smlal v<pair22>.2d, v<window10>.2s, v7.s[0]
    smlal2 v<pair23>.2d, v<window10>.4s, v7.s[0]
    smlal v<pair22>.2d, v<window11>.2s, v7.s[1]
    smlal2 v<pair23>.2d, v<window11>.4s, v7.s[1]
    ldr q<window12>, [x3, #208]
    smlal2 v<pair22>.2d, v<window12>.4s, v7.s[2]
    smlal v<pair23>.2d, v<window10>.2s, v7.s[2]
    ldr q<window13>, [x3, #2464]
    smlal2 v<pair22>.2d, v<window13>.4s, v7.s[3]
    smlal v<pair23>.2d, v<window11>.2s, v7.s[3]
    smlal v<pair22>.2d, v<window12>.2s, v8.s[0]
    smlal2 v<pair23>.2d, v<window12>.4s, v8.s[0]
    smlal v<pair22>.2d, v<window13>.2s, v8.s[1]
    smlal2 v<pair23>.2d, v<window13>.4s, v8.s[1]
    ldr q<window14>, [x3, #192]
    smlal2 v<pair22>.2d, v<window14>.4s, v8.s[2]
    smlal v<pair23>.2d, v<window12>.2s, v8.s[2]
    ldr q<window15>, [x3, #2448]
    smlal2 v<pair22>.2d, v<window15>.4s, v8.s[3]
    smlal v<pair23>.2d, v<window13>.2s, v8.s[3]
    smlal v<pair22>.2d, v<window14>.2s, v9.s[0]
    smlal2 v<pair23>.2d, v<window14>.4s, v9.s[0]
    str q<pair22>, [x3, #2176]
    str q<pair23>, [x3, #2192]
slothy_zone73_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone74_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair24>.2d, v<window0>.2s, v3.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair24>.2d, v<window1>.2s, v3.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair24>.2d, v<window2>.4s, v3.s[2]
    smull v<pair25>.2d, v<window0>.2s, v3.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair24>.2d, v<window3>.4s, v3.s[3]
    smlal v<pair25>.2d, v<window1>.2s, v3.s[3]
    smlal v<pair24>.2d, v<window2>.2s, v4.s[0]
    smlal2 v<pair25>.2d, v<window2>.4s, v4.s[0]
    smlal v<pair24>.2d, v<window3>.2s, v4.s[1]
    smlal2 v<pair25>.2d, v<window3>.4s, v4.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair24>.2d, v<window4>.4s, v4.s[2]
    smlal v<pair25>.2d, v<window2>.2s, v4.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair24>.2d, v<window5>.4s, v4.s[3]
    smlal v<pair25>.2d, v<window3>.2s, v4.s[3]
    smlal v<pair24>.2d, v<window4>.2s, v5.s[0]
    smlal2 v<pair25>.2d, v<window4>.4s, v5.s[0]
    smlal v<pair24>.2d, v<window5>.2s, v5.s[1]
    smlal2 v<pair25>.2d, v<window5>.4s, v5.s[1]
    ldr q<window6>, [x3, #256]
    smlal2 v<pair24>.2d, v<window6>.4s, v5.s[2]
    smlal v<pair25>.2d, v<window4>.2s, v5.s[2]
    ldr q<window7>, [x3, #2512]
    smlal2 v<pair24>.2d, v<window7>.4s, v5.s[3]
    smlal v<pair25>.2d, v<window5>.2s, v5.s[3]
    smlal v<pair24>.2d, v<window6>.2s, v6.s[0]
    smlal2 v<pair25>.2d, v<window6>.4s, v6.s[0]
    smlal v<pair24>.2d, v<window7>.2s, v6.s[1]
    smlal2 v<pair25>.2d, v<window7>.4s, v6.s[1]
    ldr q<window8>, [x3, #240]
    smlal2 v<pair24>.2d, v<window8>.4s, v6.s[2]
    smlal v<pair25>.2d, v<window6>.2s, v6.s[2]
    ldr q<window9>, [x3, #2496]
    smlal2 v<pair24>.2d, v<window9>.4s, v6.s[3]
    smlal v<pair25>.2d, v<window7>.2s, v6.s[3]
    smlal v<pair24>.2d, v<window8>.2s, v7.s[0]
    smlal2 v<pair25>.2d, v<window8>.4s, v7.s[0]
    smlal v<pair24>.2d, v<window9>.2s, v7.s[1]
    smlal2 v<pair25>.2d, v<window9>.4s, v7.s[1]
    ldr q<window10>, [x3, #224]
    smlal2 v<pair24>.2d, v<window10>.4s, v7.s[2]
    smlal v<pair25>.2d, v<window8>.2s, v7.s[2]
    ldr q<window11>, [x3, #2480]
    smlal2 v<pair24>.2d, v<window11>.4s, v7.s[3]
    smlal v<pair25>.2d, v<window9>.2s, v7.s[3]
    smlal v<pair24>.2d, v<window10>.2s, v8.s[0]
    smlal2 v<pair25>.2d, v<window10>.4s, v8.s[0]
    smlal v<pair24>.2d, v<window11>.2s, v8.s[1]
    smlal2 v<pair25>.2d, v<window11>.4s, v8.s[1]
    ldr q<window12>, [x3, #208]
    smlal2 v<pair24>.2d, v<window12>.4s, v8.s[2]
    smlal v<pair25>.2d, v<window10>.2s, v8.s[2]
    ldr q<window13>, [x3, #2464]
    smlal2 v<pair24>.2d, v<window13>.4s, v8.s[3]
    smlal v<pair25>.2d, v<window11>.2s, v8.s[3]
    smlal v<pair24>.2d, v<window12>.2s, v9.s[0]
    smlal2 v<pair25>.2d, v<window12>.4s, v9.s[0]
    str q<pair24>, [x3, #2208]
    str q<pair25>, [x3, #2224]
slothy_zone74_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone75_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair26>.2d, v<window0>.2s, v4.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair26>.2d, v<window1>.2s, v4.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair26>.2d, v<window2>.4s, v4.s[2]
    smull v<pair27>.2d, v<window0>.2s, v4.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair26>.2d, v<window3>.4s, v4.s[3]
    smlal v<pair27>.2d, v<window1>.2s, v4.s[3]
    smlal v<pair26>.2d, v<window2>.2s, v5.s[0]
    smlal2 v<pair27>.2d, v<window2>.4s, v5.s[0]
    smlal v<pair26>.2d, v<window3>.2s, v5.s[1]
    smlal2 v<pair27>.2d, v<window3>.4s, v5.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair26>.2d, v<window4>.4s, v5.s[2]
    smlal v<pair27>.2d, v<window2>.2s, v5.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair26>.2d, v<window5>.4s, v5.s[3]
    smlal v<pair27>.2d, v<window3>.2s, v5.s[3]
    smlal v<pair26>.2d, v<window4>.2s, v6.s[0]
    smlal2 v<pair27>.2d, v<window4>.4s, v6.s[0]
    smlal v<pair26>.2d, v<window5>.2s, v6.s[1]
    smlal2 v<pair27>.2d, v<window5>.4s, v6.s[1]
    ldr q<window6>, [x3, #256]
    smlal2 v<pair26>.2d, v<window6>.4s, v6.s[2]
    smlal v<pair27>.2d, v<window4>.2s, v6.s[2]
    ldr q<window7>, [x3, #2512]
    smlal2 v<pair26>.2d, v<window7>.4s, v6.s[3]
    smlal v<pair27>.2d, v<window5>.2s, v6.s[3]
    smlal v<pair26>.2d, v<window6>.2s, v7.s[0]
    smlal2 v<pair27>.2d, v<window6>.4s, v7.s[0]
    smlal v<pair26>.2d, v<window7>.2s, v7.s[1]
    smlal2 v<pair27>.2d, v<window7>.4s, v7.s[1]
    ldr q<window8>, [x3, #240]
    smlal2 v<pair26>.2d, v<window8>.4s, v7.s[2]
    smlal v<pair27>.2d, v<window6>.2s, v7.s[2]
    ldr q<window9>, [x3, #2496]
    smlal2 v<pair26>.2d, v<window9>.4s, v7.s[3]
    smlal v<pair27>.2d, v<window7>.2s, v7.s[3]
    smlal v<pair26>.2d, v<window8>.2s, v8.s[0]
    smlal2 v<pair27>.2d, v<window8>.4s, v8.s[0]
    smlal v<pair26>.2d, v<window9>.2s, v8.s[1]
    smlal2 v<pair27>.2d, v<window9>.4s, v8.s[1]
    ldr q<window10>, [x3, #224]
    smlal2 v<pair26>.2d, v<window10>.4s, v8.s[2]
    smlal v<pair27>.2d, v<window8>.2s, v8.s[2]
    ldr q<window11>, [x3, #2480]
    smlal2 v<pair26>.2d, v<window11>.4s, v8.s[3]
    smlal v<pair27>.2d, v<window9>.2s, v8.s[3]
    smlal v<pair26>.2d, v<window10>.2s, v9.s[0]
    smlal2 v<pair27>.2d, v<window10>.4s, v9.s[0]
    str q<pair26>, [x3, #2240]
    str q<pair27>, [x3, #2256]
slothy_zone75_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone76_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair28>.2d, v<window0>.2s, v5.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair28>.2d, v<window1>.2s, v5.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair28>.2d, v<window2>.4s, v5.s[2]
    smull v<pair29>.2d, v<window0>.2s, v5.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair28>.2d, v<window3>.4s, v5.s[3]
    smlal v<pair29>.2d, v<window1>.2s, v5.s[3]
    smlal v<pair28>.2d, v<window2>.2s, v6.s[0]
    smlal2 v<pair29>.2d, v<window2>.4s, v6.s[0]
    smlal v<pair28>.2d, v<window3>.2s, v6.s[1]
    smlal2 v<pair29>.2d, v<window3>.4s, v6.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair28>.2d, v<window4>.4s, v6.s[2]
    smlal v<pair29>.2d, v<window2>.2s, v6.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair28>.2d, v<window5>.4s, v6.s[3]
    smlal v<pair29>.2d, v<window3>.2s, v6.s[3]
    smlal v<pair28>.2d, v<window4>.2s, v7.s[0]
    smlal2 v<pair29>.2d, v<window4>.4s, v7.s[0]
    smlal v<pair28>.2d, v<window5>.2s, v7.s[1]
    smlal2 v<pair29>.2d, v<window5>.4s, v7.s[1]
    ldr q<window6>, [x3, #256]
    smlal2 v<pair28>.2d, v<window6>.4s, v7.s[2]
    smlal v<pair29>.2d, v<window4>.2s, v7.s[2]
    ldr q<window7>, [x3, #2512]
    smlal2 v<pair28>.2d, v<window7>.4s, v7.s[3]
    smlal v<pair29>.2d, v<window5>.2s, v7.s[3]
    smlal v<pair28>.2d, v<window6>.2s, v8.s[0]
    smlal2 v<pair29>.2d, v<window6>.4s, v8.s[0]
    smlal v<pair28>.2d, v<window7>.2s, v8.s[1]
    smlal2 v<pair29>.2d, v<window7>.4s, v8.s[1]
    ldr q<window8>, [x3, #240]
    smlal2 v<pair28>.2d, v<window8>.4s, v8.s[2]
    smlal v<pair29>.2d, v<window6>.2s, v8.s[2]
    ldr q<window9>, [x3, #2496]
    smlal2 v<pair28>.2d, v<window9>.4s, v8.s[3]
    smlal v<pair29>.2d, v<window7>.2s, v8.s[3]
    smlal v<pair28>.2d, v<window8>.2s, v9.s[0]
    smlal2 v<pair29>.2d, v<window8>.4s, v9.s[0]
    str q<pair28>, [x3, #2272]
    str q<pair29>, [x3, #2288]
slothy_zone76_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone77_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair30>.2d, v<window0>.2s, v6.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair30>.2d, v<window1>.2s, v6.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair30>.2d, v<window2>.4s, v6.s[2]
    smull v<pair31>.2d, v<window0>.2s, v6.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair30>.2d, v<window3>.4s, v6.s[3]
    smlal v<pair31>.2d, v<window1>.2s, v6.s[3]
    smlal v<pair30>.2d, v<window2>.2s, v7.s[0]
    smlal2 v<pair31>.2d, v<window2>.4s, v7.s[0]
    smlal v<pair30>.2d, v<window3>.2s, v7.s[1]
    smlal2 v<pair31>.2d, v<window3>.4s, v7.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair30>.2d, v<window4>.4s, v7.s[2]
    smlal v<pair31>.2d, v<window2>.2s, v7.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair30>.2d, v<window5>.4s, v7.s[3]
    smlal v<pair31>.2d, v<window3>.2s, v7.s[3]
    smlal v<pair30>.2d, v<window4>.2s, v8.s[0]
    smlal2 v<pair31>.2d, v<window4>.4s, v8.s[0]
    smlal v<pair30>.2d, v<window5>.2s, v8.s[1]
    smlal2 v<pair31>.2d, v<window5>.4s, v8.s[1]
    ldr q<window6>, [x3, #256]
    smlal2 v<pair30>.2d, v<window6>.4s, v8.s[2]
    smlal v<pair31>.2d, v<window4>.2s, v8.s[2]
    ldr q<window7>, [x3, #2512]
    smlal2 v<pair30>.2d, v<window7>.4s, v8.s[3]
    smlal v<pair31>.2d, v<window5>.2s, v8.s[3]
    smlal v<pair30>.2d, v<window6>.2s, v9.s[0]
    smlal2 v<pair31>.2d, v<window6>.4s, v9.s[0]
    str q<pair30>, [x3, #2304]
    str q<pair31>, [x3, #2320]
slothy_zone77_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone78_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair32>.2d, v<window0>.2s, v7.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair32>.2d, v<window1>.2s, v7.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair32>.2d, v<window2>.4s, v7.s[2]
    smull v<pair33>.2d, v<window0>.2s, v7.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair32>.2d, v<window3>.4s, v7.s[3]
    smlal v<pair33>.2d, v<window1>.2s, v7.s[3]
    smlal v<pair32>.2d, v<window2>.2s, v8.s[0]
    smlal2 v<pair33>.2d, v<window2>.4s, v8.s[0]
    smlal v<pair32>.2d, v<window3>.2s, v8.s[1]
    smlal2 v<pair33>.2d, v<window3>.4s, v8.s[1]
    ldr q<window4>, [x3, #272]
    smlal2 v<pair32>.2d, v<window4>.4s, v8.s[2]
    smlal v<pair33>.2d, v<window2>.2s, v8.s[2]
    ldr q<window5>, [x3, #2528]
    smlal2 v<pair32>.2d, v<window5>.4s, v8.s[3]
    smlal v<pair33>.2d, v<window3>.2s, v8.s[3]
    smlal v<pair32>.2d, v<window4>.2s, v9.s[0]
    smlal2 v<pair33>.2d, v<window4>.4s, v9.s[0]
    str q<pair32>, [x3, #2336]
    str q<pair33>, [x3, #2352]
slothy_zone78_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone79_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair34>.2d, v<window0>.2s, v8.s[0]
    ldr q<window1>, [x3, #2560]
    smlal v<pair34>.2d, v<window1>.2s, v8.s[1]
    ldr q<window2>, [x3, #288]
    smlal2 v<pair34>.2d, v<window2>.4s, v8.s[2]
    smull v<pair35>.2d, v<window0>.2s, v8.s[2]
    ldr q<window3>, [x3, #2544]
    smlal2 v<pair34>.2d, v<window3>.4s, v8.s[3]
    smlal v<pair35>.2d, v<window1>.2s, v8.s[3]
    smlal v<pair34>.2d, v<window2>.2s, v9.s[0]
    smlal2 v<pair35>.2d, v<window2>.4s, v9.s[0]
    str q<pair34>, [x3, #2368]
    str q<pair35>, [x3, #2384]
slothy_zone79_end:

    // Reuse loaded A windows across the active coefficient pairs.
slothy_zone80_begin:
    ldr q<window0>, [x3, #304]
    smull v<pair36>.2d, v<window0>.2s, v9.s[0]
    str q<pair36>, [x3, #2400]
slothy_zone80_end:

    // Initialize the integer carry and output word packers.
slothy_zone81_begin:
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone81_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone82_begin:
    ldr x<coefficient>, [x3, #640]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #648]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #656]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #0]
    lsr x6, x<digit_out>, #8
    ldr x<coefficient>, [x3, #664]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
    ldr x<coefficient>, [x3, #672]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #8]
    lsr x5, x<digit_out>, #16
    ldr x<coefficient>, [x3, #680]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
slothy_zone82_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone83_begin:
    ldr x<coefficient>, [x3, #688]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #16]
    lsr x6, x<digit_out>, #24
    ldr x<coefficient>, [x3, #696]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
    ldr x<coefficient>, [x3, #704]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #712]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #24]
    lsr x5, x<digit_out>, #4
    ldr x<coefficient>, [x3, #720]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #728]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #32]
    lsr x6, x<digit_out>, #12
slothy_zone83_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone84_begin:
    ldr x<coefficient>, [x3, #736]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #744]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #40]
    lsr x5, x<digit_out>, #20
    ldr x<coefficient>, [x3, #752]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #760]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #48]
    lsr x6, x<digit_out>, #28
    ldr x<coefficient>, [x3, #768]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #776]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
slothy_zone84_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone85_begin:
    ldr x<coefficient>, [x3, #784]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #56]
    lsr x5, x<digit_out>, #8
    ldr x<coefficient>, [x3, #792]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
    ldr x<coefficient>, [x3, #800]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #64]
    lsr x6, x<digit_out>, #16
    ldr x<coefficient>, [x3, #808]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
    ldr x<coefficient>, [x3, #816]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #72]
    lsr x5, x<digit_out>, #24
    ldr x<coefficient>, [x3, #824]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
slothy_zone85_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone86_begin:
    ldr x<coefficient>, [x3, #832]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #840]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #80]
    lsr x6, x<digit_out>, #4
    ldr x<coefficient>, [x3, #848]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #856]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #88]
    lsr x5, x<digit_out>, #12
    ldr x<coefficient>, [x3, #864]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #872]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #96]
    lsr x6, x<digit_out>, #20
slothy_zone86_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone87_begin:
    ldr x<coefficient>, [x3, #880]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #888]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #104]
    lsr x5, x<digit_out>, #28
    ldr x<coefficient>, [x3, #896]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #904]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #912]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #112]
    lsr x6, x<digit_out>, #8
    ldr x<coefficient>, [x3, #920]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
slothy_zone87_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone88_begin:
    ldr x<coefficient>, [x3, #928]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #120]
    lsr x5, x<digit_out>, #16
    ldr x<coefficient>, [x3, #936]
    ldr x<term>, [x3, #640]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1232]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1824]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    ldr x<coefficient>, [x3, #944]
    ldr x<term>, [x3, #648]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1240]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1832]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #128]
    lsr x6, x<digit_out>, #24
    ldr x<coefficient>, [x3, #952]
    ldr x<term>, [x3, #656]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1248]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1840]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
    ldr x<coefficient>, [x3, #960]
    ldr x<term>, [x3, #664]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1256]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1848]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #968]
    ldr x<term>, [x3, #672]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1264]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1856]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #136]
    lsr x5, x<digit_out>, #4
slothy_zone88_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone89_begin:
    ldr x<coefficient>, [x3, #976]
    ldr x<term>, [x3, #680]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1272]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1864]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #984]
    ldr x<term>, [x3, #688]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1280]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1872]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #144]
    lsr x6, x<digit_out>, #12
    ldr x<coefficient>, [x3, #992]
    ldr x<term>, [x3, #696]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1288]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1880]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #1000]
    ldr x<term>, [x3, #704]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1296]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1888]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #152]
    lsr x5, x<digit_out>, #20
    ldr x<coefficient>, [x3, #1008]
    ldr x<term>, [x3, #712]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1304]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1896]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #1016]
    ldr x<term>, [x3, #720]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1312]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1904]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #160]
    lsr x6, x<digit_out>, #28
slothy_zone89_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone90_begin:
    ldr x<coefficient>, [x3, #1024]
    ldr x<term>, [x3, #728]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1320]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1912]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #1032]
    ldr x<term>, [x3, #736]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1328]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1920]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #1040]
    ldr x<term>, [x3, #744]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1336]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1928]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #168]
    lsr x5, x<digit_out>, #8
    ldr x<coefficient>, [x3, #1048]
    ldr x<term>, [x3, #752]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1344]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1936]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
    ldr x<coefficient>, [x3, #1056]
    ldr x<term>, [x3, #760]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1352]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1944]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #176]
    lsr x6, x<digit_out>, #16
    ldr x<coefficient>, [x3, #1064]
    ldr x<term>, [x3, #768]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1360]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1952]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
slothy_zone90_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone91_begin:
    ldr x<coefficient>, [x3, #1072]
    ldr x<term>, [x3, #776]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1368]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1960]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #184]
    lsr x5, x<digit_out>, #24
    ldr x<coefficient>, [x3, #1080]
    ldr x<term>, [x3, #784]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1376]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1968]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
    ldr x<coefficient>, [x3, #1088]
    ldr x<term>, [x3, #792]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1384]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1976]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #1096]
    ldr x<term>, [x3, #800]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1392]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1984]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #192]
    lsr x6, x<digit_out>, #4
    ldr x<coefficient>, [x3, #1104]
    ldr x<term>, [x3, #808]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1400]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1992]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #1112]
    ldr x<term>, [x3, #816]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1408]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2000]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #200]
    lsr x5, x<digit_out>, #12
slothy_zone91_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone92_begin:
    ldr x<coefficient>, [x3, #1120]
    ldr x<term>, [x3, #824]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1416]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2008]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #1128]
    ldr x<term>, [x3, #832]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1424]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2016]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #208]
    lsr x6, x<digit_out>, #20
    ldr x<coefficient>, [x3, #1136]
    ldr x<term>, [x3, #840]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1432]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2024]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #1144]
    ldr x<term>, [x3, #848]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1440]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2032]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #216]
    lsr x5, x<digit_out>, #28
    ldr x<coefficient>, [x3, #1152]
    ldr x<term>, [x3, #856]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1448]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2040]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #1160]
    ldr x<term>, [x3, #864]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1456]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2048]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
slothy_zone92_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone93_begin:
    ldr x<coefficient>, [x3, #1168]
    ldr x<term>, [x3, #872]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1464]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2056]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #224]
    lsr x6, x<digit_out>, #8
    ldr x<coefficient>, [x3, #1176]
    ldr x<term>, [x3, #880]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1472]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2064]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
    ldr x<coefficient>, [x3, #1184]
    ldr x<term>, [x3, #888]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1480]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2072]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #232]
    lsr x5, x<digit_out>, #16
    ldr x<coefficient>, [x3, #1192]
    ldr x<term>, [x3, #896]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1488]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2080]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    ldr x<coefficient>, [x3, #1200]
    ldr x<term>, [x3, #904]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1496]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2088]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #240]
    lsr x6, x<digit_out>, #24
    ldr x<coefficient>, [x3, #1208]
    ldr x<term>, [x3, #912]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1504]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2096]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
slothy_zone93_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone94_begin:
    ldr x<coefficient>, [x3, #1216]
    ldr x<term>, [x3, #920]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1512]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2104]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #928]
    ldr x<term>, [x3, #1520]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2112]
    sub x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #248]
    lsr x5, x<digit_out>, #4
    ldr x<coefficient>, [x3, #936]
    ldr x<term>, [x3, #1528]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2120]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1232]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #944]
    ldr x<term>, [x3, #1536]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2128]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1240]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #256]
    lsr x6, x<digit_out>, #12
    ldr x<coefficient>, [x3, #952]
    ldr x<term>, [x3, #1544]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2136]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1248]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #960]
    ldr x<term>, [x3, #1552]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2144]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1256]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #264]
    lsr x5, x<digit_out>, #20
slothy_zone94_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone95_begin:
    ldr x<coefficient>, [x3, #968]
    ldr x<term>, [x3, #1560]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2152]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1264]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #976]
    ldr x<term>, [x3, #1568]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2160]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1272]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #272]
    lsr x6, x<digit_out>, #28
    ldr x<coefficient>, [x3, #984]
    ldr x<term>, [x3, #1576]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2168]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1280]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #992]
    ldr x<term>, [x3, #1584]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2176]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1288]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #1000]
    ldr x<term>, [x3, #1592]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2184]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1296]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #280]
    lsr x5, x<digit_out>, #8
    ldr x<coefficient>, [x3, #1008]
    ldr x<term>, [x3, #1600]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2192]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1304]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
slothy_zone95_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone96_begin:
    ldr x<coefficient>, [x3, #1016]
    ldr x<term>, [x3, #1608]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2200]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1312]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #288]
    lsr x6, x<digit_out>, #16
    ldr x<coefficient>, [x3, #1024]
    ldr x<term>, [x3, #1616]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2208]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1320]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
    ldr x<coefficient>, [x3, #1032]
    ldr x<term>, [x3, #1624]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2216]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1328]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #296]
    lsr x5, x<digit_out>, #24
    ldr x<coefficient>, [x3, #1040]
    ldr x<term>, [x3, #1632]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2224]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1336]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
    ldr x<coefficient>, [x3, #1048]
    ldr x<term>, [x3, #1640]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2232]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1344]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #1056]
    ldr x<term>, [x3, #1648]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2240]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1352]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #304]
    lsr x6, x<digit_out>, #4
slothy_zone96_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone97_begin:
    ldr x<coefficient>, [x3, #1064]
    ldr x<term>, [x3, #1656]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2248]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1360]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #1072]
    ldr x<term>, [x3, #1664]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2256]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1368]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #312]
    lsr x5, x<digit_out>, #12
    ldr x<coefficient>, [x3, #1080]
    ldr x<term>, [x3, #1672]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2264]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1376]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #1088]
    ldr x<term>, [x3, #1680]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2272]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1384]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #320]
    lsr x6, x<digit_out>, #20
    ldr x<coefficient>, [x3, #1096]
    ldr x<term>, [x3, #1688]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2280]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1392]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #1104]
    ldr x<term>, [x3, #1696]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2288]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1400]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #328]
    lsr x5, x<digit_out>, #28
slothy_zone97_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone98_begin:
    ldr x<coefficient>, [x3, #1112]
    ldr x<term>, [x3, #1704]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2296]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1408]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #1120]
    ldr x<term>, [x3, #1712]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2304]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1416]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #1128]
    ldr x<term>, [x3, #1720]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2312]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1424]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #336]
    lsr x6, x<digit_out>, #8
    ldr x<coefficient>, [x3, #1136]
    ldr x<term>, [x3, #1728]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2320]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1432]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
    ldr x<coefficient>, [x3, #1144]
    ldr x<term>, [x3, #1736]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2328]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1440]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #344]
    lsr x5, x<digit_out>, #16
    ldr x<coefficient>, [x3, #1152]
    ldr x<term>, [x3, #1744]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2336]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1448]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
slothy_zone98_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone99_begin:
    ldr x<coefficient>, [x3, #1160]
    ldr x<term>, [x3, #1752]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2344]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1456]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #352]
    lsr x6, x<digit_out>, #24
    ldr x<coefficient>, [x3, #1168]
    ldr x<term>, [x3, #1760]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2352]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1464]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
    ldr x<coefficient>, [x3, #1176]
    ldr x<term>, [x3, #1768]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2360]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1472]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #1184]
    ldr x<term>, [x3, #1776]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2368]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1480]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #360]
    lsr x5, x<digit_out>, #4
    ldr x<coefficient>, [x3, #1192]
    ldr x<term>, [x3, #1784]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2376]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1488]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #1200]
    ldr x<term>, [x3, #1792]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2384]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1496]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #368]
    lsr x6, x<digit_out>, #12
slothy_zone99_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone100_begin:
    ldr x<coefficient>, [x3, #1208]
    ldr x<term>, [x3, #1800]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2392]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1504]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #1216]
    ldr x<term>, [x3, #1808]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #2400]
    sub x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1512]
    add x<coefficient>, x<coefficient>, x<term>
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #376]
    lsr x5, x<digit_out>, #20
    ldr x<coefficient>, [x3, #1520]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #1528]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #384]
    lsr x6, x<digit_out>, #28
    ldr x<coefficient>, [x3, #1536]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #1544]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
slothy_zone100_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone101_begin:
    ldr x<coefficient>, [x3, #1552]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #392]
    lsr x5, x<digit_out>, #8
    ldr x<coefficient>, [x3, #1560]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #20
    ldr x<coefficient>, [x3, #1568]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #400]
    lsr x6, x<digit_out>, #16
    ldr x<coefficient>, [x3, #1576]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #12
    ldr x<coefficient>, [x3, #1584]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #408]
    lsr x5, x<digit_out>, #24
    ldr x<coefficient>, [x3, #1592]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #4
slothy_zone101_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone102_begin:
    ldr x<coefficient>, [x3, #1600]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #1608]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #416]
    lsr x6, x<digit_out>, #4
    ldr x<coefficient>, [x3, #1616]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #1624]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #424]
    lsr x5, x<digit_out>, #12
    ldr x<coefficient>, [x3, #1632]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #1640]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #432]
    lsr x6, x<digit_out>, #20
slothy_zone102_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone103_begin:
    ldr x<coefficient>, [x3, #1648]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #1656]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #440]
    lsr x5, x<digit_out>, #28
    ldr x<coefficient>, [x3, #1664]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #1672]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #1680]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #448]
    lsr x6, x<digit_out>, #8
    ldr x<coefficient>, [x3, #1688]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #20
slothy_zone103_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone104_begin:
    ldr x<coefficient>, [x3, #1696]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #456]
    lsr x5, x<digit_out>, #16
    ldr x<coefficient>, [x3, #1704]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #12
    ldr x<coefficient>, [x3, #1712]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #464]
    lsr x6, x<digit_out>, #24
    ldr x<coefficient>, [x3, #1720]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #4
    ldr x<coefficient>, [x3, #1728]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #1736]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #472]
    lsr x5, x<digit_out>, #4
slothy_zone104_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone105_begin:
    ldr x<coefficient>, [x3, #1744]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #1752]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #480]
    lsr x6, x<digit_out>, #12
    ldr x<coefficient>, [x3, #1760]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #1768]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #488]
    lsr x5, x<digit_out>, #20
    ldr x<coefficient>, [x3, #1776]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #8
    ldr x<coefficient>, [x3, #1784]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #496]
    lsr x6, x<digit_out>, #28
slothy_zone105_end:

    // Recombine the raw coefficients before the single integer carry pass.
slothy_zone106_begin:
    ldr x<coefficient>, [x3, #1792]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #1800]
    add x4, x<coefficient>, x4, lsr #28
    and x<digit_out>, x4, #0xfffffff
    orr x6, x6, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #1808]
    add x4, x<coefficient>, x4, lsr #28
    orr x6, x6, x4, lsl #56
    str x6, [x0, #504]
slothy_zone106_end:
    add sp, sp, #2576
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
