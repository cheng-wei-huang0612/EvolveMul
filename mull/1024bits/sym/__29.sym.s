// @id: mull_1024bits__29
// @tags: karatsuba, coefficient-domain, whole-width-nested, neon, fmov-pack, resident-sums, centered
// @parent: mull_1024bits__12
// @note: Whole-width nested parity at radix 29; stream carries True; tile 2. Retain 5 right sums and 0 left groups in registers. Signed centered radix 29.
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17

// ABI: x0 = out[32], x1 = a[16], x2 = b[16]. Inputs are preserved.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    stp x19, x20, [sp, #-112]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
.Lmul1024_pinned6_workspace:
    sub sp, sp, #544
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
slothy_zone0_end:

    // Stage a fixed slice of centered input digits.
slothy_zone1_begin:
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
slothy_zone1_end:

    // Stage a fixed slice of centered input digits.
slothy_zone2_begin:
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
slothy_zone2_end:

    // Stage a fixed slice of centered input digits.
slothy_zone3_begin:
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
slothy_zone3_end:

    // Stage a fixed slice of centered input digits.
slothy_zone4_begin:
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
slothy_zone4_end:

    // Stage a fixed slice of centered input digits.
slothy_zone5_begin:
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
slothy_zone5_end:

    // Initialize the integer carry and output word packers.
slothy_zone6_begin:
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone6_end:

    // Prepare both levels of parity evaluations before convolution.
slothy_zone7_begin:
    ldr q<ad>, [x3, #0]
    ldr q0, [x3, #144]
    zip1 v<columns>.2d, v<ad>.2d, v0.2d
    addp v<rows>.4s, v<ad>.4s, v0.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v0.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v9.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #368]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #288]
    ldr q<ad>, [x3, #16]
    ldr q1, [x3, #160]
    zip1 v<columns>.2d, v<ad>.2d, v1.2d
    addp v<rows>.4s, v<ad>.4s, v1.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v1.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v10.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #384]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #296]
    ldr q<ad>, [x3, #32]
    ldr q2, [x3, #176]
    zip1 v<columns>.2d, v<ad>.2d, v2.2d
    addp v<rows>.4s, v<ad>.4s, v2.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v2.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v11.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #400]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #304]
slothy_zone7_end:

    // Prepare both levels of parity evaluations before convolution.
slothy_zone8_begin:
    ldr q<ad>, [x3, #48]
    ldr q3, [x3, #192]
    zip1 v<columns>.2d, v<ad>.2d, v3.2d
    addp v<rows>.4s, v<ad>.4s, v3.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v3.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v12.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #416]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #312]
    ldr q<ad>, [x3, #64]
    ldr q4, [x3, #208]
    zip1 v<columns>.2d, v<ad>.2d, v4.2d
    addp v<rows>.4s, v<ad>.4s, v4.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v4.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v13.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #432]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #320]
    ldr q<ad>, [x3, #80]
    ldr q5, [x3, #224]
    zip1 v<columns>.2d, v<ad>.2d, v5.2d
    addp v<rows>.4s, v<ad>.4s, v5.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v5.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v14.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #448]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #328]
slothy_zone8_end:

    // Prepare both levels of parity evaluations before convolution.
slothy_zone9_begin:
    ldr q<ad>, [x3, #96]
    ldr q6, [x3, #240]
    zip1 v<columns>.2d, v<ad>.2d, v6.2d
    addp v<rows>.4s, v<ad>.4s, v6.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v6.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v15.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #464]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #336]
    ldr q<ad>, [x3, #112]
    ldr q7, [x3, #256]
    zip1 v<columns>.2d, v<ad>.2d, v7.2d
    addp v<rows>.4s, v<ad>.4s, v7.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v7.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v16.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #480]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #344]
    ldr q<ad>, [x3, #128]
    ldr q8, [x3, #272]
    zip1 v<columns>.2d, v<ad>.2d, v8.2d
    addp v<rows>.4s, v<ad>.4s, v8.4s
    zip2 v<columns_high>.2d, v<ad>.2d, v8.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<a_even>.2d, v<columns>.2d, v<rows>.2d
    zip2 v17.2d, v<columns>.2d, v<rows>.2d
    str q<a_even>, [x3, #496]
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #352]
slothy_zone9_end:

    // Keep reused input evaluations in registers across column regions.
slothy_zone10_begin:
    ldr x7, [x3, #288]
    lsr x7, x7, #32
    ldr x8, [x3, #296]
    lsr x8, x8, #32
    ldr x9, [x3, #304]
    lsr x9, x9, #32
    ldr x10, [x3, #312]
    lsr x10, x10, #32
    ldr x11, [x3, #320]
    lsr x11, x11, #32
slothy_zone10_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone11_begin:
    ldr q<ad>, [x3, #0]
    ldr q<af>, [x3, #368]
    ldr x<a_sum>, [x3, #288]
    smull v<lower_diagonal0>.2d, v<ad>.2s, v0.2s
    smull2 v<upper_diagonal0>.2d, v<ad>.4s, v0.4s
    smull v<vertical_fold0>.2d, v<af>.2s, v9.2s
    smull2 v<row_fold0>.2d, v<af>.4s, v9.4s
    smull x<s0>, w<a_sum>, w7
    smull v<lower_diagonal1>.2d, v<ad>.2s, v1.2s
    smull2 v<upper_diagonal1>.2d, v<ad>.4s, v1.4s
    smull v<vertical_fold1>.2d, v<af>.2s, v10.2s
    smull2 v<row_fold1>.2d, v<af>.4s, v10.4s
    smull x<s1>, w<a_sum>, w8
    ldr q<ad>, [x3, #16]
    ldr q<af>, [x3, #384]
    ldr x<a_sum>, [x3, #296]
    smlal v<lower_diagonal1>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal1>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold1>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold1>.2d, v<af>.4s, v9.4s
    smaddl x<s1>, w<a_sum>, w7, x<s1>
    movi v<zero>.16b, #0
    add v<diag>.2d, v<lower_diagonal0>.2d, v<zero>.2d
    sub v<minor0>.2d, v<vertical_fold0>.2d, v<lower_diagonal0>.2d
    sub v<minor0>.2d, v<minor0>.2d, v<upper_diagonal0>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor0>.2d
    uzp2 v<even_delay>.2d, v<zero>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor0>.2d
    addp v<rows_total>.2d, v<row_fold0>.2d, v<row_fold0>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s0>, x<rows_total>
    zip1 v<row_base>.2d, v<zero>.2d, v<row_fold0>.2d
    zip2 v<delay0>.2d, v<row_fold0>.2d, v<minor0>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold0>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #0
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #29
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #58
    str x5, [x0, #0]
    lsr x6, x<digit_out>, #6
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #23
    add v<diag>.2d, v<lower_diagonal1>.2d, v<upper_diagonal0>.2d
    sub v<minor0>.2d, v<vertical_fold1>.2d, v<lower_diagonal1>.2d
    sub v<minor1>.2d, v<minor0>.2d, v<upper_diagonal1>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor1>.2d
    uzp2 v<even_delay>.2d, v<delay0>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor1>.2d
    addp v<rows_total>.2d, v<row_fold1>.2d, v<row_fold1>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s1>, x<rows_total>
    zip1 v<row_base>.2d, v<delay0>.2d, v<row_fold1>.2d
    zip2 v<delay1>.2d, v<row_fold1>.2d, v<minor1>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold1>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #52
    str x6, [x0, #8]
    lsr x5, x<digit_out>, #12
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #17
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #46
    str x5, [x0, #16]
    lsr x6, x<digit_out>, #18
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #11
    str q<upper_diagonal1>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay1>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone11_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone12_begin:
    ldr q<ad>, [x3, #0]
    ldr q<af>, [x3, #368]
    ldr x<a_sum>, [x3, #288]
    smull v<lower_diagonal2>.2d, v<ad>.2s, v2.2s
    smull2 v<upper_diagonal2>.2d, v<ad>.4s, v2.4s
    smull v<vertical_fold2>.2d, v<af>.2s, v11.2s
    smull2 v<row_fold2>.2d, v<af>.4s, v11.4s
    smull x<s2>, w<a_sum>, w9
    smull v<lower_diagonal3>.2d, v<ad>.2s, v3.2s
    smull2 v<upper_diagonal3>.2d, v<ad>.4s, v3.4s
    smull v<vertical_fold3>.2d, v<af>.2s, v12.2s
    smull2 v<row_fold3>.2d, v<af>.4s, v12.4s
    smull x<s3>, w<a_sum>, w10
    ldr q<ad>, [x3, #16]
    ldr q<af>, [x3, #384]
    ldr x<a_sum>, [x3, #296]
    smlal v<lower_diagonal2>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal2>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold2>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold2>.2d, v<af>.4s, v10.4s
    smaddl x<s2>, w<a_sum>, w8, x<s2>
    smlal v<lower_diagonal3>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal3>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold3>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold3>.2d, v<af>.4s, v11.4s
    smaddl x<s3>, w<a_sum>, w9, x<s3>
    ldr q<ad>, [x3, #32]
    ldr q<af>, [x3, #400]
    ldr x<a_sum>, [x3, #304]
    smlal v<lower_diagonal2>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal2>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold2>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold2>.2d, v<af>.4s, v9.4s
    smaddl x<s2>, w<a_sum>, w7, x<s2>
    smlal v<lower_diagonal3>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal3>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold3>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold3>.2d, v<af>.4s, v10.4s
    smaddl x<s3>, w<a_sum>, w8, x<s3>
    ldr q<ad>, [x3, #48]
    ldr q<af>, [x3, #416]
    ldr x<a_sum>, [x3, #312]
    smlal v<lower_diagonal3>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal3>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold3>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold3>.2d, v<af>.4s, v9.4s
    smaddl x<s3>, w<a_sum>, w7, x<s3>
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal2>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold2>.2d, v<lower_diagonal2>.2d
    sub v<minor2>.2d, v<minor0>.2d, v<upper_diagonal2>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor2>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor2>.2d
    addp v<rows_total>.2d, v<row_fold2>.2d, v<row_fold2>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s2>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold2>.2d
    zip2 v<delay2>.2d, v<row_fold2>.2d, v<minor2>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold2>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #40
    str x6, [x0, #24]
    lsr x5, x<digit_out>, #24
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #5
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #34
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #63
    str x5, [x0, #32]
    lsr x6, x<digit_out>, #1
    add v<diag>.2d, v<lower_diagonal3>.2d, v<upper_diagonal2>.2d
    sub v<minor0>.2d, v<vertical_fold3>.2d, v<lower_diagonal3>.2d
    sub v<minor3>.2d, v<minor0>.2d, v<upper_diagonal3>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor3>.2d
    uzp2 v<even_delay>.2d, v<delay2>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor3>.2d
    addp v<rows_total>.2d, v<row_fold3>.2d, v<row_fold3>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s3>, x<rows_total>
    zip1 v<row_base>.2d, v<delay2>.2d, v<row_fold3>.2d
    zip2 v<delay3>.2d, v<row_fold3>.2d, v<minor3>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold3>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #28
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #57
    str x6, [x0, #40]
    lsr x5, x<digit_out>, #7
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #22
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #51
    str x5, [x0, #48]
    lsr x6, x<digit_out>, #13
    str q<upper_diagonal3>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay3>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone12_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone13_begin:
    ldr q<ad>, [x3, #0]
    ldr q<af>, [x3, #368]
    ldr x<a_sum>, [x3, #288]
    smull v<lower_diagonal4>.2d, v<ad>.2s, v4.2s
    smull2 v<upper_diagonal4>.2d, v<ad>.4s, v4.4s
    smull v<vertical_fold4>.2d, v<af>.2s, v13.2s
    smull2 v<row_fold4>.2d, v<af>.4s, v13.4s
    smull x<s4>, w<a_sum>, w11
    smull v<lower_diagonal5>.2d, v<ad>.2s, v5.2s
    smull2 v<upper_diagonal5>.2d, v<ad>.4s, v5.4s
    smull v<vertical_fold5>.2d, v<af>.2s, v14.2s
    smull2 v<row_fold5>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #328]
    lsr x<b_sum5>, x<b_sums>, #32
    smull x<s5>, w<a_sum>, w<b_sum5>
    ldr q<ad>, [x3, #16]
    ldr q<af>, [x3, #384]
    ldr x<a_sum>, [x3, #296]
    smlal v<lower_diagonal4>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal4>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold4>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold4>.2d, v<af>.4s, v12.4s
    smaddl x<s4>, w<a_sum>, w10, x<s4>
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v13.4s
    smaddl x<s5>, w<a_sum>, w11, x<s5>
    ldr q<ad>, [x3, #32]
    ldr q<af>, [x3, #400]
    ldr x<a_sum>, [x3, #304]
    smlal v<lower_diagonal4>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal4>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold4>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold4>.2d, v<af>.4s, v11.4s
    smaddl x<s4>, w<a_sum>, w9, x<s4>
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v12.4s
    smaddl x<s5>, w<a_sum>, w10, x<s5>
    ldr q<ad>, [x3, #48]
    ldr q<af>, [x3, #416]
    ldr x<a_sum>, [x3, #312]
    smlal v<lower_diagonal4>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal4>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold4>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold4>.2d, v<af>.4s, v10.4s
    smaddl x<s4>, w<a_sum>, w8, x<s4>
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v11.4s
    smaddl x<s5>, w<a_sum>, w9, x<s5>
    ldr q<ad>, [x3, #64]
    ldr q<af>, [x3, #432]
    ldr x<a_sum>, [x3, #320]
    smlal v<lower_diagonal4>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal4>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold4>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold4>.2d, v<af>.4s, v9.4s
    smaddl x<s4>, w<a_sum>, w7, x<s4>
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v10.4s
    smaddl x<s5>, w<a_sum>, w8, x<s5>
    ldr q<ad>, [x3, #80]
    ldr q<af>, [x3, #448]
    ldr x<a_sum>, [x3, #328]
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v9.4s
    smaddl x<s5>, w<a_sum>, w7, x<s5>
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal4>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold4>.2d, v<lower_diagonal4>.2d
    sub v<minor4>.2d, v<minor0>.2d, v<upper_diagonal4>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor4>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor4>.2d
    addp v<rows_total>.2d, v<row_fold4>.2d, v<row_fold4>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s4>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold4>.2d
    zip2 v<delay4>.2d, v<row_fold4>.2d, v<minor4>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold4>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #16
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #45
    str x6, [x0, #56]
    lsr x5, x<digit_out>, #19
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #10
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #39
    str x5, [x0, #64]
    lsr x6, x<digit_out>, #25
    add v<diag>.2d, v<lower_diagonal5>.2d, v<upper_diagonal4>.2d
    sub v<minor0>.2d, v<vertical_fold5>.2d, v<lower_diagonal5>.2d
    sub v<minor5>.2d, v<minor0>.2d, v<upper_diagonal5>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor5>.2d
    uzp2 v<even_delay>.2d, v<delay4>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor5>.2d
    addp v<rows_total>.2d, v<row_fold5>.2d, v<row_fold5>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s5>, x<rows_total>
    zip1 v<row_base>.2d, v<delay4>.2d, v<row_fold5>.2d
    zip2 v<delay5>.2d, v<row_fold5>.2d, v<minor5>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold5>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #4
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #33
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #62
    str x6, [x0, #72]
    lsr x5, x<digit_out>, #2
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #27
    str q<upper_diagonal5>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay5>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone13_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone14_begin:
    ldr q<ad>, [x3, #0]
    ldr q<af>, [x3, #368]
    ldr x<a_sum>, [x3, #288]
    smull v<lower_diagonal6>.2d, v<ad>.2s, v6.2s
    smull2 v<upper_diagonal6>.2d, v<ad>.4s, v6.4s
    smull v<vertical_fold6>.2d, v<af>.2s, v15.2s
    smull2 v<row_fold6>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #336]
    lsr x<b_sum6>, x<b_sums>, #32
    smull x<s6>, w<a_sum>, w<b_sum6>
    smull v<lower_diagonal7>.2d, v<ad>.2s, v7.2s
    smull2 v<upper_diagonal7>.2d, v<ad>.4s, v7.4s
    smull v<vertical_fold7>.2d, v<af>.2s, v16.2s
    smull2 v<row_fold7>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #344]
    lsr x<b_sum7>, x<b_sums>, #32
    smull x<s7>, w<a_sum>, w<b_sum7>
    ldr q<ad>, [x3, #16]
    ldr q<af>, [x3, #384]
    ldr x<a_sum>, [x3, #296]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #328]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s6>, w<a_sum>, w<b_sum5>, x<s6>
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v15.4s
    smaddl x<s7>, w<a_sum>, w<b_sum6>, x<s7>
    ldr q<ad>, [x3, #32]
    ldr q<af>, [x3, #400]
    ldr x<a_sum>, [x3, #304]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v13.4s
    smaddl x<s6>, w<a_sum>, w11, x<s6>
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v14.4s
    smaddl x<s7>, w<a_sum>, w<b_sum5>, x<s7>
    ldr q<ad>, [x3, #48]
    ldr q<af>, [x3, #416]
    ldr x<a_sum>, [x3, #312]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v12.4s
    smaddl x<s6>, w<a_sum>, w10, x<s6>
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v13.4s
    smaddl x<s7>, w<a_sum>, w11, x<s7>
    ldr q<ad>, [x3, #64]
    ldr q<af>, [x3, #432]
    ldr x<a_sum>, [x3, #320]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v11.4s
    smaddl x<s6>, w<a_sum>, w9, x<s6>
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v12.4s
    smaddl x<s7>, w<a_sum>, w10, x<s7>
    ldr q<ad>, [x3, #80]
    ldr q<af>, [x3, #448]
    ldr x<a_sum>, [x3, #328]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v10.4s
    smaddl x<s6>, w<a_sum>, w8, x<s6>
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v11.4s
    smaddl x<s7>, w<a_sum>, w9, x<s7>
    ldr q<ad>, [x3, #96]
    ldr q<af>, [x3, #464]
    ldr x<a_sum>, [x3, #336]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v9.4s
    smaddl x<s6>, w<a_sum>, w7, x<s6>
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v10.4s
    smaddl x<s7>, w<a_sum>, w8, x<s7>
    ldr q<ad>, [x3, #112]
    ldr q<af>, [x3, #480]
    ldr x<a_sum>, [x3, #344]
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v9.4s
    smaddl x<s7>, w<a_sum>, w7, x<s7>
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal6>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold6>.2d, v<lower_diagonal6>.2d
    sub v<minor6>.2d, v<minor0>.2d, v<upper_diagonal6>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor6>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor6>.2d
    addp v<rows_total>.2d, v<row_fold6>.2d, v<row_fold6>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s6>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold6>.2d
    zip2 v<delay6>.2d, v<row_fold6>.2d, v<minor6>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold6>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #56
    str x5, [x0, #80]
    lsr x6, x<digit_out>, #8
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #21
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #50
    str x6, [x0, #88]
    lsr x5, x<digit_out>, #14
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #15
    add v<diag>.2d, v<lower_diagonal7>.2d, v<upper_diagonal6>.2d
    sub v<minor0>.2d, v<vertical_fold7>.2d, v<lower_diagonal7>.2d
    sub v<minor7>.2d, v<minor0>.2d, v<upper_diagonal7>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor7>.2d
    uzp2 v<even_delay>.2d, v<delay6>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor7>.2d
    addp v<rows_total>.2d, v<row_fold7>.2d, v<row_fold7>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s7>, x<rows_total>
    zip1 v<row_base>.2d, v<delay6>.2d, v<row_fold7>.2d
    zip2 v<delay7>.2d, v<row_fold7>.2d, v<minor7>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold7>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #44
    str x5, [x0, #96]
    lsr x6, x<digit_out>, #20
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #9
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #38
    str x6, [x0, #104]
    lsr x5, x<digit_out>, #26
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #3
    str q<upper_diagonal7>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay7>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone14_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone15_begin:
    ldr q<ad>, [x3, #0]
    ldr q<af>, [x3, #368]
    ldr x<a_sum>, [x3, #288]
    smull v<lower_diagonal8>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal8>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold8>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold8>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #352]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s8>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #16]
    ldr q<af>, [x3, #384]
    ldr x<a_sum>, [x3, #296]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #344]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s8>, w<a_sum>, w<b_sum7>, x<s8>
    smull v<lower_diagonal9>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal9>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold9>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold9>.2d, v<af>.4s, v17.4s
    smull x<s9>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #32]
    ldr q<af>, [x3, #400]
    ldr x<a_sum>, [x3, #304]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #336]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s8>, w<a_sum>, w<b_sum6>, x<s8>
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v16.4s
    smaddl x<s9>, w<a_sum>, w<b_sum7>, x<s9>
    ldr q<ad>, [x3, #48]
    ldr q<af>, [x3, #416]
    ldr x<a_sum>, [x3, #312]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #328]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s8>, w<a_sum>, w<b_sum5>, x<s8>
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v15.4s
    smaddl x<s9>, w<a_sum>, w<b_sum6>, x<s9>
    ldr q<ad>, [x3, #64]
    ldr q<af>, [x3, #432]
    ldr x<a_sum>, [x3, #320]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v13.4s
    smaddl x<s8>, w<a_sum>, w11, x<s8>
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v14.4s
    smaddl x<s9>, w<a_sum>, w<b_sum5>, x<s9>
    ldr q<ad>, [x3, #80]
    ldr q<af>, [x3, #448]
    ldr x<a_sum>, [x3, #328]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v12.4s
    smaddl x<s8>, w<a_sum>, w10, x<s8>
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v13.4s
    smaddl x<s9>, w<a_sum>, w11, x<s9>
    ldr q<ad>, [x3, #96]
    ldr q<af>, [x3, #464]
    ldr x<a_sum>, [x3, #336]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v11.4s
    smaddl x<s8>, w<a_sum>, w9, x<s8>
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v12.4s
    smaddl x<s9>, w<a_sum>, w10, x<s9>
    ldr q<ad>, [x3, #112]
    ldr q<af>, [x3, #480]
    ldr x<a_sum>, [x3, #344]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v10.4s
    smaddl x<s8>, w<a_sum>, w8, x<s8>
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v11.4s
    smaddl x<s9>, w<a_sum>, w9, x<s9>
    ldr q<ad>, [x3, #128]
    ldr q<af>, [x3, #496]
    ldr x<a_sum>, [x3, #352]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v9.4s
    smaddl x<s8>, w<a_sum>, w7, x<s8>
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v10.4s
    smaddl x<s9>, w<a_sum>, w8, x<s9>
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal8>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold8>.2d, v<lower_diagonal8>.2d
    sub v<minor8>.2d, v<minor0>.2d, v<upper_diagonal8>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor8>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor8>.2d
    addp v<rows_total>.2d, v<row_fold8>.2d, v<row_fold8>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s8>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold8>.2d
    zip2 v<delay8>.2d, v<row_fold8>.2d, v<minor8>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold8>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #32
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #61
    str x5, [x0, #112]
    lsr x6, x<digit_out>, #3
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #26
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #55
    str x6, [x0, #120]
    lsr x5, x<digit_out>, #9
    add v<diag>.2d, v<lower_diagonal9>.2d, v<upper_diagonal8>.2d
    sub v<minor0>.2d, v<vertical_fold9>.2d, v<lower_diagonal9>.2d
    sub v<minor9>.2d, v<minor0>.2d, v<upper_diagonal9>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor9>.2d
    uzp2 v<even_delay>.2d, v<delay8>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor9>.2d
    addp v<rows_total>.2d, v<row_fold9>.2d, v<row_fold9>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s9>, x<rows_total>
    zip1 v<row_base>.2d, v<delay8>.2d, v<row_fold9>.2d
    zip2 v<delay9>.2d, v<row_fold9>.2d, v<minor9>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold9>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #20
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #49
    str x5, [x0, #128]
    lsr x6, x<digit_out>, #15
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #14
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #43
    str x6, [x0, #136]
    lsr x5, x<digit_out>, #21
    str q<upper_diagonal9>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay9>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone15_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone16_begin:
    ldr q<ad>, [x3, #32]
    ldr q<af>, [x3, #400]
    ldr x<a_sum>, [x3, #304]
    smull v<lower_diagonal10>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal10>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold10>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold10>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #352]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s10>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #48]
    ldr q<af>, [x3, #416]
    ldr x<a_sum>, [x3, #312]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #344]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s10>, w<a_sum>, w<b_sum7>, x<s10>
    smull v<lower_diagonal11>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal11>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold11>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold11>.2d, v<af>.4s, v17.4s
    smull x<s11>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #64]
    ldr q<af>, [x3, #432]
    ldr x<a_sum>, [x3, #320]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #336]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s10>, w<a_sum>, w<b_sum6>, x<s10>
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v16.4s
    smaddl x<s11>, w<a_sum>, w<b_sum7>, x<s11>
    ldr q<ad>, [x3, #80]
    ldr q<af>, [x3, #448]
    ldr x<a_sum>, [x3, #328]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #328]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s10>, w<a_sum>, w<b_sum5>, x<s10>
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v15.4s
    smaddl x<s11>, w<a_sum>, w<b_sum6>, x<s11>
    ldr q<ad>, [x3, #96]
    ldr q<af>, [x3, #464]
    ldr x<a_sum>, [x3, #336]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v13.4s
    smaddl x<s10>, w<a_sum>, w11, x<s10>
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v14.4s
    smaddl x<s11>, w<a_sum>, w<b_sum5>, x<s11>
    ldr q<ad>, [x3, #112]
    ldr q<af>, [x3, #480]
    ldr x<a_sum>, [x3, #344]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v12.4s
    smaddl x<s10>, w<a_sum>, w10, x<s10>
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v13.4s
    smaddl x<s11>, w<a_sum>, w11, x<s11>
    ldr q<ad>, [x3, #128]
    ldr q<af>, [x3, #496]
    ldr x<a_sum>, [x3, #352]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v11.4s
    smaddl x<s10>, w<a_sum>, w9, x<s10>
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v12.4s
    smaddl x<s11>, w<a_sum>, w10, x<s11>
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal10>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold10>.2d, v<lower_diagonal10>.2d
    sub v<minor10>.2d, v<minor0>.2d, v<upper_diagonal10>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor10>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor10>.2d
    addp v<rows_total>.2d, v<row_fold10>.2d, v<row_fold10>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s10>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold10>.2d
    zip2 v<delay10>.2d, v<row_fold10>.2d, v<minor10>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold10>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #8
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #37
    str x5, [x0, #144]
    lsr x6, x<digit_out>, #27
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #2
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #31
    add v<diag>.2d, v<lower_diagonal11>.2d, v<upper_diagonal10>.2d
    sub v<minor0>.2d, v<vertical_fold11>.2d, v<lower_diagonal11>.2d
    sub v<minor11>.2d, v<minor0>.2d, v<upper_diagonal11>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor11>.2d
    uzp2 v<even_delay>.2d, v<delay10>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor11>.2d
    addp v<rows_total>.2d, v<row_fold11>.2d, v<row_fold11>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s11>, x<rows_total>
    zip1 v<row_base>.2d, v<delay10>.2d, v<row_fold11>.2d
    zip2 v<delay11>.2d, v<row_fold11>.2d, v<minor11>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold11>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #60
    str x6, [x0, #152]
    lsr x5, x<digit_out>, #4
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #25
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #54
    str x5, [x0, #160]
    lsr x6, x<digit_out>, #10
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #19
    str q<upper_diagonal11>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay11>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone16_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone17_begin:
    ldr q<ad>, [x3, #64]
    ldr q<af>, [x3, #432]
    ldr x<a_sum>, [x3, #320]
    smull v<lower_diagonal12>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal12>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold12>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold12>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #352]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s12>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #80]
    ldr q<af>, [x3, #448]
    ldr x<a_sum>, [x3, #328]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #344]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s12>, w<a_sum>, w<b_sum7>, x<s12>
    smull v<lower_diagonal13>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal13>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold13>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold13>.2d, v<af>.4s, v17.4s
    smull x<s13>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #96]
    ldr q<af>, [x3, #464]
    ldr x<a_sum>, [x3, #336]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #336]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s12>, w<a_sum>, w<b_sum6>, x<s12>
    smlal v<lower_diagonal13>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal13>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold13>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold13>.2d, v<af>.4s, v16.4s
    smaddl x<s13>, w<a_sum>, w<b_sum7>, x<s13>
    ldr q<ad>, [x3, #112]
    ldr q<af>, [x3, #480]
    ldr x<a_sum>, [x3, #344]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #328]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s12>, w<a_sum>, w<b_sum5>, x<s12>
    smlal v<lower_diagonal13>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal13>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold13>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold13>.2d, v<af>.4s, v15.4s
    smaddl x<s13>, w<a_sum>, w<b_sum6>, x<s13>
    ldr q<ad>, [x3, #128]
    ldr q<af>, [x3, #496]
    ldr x<a_sum>, [x3, #352]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v13.4s
    smaddl x<s12>, w<a_sum>, w11, x<s12>
    smlal v<lower_diagonal13>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal13>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold13>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold13>.2d, v<af>.4s, v14.4s
    smaddl x<s13>, w<a_sum>, w<b_sum5>, x<s13>
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal12>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold12>.2d, v<lower_diagonal12>.2d
    sub v<minor12>.2d, v<minor0>.2d, v<upper_diagonal12>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor12>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor12>.2d
    addp v<rows_total>.2d, v<row_fold12>.2d, v<row_fold12>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s12>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold12>.2d
    zip2 v<delay12>.2d, v<row_fold12>.2d, v<minor12>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold12>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #48
    str x6, [x0, #168]
    lsr x5, x<digit_out>, #16
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #13
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #42
    str x5, [x0, #176]
    lsr x6, x<digit_out>, #22
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #7
    add v<diag>.2d, v<lower_diagonal13>.2d, v<upper_diagonal12>.2d
    sub v<minor0>.2d, v<vertical_fold13>.2d, v<lower_diagonal13>.2d
    sub v<minor13>.2d, v<minor0>.2d, v<upper_diagonal13>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor13>.2d
    uzp2 v<even_delay>.2d, v<delay12>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor13>.2d
    addp v<rows_total>.2d, v<row_fold13>.2d, v<row_fold13>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s13>, x<rows_total>
    zip1 v<row_base>.2d, v<delay12>.2d, v<row_fold13>.2d
    zip2 v<delay13>.2d, v<row_fold13>.2d, v<minor13>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold13>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #36
    str x6, [x0, #184]
    lsr x5, x<digit_out>, #28
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #1
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #30
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #59
    str x5, [x0, #192]
    lsr x6, x<digit_out>, #5
    str q<upper_diagonal13>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay13>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone17_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone18_begin:
    ldr q<ad>, [x3, #96]
    ldr q<af>, [x3, #464]
    ldr x<a_sum>, [x3, #336]
    smull v<lower_diagonal14>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal14>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold14>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold14>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #352]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s14>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #112]
    ldr q<af>, [x3, #480]
    ldr x<a_sum>, [x3, #344]
    smlal v<lower_diagonal14>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal14>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold14>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold14>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #344]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s14>, w<a_sum>, w<b_sum7>, x<s14>
    smull v<lower_diagonal15>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal15>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold15>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold15>.2d, v<af>.4s, v17.4s
    smull x<s15>, w<a_sum>, w<b_sum8>
    ldr q<ad>, [x3, #128]
    ldr q<af>, [x3, #496]
    ldr x<a_sum>, [x3, #352]
    smlal v<lower_diagonal14>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal14>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold14>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold14>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #336]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s14>, w<a_sum>, w<b_sum6>, x<s14>
    smlal v<lower_diagonal15>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal15>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold15>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold15>.2d, v<af>.4s, v16.4s
    smaddl x<s15>, w<a_sum>, w<b_sum7>, x<s15>
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal14>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold14>.2d, v<lower_diagonal14>.2d
    sub v<minor14>.2d, v<minor0>.2d, v<upper_diagonal14>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor14>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor14>.2d
    addp v<rows_total>.2d, v<row_fold14>.2d, v<row_fold14>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s14>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold14>.2d
    zip2 v<delay14>.2d, v<row_fold14>.2d, v<minor14>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold14>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #24
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #53
    str x6, [x0, #200]
    lsr x5, x<digit_out>, #11
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #18
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #47
    str x5, [x0, #208]
    lsr x6, x<digit_out>, #17
    add v<diag>.2d, v<lower_diagonal15>.2d, v<upper_diagonal14>.2d
    sub v<minor0>.2d, v<vertical_fold15>.2d, v<lower_diagonal15>.2d
    sub v<minor15>.2d, v<minor0>.2d, v<upper_diagonal15>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor15>.2d
    uzp2 v<even_delay>.2d, v<delay14>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor15>.2d
    addp v<rows_total>.2d, v<row_fold15>.2d, v<row_fold15>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s15>, x<rows_total>
    zip1 v<row_base>.2d, v<delay14>.2d, v<row_fold15>.2d
    zip2 v<delay15>.2d, v<row_fold15>.2d, v<minor15>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold15>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #12
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #41
    str x6, [x0, #216]
    lsr x5, x<digit_out>, #23
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #6
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #35
    str x5, [x0, #224]
    lsr x6, x<digit_out>, #29
    str q<upper_diagonal15>, [x3, #512] // @slothy:writes=delay_diag
    str q<delay15>, [x3, #528] // @slothy:writes=delay_minor
slothy_zone18_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone19_begin:
    ldr q<ad>, [x3, #128]
    ldr q<af>, [x3, #496]
    ldr x<a_sum>, [x3, #352]
    smull v<lower_diagonal16>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal16>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold16>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold16>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #352]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s16>, w<a_sum>, w<b_sum8>
    movi v<lower_diagonal17>.16b, #0
    movi v<upper_diagonal17>.16b, #0
    movi v<vertical_fold17>.16b, #0
    movi v<row_fold17>.16b, #0
    mov x<s17>, #0
    ldr q<old_diag>, [x3, #512] // @slothy:reads=delay_diag
    ldr q<old_minor>, [x3, #528] // @slothy:reads=delay_minor
    add v<diag>.2d, v<lower_diagonal16>.2d, v<old_diag>.2d
    sub v<minor0>.2d, v<vertical_fold16>.2d, v<lower_diagonal16>.2d
    sub v<minor16>.2d, v<minor0>.2d, v<upper_diagonal16>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor16>.2d
    uzp2 v<even_delay>.2d, v<old_minor>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor16>.2d
    addp v<rows_total>.2d, v<row_fold16>.2d, v<row_fold16>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s16>, x<rows_total>
    zip1 v<row_base>.2d, v<old_minor>.2d, v<row_fold16>.2d
    zip2 v<delay16>.2d, v<row_fold16>.2d, v<minor16>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold16>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #0
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #29
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #58
    str x6, [x0, #232]
    lsr x5, x<digit_out>, #6
    umov x<final_coefficient>, v<odd>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #23
    add v<diag>.2d, v<lower_diagonal17>.2d, v<upper_diagonal16>.2d
    sub v<minor0>.2d, v<vertical_fold17>.2d, v<lower_diagonal17>.2d
    sub v<minor17>.2d, v<minor0>.2d, v<upper_diagonal17>.2d
    uzp1 v<even_base>.2d, v<diag>.2d, v<minor17>.2d
    uzp2 v<even_delay>.2d, v<delay16>.2d, v<diag>.2d
    add v<even>.2d, v<even_base>.2d, v<even_delay>.2d
    addp v<total>.2d, v<diag>.2d, v<minor17>.2d
    addp v<rows_total>.2d, v<row_fold17>.2d, v<row_fold17>.2d
    umov x<rows_total>, v<rows_total>.d[0]
    sub x<high_row>, x<s17>, x<rows_total>
    zip1 v<row_base>.2d, v<delay16>.2d, v<row_fold17>.2d
    zip2 v<delay17>.2d, v<row_fold17>.2d, v<minor17>.2d
    add v<row_base>.2d, v<row_base>.2d, v<row_fold17>.2d
    ins v<row_base>.d[1], x<high_row>
    sub v<odd>.2d, v<row_base>.2d, v<total>.2d
    umov x<final_coefficient>, v<even>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x5, x5, x<digit_out>, lsl #52
    str x5, [x0, #240]
    lsr x6, x<digit_out>, #12
    umov x<final_coefficient>, v<odd>.d[0]
    add x4, x<final_coefficient>, x4, asr #29
    and x<digit_out>, x4, #536870911
    orr x6, x6, x<digit_out>, lsl #17
    umov x<final_coefficient>, v<even>.d[1]
    add x4, x<final_coefficient>, x4, asr #29
    orr x6, x6, x4, lsl #46
    str x6, [x0, #248]
slothy_zone19_end:
    add sp, sp, #544
    ldp d14, d15, [sp, #96]
    ldp d12, d13, [sp, #80]
    ldp d10, d11, [sp, #64]
    ldp d8, d9, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #112
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
