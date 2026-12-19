// @id: mull_2048bits__10
// @tags: karatsuba, coefficient-domain, mixed-parity, neon, fmov-pack
// @parent: mull_2048bits__9
// @note: Fuse vector diagonals and scalar parity sums in tiles of 2; packed sums True.
// @region-live-gprs: x3, x4, x5, x6
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24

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
    sub sp, sp, #2736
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

    // Cache the right operand's coefficient groups.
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

    // Load the left coefficients and stage both parity sums.
slothy_zone9_begin:
    ldr q10, [x3, #0]
    addp v<sums>.4s, v10.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2576]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2656]
    ldr q11, [x3, #16]
    addp v<sums>.4s, v11.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2584]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2664]
    ldr q12, [x3, #32]
    addp v<sums>.4s, v12.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2592]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2672]
    ldr q13, [x3, #48]
    addp v<sums>.4s, v13.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2600]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2680]
    ldr q14, [x3, #64]
    addp v<sums>.4s, v14.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2608]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2688]
    ldr q15, [x3, #80]
    addp v<sums>.4s, v15.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2616]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2696]
    ldr q16, [x3, #96]
    addp v<sums>.4s, v16.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2624]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2704]
    ldr q17, [x3, #112]
    addp v<sums>.4s, v17.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2632]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2712]
    ldr q18, [x3, #128]
    addp v<sums>.4s, v18.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2640]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2720]
    ldr q19, [x3, #144]
    addp v<sums>.4s, v19.4s, v9.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2648]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2728]
    ext v20.16b, v10.16b, v10.16b, #8
    ext v21.16b, v11.16b, v11.16b, #8
    ext v22.16b, v12.16b, v12.16b, #8
    ext v23.16b, v13.16b, v13.16b, #8
    ext v24.16b, v14.16b, v14.16b, #8
    mov x4, #0
slothy_zone9_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone10_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag0>.2d, v10.2s, v0.2s
    ldr x<sum_1_0>, [x3, #2656]
    smull x<scalar0>, w<sum_0_0>, w<sum_1_0>
    smull2 v<diag1>.2d, v20.4s, v0.4s
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smull x<scalar1>, w<sum_0_0>, w<odd_sum_1_1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v20.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w<sum_1_0>, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #640]
    umov x4, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #648]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #656]
    umov x4, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #664]
slothy_zone10_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone11_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag2>.2d, v10.2s, v1.2s
    ldr x<sum_1_1>, [x3, #2664]
    smull x<scalar2>, w<sum_0_0>, w<sum_1_1>
    smull2 v<diag3>.2d, v20.4s, v1.4s
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smull x<scalar3>, w<sum_0_0>, w<odd_sum_1_3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v10.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<odd_sum_1_1>, x<scalar2>
    smlal v<diag3>.2d, v20.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w<sum_1_1>, x<scalar3>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag2>.2d, v11.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w<sum_1_0>, x<scalar2>
    smlal2 v<diag3>.2d, v21.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<odd_sum_1_1>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v21.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w<sum_1_0>, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #672]
    umov x4, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #680]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #688]
    umov x4, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #696]
slothy_zone11_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone12_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag4>.2d, v10.2s, v2.2s
    ldr x<sum_1_2>, [x3, #2672]
    smull x<scalar4>, w<sum_0_0>, w<sum_1_2>
    smull2 v<diag5>.2d, v20.4s, v2.4s
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smull x<scalar5>, w<sum_0_0>, w<odd_sum_1_5>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v10.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<odd_sum_1_3>, x<scalar4>
    smlal v<diag5>.2d, v20.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w<sum_1_2>, x<scalar5>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag4>.2d, v11.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w<sum_1_1>, x<scalar4>
    smlal2 v<diag5>.2d, v21.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<odd_sum_1_3>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v11.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<odd_sum_1_1>, x<scalar4>
    smlal v<diag5>.2d, v21.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w<sum_1_1>, x<scalar5>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag4>.2d, v12.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w<sum_1_0>, x<scalar4>
    smlal2 v<diag5>.2d, v22.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<odd_sum_1_1>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v22.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w<sum_1_0>, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #704]
    umov x4, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #712]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #720]
    umov x4, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #728]
slothy_zone12_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone13_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag6>.2d, v10.2s, v3.2s
    ldr x<sum_1_3>, [x3, #2680]
    smull x<scalar6>, w<sum_0_0>, w<sum_1_3>
    smull2 v<diag7>.2d, v20.4s, v3.4s
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smull x<scalar7>, w<sum_0_0>, w<odd_sum_1_7>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v10.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<odd_sum_1_5>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w<sum_1_3>, x<scalar7>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag6>.2d, v11.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w<sum_1_2>, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<odd_sum_1_5>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v11.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<odd_sum_1_3>, x<scalar6>
    smlal v<diag7>.2d, v21.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w<sum_1_2>, x<scalar7>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag6>.2d, v12.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w<sum_1_1>, x<scalar6>
    smlal2 v<diag7>.2d, v22.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<odd_sum_1_3>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v12.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<odd_sum_1_1>, x<scalar6>
    smlal v<diag7>.2d, v22.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w<sum_1_1>, x<scalar7>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag6>.2d, v13.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w<sum_1_0>, x<scalar6>
    smlal2 v<diag7>.2d, v23.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<odd_sum_1_1>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal v<diag7>.2d, v23.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w<sum_1_0>, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #736]
    umov x4, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #744]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #752]
    umov x4, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #760]
slothy_zone13_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone14_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag8>.2d, v10.2s, v4.2s
    ldr x<sum_1_4>, [x3, #2688]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v20.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v10.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag8>.2d, v11.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w<sum_1_3>, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<odd_sum_1_7>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v11.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<odd_sum_1_5>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w<sum_1_3>, x<scalar9>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag8>.2d, v12.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w<sum_1_2>, x<scalar8>
    smlal2 v<diag9>.2d, v22.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<odd_sum_1_5>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v12.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<odd_sum_1_3>, x<scalar8>
    smlal v<diag9>.2d, v22.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w<sum_1_2>, x<scalar9>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag8>.2d, v13.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w<sum_1_1>, x<scalar8>
    smlal2 v<diag9>.2d, v23.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<odd_sum_1_3>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag8>.2d, v13.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<odd_sum_1_1>, x<scalar8>
    smlal v<diag9>.2d, v23.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w<sum_1_1>, x<scalar9>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag8>.2d, v14.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w<sum_1_0>, x<scalar8>
    smlal2 v<diag9>.2d, v24.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<odd_sum_1_1>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal v<diag9>.2d, v24.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w<sum_1_0>, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #768]
    umov x4, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #776]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #784]
    umov x4, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #792]
slothy_zone14_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone15_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag10>.2d, v10.2s, v5.2s
    ldr x<sum_1_5>, [x3, #2696]
    smull x<scalar10>, w<sum_0_0>, w<sum_1_5>
    smull2 v<diag11>.2d, v20.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w<sum_1_5>, x<scalar11>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag10>.2d, v11.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v11.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag10>.2d, v12.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w<sum_1_3>, x<scalar10>
    smlal2 v<diag11>.2d, v22.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<odd_sum_1_7>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v12.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<odd_sum_1_5>, x<scalar10>
    smlal v<diag11>.2d, v22.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w<sum_1_3>, x<scalar11>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag10>.2d, v13.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w<sum_1_2>, x<scalar10>
    smlal2 v<diag11>.2d, v23.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<odd_sum_1_5>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag10>.2d, v13.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<odd_sum_1_3>, x<scalar10>
    smlal v<diag11>.2d, v23.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w<sum_1_2>, x<scalar11>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag10>.2d, v14.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w<sum_1_1>, x<scalar10>
    smlal2 v<diag11>.2d, v24.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<odd_sum_1_3>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag10>.2d, v14.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<odd_sum_1_1>, x<scalar10>
    smlal v<diag11>.2d, v24.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w<sum_1_1>, x<scalar11>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag10>.2d, v15.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w<sum_1_0>, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<odd_sum_1_1>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w<sum_1_0>, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #800]
    umov x4, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #808]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #816]
    umov x4, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #824]
slothy_zone15_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone16_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag12>.2d, v10.2s, v6.2s
    ldr x<sum_1_6>, [x3, #2704]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v20.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag12>.2d, v11.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w<sum_1_5>, x<scalar13>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag12>.2d, v12.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v22.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v12.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v22.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag12>.2d, v13.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w<sum_1_3>, x<scalar12>
    smlal2 v<diag13>.2d, v23.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<odd_sum_1_7>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag12>.2d, v13.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<odd_sum_1_5>, x<scalar12>
    smlal v<diag13>.2d, v23.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w<sum_1_3>, x<scalar13>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag12>.2d, v14.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w<sum_1_2>, x<scalar12>
    smlal2 v<diag13>.2d, v24.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<odd_sum_1_5>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag12>.2d, v14.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<odd_sum_1_3>, x<scalar12>
    smlal v<diag13>.2d, v24.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w<sum_1_2>, x<scalar13>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w<sum_1_1>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<odd_sum_1_3>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag12>.2d, v15.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<odd_sum_1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w<sum_1_1>, x<scalar13>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag12>.2d, v16.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w<sum_1_0>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<odd_sum_1_1>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w<sum_1_0>, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #832]
    umov x4, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #840]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #848]
    umov x4, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #856]
slothy_zone16_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone17_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag14>.2d, v10.2s, v7.2s
    ldr x<sum_1_7>, [x3, #2712]
    smull x<scalar14>, w<sum_0_0>, w<sum_1_7>
    smull2 v<diag15>.2d, v20.4s, v7.4s
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w<sum_1_7>, x<scalar15>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag14>.2d, v11.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag14>.2d, v12.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v22.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v22.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w<sum_1_5>, x<scalar15>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag14>.2d, v13.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v23.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag14>.2d, v13.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v23.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag14>.2d, v14.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w<sum_1_3>, x<scalar14>
    smlal2 v<diag15>.2d, v24.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<odd_sum_1_7>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag14>.2d, v14.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<odd_sum_1_5>, x<scalar14>
    smlal v<diag15>.2d, v24.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w<sum_1_3>, x<scalar15>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w<sum_1_2>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<odd_sum_1_5>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<odd_sum_1_3>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w<sum_1_2>, x<scalar15>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w<sum_1_1>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<odd_sum_1_3>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag14>.2d, v16.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<odd_sum_1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w<sum_1_1>, x<scalar15>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag14>.2d, v17.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w<sum_1_0>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<odd_sum_1_1>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w<sum_1_0>, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #864]
    umov x4, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #872]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #880]
    umov x4, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #888]
slothy_zone17_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone18_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag16>.2d, v10.2s, v8.2s
    ldr x<sum_1_8>, [x3, #2720]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v20.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v10.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag16>.2d, v11.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w<sum_1_7>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w<sum_1_7>, x<scalar17>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag16>.2d, v12.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v22.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v22.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag16>.2d, v13.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v23.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag16>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v23.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w<sum_1_5>, x<scalar17>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag16>.2d, v14.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v24.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag16>.2d, v14.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v24.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w<sum_1_3>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<odd_sum_1_7>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<odd_sum_1_5>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w<sum_1_3>, x<scalar17>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w<sum_1_2>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<odd_sum_1_5>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<odd_sum_1_3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w<sum_1_2>, x<scalar17>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w<sum_1_1>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<odd_sum_1_3>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag16>.2d, v17.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<odd_sum_1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w<sum_1_1>, x<scalar17>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag16>.2d, v18.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w<sum_1_0>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<odd_sum_1_1>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w<sum_1_0>, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #896]
    umov x4, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #904]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #912]
    umov x4, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #920]
slothy_zone18_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone19_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag18>.2d, v10.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar18>, w<sum_0_0>, w<sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag18>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>, x<scalar18>
    smull v<diag19>.2d, v20.2s, v9.2s
    smull x<scalar19>, w<odd_sum_0_1>, w<sum_1_9>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag18>.2d, v11.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v8.4s
    smaddl x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>, x<scalar19>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v11.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag18>.2d, v12.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w<sum_1_7>, x<scalar18>
    smlal2 v<diag19>.2d, v22.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v22.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w<sum_1_7>, x<scalar19>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag18>.2d, v13.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v23.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag18>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v23.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag18>.2d, v14.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v24.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag18>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v24.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w<sum_1_5>, x<scalar19>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w<sum_1_3>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<odd_sum_1_7>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<odd_sum_1_5>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w<sum_1_3>, x<scalar19>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w<sum_1_2>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<odd_sum_1_5>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<odd_sum_1_3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w<sum_1_2>, x<scalar19>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag18>.2d, v18.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w<sum_1_1>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<odd_sum_1_3>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag18>.2d, v18.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<odd_sum_1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w<sum_1_1>, x<scalar19>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag18>.2d, v19.2s, v0.2s
    smaddl x<scalar18>, w<sum_0_9>, w<sum_1_0>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar19>, w<sum_0_9>, w<odd_sum_1_1>, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #928]
    umov x4, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #936]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #944]
    umov x4, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #952]
slothy_zone19_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone20_begin:
    ldr x<sum_0_1>, [x3, #2584]
    smull v<diag20>.2d, v11.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar20>, w<sum_0_1>, w<sum_1_9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag20>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>, x<scalar20>
    smull v<diag21>.2d, v21.2s, v9.2s
    smull x<scalar21>, w<odd_sum_0_3>, w<sum_1_9>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag20>.2d, v12.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smlal2 v<diag21>.2d, v22.4s, v8.4s
    smaddl x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>, x<scalar21>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v12.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v22.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag20>.2d, v13.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w<sum_1_7>, x<scalar20>
    smlal2 v<diag21>.2d, v23.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag20>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v23.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w<sum_1_7>, x<scalar21>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag20>.2d, v14.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v24.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag20>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v24.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w<sum_1_5>, x<scalar21>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w<sum_1_3>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<odd_sum_1_7>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<odd_sum_1_5>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w<sum_1_3>, x<scalar21>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag20>.2d, v18.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w<sum_1_2>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<odd_sum_1_5>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag20>.2d, v18.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<odd_sum_1_3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w<sum_1_2>, x<scalar21>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag20>.2d, v19.2s, v1.2s
    smaddl x<scalar20>, w<sum_0_9>, w<sum_1_1>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar21>, w<sum_0_9>, w<odd_sum_1_3>, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #960]
    umov x4, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #968]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #976]
    umov x4, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #984]
slothy_zone20_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone21_begin:
    ldr x<sum_0_2>, [x3, #2592]
    smull v<diag22>.2d, v12.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar22>, w<sum_0_2>, w<sum_1_9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag22>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>, x<scalar22>
    smull v<diag23>.2d, v22.2s, v9.2s
    smull x<scalar23>, w<odd_sum_0_5>, w<sum_1_9>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag22>.2d, v13.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smlal2 v<diag23>.2d, v23.4s, v8.4s
    smaddl x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>, x<scalar23>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag22>.2d, v13.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v23.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag22>.2d, v14.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w<sum_1_7>, x<scalar22>
    smlal2 v<diag23>.2d, v24.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag22>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v24.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w<sum_1_7>, x<scalar23>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w<sum_1_5>, x<scalar23>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag22>.2d, v18.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w<sum_1_3>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<odd_sum_1_7>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag22>.2d, v18.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<odd_sum_1_5>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w<sum_1_3>, x<scalar23>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag22>.2d, v19.2s, v2.2s
    smaddl x<scalar22>, w<sum_0_9>, w<sum_1_2>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar23>, w<sum_0_9>, w<odd_sum_1_5>, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #992]
    umov x4, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1000]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1008]
    umov x4, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1016]
slothy_zone21_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone22_begin:
    ldr x<sum_0_3>, [x3, #2600]
    smull v<diag24>.2d, v13.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar24>, w<sum_0_3>, w<sum_1_9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag24>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>, x<scalar24>
    smull v<diag25>.2d, v23.2s, v9.2s
    smull x<scalar25>, w<odd_sum_0_7>, w<sum_1_9>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag24>.2d, v14.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smlal2 v<diag25>.2d, v24.4s, v8.4s
    smaddl x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>, x<scalar25>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag24>.2d, v14.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v24.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w<sum_1_7>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w<sum_1_7>, x<scalar25>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w<sum_1_5>, x<scalar25>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag24>.2d, v18.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag24>.2d, v18.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag24>.2d, v19.2s, v3.2s
    smaddl x<scalar24>, w<sum_0_9>, w<sum_1_3>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar25>, w<sum_0_9>, w<odd_sum_1_7>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1024]
    umov x4, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1032]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1040]
    umov x4, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1048]
slothy_zone22_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone23_begin:
    ldr x<sum_0_4>, [x3, #2608]
    smull v<diag26>.2d, v14.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar26>, w<sum_0_4>, w<sum_1_9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag26>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>, x<scalar26>
    smull v<diag27>.2d, v24.2s, v9.2s
    smull x<scalar27>, w<odd_sum_0_9>, w<sum_1_9>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>, x<scalar27>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w<sum_1_7>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w<sum_1_7>, x<scalar27>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag26>.2d, v18.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag26>.2d, v18.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w<sum_1_5>, x<scalar27>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag26>.2d, v19.2s, v4.2s
    smaddl x<scalar26>, w<sum_0_9>, w<sum_1_4>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar27>, w<sum_0_9>, w<odd_sum_1_9>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1056]
    umov x4, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1064]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1072]
    umov x4, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1080]
slothy_zone23_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone24_begin:
    ldr x<sum_0_5>, [x3, #2616]
    smull v<diag28>.2d, v15.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar28>, w<sum_0_5>, w<sum_1_9>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>, x<scalar28>
    smull v<diag29>.2d, v<rotated>.2s, v9.2s
    smull x<scalar29>, w<odd_sum_0_11>, w<sum_1_9>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>, x<scalar29>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w<sum_1_7>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w<sum_1_7>, x<scalar29>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag28>.2d, v18.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag28>.2d, v18.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag28>.2d, v19.2s, v5.2s
    smaddl x<scalar28>, w<sum_0_9>, w<sum_1_5>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar29>, w<sum_0_9>, w<odd_sum_1_11>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1088]
    umov x4, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1096]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1104]
    umov x4, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1112]
slothy_zone24_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone25_begin:
    ldr x<sum_0_6>, [x3, #2624]
    smull v<diag30>.2d, v16.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar30>, w<sum_0_6>, w<sum_1_9>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>, x<scalar30>
    smull v<diag31>.2d, v<rotated>.2s, v9.2s
    smull x<scalar31>, w<odd_sum_0_13>, w<sum_1_9>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>, x<scalar31>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag30>.2d, v18.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w<sum_1_7>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag30>.2d, v18.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w<sum_1_7>, x<scalar31>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag30>.2d, v19.2s, v6.2s
    smaddl x<scalar30>, w<sum_0_9>, w<sum_1_6>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar31>, w<sum_0_9>, w<odd_sum_1_13>, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1120]
    umov x4, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1128]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1136]
    umov x4, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1144]
slothy_zone25_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone26_begin:
    ldr x<sum_0_7>, [x3, #2632]
    smull v<diag32>.2d, v17.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar32>, w<sum_0_7>, w<sum_1_9>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>, x<scalar32>
    smull v<diag33>.2d, v<rotated>.2s, v9.2s
    smull x<scalar33>, w<odd_sum_0_15>, w<sum_1_9>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag32>.2d, v18.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smlal2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>, x<scalar33>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag32>.2d, v18.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag32>.2d, v19.2s, v7.2s
    smaddl x<scalar32>, w<sum_0_9>, w<sum_1_7>, x<scalar32>
    smlal2 v<diag33>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar33>, w<sum_0_9>, w<odd_sum_1_15>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1152]
    umov x4, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1160]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1168]
    umov x4, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1176]
slothy_zone26_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone27_begin:
    ldr x<sum_0_8>, [x3, #2640]
    smull v<diag34>.2d, v18.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar34>, w<sum_0_8>, w<sum_1_9>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag34>.2d, v18.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>, x<scalar34>
    smull v<diag35>.2d, v<rotated>.2s, v9.2s
    smull x<scalar35>, w<odd_sum_0_17>, w<sum_1_9>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag34>.2d, v19.2s, v8.2s
    smaddl x<scalar34>, w<sum_0_9>, w<sum_1_8>, x<scalar34>
    smlal2 v<diag35>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar35>, w<sum_0_9>, w<odd_sum_1_17>, x<scalar35>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1184]
    umov x4, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1192]
    umov x<low>, v<diag35>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1200]
    umov x4, v<diag35>.d[1]
    sub x<odd>, x<scalar35>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1208]
slothy_zone27_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone28_begin:
    ldr x<sum_0_9>, [x3, #2648]
    smull v<diag36>.2d, v19.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar36>, w<sum_0_9>, w<sum_1_9>
    umov x<low>, v<diag36>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1216]
    umov x4, v<diag36>.d[1]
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

    // Cache the right operand's coefficient groups.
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

    // Load the left coefficients and stage both parity sums.
slothy_zone38_begin:
    ldr q10, [x3, #160]
    addp v<sums>.4s, v10.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2576]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2656]
    ldr q11, [x3, #176]
    addp v<sums>.4s, v11.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2584]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2664]
    ldr q12, [x3, #192]
    addp v<sums>.4s, v12.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2592]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2672]
    ldr q13, [x3, #208]
    addp v<sums>.4s, v13.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2600]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2680]
    ldr q14, [x3, #224]
    addp v<sums>.4s, v14.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2608]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2688]
    ldr q15, [x3, #240]
    addp v<sums>.4s, v15.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2616]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2696]
    ldr q16, [x3, #256]
    addp v<sums>.4s, v16.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2624]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2704]
    ldr q17, [x3, #272]
    addp v<sums>.4s, v17.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2632]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2712]
    ldr q18, [x3, #288]
    addp v<sums>.4s, v18.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2640]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2720]
    ldr q19, [x3, #304]
    addp v<sums>.4s, v19.4s, v9.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2648]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2728]
    ext v20.16b, v10.16b, v10.16b, #8
    ext v21.16b, v11.16b, v11.16b, #8
    ext v22.16b, v12.16b, v12.16b, #8
    ext v23.16b, v13.16b, v13.16b, #8
    ext v24.16b, v14.16b, v14.16b, #8
    mov x4, #0
slothy_zone38_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone39_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag0>.2d, v10.2s, v0.2s
    ldr x<sum_1_0>, [x3, #2656]
    smull x<scalar0>, w<sum_0_0>, w<sum_1_0>
    smull2 v<diag1>.2d, v20.4s, v0.4s
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smull x<scalar1>, w<sum_0_0>, w<odd_sum_1_1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v20.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w<sum_1_0>, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1232]
    umov x4, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1240]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1248]
    umov x4, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1256]
slothy_zone39_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone40_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag2>.2d, v10.2s, v1.2s
    ldr x<sum_1_1>, [x3, #2664]
    smull x<scalar2>, w<sum_0_0>, w<sum_1_1>
    smull2 v<diag3>.2d, v20.4s, v1.4s
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smull x<scalar3>, w<sum_0_0>, w<odd_sum_1_3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v10.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<odd_sum_1_1>, x<scalar2>
    smlal v<diag3>.2d, v20.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w<sum_1_1>, x<scalar3>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag2>.2d, v11.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w<sum_1_0>, x<scalar2>
    smlal2 v<diag3>.2d, v21.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<odd_sum_1_1>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v21.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w<sum_1_0>, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1264]
    umov x4, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1272]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1280]
    umov x4, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1288]
slothy_zone40_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone41_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag4>.2d, v10.2s, v2.2s
    ldr x<sum_1_2>, [x3, #2672]
    smull x<scalar4>, w<sum_0_0>, w<sum_1_2>
    smull2 v<diag5>.2d, v20.4s, v2.4s
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smull x<scalar5>, w<sum_0_0>, w<odd_sum_1_5>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v10.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<odd_sum_1_3>, x<scalar4>
    smlal v<diag5>.2d, v20.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w<sum_1_2>, x<scalar5>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag4>.2d, v11.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w<sum_1_1>, x<scalar4>
    smlal2 v<diag5>.2d, v21.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<odd_sum_1_3>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v11.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<odd_sum_1_1>, x<scalar4>
    smlal v<diag5>.2d, v21.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w<sum_1_1>, x<scalar5>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag4>.2d, v12.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w<sum_1_0>, x<scalar4>
    smlal2 v<diag5>.2d, v22.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<odd_sum_1_1>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v22.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w<sum_1_0>, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1296]
    umov x4, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1304]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1312]
    umov x4, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1320]
slothy_zone41_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone42_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag6>.2d, v10.2s, v3.2s
    ldr x<sum_1_3>, [x3, #2680]
    smull x<scalar6>, w<sum_0_0>, w<sum_1_3>
    smull2 v<diag7>.2d, v20.4s, v3.4s
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smull x<scalar7>, w<sum_0_0>, w<odd_sum_1_7>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v10.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<odd_sum_1_5>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w<sum_1_3>, x<scalar7>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag6>.2d, v11.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w<sum_1_2>, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<odd_sum_1_5>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v11.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<odd_sum_1_3>, x<scalar6>
    smlal v<diag7>.2d, v21.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w<sum_1_2>, x<scalar7>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag6>.2d, v12.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w<sum_1_1>, x<scalar6>
    smlal2 v<diag7>.2d, v22.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<odd_sum_1_3>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v12.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<odd_sum_1_1>, x<scalar6>
    smlal v<diag7>.2d, v22.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w<sum_1_1>, x<scalar7>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag6>.2d, v13.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w<sum_1_0>, x<scalar6>
    smlal2 v<diag7>.2d, v23.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<odd_sum_1_1>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal v<diag7>.2d, v23.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w<sum_1_0>, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1328]
    umov x4, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1336]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1344]
    umov x4, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1352]
slothy_zone42_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone43_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag8>.2d, v10.2s, v4.2s
    ldr x<sum_1_4>, [x3, #2688]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v20.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v10.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag8>.2d, v11.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w<sum_1_3>, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<odd_sum_1_7>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v11.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<odd_sum_1_5>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w<sum_1_3>, x<scalar9>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag8>.2d, v12.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w<sum_1_2>, x<scalar8>
    smlal2 v<diag9>.2d, v22.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<odd_sum_1_5>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v12.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<odd_sum_1_3>, x<scalar8>
    smlal v<diag9>.2d, v22.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w<sum_1_2>, x<scalar9>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag8>.2d, v13.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w<sum_1_1>, x<scalar8>
    smlal2 v<diag9>.2d, v23.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<odd_sum_1_3>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag8>.2d, v13.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<odd_sum_1_1>, x<scalar8>
    smlal v<diag9>.2d, v23.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w<sum_1_1>, x<scalar9>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag8>.2d, v14.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w<sum_1_0>, x<scalar8>
    smlal2 v<diag9>.2d, v24.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<odd_sum_1_1>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal v<diag9>.2d, v24.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w<sum_1_0>, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1360]
    umov x4, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1368]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1376]
    umov x4, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1384]
slothy_zone43_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone44_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag10>.2d, v10.2s, v5.2s
    ldr x<sum_1_5>, [x3, #2696]
    smull x<scalar10>, w<sum_0_0>, w<sum_1_5>
    smull2 v<diag11>.2d, v20.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w<sum_1_5>, x<scalar11>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag10>.2d, v11.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v11.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag10>.2d, v12.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w<sum_1_3>, x<scalar10>
    smlal2 v<diag11>.2d, v22.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<odd_sum_1_7>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v12.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<odd_sum_1_5>, x<scalar10>
    smlal v<diag11>.2d, v22.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w<sum_1_3>, x<scalar11>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag10>.2d, v13.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w<sum_1_2>, x<scalar10>
    smlal2 v<diag11>.2d, v23.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<odd_sum_1_5>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag10>.2d, v13.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<odd_sum_1_3>, x<scalar10>
    smlal v<diag11>.2d, v23.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w<sum_1_2>, x<scalar11>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag10>.2d, v14.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w<sum_1_1>, x<scalar10>
    smlal2 v<diag11>.2d, v24.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<odd_sum_1_3>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag10>.2d, v14.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<odd_sum_1_1>, x<scalar10>
    smlal v<diag11>.2d, v24.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w<sum_1_1>, x<scalar11>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag10>.2d, v15.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w<sum_1_0>, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<odd_sum_1_1>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w<sum_1_0>, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1392]
    umov x4, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1400]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1408]
    umov x4, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1416]
slothy_zone44_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone45_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag12>.2d, v10.2s, v6.2s
    ldr x<sum_1_6>, [x3, #2704]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v20.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag12>.2d, v11.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w<sum_1_5>, x<scalar13>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag12>.2d, v12.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v22.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v12.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v22.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag12>.2d, v13.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w<sum_1_3>, x<scalar12>
    smlal2 v<diag13>.2d, v23.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<odd_sum_1_7>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag12>.2d, v13.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<odd_sum_1_5>, x<scalar12>
    smlal v<diag13>.2d, v23.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w<sum_1_3>, x<scalar13>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag12>.2d, v14.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w<sum_1_2>, x<scalar12>
    smlal2 v<diag13>.2d, v24.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<odd_sum_1_5>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag12>.2d, v14.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<odd_sum_1_3>, x<scalar12>
    smlal v<diag13>.2d, v24.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w<sum_1_2>, x<scalar13>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w<sum_1_1>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<odd_sum_1_3>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag12>.2d, v15.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<odd_sum_1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w<sum_1_1>, x<scalar13>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag12>.2d, v16.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w<sum_1_0>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<odd_sum_1_1>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w<sum_1_0>, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1424]
    umov x4, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1432]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1440]
    umov x4, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1448]
slothy_zone45_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone46_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag14>.2d, v10.2s, v7.2s
    ldr x<sum_1_7>, [x3, #2712]
    smull x<scalar14>, w<sum_0_0>, w<sum_1_7>
    smull2 v<diag15>.2d, v20.4s, v7.4s
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w<sum_1_7>, x<scalar15>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag14>.2d, v11.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag14>.2d, v12.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v22.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v22.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w<sum_1_5>, x<scalar15>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag14>.2d, v13.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v23.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag14>.2d, v13.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v23.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag14>.2d, v14.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w<sum_1_3>, x<scalar14>
    smlal2 v<diag15>.2d, v24.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<odd_sum_1_7>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag14>.2d, v14.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<odd_sum_1_5>, x<scalar14>
    smlal v<diag15>.2d, v24.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w<sum_1_3>, x<scalar15>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w<sum_1_2>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<odd_sum_1_5>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<odd_sum_1_3>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w<sum_1_2>, x<scalar15>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w<sum_1_1>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<odd_sum_1_3>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag14>.2d, v16.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<odd_sum_1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w<sum_1_1>, x<scalar15>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag14>.2d, v17.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w<sum_1_0>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<odd_sum_1_1>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w<sum_1_0>, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1456]
    umov x4, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1464]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1472]
    umov x4, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1480]
slothy_zone46_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone47_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag16>.2d, v10.2s, v8.2s
    ldr x<sum_1_8>, [x3, #2720]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v20.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v10.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag16>.2d, v11.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w<sum_1_7>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w<sum_1_7>, x<scalar17>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag16>.2d, v12.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v22.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v22.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag16>.2d, v13.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v23.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag16>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v23.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w<sum_1_5>, x<scalar17>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag16>.2d, v14.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v24.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag16>.2d, v14.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v24.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w<sum_1_3>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<odd_sum_1_7>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<odd_sum_1_5>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w<sum_1_3>, x<scalar17>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w<sum_1_2>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<odd_sum_1_5>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<odd_sum_1_3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w<sum_1_2>, x<scalar17>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w<sum_1_1>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<odd_sum_1_3>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag16>.2d, v17.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<odd_sum_1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w<sum_1_1>, x<scalar17>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag16>.2d, v18.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w<sum_1_0>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<odd_sum_1_1>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w<sum_1_0>, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1488]
    umov x4, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1496]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1504]
    umov x4, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1512]
slothy_zone47_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone48_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag18>.2d, v10.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar18>, w<sum_0_0>, w<sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag18>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>, x<scalar18>
    smull v<diag19>.2d, v20.2s, v9.2s
    smull x<scalar19>, w<odd_sum_0_1>, w<sum_1_9>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag18>.2d, v11.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v8.4s
    smaddl x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>, x<scalar19>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v11.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag18>.2d, v12.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w<sum_1_7>, x<scalar18>
    smlal2 v<diag19>.2d, v22.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v22.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w<sum_1_7>, x<scalar19>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag18>.2d, v13.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v23.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag18>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v23.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag18>.2d, v14.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v24.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag18>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v24.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w<sum_1_5>, x<scalar19>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w<sum_1_3>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<odd_sum_1_7>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<odd_sum_1_5>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w<sum_1_3>, x<scalar19>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w<sum_1_2>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<odd_sum_1_5>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<odd_sum_1_3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w<sum_1_2>, x<scalar19>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag18>.2d, v18.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w<sum_1_1>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<odd_sum_1_3>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag18>.2d, v18.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<odd_sum_1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w<sum_1_1>, x<scalar19>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag18>.2d, v19.2s, v0.2s
    smaddl x<scalar18>, w<sum_0_9>, w<sum_1_0>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar19>, w<sum_0_9>, w<odd_sum_1_1>, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1520]
    umov x4, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1528]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1536]
    umov x4, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1544]
slothy_zone48_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone49_begin:
    ldr x<sum_0_1>, [x3, #2584]
    smull v<diag20>.2d, v11.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar20>, w<sum_0_1>, w<sum_1_9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag20>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>, x<scalar20>
    smull v<diag21>.2d, v21.2s, v9.2s
    smull x<scalar21>, w<odd_sum_0_3>, w<sum_1_9>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag20>.2d, v12.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smlal2 v<diag21>.2d, v22.4s, v8.4s
    smaddl x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>, x<scalar21>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v12.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v22.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag20>.2d, v13.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w<sum_1_7>, x<scalar20>
    smlal2 v<diag21>.2d, v23.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag20>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v23.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w<sum_1_7>, x<scalar21>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag20>.2d, v14.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v24.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag20>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v24.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w<sum_1_5>, x<scalar21>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w<sum_1_3>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<odd_sum_1_7>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<odd_sum_1_5>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w<sum_1_3>, x<scalar21>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag20>.2d, v18.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w<sum_1_2>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<odd_sum_1_5>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag20>.2d, v18.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<odd_sum_1_3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w<sum_1_2>, x<scalar21>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag20>.2d, v19.2s, v1.2s
    smaddl x<scalar20>, w<sum_0_9>, w<sum_1_1>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar21>, w<sum_0_9>, w<odd_sum_1_3>, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1552]
    umov x4, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1560]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1568]
    umov x4, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1576]
slothy_zone49_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone50_begin:
    ldr x<sum_0_2>, [x3, #2592]
    smull v<diag22>.2d, v12.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar22>, w<sum_0_2>, w<sum_1_9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag22>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>, x<scalar22>
    smull v<diag23>.2d, v22.2s, v9.2s
    smull x<scalar23>, w<odd_sum_0_5>, w<sum_1_9>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag22>.2d, v13.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smlal2 v<diag23>.2d, v23.4s, v8.4s
    smaddl x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>, x<scalar23>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag22>.2d, v13.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v23.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag22>.2d, v14.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w<sum_1_7>, x<scalar22>
    smlal2 v<diag23>.2d, v24.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag22>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v24.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w<sum_1_7>, x<scalar23>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w<sum_1_5>, x<scalar23>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag22>.2d, v18.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w<sum_1_3>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<odd_sum_1_7>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag22>.2d, v18.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<odd_sum_1_5>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w<sum_1_3>, x<scalar23>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag22>.2d, v19.2s, v2.2s
    smaddl x<scalar22>, w<sum_0_9>, w<sum_1_2>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar23>, w<sum_0_9>, w<odd_sum_1_5>, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1584]
    umov x4, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1592]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1600]
    umov x4, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1608]
slothy_zone50_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone51_begin:
    ldr x<sum_0_3>, [x3, #2600]
    smull v<diag24>.2d, v13.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar24>, w<sum_0_3>, w<sum_1_9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag24>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>, x<scalar24>
    smull v<diag25>.2d, v23.2s, v9.2s
    smull x<scalar25>, w<odd_sum_0_7>, w<sum_1_9>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag24>.2d, v14.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smlal2 v<diag25>.2d, v24.4s, v8.4s
    smaddl x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>, x<scalar25>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag24>.2d, v14.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v24.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w<sum_1_7>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w<sum_1_7>, x<scalar25>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w<sum_1_5>, x<scalar25>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag24>.2d, v18.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag24>.2d, v18.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag24>.2d, v19.2s, v3.2s
    smaddl x<scalar24>, w<sum_0_9>, w<sum_1_3>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar25>, w<sum_0_9>, w<odd_sum_1_7>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1616]
    umov x4, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1624]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1632]
    umov x4, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1640]
slothy_zone51_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone52_begin:
    ldr x<sum_0_4>, [x3, #2608]
    smull v<diag26>.2d, v14.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar26>, w<sum_0_4>, w<sum_1_9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag26>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>, x<scalar26>
    smull v<diag27>.2d, v24.2s, v9.2s
    smull x<scalar27>, w<odd_sum_0_9>, w<sum_1_9>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>, x<scalar27>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w<sum_1_7>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w<sum_1_7>, x<scalar27>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag26>.2d, v18.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag26>.2d, v18.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w<sum_1_5>, x<scalar27>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag26>.2d, v19.2s, v4.2s
    smaddl x<scalar26>, w<sum_0_9>, w<sum_1_4>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar27>, w<sum_0_9>, w<odd_sum_1_9>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1648]
    umov x4, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1656]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1664]
    umov x4, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1672]
slothy_zone52_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone53_begin:
    ldr x<sum_0_5>, [x3, #2616]
    smull v<diag28>.2d, v15.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar28>, w<sum_0_5>, w<sum_1_9>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>, x<scalar28>
    smull v<diag29>.2d, v<rotated>.2s, v9.2s
    smull x<scalar29>, w<odd_sum_0_11>, w<sum_1_9>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>, x<scalar29>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w<sum_1_7>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w<sum_1_7>, x<scalar29>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag28>.2d, v18.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag28>.2d, v18.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag28>.2d, v19.2s, v5.2s
    smaddl x<scalar28>, w<sum_0_9>, w<sum_1_5>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar29>, w<sum_0_9>, w<odd_sum_1_11>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1680]
    umov x4, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1688]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1696]
    umov x4, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1704]
slothy_zone53_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone54_begin:
    ldr x<sum_0_6>, [x3, #2624]
    smull v<diag30>.2d, v16.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar30>, w<sum_0_6>, w<sum_1_9>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>, x<scalar30>
    smull v<diag31>.2d, v<rotated>.2s, v9.2s
    smull x<scalar31>, w<odd_sum_0_13>, w<sum_1_9>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>, x<scalar31>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag30>.2d, v18.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w<sum_1_7>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag30>.2d, v18.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w<sum_1_7>, x<scalar31>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag30>.2d, v19.2s, v6.2s
    smaddl x<scalar30>, w<sum_0_9>, w<sum_1_6>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar31>, w<sum_0_9>, w<odd_sum_1_13>, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1712]
    umov x4, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1720]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1728]
    umov x4, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1736]
slothy_zone54_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone55_begin:
    ldr x<sum_0_7>, [x3, #2632]
    smull v<diag32>.2d, v17.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar32>, w<sum_0_7>, w<sum_1_9>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>, x<scalar32>
    smull v<diag33>.2d, v<rotated>.2s, v9.2s
    smull x<scalar33>, w<odd_sum_0_15>, w<sum_1_9>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag32>.2d, v18.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smlal2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>, x<scalar33>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag32>.2d, v18.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag32>.2d, v19.2s, v7.2s
    smaddl x<scalar32>, w<sum_0_9>, w<sum_1_7>, x<scalar32>
    smlal2 v<diag33>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar33>, w<sum_0_9>, w<odd_sum_1_15>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1744]
    umov x4, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1752]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1760]
    umov x4, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1768]
slothy_zone55_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone56_begin:
    ldr x<sum_0_8>, [x3, #2640]
    smull v<diag34>.2d, v18.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar34>, w<sum_0_8>, w<sum_1_9>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag34>.2d, v18.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>, x<scalar34>
    smull v<diag35>.2d, v<rotated>.2s, v9.2s
    smull x<scalar35>, w<odd_sum_0_17>, w<sum_1_9>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag34>.2d, v19.2s, v8.2s
    smaddl x<scalar34>, w<sum_0_9>, w<sum_1_8>, x<scalar34>
    smlal2 v<diag35>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar35>, w<sum_0_9>, w<odd_sum_1_17>, x<scalar35>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1776]
    umov x4, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1784]
    umov x<low>, v<diag35>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1792]
    umov x4, v<diag35>.d[1]
    sub x<odd>, x<scalar35>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1800]
slothy_zone56_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone57_begin:
    ldr x<sum_0_9>, [x3, #2648]
    smull v<diag36>.2d, v19.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar36>, w<sum_0_9>, w<sum_1_9>
    umov x<low>, v<diag36>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1808]
    umov x4, v<diag36>.d[1]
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

    // Cache the right operand's coefficient groups.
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

    // Load the left coefficients and stage both parity sums.
slothy_zone61_begin:
    ldr q10, [x3, #160]
    addp v<sums>.4s, v10.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2576]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2656]
    ldr q11, [x3, #176]
    addp v<sums>.4s, v11.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2584]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2664]
    ldr q12, [x3, #192]
    addp v<sums>.4s, v12.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2592]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2672]
    ldr q13, [x3, #208]
    addp v<sums>.4s, v13.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2600]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2680]
    ldr q14, [x3, #224]
    addp v<sums>.4s, v14.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2608]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2688]
    ldr q15, [x3, #240]
    addp v<sums>.4s, v15.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2616]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2696]
    ldr q16, [x3, #256]
    addp v<sums>.4s, v16.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2624]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2704]
    ldr q17, [x3, #272]
    addp v<sums>.4s, v17.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2632]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2712]
    ldr q18, [x3, #288]
    addp v<sums>.4s, v18.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2640]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2720]
    ldr q19, [x3, #304]
    addp v<sums>.4s, v19.4s, v9.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #2648]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #2728]
    ext v20.16b, v10.16b, v10.16b, #8
    ext v21.16b, v11.16b, v11.16b, #8
    ext v22.16b, v12.16b, v12.16b, #8
    ext v23.16b, v13.16b, v13.16b, #8
    ext v24.16b, v14.16b, v14.16b, #8
    mov x4, #0
slothy_zone61_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone62_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag0>.2d, v10.2s, v0.2s
    ldr x<sum_1_0>, [x3, #2656]
    smull x<scalar0>, w<sum_0_0>, w<sum_1_0>
    smull2 v<diag1>.2d, v20.4s, v0.4s
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smull x<scalar1>, w<sum_0_0>, w<odd_sum_1_1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v20.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w<sum_1_0>, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1824]
    umov x4, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1832]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1840]
    umov x4, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1848]
slothy_zone62_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone63_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag2>.2d, v10.2s, v1.2s
    ldr x<sum_1_1>, [x3, #2664]
    smull x<scalar2>, w<sum_0_0>, w<sum_1_1>
    smull2 v<diag3>.2d, v20.4s, v1.4s
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smull x<scalar3>, w<sum_0_0>, w<odd_sum_1_3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v10.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<odd_sum_1_1>, x<scalar2>
    smlal v<diag3>.2d, v20.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w<sum_1_1>, x<scalar3>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag2>.2d, v11.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w<sum_1_0>, x<scalar2>
    smlal2 v<diag3>.2d, v21.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<odd_sum_1_1>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v21.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w<sum_1_0>, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1856]
    umov x4, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1864]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1872]
    umov x4, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1880]
slothy_zone63_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone64_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag4>.2d, v10.2s, v2.2s
    ldr x<sum_1_2>, [x3, #2672]
    smull x<scalar4>, w<sum_0_0>, w<sum_1_2>
    smull2 v<diag5>.2d, v20.4s, v2.4s
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smull x<scalar5>, w<sum_0_0>, w<odd_sum_1_5>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v10.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<odd_sum_1_3>, x<scalar4>
    smlal v<diag5>.2d, v20.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w<sum_1_2>, x<scalar5>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag4>.2d, v11.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w<sum_1_1>, x<scalar4>
    smlal2 v<diag5>.2d, v21.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<odd_sum_1_3>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v11.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<odd_sum_1_1>, x<scalar4>
    smlal v<diag5>.2d, v21.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w<sum_1_1>, x<scalar5>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag4>.2d, v12.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w<sum_1_0>, x<scalar4>
    smlal2 v<diag5>.2d, v22.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<odd_sum_1_1>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v22.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w<sum_1_0>, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1888]
    umov x4, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1896]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1904]
    umov x4, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1912]
slothy_zone64_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone65_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag6>.2d, v10.2s, v3.2s
    ldr x<sum_1_3>, [x3, #2680]
    smull x<scalar6>, w<sum_0_0>, w<sum_1_3>
    smull2 v<diag7>.2d, v20.4s, v3.4s
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smull x<scalar7>, w<sum_0_0>, w<odd_sum_1_7>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v10.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<odd_sum_1_5>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w<sum_1_3>, x<scalar7>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag6>.2d, v11.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w<sum_1_2>, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<odd_sum_1_5>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v11.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<odd_sum_1_3>, x<scalar6>
    smlal v<diag7>.2d, v21.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w<sum_1_2>, x<scalar7>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag6>.2d, v12.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w<sum_1_1>, x<scalar6>
    smlal2 v<diag7>.2d, v22.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<odd_sum_1_3>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v12.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<odd_sum_1_1>, x<scalar6>
    smlal v<diag7>.2d, v22.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w<sum_1_1>, x<scalar7>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag6>.2d, v13.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w<sum_1_0>, x<scalar6>
    smlal2 v<diag7>.2d, v23.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<odd_sum_1_1>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal v<diag7>.2d, v23.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w<sum_1_0>, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1920]
    umov x4, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1928]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1936]
    umov x4, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1944]
slothy_zone65_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone66_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag8>.2d, v10.2s, v4.2s
    ldr x<sum_1_4>, [x3, #2688]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v20.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v10.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag8>.2d, v11.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w<sum_1_3>, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<odd_sum_1_7>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v11.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<odd_sum_1_5>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w<sum_1_3>, x<scalar9>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag8>.2d, v12.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w<sum_1_2>, x<scalar8>
    smlal2 v<diag9>.2d, v22.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<odd_sum_1_5>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v12.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<odd_sum_1_3>, x<scalar8>
    smlal v<diag9>.2d, v22.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w<sum_1_2>, x<scalar9>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag8>.2d, v13.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w<sum_1_1>, x<scalar8>
    smlal2 v<diag9>.2d, v23.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<odd_sum_1_3>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag8>.2d, v13.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<odd_sum_1_1>, x<scalar8>
    smlal v<diag9>.2d, v23.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w<sum_1_1>, x<scalar9>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag8>.2d, v14.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w<sum_1_0>, x<scalar8>
    smlal2 v<diag9>.2d, v24.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<odd_sum_1_1>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal v<diag9>.2d, v24.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w<sum_1_0>, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1952]
    umov x4, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1960]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1968]
    umov x4, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1976]
slothy_zone66_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone67_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag10>.2d, v10.2s, v5.2s
    ldr x<sum_1_5>, [x3, #2696]
    smull x<scalar10>, w<sum_0_0>, w<sum_1_5>
    smull2 v<diag11>.2d, v20.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w<sum_1_5>, x<scalar11>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag10>.2d, v11.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v11.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag10>.2d, v12.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w<sum_1_3>, x<scalar10>
    smlal2 v<diag11>.2d, v22.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<odd_sum_1_7>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v12.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<odd_sum_1_5>, x<scalar10>
    smlal v<diag11>.2d, v22.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w<sum_1_3>, x<scalar11>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag10>.2d, v13.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w<sum_1_2>, x<scalar10>
    smlal2 v<diag11>.2d, v23.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<odd_sum_1_5>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag10>.2d, v13.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<odd_sum_1_3>, x<scalar10>
    smlal v<diag11>.2d, v23.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w<sum_1_2>, x<scalar11>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag10>.2d, v14.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w<sum_1_1>, x<scalar10>
    smlal2 v<diag11>.2d, v24.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<odd_sum_1_3>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag10>.2d, v14.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<odd_sum_1_1>, x<scalar10>
    smlal v<diag11>.2d, v24.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w<sum_1_1>, x<scalar11>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag10>.2d, v15.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w<sum_1_0>, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<odd_sum_1_1>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w<sum_1_0>, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1984]
    umov x4, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1992]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2000]
    umov x4, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2008]
slothy_zone67_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone68_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag12>.2d, v10.2s, v6.2s
    ldr x<sum_1_6>, [x3, #2704]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v20.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag12>.2d, v11.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w<sum_1_5>, x<scalar13>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag12>.2d, v12.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v22.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v12.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v22.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag12>.2d, v13.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w<sum_1_3>, x<scalar12>
    smlal2 v<diag13>.2d, v23.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<odd_sum_1_7>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag12>.2d, v13.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<odd_sum_1_5>, x<scalar12>
    smlal v<diag13>.2d, v23.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w<sum_1_3>, x<scalar13>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag12>.2d, v14.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w<sum_1_2>, x<scalar12>
    smlal2 v<diag13>.2d, v24.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<odd_sum_1_5>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag12>.2d, v14.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<odd_sum_1_3>, x<scalar12>
    smlal v<diag13>.2d, v24.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w<sum_1_2>, x<scalar13>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w<sum_1_1>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<odd_sum_1_3>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag12>.2d, v15.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<odd_sum_1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w<sum_1_1>, x<scalar13>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag12>.2d, v16.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w<sum_1_0>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<odd_sum_1_1>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w<sum_1_0>, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2016]
    umov x4, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2024]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2032]
    umov x4, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2040]
slothy_zone68_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone69_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag14>.2d, v10.2s, v7.2s
    ldr x<sum_1_7>, [x3, #2712]
    smull x<scalar14>, w<sum_0_0>, w<sum_1_7>
    smull2 v<diag15>.2d, v20.4s, v7.4s
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w<sum_1_7>, x<scalar15>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag14>.2d, v11.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag14>.2d, v12.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v22.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v22.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w<sum_1_5>, x<scalar15>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag14>.2d, v13.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v23.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag14>.2d, v13.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v23.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag14>.2d, v14.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w<sum_1_3>, x<scalar14>
    smlal2 v<diag15>.2d, v24.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<odd_sum_1_7>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag14>.2d, v14.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<odd_sum_1_5>, x<scalar14>
    smlal v<diag15>.2d, v24.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w<sum_1_3>, x<scalar15>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w<sum_1_2>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<odd_sum_1_5>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<odd_sum_1_3>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w<sum_1_2>, x<scalar15>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w<sum_1_1>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<odd_sum_1_3>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag14>.2d, v16.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<odd_sum_1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w<sum_1_1>, x<scalar15>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag14>.2d, v17.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w<sum_1_0>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<odd_sum_1_1>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w<sum_1_0>, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2048]
    umov x4, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2056]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2064]
    umov x4, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2072]
slothy_zone69_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone70_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag16>.2d, v10.2s, v8.2s
    ldr x<sum_1_8>, [x3, #2720]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v20.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v10.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag16>.2d, v11.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w<sum_1_7>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w<sum_1_7>, x<scalar17>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag16>.2d, v12.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v22.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v22.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag16>.2d, v13.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v23.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag16>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v23.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w<sum_1_5>, x<scalar17>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag16>.2d, v14.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v24.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag16>.2d, v14.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v24.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w<sum_1_3>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<odd_sum_1_7>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<odd_sum_1_5>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w<sum_1_3>, x<scalar17>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w<sum_1_2>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<odd_sum_1_5>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<odd_sum_1_3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w<sum_1_2>, x<scalar17>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w<sum_1_1>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<odd_sum_1_3>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag16>.2d, v17.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<odd_sum_1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w<sum_1_1>, x<scalar17>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag16>.2d, v18.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w<sum_1_0>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<odd_sum_1_1>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w<sum_1_0>, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2080]
    umov x4, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2088]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2096]
    umov x4, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2104]
slothy_zone70_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone71_begin:
    ldr x<sum_0_0>, [x3, #2576]
    smull v<diag18>.2d, v10.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar18>, w<sum_0_0>, w<sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag18>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>, x<scalar18>
    smull v<diag19>.2d, v20.2s, v9.2s
    smull x<scalar19>, w<odd_sum_0_1>, w<sum_1_9>
    ldr x<sum_0_1>, [x3, #2584]
    smlal v<diag18>.2d, v11.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v8.4s
    smaddl x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>, x<scalar19>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v11.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag18>.2d, v12.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w<sum_1_7>, x<scalar18>
    smlal2 v<diag19>.2d, v22.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v22.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w<sum_1_7>, x<scalar19>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag18>.2d, v13.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v23.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag18>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v23.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag18>.2d, v14.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v24.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag18>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v24.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w<sum_1_5>, x<scalar19>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w<sum_1_3>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<odd_sum_1_7>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<odd_sum_1_5>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w<sum_1_3>, x<scalar19>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w<sum_1_2>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<odd_sum_1_5>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<odd_sum_1_3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w<sum_1_2>, x<scalar19>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag18>.2d, v18.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w<sum_1_1>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<odd_sum_1_3>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag18>.2d, v18.4s, v0.4s
    ldr x<sum_1_0>, [x3, #2656]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<odd_sum_1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w<sum_1_1>, x<scalar19>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag18>.2d, v19.2s, v0.2s
    smaddl x<scalar18>, w<sum_0_9>, w<sum_1_0>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar19>, w<sum_0_9>, w<odd_sum_1_1>, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2112]
    umov x4, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2120]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2128]
    umov x4, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2136]
slothy_zone71_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone72_begin:
    ldr x<sum_0_1>, [x3, #2584]
    smull v<diag20>.2d, v11.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar20>, w<sum_0_1>, w<sum_1_9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag20>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>, x<scalar20>
    smull v<diag21>.2d, v21.2s, v9.2s
    smull x<scalar21>, w<odd_sum_0_3>, w<sum_1_9>
    ldr x<sum_0_2>, [x3, #2592]
    smlal v<diag20>.2d, v12.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smlal2 v<diag21>.2d, v22.4s, v8.4s
    smaddl x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>, x<scalar21>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v12.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v22.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag20>.2d, v13.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w<sum_1_7>, x<scalar20>
    smlal2 v<diag21>.2d, v23.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag20>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v23.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w<sum_1_7>, x<scalar21>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag20>.2d, v14.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v24.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag20>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v24.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w<sum_1_5>, x<scalar21>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w<sum_1_3>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<odd_sum_1_7>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<odd_sum_1_5>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w<sum_1_3>, x<scalar21>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag20>.2d, v18.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w<sum_1_2>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<odd_sum_1_5>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag20>.2d, v18.4s, v1.4s
    ldr x<sum_1_1>, [x3, #2664]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<odd_sum_1_3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w<sum_1_2>, x<scalar21>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag20>.2d, v19.2s, v1.2s
    smaddl x<scalar20>, w<sum_0_9>, w<sum_1_1>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar21>, w<sum_0_9>, w<odd_sum_1_3>, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2144]
    umov x4, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2152]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2160]
    umov x4, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2168]
slothy_zone72_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone73_begin:
    ldr x<sum_0_2>, [x3, #2592]
    smull v<diag22>.2d, v12.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar22>, w<sum_0_2>, w<sum_1_9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag22>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>, x<scalar22>
    smull v<diag23>.2d, v22.2s, v9.2s
    smull x<scalar23>, w<odd_sum_0_5>, w<sum_1_9>
    ldr x<sum_0_3>, [x3, #2600]
    smlal v<diag22>.2d, v13.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smlal2 v<diag23>.2d, v23.4s, v8.4s
    smaddl x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>, x<scalar23>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag22>.2d, v13.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v23.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag22>.2d, v14.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w<sum_1_7>, x<scalar22>
    smlal2 v<diag23>.2d, v24.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag22>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v24.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w<sum_1_7>, x<scalar23>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w<sum_1_5>, x<scalar23>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag22>.2d, v18.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w<sum_1_3>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<odd_sum_1_7>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag22>.2d, v18.4s, v2.4s
    ldr x<sum_1_2>, [x3, #2672]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<odd_sum_1_5>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w<sum_1_3>, x<scalar23>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag22>.2d, v19.2s, v2.2s
    smaddl x<scalar22>, w<sum_0_9>, w<sum_1_2>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar23>, w<sum_0_9>, w<odd_sum_1_5>, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2176]
    umov x4, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2184]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2192]
    umov x4, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2200]
slothy_zone73_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone74_begin:
    ldr x<sum_0_3>, [x3, #2600]
    smull v<diag24>.2d, v13.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar24>, w<sum_0_3>, w<sum_1_9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag24>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>, x<scalar24>
    smull v<diag25>.2d, v23.2s, v9.2s
    smull x<scalar25>, w<odd_sum_0_7>, w<sum_1_9>
    ldr x<sum_0_4>, [x3, #2608]
    smlal v<diag24>.2d, v14.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smlal2 v<diag25>.2d, v24.4s, v8.4s
    smaddl x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>, x<scalar25>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag24>.2d, v14.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v24.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w<sum_1_7>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w<sum_1_7>, x<scalar25>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w<sum_1_5>, x<scalar25>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag24>.2d, v18.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag24>.2d, v18.4s, v3.4s
    ldr x<sum_1_3>, [x3, #2680]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag24>.2d, v19.2s, v3.2s
    smaddl x<scalar24>, w<sum_0_9>, w<sum_1_3>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar25>, w<sum_0_9>, w<odd_sum_1_7>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2208]
    umov x4, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2216]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2224]
    umov x4, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2232]
slothy_zone74_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone75_begin:
    ldr x<sum_0_4>, [x3, #2608]
    smull v<diag26>.2d, v14.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar26>, w<sum_0_4>, w<sum_1_9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smlal2 v<diag26>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>, x<scalar26>
    smull v<diag27>.2d, v24.2s, v9.2s
    smull x<scalar27>, w<odd_sum_0_9>, w<sum_1_9>
    ldr x<sum_0_5>, [x3, #2616]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>, x<scalar27>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w<sum_1_7>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w<sum_1_7>, x<scalar27>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag26>.2d, v18.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag26>.2d, v18.4s, v4.4s
    ldr x<sum_1_4>, [x3, #2688]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w<sum_1_5>, x<scalar27>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag26>.2d, v19.2s, v4.2s
    smaddl x<scalar26>, w<sum_0_9>, w<sum_1_4>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar27>, w<sum_0_9>, w<odd_sum_1_9>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2240]
    umov x4, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2248]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2256]
    umov x4, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2264]
slothy_zone75_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone76_begin:
    ldr x<sum_0_5>, [x3, #2616]
    smull v<diag28>.2d, v15.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar28>, w<sum_0_5>, w<sum_1_9>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>, x<scalar28>
    smull v<diag29>.2d, v<rotated>.2s, v9.2s
    smull x<scalar29>, w<odd_sum_0_11>, w<sum_1_9>
    ldr x<sum_0_6>, [x3, #2624]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>, x<scalar29>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w<sum_1_7>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w<sum_1_7>, x<scalar29>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag28>.2d, v18.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag28>.2d, v18.4s, v5.4s
    ldr x<sum_1_5>, [x3, #2696]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag28>.2d, v19.2s, v5.2s
    smaddl x<scalar28>, w<sum_0_9>, w<sum_1_5>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar29>, w<sum_0_9>, w<odd_sum_1_11>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2272]
    umov x4, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2280]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2288]
    umov x4, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2296]
slothy_zone76_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone77_begin:
    ldr x<sum_0_6>, [x3, #2624]
    smull v<diag30>.2d, v16.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar30>, w<sum_0_6>, w<sum_1_9>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>, x<scalar30>
    smull v<diag31>.2d, v<rotated>.2s, v9.2s
    smull x<scalar31>, w<odd_sum_0_13>, w<sum_1_9>
    ldr x<sum_0_7>, [x3, #2632]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>, x<scalar31>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag30>.2d, v18.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w<sum_1_7>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag30>.2d, v18.4s, v6.4s
    ldr x<sum_1_6>, [x3, #2704]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w<sum_1_7>, x<scalar31>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag30>.2d, v19.2s, v6.2s
    smaddl x<scalar30>, w<sum_0_9>, w<sum_1_6>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar31>, w<sum_0_9>, w<odd_sum_1_13>, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2304]
    umov x4, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2312]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2320]
    umov x4, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2328]
slothy_zone77_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone78_begin:
    ldr x<sum_0_7>, [x3, #2632]
    smull v<diag32>.2d, v17.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar32>, w<sum_0_7>, w<sum_1_9>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>, x<scalar32>
    smull v<diag33>.2d, v<rotated>.2s, v9.2s
    smull x<scalar33>, w<odd_sum_0_15>, w<sum_1_9>
    ldr x<sum_0_8>, [x3, #2640]
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal v<diag32>.2d, v18.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smlal2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>, x<scalar33>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag32>.2d, v18.4s, v7.4s
    ldr x<sum_1_7>, [x3, #2712]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag32>.2d, v19.2s, v7.2s
    smaddl x<scalar32>, w<sum_0_9>, w<sum_1_7>, x<scalar32>
    smlal2 v<diag33>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar33>, w<sum_0_9>, w<odd_sum_1_15>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2336]
    umov x4, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2344]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2352]
    umov x4, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2360]
slothy_zone78_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone79_begin:
    ldr x<sum_0_8>, [x3, #2640]
    smull v<diag34>.2d, v18.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar34>, w<sum_0_8>, w<sum_1_9>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v18.16b, v18.16b, #8
    smlal2 v<diag34>.2d, v18.4s, v8.4s
    ldr x<sum_1_8>, [x3, #2720]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smaddl x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>, x<scalar34>
    smull v<diag35>.2d, v<rotated>.2s, v9.2s
    smull x<scalar35>, w<odd_sum_0_17>, w<sum_1_9>
    ldr x<sum_0_9>, [x3, #2648]
    ext v<rotated>.16b, v19.16b, v19.16b, #8
    smlal v<diag34>.2d, v19.2s, v8.2s
    smaddl x<scalar34>, w<sum_0_9>, w<sum_1_8>, x<scalar34>
    smlal2 v<diag35>.2d, v<rotated>.4s, v8.4s
    smaddl x<scalar35>, w<sum_0_9>, w<odd_sum_1_17>, x<scalar35>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2368]
    umov x4, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2376]
    umov x<low>, v<diag35>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2384]
    umov x4, v<diag35>.d[1]
    sub x<odd>, x<scalar35>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #2392]
slothy_zone79_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone80_begin:
    ldr x<sum_0_9>, [x3, #2648]
    smull v<diag36>.2d, v19.2s, v9.2s
    ldr x<sum_1_9>, [x3, #2728]
    smull x<scalar36>, w<sum_0_9>, w<sum_1_9>
    umov x<low>, v<diag36>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #2400]
    umov x4, v<diag36>.d[1]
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
    add sp, sp, #2736
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
