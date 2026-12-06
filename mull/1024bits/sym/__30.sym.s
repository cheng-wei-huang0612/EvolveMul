// @id: mull_1024bits__30
// @tags: karatsuba, coefficient-domain, whole-width-nested, neon, fmov-pack, scalar-delays, paired-input-loads, resident-sums, centered
// @parent: mull_1024bits__12
// @note: Whole-width nested parity at radix 29; stream carries True; tile 1. Carry both row and minor delays in integer registers and emit the first coefficient early. Pair adjacent A loads; paired carries True. Retain 5 right sums and 2 left groups in registers. Signed centered radix 29.
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x16, x17
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21

// ABI: x0 = out[32], x1 = a[16], x2 = b[16]. Inputs are preserved.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
.Lmul1024_pinned8_workspace:
    sub sp, sp, #688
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
    str q<packed>, [x3, #288]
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
    str q<packed>, [x3, #304]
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
    str q<packed>, [x3, #320]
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
    str q<packed>, [x3, #336]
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
    str q<packed>, [x3, #352]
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
    str q<packed>, [x3, #368]
slothy_zone0_end:

    // Stage a fixed slice of centered input digits.
slothy_zone1_begin:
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
    str q<packed>, [x3, #384]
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
    str q<packed>, [x3, #400]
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
    str q<packed>, [x3, #416]
slothy_zone1_end:

    // Stage a fixed slice of centered input digits.
slothy_zone2_begin:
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
    str q<packed>, [x3, #432]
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
    str q<packed>, [x3, #448]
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
    str q<packed>, [x3, #464]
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
    str q<packed>, [x3, #480]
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
    str q<packed>, [x3, #496]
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
    str q<packed>, [x3, #512]
slothy_zone2_end:

    // Stage a fixed slice of centered input digits.
slothy_zone3_begin:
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
    str q<packed>, [x3, #528]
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
    str q<packed>, [x3, #544]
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
    str q<packed>, [x3, #560]
slothy_zone3_end:

    // Initialize the integer carry and output word packers.
slothy_zone4_begin:
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone4_end:

    // Initialize the two scalar interpolation delays.
slothy_zone5_begin:
    mov x16, #0
    mov x17, #0
slothy_zone5_end:

    // Stage raw and folded inputs in adjacent vector slots.
slothy_zone6_begin:
    ldr q18, [x3, #288]
    ldr q0, [x3, #432]
    zip1 v<columns>.2d, v18.2d, v0.2d
    addp v<rows>.4s, v18.4s, v0.4s
    zip2 v<columns_high>.2d, v18.2d, v0.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v19.2d, v<columns>.2d, v<rows>.2d
    zip2 v9.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #576]
    lsr x7, x<sum_pair>, #32
    ldr q20, [x3, #304]
    ldr q1, [x3, #448]
    zip1 v<columns>.2d, v20.2d, v1.2d
    addp v<rows>.4s, v20.4s, v1.4s
    zip2 v<columns_high>.2d, v20.2d, v1.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v21.2d, v<columns>.2d, v<rows>.2d
    zip2 v10.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #584]
    lsr x8, x<sum_pair>, #32
    ldr q<left_digit>, [x3, #320]
    ldr q2, [x3, #464]
    zip1 v<columns>.2d, v<left_digit>.2d, v2.2d
    addp v<rows>.4s, v<left_digit>.4s, v2.4s
    zip2 v<columns_high>.2d, v<left_digit>.2d, v2.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<folded_left>.2d, v<columns>.2d, v<rows>.2d
    zip2 v11.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #592]
    stp q<left_digit>, q<folded_left>, [x3, #64]
    lsr x9, x<sum_pair>, #32
    ldr q<left_digit>, [x3, #336]
    ldr q3, [x3, #480]
    zip1 v<columns>.2d, v<left_digit>.2d, v3.2d
    addp v<rows>.4s, v<left_digit>.4s, v3.4s
    zip2 v<columns_high>.2d, v<left_digit>.2d, v3.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<folded_left>.2d, v<columns>.2d, v<rows>.2d
    zip2 v12.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #600]
    stp q<left_digit>, q<folded_left>, [x3, #96]
    lsr x10, x<sum_pair>, #32
    ldr q<left_digit>, [x3, #352]
    ldr q4, [x3, #496]
    zip1 v<columns>.2d, v<left_digit>.2d, v4.2d
    addp v<rows>.4s, v<left_digit>.4s, v4.4s
    zip2 v<columns_high>.2d, v<left_digit>.2d, v4.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<folded_left>.2d, v<columns>.2d, v<rows>.2d
    zip2 v13.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #608]
    stp q<left_digit>, q<folded_left>, [x3, #128]
    lsr x11, x<sum_pair>, #32
    ldr q<left_digit>, [x3, #368]
    ldr q5, [x3, #512]
    zip1 v<columns>.2d, v<left_digit>.2d, v5.2d
    addp v<rows>.4s, v<left_digit>.4s, v5.4s
    zip2 v<columns_high>.2d, v<left_digit>.2d, v5.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<folded_left>.2d, v<columns>.2d, v<rows>.2d
    zip2 v14.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #616]
    stp q<left_digit>, q<folded_left>, [x3, #160]
slothy_zone6_end:

    // Stage raw and folded inputs in adjacent vector slots.
slothy_zone7_begin:
    ldr q<left_digit>, [x3, #384]
    ldr q6, [x3, #528]
    zip1 v<columns>.2d, v<left_digit>.2d, v6.2d
    addp v<rows>.4s, v<left_digit>.4s, v6.4s
    zip2 v<columns_high>.2d, v<left_digit>.2d, v6.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<folded_left>.2d, v<columns>.2d, v<rows>.2d
    zip2 v15.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #624]
    stp q<left_digit>, q<folded_left>, [x3, #192]
    ldr q<left_digit>, [x3, #400]
    ldr q7, [x3, #544]
    zip1 v<columns>.2d, v<left_digit>.2d, v7.2d
    addp v<rows>.4s, v<left_digit>.4s, v7.4s
    zip2 v<columns_high>.2d, v<left_digit>.2d, v7.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<folded_left>.2d, v<columns>.2d, v<rows>.2d
    zip2 v16.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #632]
    stp q<left_digit>, q<folded_left>, [x3, #224]
    ldr q<left_digit>, [x3, #416]
    ldr q8, [x3, #560]
    zip1 v<columns>.2d, v<left_digit>.2d, v8.2d
    addp v<rows>.4s, v<left_digit>.4s, v8.4s
    zip2 v<columns_high>.2d, v<left_digit>.2d, v8.2d
    add v<columns>.4s, v<columns>.4s, v<columns_high>.4s
    zip1 v<folded_left>.2d, v<columns>.2d, v<rows>.2d
    zip2 v17.2d, v<columns>.2d, v<rows>.2d
    addp v<sums>.4s, v<rows>.4s, v<rows>.4s
    umov x<sum_pair>, v<sums>.d[0]
    str x<sum_pair>, [x3, #640]
    stp q<left_digit>, q<folded_left>, [x3, #256]
slothy_zone7_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone8_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal0>.2d, v18.2s, v0.2s
    smull2 v<upper_diagonal0>.2d, v18.4s, v0.4s
    smull v<vertical_fold0>.2d, v19.2s, v9.2s
    smull2 v<row_fold0>.2d, v19.4s, v9.4s
    smull x<s0>, w<a_sum>, w7
    movi v<zero>.16b, #0
    add v<diagonal_even>.2d, v<lower_diagonal0>.2d, v<zero>.2d
    sub v<minor>.2d, v<vertical_fold0>.2d, v<lower_diagonal0>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal0>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold0>.d[0]
    umov x<high_row>, v<row_fold0>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s0>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    mov x5, x<carry_pair>
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #58, #6
    str x5, [x0, #0]
    ubfx x6, x<carry_pair>, #6, #52
    str q<upper_diagonal0>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone8_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone9_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal1>.2d, v18.2s, v1.2s
    smull2 v<upper_diagonal1>.2d, v18.4s, v1.4s
    smull v<vertical_fold1>.2d, v19.2s, v10.2s
    smull2 v<row_fold1>.2d, v19.4s, v10.4s
    smull x<s1>, w<a_sum>, w8
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal1>.2d, v20.2s, v0.2s
    smlal2 v<upper_diagonal1>.2d, v20.4s, v0.4s
    smlal v<vertical_fold1>.2d, v21.2s, v9.2s
    smlal2 v<row_fold1>.2d, v21.4s, v9.4s
    smaddl x<s1>, w<a_sum>, w7, x<s1>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal1>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold1>.2d, v<lower_diagonal1>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal1>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold1>.d[0]
    umov x<high_row>, v<row_fold1>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s1>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #52, #12
    str x6, [x0, #8]
    ubfx x5, x<carry_pair>, #12, #46
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #46, #18
    str x5, [x0, #16]
    ubfx x6, x<carry_pair>, #18, #40
    str q<upper_diagonal1>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone9_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone10_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal2>.2d, v18.2s, v2.2s
    smull2 v<upper_diagonal2>.2d, v18.4s, v2.4s
    smull v<vertical_fold2>.2d, v19.2s, v11.2s
    smull2 v<row_fold2>.2d, v19.4s, v11.4s
    smull x<s2>, w<a_sum>, w9
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal2>.2d, v20.2s, v1.2s
    smlal2 v<upper_diagonal2>.2d, v20.4s, v1.4s
    smlal v<vertical_fold2>.2d, v21.2s, v10.2s
    smlal2 v<row_fold2>.2d, v21.4s, v10.4s
    smaddl x<s2>, w<a_sum>, w8, x<s2>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal2>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal2>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold2>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold2>.2d, v<af>.4s, v9.4s
    smaddl x<s2>, w<a_sum>, w7, x<s2>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal2>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold2>.2d, v<lower_diagonal2>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal2>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold2>.d[0]
    umov x<high_row>, v<row_fold2>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s2>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #40, #24
    str x6, [x0, #24]
    ubfx x5, x<carry_pair>, #24, #34
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #34, #30
    str x5, [x0, #32]
    ubfx x6, x<carry_pair>, #30, #28
    str q<upper_diagonal2>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone10_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone11_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal3>.2d, v18.2s, v3.2s
    smull2 v<upper_diagonal3>.2d, v18.4s, v3.4s
    smull v<vertical_fold3>.2d, v19.2s, v12.2s
    smull2 v<row_fold3>.2d, v19.4s, v12.4s
    smull x<s3>, w<a_sum>, w10
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal3>.2d, v20.2s, v2.2s
    smlal2 v<upper_diagonal3>.2d, v20.4s, v2.4s
    smlal v<vertical_fold3>.2d, v21.2s, v11.2s
    smlal2 v<row_fold3>.2d, v21.4s, v11.4s
    smaddl x<s3>, w<a_sum>, w9, x<s3>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal3>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal3>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold3>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold3>.2d, v<af>.4s, v10.4s
    smaddl x<s3>, w<a_sum>, w8, x<s3>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal3>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal3>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold3>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold3>.2d, v<af>.4s, v9.4s
    smaddl x<s3>, w<a_sum>, w7, x<s3>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal3>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold3>.2d, v<lower_diagonal3>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal3>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold3>.d[0]
    umov x<high_row>, v<row_fold3>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s3>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #28, #36
    str x6, [x0, #40]
    ubfx x5, x<carry_pair>, #36, #22
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #22, #42
    str x5, [x0, #48]
    ubfx x6, x<carry_pair>, #42, #16
    str q<upper_diagonal3>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone11_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone12_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal4>.2d, v18.2s, v4.2s
    smull2 v<upper_diagonal4>.2d, v18.4s, v4.4s
    smull v<vertical_fold4>.2d, v19.2s, v13.2s
    smull2 v<row_fold4>.2d, v19.4s, v13.4s
    smull x<s4>, w<a_sum>, w11
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal4>.2d, v20.2s, v3.2s
    smlal2 v<upper_diagonal4>.2d, v20.4s, v3.4s
    smlal v<vertical_fold4>.2d, v21.2s, v12.2s
    smlal2 v<row_fold4>.2d, v21.4s, v12.4s
    smaddl x<s4>, w<a_sum>, w10, x<s4>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal4>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal4>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold4>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold4>.2d, v<af>.4s, v11.4s
    smaddl x<s4>, w<a_sum>, w9, x<s4>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal4>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal4>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold4>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold4>.2d, v<af>.4s, v10.4s
    smaddl x<s4>, w<a_sum>, w8, x<s4>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal4>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal4>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold4>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold4>.2d, v<af>.4s, v9.4s
    smaddl x<s4>, w<a_sum>, w7, x<s4>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal4>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold4>.2d, v<lower_diagonal4>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal4>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold4>.d[0]
    umov x<high_row>, v<row_fold4>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s4>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #16, #48
    str x6, [x0, #56]
    ubfx x5, x<carry_pair>, #48, #10
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #10, #54
    str x5, [x0, #64]
    ubfx x6, x<carry_pair>, #54, #4
    str q<upper_diagonal4>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone12_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone13_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal5>.2d, v18.2s, v5.2s
    smull2 v<upper_diagonal5>.2d, v18.4s, v5.4s
    smull v<vertical_fold5>.2d, v19.2s, v14.2s
    smull2 v<row_fold5>.2d, v19.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smull x<s5>, w<a_sum>, w<b_sum5>
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal5>.2d, v20.2s, v4.2s
    smlal2 v<upper_diagonal5>.2d, v20.4s, v4.4s
    smlal v<vertical_fold5>.2d, v21.2s, v13.2s
    smlal2 v<row_fold5>.2d, v21.4s, v13.4s
    smaddl x<s5>, w<a_sum>, w11, x<s5>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v12.4s
    smaddl x<s5>, w<a_sum>, w10, x<s5>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v11.4s
    smaddl x<s5>, w<a_sum>, w9, x<s5>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v10.4s
    smaddl x<s5>, w<a_sum>, w8, x<s5>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal5>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal5>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold5>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold5>.2d, v<af>.4s, v9.4s
    smaddl x<s5>, w<a_sum>, w7, x<s5>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal5>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold5>.2d, v<lower_diagonal5>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal5>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold5>.d[0]
    umov x<high_row>, v<row_fold5>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s5>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #4, #58
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #62, #2
    str x6, [x0, #72]
    ubfx x5, x<carry_pair>, #2, #56
    str q<upper_diagonal5>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone13_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone14_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal6>.2d, v18.2s, v6.2s
    smull2 v<upper_diagonal6>.2d, v18.4s, v6.4s
    smull v<vertical_fold6>.2d, v19.2s, v15.2s
    smull2 v<row_fold6>.2d, v19.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smull x<s6>, w<a_sum>, w<b_sum6>
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal6>.2d, v20.2s, v5.2s
    smlal2 v<upper_diagonal6>.2d, v20.4s, v5.4s
    smlal v<vertical_fold6>.2d, v21.2s, v14.2s
    smlal2 v<row_fold6>.2d, v21.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s6>, w<a_sum>, w<b_sum5>, x<s6>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v13.4s
    smaddl x<s6>, w<a_sum>, w11, x<s6>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v12.4s
    smaddl x<s6>, w<a_sum>, w10, x<s6>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v11.4s
    smaddl x<s6>, w<a_sum>, w9, x<s6>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v10.4s
    smaddl x<s6>, w<a_sum>, w8, x<s6>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal6>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal6>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold6>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold6>.2d, v<af>.4s, v9.4s
    smaddl x<s6>, w<a_sum>, w7, x<s6>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal6>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold6>.2d, v<lower_diagonal6>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal6>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold6>.d[0]
    umov x<high_row>, v<row_fold6>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s6>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #56, #8
    str x5, [x0, #80]
    ubfx x6, x<carry_pair>, #8, #50
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #50, #14
    str x6, [x0, #88]
    ubfx x5, x<carry_pair>, #14, #44
    str q<upper_diagonal6>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone14_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone15_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal7>.2d, v18.2s, v7.2s
    smull2 v<upper_diagonal7>.2d, v18.4s, v7.4s
    smull v<vertical_fold7>.2d, v19.2s, v16.2s
    smull2 v<row_fold7>.2d, v19.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smull x<s7>, w<a_sum>, w<b_sum7>
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal7>.2d, v20.2s, v6.2s
    smlal2 v<upper_diagonal7>.2d, v20.4s, v6.4s
    smlal v<vertical_fold7>.2d, v21.2s, v15.2s
    smlal2 v<row_fold7>.2d, v21.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s7>, w<a_sum>, w<b_sum6>, x<s7>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s7>, w<a_sum>, w<b_sum5>, x<s7>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v13.4s
    smaddl x<s7>, w<a_sum>, w11, x<s7>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v12.4s
    smaddl x<s7>, w<a_sum>, w10, x<s7>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v11.4s
    smaddl x<s7>, w<a_sum>, w9, x<s7>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v10.4s
    smaddl x<s7>, w<a_sum>, w8, x<s7>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal7>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal7>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold7>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold7>.2d, v<af>.4s, v9.4s
    smaddl x<s7>, w<a_sum>, w7, x<s7>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal7>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold7>.2d, v<lower_diagonal7>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal7>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold7>.d[0]
    umov x<high_row>, v<row_fold7>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s7>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #44, #20
    str x5, [x0, #96]
    ubfx x6, x<carry_pair>, #20, #38
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #38, #26
    str x6, [x0, #104]
    ubfx x5, x<carry_pair>, #26, #32
    str q<upper_diagonal7>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone15_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone16_begin:
    ldr x<a_sum>, [x3, #576]
    smull v<lower_diagonal8>.2d, v18.2s, v8.2s
    smull2 v<upper_diagonal8>.2d, v18.4s, v8.4s
    smull v<vertical_fold8>.2d, v19.2s, v17.2s
    smull2 v<row_fold8>.2d, v19.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s8>, w<a_sum>, w<b_sum8>
    ldr x<a_sum>, [x3, #584]
    smlal v<lower_diagonal8>.2d, v20.2s, v7.2s
    smlal2 v<upper_diagonal8>.2d, v20.4s, v7.4s
    smlal v<vertical_fold8>.2d, v21.2s, v16.2s
    smlal2 v<row_fold8>.2d, v21.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s8>, w<a_sum>, w<b_sum7>, x<s8>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s8>, w<a_sum>, w<b_sum6>, x<s8>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s8>, w<a_sum>, w<b_sum5>, x<s8>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v13.4s
    smaddl x<s8>, w<a_sum>, w11, x<s8>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v12.4s
    smaddl x<s8>, w<a_sum>, w10, x<s8>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v11.4s
    smaddl x<s8>, w<a_sum>, w9, x<s8>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v10.4s
    smaddl x<s8>, w<a_sum>, w8, x<s8>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal8>.2d, v<ad>.2s, v0.2s
    smlal2 v<upper_diagonal8>.2d, v<ad>.4s, v0.4s
    smlal v<vertical_fold8>.2d, v<af>.2s, v9.2s
    smlal2 v<row_fold8>.2d, v<af>.4s, v9.4s
    smaddl x<s8>, w<a_sum>, w7, x<s8>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal8>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold8>.2d, v<lower_diagonal8>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal8>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold8>.d[0]
    umov x<high_row>, v<row_fold8>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s8>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #32, #32
    str x5, [x0, #112]
    ubfx x6, x<carry_pair>, #32, #26
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #26, #38
    str x6, [x0, #120]
    ubfx x5, x<carry_pair>, #38, #20
    str q<upper_diagonal8>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone16_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone17_begin:
    ldr x<a_sum>, [x3, #584]
    smull v<lower_diagonal9>.2d, v20.2s, v8.2s
    smull2 v<upper_diagonal9>.2d, v20.4s, v8.4s
    smull v<vertical_fold9>.2d, v21.2s, v17.2s
    smull2 v<row_fold9>.2d, v21.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s9>, w<a_sum>, w<b_sum8>
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s9>, w<a_sum>, w<b_sum7>, x<s9>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s9>, w<a_sum>, w<b_sum6>, x<s9>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s9>, w<a_sum>, w<b_sum5>, x<s9>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v13.4s
    smaddl x<s9>, w<a_sum>, w11, x<s9>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v12.4s
    smaddl x<s9>, w<a_sum>, w10, x<s9>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v11.4s
    smaddl x<s9>, w<a_sum>, w9, x<s9>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal9>.2d, v<ad>.2s, v1.2s
    smlal2 v<upper_diagonal9>.2d, v<ad>.4s, v1.4s
    smlal v<vertical_fold9>.2d, v<af>.2s, v10.2s
    smlal2 v<row_fold9>.2d, v<af>.4s, v10.4s
    smaddl x<s9>, w<a_sum>, w8, x<s9>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal9>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold9>.2d, v<lower_diagonal9>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal9>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold9>.d[0]
    umov x<high_row>, v<row_fold9>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s9>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #20, #44
    str x5, [x0, #128]
    ubfx x6, x<carry_pair>, #44, #14
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #14, #50
    str x6, [x0, #136]
    ubfx x5, x<carry_pair>, #50, #8
    str q<upper_diagonal9>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone17_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone18_begin:
    ldp q<ad>, q<af>, [x3, #64]
    ldr x<a_sum>, [x3, #592]
    smull v<lower_diagonal10>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal10>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold10>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold10>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s10>, w<a_sum>, w<b_sum8>
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s10>, w<a_sum>, w<b_sum7>, x<s10>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s10>, w<a_sum>, w<b_sum6>, x<s10>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s10>, w<a_sum>, w<b_sum5>, x<s10>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v13.4s
    smaddl x<s10>, w<a_sum>, w11, x<s10>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v12.4s
    smaddl x<s10>, w<a_sum>, w10, x<s10>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal10>.2d, v<ad>.2s, v2.2s
    smlal2 v<upper_diagonal10>.2d, v<ad>.4s, v2.4s
    smlal v<vertical_fold10>.2d, v<af>.2s, v11.2s
    smlal2 v<row_fold10>.2d, v<af>.4s, v11.4s
    smaddl x<s10>, w<a_sum>, w9, x<s10>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal10>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold10>.2d, v<lower_diagonal10>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal10>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold10>.d[0]
    umov x<high_row>, v<row_fold10>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s10>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #8, #56
    str x5, [x0, #144]
    ubfx x6, x<carry_pair>, #56, #2
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #2, #58
    str q<upper_diagonal10>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone18_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone19_begin:
    ldp q<ad>, q<af>, [x3, #96]
    ldr x<a_sum>, [x3, #600]
    smull v<lower_diagonal11>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal11>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold11>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold11>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s11>, w<a_sum>, w<b_sum8>
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s11>, w<a_sum>, w<b_sum7>, x<s11>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s11>, w<a_sum>, w<b_sum6>, x<s11>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s11>, w<a_sum>, w<b_sum5>, x<s11>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v13.4s
    smaddl x<s11>, w<a_sum>, w11, x<s11>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal11>.2d, v<ad>.2s, v3.2s
    smlal2 v<upper_diagonal11>.2d, v<ad>.4s, v3.4s
    smlal v<vertical_fold11>.2d, v<af>.2s, v12.2s
    smlal2 v<row_fold11>.2d, v<af>.4s, v12.4s
    smaddl x<s11>, w<a_sum>, w10, x<s11>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal11>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold11>.2d, v<lower_diagonal11>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal11>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold11>.d[0]
    umov x<high_row>, v<row_fold11>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s11>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #60, #4
    str x6, [x0, #152]
    ubfx x5, x<carry_pair>, #4, #54
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #54, #10
    str x5, [x0, #160]
    ubfx x6, x<carry_pair>, #10, #48
    str q<upper_diagonal11>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone19_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone20_begin:
    ldp q<ad>, q<af>, [x3, #128]
    ldr x<a_sum>, [x3, #608]
    smull v<lower_diagonal12>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal12>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold12>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold12>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s12>, w<a_sum>, w<b_sum8>
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s12>, w<a_sum>, w<b_sum7>, x<s12>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s12>, w<a_sum>, w<b_sum6>, x<s12>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s12>, w<a_sum>, w<b_sum5>, x<s12>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal12>.2d, v<ad>.2s, v4.2s
    smlal2 v<upper_diagonal12>.2d, v<ad>.4s, v4.4s
    smlal v<vertical_fold12>.2d, v<af>.2s, v13.2s
    smlal2 v<row_fold12>.2d, v<af>.4s, v13.4s
    smaddl x<s12>, w<a_sum>, w11, x<s12>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal12>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold12>.2d, v<lower_diagonal12>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal12>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold12>.d[0]
    umov x<high_row>, v<row_fold12>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s12>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #48, #16
    str x6, [x0, #168]
    ubfx x5, x<carry_pair>, #16, #42
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #42, #22
    str x5, [x0, #176]
    ubfx x6, x<carry_pair>, #22, #36
    str q<upper_diagonal12>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone20_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone21_begin:
    ldp q<ad>, q<af>, [x3, #160]
    ldr x<a_sum>, [x3, #616]
    smull v<lower_diagonal13>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal13>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold13>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold13>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s13>, w<a_sum>, w<b_sum8>
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smlal v<lower_diagonal13>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal13>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold13>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold13>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s13>, w<a_sum>, w<b_sum7>, x<s13>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal13>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal13>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold13>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold13>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s13>, w<a_sum>, w<b_sum6>, x<s13>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal13>.2d, v<ad>.2s, v5.2s
    smlal2 v<upper_diagonal13>.2d, v<ad>.4s, v5.4s
    smlal v<vertical_fold13>.2d, v<af>.2s, v14.2s
    smlal2 v<row_fold13>.2d, v<af>.4s, v14.4s
    ldr x<b_sums>, [x3, #616]
    lsr x<b_sum5>, x<b_sums>, #32
    smaddl x<s13>, w<a_sum>, w<b_sum5>, x<s13>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal13>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold13>.2d, v<lower_diagonal13>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal13>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold13>.d[0]
    umov x<high_row>, v<row_fold13>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s13>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #36, #28
    str x6, [x0, #184]
    ubfx x5, x<carry_pair>, #28, #30
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #30, #34
    str x5, [x0, #192]
    ubfx x6, x<carry_pair>, #34, #24
    str q<upper_diagonal13>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone21_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone22_begin:
    ldp q<ad>, q<af>, [x3, #192]
    ldr x<a_sum>, [x3, #624]
    smull v<lower_diagonal14>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal14>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold14>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold14>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s14>, w<a_sum>, w<b_sum8>
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smlal v<lower_diagonal14>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal14>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold14>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold14>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s14>, w<a_sum>, w<b_sum7>, x<s14>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal14>.2d, v<ad>.2s, v6.2s
    smlal2 v<upper_diagonal14>.2d, v<ad>.4s, v6.4s
    smlal v<vertical_fold14>.2d, v<af>.2s, v15.2s
    smlal2 v<row_fold14>.2d, v<af>.4s, v15.4s
    ldr x<b_sums>, [x3, #624]
    lsr x<b_sum6>, x<b_sums>, #32
    smaddl x<s14>, w<a_sum>, w<b_sum6>, x<s14>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal14>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold14>.2d, v<lower_diagonal14>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal14>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold14>.d[0]
    umov x<high_row>, v<row_fold14>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s14>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #24, #40
    str x6, [x0, #200]
    ubfx x5, x<carry_pair>, #40, #18
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #18, #46
    str x5, [x0, #208]
    ubfx x6, x<carry_pair>, #46, #12
    str q<upper_diagonal14>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone22_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone23_begin:
    ldp q<ad>, q<af>, [x3, #224]
    ldr x<a_sum>, [x3, #632]
    smull v<lower_diagonal15>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal15>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold15>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold15>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s15>, w<a_sum>, w<b_sum8>
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smlal v<lower_diagonal15>.2d, v<ad>.2s, v7.2s
    smlal2 v<upper_diagonal15>.2d, v<ad>.4s, v7.4s
    smlal v<vertical_fold15>.2d, v<af>.2s, v16.2s
    smlal2 v<row_fold15>.2d, v<af>.4s, v16.4s
    ldr x<b_sums>, [x3, #632]
    lsr x<b_sum7>, x<b_sums>, #32
    smaddl x<s15>, w<a_sum>, w<b_sum7>, x<s15>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal15>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold15>.2d, v<lower_diagonal15>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal15>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold15>.d[0]
    umov x<high_row>, v<row_fold15>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s15>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #12, #52
    str x6, [x0, #216]
    ubfx x5, x<carry_pair>, #52, #6
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #6, #58
    str x5, [x0, #224]
    str q<upper_diagonal15>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone23_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone24_begin:
    ldp q<ad>, q<af>, [x3, #256]
    ldr x<a_sum>, [x3, #640]
    smull v<lower_diagonal16>.2d, v<ad>.2s, v8.2s
    smull2 v<upper_diagonal16>.2d, v<ad>.4s, v8.4s
    smull v<vertical_fold16>.2d, v<af>.2s, v17.2s
    smull2 v<row_fold16>.2d, v<af>.4s, v17.4s
    ldr x<b_sums>, [x3, #640]
    lsr x<b_sum8>, x<b_sums>, #32
    smull x<s16>, w<a_sum>, w<b_sum8>
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal16>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold16>.2d, v<lower_diagonal16>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal16>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold16>.d[0]
    umov x<high_row>, v<row_fold16>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s16>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    mov x6, x<carry_pair>
    add x<carry_pair>, x<second_even>, x4, asr #29
    umov x<diagonal>, v<diagonal_totals>.d[1]
    sub x<odd_coeff>, x<second_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x6, x<carry_pair>, #58, #6
    str x6, [x0, #232]
    ubfx x5, x<carry_pair>, #6, #52
    str q<upper_diagonal16>, [x3, #656] // @slothy:writes=delay_diag
slothy_zone24_end:

    // Interleave the four vector leaves and interpolate their coefficient vectors.
slothy_zone25_begin:
    movi v<lower_diagonal17>.16b, #0
    movi v<upper_diagonal17>.16b, #0
    movi v<vertical_fold17>.16b, #0
    movi v<row_fold17>.16b, #0
    mov x<s17>, #0
    ldr q<previous_upper>, [x3, #656] // @slothy:reads=delay_diag
    add v<diagonal_even>.2d, v<lower_diagonal17>.2d, v<previous_upper>.2d
    sub v<minor>.2d, v<vertical_fold17>.2d, v<lower_diagonal17>.2d
    sub v<minor>.2d, v<minor>.2d, v<upper_diagonal17>.2d
    umov x<early_even>, v<diagonal_even>.d[0]
    add x<early_even>, x<early_even>, x16
    add x<carry_pair>, x<early_even>, x4, asr #29
    addp v<diagonal_totals>.2d, v<diagonal_even>.2d, v<minor>.2d
    umov x<diagonal_high>, v<diagonal_even>.d[1]
    umov x<even_cross>, v<minor>.d[0]
    add x<second_even>, x<diagonal_high>, x<even_cross>
    umov x16, v<minor>.d[1]
    umov x<low_row>, v<row_fold17>.d[0]
    umov x<high_row>, v<row_fold17>.d[1]
    add x<first_row>, x<low_row>, x17
    sub x<second_row>, x<s17>, x<low_row>
    sub x<second_row>, x<second_row>, x<high_row>
    mov x17, x<high_row>
    umov x<diagonal>, v<diagonal_totals>.d[0]
    sub x<odd_coeff>, x<first_row>, x<diagonal>
    add x4, x<odd_coeff>, x<carry_pair>, asr #29
    bfi x<carry_pair>, x4, #29, #29
    bfi x5, x<carry_pair>, #52, #12
    str x5, [x0, #240]
    ubfx x6, x<carry_pair>, #12, #46
    add x4, x<second_even>, x4, asr #29
    bfi x6, x4, #46, #18
    str x6, [x0, #248]
slothy_zone25_end:
    add sp, sp, #688
    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #128
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
