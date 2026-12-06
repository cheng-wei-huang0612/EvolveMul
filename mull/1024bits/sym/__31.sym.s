// @id: mull_1024bits__31
// @tags: karatsuba, coefficient-domain, whole-width-parity, neon, fmov-pack, centered
// @parent: mull_1024bits__12
// @note: Directly carry the streamed parity convolution with 2 columns per tile. Signed centered radix 29.
// @region-live-gprs: x3, x4, x5, x6, x7
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20

// ABI: x0 = out[32], x1 = a[16], x2 = b[16]. Inputs are preserved.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
.Lmul1024_coefficient_workspace:
    sub sp, sp, #448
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
    lsr x<window3>, x<limb15>, #52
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
    str q<packed>, [x3, #144]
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
    str q<packed>, [x3, #160]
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
    str q<packed>, [x3, #176]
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
    str q<packed>, [x3, #192]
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
    str q<packed>, [x3, #208]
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
    str q<packed>, [x3, #224]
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
    str q<packed>, [x3, #240]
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
    str q<packed>, [x3, #256]
slothy_zone8_end:

    // Stage a fixed slice of centered input digits.
slothy_zone9_begin:
    ldr x<limb14>, [x2, #112]
    lsr x<window0>, x<limb14>, #29
    ldr x<limb15>, [x2, #120]
    extr x<window1>, x<limb15>, x<limb14>, #58
    lsr x<window2>, x<limb15>, #23
    lsr x<window3>, x<limb15>, #52
    bfi x<window0>, x<window1>, #32, #32
    bfi x<window2>, x<window3>, #32, #32
    fmov d<packed>, x<window0>
    ins v<packed>.d[1], x<window2>
    srshr v<packed>.4s, v<packed>.4s, #3
    str q<packed>, [x3, #272]
slothy_zone9_end:

    // Cache the right operand's coefficient groups.
slothy_zone10_begin:
    ldr q0, [x3, #144]
    ldr q1, [x3, #160]
    ldr q2, [x3, #176]
    ldr q3, [x3, #192]
    ldr q4, [x3, #208]
    ldr q5, [x3, #224]
    ldr q6, [x3, #240]
    ldr q7, [x3, #256]
    ldr q8, [x3, #272]
slothy_zone10_end:

    // Initialize the integer carry and output word packers.
slothy_zone11_begin:
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone11_end:

    // Load the left coefficients and stage both parity sums.
slothy_zone12_begin:
    ldr q9, [x3, #0]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #288]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #368]
    ldr q10, [x3, #16]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #296]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #376]
    ldr q11, [x3, #32]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #304]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #384]
    ldr q12, [x3, #48]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #312]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #392]
    ldr q13, [x3, #64]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #320]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #400]
    ldr q14, [x3, #80]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #328]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #408]
    ldr q15, [x3, #96]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #336]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #416]
    ldr q16, [x3, #112]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #344]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #424]
    ldr q17, [x3, #128]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x<sum>, v<sums>.d[0]
    str x<sum>, [x3, #352]
    umov x<sum>, v<sums>.d[1]
    str x<sum>, [x3, #432]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    mov x7, #0
slothy_zone12_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone13_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag0>.2d, v9.2s, v0.2s
    ldr x<sum_1_0>, [x3, #368]
    smull x<scalar0>, w<sum_0_0>, w<sum_1_0>
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smull x<scalar1>, w<sum_0_0>, w<odd_sum_1_1>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<odd_sum_0_1>, w<sum_1_0>, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #0
    umov x7, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #29
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #58
    str x5, [x0, #0]
    lsr x6, x<digit_out>, #6
    umov x7, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #23
slothy_zone13_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone14_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag2>.2d, v9.2s, v1.2s
    ldr x<sum_1_1>, [x3, #376]
    smull x<scalar2>, w<sum_0_0>, w<sum_1_1>
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smull x<scalar3>, w<sum_0_0>, w<odd_sum_1_3>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar2>, w<odd_sum_0_1>, w<odd_sum_1_1>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<odd_sum_0_1>, w<sum_1_1>, x<scalar3>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w<sum_0_1>, w<sum_1_0>, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w<sum_0_1>, w<odd_sum_1_1>, x<scalar3>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<odd_sum_0_3>, w<sum_1_0>, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #8]
    lsr x5, x<digit_out>, #12
    umov x7, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #17
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #46
    str x5, [x0, #16]
    lsr x6, x<digit_out>, #18
    umov x7, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #11
slothy_zone14_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone15_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag4>.2d, v9.2s, v2.2s
    ldr x<sum_1_2>, [x3, #384]
    smull x<scalar4>, w<sum_0_0>, w<sum_1_2>
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smull x<scalar5>, w<sum_0_0>, w<odd_sum_1_5>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar4>, w<odd_sum_0_1>, w<odd_sum_1_3>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<odd_sum_0_1>, w<sum_1_2>, x<scalar5>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w<sum_0_1>, w<sum_1_1>, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w<sum_0_1>, w<odd_sum_1_3>, x<scalar5>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar4>, w<odd_sum_0_3>, w<odd_sum_1_1>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<odd_sum_0_3>, w<sum_1_1>, x<scalar5>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<sum_0_2>, w<sum_1_0>, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<sum_0_2>, w<odd_sum_1_1>, x<scalar5>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<odd_sum_0_5>, w<sum_1_0>, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #24]
    lsr x5, x<digit_out>, #24
    umov x7, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #5
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #34
    umov x7, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #63
    str x5, [x0, #32]
    lsr x6, x<digit_out>, #1
slothy_zone15_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone16_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag6>.2d, v9.2s, v3.2s
    ldr x<sum_1_3>, [x3, #392]
    smull x<scalar6>, w<sum_0_0>, w<sum_1_3>
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smull x<scalar7>, w<sum_0_0>, w<odd_sum_1_7>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar6>, w<odd_sum_0_1>, w<odd_sum_1_5>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<odd_sum_0_1>, w<sum_1_3>, x<scalar7>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w<sum_0_1>, w<sum_1_2>, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w<sum_0_1>, w<odd_sum_1_5>, x<scalar7>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar6>, w<odd_sum_0_3>, w<odd_sum_1_3>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<odd_sum_0_3>, w<sum_1_2>, x<scalar7>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<sum_0_2>, w<sum_1_1>, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<sum_0_2>, w<odd_sum_1_3>, x<scalar7>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar6>, w<odd_sum_0_5>, w<odd_sum_1_1>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<odd_sum_0_5>, w<sum_1_1>, x<scalar7>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<sum_0_3>, w<sum_1_0>, x<scalar6>
    smlal2 v<diag7>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar7>, w<sum_0_3>, w<odd_sum_1_1>, x<scalar7>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag7>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar7>, w<odd_sum_0_7>, w<sum_1_0>, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #28
    umov x7, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #57
    str x6, [x0, #40]
    lsr x5, x<digit_out>, #7
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #22
    umov x7, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #51
    str x5, [x0, #48]
    lsr x6, x<digit_out>, #13
slothy_zone16_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone17_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #400]
    smull x<scalar8>, w<sum_0_0>, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w<sum_0_0>, w<odd_sum_1_9>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar8>, w<odd_sum_0_1>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<odd_sum_0_1>, w<sum_1_4>, x<scalar9>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w<sum_0_1>, w<sum_1_3>, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w<sum_0_1>, w<odd_sum_1_7>, x<scalar9>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar8>, w<odd_sum_0_3>, w<odd_sum_1_5>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<odd_sum_0_3>, w<sum_1_3>, x<scalar9>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<sum_0_2>, w<sum_1_2>, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<sum_0_2>, w<odd_sum_1_5>, x<scalar9>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar8>, w<odd_sum_0_5>, w<odd_sum_1_3>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<odd_sum_0_5>, w<sum_1_2>, x<scalar9>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<sum_0_3>, w<sum_1_1>, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar9>, w<sum_0_3>, w<odd_sum_1_3>, x<scalar9>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar8>, w<odd_sum_0_7>, w<odd_sum_1_1>, x<scalar8>
    smlal v<diag9>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar9>, w<odd_sum_0_7>, w<sum_1_1>, x<scalar9>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<sum_0_4>, w<sum_1_0>, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<sum_0_4>, w<odd_sum_1_1>, x<scalar9>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<odd_sum_0_9>, w<sum_1_0>, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #16
    umov x7, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #45
    str x6, [x0, #56]
    lsr x5, x<digit_out>, #19
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #10
    umov x7, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #39
    str x5, [x0, #64]
    lsr x6, x<digit_out>, #25
slothy_zone17_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone18_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag10>.2d, v9.2s, v5.2s
    ldr x<sum_1_5>, [x3, #408]
    smull x<scalar10>, w<sum_0_0>, w<sum_1_5>
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w<sum_0_0>, w<odd_sum_1_11>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<odd_sum_0_1>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<odd_sum_0_1>, w<sum_1_5>, x<scalar11>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w<sum_0_1>, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w<sum_0_1>, w<odd_sum_1_9>, x<scalar11>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar10>, w<odd_sum_0_3>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<odd_sum_0_3>, w<sum_1_4>, x<scalar11>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<sum_0_2>, w<sum_1_3>, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<sum_0_2>, w<odd_sum_1_7>, x<scalar11>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar10>, w<odd_sum_0_5>, w<odd_sum_1_5>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<odd_sum_0_5>, w<sum_1_3>, x<scalar11>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<sum_0_3>, w<sum_1_2>, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar11>, w<sum_0_3>, w<odd_sum_1_5>, x<scalar11>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar10>, w<odd_sum_0_7>, w<odd_sum_1_3>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar11>, w<odd_sum_0_7>, w<sum_1_2>, x<scalar11>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<sum_0_4>, w<sum_1_1>, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<sum_0_4>, w<odd_sum_1_3>, x<scalar11>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar10>, w<odd_sum_0_9>, w<odd_sum_1_1>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<odd_sum_0_9>, w<sum_1_1>, x<scalar11>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<sum_0_5>, w<sum_1_0>, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<sum_0_5>, w<odd_sum_1_1>, x<scalar11>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<odd_sum_0_11>, w<sum_1_0>, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #4
    umov x7, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #33
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #62
    str x6, [x0, #72]
    lsr x5, x<digit_out>, #2
    umov x7, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #27
slothy_zone18_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone19_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag12>.2d, v9.2s, v6.2s
    ldr x<sum_1_6>, [x3, #416]
    smull x<scalar12>, w<sum_0_0>, w<sum_1_6>
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smull x<scalar13>, w<sum_0_0>, w<odd_sum_1_13>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<odd_sum_0_1>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<odd_sum_0_1>, w<sum_1_6>, x<scalar13>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w<sum_0_1>, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w<sum_0_1>, w<odd_sum_1_11>, x<scalar13>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<odd_sum_0_3>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<odd_sum_0_3>, w<sum_1_5>, x<scalar13>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<sum_0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<sum_0_2>, w<odd_sum_1_9>, x<scalar13>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar12>, w<odd_sum_0_5>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<odd_sum_0_5>, w<sum_1_4>, x<scalar13>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<sum_0_3>, w<sum_1_3>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar13>, w<sum_0_3>, w<odd_sum_1_7>, x<scalar13>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar12>, w<odd_sum_0_7>, w<odd_sum_1_5>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar13>, w<odd_sum_0_7>, w<sum_1_3>, x<scalar13>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<sum_0_4>, w<sum_1_2>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<sum_0_4>, w<odd_sum_1_5>, x<scalar13>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar12>, w<odd_sum_0_9>, w<odd_sum_1_3>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<odd_sum_0_9>, w<sum_1_2>, x<scalar13>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<sum_0_5>, w<sum_1_1>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<sum_0_5>, w<odd_sum_1_3>, x<scalar13>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar12>, w<odd_sum_0_11>, w<odd_sum_1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<odd_sum_0_11>, w<sum_1_1>, x<scalar13>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<sum_0_6>, w<sum_1_0>, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<sum_0_6>, w<odd_sum_1_1>, x<scalar13>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<odd_sum_0_13>, w<sum_1_0>, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #80]
    lsr x6, x<digit_out>, #8
    umov x7, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #21
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #50
    str x6, [x0, #88]
    lsr x5, x<digit_out>, #14
    umov x7, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #15
slothy_zone19_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone20_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag14>.2d, v9.2s, v7.2s
    ldr x<sum_1_7>, [x3, #424]
    smull x<scalar14>, w<sum_0_0>, w<sum_1_7>
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smull x<scalar15>, w<sum_0_0>, w<odd_sum_1_15>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar14>, w<odd_sum_0_1>, w<odd_sum_1_13>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<odd_sum_0_1>, w<sum_1_7>, x<scalar15>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w<sum_0_1>, w<sum_1_6>, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w<sum_0_1>, w<odd_sum_1_13>, x<scalar15>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<odd_sum_0_3>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<odd_sum_0_3>, w<sum_1_6>, x<scalar15>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<sum_0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<sum_0_2>, w<odd_sum_1_11>, x<scalar15>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<odd_sum_0_5>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<odd_sum_0_5>, w<sum_1_5>, x<scalar15>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<sum_0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar15>, w<sum_0_3>, w<odd_sum_1_9>, x<scalar15>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar14>, w<odd_sum_0_7>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar15>, w<odd_sum_0_7>, w<sum_1_4>, x<scalar15>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<sum_0_4>, w<sum_1_3>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<sum_0_4>, w<odd_sum_1_7>, x<scalar15>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar14>, w<odd_sum_0_9>, w<odd_sum_1_5>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<odd_sum_0_9>, w<sum_1_3>, x<scalar15>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<sum_0_5>, w<sum_1_2>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<sum_0_5>, w<odd_sum_1_5>, x<scalar15>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar14>, w<odd_sum_0_11>, w<odd_sum_1_3>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<odd_sum_0_11>, w<sum_1_2>, x<scalar15>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<sum_0_6>, w<sum_1_1>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<sum_0_6>, w<odd_sum_1_3>, x<scalar15>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar14>, w<odd_sum_0_13>, w<odd_sum_1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<odd_sum_0_13>, w<sum_1_1>, x<scalar15>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w<sum_0_7>, w<sum_1_0>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w<sum_0_7>, w<odd_sum_1_1>, x<scalar15>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<odd_sum_0_15>, w<sum_1_0>, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #96]
    lsr x6, x<digit_out>, #20
    umov x7, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #9
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #38
    str x6, [x0, #104]
    lsr x5, x<digit_out>, #26
    umov x7, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #3
slothy_zone20_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone21_begin:
    ldr x<sum_0_0>, [x3, #288]
    smull v<diag16>.2d, v9.2s, v8.2s
    ldr x<sum_1_8>, [x3, #432]
    smull x<scalar16>, w<sum_0_0>, w<sum_1_8>
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar17>, w<sum_0_0>, w<odd_sum_1_17>
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar16>, w<odd_sum_0_1>, w<odd_sum_1_15>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<odd_sum_0_1>, w<sum_1_8>, x<scalar17>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w<sum_0_1>, w<sum_1_7>, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w<sum_0_1>, w<odd_sum_1_15>, x<scalar17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar16>, w<odd_sum_0_3>, w<odd_sum_1_13>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<odd_sum_0_3>, w<sum_1_7>, x<scalar17>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<sum_0_2>, w<sum_1_6>, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<sum_0_2>, w<odd_sum_1_13>, x<scalar17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<odd_sum_0_5>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<odd_sum_0_5>, w<sum_1_6>, x<scalar17>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<sum_0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar17>, w<sum_0_3>, w<odd_sum_1_11>, x<scalar17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<odd_sum_0_7>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar17>, w<odd_sum_0_7>, w<sum_1_5>, x<scalar17>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<sum_0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<sum_0_4>, w<odd_sum_1_9>, x<scalar17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar16>, w<odd_sum_0_9>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<odd_sum_0_9>, w<sum_1_4>, x<scalar17>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<sum_0_5>, w<sum_1_3>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<sum_0_5>, w<odd_sum_1_7>, x<scalar17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar16>, w<odd_sum_0_11>, w<odd_sum_1_5>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<odd_sum_0_11>, w<sum_1_3>, x<scalar17>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<sum_0_6>, w<sum_1_2>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<sum_0_6>, w<odd_sum_1_5>, x<scalar17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar16>, w<odd_sum_0_13>, w<odd_sum_1_3>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<odd_sum_0_13>, w<sum_1_2>, x<scalar17>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w<sum_0_7>, w<sum_1_1>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w<sum_0_7>, w<odd_sum_1_3>, x<scalar17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar16>, w<odd_sum_0_15>, w<odd_sum_1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<odd_sum_0_15>, w<sum_1_1>, x<scalar17>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w<sum_0_8>, w<sum_1_0>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w<sum_0_8>, w<odd_sum_1_1>, x<scalar17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<odd_sum_0_17>, w<sum_1_0>, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #32
    umov x7, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #61
    str x5, [x0, #112]
    lsr x6, x<digit_out>, #3
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #26
    umov x7, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #55
    str x6, [x0, #120]
    lsr x5, x<digit_out>, #9
slothy_zone21_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone22_begin:
    ldr x<sum_0_0>, [x3, #288]
    lsr x<odd_sum_0_1>, x<sum_0_0>, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar18>, w<odd_sum_0_1>, w<odd_sum_1_17>
    ldr x<sum_0_1>, [x3, #296]
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w<sum_0_1>, w<sum_1_8>, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w<sum_0_1>, w<odd_sum_1_17>
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar18>, w<odd_sum_0_3>, w<odd_sum_1_15>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<odd_sum_0_3>, w<sum_1_8>, x<scalar19>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<sum_0_2>, w<sum_1_7>, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<sum_0_2>, w<odd_sum_1_15>, x<scalar19>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar18>, w<odd_sum_0_5>, w<odd_sum_1_13>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<odd_sum_0_5>, w<sum_1_7>, x<scalar19>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<sum_0_3>, w<sum_1_6>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar19>, w<sum_0_3>, w<odd_sum_1_13>, x<scalar19>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<odd_sum_0_7>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar19>, w<odd_sum_0_7>, w<sum_1_6>, x<scalar19>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<sum_0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<sum_0_4>, w<odd_sum_1_11>, x<scalar19>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<odd_sum_0_9>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<odd_sum_0_9>, w<sum_1_5>, x<scalar19>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<sum_0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<sum_0_5>, w<odd_sum_1_9>, x<scalar19>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar18>, w<odd_sum_0_11>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<odd_sum_0_11>, w<sum_1_4>, x<scalar19>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<sum_0_6>, w<sum_1_3>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<sum_0_6>, w<odd_sum_1_7>, x<scalar19>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar18>, w<odd_sum_0_13>, w<odd_sum_1_5>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<odd_sum_0_13>, w<sum_1_3>, x<scalar19>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w<sum_0_7>, w<sum_1_2>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w<sum_0_7>, w<odd_sum_1_5>, x<scalar19>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar18>, w<odd_sum_0_15>, w<odd_sum_1_3>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<odd_sum_0_15>, w<sum_1_2>, x<scalar19>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w<sum_0_8>, w<sum_1_1>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w<sum_0_8>, w<odd_sum_1_3>, x<scalar19>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    ldr x<sum_1_0>, [x3, #368]
    lsr x<odd_sum_1_1>, x<sum_1_0>, #32
    smaddl x<scalar18>, w<odd_sum_0_17>, w<odd_sum_1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<odd_sum_0_17>, w<sum_1_1>, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #20
    umov x7, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #49
    str x5, [x0, #128]
    lsr x6, x<digit_out>, #15
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #14
    umov x7, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #43
    str x6, [x0, #136]
    lsr x5, x<digit_out>, #21
slothy_zone22_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone23_begin:
    ldr x<sum_0_1>, [x3, #296]
    lsr x<odd_sum_0_3>, x<sum_0_1>, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar20>, w<odd_sum_0_3>, w<odd_sum_1_17>
    ldr x<sum_0_2>, [x3, #304]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<sum_0_2>, w<sum_1_8>, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<sum_0_2>, w<odd_sum_1_17>
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar20>, w<odd_sum_0_5>, w<odd_sum_1_15>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<odd_sum_0_5>, w<sum_1_8>, x<scalar21>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<sum_0_3>, w<sum_1_7>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar21>, w<sum_0_3>, w<odd_sum_1_15>, x<scalar21>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar20>, w<odd_sum_0_7>, w<odd_sum_1_13>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar21>, w<odd_sum_0_7>, w<sum_1_7>, x<scalar21>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<sum_0_4>, w<sum_1_6>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<sum_0_4>, w<odd_sum_1_13>, x<scalar21>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<odd_sum_0_9>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<odd_sum_0_9>, w<sum_1_6>, x<scalar21>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<sum_0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<sum_0_5>, w<odd_sum_1_11>, x<scalar21>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<odd_sum_0_11>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<odd_sum_0_11>, w<sum_1_5>, x<scalar21>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<sum_0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<sum_0_6>, w<odd_sum_1_9>, x<scalar21>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar20>, w<odd_sum_0_13>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<odd_sum_0_13>, w<sum_1_4>, x<scalar21>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w<sum_0_7>, w<sum_1_3>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w<sum_0_7>, w<odd_sum_1_7>, x<scalar21>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar20>, w<odd_sum_0_15>, w<odd_sum_1_5>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<odd_sum_0_15>, w<sum_1_3>, x<scalar21>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w<sum_0_8>, w<sum_1_2>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w<sum_0_8>, w<odd_sum_1_5>, x<scalar21>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    ldr x<sum_1_1>, [x3, #376]
    lsr x<odd_sum_1_3>, x<sum_1_1>, #32
    smaddl x<scalar20>, w<odd_sum_0_17>, w<odd_sum_1_3>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<odd_sum_0_17>, w<sum_1_2>, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #8
    umov x7, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #37
    str x5, [x0, #144]
    lsr x6, x<digit_out>, #27
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #2
    umov x7, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #31
slothy_zone23_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone24_begin:
    ldr x<sum_0_2>, [x3, #304]
    lsr x<odd_sum_0_5>, x<sum_0_2>, #32
    smull2 v<diag22>.2d, v11.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar22>, w<odd_sum_0_5>, w<odd_sum_1_17>
    ldr x<sum_0_3>, [x3, #312]
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<sum_0_3>, w<sum_1_8>, x<scalar22>
    smull2 v<diag23>.2d, v<rotated>.4s, v8.4s
    smull x<scalar23>, w<sum_0_3>, w<odd_sum_1_17>
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    ext v<rotated>.16b, v12.16b, v12.16b, #8
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar22>, w<odd_sum_0_7>, w<odd_sum_1_15>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar23>, w<odd_sum_0_7>, w<sum_1_8>, x<scalar23>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<sum_0_4>, w<sum_1_7>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<sum_0_4>, w<odd_sum_1_15>, x<scalar23>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar22>, w<odd_sum_0_9>, w<odd_sum_1_13>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<odd_sum_0_9>, w<sum_1_7>, x<scalar23>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<sum_0_5>, w<sum_1_6>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<sum_0_5>, w<odd_sum_1_13>, x<scalar23>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<odd_sum_0_11>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<odd_sum_0_11>, w<sum_1_6>, x<scalar23>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<sum_0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<sum_0_6>, w<odd_sum_1_11>, x<scalar23>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<odd_sum_0_13>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<odd_sum_0_13>, w<sum_1_5>, x<scalar23>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w<sum_0_7>, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w<sum_0_7>, w<odd_sum_1_9>, x<scalar23>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar22>, w<odd_sum_0_15>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<odd_sum_0_15>, w<sum_1_4>, x<scalar23>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w<sum_0_8>, w<sum_1_3>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w<sum_0_8>, w<odd_sum_1_7>, x<scalar23>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    ldr x<sum_1_2>, [x3, #384]
    lsr x<odd_sum_1_5>, x<sum_1_2>, #32
    smaddl x<scalar22>, w<odd_sum_0_17>, w<odd_sum_1_5>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<odd_sum_0_17>, w<sum_1_3>, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #152]
    lsr x5, x<digit_out>, #4
    umov x7, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #25
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #54
    str x5, [x0, #160]
    lsr x6, x<digit_out>, #10
    umov x7, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #19
slothy_zone24_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone25_begin:
    ldr x<sum_0_3>, [x3, #312]
    lsr x<odd_sum_0_7>, x<sum_0_3>, #32
    smull2 v<diag24>.2d, v12.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar24>, w<odd_sum_0_7>, w<odd_sum_1_17>
    ldr x<sum_0_4>, [x3, #320]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<sum_0_4>, w<sum_1_8>, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<sum_0_4>, w<odd_sum_1_17>
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar24>, w<odd_sum_0_9>, w<odd_sum_1_15>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<odd_sum_0_9>, w<sum_1_8>, x<scalar25>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<sum_0_5>, w<sum_1_7>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<sum_0_5>, w<odd_sum_1_15>, x<scalar25>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar24>, w<odd_sum_0_11>, w<odd_sum_1_13>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<odd_sum_0_11>, w<sum_1_7>, x<scalar25>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<sum_0_6>, w<sum_1_6>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<sum_0_6>, w<odd_sum_1_13>, x<scalar25>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<odd_sum_0_13>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<odd_sum_0_13>, w<sum_1_6>, x<scalar25>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w<sum_0_7>, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w<sum_0_7>, w<odd_sum_1_11>, x<scalar25>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<odd_sum_0_15>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<odd_sum_0_15>, w<sum_1_5>, x<scalar25>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w<sum_0_8>, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w<sum_0_8>, w<odd_sum_1_9>, x<scalar25>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    ldr x<sum_1_3>, [x3, #392]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar24>, w<odd_sum_0_17>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<odd_sum_0_17>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #168]
    lsr x5, x<digit_out>, #16
    umov x7, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #13
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #42
    str x5, [x0, #176]
    lsr x6, x<digit_out>, #22
    umov x7, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #7
slothy_zone25_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone26_begin:
    ldr x<sum_0_4>, [x3, #320]
    lsr x<odd_sum_0_9>, x<sum_0_4>, #32
    smull2 v<diag26>.2d, v13.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar26>, w<odd_sum_0_9>, w<odd_sum_1_17>
    ldr x<sum_0_5>, [x3, #328]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<sum_0_5>, w<sum_1_8>, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<sum_0_5>, w<odd_sum_1_17>
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar26>, w<odd_sum_0_11>, w<odd_sum_1_15>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<odd_sum_0_11>, w<sum_1_8>, x<scalar27>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<sum_0_6>, w<sum_1_7>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<sum_0_6>, w<odd_sum_1_15>, x<scalar27>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar26>, w<odd_sum_0_13>, w<odd_sum_1_13>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<odd_sum_0_13>, w<sum_1_7>, x<scalar27>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w<sum_0_7>, w<sum_1_6>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w<sum_0_7>, w<odd_sum_1_13>, x<scalar27>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<odd_sum_0_15>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<odd_sum_0_15>, w<sum_1_6>, x<scalar27>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w<sum_0_8>, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w<sum_0_8>, w<odd_sum_1_11>, x<scalar27>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #400]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<odd_sum_0_17>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<odd_sum_0_17>, w<sum_1_5>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #184]
    lsr x5, x<digit_out>, #28
    umov x7, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #1
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #30
    umov x7, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #59
    str x5, [x0, #192]
    lsr x6, x<digit_out>, #5
slothy_zone26_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone27_begin:
    ldr x<sum_0_5>, [x3, #328]
    lsr x<odd_sum_0_11>, x<sum_0_5>, #32
    smull2 v<diag28>.2d, v14.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar28>, w<odd_sum_0_11>, w<odd_sum_1_17>
    ldr x<sum_0_6>, [x3, #336]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<sum_0_6>, w<sum_1_8>, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<sum_0_6>, w<odd_sum_1_17>
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar28>, w<odd_sum_0_13>, w<odd_sum_1_15>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<odd_sum_0_13>, w<sum_1_8>, x<scalar29>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w<sum_0_7>, w<sum_1_7>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w<sum_0_7>, w<odd_sum_1_15>, x<scalar29>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar28>, w<odd_sum_0_15>, w<odd_sum_1_13>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<odd_sum_0_15>, w<sum_1_7>, x<scalar29>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w<sum_0_8>, w<sum_1_6>, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w<sum_0_8>, w<odd_sum_1_13>, x<scalar29>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #408]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<odd_sum_0_17>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<odd_sum_0_17>, w<sum_1_6>, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #24
    umov x7, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #53
    str x6, [x0, #200]
    lsr x5, x<digit_out>, #11
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #18
    umov x7, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #47
    str x5, [x0, #208]
    lsr x6, x<digit_out>, #17
slothy_zone27_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone28_begin:
    ldr x<sum_0_6>, [x3, #336]
    lsr x<odd_sum_0_13>, x<sum_0_6>, #32
    smull2 v<diag30>.2d, v15.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar30>, w<odd_sum_0_13>, w<odd_sum_1_17>
    ldr x<sum_0_7>, [x3, #344]
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w<sum_0_7>, w<sum_1_8>, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w<sum_0_7>, w<odd_sum_1_17>
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar30>, w<odd_sum_0_15>, w<odd_sum_1_15>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<odd_sum_0_15>, w<sum_1_8>, x<scalar31>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w<sum_0_8>, w<sum_1_7>, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w<sum_0_8>, w<odd_sum_1_15>, x<scalar31>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    ldr x<sum_1_6>, [x3, #416]
    lsr x<odd_sum_1_13>, x<sum_1_6>, #32
    smaddl x<scalar30>, w<odd_sum_0_17>, w<odd_sum_1_13>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<odd_sum_0_17>, w<sum_1_7>, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #12
    umov x7, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #41
    str x6, [x0, #216]
    lsr x5, x<digit_out>, #23
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #6
    umov x7, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #35
    str x5, [x0, #224]
    lsr x6, x<digit_out>, #29
slothy_zone28_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone29_begin:
    ldr x<sum_0_7>, [x3, #344]
    lsr x<odd_sum_0_15>, x<sum_0_7>, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar32>, w<odd_sum_0_15>, w<odd_sum_1_17>
    ldr x<sum_0_8>, [x3, #352]
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w<sum_0_8>, w<sum_1_8>, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w<sum_0_8>, w<odd_sum_1_17>
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    ldr x<sum_1_7>, [x3, #424]
    lsr x<odd_sum_1_15>, x<sum_1_7>, #32
    smaddl x<scalar32>, w<odd_sum_0_17>, w<odd_sum_1_15>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<odd_sum_0_17>, w<sum_1_8>, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #0
    umov x7, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #29
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #58
    str x6, [x0, #232]
    lsr x5, x<digit_out>, #6
    umov x7, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #23
slothy_zone29_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone30_begin:
    ldr x<sum_0_8>, [x3, #352]
    lsr x<odd_sum_0_17>, x<sum_0_8>, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    ldr x<sum_1_8>, [x3, #432]
    lsr x<odd_sum_1_17>, x<sum_1_8>, #32
    smull x<scalar34>, w<odd_sum_0_17>, w<odd_sum_1_17>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x7
    add x4, x<even>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #240]
    lsr x6, x<digit_out>, #12
    umov x7, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x7
    add x4, x<odd>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #17
slothy_zone30_end:

    // Consume the last delayed odd diagonal.
slothy_zone31_begin:
    add x4, x7, x4, asr #29
    orr x6, x6, x4, lsl #46
    str x6, [x0, #248]
slothy_zone31_end:
    add sp, sp, #448
    ldp d14, d15, [sp, #48]
    ldp d12, d13, [sp, #32]
    ldp d10, d11, [sp, #16]
    ldp d8, d9, [sp], #64
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
