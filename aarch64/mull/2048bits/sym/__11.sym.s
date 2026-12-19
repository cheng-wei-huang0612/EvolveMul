// @id: mull_2048bits__11
// @tags: karatsuba, coefficient-domain, mixed-parity, neon, fmov-pack, resident-sums, centered
// @parent: mull_2048bits__9
// @note: 36-digit halves with 2 parity columns per tile; packed sums True. Streamed difference True; shared diagonal overlap False. Cache 4 coefficient pairs and preserve 8 more GPRs. Signed centered radix 29.
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21

// ABI: x0 = out[64], x1 = a[32], x2 = b[32]. Inputs are preserved.
.text
.p2align 6
.global mul2048
.type mul2048, %function
mul2048:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
.Lmul2048_pinned8_workspace:
    sub sp, sp, #1888
    add x3, sp, #0

    // Stage a fixed slice of centered input digits.
slothy_zone0_begin:
    ldr x<limb0>, [x1, #0]
    lsl x<window0>, x<limb0>, #3
    lsr x<window1>, x<limb0>, #26
    ldr x<limb1>, [x1, #8]
    extr x<window2>, x<limb1>, x<limb0>, #55
    lsr x<window3>, x<limb1>, #20
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #0]
    ldr x<limb1>, [x1, #8]
    ldr x<limb2>, [x1, #16]
    extr x<window0>, x<limb2>, x<limb1>, #49
    lsr x<window1>, x<limb2>, #14
    ldr x<limb3>, [x1, #24]
    extr x<window2>, x<limb3>, x<limb2>, #43
    lsr x<window3>, x<limb3>, #8
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #16]
slothy_zone0_end:

    // Stage a fixed slice of centered input digits.
slothy_zone1_begin:
    ldr x<limb3>, [x1, #24]
    ldr x<limb4>, [x1, #32]
    extr x<window0>, x<limb4>, x<limb3>, #37
    lsr x<window1>, x<limb4>, #2
    lsr x<window2>, x<limb4>, #31
    ldr x<limb5>, [x1, #40]
    extr x<window3>, x<limb5>, x<limb4>, #60
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #32]
    ldr x<limb5>, [x1, #40]
    lsr x<window0>, x<limb5>, #25
    ldr x<limb6>, [x1, #48]
    extr x<window1>, x<limb6>, x<limb5>, #54
    lsr x<window2>, x<limb6>, #19
    ldr x<limb7>, [x1, #56]
    extr x<window3>, x<limb7>, x<limb6>, #48
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #48]
slothy_zone1_end:

    // Stage a fixed slice of centered input digits.
slothy_zone2_begin:
    ldr x<limb7>, [x1, #56]
    lsr x<window0>, x<limb7>, #13
    ldr x<limb8>, [x1, #64]
    extr x<window1>, x<limb8>, x<limb7>, #42
    lsr x<window2>, x<limb8>, #7
    ldr x<limb9>, [x1, #72]
    extr x<window3>, x<limb9>, x<limb8>, #36
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #64]
    ldr x<limb9>, [x1, #72]
    lsr x<window0>, x<limb9>, #1
    lsr x<window1>, x<limb9>, #30
    ldr x<limb10>, [x1, #80]
    extr x<window2>, x<limb10>, x<limb9>, #59
    lsr x<window3>, x<limb10>, #24
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #80]
slothy_zone2_end:

    // Stage a fixed slice of centered input digits.
slothy_zone3_begin:
    ldr x<limb10>, [x1, #80]
    ldr x<limb11>, [x1, #88]
    extr x<window0>, x<limb11>, x<limb10>, #53
    lsr x<window1>, x<limb11>, #18
    ldr x<limb12>, [x1, #96]
    extr x<window2>, x<limb12>, x<limb11>, #47
    lsr x<window3>, x<limb12>, #12
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #96]
    ldr x<limb12>, [x1, #96]
    ldr x<limb13>, [x1, #104]
    extr x<window0>, x<limb13>, x<limb12>, #41
    lsr x<window1>, x<limb13>, #6
    ldr x<limb14>, [x1, #112]
    extr x<window2>, x<limb14>, x<limb13>, #35
    mov x<window3>, x<limb14>
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #112]
slothy_zone3_end:

    // Stage a fixed slice of centered input digits.
slothy_zone4_begin:
    ldr x<limb14>, [x1, #112]
    lsr x<window0>, x<limb14>, #29
    ldr x<limb15>, [x1, #120]
    extr x<window1>, x<limb15>, x<limb14>, #58
    lsr x<window2>, x<limb15>, #23
    ldr x<limb16>, [x1, #128]
    extr x<window3>, x<limb16>, x<limb15>, #52
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #128]
slothy_zone4_end:

    // Stage a fixed slice of centered input digits.
slothy_zone5_begin:
    ldr x<limb0>, [x2, #0]
    lsl x<window0>, x<limb0>, #3
    lsr x<window1>, x<limb0>, #26
    ldr x<limb1>, [x2, #8]
    extr x<window2>, x<limb1>, x<limb0>, #55
    lsr x<window3>, x<limb1>, #20
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #288]
    ldr x<limb1>, [x2, #8]
    ldr x<limb2>, [x2, #16]
    extr x<window0>, x<limb2>, x<limb1>, #49
    lsr x<window1>, x<limb2>, #14
    ldr x<limb3>, [x2, #24]
    extr x<window2>, x<limb3>, x<limb2>, #43
    lsr x<window3>, x<limb3>, #8
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #304]
slothy_zone5_end:

    // Stage a fixed slice of centered input digits.
slothy_zone6_begin:
    ldr x<limb3>, [x2, #24]
    ldr x<limb4>, [x2, #32]
    extr x<window0>, x<limb4>, x<limb3>, #37
    lsr x<window1>, x<limb4>, #2
    lsr x<window2>, x<limb4>, #31
    ldr x<limb5>, [x2, #40]
    extr x<window3>, x<limb5>, x<limb4>, #60
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #320]
    ldr x<limb5>, [x2, #40]
    lsr x<window0>, x<limb5>, #25
    ldr x<limb6>, [x2, #48]
    extr x<window1>, x<limb6>, x<limb5>, #54
    lsr x<window2>, x<limb6>, #19
    ldr x<limb7>, [x2, #56]
    extr x<window3>, x<limb7>, x<limb6>, #48
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #336]
slothy_zone6_end:

    // Stage a fixed slice of centered input digits.
slothy_zone7_begin:
    ldr x<limb7>, [x2, #56]
    lsr x<window0>, x<limb7>, #13
    ldr x<limb8>, [x2, #64]
    extr x<window1>, x<limb8>, x<limb7>, #42
    lsr x<window2>, x<limb8>, #7
    ldr x<limb9>, [x2, #72]
    extr x<window3>, x<limb9>, x<limb8>, #36
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #352]
    ldr x<limb9>, [x2, #72]
    lsr x<window0>, x<limb9>, #1
    lsr x<window1>, x<limb9>, #30
    ldr x<limb10>, [x2, #80]
    extr x<window2>, x<limb10>, x<limb9>, #59
    lsr x<window3>, x<limb10>, #24
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #368]
slothy_zone7_end:

    // Stage a fixed slice of centered input digits.
slothy_zone8_begin:
    ldr x<limb10>, [x2, #80]
    ldr x<limb11>, [x2, #88]
    extr x<window0>, x<limb11>, x<limb10>, #53
    lsr x<window1>, x<limb11>, #18
    ldr x<limb12>, [x2, #96]
    extr x<window2>, x<limb12>, x<limb11>, #47
    lsr x<window3>, x<limb12>, #12
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #384]
    ldr x<limb12>, [x2, #96]
    ldr x<limb13>, [x2, #104]
    extr x<window0>, x<limb13>, x<limb12>, #41
    lsr x<window1>, x<limb13>, #6
    ldr x<limb14>, [x2, #112]
    extr x<window2>, x<limb14>, x<limb13>, #35
    mov x<window3>, x<limb14>
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #400]
slothy_zone8_end:

    // Stage a fixed slice of centered input digits.
slothy_zone9_begin:
    ldr x<limb14>, [x2, #112]
    lsr x<window0>, x<limb14>, #29
    ldr x<limb15>, [x2, #120]
    extr x<window1>, x<limb15>, x<limb14>, #58
    lsr x<window2>, x<limb15>, #23
    ldr x<limb16>, [x2, #128]
    extr x<window3>, x<limb16>, x<limb15>, #52
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #416]
slothy_zone9_end:

    // Cache the right operand's coefficient groups.
slothy_zone10_begin:
    ldr q0, [x3, #288]
    ldr q1, [x3, #304]
    ldr q2, [x3, #320]
    ldr q3, [x3, #336]
    ldr q4, [x3, #352]
    ldr q5, [x3, #368]
    ldr q6, [x3, #384]
    ldr q7, [x3, #400]
    ldr q8, [x3, #416]
slothy_zone10_end:

    // Load the left coefficients and stage both parity sums.
slothy_zone11_begin:
    ldr q9, [x3, #0]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1728]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1808]
    ldr q10, [x3, #16]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1736]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1816]
    ldr q11, [x3, #32]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1744]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1824]
    ldr q12, [x3, #48]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1752]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1832]
    ldr q13, [x3, #64]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1760]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1840]
    ldr q14, [x3, #80]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1768]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1848]
    ldr q15, [x3, #96]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1776]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1856]
    ldr q16, [x3, #112]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1784]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1864]
    ldr q17, [x3, #128]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1792]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1872]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    ext v21.16b, v12.16b, v12.16b, #8
    mov x4, #0
slothy_zone11_end:

    // Keep the low right-hand evaluation pairs in general-purpose registers.
slothy_zone12_begin:
    ldr x8, [x3, #1808]
    ldr x9, [x3, #1816]
    ldr x10, [x3, #1824]
    ldr x11, [x3, #1832]
slothy_zone12_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone13_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag0>.2d, v9.2s, v0.2s
    smull x<scalar0>, w<sum_0_0>, w8
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smull x<scalar1>, w<sum_0_0>, w<resident_high0>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w8, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #576]
    umov x4, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #584]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #592]
    umov x4, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #600]
slothy_zone13_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone14_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag2>.2d, v9.2s, v1.2s
    smull x<scalar2>, w<sum_0_0>, w9
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smull x<scalar3>, w<sum_0_0>, w<resident_high1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<resident_high0>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w9, x<scalar3>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w8, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<resident_high0>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w8, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #608]
    umov x4, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #616]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #624]
    umov x4, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #632]
slothy_zone14_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone15_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag4>.2d, v9.2s, v2.2s
    smull x<scalar4>, w<sum_0_0>, w10
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smull x<scalar5>, w<sum_0_0>, w<resident_high2>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<resident_high1>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w10, x<scalar5>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w9, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<resident_high1>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<resident_high0>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w9, x<scalar5>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w8, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<resident_high0>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w8, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #640]
    umov x4, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #648]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #656]
    umov x4, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #664]
slothy_zone15_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone16_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag6>.2d, v9.2s, v3.2s
    smull x<scalar6>, w<sum_0_0>, w11
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smull x<scalar7>, w<sum_0_0>, w<resident_high3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<resident_high2>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w11, x<scalar7>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w10, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<resident_high2>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<resident_high1>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w10, x<scalar7>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w9, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<resident_high1>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<resident_high0>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w9, x<scalar7>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w8, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<resident_high0>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal v<diag7>.2d, v21.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w8, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #672]
    umov x4, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #680]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #688]
    umov x4, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #696]
slothy_zone16_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone17_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #1840]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<resident_high3>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w11, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<resident_high3>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<resident_high2>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w11, x<scalar9>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w10, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<resident_high2>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<resident_high1>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w10, x<scalar9>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w9, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<resident_high1>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<resident_high0>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w9, x<scalar9>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w8, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<resident_high0>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w8, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #704]
    umov x4, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #712]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #720]
    umov x4, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #728]
slothy_zone17_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone18_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag10>.2d, v9.2s, v5.2s
    ldr x<sum_1_5>, [x3, #1848]
    smull x<scalar10>, w<sum_0_0>, w<sum_1_5>
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w<sum_1_5>, x<scalar11>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<resident_high3>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w11, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<resident_high3>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<resident_high2>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w11, x<scalar11>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w10, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<resident_high2>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<resident_high1>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w10, x<scalar11>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w9, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<resident_high1>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<resident_high0>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w9, x<scalar11>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w8, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<resident_high0>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w8, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #736]
    umov x4, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #744]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #752]
    umov x4, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #760]
slothy_zone18_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone19_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag12>.2d, v9.2s, v6.2s
    ldr x<sum_1_6>, [x3, #1856]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w<sum_1_5>, x<scalar13>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<resident_high3>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w11, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<resident_high3>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<resident_high2>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w11, x<scalar13>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w10, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<resident_high2>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<resident_high1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w10, x<scalar13>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w9, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<resident_high1>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<resident_high0>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w9, x<scalar13>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w8, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<resident_high0>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w8, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #768]
    umov x4, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #776]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #784]
    umov x4, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #792]
slothy_zone19_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone20_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag14>.2d, v9.2s, v7.2s
    ldr x<sum_1_7>, [x3, #1864]
    smull x<scalar14>, w<sum_0_0>, w<sum_1_7>
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w<sum_1_7>, x<scalar15>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w<sum_1_5>, x<scalar15>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<resident_high3>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w11, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<resident_high3>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<resident_high2>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w11, x<scalar15>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w10, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<resident_high2>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<resident_high1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w10, x<scalar15>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w9, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<resident_high1>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<resident_high0>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w9, x<scalar15>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w8, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<resident_high0>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w8, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #800]
    umov x4, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #808]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #816]
    umov x4, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #824]
slothy_zone20_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone21_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag16>.2d, v9.2s, v8.2s
    ldr x<sum_1_8>, [x3, #1872]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w<sum_1_7>, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w<sum_1_7>, x<scalar17>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w<sum_1_5>, x<scalar17>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<resident_high3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w11, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<resident_high3>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<resident_high2>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w11, x<scalar17>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w10, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<resident_high2>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<resident_high1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w10, x<scalar17>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w9, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<resident_high1>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<resident_high0>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w9, x<scalar17>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w8, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<resident_high0>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w8, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #832]
    umov x4, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #840]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #848]
    umov x4, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #856]
slothy_zone21_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone22_begin:
    ldr x<sum_0_0>, [x3, #1728]
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w<sum_1_7>, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w<sum_1_7>, x<scalar19>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w<sum_1_5>, x<scalar19>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<resident_high3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w11, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<resident_high3>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<resident_high2>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w11, x<scalar19>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w10, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<resident_high2>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<resident_high1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w10, x<scalar19>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w9, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<resident_high1>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<resident_high0>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w9, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #864]
    umov x4, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #872]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #880]
    umov x4, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #888]
slothy_zone22_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone23_begin:
    ldr x<sum_0_1>, [x3, #1736]
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w<sum_1_7>, x<scalar20>
    smlal2 v<diag21>.2d, v21.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v21.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w<sum_1_7>, x<scalar21>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w<sum_1_5>, x<scalar21>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<resident_high3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w11, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<resident_high3>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<resident_high2>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w11, x<scalar21>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w10, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<resident_high2>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<resident_high1>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w10, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #896]
    umov x4, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #904]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #912]
    umov x4, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #920]
slothy_zone23_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone24_begin:
    ldr x<sum_0_2>, [x3, #1744]
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smull2 v<diag22>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smull2 v<diag23>.2d, v21.4s, v8.4s
    smull x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v21.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w<sum_1_7>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w<sum_1_7>, x<scalar23>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w<sum_1_5>, x<scalar23>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<resident_high3>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w11, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<resident_high3>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<resident_high2>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w11, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #928]
    umov x4, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #936]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #944]
    umov x4, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #952]
slothy_zone24_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone25_begin:
    ldr x<sum_0_3>, [x3, #1752]
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smull2 v<diag24>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w<sum_1_7>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w<sum_1_7>, x<scalar25>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w<sum_1_5>, x<scalar25>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<resident_high3>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #960]
    umov x4, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #968]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #976]
    umov x4, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #984]
slothy_zone25_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone26_begin:
    ldr x<sum_0_4>, [x3, #1760]
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smull2 v<diag26>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w<sum_1_7>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w<sum_1_7>, x<scalar27>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w<sum_1_5>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #992]
    umov x4, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1000]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1008]
    umov x4, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1016]
slothy_zone26_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone27_begin:
    ldr x<sum_0_5>, [x3, #1768]
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    smull2 v<diag28>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w<sum_1_7>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w<sum_1_7>, x<scalar29>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1024]
    umov x4, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1032]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1040]
    umov x4, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1048]
slothy_zone27_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone28_begin:
    ldr x<sum_0_6>, [x3, #1776]
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    smull2 v<diag30>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w<sum_1_7>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w<sum_1_7>, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1056]
    umov x4, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1064]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1072]
    umov x4, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1080]
slothy_zone28_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone29_begin:
    ldr x<sum_0_7>, [x3, #1784]
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1088]
    umov x4, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1096]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1104]
    umov x4, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1112]
slothy_zone29_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone30_begin:
    ldr x<sum_0_8>, [x3, #1792]
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1120]
    umov x4, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1128]
slothy_zone30_end:

    // Consume the last delayed odd diagonal.
slothy_zone31_begin:
    str x4, [x3, #1136]
slothy_zone31_end:

    // Stage a fixed slice of centered input digits.
slothy_zone32_begin:
    ldr x<limb16>, [x1, #128]
    lsr x<window0>, x<limb16>, #17
    ldr x<limb17>, [x1, #136]
    extr x<window1>, x<limb17>, x<limb16>, #46
    lsr x<window2>, x<limb17>, #11
    ldr x<limb18>, [x1, #144]
    extr x<window3>, x<limb18>, x<limb17>, #40
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #144]
    ldr x<limb18>, [x1, #144]
    lsr x<window0>, x<limb18>, #5
    ldr x<limb19>, [x1, #152]
    extr x<window1>, x<limb19>, x<limb18>, #34
    extr x<window2>, x<limb19>, x<limb18>, #63
    lsr x<window3>, x<limb19>, #28
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #160]
slothy_zone32_end:

    // Stage a fixed slice of centered input digits.
slothy_zone33_begin:
    ldr x<limb19>, [x1, #152]
    ldr x<limb20>, [x1, #160]
    extr x<window0>, x<limb20>, x<limb19>, #57
    lsr x<window1>, x<limb20>, #22
    ldr x<limb21>, [x1, #168]
    extr x<window2>, x<limb21>, x<limb20>, #51
    lsr x<window3>, x<limb21>, #16
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #176]
    ldr x<limb21>, [x1, #168]
    ldr x<limb22>, [x1, #176]
    extr x<window0>, x<limb22>, x<limb21>, #45
    lsr x<window1>, x<limb22>, #10
    ldr x<limb23>, [x1, #184]
    extr x<window2>, x<limb23>, x<limb22>, #39
    lsr x<window3>, x<limb23>, #4
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #192]
slothy_zone33_end:

    // Stage a fixed slice of centered input digits.
slothy_zone34_begin:
    ldr x<limb23>, [x1, #184]
    ldr x<limb24>, [x1, #192]
    extr x<window0>, x<limb24>, x<limb23>, #33
    extr x<window1>, x<limb24>, x<limb23>, #62
    lsr x<window2>, x<limb24>, #27
    ldr x<limb25>, [x1, #200]
    extr x<window3>, x<limb25>, x<limb24>, #56
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #208]
    ldr x<limb25>, [x1, #200]
    lsr x<window0>, x<limb25>, #21
    ldr x<limb26>, [x1, #208]
    extr x<window1>, x<limb26>, x<limb25>, #50
    lsr x<window2>, x<limb26>, #15
    ldr x<limb27>, [x1, #216]
    extr x<window3>, x<limb27>, x<limb26>, #44
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #224]
slothy_zone34_end:

    // Stage a fixed slice of centered input digits.
slothy_zone35_begin:
    ldr x<limb27>, [x1, #216]
    lsr x<window0>, x<limb27>, #9
    ldr x<limb28>, [x1, #224]
    extr x<window1>, x<limb28>, x<limb27>, #38
    lsr x<window2>, x<limb28>, #3
    lsr x<window3>, x<limb28>, #32
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #240]
    ldr x<limb28>, [x1, #224]
    ldr x<limb29>, [x1, #232]
    extr x<window0>, x<limb29>, x<limb28>, #61
    lsr x<window1>, x<limb29>, #26
    ldr x<limb30>, [x1, #240]
    extr x<window2>, x<limb30>, x<limb29>, #55
    lsr x<window3>, x<limb30>, #20
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #256]
slothy_zone35_end:

    // Stage a fixed slice of centered input digits.
slothy_zone36_begin:
    ldr x<limb30>, [x1, #240]
    ldr x<limb31>, [x1, #248]
    extr x<window0>, x<limb31>, x<limb30>, #49
    lsr x<window1>, x<limb31>, #14
    lsr x<window2>, x<limb31>, #43
    mov x<window3>, #0
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #272]
slothy_zone36_end:

    // Stage a fixed slice of centered input digits.
slothy_zone37_begin:
    ldr x<limb16>, [x2, #128]
    lsr x<window0>, x<limb16>, #17
    ldr x<limb17>, [x2, #136]
    extr x<window1>, x<limb17>, x<limb16>, #46
    lsr x<window2>, x<limb17>, #11
    ldr x<limb18>, [x2, #144]
    extr x<window3>, x<limb18>, x<limb17>, #40
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #432]
    ldr x<limb18>, [x2, #144]
    lsr x<window0>, x<limb18>, #5
    ldr x<limb19>, [x2, #152]
    extr x<window1>, x<limb19>, x<limb18>, #34
    extr x<window2>, x<limb19>, x<limb18>, #63
    lsr x<window3>, x<limb19>, #28
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #448]
slothy_zone37_end:

    // Stage a fixed slice of centered input digits.
slothy_zone38_begin:
    ldr x<limb19>, [x2, #152]
    ldr x<limb20>, [x2, #160]
    extr x<window0>, x<limb20>, x<limb19>, #57
    lsr x<window1>, x<limb20>, #22
    ldr x<limb21>, [x2, #168]
    extr x<window2>, x<limb21>, x<limb20>, #51
    lsr x<window3>, x<limb21>, #16
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #464]
    ldr x<limb21>, [x2, #168]
    ldr x<limb22>, [x2, #176]
    extr x<window0>, x<limb22>, x<limb21>, #45
    lsr x<window1>, x<limb22>, #10
    ldr x<limb23>, [x2, #184]
    extr x<window2>, x<limb23>, x<limb22>, #39
    lsr x<window3>, x<limb23>, #4
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #480]
slothy_zone38_end:

    // Stage a fixed slice of centered input digits.
slothy_zone39_begin:
    ldr x<limb23>, [x2, #184]
    ldr x<limb24>, [x2, #192]
    extr x<window0>, x<limb24>, x<limb23>, #33
    extr x<window1>, x<limb24>, x<limb23>, #62
    lsr x<window2>, x<limb24>, #27
    ldr x<limb25>, [x2, #200]
    extr x<window3>, x<limb25>, x<limb24>, #56
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #496]
    ldr x<limb25>, [x2, #200]
    lsr x<window0>, x<limb25>, #21
    ldr x<limb26>, [x2, #208]
    extr x<window1>, x<limb26>, x<limb25>, #50
    lsr x<window2>, x<limb26>, #15
    ldr x<limb27>, [x2, #216]
    extr x<window3>, x<limb27>, x<limb26>, #44
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #512]
slothy_zone39_end:

    // Stage a fixed slice of centered input digits.
slothy_zone40_begin:
    ldr x<limb27>, [x2, #216]
    lsr x<window0>, x<limb27>, #9
    ldr x<limb28>, [x2, #224]
    extr x<window1>, x<limb28>, x<limb27>, #38
    lsr x<window2>, x<limb28>, #3
    lsr x<window3>, x<limb28>, #32
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #528]
    ldr x<limb28>, [x2, #224]
    ldr x<limb29>, [x2, #232]
    extr x<window0>, x<limb29>, x<limb28>, #61
    lsr x<window1>, x<limb29>, #26
    ldr x<limb30>, [x2, #240]
    extr x<window2>, x<limb30>, x<limb29>, #55
    lsr x<window3>, x<limb30>, #20
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #544]
slothy_zone40_end:

    // Stage a fixed slice of centered input digits.
slothy_zone41_begin:
    ldr x<limb30>, [x2, #240]
    ldr x<limb31>, [x2, #248]
    extr x<window0>, x<limb31>, x<limb30>, #49
    lsr x<window1>, x<limb31>, #14
    lsr x<window2>, x<limb31>, #43
    mov x<window3>, #0
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #560]
slothy_zone41_end:

    // Cache the right operand's coefficient groups.
slothy_zone42_begin:
    ldr q0, [x3, #432]
    ldr q1, [x3, #448]
    ldr q2, [x3, #464]
    ldr q3, [x3, #480]
    ldr q4, [x3, #496]
    ldr q5, [x3, #512]
    ldr q6, [x3, #528]
    ldr q7, [x3, #544]
    ldr q8, [x3, #560]
slothy_zone42_end:

    // Load the left coefficients and stage both parity sums.
slothy_zone43_begin:
    ldr q9, [x3, #144]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1728]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1808]
    ldr q10, [x3, #160]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1736]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1816]
    ldr q11, [x3, #176]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1744]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1824]
    ldr q12, [x3, #192]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1752]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1832]
    ldr q13, [x3, #208]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1760]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1840]
    ldr q14, [x3, #224]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1768]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1848]
    ldr q15, [x3, #240]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1776]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1856]
    ldr q16, [x3, #256]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1784]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1864]
    ldr q17, [x3, #272]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1792]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1872]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    ext v21.16b, v12.16b, v12.16b, #8
    mov x4, #0
slothy_zone43_end:

    // Keep the low right-hand evaluation pairs in general-purpose registers.
slothy_zone44_begin:
    ldr x8, [x3, #1808]
    ldr x9, [x3, #1816]
    ldr x10, [x3, #1824]
    ldr x11, [x3, #1832]
slothy_zone44_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone45_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag0>.2d, v9.2s, v0.2s
    smull x<scalar0>, w<sum_0_0>, w8
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smull x<scalar1>, w<sum_0_0>, w<resident_high0>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w8, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1152]
    umov x4, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1160]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1168]
    umov x4, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1176]
slothy_zone45_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone46_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag2>.2d, v9.2s, v1.2s
    smull x<scalar2>, w<sum_0_0>, w9
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smull x<scalar3>, w<sum_0_0>, w<resident_high1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<resident_high0>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w9, x<scalar3>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w8, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<resident_high0>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w8, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1184]
    umov x4, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1192]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1200]
    umov x4, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1208]
slothy_zone46_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone47_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag4>.2d, v9.2s, v2.2s
    smull x<scalar4>, w<sum_0_0>, w10
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smull x<scalar5>, w<sum_0_0>, w<resident_high2>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<resident_high1>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w10, x<scalar5>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w9, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<resident_high1>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<resident_high0>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w9, x<scalar5>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w8, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<resident_high0>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w8, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1216]
    umov x4, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1224]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1232]
    umov x4, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1240]
slothy_zone47_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone48_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag6>.2d, v9.2s, v3.2s
    smull x<scalar6>, w<sum_0_0>, w11
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smull x<scalar7>, w<sum_0_0>, w<resident_high3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<resident_high2>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w11, x<scalar7>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w10, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<resident_high2>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<resident_high1>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w10, x<scalar7>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w9, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<resident_high1>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<resident_high0>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w9, x<scalar7>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w8, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<resident_high0>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal v<diag7>.2d, v21.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w8, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1248]
    umov x4, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1256]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1264]
    umov x4, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1272]
slothy_zone48_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone49_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #1840]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<resident_high3>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w11, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<resident_high3>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<resident_high2>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w11, x<scalar9>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w10, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<resident_high2>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<resident_high1>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w10, x<scalar9>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w9, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<resident_high1>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<resident_high0>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w9, x<scalar9>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w8, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<resident_high0>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w8, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1280]
    umov x4, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1288]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1296]
    umov x4, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1304]
slothy_zone49_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone50_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag10>.2d, v9.2s, v5.2s
    ldr x<sum_1_5>, [x3, #1848]
    smull x<scalar10>, w<sum_0_0>, w<sum_1_5>
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w<sum_1_5>, x<scalar11>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<resident_high3>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w11, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<resident_high3>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<resident_high2>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w11, x<scalar11>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w10, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<resident_high2>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<resident_high1>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w10, x<scalar11>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w9, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<resident_high1>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<resident_high0>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w9, x<scalar11>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w8, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<resident_high0>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w8, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1312]
    umov x4, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1320]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1328]
    umov x4, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1336]
slothy_zone50_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone51_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag12>.2d, v9.2s, v6.2s
    ldr x<sum_1_6>, [x3, #1856]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w<sum_1_5>, x<scalar13>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<resident_high3>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w11, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<resident_high3>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<resident_high2>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w11, x<scalar13>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w10, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<resident_high2>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<resident_high1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w10, x<scalar13>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w9, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<resident_high1>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<resident_high0>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w9, x<scalar13>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w8, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<resident_high0>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w8, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1344]
    umov x4, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1352]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1360]
    umov x4, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1368]
slothy_zone51_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone52_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag14>.2d, v9.2s, v7.2s
    ldr x<sum_1_7>, [x3, #1864]
    smull x<scalar14>, w<sum_0_0>, w<sum_1_7>
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w<sum_1_7>, x<scalar15>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w<sum_1_5>, x<scalar15>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<resident_high3>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w11, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<resident_high3>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<resident_high2>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w11, x<scalar15>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w10, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<resident_high2>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<resident_high1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w10, x<scalar15>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w9, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<resident_high1>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<resident_high0>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w9, x<scalar15>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w8, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<resident_high0>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w8, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1376]
    umov x4, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1384]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1392]
    umov x4, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1400]
slothy_zone52_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone53_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag16>.2d, v9.2s, v8.2s
    ldr x<sum_1_8>, [x3, #1872]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w<sum_1_7>, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w<sum_1_7>, x<scalar17>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w<sum_1_5>, x<scalar17>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<resident_high3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w11, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<resident_high3>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<resident_high2>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w11, x<scalar17>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w10, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<resident_high2>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<resident_high1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w10, x<scalar17>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w9, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<resident_high1>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<resident_high0>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w9, x<scalar17>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w8, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<resident_high0>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w8, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1408]
    umov x4, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1416]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1424]
    umov x4, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1432]
slothy_zone53_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone54_begin:
    ldr x<sum_0_0>, [x3, #1728]
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w<sum_1_7>, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w<sum_1_7>, x<scalar19>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w<sum_1_5>, x<scalar19>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<resident_high3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w11, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<resident_high3>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<resident_high2>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w11, x<scalar19>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w10, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<resident_high2>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<resident_high1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w10, x<scalar19>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w9, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<resident_high1>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<resident_high0>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w9, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1440]
    umov x4, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1448]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1456]
    umov x4, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1464]
slothy_zone54_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone55_begin:
    ldr x<sum_0_1>, [x3, #1736]
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w<sum_1_7>, x<scalar20>
    smlal2 v<diag21>.2d, v21.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v21.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w<sum_1_7>, x<scalar21>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w<sum_1_5>, x<scalar21>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<resident_high3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w11, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<resident_high3>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<resident_high2>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w11, x<scalar21>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w10, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<resident_high2>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<resident_high1>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w10, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1472]
    umov x4, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1480]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1488]
    umov x4, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1496]
slothy_zone55_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone56_begin:
    ldr x<sum_0_2>, [x3, #1744]
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smull2 v<diag22>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smull2 v<diag23>.2d, v21.4s, v8.4s
    smull x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v21.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w<sum_1_7>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w<sum_1_7>, x<scalar23>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w<sum_1_5>, x<scalar23>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<resident_high3>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w11, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<resident_high3>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<resident_high2>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w11, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1504]
    umov x4, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1512]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1520]
    umov x4, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1528]
slothy_zone56_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone57_begin:
    ldr x<sum_0_3>, [x3, #1752]
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smull2 v<diag24>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w<sum_1_7>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w<sum_1_7>, x<scalar25>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w<sum_1_5>, x<scalar25>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<resident_high3>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1536]
    umov x4, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1544]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1552]
    umov x4, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1560]
slothy_zone57_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone58_begin:
    ldr x<sum_0_4>, [x3, #1760]
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smull2 v<diag26>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w<sum_1_7>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w<sum_1_7>, x<scalar27>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w<sum_1_5>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1568]
    umov x4, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1576]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1584]
    umov x4, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1592]
slothy_zone58_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone59_begin:
    ldr x<sum_0_5>, [x3, #1768]
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    smull2 v<diag28>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w<sum_1_7>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w<sum_1_7>, x<scalar29>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1600]
    umov x4, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1608]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1616]
    umov x4, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1624]
slothy_zone59_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone60_begin:
    ldr x<sum_0_6>, [x3, #1776]
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    smull2 v<diag30>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w<sum_1_7>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w<sum_1_7>, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1632]
    umov x4, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1640]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1648]
    umov x4, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1656]
slothy_zone60_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone61_begin:
    ldr x<sum_0_7>, [x3, #1784]
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1664]
    umov x4, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1672]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1680]
    umov x4, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1688]
slothy_zone61_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone62_begin:
    ldr x<sum_0_8>, [x3, #1792]
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1696]
    umov x4, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1704]
slothy_zone62_end:

    // Consume the last delayed odd diagonal.
slothy_zone63_begin:
    str x4, [x3, #1712]
slothy_zone63_end:

    // Use the upper array for the signed digit differences.
slothy_zone64_begin:
    ldr q<lo>, [x3, #0]
    ldr q<hi>, [x3, #144]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #144]
    ldr q<lo>, [x3, #16]
    ldr q<hi>, [x3, #160]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #160]
    ldr q<lo>, [x3, #32]
    ldr q<hi>, [x3, #176]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #176]
    ldr q<lo>, [x3, #48]
    ldr q<hi>, [x3, #192]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #192]
    ldr q<lo>, [x3, #64]
    ldr q<hi>, [x3, #208]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #208]
    ldr q<lo>, [x3, #80]
    ldr q<hi>, [x3, #224]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #224]
    ldr q<lo>, [x3, #96]
    ldr q<hi>, [x3, #240]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #240]
    ldr q<lo>, [x3, #112]
    ldr q<hi>, [x3, #256]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #256]
    ldr q<lo>, [x3, #128]
    ldr q<hi>, [x3, #272]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #272]
slothy_zone64_end:

    // Use the upper array for the signed digit differences.
slothy_zone65_begin:
    ldr q<lo>, [x3, #288]
    ldr q<hi>, [x3, #432]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #432]
    ldr q<lo>, [x3, #304]
    ldr q<hi>, [x3, #448]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #448]
    ldr q<lo>, [x3, #320]
    ldr q<hi>, [x3, #464]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #464]
    ldr q<lo>, [x3, #336]
    ldr q<hi>, [x3, #480]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #480]
    ldr q<lo>, [x3, #352]
    ldr q<hi>, [x3, #496]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #496]
    ldr q<lo>, [x3, #368]
    ldr q<hi>, [x3, #512]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #512]
    ldr q<lo>, [x3, #384]
    ldr q<hi>, [x3, #528]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #528]
    ldr q<lo>, [x3, #400]
    ldr q<hi>, [x3, #544]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #544]
    ldr q<lo>, [x3, #416]
    ldr q<hi>, [x3, #560]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #560]
slothy_zone65_end:

    // Cache the right operand's coefficient groups.
slothy_zone66_begin:
    ldr q0, [x3, #432]
    ldr q1, [x3, #448]
    ldr q2, [x3, #464]
    ldr q3, [x3, #480]
    ldr q4, [x3, #496]
    ldr q5, [x3, #512]
    ldr q6, [x3, #528]
    ldr q7, [x3, #544]
    ldr q8, [x3, #560]
slothy_zone66_end:

    // Initialize the integer carry and output word packers.
slothy_zone67_begin:
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone67_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone68_begin:
    ldr x<coefficient>, [x3, #576]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #584]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #29
    ldr x<coefficient>, [x3, #592]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #58
    str x5, [x0, #0]
    lsr x6, x<digit_out>, #6
    ldr x<coefficient>, [x3, #600]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #23
    ldr x<coefficient>, [x3, #608]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #8]
    lsr x5, x<digit_out>, #12
    ldr x<coefficient>, [x3, #616]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #17
    ldr x<coefficient>, [x3, #624]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #46
    str x5, [x0, #16]
    lsr x6, x<digit_out>, #18
    ldr x<coefficient>, [x3, #632]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #11
slothy_zone68_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone69_begin:
    ldr x<coefficient>, [x3, #640]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #24]
    lsr x5, x<digit_out>, #24
    ldr x<coefficient>, [x3, #648]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #5
    ldr x<coefficient>, [x3, #656]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #34
    ldr x<coefficient>, [x3, #664]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #63
    str x5, [x0, #32]
    lsr x6, x<digit_out>, #1
    ldr x<coefficient>, [x3, #672]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #680]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #57
    str x6, [x0, #40]
    lsr x5, x<digit_out>, #7
    ldr x<coefficient>, [x3, #688]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #22
    ldr x<coefficient>, [x3, #696]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #51
    str x5, [x0, #48]
    lsr x6, x<digit_out>, #13
slothy_zone69_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone70_begin:
    ldr x<coefficient>, [x3, #704]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #16
    ldr x<coefficient>, [x3, #712]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #45
    str x6, [x0, #56]
    lsr x5, x<digit_out>, #19
    ldr x<coefficient>, [x3, #720]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #10
    ldr x<coefficient>, [x3, #728]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #39
    str x5, [x0, #64]
    lsr x6, x<digit_out>, #25
    ldr x<coefficient>, [x3, #736]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #4
    ldr x<coefficient>, [x3, #744]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #33
    ldr x<coefficient>, [x3, #752]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #62
    str x6, [x0, #72]
    lsr x5, x<digit_out>, #2
    ldr x<coefficient>, [x3, #760]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #27
slothy_zone70_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone71_begin:
    ldr x<coefficient>, [x3, #768]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #80]
    lsr x6, x<digit_out>, #8
    ldr x<coefficient>, [x3, #776]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #21
    ldr x<coefficient>, [x3, #784]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #50
    str x6, [x0, #88]
    lsr x5, x<digit_out>, #14
    ldr x<coefficient>, [x3, #792]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #15
    ldr x<coefficient>, [x3, #800]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #96]
    lsr x6, x<digit_out>, #20
    ldr x<coefficient>, [x3, #808]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #9
    ldr x<coefficient>, [x3, #816]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #38
    str x6, [x0, #104]
    lsr x5, x<digit_out>, #26
    ldr x<coefficient>, [x3, #824]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #3
slothy_zone71_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone72_begin:
    ldr x<coefficient>, [x3, #832]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #32
    ldr x<coefficient>, [x3, #840]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #61
    str x5, [x0, #112]
    lsr x6, x<digit_out>, #3
    ldr x<coefficient>, [x3, #848]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #26
    ldr x<coefficient>, [x3, #856]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #55
    str x6, [x0, #120]
    lsr x5, x<digit_out>, #9
slothy_zone72_end:

    // Load the left coefficients and stage both parity sums.
slothy_zone73_begin:
    ldr q9, [x3, #144]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1728]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1808]
    ldr q10, [x3, #160]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1736]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1816]
    ldr q11, [x3, #176]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1744]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1824]
    ldr q12, [x3, #192]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1752]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1832]
    ldr q13, [x3, #208]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1760]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1840]
    ldr q14, [x3, #224]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1768]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1848]
    ldr q15, [x3, #240]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1776]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1856]
    ldr q16, [x3, #256]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1784]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1864]
    ldr q17, [x3, #272]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #1792]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #1872]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    ext v21.16b, v12.16b, v12.16b, #8
    mov x7, #0
slothy_zone73_end:

    // Keep the low right-hand evaluation pairs in general-purpose registers.
slothy_zone74_begin:
    ldr x8, [x3, #1808]
    ldr x9, [x3, #1816]
    ldr x10, [x3, #1824]
    ldr x11, [x3, #1832]
slothy_zone74_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone75_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag0>.2d, v9.2s, v0.2s
    smull x<scalar0>, w<sum_0_0>, w8
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smull x<scalar1>, w<sum_0_0>, w<resident_high0>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w8, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #864]
    ldr x<term>, [x3, #576]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1152]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #20
    umov x7, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #872]
    ldr x<term>, [x3, #584]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1160]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #49
    str x5, [x0, #128]
    lsr x6, x<digit_out>, #15
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #880]
    ldr x<term>, [x3, #592]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1168]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #14
    umov x7, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #888]
    ldr x<term>, [x3, #600]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1176]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #43
    str x6, [x0, #136]
    lsr x5, x<digit_out>, #21
slothy_zone75_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone76_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag2>.2d, v9.2s, v1.2s
    smull x<scalar2>, w<sum_0_0>, w9
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smull x<scalar3>, w<sum_0_0>, w<resident_high1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<resident_high0>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w9, x<scalar3>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w8, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<resident_high0>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w8, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #896]
    ldr x<term>, [x3, #608]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1184]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #8
    umov x7, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #904]
    ldr x<term>, [x3, #616]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1192]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #37
    str x5, [x0, #144]
    lsr x6, x<digit_out>, #27
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #912]
    ldr x<term>, [x3, #624]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1200]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #2
    umov x7, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #920]
    ldr x<term>, [x3, #632]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1208]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #31
slothy_zone76_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone77_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag4>.2d, v9.2s, v2.2s
    smull x<scalar4>, w<sum_0_0>, w10
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smull x<scalar5>, w<sum_0_0>, w<resident_high2>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<resident_high1>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w10, x<scalar5>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w9, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<resident_high1>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<resident_high0>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w9, x<scalar5>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w8, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<resident_high0>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w8, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #928]
    ldr x<term>, [x3, #640]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1216]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #152]
    lsr x5, x<digit_out>, #4
    umov x7, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #936]
    ldr x<term>, [x3, #648]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1224]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #25
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #944]
    ldr x<term>, [x3, #656]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1232]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #54
    str x5, [x0, #160]
    lsr x6, x<digit_out>, #10
    umov x7, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #952]
    ldr x<term>, [x3, #664]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1240]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #19
slothy_zone77_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone78_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag6>.2d, v9.2s, v3.2s
    smull x<scalar6>, w<sum_0_0>, w11
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smull x<scalar7>, w<sum_0_0>, w<resident_high3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<resident_high2>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w11, x<scalar7>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w10, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<resident_high2>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<resident_high1>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w10, x<scalar7>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w9, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<resident_high1>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<resident_high0>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w9, x<scalar7>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w8, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<resident_high0>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal v<diag7>.2d, v21.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w8, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #960]
    ldr x<term>, [x3, #672]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1248]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #168]
    lsr x5, x<digit_out>, #16
    umov x7, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #968]
    ldr x<term>, [x3, #680]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1256]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #13
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #976]
    ldr x<term>, [x3, #688]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1264]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #42
    str x5, [x0, #176]
    lsr x6, x<digit_out>, #22
    umov x7, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #984]
    ldr x<term>, [x3, #696]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1272]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #7
slothy_zone78_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone79_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #1840]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<resident_high3>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w11, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<resident_high3>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<resident_high2>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w11, x<scalar9>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w10, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<resident_high2>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<resident_high1>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w10, x<scalar9>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w9, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<resident_high1>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<resident_high0>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w9, x<scalar9>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w8, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<resident_high0>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w8, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #992]
    ldr x<term>, [x3, #704]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1280]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #184]
    lsr x5, x<digit_out>, #28
    umov x7, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1000]
    ldr x<term>, [x3, #712]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1288]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #1
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1008]
    ldr x<term>, [x3, #720]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1296]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #30
    umov x7, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1016]
    ldr x<term>, [x3, #728]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1304]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #59
    str x5, [x0, #192]
    lsr x6, x<digit_out>, #5
slothy_zone79_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone80_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag10>.2d, v9.2s, v5.2s
    ldr x<sum_1_5>, [x3, #1848]
    smull x<scalar10>, w<sum_0_0>, w<sum_1_5>
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w<sum_1_5>, x<scalar11>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<resident_high3>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w11, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<resident_high3>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<resident_high2>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w11, x<scalar11>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w10, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<resident_high2>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<resident_high1>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w10, x<scalar11>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w9, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<resident_high1>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<resident_high0>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w9, x<scalar11>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w8, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<resident_high0>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w8, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1024]
    ldr x<term>, [x3, #736]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1312]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #24
    umov x7, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1032]
    ldr x<term>, [x3, #744]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1320]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #53
    str x6, [x0, #200]
    lsr x5, x<digit_out>, #11
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1040]
    ldr x<term>, [x3, #752]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1328]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #18
    umov x7, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1048]
    ldr x<term>, [x3, #760]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1336]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #47
    str x5, [x0, #208]
    lsr x6, x<digit_out>, #17
slothy_zone80_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone81_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag12>.2d, v9.2s, v6.2s
    ldr x<sum_1_6>, [x3, #1856]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w<sum_1_5>, x<scalar13>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<resident_high3>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w11, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<resident_high3>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<resident_high2>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w11, x<scalar13>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w10, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<resident_high2>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<resident_high1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w10, x<scalar13>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w9, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<resident_high1>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<resident_high0>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w9, x<scalar13>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w8, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<resident_high0>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w8, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1056]
    ldr x<term>, [x3, #768]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1344]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #12
    umov x7, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1064]
    ldr x<term>, [x3, #776]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1352]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #41
    str x6, [x0, #216]
    lsr x5, x<digit_out>, #23
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1072]
    ldr x<term>, [x3, #784]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1360]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #6
    umov x7, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1080]
    ldr x<term>, [x3, #792]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1368]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #35
    str x5, [x0, #224]
    lsr x6, x<digit_out>, #29
slothy_zone81_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone82_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag14>.2d, v9.2s, v7.2s
    ldr x<sum_1_7>, [x3, #1864]
    smull x<scalar14>, w<sum_0_0>, w<sum_1_7>
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w<sum_1_7>, x<scalar15>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w<sum_1_5>, x<scalar15>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<resident_high3>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w11, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<resident_high3>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<resident_high2>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w11, x<scalar15>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w10, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<resident_high2>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<resident_high1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w10, x<scalar15>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w9, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<resident_high1>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<resident_high0>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w9, x<scalar15>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w8, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<resident_high0>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w8, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1088]
    ldr x<term>, [x3, #800]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1376]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #0
    umov x7, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1096]
    ldr x<term>, [x3, #808]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1384]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #29
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1104]
    ldr x<term>, [x3, #816]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1392]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #58
    str x6, [x0, #232]
    lsr x5, x<digit_out>, #6
    umov x7, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1112]
    ldr x<term>, [x3, #824]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1400]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #23
slothy_zone82_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone83_begin:
    ldr x<sum_0_0>, [x3, #1728]
    smull v<diag16>.2d, v9.2s, v8.2s
    ldr x<sum_1_8>, [x3, #1872]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w<sum_1_7>, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w<sum_1_7>, x<scalar17>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w<sum_1_5>, x<scalar17>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<resident_high3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w11, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<resident_high3>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<resident_high2>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w11, x<scalar17>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w10, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<resident_high2>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<resident_high1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w10, x<scalar17>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w9, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<resident_high1>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<resident_high0>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w9, x<scalar17>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w8, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<resident_high0>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w8, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1120]
    ldr x<term>, [x3, #832]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1408]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #240]
    lsr x6, x<digit_out>, #12
    umov x7, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1128]
    ldr x<term>, [x3, #840]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1416]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #17
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1136]
    ldr x<term>, [x3, #848]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1424]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #46
    str x6, [x0, #248]
    lsr x5, x<digit_out>, #18
    umov x7, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #856]
    ldr x<term>, [x3, #1432]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #11
slothy_zone83_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone84_begin:
    ldr x<sum_0_0>, [x3, #1728]
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>
    ldr x<sum_0_1>, [x3, #1736]
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w<sum_1_7>, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w<sum_1_7>, x<scalar19>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w<sum_1_5>, x<scalar19>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<resident_high3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w11, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<resident_high3>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<resident_high2>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w11, x<scalar19>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w10, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<resident_high2>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<resident_high1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w10, x<scalar19>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w9, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<resident_high1>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    lsr x<resident_high0>, x8, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<resident_high0>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w9, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #864]
    ldr x<term>, [x3, #1440]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1152]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #40
    str x5, [x0, #256]
    lsr x6, x<digit_out>, #24
    umov x7, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #872]
    ldr x<term>, [x3, #1448]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1160]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #5
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #880]
    ldr x<term>, [x3, #1456]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1168]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #34
    umov x7, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #888]
    ldr x<term>, [x3, #1464]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1176]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #63
    str x6, [x0, #264]
    lsr x5, x<digit_out>, #1
slothy_zone84_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone85_begin:
    ldr x<sum_0_1>, [x3, #1736]
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>
    ldr x<sum_0_2>, [x3, #1744]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w<sum_1_7>, x<scalar20>
    smlal2 v<diag21>.2d, v21.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v21.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w<sum_1_7>, x<scalar21>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w<sum_1_5>, x<scalar21>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<resident_high3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w11, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<resident_high3>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<resident_high2>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w11, x<scalar21>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w10, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<resident_high2>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    lsr x<resident_high1>, x9, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<resident_high1>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w10, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #896]
    ldr x<term>, [x3, #1472]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1184]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #28
    umov x7, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #904]
    ldr x<term>, [x3, #1480]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1192]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #57
    str x5, [x0, #272]
    lsr x6, x<digit_out>, #7
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #912]
    ldr x<term>, [x3, #1488]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1200]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #22
    umov x7, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #920]
    ldr x<term>, [x3, #1496]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1208]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #51
    str x6, [x0, #280]
    lsr x5, x<digit_out>, #13
slothy_zone85_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone86_begin:
    ldr x<sum_0_2>, [x3, #1744]
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smull2 v<diag22>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>
    ldr x<sum_0_3>, [x3, #1752]
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smull2 v<diag23>.2d, v21.4s, v8.4s
    smull x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v21.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w<sum_1_7>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w<sum_1_7>, x<scalar23>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w<sum_1_5>, x<scalar23>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<resident_high3>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w11, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<resident_high3>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    lsr x<resident_high2>, x10, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<resident_high2>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w11, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #928]
    ldr x<term>, [x3, #1504]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1216]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #16
    umov x7, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #936]
    ldr x<term>, [x3, #1512]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1224]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #45
    str x5, [x0, #288]
    lsr x6, x<digit_out>, #19
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #944]
    ldr x<term>, [x3, #1520]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1232]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #10
    umov x7, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #952]
    ldr x<term>, [x3, #1528]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1240]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #39
    str x6, [x0, #296]
    lsr x5, x<digit_out>, #25
slothy_zone86_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone87_begin:
    ldr x<sum_0_3>, [x3, #1752]
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smull2 v<diag24>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>
    ldr x<sum_0_4>, [x3, #1760]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w<sum_1_7>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w<sum_1_7>, x<scalar25>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w<sum_1_5>, x<scalar25>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    lsr x<resident_high3>, x11, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<resident_high3>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #960]
    ldr x<term>, [x3, #1536]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1248]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #4
    umov x7, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #968]
    ldr x<term>, [x3, #1544]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1256]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #33
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #976]
    ldr x<term>, [x3, #1552]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1264]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #62
    str x5, [x0, #304]
    lsr x6, x<digit_out>, #2
    umov x7, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #984]
    ldr x<term>, [x3, #1560]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1272]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #27
slothy_zone87_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone88_begin:
    ldr x<sum_0_4>, [x3, #1760]
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smull2 v<diag26>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>
    ldr x<sum_0_5>, [x3, #1768]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w<sum_1_7>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w<sum_1_7>, x<scalar27>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #1840]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w<sum_1_5>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #992]
    ldr x<term>, [x3, #1568]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1280]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #56
    str x6, [x0, #312]
    lsr x5, x<digit_out>, #8
    umov x7, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1000]
    ldr x<term>, [x3, #1576]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1288]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #21
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1008]
    ldr x<term>, [x3, #1584]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1296]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #50
    str x5, [x0, #320]
    lsr x6, x<digit_out>, #14
    umov x7, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1016]
    ldr x<term>, [x3, #1592]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1304]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #15
slothy_zone88_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone89_begin:
    ldr x<sum_0_5>, [x3, #1768]
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    smull2 v<diag28>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>
    ldr x<sum_0_6>, [x3, #1776]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w<sum_1_7>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w<sum_1_7>, x<scalar29>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #1848]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1024]
    ldr x<term>, [x3, #1600]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1312]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #44
    str x6, [x0, #328]
    lsr x5, x<digit_out>, #20
    umov x7, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1032]
    ldr x<term>, [x3, #1608]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1320]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #9
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1040]
    ldr x<term>, [x3, #1616]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1328]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #38
    str x5, [x0, #336]
    lsr x6, x<digit_out>, #26
    umov x7, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1048]
    ldr x<term>, [x3, #1624]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1336]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #3
slothy_zone89_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone90_begin:
    ldr x<sum_0_6>, [x3, #1776]
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    smull2 v<diag30>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>
    ldr x<sum_0_7>, [x3, #1784]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w<sum_1_7>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #1856]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w<sum_1_7>, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1056]
    ldr x<term>, [x3, #1632]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1344]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #32
    umov x7, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1064]
    ldr x<term>, [x3, #1640]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1352]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #61
    str x6, [x0, #344]
    lsr x5, x<digit_out>, #3
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1072]
    ldr x<term>, [x3, #1648]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1360]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #26
    umov x7, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1080]
    ldr x<term>, [x3, #1656]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1368]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #55
    str x5, [x0, #352]
    lsr x6, x<digit_out>, #9
slothy_zone90_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone91_begin:
    ldr x<sum_0_7>, [x3, #1784]
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>
    ldr x<sum_0_8>, [x3, #1792]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    ldr x<sum_1_7>, [x3, #1864]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1088]
    ldr x<term>, [x3, #1664]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1376]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #20
    umov x7, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1096]
    ldr x<term>, [x3, #1672]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1384]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #49
    str x6, [x0, #360]
    lsr x5, x<digit_out>, #15
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1104]
    ldr x<term>, [x3, #1680]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1392]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #14
    umov x7, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1112]
    ldr x<term>, [x3, #1688]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1400]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #43
    str x5, [x0, #368]
    lsr x6, x<digit_out>, #21
slothy_zone91_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone92_begin:
    ldr x<sum_0_8>, [x3, #1792]
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #1872]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1120]
    ldr x<term>, [x3, #1696]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1408]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #8
    umov x7, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1128]
    ldr x<term>, [x3, #1704]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1416]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #37
    str x6, [x0, #376]
    lsr x5, x<digit_out>, #27
slothy_zone92_end:

    // Consume the last delayed odd diagonal.
slothy_zone93_begin:
    ldr x<coefficient>, [x3, #1136]
    ldr x<term>, [x3, #1712]
    add x<coefficient>, x<coefficient>, x<term>
    ldr x<term>, [x3, #1424]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x7
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #2
slothy_zone93_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone94_begin:
    ldr x<coefficient>, [x3, #1432]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #31
    ldr x<coefficient>, [x3, #1440]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #60
    str x5, [x0, #384]
    lsr x6, x<digit_out>, #4
    ldr x<coefficient>, [x3, #1448]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #25
    ldr x<coefficient>, [x3, #1456]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #54
    str x6, [x0, #392]
    lsr x5, x<digit_out>, #10
    ldr x<coefficient>, [x3, #1464]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #19
    ldr x<coefficient>, [x3, #1472]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #48
    str x5, [x0, #400]
    lsr x6, x<digit_out>, #16
    ldr x<coefficient>, [x3, #1480]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #13
    ldr x<coefficient>, [x3, #1488]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #42
    str x6, [x0, #408]
    lsr x5, x<digit_out>, #22
slothy_zone94_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone95_begin:
    ldr x<coefficient>, [x3, #1496]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #7
    ldr x<coefficient>, [x3, #1504]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #36
    str x5, [x0, #416]
    lsr x6, x<digit_out>, #28
    ldr x<coefficient>, [x3, #1512]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #1
    ldr x<coefficient>, [x3, #1520]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #30
    ldr x<coefficient>, [x3, #1528]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #59
    str x6, [x0, #424]
    lsr x5, x<digit_out>, #5
    ldr x<coefficient>, [x3, #1536]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #24
    ldr x<coefficient>, [x3, #1544]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #53
    str x5, [x0, #432]
    lsr x6, x<digit_out>, #11
    ldr x<coefficient>, [x3, #1552]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #18
slothy_zone95_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone96_begin:
    ldr x<coefficient>, [x3, #1560]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #47
    str x6, [x0, #440]
    lsr x5, x<digit_out>, #17
    ldr x<coefficient>, [x3, #1568]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #12
    ldr x<coefficient>, [x3, #1576]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #41
    str x5, [x0, #448]
    lsr x6, x<digit_out>, #23
    ldr x<coefficient>, [x3, #1584]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #6
    ldr x<coefficient>, [x3, #1592]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #35
    str x6, [x0, #456]
    lsr x5, x<digit_out>, #29
    ldr x<coefficient>, [x3, #1600]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #0
    ldr x<coefficient>, [x3, #1608]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #29
    ldr x<coefficient>, [x3, #1616]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #58
    str x5, [x0, #464]
    lsr x6, x<digit_out>, #6
slothy_zone96_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone97_begin:
    ldr x<coefficient>, [x3, #1624]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #23
    ldr x<coefficient>, [x3, #1632]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #472]
    lsr x5, x<digit_out>, #12
    ldr x<coefficient>, [x3, #1640]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #17
    ldr x<coefficient>, [x3, #1648]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #46
    str x5, [x0, #480]
    lsr x6, x<digit_out>, #18
    ldr x<coefficient>, [x3, #1656]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #11
    ldr x<coefficient>, [x3, #1664]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #488]
    lsr x5, x<digit_out>, #24
    ldr x<coefficient>, [x3, #1672]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #5
    ldr x<coefficient>, [x3, #1680]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #34
slothy_zone97_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone98_begin:
    ldr x<coefficient>, [x3, #1688]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #63
    str x5, [x0, #496]
    lsr x6, x<digit_out>, #1
    ldr x<coefficient>, [x3, #1696]
    add x4, x<coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #28
    ldr x<coefficient>, [x3, #1704]
    add x4, x<coefficient>, x4, asr #29
    orr x6, x6, x4, lsl #57
    str x6, [x0, #504]
slothy_zone98_end:
    add sp, sp, #1888
    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #128
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
