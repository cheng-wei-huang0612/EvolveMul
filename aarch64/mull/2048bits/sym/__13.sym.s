// @id: mull_2048bits__13
// @tags: karatsuba, coefficient-domain, mixed-parity, neon, fmov-pack, two-sided-sums, resident-sums, centered
// @parent: mull_2048bits__9
// @note: 36-digit halves with 2 parity columns per tile; packed sums True. Streamed difference True; shared diagonal overlap True. Load both words of the remaining a pairs together. Keep 4 A and 6 B sum pairs; limb carries True. Cache 10 coefficient pairs and preserve 10 more GPRs. Signed centered radix 29.
// @region-live-gprs: x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15, x16, x17
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21

// ABI: x0 = out[64], x1 = a[32], x2 = b[32]. Inputs are preserved.
.text
.p2align 6
.global mul2048
.type mul2048, %function
mul2048:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
.Lmul2048_pinned10_workspace:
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
    str q<packed>, [x3, #160]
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
    str q<packed>, [x3, #176]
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
    str q<packed>, [x3, #192]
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
    str q<packed>, [x3, #208]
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
    str q<packed>, [x3, #224]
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
    str q<packed>, [x3, #240]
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
    str q<packed>, [x3, #256]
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
    str q<packed>, [x3, #272]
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
    str q<packed>, [x3, #288]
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
    str q<packed>, [x3, #448]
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
    str q<packed>, [x3, #464]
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
    str q<packed>, [x3, #480]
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
    str q<packed>, [x3, #496]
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
    str q<packed>, [x3, #512]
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
    str q<packed>, [x3, #528]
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
    str q<packed>, [x3, #544]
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
    str q<packed>, [x3, #560]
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
    str q<packed>, [x3, #576]
slothy_zone9_end:

    // Cache the right operand's coefficient groups.
slothy_zone10_begin:
    ldr q0, [x3, #448]
    ldr q1, [x3, #464]
    ldr q2, [x3, #480]
    ldr q3, [x3, #496]
    ldr q4, [x3, #512]
    ldr q5, [x3, #528]
    ldr q6, [x3, #544]
    ldr q7, [x3, #560]
    ldr q8, [x3, #576]
slothy_zone10_end:

    // Prepare paired parity sums for both convolution operands.
slothy_zone11_begin:
    ldr q9, [x3, #160]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x8, v<sums>.d[0]
    umov x12, v<sums>.d[1]
    ldr q10, [x3, #176]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x10, v<sums>.d[0]
    umov x14, v<sums>.d[1]
    ldr q11, [x3, #192]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #16]
    umov x16, v<sums>.d[1]
    ldr q12, [x3, #208]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #24]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #104]
    ldr q13, [x3, #224]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #32]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #112]
    ldr q14, [x3, #240]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #40]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #120]
    ldr q15, [x3, #256]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #48]
    umov x17, v<sums>.d[1]
    ldr q16, [x3, #272]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x11, v<sums>.d[0]
    umov x15, v<sums>.d[1]
    ldr q17, [x3, #288]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x9, v<sums>.d[0]
    umov x13, v<sums>.d[1]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    ext v21.16b, v12.16b, v12.16b, #8
    mov x4, #0
slothy_zone11_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone12_begin:
    smull v<diag0>.2d, v9.2s, v0.2s
    smull x<scalar0>, w8, w12
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smull x<scalar1>, w8, w<resident_hi1_0>
    lsr x<resident_hi0_0>, x8, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<resident_hi0_0>, w12, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #736]
    umov x4, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #744]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #752]
    umov x4, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #760]
slothy_zone12_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone13_begin:
    smull v<diag2>.2d, v9.2s, v1.2s
    smull x<scalar2>, w8, w14
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smull x<scalar3>, w8, w<resident_hi1_1>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar2>, w<resident_hi0_0>, w<resident_hi1_0>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<resident_hi0_0>, w14, x<scalar3>
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w10, w12, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w10, w<resident_hi1_0>, x<scalar3>
    lsr x<resident_hi0_1>, x10, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<resident_hi0_1>, w12, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #768]
    umov x4, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #776]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #784]
    umov x4, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #792]
slothy_zone13_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone14_begin:
    smull v<diag4>.2d, v9.2s, v2.2s
    smull x<scalar4>, w8, w16
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smull x<scalar5>, w8, w<resident_hi1_2>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar4>, w<resident_hi0_0>, w<resident_hi1_1>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<resident_hi0_0>, w16, x<scalar5>
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w10, w14, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w10, w<resident_hi1_1>, x<scalar5>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar4>, w<resident_hi0_1>, w<resident_hi1_0>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<resident_hi0_1>, w14, x<scalar5>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<pair_low0_2>, w12, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<pair_low0_2>, w<resident_hi1_0>, x<scalar5>
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<pair_high0_2>, w12, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #800]
    umov x4, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #808]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #816]
    umov x4, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #824]
slothy_zone14_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone15_begin:
    smull v<diag6>.2d, v9.2s, v3.2s
    ldr x<sum_1_3>, [x3, #104]
    smull x<scalar6>, w8, w<sum_1_3>
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smull x<scalar7>, w8, w<odd_sum_1_7>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar6>, w<resident_hi0_0>, w<resident_hi1_2>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<resident_hi0_0>, w<sum_1_3>, x<scalar7>
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w10, w16, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w10, w<resident_hi1_2>, x<scalar7>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar6>, w<resident_hi0_1>, w<resident_hi1_1>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<resident_hi0_1>, w16, x<scalar7>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<pair_low0_2>, w14, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<pair_low0_2>, w<resident_hi1_1>, x<scalar7>
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar6>, w<pair_high0_2>, w<resident_hi1_0>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<pair_high0_2>, w14, x<scalar7>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<pair_low0_3>, w12, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v0.4s
    smaddl x<scalar7>, w<pair_low0_3>, w<resident_hi1_0>, x<scalar7>
    smlal v<diag7>.2d, v21.2s, v0.2s
    smaddl x<scalar7>, w<pair_high0_3>, w12, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #832]
    umov x4, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #840]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #848]
    umov x4, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #856]
slothy_zone15_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone16_begin:
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #112]
    smull x<scalar8>, w8, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w8, w<odd_sum_1_9>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar8>, w<resident_hi0_0>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<resident_hi0_0>, w<sum_1_4>, x<scalar9>
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w10, w<sum_1_3>, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w10, w<odd_sum_1_7>, x<scalar9>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar8>, w<resident_hi0_1>, w<resident_hi1_2>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<resident_hi0_1>, w<sum_1_3>, x<scalar9>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<pair_low0_2>, w16, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<pair_low0_2>, w<resident_hi1_2>, x<scalar9>
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar8>, w<pair_high0_2>, w<resident_hi1_1>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<pair_high0_2>, w16, x<scalar9>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<pair_low0_3>, w14, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v1.4s
    smaddl x<scalar9>, w<pair_low0_3>, w<resident_hi1_1>, x<scalar9>
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar8>, w<pair_high0_3>, w<resident_hi1_0>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v1.2s
    smaddl x<scalar9>, w<pair_high0_3>, w14, x<scalar9>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<pair_low0_4>, w12, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<pair_low0_4>, w<resident_hi1_0>, x<scalar9>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<pair_high0_4>, w12, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #864]
    umov x4, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #872]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #880]
    umov x4, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #888]
slothy_zone16_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone17_begin:
    smull v<diag10>.2d, v9.2s, v5.2s
    ldr x<sum_1_5>, [x3, #120]
    smull x<scalar10>, w8, w<sum_1_5>
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w8, w<odd_sum_1_11>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<resident_hi0_0>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<resident_hi0_0>, w<sum_1_5>, x<scalar11>
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w10, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w10, w<odd_sum_1_9>, x<scalar11>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar10>, w<resident_hi0_1>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<resident_hi0_1>, w<sum_1_4>, x<scalar11>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<pair_low0_2>, w<sum_1_3>, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<pair_low0_2>, w<odd_sum_1_7>, x<scalar11>
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar10>, w<pair_high0_2>, w<resident_hi1_2>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<pair_high0_2>, w<sum_1_3>, x<scalar11>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<pair_low0_3>, w16, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v2.4s
    smaddl x<scalar11>, w<pair_low0_3>, w<resident_hi1_2>, x<scalar11>
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar10>, w<pair_high0_3>, w<resident_hi1_1>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v2.2s
    smaddl x<scalar11>, w<pair_high0_3>, w16, x<scalar11>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<pair_low0_4>, w14, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<pair_low0_4>, w<resident_hi1_1>, x<scalar11>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar10>, w<pair_high0_4>, w<resident_hi1_0>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<pair_high0_4>, w14, x<scalar11>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<pair_low0_5>, w12, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<pair_low0_5>, w<resident_hi1_0>, x<scalar11>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<pair_high0_5>, w12, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #896]
    umov x4, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #904]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #912]
    umov x4, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #920]
slothy_zone17_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone18_begin:
    smull v<diag12>.2d, v9.2s, v6.2s
    smull x<scalar12>, w8, w17
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smull x<scalar13>, w8, w<resident_hi1_6>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<resident_hi0_0>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<resident_hi0_0>, w17, x<scalar13>
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w10, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w10, w<odd_sum_1_11>, x<scalar13>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<resident_hi0_1>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<resident_hi0_1>, w<sum_1_5>, x<scalar13>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<pair_low0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<pair_low0_2>, w<odd_sum_1_9>, x<scalar13>
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar12>, w<pair_high0_2>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<pair_high0_2>, w<sum_1_4>, x<scalar13>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<pair_low0_3>, w<sum_1_3>, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v3.4s
    smaddl x<scalar13>, w<pair_low0_3>, w<odd_sum_1_7>, x<scalar13>
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar12>, w<pair_high0_3>, w<resident_hi1_2>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v3.2s
    smaddl x<scalar13>, w<pair_high0_3>, w<sum_1_3>, x<scalar13>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<pair_low0_4>, w16, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<pair_low0_4>, w<resident_hi1_2>, x<scalar13>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar12>, w<pair_high0_4>, w<resident_hi1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<pair_high0_4>, w16, x<scalar13>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<pair_low0_5>, w14, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<pair_low0_5>, w<resident_hi1_1>, x<scalar13>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar12>, w<pair_high0_5>, w<resident_hi1_0>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<pair_high0_5>, w14, x<scalar13>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<pair_low0_6>, w12, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<pair_low0_6>, w<resident_hi1_0>, x<scalar13>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<pair_high0_6>, w12, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #928]
    umov x4, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #936]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #944]
    umov x4, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #952]
slothy_zone18_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone19_begin:
    smull v<diag14>.2d, v9.2s, v7.2s
    smull x<scalar14>, w8, w15
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smull x<scalar15>, w8, w<resident_hi1_7>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar14>, w<resident_hi0_0>, w<resident_hi1_6>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<resident_hi0_0>, w15, x<scalar15>
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w10, w17, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w10, w<resident_hi1_6>, x<scalar15>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<resident_hi0_1>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<resident_hi0_1>, w17, x<scalar15>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<pair_low0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<pair_low0_2>, w<odd_sum_1_11>, x<scalar15>
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<pair_high0_2>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<pair_high0_2>, w<sum_1_5>, x<scalar15>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<pair_low0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v4.4s
    smaddl x<scalar15>, w<pair_low0_3>, w<odd_sum_1_9>, x<scalar15>
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar14>, w<pair_high0_3>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v4.2s
    smaddl x<scalar15>, w<pair_high0_3>, w<sum_1_4>, x<scalar15>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<pair_low0_4>, w<sum_1_3>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<pair_low0_4>, w<odd_sum_1_7>, x<scalar15>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar14>, w<pair_high0_4>, w<resident_hi1_2>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<pair_high0_4>, w<sum_1_3>, x<scalar15>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<pair_low0_5>, w16, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<pair_low0_5>, w<resident_hi1_2>, x<scalar15>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar14>, w<pair_high0_5>, w<resident_hi1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<pair_high0_5>, w16, x<scalar15>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<pair_low0_6>, w14, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<pair_low0_6>, w<resident_hi1_1>, x<scalar15>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar14>, w<pair_high0_6>, w<resident_hi1_0>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<pair_high0_6>, w14, x<scalar15>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w11, w12, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w11, w<resident_hi1_0>, x<scalar15>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<resident_hi0_7>, w12, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #960]
    umov x4, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #968]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #976]
    umov x4, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #984]
slothy_zone19_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone20_begin:
    smull v<diag16>.2d, v9.2s, v8.2s
    smull x<scalar16>, w8, w13
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar17>, w8, w<resident_hi1_8>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar16>, w<resident_hi0_0>, w<resident_hi1_7>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<resident_hi0_0>, w13, x<scalar17>
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w10, w15, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w10, w<resident_hi1_7>, x<scalar17>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar16>, w<resident_hi0_1>, w<resident_hi1_6>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<resident_hi0_1>, w15, x<scalar17>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<pair_low0_2>, w17, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<pair_low0_2>, w<resident_hi1_6>, x<scalar17>
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<pair_high0_2>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<pair_high0_2>, w17, x<scalar17>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<pair_low0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v5.4s
    smaddl x<scalar17>, w<pair_low0_3>, w<odd_sum_1_11>, x<scalar17>
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<pair_high0_3>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v5.2s
    smaddl x<scalar17>, w<pair_high0_3>, w<sum_1_5>, x<scalar17>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<pair_low0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<pair_low0_4>, w<odd_sum_1_9>, x<scalar17>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar16>, w<pair_high0_4>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<pair_high0_4>, w<sum_1_4>, x<scalar17>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<pair_low0_5>, w<sum_1_3>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<pair_low0_5>, w<odd_sum_1_7>, x<scalar17>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar16>, w<pair_high0_5>, w<resident_hi1_2>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<pair_high0_5>, w<sum_1_3>, x<scalar17>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<pair_low0_6>, w16, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<pair_low0_6>, w<resident_hi1_2>, x<scalar17>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar16>, w<pair_high0_6>, w<resident_hi1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<pair_high0_6>, w16, x<scalar17>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w11, w14, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w11, w<resident_hi1_1>, x<scalar17>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar16>, w<resident_hi0_7>, w<resident_hi1_0>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<resident_hi0_7>, w14, x<scalar17>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w9, w12, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w9, w<resident_hi1_0>, x<scalar17>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<resident_hi0_8>, w12, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #992]
    umov x4, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1000]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1008]
    umov x4, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1016]
slothy_zone20_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone21_begin:
    lsr x<resident_hi0_0>, x8, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar18>, w<resident_hi0_0>, w<resident_hi1_8>
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w10, w13, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w10, w<resident_hi1_8>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar18>, w<resident_hi0_1>, w<resident_hi1_7>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<resident_hi0_1>, w13, x<scalar19>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<pair_low0_2>, w15, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<pair_low0_2>, w<resident_hi1_7>, x<scalar19>
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar18>, w<pair_high0_2>, w<resident_hi1_6>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<pair_high0_2>, w15, x<scalar19>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<pair_low0_3>, w17, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v6.4s
    smaddl x<scalar19>, w<pair_low0_3>, w<resident_hi1_6>, x<scalar19>
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<pair_high0_3>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v6.2s
    smaddl x<scalar19>, w<pair_high0_3>, w17, x<scalar19>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<pair_low0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<pair_low0_4>, w<odd_sum_1_11>, x<scalar19>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<pair_high0_4>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<pair_high0_4>, w<sum_1_5>, x<scalar19>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<pair_low0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<pair_low0_5>, w<odd_sum_1_9>, x<scalar19>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar18>, w<pair_high0_5>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<pair_high0_5>, w<sum_1_4>, x<scalar19>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<pair_low0_6>, w<sum_1_3>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<pair_low0_6>, w<odd_sum_1_7>, x<scalar19>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar18>, w<pair_high0_6>, w<resident_hi1_2>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<pair_high0_6>, w<sum_1_3>, x<scalar19>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w11, w16, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w11, w<resident_hi1_2>, x<scalar19>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar18>, w<resident_hi0_7>, w<resident_hi1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<resident_hi0_7>, w16, x<scalar19>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w9, w14, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w9, w<resident_hi1_1>, x<scalar19>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar18>, w<resident_hi0_8>, w<resident_hi1_0>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<resident_hi0_8>, w14, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1024]
    umov x4, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1032]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1040]
    umov x4, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1048]
slothy_zone21_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone22_begin:
    lsr x<resident_hi0_1>, x10, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar20>, w<resident_hi0_1>, w<resident_hi1_8>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<pair_low0_2>, w13, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<pair_low0_2>, w<resident_hi1_8>
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar20>, w<pair_high0_2>, w<resident_hi1_7>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<pair_high0_2>, w13, x<scalar21>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<pair_low0_3>, w15, x<scalar20>
    smlal2 v<diag21>.2d, v21.4s, v7.4s
    smaddl x<scalar21>, w<pair_low0_3>, w<resident_hi1_7>, x<scalar21>
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar20>, w<pair_high0_3>, w<resident_hi1_6>, x<scalar20>
    smlal v<diag21>.2d, v21.2s, v7.2s
    smaddl x<scalar21>, w<pair_high0_3>, w15, x<scalar21>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<pair_low0_4>, w17, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<pair_low0_4>, w<resident_hi1_6>, x<scalar21>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<pair_high0_4>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<pair_high0_4>, w17, x<scalar21>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<pair_low0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<pair_low0_5>, w<odd_sum_1_11>, x<scalar21>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<pair_high0_5>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<pair_high0_5>, w<sum_1_5>, x<scalar21>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<pair_low0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<pair_low0_6>, w<odd_sum_1_9>, x<scalar21>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar20>, w<pair_high0_6>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<pair_high0_6>, w<sum_1_4>, x<scalar21>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w11, w<sum_1_3>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w11, w<odd_sum_1_7>, x<scalar21>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar20>, w<resident_hi0_7>, w<resident_hi1_2>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<resident_hi0_7>, w<sum_1_3>, x<scalar21>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w9, w16, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w9, w<resident_hi1_2>, x<scalar21>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar20>, w<resident_hi0_8>, w<resident_hi1_1>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<resident_hi0_8>, w16, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1056]
    umov x4, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1064]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1072]
    umov x4, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1080]
slothy_zone22_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone23_begin:
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smull2 v<diag22>.2d, v11.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar22>, w<pair_high0_2>, w<resident_hi1_8>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<pair_low0_3>, w13, x<scalar22>
    smull2 v<diag23>.2d, v21.4s, v8.4s
    smull x<scalar23>, w<pair_low0_3>, w<resident_hi1_8>
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar22>, w<pair_high0_3>, w<resident_hi1_7>, x<scalar22>
    smlal v<diag23>.2d, v21.2s, v8.2s
    smaddl x<scalar23>, w<pair_high0_3>, w13, x<scalar23>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<pair_low0_4>, w15, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<pair_low0_4>, w<resident_hi1_7>, x<scalar23>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar22>, w<pair_high0_4>, w<resident_hi1_6>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<pair_high0_4>, w15, x<scalar23>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<pair_low0_5>, w17, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<pair_low0_5>, w<resident_hi1_6>, x<scalar23>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<pair_high0_5>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<pair_high0_5>, w17, x<scalar23>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<pair_low0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<pair_low0_6>, w<odd_sum_1_11>, x<scalar23>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<pair_high0_6>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<pair_high0_6>, w<sum_1_5>, x<scalar23>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w11, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w11, w<odd_sum_1_9>, x<scalar23>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar22>, w<resident_hi0_7>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<resident_hi0_7>, w<sum_1_4>, x<scalar23>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w9, w<sum_1_3>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w9, w<odd_sum_1_7>, x<scalar23>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar22>, w<resident_hi0_8>, w<resident_hi1_2>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<resident_hi0_8>, w<sum_1_3>, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1088]
    umov x4, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1096]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1104]
    umov x4, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1112]
slothy_zone23_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone24_begin:
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smull2 v<diag24>.2d, v12.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar24>, w<pair_high0_3>, w<resident_hi1_8>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<pair_low0_4>, w13, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<pair_low0_4>, w<resident_hi1_8>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar24>, w<pair_high0_4>, w<resident_hi1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<pair_high0_4>, w13, x<scalar25>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<pair_low0_5>, w15, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<pair_low0_5>, w<resident_hi1_7>, x<scalar25>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar24>, w<pair_high0_5>, w<resident_hi1_6>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<pair_high0_5>, w15, x<scalar25>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<pair_low0_6>, w17, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<pair_low0_6>, w<resident_hi1_6>, x<scalar25>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<pair_high0_6>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<pair_high0_6>, w17, x<scalar25>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w11, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w11, w<odd_sum_1_11>, x<scalar25>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<resident_hi0_7>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<resident_hi0_7>, w<sum_1_5>, x<scalar25>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w9, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w9, w<odd_sum_1_9>, x<scalar25>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar24>, w<resident_hi0_8>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<resident_hi0_8>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1120]
    umov x4, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1128]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1136]
    umov x4, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1144]
slothy_zone24_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone25_begin:
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    smull2 v<diag26>.2d, v13.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar26>, w<pair_high0_4>, w<resident_hi1_8>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<pair_low0_5>, w13, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<pair_low0_5>, w<resident_hi1_8>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar26>, w<pair_high0_5>, w<resident_hi1_7>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<pair_high0_5>, w13, x<scalar27>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<pair_low0_6>, w15, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<pair_low0_6>, w<resident_hi1_7>, x<scalar27>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar26>, w<pair_high0_6>, w<resident_hi1_6>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<pair_high0_6>, w15, x<scalar27>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w11, w17, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w11, w<resident_hi1_6>, x<scalar27>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<resident_hi0_7>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<resident_hi0_7>, w17, x<scalar27>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w9, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w9, w<odd_sum_1_11>, x<scalar27>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<resident_hi0_8>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<resident_hi0_8>, w<sum_1_5>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1152]
    umov x4, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1160]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1168]
    umov x4, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1176]
slothy_zone25_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone26_begin:
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    smull2 v<diag28>.2d, v14.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar28>, w<pair_high0_5>, w<resident_hi1_8>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<pair_low0_6>, w13, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<pair_low0_6>, w<resident_hi1_8>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar28>, w<pair_high0_6>, w<resident_hi1_7>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<pair_high0_6>, w13, x<scalar29>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w11, w15, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w11, w<resident_hi1_7>, x<scalar29>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar28>, w<resident_hi0_7>, w<resident_hi1_6>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<resident_hi0_7>, w15, x<scalar29>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w9, w17, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w9, w<resident_hi1_6>, x<scalar29>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<resident_hi0_8>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<resident_hi0_8>, w17, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1184]
    umov x4, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1192]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1200]
    umov x4, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1208]
slothy_zone26_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone27_begin:
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    smull2 v<diag30>.2d, v15.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar30>, w<pair_high0_6>, w<resident_hi1_8>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w11, w13, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w11, w<resident_hi1_8>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar30>, w<resident_hi0_7>, w<resident_hi1_7>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<resident_hi0_7>, w13, x<scalar31>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w9, w15, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w9, w<resident_hi1_7>, x<scalar31>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar30>, w<resident_hi0_8>, w<resident_hi1_6>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<resident_hi0_8>, w15, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1216]
    umov x4, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1224]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1232]
    umov x4, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1240]
slothy_zone27_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone28_begin:
    lsr x<resident_hi0_7>, x11, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar32>, w<resident_hi0_7>, w<resident_hi1_8>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w9, w13, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w9, w<resident_hi1_8>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar32>, w<resident_hi0_8>, w<resident_hi1_7>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<resident_hi0_8>, w13, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1248]
    umov x4, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1256]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1264]
    umov x4, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1272]
slothy_zone28_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone29_begin:
    lsr x<resident_hi0_8>, x9, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar34>, w<resident_hi0_8>, w<resident_hi1_8>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1280]
    umov x4, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1288]
slothy_zone29_end:

    // Consume the last delayed odd diagonal.
slothy_zone30_begin:
    str x4, [x3, #1296]
slothy_zone30_end:

    // Stage a fixed slice of centered input digits.
slothy_zone31_begin:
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
    str q<packed>, [x3, #304]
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
    str q<packed>, [x3, #320]
slothy_zone31_end:

    // Stage a fixed slice of centered input digits.
slothy_zone32_begin:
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
    str q<packed>, [x3, #336]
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
    str q<packed>, [x3, #352]
slothy_zone32_end:

    // Stage a fixed slice of centered input digits.
slothy_zone33_begin:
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
    str q<packed>, [x3, #368]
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
    str q<packed>, [x3, #384]
slothy_zone33_end:

    // Stage a fixed slice of centered input digits.
slothy_zone34_begin:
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
    str q<packed>, [x3, #400]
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
    str q<packed>, [x3, #416]
slothy_zone34_end:

    // Stage a fixed slice of centered input digits.
slothy_zone35_begin:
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
    str q<packed>, [x3, #432]
slothy_zone35_end:

    // Stage a fixed slice of centered input digits.
slothy_zone36_begin:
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
    str q<packed>, [x3, #592]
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
    str q<packed>, [x3, #608]
slothy_zone36_end:

    // Stage a fixed slice of centered input digits.
slothy_zone37_begin:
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
    str q<packed>, [x3, #624]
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
    str q<packed>, [x3, #640]
slothy_zone37_end:

    // Stage a fixed slice of centered input digits.
slothy_zone38_begin:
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
    str q<packed>, [x3, #656]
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
    str q<packed>, [x3, #672]
slothy_zone38_end:

    // Stage a fixed slice of centered input digits.
slothy_zone39_begin:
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
    str q<packed>, [x3, #688]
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
    str q<packed>, [x3, #704]
slothy_zone39_end:

    // Stage a fixed slice of centered input digits.
slothy_zone40_begin:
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
    str q<packed>, [x3, #720]
slothy_zone40_end:

    // Cache the right operand's coefficient groups.
slothy_zone41_begin:
    ldr q0, [x3, #592]
    ldr q1, [x3, #608]
    ldr q2, [x3, #624]
    ldr q3, [x3, #640]
    ldr q4, [x3, #656]
    ldr q5, [x3, #672]
    ldr q6, [x3, #688]
    ldr q7, [x3, #704]
    ldr q8, [x3, #720]
slothy_zone41_end:

    // Prepare paired parity sums for both convolution operands.
slothy_zone42_begin:
    ldr q9, [x3, #304]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x8, v<sums>.d[0]
    umov x12, v<sums>.d[1]
    ldr q10, [x3, #320]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x10, v<sums>.d[0]
    umov x14, v<sums>.d[1]
    ldr q11, [x3, #336]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #16]
    umov x16, v<sums>.d[1]
    ldr q12, [x3, #352]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #24]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #104]
    ldr q13, [x3, #368]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #32]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #112]
    ldr q14, [x3, #384]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #40]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #120]
    ldr q15, [x3, #400]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #48]
    umov x17, v<sums>.d[1]
    ldr q16, [x3, #416]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x11, v<sums>.d[0]
    umov x15, v<sums>.d[1]
    ldr q17, [x3, #432]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x9, v<sums>.d[0]
    umov x13, v<sums>.d[1]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    ext v21.16b, v12.16b, v12.16b, #8
    mov x4, #0
slothy_zone42_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone43_begin:
    smull v<diag0>.2d, v9.2s, v0.2s
    smull x<scalar0>, w8, w12
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smull x<scalar1>, w8, w<resident_hi1_0>
    lsr x<resident_hi0_0>, x8, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<resident_hi0_0>, w12, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1312]
    umov x4, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1320]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1328]
    umov x4, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1336]
slothy_zone43_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone44_begin:
    smull v<diag2>.2d, v9.2s, v1.2s
    smull x<scalar2>, w8, w14
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smull x<scalar3>, w8, w<resident_hi1_1>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar2>, w<resident_hi0_0>, w<resident_hi1_0>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<resident_hi0_0>, w14, x<scalar3>
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w10, w12, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w10, w<resident_hi1_0>, x<scalar3>
    lsr x<resident_hi0_1>, x10, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<resident_hi0_1>, w12, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1344]
    umov x4, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1352]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1360]
    umov x4, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1368]
slothy_zone44_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone45_begin:
    smull v<diag4>.2d, v9.2s, v2.2s
    smull x<scalar4>, w8, w16
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smull x<scalar5>, w8, w<resident_hi1_2>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar4>, w<resident_hi0_0>, w<resident_hi1_1>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<resident_hi0_0>, w16, x<scalar5>
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w10, w14, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w10, w<resident_hi1_1>, x<scalar5>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar4>, w<resident_hi0_1>, w<resident_hi1_0>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<resident_hi0_1>, w14, x<scalar5>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<pair_low0_2>, w12, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<pair_low0_2>, w<resident_hi1_0>, x<scalar5>
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<pair_high0_2>, w12, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1376]
    umov x4, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1384]
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1392]
    umov x4, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1400]
slothy_zone45_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone46_begin:
    smull v<diag6>.2d, v9.2s, v3.2s
    ldr x<sum_1_3>, [x3, #104]
    smull x<scalar6>, w8, w<sum_1_3>
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smull x<scalar7>, w8, w<odd_sum_1_7>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar6>, w<resident_hi0_0>, w<resident_hi1_2>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<resident_hi0_0>, w<sum_1_3>, x<scalar7>
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w10, w16, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w10, w<resident_hi1_2>, x<scalar7>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar6>, w<resident_hi0_1>, w<resident_hi1_1>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<resident_hi0_1>, w16, x<scalar7>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<pair_low0_2>, w14, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<pair_low0_2>, w<resident_hi1_1>, x<scalar7>
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar6>, w<pair_high0_2>, w<resident_hi1_0>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<pair_high0_2>, w14, x<scalar7>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<pair_low0_3>, w12, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v0.4s
    smaddl x<scalar7>, w<pair_low0_3>, w<resident_hi1_0>, x<scalar7>
    smlal v<diag7>.2d, v21.2s, v0.2s
    smaddl x<scalar7>, w<pair_high0_3>, w12, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1408]
    umov x4, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1416]
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1424]
    umov x4, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1432]
slothy_zone46_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone47_begin:
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #112]
    smull x<scalar8>, w8, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w8, w<odd_sum_1_9>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar8>, w<resident_hi0_0>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<resident_hi0_0>, w<sum_1_4>, x<scalar9>
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w10, w<sum_1_3>, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w10, w<odd_sum_1_7>, x<scalar9>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar8>, w<resident_hi0_1>, w<resident_hi1_2>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<resident_hi0_1>, w<sum_1_3>, x<scalar9>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<pair_low0_2>, w16, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<pair_low0_2>, w<resident_hi1_2>, x<scalar9>
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar8>, w<pair_high0_2>, w<resident_hi1_1>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<pair_high0_2>, w16, x<scalar9>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<pair_low0_3>, w14, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v1.4s
    smaddl x<scalar9>, w<pair_low0_3>, w<resident_hi1_1>, x<scalar9>
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar8>, w<pair_high0_3>, w<resident_hi1_0>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v1.2s
    smaddl x<scalar9>, w<pair_high0_3>, w14, x<scalar9>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<pair_low0_4>, w12, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<pair_low0_4>, w<resident_hi1_0>, x<scalar9>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<pair_high0_4>, w12, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1440]
    umov x4, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1448]
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1456]
    umov x4, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1464]
slothy_zone47_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone48_begin:
    smull v<diag10>.2d, v9.2s, v5.2s
    ldr x<sum_1_5>, [x3, #120]
    smull x<scalar10>, w8, w<sum_1_5>
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w8, w<odd_sum_1_11>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<resident_hi0_0>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<resident_hi0_0>, w<sum_1_5>, x<scalar11>
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w10, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w10, w<odd_sum_1_9>, x<scalar11>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar10>, w<resident_hi0_1>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<resident_hi0_1>, w<sum_1_4>, x<scalar11>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<pair_low0_2>, w<sum_1_3>, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<pair_low0_2>, w<odd_sum_1_7>, x<scalar11>
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar10>, w<pair_high0_2>, w<resident_hi1_2>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<pair_high0_2>, w<sum_1_3>, x<scalar11>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<pair_low0_3>, w16, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v2.4s
    smaddl x<scalar11>, w<pair_low0_3>, w<resident_hi1_2>, x<scalar11>
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar10>, w<pair_high0_3>, w<resident_hi1_1>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v2.2s
    smaddl x<scalar11>, w<pair_high0_3>, w16, x<scalar11>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<pair_low0_4>, w14, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<pair_low0_4>, w<resident_hi1_1>, x<scalar11>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar10>, w<pair_high0_4>, w<resident_hi1_0>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<pair_high0_4>, w14, x<scalar11>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<pair_low0_5>, w12, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<pair_low0_5>, w<resident_hi1_0>, x<scalar11>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<pair_high0_5>, w12, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1472]
    umov x4, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1480]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1488]
    umov x4, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1496]
slothy_zone48_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone49_begin:
    smull v<diag12>.2d, v9.2s, v6.2s
    smull x<scalar12>, w8, w17
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smull x<scalar13>, w8, w<resident_hi1_6>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<resident_hi0_0>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<resident_hi0_0>, w17, x<scalar13>
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w10, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w10, w<odd_sum_1_11>, x<scalar13>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<resident_hi0_1>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<resident_hi0_1>, w<sum_1_5>, x<scalar13>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<pair_low0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<pair_low0_2>, w<odd_sum_1_9>, x<scalar13>
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar12>, w<pair_high0_2>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<pair_high0_2>, w<sum_1_4>, x<scalar13>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<pair_low0_3>, w<sum_1_3>, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v3.4s
    smaddl x<scalar13>, w<pair_low0_3>, w<odd_sum_1_7>, x<scalar13>
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar12>, w<pair_high0_3>, w<resident_hi1_2>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v3.2s
    smaddl x<scalar13>, w<pair_high0_3>, w<sum_1_3>, x<scalar13>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<pair_low0_4>, w16, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<pair_low0_4>, w<resident_hi1_2>, x<scalar13>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar12>, w<pair_high0_4>, w<resident_hi1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<pair_high0_4>, w16, x<scalar13>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<pair_low0_5>, w14, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<pair_low0_5>, w<resident_hi1_1>, x<scalar13>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar12>, w<pair_high0_5>, w<resident_hi1_0>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<pair_high0_5>, w14, x<scalar13>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<pair_low0_6>, w12, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<pair_low0_6>, w<resident_hi1_0>, x<scalar13>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<pair_high0_6>, w12, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1504]
    umov x4, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1512]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1520]
    umov x4, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1528]
slothy_zone49_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone50_begin:
    smull v<diag14>.2d, v9.2s, v7.2s
    smull x<scalar14>, w8, w15
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smull x<scalar15>, w8, w<resident_hi1_7>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar14>, w<resident_hi0_0>, w<resident_hi1_6>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<resident_hi0_0>, w15, x<scalar15>
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w10, w17, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w10, w<resident_hi1_6>, x<scalar15>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<resident_hi0_1>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<resident_hi0_1>, w17, x<scalar15>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<pair_low0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<pair_low0_2>, w<odd_sum_1_11>, x<scalar15>
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<pair_high0_2>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<pair_high0_2>, w<sum_1_5>, x<scalar15>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<pair_low0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v4.4s
    smaddl x<scalar15>, w<pair_low0_3>, w<odd_sum_1_9>, x<scalar15>
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar14>, w<pair_high0_3>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v4.2s
    smaddl x<scalar15>, w<pair_high0_3>, w<sum_1_4>, x<scalar15>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<pair_low0_4>, w<sum_1_3>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<pair_low0_4>, w<odd_sum_1_7>, x<scalar15>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar14>, w<pair_high0_4>, w<resident_hi1_2>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<pair_high0_4>, w<sum_1_3>, x<scalar15>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<pair_low0_5>, w16, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<pair_low0_5>, w<resident_hi1_2>, x<scalar15>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar14>, w<pair_high0_5>, w<resident_hi1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<pair_high0_5>, w16, x<scalar15>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<pair_low0_6>, w14, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<pair_low0_6>, w<resident_hi1_1>, x<scalar15>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar14>, w<pair_high0_6>, w<resident_hi1_0>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<pair_high0_6>, w14, x<scalar15>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w11, w12, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w11, w<resident_hi1_0>, x<scalar15>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<resident_hi0_7>, w12, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1536]
    umov x4, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1544]
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1552]
    umov x4, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1560]
slothy_zone50_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone51_begin:
    smull v<diag16>.2d, v9.2s, v8.2s
    smull x<scalar16>, w8, w13
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar17>, w8, w<resident_hi1_8>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar16>, w<resident_hi0_0>, w<resident_hi1_7>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<resident_hi0_0>, w13, x<scalar17>
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w10, w15, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w10, w<resident_hi1_7>, x<scalar17>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar16>, w<resident_hi0_1>, w<resident_hi1_6>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<resident_hi0_1>, w15, x<scalar17>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<pair_low0_2>, w17, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<pair_low0_2>, w<resident_hi1_6>, x<scalar17>
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<pair_high0_2>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<pair_high0_2>, w17, x<scalar17>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<pair_low0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v5.4s
    smaddl x<scalar17>, w<pair_low0_3>, w<odd_sum_1_11>, x<scalar17>
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<pair_high0_3>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v5.2s
    smaddl x<scalar17>, w<pair_high0_3>, w<sum_1_5>, x<scalar17>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<pair_low0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<pair_low0_4>, w<odd_sum_1_9>, x<scalar17>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar16>, w<pair_high0_4>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<pair_high0_4>, w<sum_1_4>, x<scalar17>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<pair_low0_5>, w<sum_1_3>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<pair_low0_5>, w<odd_sum_1_7>, x<scalar17>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar16>, w<pair_high0_5>, w<resident_hi1_2>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<pair_high0_5>, w<sum_1_3>, x<scalar17>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<pair_low0_6>, w16, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<pair_low0_6>, w<resident_hi1_2>, x<scalar17>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar16>, w<pair_high0_6>, w<resident_hi1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<pair_high0_6>, w16, x<scalar17>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w11, w14, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w11, w<resident_hi1_1>, x<scalar17>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar16>, w<resident_hi0_7>, w<resident_hi1_0>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<resident_hi0_7>, w14, x<scalar17>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w9, w12, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w9, w<resident_hi1_0>, x<scalar17>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<resident_hi0_8>, w12, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1568]
    umov x4, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1576]
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1584]
    umov x4, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1592]
slothy_zone51_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone52_begin:
    lsr x<resident_hi0_0>, x8, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar18>, w<resident_hi0_0>, w<resident_hi1_8>
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w10, w13, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w10, w<resident_hi1_8>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar18>, w<resident_hi0_1>, w<resident_hi1_7>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<resident_hi0_1>, w13, x<scalar19>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<pair_low0_2>, w15, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<pair_low0_2>, w<resident_hi1_7>, x<scalar19>
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar18>, w<pair_high0_2>, w<resident_hi1_6>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<pair_high0_2>, w15, x<scalar19>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<pair_low0_3>, w17, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v6.4s
    smaddl x<scalar19>, w<pair_low0_3>, w<resident_hi1_6>, x<scalar19>
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<pair_high0_3>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v6.2s
    smaddl x<scalar19>, w<pair_high0_3>, w17, x<scalar19>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<pair_low0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<pair_low0_4>, w<odd_sum_1_11>, x<scalar19>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<pair_high0_4>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<pair_high0_4>, w<sum_1_5>, x<scalar19>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<pair_low0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<pair_low0_5>, w<odd_sum_1_9>, x<scalar19>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar18>, w<pair_high0_5>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<pair_high0_5>, w<sum_1_4>, x<scalar19>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<pair_low0_6>, w<sum_1_3>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<pair_low0_6>, w<odd_sum_1_7>, x<scalar19>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar18>, w<pair_high0_6>, w<resident_hi1_2>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<pair_high0_6>, w<sum_1_3>, x<scalar19>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w11, w16, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w11, w<resident_hi1_2>, x<scalar19>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar18>, w<resident_hi0_7>, w<resident_hi1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<resident_hi0_7>, w16, x<scalar19>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w9, w14, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w9, w<resident_hi1_1>, x<scalar19>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar18>, w<resident_hi0_8>, w<resident_hi1_0>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<resident_hi0_8>, w14, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1600]
    umov x4, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1608]
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1616]
    umov x4, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1624]
slothy_zone52_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone53_begin:
    lsr x<resident_hi0_1>, x10, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar20>, w<resident_hi0_1>, w<resident_hi1_8>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<pair_low0_2>, w13, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<pair_low0_2>, w<resident_hi1_8>
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar20>, w<pair_high0_2>, w<resident_hi1_7>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<pair_high0_2>, w13, x<scalar21>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<pair_low0_3>, w15, x<scalar20>
    smlal2 v<diag21>.2d, v21.4s, v7.4s
    smaddl x<scalar21>, w<pair_low0_3>, w<resident_hi1_7>, x<scalar21>
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar20>, w<pair_high0_3>, w<resident_hi1_6>, x<scalar20>
    smlal v<diag21>.2d, v21.2s, v7.2s
    smaddl x<scalar21>, w<pair_high0_3>, w15, x<scalar21>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<pair_low0_4>, w17, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<pair_low0_4>, w<resident_hi1_6>, x<scalar21>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<pair_high0_4>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<pair_high0_4>, w17, x<scalar21>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<pair_low0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<pair_low0_5>, w<odd_sum_1_11>, x<scalar21>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<pair_high0_5>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<pair_high0_5>, w<sum_1_5>, x<scalar21>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<pair_low0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<pair_low0_6>, w<odd_sum_1_9>, x<scalar21>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar20>, w<pair_high0_6>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<pair_high0_6>, w<sum_1_4>, x<scalar21>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w11, w<sum_1_3>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w11, w<odd_sum_1_7>, x<scalar21>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar20>, w<resident_hi0_7>, w<resident_hi1_2>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<resident_hi0_7>, w<sum_1_3>, x<scalar21>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w9, w16, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w9, w<resident_hi1_2>, x<scalar21>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar20>, w<resident_hi0_8>, w<resident_hi1_1>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<resident_hi0_8>, w16, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1632]
    umov x4, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1640]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1648]
    umov x4, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1656]
slothy_zone53_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone54_begin:
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smull2 v<diag22>.2d, v11.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar22>, w<pair_high0_2>, w<resident_hi1_8>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<pair_low0_3>, w13, x<scalar22>
    smull2 v<diag23>.2d, v21.4s, v8.4s
    smull x<scalar23>, w<pair_low0_3>, w<resident_hi1_8>
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar22>, w<pair_high0_3>, w<resident_hi1_7>, x<scalar22>
    smlal v<diag23>.2d, v21.2s, v8.2s
    smaddl x<scalar23>, w<pair_high0_3>, w13, x<scalar23>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<pair_low0_4>, w15, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<pair_low0_4>, w<resident_hi1_7>, x<scalar23>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar22>, w<pair_high0_4>, w<resident_hi1_6>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<pair_high0_4>, w15, x<scalar23>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<pair_low0_5>, w17, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<pair_low0_5>, w<resident_hi1_6>, x<scalar23>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<pair_high0_5>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<pair_high0_5>, w17, x<scalar23>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<pair_low0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<pair_low0_6>, w<odd_sum_1_11>, x<scalar23>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<pair_high0_6>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<pair_high0_6>, w<sum_1_5>, x<scalar23>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w11, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w11, w<odd_sum_1_9>, x<scalar23>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar22>, w<resident_hi0_7>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<resident_hi0_7>, w<sum_1_4>, x<scalar23>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w9, w<sum_1_3>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w9, w<odd_sum_1_7>, x<scalar23>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar22>, w<resident_hi0_8>, w<resident_hi1_2>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<resident_hi0_8>, w<sum_1_3>, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1664]
    umov x4, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1672]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1680]
    umov x4, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1688]
slothy_zone54_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone55_begin:
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smull2 v<diag24>.2d, v12.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar24>, w<pair_high0_3>, w<resident_hi1_8>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<pair_low0_4>, w13, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<pair_low0_4>, w<resident_hi1_8>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar24>, w<pair_high0_4>, w<resident_hi1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<pair_high0_4>, w13, x<scalar25>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<pair_low0_5>, w15, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<pair_low0_5>, w<resident_hi1_7>, x<scalar25>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar24>, w<pair_high0_5>, w<resident_hi1_6>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<pair_high0_5>, w15, x<scalar25>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<pair_low0_6>, w17, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<pair_low0_6>, w<resident_hi1_6>, x<scalar25>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<pair_high0_6>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<pair_high0_6>, w17, x<scalar25>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w11, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w11, w<odd_sum_1_11>, x<scalar25>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<resident_hi0_7>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<resident_hi0_7>, w<sum_1_5>, x<scalar25>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w9, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w9, w<odd_sum_1_9>, x<scalar25>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar24>, w<resident_hi0_8>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<resident_hi0_8>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1696]
    umov x4, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1704]
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1712]
    umov x4, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1720]
slothy_zone55_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone56_begin:
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    smull2 v<diag26>.2d, v13.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar26>, w<pair_high0_4>, w<resident_hi1_8>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<pair_low0_5>, w13, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<pair_low0_5>, w<resident_hi1_8>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar26>, w<pair_high0_5>, w<resident_hi1_7>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<pair_high0_5>, w13, x<scalar27>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<pair_low0_6>, w15, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<pair_low0_6>, w<resident_hi1_7>, x<scalar27>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar26>, w<pair_high0_6>, w<resident_hi1_6>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<pair_high0_6>, w15, x<scalar27>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w11, w17, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w11, w<resident_hi1_6>, x<scalar27>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<resident_hi0_7>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<resident_hi0_7>, w17, x<scalar27>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w9, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w9, w<odd_sum_1_11>, x<scalar27>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<resident_hi0_8>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<resident_hi0_8>, w<sum_1_5>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1728]
    umov x4, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1736]
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1744]
    umov x4, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1752]
slothy_zone56_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone57_begin:
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    smull2 v<diag28>.2d, v14.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar28>, w<pair_high0_5>, w<resident_hi1_8>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<pair_low0_6>, w13, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<pair_low0_6>, w<resident_hi1_8>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar28>, w<pair_high0_6>, w<resident_hi1_7>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<pair_high0_6>, w13, x<scalar29>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w11, w15, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w11, w<resident_hi1_7>, x<scalar29>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar28>, w<resident_hi0_7>, w<resident_hi1_6>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<resident_hi0_7>, w15, x<scalar29>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w9, w17, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w9, w<resident_hi1_6>, x<scalar29>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<resident_hi0_8>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<resident_hi0_8>, w17, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1760]
    umov x4, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1768]
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1776]
    umov x4, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1784]
slothy_zone57_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone58_begin:
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    smull2 v<diag30>.2d, v15.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar30>, w<pair_high0_6>, w<resident_hi1_8>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w11, w13, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w11, w<resident_hi1_8>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar30>, w<resident_hi0_7>, w<resident_hi1_7>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<resident_hi0_7>, w13, x<scalar31>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w9, w15, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w9, w<resident_hi1_7>, x<scalar31>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar30>, w<resident_hi0_8>, w<resident_hi1_6>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<resident_hi0_8>, w15, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1792]
    umov x4, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1800]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1808]
    umov x4, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1816]
slothy_zone58_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone59_begin:
    lsr x<resident_hi0_7>, x11, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar32>, w<resident_hi0_7>, w<resident_hi1_8>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w9, w13, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w9, w<resident_hi1_8>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar32>, w<resident_hi0_8>, w<resident_hi1_7>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<resident_hi0_8>, w13, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1824]
    umov x4, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1832]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1840]
    umov x4, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1848]
slothy_zone59_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone60_begin:
    lsr x<resident_hi0_8>, x9, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar34>, w<resident_hi0_8>, w<resident_hi1_8>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x4
    str x<even>, [x3, #1856]
    umov x4, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x4
    str x<odd>, [x3, #1864]
slothy_zone60_end:

    // Consume the last delayed odd diagonal.
slothy_zone61_begin:
    str x4, [x3, #1872]
slothy_zone61_end:

    // Use the upper array for the signed digit differences.
slothy_zone62_begin:
    ldr q<lo>, [x3, #160]
    ldr q<hi>, [x3, #304]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #304]
    ldr q<lo>, [x3, #176]
    ldr q<hi>, [x3, #320]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #320]
    ldr q<lo>, [x3, #192]
    ldr q<hi>, [x3, #336]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #336]
    ldr q<lo>, [x3, #208]
    ldr q<hi>, [x3, #352]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #352]
    ldr q<lo>, [x3, #224]
    ldr q<hi>, [x3, #368]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #368]
    ldr q<lo>, [x3, #240]
    ldr q<hi>, [x3, #384]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #384]
    ldr q<lo>, [x3, #256]
    ldr q<hi>, [x3, #400]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #400]
    ldr q<lo>, [x3, #272]
    ldr q<hi>, [x3, #416]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #416]
    ldr q<lo>, [x3, #288]
    ldr q<hi>, [x3, #432]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #432]
slothy_zone62_end:

    // Use the upper array for the signed digit differences.
slothy_zone63_begin:
    ldr q<lo>, [x3, #448]
    ldr q<hi>, [x3, #592]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #592]
    ldr q<lo>, [x3, #464]
    ldr q<hi>, [x3, #608]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #608]
    ldr q<lo>, [x3, #480]
    ldr q<hi>, [x3, #624]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #624]
    ldr q<lo>, [x3, #496]
    ldr q<hi>, [x3, #640]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #640]
    ldr q<lo>, [x3, #512]
    ldr q<hi>, [x3, #656]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #656]
    ldr q<lo>, [x3, #528]
    ldr q<hi>, [x3, #672]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #672]
    ldr q<lo>, [x3, #544]
    ldr q<hi>, [x3, #688]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #688]
    ldr q<lo>, [x3, #560]
    ldr q<hi>, [x3, #704]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #704]
    ldr q<lo>, [x3, #576]
    ldr q<hi>, [x3, #720]
    sub v<difference>.4s, v<hi>.4s, v<lo>.4s
    str q<difference>, [x3, #720]
slothy_zone63_end:

    // Cache the right operand's coefficient groups.
slothy_zone64_begin:
    ldr q0, [x3, #592]
    ldr q1, [x3, #608]
    ldr q2, [x3, #624]
    ldr q3, [x3, #640]
    ldr q4, [x3, #656]
    ldr q5, [x3, #672]
    ldr q6, [x3, #688]
    ldr q7, [x3, #704]
    ldr q8, [x3, #720]
slothy_zone64_end:

    // Initialize the integer carry and output word packers.
slothy_zone65_begin:
    mov x4, #0
    mov x5, #0
    mov x6, #0
slothy_zone65_end:

    // Prepare the two regions' shared diagonal overlap.
slothy_zone66_begin:
    ldr x<lo>, [x3, #1024]
    ldr x<hi>, [x3, #1312]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1024]
    ldr x<lo>, [x3, #1032]
    ldr x<hi>, [x3, #1320]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1032]
    ldr x<lo>, [x3, #1040]
    ldr x<hi>, [x3, #1328]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1040]
    ldr x<lo>, [x3, #1048]
    ldr x<hi>, [x3, #1336]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1048]
    ldr x<lo>, [x3, #1056]
    ldr x<hi>, [x3, #1344]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1056]
    ldr x<lo>, [x3, #1064]
    ldr x<hi>, [x3, #1352]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1064]
    ldr x<lo>, [x3, #1072]
    ldr x<hi>, [x3, #1360]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1072]
    ldr x<lo>, [x3, #1080]
    ldr x<hi>, [x3, #1368]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1080]
slothy_zone66_end:

    // Prepare the two regions' shared diagonal overlap.
slothy_zone67_begin:
    ldr x<lo>, [x3, #1088]
    ldr x<hi>, [x3, #1376]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1088]
    ldr x<lo>, [x3, #1096]
    ldr x<hi>, [x3, #1384]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1096]
    ldr x<lo>, [x3, #1104]
    ldr x<hi>, [x3, #1392]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1104]
    ldr x<lo>, [x3, #1112]
    ldr x<hi>, [x3, #1400]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1112]
    ldr x<lo>, [x3, #1120]
    ldr x<hi>, [x3, #1408]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1120]
    ldr x<lo>, [x3, #1128]
    ldr x<hi>, [x3, #1416]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1128]
    ldr x<lo>, [x3, #1136]
    ldr x<hi>, [x3, #1424]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1136]
    ldr x<lo>, [x3, #1144]
    ldr x<hi>, [x3, #1432]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1144]
slothy_zone67_end:

    // Prepare the two regions' shared diagonal overlap.
slothy_zone68_begin:
    ldr x<lo>, [x3, #1152]
    ldr x<hi>, [x3, #1440]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1152]
    ldr x<lo>, [x3, #1160]
    ldr x<hi>, [x3, #1448]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1160]
    ldr x<lo>, [x3, #1168]
    ldr x<hi>, [x3, #1456]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1168]
    ldr x<lo>, [x3, #1176]
    ldr x<hi>, [x3, #1464]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1176]
    ldr x<lo>, [x3, #1184]
    ldr x<hi>, [x3, #1472]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1184]
    ldr x<lo>, [x3, #1192]
    ldr x<hi>, [x3, #1480]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1192]
    ldr x<lo>, [x3, #1200]
    ldr x<hi>, [x3, #1488]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1200]
    ldr x<lo>, [x3, #1208]
    ldr x<hi>, [x3, #1496]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1208]
slothy_zone68_end:

    // Prepare the two regions' shared diagonal overlap.
slothy_zone69_begin:
    ldr x<lo>, [x3, #1216]
    ldr x<hi>, [x3, #1504]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1216]
    ldr x<lo>, [x3, #1224]
    ldr x<hi>, [x3, #1512]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1224]
    ldr x<lo>, [x3, #1232]
    ldr x<hi>, [x3, #1520]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1232]
    ldr x<lo>, [x3, #1240]
    ldr x<hi>, [x3, #1528]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1240]
    ldr x<lo>, [x3, #1248]
    ldr x<hi>, [x3, #1536]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1248]
    ldr x<lo>, [x3, #1256]
    ldr x<hi>, [x3, #1544]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1256]
    ldr x<lo>, [x3, #1264]
    ldr x<hi>, [x3, #1552]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1264]
    ldr x<lo>, [x3, #1272]
    ldr x<hi>, [x3, #1560]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1272]
slothy_zone69_end:

    // Prepare the two regions' shared diagonal overlap.
slothy_zone70_begin:
    ldr x<lo>, [x3, #1280]
    ldr x<hi>, [x3, #1568]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1280]
    ldr x<lo>, [x3, #1288]
    ldr x<hi>, [x3, #1576]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1288]
    ldr x<lo>, [x3, #1296]
    ldr x<hi>, [x3, #1584]
    add x<sum>, x<lo>, x<hi>
    str x<sum>, [x3, #1296]
    ldr x<sum>, [x3, #1592]
    str x<sum>, [x3, #1304]
slothy_zone70_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone71_begin:
    ldr x<coefficient>, [x3, #736]
    mov x5, x<coefficient>
    asr x6, x<coefficient>, #63
    ldr x<coefficient>, [x3, #744]
    asr x<part_hi>, x<coefficient>, #35
    adds x5, x5, x<coefficient>, lsl #29
    adc x6, x6, x<part_hi>
    ldr x<coefficient>, [x3, #752]
    asr x<part_hi>, x<coefficient>, #6
    adds x5, x5, x<coefficient>, lsl #58
    adc x6, x6, x<part_hi>
    mov x4, x6
    str x5, [x0, #0]
    ldr x<coefficient>, [x3, #760]
    lsl x5, x<coefficient>, #23
    asr x6, x<coefficient>, #41
    ldr x<coefficient>, [x3, #768]
    asr x<part_hi>, x<coefficient>, #12
    adds x5, x5, x<coefficient>, lsl #52
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #8]
    ldr x<coefficient>, [x3, #776]
    lsl x5, x<coefficient>, #17
    asr x6, x<coefficient>, #47
    ldr x<coefficient>, [x3, #784]
    asr x<part_hi>, x<coefficient>, #18
    adds x5, x5, x<coefficient>, lsl #46
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #16]
    ldr x<coefficient>, [x3, #792]
    lsl x5, x<coefficient>, #11
    asr x6, x<coefficient>, #53
slothy_zone71_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone72_begin:
    ldr x<coefficient>, [x3, #800]
    asr x<part_hi>, x<coefficient>, #24
    adds x5, x5, x<coefficient>, lsl #40
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #24]
    ldr x<coefficient>, [x3, #808]
    lsl x5, x<coefficient>, #5
    asr x6, x<coefficient>, #59
    ldr x<coefficient>, [x3, #816]
    asr x<part_hi>, x<coefficient>, #30
    adds x5, x5, x<coefficient>, lsl #34
    adc x6, x6, x<part_hi>
    ldr x<coefficient>, [x3, #824]
    asr x<part_hi>, x<coefficient>, #1
    adds x5, x5, x<coefficient>, lsl #63
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #32]
    ldr x<coefficient>, [x3, #832]
    lsl x5, x<coefficient>, #28
    asr x6, x<coefficient>, #36
    ldr x<coefficient>, [x3, #840]
    asr x<part_hi>, x<coefficient>, #7
    adds x5, x5, x<coefficient>, lsl #57
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #40]
    ldr x<coefficient>, [x3, #848]
    lsl x5, x<coefficient>, #22
    asr x6, x<coefficient>, #42
    ldr x<coefficient>, [x3, #856]
    asr x<part_hi>, x<coefficient>, #13
    adds x5, x5, x<coefficient>, lsl #51
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #48]
slothy_zone72_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone73_begin:
    ldr x<coefficient>, [x3, #864]
    lsl x5, x<coefficient>, #16
    asr x6, x<coefficient>, #48
    ldr x<coefficient>, [x3, #872]
    asr x<part_hi>, x<coefficient>, #19
    adds x5, x5, x<coefficient>, lsl #45
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #56]
    ldr x<coefficient>, [x3, #880]
    lsl x5, x<coefficient>, #10
    asr x6, x<coefficient>, #54
    ldr x<coefficient>, [x3, #888]
    asr x<part_hi>, x<coefficient>, #25
    adds x5, x5, x<coefficient>, lsl #39
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #64]
    ldr x<coefficient>, [x3, #896]
    lsl x5, x<coefficient>, #4
    asr x6, x<coefficient>, #60
    ldr x<coefficient>, [x3, #904]
    asr x<part_hi>, x<coefficient>, #31
    adds x5, x5, x<coefficient>, lsl #33
    adc x6, x6, x<part_hi>
    ldr x<coefficient>, [x3, #912]
    asr x<part_hi>, x<coefficient>, #2
    adds x5, x5, x<coefficient>, lsl #62
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #72]
    ldr x<coefficient>, [x3, #920]
    lsl x5, x<coefficient>, #27
    asr x6, x<coefficient>, #37
slothy_zone73_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone74_begin:
    ldr x<coefficient>, [x3, #928]
    asr x<part_hi>, x<coefficient>, #8
    adds x5, x5, x<coefficient>, lsl #56
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #80]
    ldr x<coefficient>, [x3, #936]
    lsl x5, x<coefficient>, #21
    asr x6, x<coefficient>, #43
    ldr x<coefficient>, [x3, #944]
    asr x<part_hi>, x<coefficient>, #14
    adds x5, x5, x<coefficient>, lsl #50
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #88]
    ldr x<coefficient>, [x3, #952]
    lsl x5, x<coefficient>, #15
    asr x6, x<coefficient>, #49
    ldr x<coefficient>, [x3, #960]
    asr x<part_hi>, x<coefficient>, #20
    adds x5, x5, x<coefficient>, lsl #44
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #96]
    ldr x<coefficient>, [x3, #968]
    lsl x5, x<coefficient>, #9
    asr x6, x<coefficient>, #55
    ldr x<coefficient>, [x3, #976]
    asr x<part_hi>, x<coefficient>, #26
    adds x5, x5, x<coefficient>, lsl #38
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #104]
    ldr x<coefficient>, [x3, #984]
    lsl x5, x<coefficient>, #3
    asr x6, x<coefficient>, #61
slothy_zone74_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone75_begin:
    ldr x<coefficient>, [x3, #992]
    asr x<part_hi>, x<coefficient>, #32
    adds x5, x5, x<coefficient>, lsl #32
    adc x6, x6, x<part_hi>
    ldr x<coefficient>, [x3, #1000]
    asr x<part_hi>, x<coefficient>, #3
    adds x5, x5, x<coefficient>, lsl #61
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #112]
    ldr x<coefficient>, [x3, #1008]
    lsl x5, x<coefficient>, #26
    asr x6, x<coefficient>, #38
    ldr x<coefficient>, [x3, #1016]
    asr x<part_hi>, x<coefficient>, #9
    adds x5, x5, x<coefficient>, lsl #55
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #120]
slothy_zone75_end:

    // Prepare paired parity sums for both convolution operands.
slothy_zone76_begin:
    ldr q9, [x3, #304]
    addp v<sums>.4s, v9.4s, v0.4s
    umov x8, v<sums>.d[0]
    umov x12, v<sums>.d[1]
    ldr q10, [x3, #320]
    addp v<sums>.4s, v10.4s, v1.4s
    umov x10, v<sums>.d[0]
    umov x14, v<sums>.d[1]
    ldr q11, [x3, #336]
    addp v<sums>.4s, v11.4s, v2.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #16]
    umov x16, v<sums>.d[1]
    ldr q12, [x3, #352]
    addp v<sums>.4s, v12.4s, v3.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #24]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #104]
    ldr q13, [x3, #368]
    addp v<sums>.4s, v13.4s, v4.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #32]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #112]
    ldr q14, [x3, #384]
    addp v<sums>.4s, v14.4s, v5.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #40]
    umov x<store_pair>, v<sums>.d[1]
    str x<store_pair>, [x3, #120]
    ldr q15, [x3, #400]
    addp v<sums>.4s, v15.4s, v6.4s
    umov x<store_pair>, v<sums>.d[0]
    str x<store_pair>, [x3, #48]
    umov x17, v<sums>.d[1]
    ldr q16, [x3, #416]
    addp v<sums>.4s, v16.4s, v7.4s
    umov x11, v<sums>.d[0]
    umov x15, v<sums>.d[1]
    ldr q17, [x3, #432]
    addp v<sums>.4s, v17.4s, v8.4s
    umov x9, v<sums>.d[0]
    umov x13, v<sums>.d[1]
    ext v18.16b, v9.16b, v9.16b, #8
    ext v19.16b, v10.16b, v10.16b, #8
    ext v20.16b, v11.16b, v11.16b, #8
    ext v21.16b, v12.16b, v12.16b, #8
    mov x7, #0
slothy_zone76_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone77_begin:
    smull v<diag0>.2d, v9.2s, v0.2s
    smull x<scalar0>, w8, w12
    smull2 v<diag1>.2d, v18.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smull x<scalar1>, w8, w<resident_hi1_0>
    lsr x<resident_hi0_0>, x8, #32
    smlal v<diag1>.2d, v18.2s, v0.2s
    smaddl x<scalar1>, w<resident_hi0_0>, w12, x<scalar1>
    umov x<low>, v<diag0>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #736]
    ldr x<term>, [x3, #1024]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #20
    asr x6, x<coefficient>, #44
    umov x7, v<diag0>.d[1]
    sub x<odd>, x<scalar0>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #744]
    ldr x<term>, [x3, #1032]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #15
    adds x5, x5, x<coefficient>, lsl #49
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #128]
    umov x<low>, v<diag1>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #752]
    ldr x<term>, [x3, #1040]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #14
    asr x6, x<coefficient>, #50
    umov x7, v<diag1>.d[1]
    sub x<odd>, x<scalar1>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #760]
    ldr x<term>, [x3, #1048]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #21
    adds x5, x5, x<coefficient>, lsl #43
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #136]
slothy_zone77_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone78_begin:
    smull v<diag2>.2d, v9.2s, v1.2s
    smull x<scalar2>, w8, w14
    smull2 v<diag3>.2d, v18.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smull x<scalar3>, w8, w<resident_hi1_1>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag2>.2d, v9.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar2>, w<resident_hi0_0>, w<resident_hi1_0>, x<scalar2>
    smlal v<diag3>.2d, v18.2s, v1.2s
    smaddl x<scalar3>, w<resident_hi0_0>, w14, x<scalar3>
    smlal v<diag2>.2d, v10.2s, v0.2s
    smaddl x<scalar2>, w10, w12, x<scalar2>
    smlal2 v<diag3>.2d, v19.4s, v0.4s
    smaddl x<scalar3>, w10, w<resident_hi1_0>, x<scalar3>
    lsr x<resident_hi0_1>, x10, #32
    smlal v<diag3>.2d, v19.2s, v0.2s
    smaddl x<scalar3>, w<resident_hi0_1>, w12, x<scalar3>
    umov x<low>, v<diag2>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #768]
    ldr x<term>, [x3, #1056]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #8
    asr x6, x<coefficient>, #56
    umov x7, v<diag2>.d[1]
    sub x<odd>, x<scalar2>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #776]
    ldr x<term>, [x3, #1064]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #27
    adds x5, x5, x<coefficient>, lsl #37
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #144]
    umov x<low>, v<diag3>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #784]
    ldr x<term>, [x3, #1072]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #2
    asr x6, x<coefficient>, #62
    umov x7, v<diag3>.d[1]
    sub x<odd>, x<scalar3>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #792]
    ldr x<term>, [x3, #1080]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #33
    adds x5, x5, x<coefficient>, lsl #31
    adc x6, x6, x<part_hi>
slothy_zone78_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone79_begin:
    smull v<diag4>.2d, v9.2s, v2.2s
    smull x<scalar4>, w8, w16
    smull2 v<diag5>.2d, v18.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smull x<scalar5>, w8, w<resident_hi1_2>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag4>.2d, v9.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar4>, w<resident_hi0_0>, w<resident_hi1_1>, x<scalar4>
    smlal v<diag5>.2d, v18.2s, v2.2s
    smaddl x<scalar5>, w<resident_hi0_0>, w16, x<scalar5>
    smlal v<diag4>.2d, v10.2s, v1.2s
    smaddl x<scalar4>, w10, w14, x<scalar4>
    smlal2 v<diag5>.2d, v19.4s, v1.4s
    smaddl x<scalar5>, w10, w<resident_hi1_1>, x<scalar5>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag4>.2d, v10.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar4>, w<resident_hi0_1>, w<resident_hi1_0>, x<scalar4>
    smlal v<diag5>.2d, v19.2s, v1.2s
    smaddl x<scalar5>, w<resident_hi0_1>, w14, x<scalar5>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag4>.2d, v11.2s, v0.2s
    smaddl x<scalar4>, w<pair_low0_2>, w12, x<scalar4>
    smlal2 v<diag5>.2d, v20.4s, v0.4s
    smaddl x<scalar5>, w<pair_low0_2>, w<resident_hi1_0>, x<scalar5>
    smlal v<diag5>.2d, v20.2s, v0.2s
    smaddl x<scalar5>, w<pair_high0_2>, w12, x<scalar5>
    umov x<low>, v<diag4>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #800]
    ldr x<term>, [x3, #1088]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #4
    adds x5, x5, x<coefficient>, lsl #60
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #152]
    umov x7, v<diag4>.d[1]
    sub x<odd>, x<scalar4>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #808]
    ldr x<term>, [x3, #1096]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #25
    asr x6, x<coefficient>, #39
    umov x<low>, v<diag5>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #816]
    ldr x<term>, [x3, #1104]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #10
    adds x5, x5, x<coefficient>, lsl #54
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #160]
    umov x7, v<diag5>.d[1]
    sub x<odd>, x<scalar5>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #824]
    ldr x<term>, [x3, #1112]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #19
    asr x6, x<coefficient>, #45
slothy_zone79_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone80_begin:
    smull v<diag6>.2d, v9.2s, v3.2s
    ldr x<sum_1_3>, [x3, #104]
    smull x<scalar6>, w8, w<sum_1_3>
    smull2 v<diag7>.2d, v18.4s, v3.4s
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smull x<scalar7>, w8, w<odd_sum_1_7>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag6>.2d, v9.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar6>, w<resident_hi0_0>, w<resident_hi1_2>, x<scalar6>
    smlal v<diag7>.2d, v18.2s, v3.2s
    smaddl x<scalar7>, w<resident_hi0_0>, w<sum_1_3>, x<scalar7>
    smlal v<diag6>.2d, v10.2s, v2.2s
    smaddl x<scalar6>, w10, w16, x<scalar6>
    smlal2 v<diag7>.2d, v19.4s, v2.4s
    smaddl x<scalar7>, w10, w<resident_hi1_2>, x<scalar7>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag6>.2d, v10.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar6>, w<resident_hi0_1>, w<resident_hi1_1>, x<scalar6>
    smlal v<diag7>.2d, v19.2s, v2.2s
    smaddl x<scalar7>, w<resident_hi0_1>, w16, x<scalar7>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag6>.2d, v11.2s, v1.2s
    smaddl x<scalar6>, w<pair_low0_2>, w14, x<scalar6>
    smlal2 v<diag7>.2d, v20.4s, v1.4s
    smaddl x<scalar7>, w<pair_low0_2>, w<resident_hi1_1>, x<scalar7>
    smlal2 v<diag6>.2d, v11.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar6>, w<pair_high0_2>, w<resident_hi1_0>, x<scalar6>
    smlal v<diag7>.2d, v20.2s, v1.2s
    smaddl x<scalar7>, w<pair_high0_2>, w14, x<scalar7>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag6>.2d, v12.2s, v0.2s
    smaddl x<scalar6>, w<pair_low0_3>, w12, x<scalar6>
    smlal2 v<diag7>.2d, v21.4s, v0.4s
    smaddl x<scalar7>, w<pair_low0_3>, w<resident_hi1_0>, x<scalar7>
    smlal v<diag7>.2d, v21.2s, v0.2s
    smaddl x<scalar7>, w<pair_high0_3>, w12, x<scalar7>
    umov x<low>, v<diag6>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #832]
    ldr x<term>, [x3, #1120]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #16
    adds x5, x5, x<coefficient>, lsl #48
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #168]
    umov x7, v<diag6>.d[1]
    sub x<odd>, x<scalar6>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #840]
    ldr x<term>, [x3, #1128]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #13
    asr x6, x<coefficient>, #51
    umov x<low>, v<diag7>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #848]
    ldr x<term>, [x3, #1136]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #22
    adds x5, x5, x<coefficient>, lsl #42
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #176]
    umov x7, v<diag7>.d[1]
    sub x<odd>, x<scalar7>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #856]
    ldr x<term>, [x3, #1144]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #7
    asr x6, x<coefficient>, #57
slothy_zone80_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone81_begin:
    smull v<diag8>.2d, v9.2s, v4.2s
    ldr x<sum_1_4>, [x3, #112]
    smull x<scalar8>, w8, w<sum_1_4>
    smull2 v<diag9>.2d, v18.4s, v4.4s
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smull x<scalar9>, w8, w<odd_sum_1_9>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag8>.2d, v9.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar8>, w<resident_hi0_0>, w<odd_sum_1_7>, x<scalar8>
    smlal v<diag9>.2d, v18.2s, v4.2s
    smaddl x<scalar9>, w<resident_hi0_0>, w<sum_1_4>, x<scalar9>
    smlal v<diag8>.2d, v10.2s, v3.2s
    smaddl x<scalar8>, w10, w<sum_1_3>, x<scalar8>
    smlal2 v<diag9>.2d, v19.4s, v3.4s
    smaddl x<scalar9>, w10, w<odd_sum_1_7>, x<scalar9>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag8>.2d, v10.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar8>, w<resident_hi0_1>, w<resident_hi1_2>, x<scalar8>
    smlal v<diag9>.2d, v19.2s, v3.2s
    smaddl x<scalar9>, w<resident_hi0_1>, w<sum_1_3>, x<scalar9>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag8>.2d, v11.2s, v2.2s
    smaddl x<scalar8>, w<pair_low0_2>, w16, x<scalar8>
    smlal2 v<diag9>.2d, v20.4s, v2.4s
    smaddl x<scalar9>, w<pair_low0_2>, w<resident_hi1_2>, x<scalar9>
    smlal2 v<diag8>.2d, v11.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar8>, w<pair_high0_2>, w<resident_hi1_1>, x<scalar8>
    smlal v<diag9>.2d, v20.2s, v2.2s
    smaddl x<scalar9>, w<pair_high0_2>, w16, x<scalar9>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag8>.2d, v12.2s, v1.2s
    smaddl x<scalar8>, w<pair_low0_3>, w14, x<scalar8>
    smlal2 v<diag9>.2d, v21.4s, v1.4s
    smaddl x<scalar9>, w<pair_low0_3>, w<resident_hi1_1>, x<scalar9>
    smlal2 v<diag8>.2d, v12.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar8>, w<pair_high0_3>, w<resident_hi1_0>, x<scalar8>
    smlal v<diag9>.2d, v21.2s, v1.2s
    smaddl x<scalar9>, w<pair_high0_3>, w14, x<scalar9>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag8>.2d, v13.2s, v0.2s
    smaddl x<scalar8>, w<pair_low0_4>, w12, x<scalar8>
    smlal2 v<diag9>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar9>, w<pair_low0_4>, w<resident_hi1_0>, x<scalar9>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag9>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar9>, w<pair_high0_4>, w12, x<scalar9>
    umov x<low>, v<diag8>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #864]
    ldr x<term>, [x3, #1152]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #28
    adds x5, x5, x<coefficient>, lsl #36
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #184]
    umov x7, v<diag8>.d[1]
    sub x<odd>, x<scalar8>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #872]
    ldr x<term>, [x3, #1160]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #1
    asr x6, x<coefficient>, #63
    umov x<low>, v<diag9>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #880]
    ldr x<term>, [x3, #1168]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #34
    adds x5, x5, x<coefficient>, lsl #30
    adc x6, x6, x<part_hi>
    umov x7, v<diag9>.d[1]
    sub x<odd>, x<scalar9>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #888]
    ldr x<term>, [x3, #1176]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #5
    adds x5, x5, x<coefficient>, lsl #59
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #192]
slothy_zone81_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone82_begin:
    smull v<diag10>.2d, v9.2s, v5.2s
    ldr x<sum_1_5>, [x3, #120]
    smull x<scalar10>, w8, w<sum_1_5>
    smull2 v<diag11>.2d, v18.4s, v5.4s
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smull x<scalar11>, w8, w<odd_sum_1_11>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag10>.2d, v9.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar10>, w<resident_hi0_0>, w<odd_sum_1_9>, x<scalar10>
    smlal v<diag11>.2d, v18.2s, v5.2s
    smaddl x<scalar11>, w<resident_hi0_0>, w<sum_1_5>, x<scalar11>
    smlal v<diag10>.2d, v10.2s, v4.2s
    smaddl x<scalar10>, w10, w<sum_1_4>, x<scalar10>
    smlal2 v<diag11>.2d, v19.4s, v4.4s
    smaddl x<scalar11>, w10, w<odd_sum_1_9>, x<scalar11>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag10>.2d, v10.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar10>, w<resident_hi0_1>, w<odd_sum_1_7>, x<scalar10>
    smlal v<diag11>.2d, v19.2s, v4.2s
    smaddl x<scalar11>, w<resident_hi0_1>, w<sum_1_4>, x<scalar11>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag10>.2d, v11.2s, v3.2s
    smaddl x<scalar10>, w<pair_low0_2>, w<sum_1_3>, x<scalar10>
    smlal2 v<diag11>.2d, v20.4s, v3.4s
    smaddl x<scalar11>, w<pair_low0_2>, w<odd_sum_1_7>, x<scalar11>
    smlal2 v<diag10>.2d, v11.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar10>, w<pair_high0_2>, w<resident_hi1_2>, x<scalar10>
    smlal v<diag11>.2d, v20.2s, v3.2s
    smaddl x<scalar11>, w<pair_high0_2>, w<sum_1_3>, x<scalar11>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag10>.2d, v12.2s, v2.2s
    smaddl x<scalar10>, w<pair_low0_3>, w16, x<scalar10>
    smlal2 v<diag11>.2d, v21.4s, v2.4s
    smaddl x<scalar11>, w<pair_low0_3>, w<resident_hi1_2>, x<scalar11>
    smlal2 v<diag10>.2d, v12.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar10>, w<pair_high0_3>, w<resident_hi1_1>, x<scalar10>
    smlal v<diag11>.2d, v21.2s, v2.2s
    smaddl x<scalar11>, w<pair_high0_3>, w16, x<scalar11>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag10>.2d, v13.2s, v1.2s
    smaddl x<scalar10>, w<pair_low0_4>, w14, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar11>, w<pair_low0_4>, w<resident_hi1_1>, x<scalar11>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag10>.2d, v13.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar10>, w<pair_high0_4>, w<resident_hi1_0>, x<scalar10>
    smlal v<diag11>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar11>, w<pair_high0_4>, w14, x<scalar11>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag10>.2d, v14.2s, v0.2s
    smaddl x<scalar10>, w<pair_low0_5>, w12, x<scalar10>
    smlal2 v<diag11>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar11>, w<pair_low0_5>, w<resident_hi1_0>, x<scalar11>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag11>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar11>, w<pair_high0_5>, w12, x<scalar11>
    umov x<low>, v<diag10>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #896]
    ldr x<term>, [x3, #1184]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #24
    asr x6, x<coefficient>, #40
    umov x7, v<diag10>.d[1]
    sub x<odd>, x<scalar10>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #904]
    ldr x<term>, [x3, #1192]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #11
    adds x5, x5, x<coefficient>, lsl #53
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #200]
    umov x<low>, v<diag11>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #912]
    ldr x<term>, [x3, #1200]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #18
    asr x6, x<coefficient>, #46
    umov x7, v<diag11>.d[1]
    sub x<odd>, x<scalar11>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #920]
    ldr x<term>, [x3, #1208]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #17
    adds x5, x5, x<coefficient>, lsl #47
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #208]
slothy_zone82_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone83_begin:
    smull v<diag12>.2d, v9.2s, v6.2s
    smull x<scalar12>, w8, w17
    smull2 v<diag13>.2d, v18.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smull x<scalar13>, w8, w<resident_hi1_6>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag12>.2d, v9.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar12>, w<resident_hi0_0>, w<odd_sum_1_11>, x<scalar12>
    smlal v<diag13>.2d, v18.2s, v6.2s
    smaddl x<scalar13>, w<resident_hi0_0>, w17, x<scalar13>
    smlal v<diag12>.2d, v10.2s, v5.2s
    smaddl x<scalar12>, w10, w<sum_1_5>, x<scalar12>
    smlal2 v<diag13>.2d, v19.4s, v5.4s
    smaddl x<scalar13>, w10, w<odd_sum_1_11>, x<scalar13>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag12>.2d, v10.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar12>, w<resident_hi0_1>, w<odd_sum_1_9>, x<scalar12>
    smlal v<diag13>.2d, v19.2s, v5.2s
    smaddl x<scalar13>, w<resident_hi0_1>, w<sum_1_5>, x<scalar13>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag12>.2d, v11.2s, v4.2s
    smaddl x<scalar12>, w<pair_low0_2>, w<sum_1_4>, x<scalar12>
    smlal2 v<diag13>.2d, v20.4s, v4.4s
    smaddl x<scalar13>, w<pair_low0_2>, w<odd_sum_1_9>, x<scalar13>
    smlal2 v<diag12>.2d, v11.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar12>, w<pair_high0_2>, w<odd_sum_1_7>, x<scalar12>
    smlal v<diag13>.2d, v20.2s, v4.2s
    smaddl x<scalar13>, w<pair_high0_2>, w<sum_1_4>, x<scalar13>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag12>.2d, v12.2s, v3.2s
    smaddl x<scalar12>, w<pair_low0_3>, w<sum_1_3>, x<scalar12>
    smlal2 v<diag13>.2d, v21.4s, v3.4s
    smaddl x<scalar13>, w<pair_low0_3>, w<odd_sum_1_7>, x<scalar13>
    smlal2 v<diag12>.2d, v12.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar12>, w<pair_high0_3>, w<resident_hi1_2>, x<scalar12>
    smlal v<diag13>.2d, v21.2s, v3.2s
    smaddl x<scalar13>, w<pair_high0_3>, w<sum_1_3>, x<scalar13>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag12>.2d, v13.2s, v2.2s
    smaddl x<scalar12>, w<pair_low0_4>, w16, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar13>, w<pair_low0_4>, w<resident_hi1_2>, x<scalar13>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag12>.2d, v13.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar12>, w<pair_high0_4>, w<resident_hi1_1>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar13>, w<pair_high0_4>, w16, x<scalar13>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag12>.2d, v14.2s, v1.2s
    smaddl x<scalar12>, w<pair_low0_5>, w14, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar13>, w<pair_low0_5>, w<resident_hi1_1>, x<scalar13>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag12>.2d, v14.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar12>, w<pair_high0_5>, w<resident_hi1_0>, x<scalar12>
    smlal v<diag13>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar13>, w<pair_high0_5>, w14, x<scalar13>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag12>.2d, v15.2s, v0.2s
    smaddl x<scalar12>, w<pair_low0_6>, w12, x<scalar12>
    smlal2 v<diag13>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar13>, w<pair_low0_6>, w<resident_hi1_0>, x<scalar13>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag13>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar13>, w<pair_high0_6>, w12, x<scalar13>
    umov x<low>, v<diag12>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #928]
    ldr x<term>, [x3, #1216]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #12
    asr x6, x<coefficient>, #52
    umov x7, v<diag12>.d[1]
    sub x<odd>, x<scalar12>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #936]
    ldr x<term>, [x3, #1224]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #23
    adds x5, x5, x<coefficient>, lsl #41
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #216]
    umov x<low>, v<diag13>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #944]
    ldr x<term>, [x3, #1232]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #6
    asr x6, x<coefficient>, #58
    umov x7, v<diag13>.d[1]
    sub x<odd>, x<scalar13>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #952]
    ldr x<term>, [x3, #1240]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #29
    adds x5, x5, x<coefficient>, lsl #35
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #224]
slothy_zone83_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone84_begin:
    smull v<diag14>.2d, v9.2s, v7.2s
    smull x<scalar14>, w8, w15
    smull2 v<diag15>.2d, v18.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smull x<scalar15>, w8, w<resident_hi1_7>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag14>.2d, v9.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar14>, w<resident_hi0_0>, w<resident_hi1_6>, x<scalar14>
    smlal v<diag15>.2d, v18.2s, v7.2s
    smaddl x<scalar15>, w<resident_hi0_0>, w15, x<scalar15>
    smlal v<diag14>.2d, v10.2s, v6.2s
    smaddl x<scalar14>, w10, w17, x<scalar14>
    smlal2 v<diag15>.2d, v19.4s, v6.4s
    smaddl x<scalar15>, w10, w<resident_hi1_6>, x<scalar15>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag14>.2d, v10.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar14>, w<resident_hi0_1>, w<odd_sum_1_11>, x<scalar14>
    smlal v<diag15>.2d, v19.2s, v6.2s
    smaddl x<scalar15>, w<resident_hi0_1>, w17, x<scalar15>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag14>.2d, v11.2s, v5.2s
    smaddl x<scalar14>, w<pair_low0_2>, w<sum_1_5>, x<scalar14>
    smlal2 v<diag15>.2d, v20.4s, v5.4s
    smaddl x<scalar15>, w<pair_low0_2>, w<odd_sum_1_11>, x<scalar15>
    smlal2 v<diag14>.2d, v11.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar14>, w<pair_high0_2>, w<odd_sum_1_9>, x<scalar14>
    smlal v<diag15>.2d, v20.2s, v5.2s
    smaddl x<scalar15>, w<pair_high0_2>, w<sum_1_5>, x<scalar15>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag14>.2d, v12.2s, v4.2s
    smaddl x<scalar14>, w<pair_low0_3>, w<sum_1_4>, x<scalar14>
    smlal2 v<diag15>.2d, v21.4s, v4.4s
    smaddl x<scalar15>, w<pair_low0_3>, w<odd_sum_1_9>, x<scalar15>
    smlal2 v<diag14>.2d, v12.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar14>, w<pair_high0_3>, w<odd_sum_1_7>, x<scalar14>
    smlal v<diag15>.2d, v21.2s, v4.2s
    smaddl x<scalar15>, w<pair_high0_3>, w<sum_1_4>, x<scalar15>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag14>.2d, v13.2s, v3.2s
    smaddl x<scalar14>, w<pair_low0_4>, w<sum_1_3>, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar15>, w<pair_low0_4>, w<odd_sum_1_7>, x<scalar15>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag14>.2d, v13.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar14>, w<pair_high0_4>, w<resident_hi1_2>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar15>, w<pair_high0_4>, w<sum_1_3>, x<scalar15>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag14>.2d, v14.2s, v2.2s
    smaddl x<scalar14>, w<pair_low0_5>, w16, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar15>, w<pair_low0_5>, w<resident_hi1_2>, x<scalar15>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag14>.2d, v14.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar14>, w<pair_high0_5>, w<resident_hi1_1>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar15>, w<pair_high0_5>, w16, x<scalar15>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag14>.2d, v15.2s, v1.2s
    smaddl x<scalar14>, w<pair_low0_6>, w14, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar15>, w<pair_low0_6>, w<resident_hi1_1>, x<scalar15>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag14>.2d, v15.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar14>, w<pair_high0_6>, w<resident_hi1_0>, x<scalar14>
    smlal v<diag15>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar15>, w<pair_high0_6>, w14, x<scalar15>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag14>.2d, v16.2s, v0.2s
    smaddl x<scalar14>, w11, w12, x<scalar14>
    smlal2 v<diag15>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar15>, w11, w<resident_hi1_0>, x<scalar15>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag15>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar15>, w<resident_hi0_7>, w12, x<scalar15>
    umov x<low>, v<diag14>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #960]
    ldr x<term>, [x3, #1248]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    mov x5, x<coefficient>
    asr x6, x<coefficient>, #63
    umov x7, v<diag14>.d[1]
    sub x<odd>, x<scalar14>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #968]
    ldr x<term>, [x3, #1256]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #35
    adds x5, x5, x<coefficient>, lsl #29
    adc x6, x6, x<part_hi>
    umov x<low>, v<diag15>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #976]
    ldr x<term>, [x3, #1264]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #6
    adds x5, x5, x<coefficient>, lsl #58
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #232]
    umov x7, v<diag15>.d[1]
    sub x<odd>, x<scalar15>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #984]
    ldr x<term>, [x3, #1272]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #23
    asr x6, x<coefficient>, #41
slothy_zone84_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone85_begin:
    smull v<diag16>.2d, v9.2s, v8.2s
    smull x<scalar16>, w8, w13
    smull2 v<diag17>.2d, v18.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar17>, w8, w<resident_hi1_8>
    lsr x<resident_hi0_0>, x8, #32
    smlal2 v<diag16>.2d, v9.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar16>, w<resident_hi0_0>, w<resident_hi1_7>, x<scalar16>
    smlal v<diag17>.2d, v18.2s, v8.2s
    smaddl x<scalar17>, w<resident_hi0_0>, w13, x<scalar17>
    smlal v<diag16>.2d, v10.2s, v7.2s
    smaddl x<scalar16>, w10, w15, x<scalar16>
    smlal2 v<diag17>.2d, v19.4s, v7.4s
    smaddl x<scalar17>, w10, w<resident_hi1_7>, x<scalar17>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag16>.2d, v10.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar16>, w<resident_hi0_1>, w<resident_hi1_6>, x<scalar16>
    smlal v<diag17>.2d, v19.2s, v7.2s
    smaddl x<scalar17>, w<resident_hi0_1>, w15, x<scalar17>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag16>.2d, v11.2s, v6.2s
    smaddl x<scalar16>, w<pair_low0_2>, w17, x<scalar16>
    smlal2 v<diag17>.2d, v20.4s, v6.4s
    smaddl x<scalar17>, w<pair_low0_2>, w<resident_hi1_6>, x<scalar17>
    smlal2 v<diag16>.2d, v11.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar16>, w<pair_high0_2>, w<odd_sum_1_11>, x<scalar16>
    smlal v<diag17>.2d, v20.2s, v6.2s
    smaddl x<scalar17>, w<pair_high0_2>, w17, x<scalar17>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag16>.2d, v12.2s, v5.2s
    smaddl x<scalar16>, w<pair_low0_3>, w<sum_1_5>, x<scalar16>
    smlal2 v<diag17>.2d, v21.4s, v5.4s
    smaddl x<scalar17>, w<pair_low0_3>, w<odd_sum_1_11>, x<scalar17>
    smlal2 v<diag16>.2d, v12.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar16>, w<pair_high0_3>, w<odd_sum_1_9>, x<scalar16>
    smlal v<diag17>.2d, v21.2s, v5.2s
    smaddl x<scalar17>, w<pair_high0_3>, w<sum_1_5>, x<scalar17>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag16>.2d, v13.2s, v4.2s
    smaddl x<scalar16>, w<pair_low0_4>, w<sum_1_4>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar17>, w<pair_low0_4>, w<odd_sum_1_9>, x<scalar17>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag16>.2d, v13.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar16>, w<pair_high0_4>, w<odd_sum_1_7>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar17>, w<pair_high0_4>, w<sum_1_4>, x<scalar17>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag16>.2d, v14.2s, v3.2s
    smaddl x<scalar16>, w<pair_low0_5>, w<sum_1_3>, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar17>, w<pair_low0_5>, w<odd_sum_1_7>, x<scalar17>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag16>.2d, v14.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar16>, w<pair_high0_5>, w<resident_hi1_2>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar17>, w<pair_high0_5>, w<sum_1_3>, x<scalar17>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag16>.2d, v15.2s, v2.2s
    smaddl x<scalar16>, w<pair_low0_6>, w16, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar17>, w<pair_low0_6>, w<resident_hi1_2>, x<scalar17>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag16>.2d, v15.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar16>, w<pair_high0_6>, w<resident_hi1_1>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar17>, w<pair_high0_6>, w16, x<scalar17>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag16>.2d, v16.2s, v1.2s
    smaddl x<scalar16>, w11, w14, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar17>, w11, w<resident_hi1_1>, x<scalar17>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag16>.2d, v16.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar16>, w<resident_hi0_7>, w<resident_hi1_0>, x<scalar16>
    smlal v<diag17>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar17>, w<resident_hi0_7>, w14, x<scalar17>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag16>.2d, v17.2s, v0.2s
    smaddl x<scalar16>, w9, w12, x<scalar16>
    smlal2 v<diag17>.2d, v<rotated>.4s, v0.4s
    smaddl x<scalar17>, w9, w<resident_hi1_0>, x<scalar17>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag17>.2d, v<rotated>.2s, v0.2s
    smaddl x<scalar17>, w<resident_hi0_8>, w12, x<scalar17>
    umov x<low>, v<diag16>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #992]
    ldr x<term>, [x3, #1280]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #12
    adds x5, x5, x<coefficient>, lsl #52
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #240]
    umov x7, v<diag16>.d[1]
    sub x<odd>, x<scalar16>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1000]
    ldr x<term>, [x3, #1288]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #17
    asr x6, x<coefficient>, #47
    umov x<low>, v<diag17>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1008]
    ldr x<term>, [x3, #1296]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #18
    adds x5, x5, x<coefficient>, lsl #46
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #248]
    umov x7, v<diag17>.d[1]
    sub x<odd>, x<scalar17>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1016]
    ldr x<term>, [x3, #1304]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #11
    asr x6, x<coefficient>, #53
slothy_zone85_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone86_begin:
    lsr x<resident_hi0_0>, x8, #32
    smull2 v<diag18>.2d, v9.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar18>, w<resident_hi0_0>, w<resident_hi1_8>
    smlal v<diag18>.2d, v10.2s, v8.2s
    smaddl x<scalar18>, w10, w13, x<scalar18>
    smull2 v<diag19>.2d, v19.4s, v8.4s
    smull x<scalar19>, w10, w<resident_hi1_8>
    lsr x<resident_hi0_1>, x10, #32
    smlal2 v<diag18>.2d, v10.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar18>, w<resident_hi0_1>, w<resident_hi1_7>, x<scalar18>
    smlal v<diag19>.2d, v19.2s, v8.2s
    smaddl x<scalar19>, w<resident_hi0_1>, w13, x<scalar19>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag18>.2d, v11.2s, v7.2s
    smaddl x<scalar18>, w<pair_low0_2>, w15, x<scalar18>
    smlal2 v<diag19>.2d, v20.4s, v7.4s
    smaddl x<scalar19>, w<pair_low0_2>, w<resident_hi1_7>, x<scalar19>
    smlal2 v<diag18>.2d, v11.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar18>, w<pair_high0_2>, w<resident_hi1_6>, x<scalar18>
    smlal v<diag19>.2d, v20.2s, v7.2s
    smaddl x<scalar19>, w<pair_high0_2>, w15, x<scalar19>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag18>.2d, v12.2s, v6.2s
    smaddl x<scalar18>, w<pair_low0_3>, w17, x<scalar18>
    smlal2 v<diag19>.2d, v21.4s, v6.4s
    smaddl x<scalar19>, w<pair_low0_3>, w<resident_hi1_6>, x<scalar19>
    smlal2 v<diag18>.2d, v12.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar18>, w<pair_high0_3>, w<odd_sum_1_11>, x<scalar18>
    smlal v<diag19>.2d, v21.2s, v6.2s
    smaddl x<scalar19>, w<pair_high0_3>, w17, x<scalar19>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag18>.2d, v13.2s, v5.2s
    smaddl x<scalar18>, w<pair_low0_4>, w<sum_1_5>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar19>, w<pair_low0_4>, w<odd_sum_1_11>, x<scalar19>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag18>.2d, v13.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar18>, w<pair_high0_4>, w<odd_sum_1_9>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar19>, w<pair_high0_4>, w<sum_1_5>, x<scalar19>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag18>.2d, v14.2s, v4.2s
    smaddl x<scalar18>, w<pair_low0_5>, w<sum_1_4>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar19>, w<pair_low0_5>, w<odd_sum_1_9>, x<scalar19>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag18>.2d, v14.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar18>, w<pair_high0_5>, w<odd_sum_1_7>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar19>, w<pair_high0_5>, w<sum_1_4>, x<scalar19>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag18>.2d, v15.2s, v3.2s
    smaddl x<scalar18>, w<pair_low0_6>, w<sum_1_3>, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar19>, w<pair_low0_6>, w<odd_sum_1_7>, x<scalar19>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag18>.2d, v15.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar18>, w<pair_high0_6>, w<resident_hi1_2>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar19>, w<pair_high0_6>, w<sum_1_3>, x<scalar19>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag18>.2d, v16.2s, v2.2s
    smaddl x<scalar18>, w11, w16, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar19>, w11, w<resident_hi1_2>, x<scalar19>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag18>.2d, v16.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar18>, w<resident_hi0_7>, w<resident_hi1_1>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar19>, w<resident_hi0_7>, w16, x<scalar19>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag18>.2d, v17.2s, v1.2s
    smaddl x<scalar18>, w9, w14, x<scalar18>
    smlal2 v<diag19>.2d, v<rotated>.4s, v1.4s
    smaddl x<scalar19>, w9, w<resident_hi1_1>, x<scalar19>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag18>.2d, v17.4s, v0.4s
    lsr x<resident_hi1_0>, x12, #32
    smaddl x<scalar18>, w<resident_hi0_8>, w<resident_hi1_0>, x<scalar18>
    smlal v<diag19>.2d, v<rotated>.2s, v1.2s
    smaddl x<scalar19>, w<resident_hi0_8>, w14, x<scalar19>
    umov x<low>, v<diag18>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1600]
    ldr x<term>, [x3, #1024]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #24
    adds x5, x5, x<coefficient>, lsl #40
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #256]
    umov x7, v<diag18>.d[1]
    sub x<odd>, x<scalar18>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1608]
    ldr x<term>, [x3, #1032]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #5
    asr x6, x<coefficient>, #59
    umov x<low>, v<diag19>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1616]
    ldr x<term>, [x3, #1040]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #30
    adds x5, x5, x<coefficient>, lsl #34
    adc x6, x6, x<part_hi>
    umov x7, v<diag19>.d[1]
    sub x<odd>, x<scalar19>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1624]
    ldr x<term>, [x3, #1048]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #1
    adds x5, x5, x<coefficient>, lsl #63
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #264]
slothy_zone86_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone87_begin:
    lsr x<resident_hi0_1>, x10, #32
    smull2 v<diag20>.2d, v10.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar20>, w<resident_hi0_1>, w<resident_hi1_8>
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smlal v<diag20>.2d, v11.2s, v8.2s
    smaddl x<scalar20>, w<pair_low0_2>, w13, x<scalar20>
    smull2 v<diag21>.2d, v20.4s, v8.4s
    smull x<scalar21>, w<pair_low0_2>, w<resident_hi1_8>
    smlal2 v<diag20>.2d, v11.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar20>, w<pair_high0_2>, w<resident_hi1_7>, x<scalar20>
    smlal v<diag21>.2d, v20.2s, v8.2s
    smaddl x<scalar21>, w<pair_high0_2>, w13, x<scalar21>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag20>.2d, v12.2s, v7.2s
    smaddl x<scalar20>, w<pair_low0_3>, w15, x<scalar20>
    smlal2 v<diag21>.2d, v21.4s, v7.4s
    smaddl x<scalar21>, w<pair_low0_3>, w<resident_hi1_7>, x<scalar21>
    smlal2 v<diag20>.2d, v12.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar20>, w<pair_high0_3>, w<resident_hi1_6>, x<scalar20>
    smlal v<diag21>.2d, v21.2s, v7.2s
    smaddl x<scalar21>, w<pair_high0_3>, w15, x<scalar21>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag20>.2d, v13.2s, v6.2s
    smaddl x<scalar20>, w<pair_low0_4>, w17, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar21>, w<pair_low0_4>, w<resident_hi1_6>, x<scalar21>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag20>.2d, v13.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar20>, w<pair_high0_4>, w<odd_sum_1_11>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar21>, w<pair_high0_4>, w17, x<scalar21>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag20>.2d, v14.2s, v5.2s
    smaddl x<scalar20>, w<pair_low0_5>, w<sum_1_5>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar21>, w<pair_low0_5>, w<odd_sum_1_11>, x<scalar21>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag20>.2d, v14.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar20>, w<pair_high0_5>, w<odd_sum_1_9>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar21>, w<pair_high0_5>, w<sum_1_5>, x<scalar21>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag20>.2d, v15.2s, v4.2s
    smaddl x<scalar20>, w<pair_low0_6>, w<sum_1_4>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar21>, w<pair_low0_6>, w<odd_sum_1_9>, x<scalar21>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag20>.2d, v15.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar20>, w<pair_high0_6>, w<odd_sum_1_7>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar21>, w<pair_high0_6>, w<sum_1_4>, x<scalar21>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag20>.2d, v16.2s, v3.2s
    smaddl x<scalar20>, w11, w<sum_1_3>, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar21>, w11, w<odd_sum_1_7>, x<scalar21>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag20>.2d, v16.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar20>, w<resident_hi0_7>, w<resident_hi1_2>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar21>, w<resident_hi0_7>, w<sum_1_3>, x<scalar21>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag20>.2d, v17.2s, v2.2s
    smaddl x<scalar20>, w9, w16, x<scalar20>
    smlal2 v<diag21>.2d, v<rotated>.4s, v2.4s
    smaddl x<scalar21>, w9, w<resident_hi1_2>, x<scalar21>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag20>.2d, v17.4s, v1.4s
    lsr x<resident_hi1_1>, x14, #32
    smaddl x<scalar20>, w<resident_hi0_8>, w<resident_hi1_1>, x<scalar20>
    smlal v<diag21>.2d, v<rotated>.2s, v2.2s
    smaddl x<scalar21>, w<resident_hi0_8>, w16, x<scalar21>
    umov x<low>, v<diag20>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1632]
    ldr x<term>, [x3, #1056]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #28
    asr x6, x<coefficient>, #36
    umov x7, v<diag20>.d[1]
    sub x<odd>, x<scalar20>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1640]
    ldr x<term>, [x3, #1064]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #7
    adds x5, x5, x<coefficient>, lsl #57
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #272]
    umov x<low>, v<diag21>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1648]
    ldr x<term>, [x3, #1072]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #22
    asr x6, x<coefficient>, #42
    umov x7, v<diag21>.d[1]
    sub x<odd>, x<scalar21>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1656]
    ldr x<term>, [x3, #1080]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #13
    adds x5, x5, x<coefficient>, lsl #51
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #280]
slothy_zone87_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone88_begin:
    ldp w<pair_low0_2>, w<pair_high0_2>, [x3, #16]
    smull2 v<diag22>.2d, v11.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar22>, w<pair_high0_2>, w<resident_hi1_8>
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smlal v<diag22>.2d, v12.2s, v8.2s
    smaddl x<scalar22>, w<pair_low0_3>, w13, x<scalar22>
    smull2 v<diag23>.2d, v21.4s, v8.4s
    smull x<scalar23>, w<pair_low0_3>, w<resident_hi1_8>
    smlal2 v<diag22>.2d, v12.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar22>, w<pair_high0_3>, w<resident_hi1_7>, x<scalar22>
    smlal v<diag23>.2d, v21.2s, v8.2s
    smaddl x<scalar23>, w<pair_high0_3>, w13, x<scalar23>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag22>.2d, v13.2s, v7.2s
    smaddl x<scalar22>, w<pair_low0_4>, w15, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar23>, w<pair_low0_4>, w<resident_hi1_7>, x<scalar23>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag22>.2d, v13.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar22>, w<pair_high0_4>, w<resident_hi1_6>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar23>, w<pair_high0_4>, w15, x<scalar23>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag22>.2d, v14.2s, v6.2s
    smaddl x<scalar22>, w<pair_low0_5>, w17, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar23>, w<pair_low0_5>, w<resident_hi1_6>, x<scalar23>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag22>.2d, v14.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar22>, w<pair_high0_5>, w<odd_sum_1_11>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar23>, w<pair_high0_5>, w17, x<scalar23>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag22>.2d, v15.2s, v5.2s
    smaddl x<scalar22>, w<pair_low0_6>, w<sum_1_5>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar23>, w<pair_low0_6>, w<odd_sum_1_11>, x<scalar23>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag22>.2d, v15.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar22>, w<pair_high0_6>, w<odd_sum_1_9>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar23>, w<pair_high0_6>, w<sum_1_5>, x<scalar23>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag22>.2d, v16.2s, v4.2s
    smaddl x<scalar22>, w11, w<sum_1_4>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar23>, w11, w<odd_sum_1_9>, x<scalar23>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag22>.2d, v16.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar22>, w<resident_hi0_7>, w<odd_sum_1_7>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar23>, w<resident_hi0_7>, w<sum_1_4>, x<scalar23>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag22>.2d, v17.2s, v3.2s
    smaddl x<scalar22>, w9, w<sum_1_3>, x<scalar22>
    smlal2 v<diag23>.2d, v<rotated>.4s, v3.4s
    smaddl x<scalar23>, w9, w<odd_sum_1_7>, x<scalar23>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag22>.2d, v17.4s, v2.4s
    lsr x<resident_hi1_2>, x16, #32
    smaddl x<scalar22>, w<resident_hi0_8>, w<resident_hi1_2>, x<scalar22>
    smlal v<diag23>.2d, v<rotated>.2s, v3.2s
    smaddl x<scalar23>, w<resident_hi0_8>, w<sum_1_3>, x<scalar23>
    umov x<low>, v<diag22>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1664]
    ldr x<term>, [x3, #1088]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #16
    asr x6, x<coefficient>, #48
    umov x7, v<diag22>.d[1]
    sub x<odd>, x<scalar22>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1672]
    ldr x<term>, [x3, #1096]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #19
    adds x5, x5, x<coefficient>, lsl #45
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #288]
    umov x<low>, v<diag23>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1680]
    ldr x<term>, [x3, #1104]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #10
    asr x6, x<coefficient>, #54
    umov x7, v<diag23>.d[1]
    sub x<odd>, x<scalar23>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1688]
    ldr x<term>, [x3, #1112]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #25
    adds x5, x5, x<coefficient>, lsl #39
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #296]
slothy_zone88_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone89_begin:
    ldp w<pair_low0_3>, w<pair_high0_3>, [x3, #24]
    smull2 v<diag24>.2d, v12.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar24>, w<pair_high0_3>, w<resident_hi1_8>
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal v<diag24>.2d, v13.2s, v8.2s
    smaddl x<scalar24>, w<pair_low0_4>, w13, x<scalar24>
    smull2 v<diag25>.2d, v<rotated>.4s, v8.4s
    smull x<scalar25>, w<pair_low0_4>, w<resident_hi1_8>
    ext v<rotated>.16b, v13.16b, v13.16b, #8
    smlal2 v<diag24>.2d, v13.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar24>, w<pair_high0_4>, w<resident_hi1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar25>, w<pair_high0_4>, w13, x<scalar25>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag24>.2d, v14.2s, v7.2s
    smaddl x<scalar24>, w<pair_low0_5>, w15, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar25>, w<pair_low0_5>, w<resident_hi1_7>, x<scalar25>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag24>.2d, v14.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar24>, w<pair_high0_5>, w<resident_hi1_6>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar25>, w<pair_high0_5>, w15, x<scalar25>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag24>.2d, v15.2s, v6.2s
    smaddl x<scalar24>, w<pair_low0_6>, w17, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar25>, w<pair_low0_6>, w<resident_hi1_6>, x<scalar25>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag24>.2d, v15.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar24>, w<pair_high0_6>, w<odd_sum_1_11>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar25>, w<pair_high0_6>, w17, x<scalar25>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag24>.2d, v16.2s, v5.2s
    smaddl x<scalar24>, w11, w<sum_1_5>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar25>, w11, w<odd_sum_1_11>, x<scalar25>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag24>.2d, v16.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar24>, w<resident_hi0_7>, w<odd_sum_1_9>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar25>, w<resident_hi0_7>, w<sum_1_5>, x<scalar25>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag24>.2d, v17.2s, v4.2s
    smaddl x<scalar24>, w9, w<sum_1_4>, x<scalar24>
    smlal2 v<diag25>.2d, v<rotated>.4s, v4.4s
    smaddl x<scalar25>, w9, w<odd_sum_1_9>, x<scalar25>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag24>.2d, v17.4s, v3.4s
    ldr x<sum_1_3>, [x3, #104]
    lsr x<odd_sum_1_7>, x<sum_1_3>, #32
    smaddl x<scalar24>, w<resident_hi0_8>, w<odd_sum_1_7>, x<scalar24>
    smlal v<diag25>.2d, v<rotated>.2s, v4.2s
    smaddl x<scalar25>, w<resident_hi0_8>, w<sum_1_4>, x<scalar25>
    umov x<low>, v<diag24>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1696]
    ldr x<term>, [x3, #1120]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #4
    asr x6, x<coefficient>, #60
    umov x7, v<diag24>.d[1]
    sub x<odd>, x<scalar24>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1704]
    ldr x<term>, [x3, #1128]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #31
    adds x5, x5, x<coefficient>, lsl #33
    adc x6, x6, x<part_hi>
    umov x<low>, v<diag25>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1712]
    ldr x<term>, [x3, #1136]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #2
    adds x5, x5, x<coefficient>, lsl #62
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #304]
    umov x7, v<diag25>.d[1]
    sub x<odd>, x<scalar25>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1720]
    ldr x<term>, [x3, #1144]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #27
    asr x6, x<coefficient>, #37
slothy_zone89_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone90_begin:
    ldp w<pair_low0_4>, w<pair_high0_4>, [x3, #32]
    smull2 v<diag26>.2d, v13.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar26>, w<pair_high0_4>, w<resident_hi1_8>
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal v<diag26>.2d, v14.2s, v8.2s
    smaddl x<scalar26>, w<pair_low0_5>, w13, x<scalar26>
    smull2 v<diag27>.2d, v<rotated>.4s, v8.4s
    smull x<scalar27>, w<pair_low0_5>, w<resident_hi1_8>
    ext v<rotated>.16b, v14.16b, v14.16b, #8
    smlal2 v<diag26>.2d, v14.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar26>, w<pair_high0_5>, w<resident_hi1_7>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar27>, w<pair_high0_5>, w13, x<scalar27>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag26>.2d, v15.2s, v7.2s
    smaddl x<scalar26>, w<pair_low0_6>, w15, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar27>, w<pair_low0_6>, w<resident_hi1_7>, x<scalar27>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag26>.2d, v15.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar26>, w<pair_high0_6>, w<resident_hi1_6>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar27>, w<pair_high0_6>, w15, x<scalar27>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag26>.2d, v16.2s, v6.2s
    smaddl x<scalar26>, w11, w17, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar27>, w11, w<resident_hi1_6>, x<scalar27>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag26>.2d, v16.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar26>, w<resident_hi0_7>, w<odd_sum_1_11>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar27>, w<resident_hi0_7>, w17, x<scalar27>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag26>.2d, v17.2s, v5.2s
    smaddl x<scalar26>, w9, w<sum_1_5>, x<scalar26>
    smlal2 v<diag27>.2d, v<rotated>.4s, v5.4s
    smaddl x<scalar27>, w9, w<odd_sum_1_11>, x<scalar27>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag26>.2d, v17.4s, v4.4s
    ldr x<sum_1_4>, [x3, #112]
    lsr x<odd_sum_1_9>, x<sum_1_4>, #32
    smaddl x<scalar26>, w<resident_hi0_8>, w<odd_sum_1_9>, x<scalar26>
    smlal v<diag27>.2d, v<rotated>.2s, v5.2s
    smaddl x<scalar27>, w<resident_hi0_8>, w<sum_1_5>, x<scalar27>
    umov x<low>, v<diag26>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1728]
    ldr x<term>, [x3, #1152]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #8
    adds x5, x5, x<coefficient>, lsl #56
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #312]
    umov x7, v<diag26>.d[1]
    sub x<odd>, x<scalar26>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1736]
    ldr x<term>, [x3, #1160]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #21
    asr x6, x<coefficient>, #43
    umov x<low>, v<diag27>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1744]
    ldr x<term>, [x3, #1168]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #14
    adds x5, x5, x<coefficient>, lsl #50
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #320]
    umov x7, v<diag27>.d[1]
    sub x<odd>, x<scalar27>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1752]
    ldr x<term>, [x3, #1176]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #15
    asr x6, x<coefficient>, #49
slothy_zone90_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone91_begin:
    ldp w<pair_low0_5>, w<pair_high0_5>, [x3, #40]
    smull2 v<diag28>.2d, v14.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar28>, w<pair_high0_5>, w<resident_hi1_8>
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal v<diag28>.2d, v15.2s, v8.2s
    smaddl x<scalar28>, w<pair_low0_6>, w13, x<scalar28>
    smull2 v<diag29>.2d, v<rotated>.4s, v8.4s
    smull x<scalar29>, w<pair_low0_6>, w<resident_hi1_8>
    ext v<rotated>.16b, v15.16b, v15.16b, #8
    smlal2 v<diag28>.2d, v15.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar28>, w<pair_high0_6>, w<resident_hi1_7>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar29>, w<pair_high0_6>, w13, x<scalar29>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag28>.2d, v16.2s, v7.2s
    smaddl x<scalar28>, w11, w15, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar29>, w11, w<resident_hi1_7>, x<scalar29>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag28>.2d, v16.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar28>, w<resident_hi0_7>, w<resident_hi1_6>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar29>, w<resident_hi0_7>, w15, x<scalar29>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag28>.2d, v17.2s, v6.2s
    smaddl x<scalar28>, w9, w17, x<scalar28>
    smlal2 v<diag29>.2d, v<rotated>.4s, v6.4s
    smaddl x<scalar29>, w9, w<resident_hi1_6>, x<scalar29>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag28>.2d, v17.4s, v5.4s
    ldr x<sum_1_5>, [x3, #120]
    lsr x<odd_sum_1_11>, x<sum_1_5>, #32
    smaddl x<scalar28>, w<resident_hi0_8>, w<odd_sum_1_11>, x<scalar28>
    smlal v<diag29>.2d, v<rotated>.2s, v6.2s
    smaddl x<scalar29>, w<resident_hi0_8>, w17, x<scalar29>
    umov x<low>, v<diag28>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1760]
    ldr x<term>, [x3, #1184]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #20
    adds x5, x5, x<coefficient>, lsl #44
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #328]
    umov x7, v<diag28>.d[1]
    sub x<odd>, x<scalar28>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1768]
    ldr x<term>, [x3, #1192]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #9
    asr x6, x<coefficient>, #55
    umov x<low>, v<diag29>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1776]
    ldr x<term>, [x3, #1200]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #26
    adds x5, x5, x<coefficient>, lsl #38
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #336]
    umov x7, v<diag29>.d[1]
    sub x<odd>, x<scalar29>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1784]
    ldr x<term>, [x3, #1208]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    lsl x5, x<coefficient>, #3
    asr x6, x<coefficient>, #61
slothy_zone91_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone92_begin:
    ldp w<pair_low0_6>, w<pair_high0_6>, [x3, #48]
    smull2 v<diag30>.2d, v15.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar30>, w<pair_high0_6>, w<resident_hi1_8>
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal v<diag30>.2d, v16.2s, v8.2s
    smaddl x<scalar30>, w11, w13, x<scalar30>
    smull2 v<diag31>.2d, v<rotated>.4s, v8.4s
    smull x<scalar31>, w11, w<resident_hi1_8>
    lsr x<resident_hi0_7>, x11, #32
    ext v<rotated>.16b, v16.16b, v16.16b, #8
    smlal2 v<diag30>.2d, v16.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar30>, w<resident_hi0_7>, w<resident_hi1_7>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar31>, w<resident_hi0_7>, w13, x<scalar31>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag30>.2d, v17.2s, v7.2s
    smaddl x<scalar30>, w9, w15, x<scalar30>
    smlal2 v<diag31>.2d, v<rotated>.4s, v7.4s
    smaddl x<scalar31>, w9, w<resident_hi1_7>, x<scalar31>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag30>.2d, v17.4s, v6.4s
    lsr x<resident_hi1_6>, x17, #32
    smaddl x<scalar30>, w<resident_hi0_8>, w<resident_hi1_6>, x<scalar30>
    smlal v<diag31>.2d, v<rotated>.2s, v7.2s
    smaddl x<scalar31>, w<resident_hi0_8>, w15, x<scalar31>
    umov x<low>, v<diag30>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1792]
    ldr x<term>, [x3, #1216]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    asr x<part_hi>, x<coefficient>, #32
    adds x5, x5, x<coefficient>, lsl #32
    adc x6, x6, x<part_hi>
    umov x7, v<diag30>.d[1]
    sub x<odd>, x<scalar30>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1800]
    ldr x<term>, [x3, #1224]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #3
    adds x5, x5, x<coefficient>, lsl #61
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #344]
    umov x<low>, v<diag31>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1808]
    ldr x<term>, [x3, #1232]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #26
    asr x6, x<coefficient>, #38
    umov x7, v<diag31>.d[1]
    sub x<odd>, x<scalar31>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1816]
    ldr x<term>, [x3, #1240]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #9
    adds x5, x5, x<coefficient>, lsl #55
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #352]
slothy_zone92_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone93_begin:
    lsr x<resident_hi0_7>, x11, #32
    smull2 v<diag32>.2d, v16.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar32>, w<resident_hi0_7>, w<resident_hi1_8>
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal v<diag32>.2d, v17.2s, v8.2s
    smaddl x<scalar32>, w9, w13, x<scalar32>
    smull2 v<diag33>.2d, v<rotated>.4s, v8.4s
    smull x<scalar33>, w9, w<resident_hi1_8>
    lsr x<resident_hi0_8>, x9, #32
    ext v<rotated>.16b, v17.16b, v17.16b, #8
    smlal2 v<diag32>.2d, v17.4s, v7.4s
    lsr x<resident_hi1_7>, x15, #32
    smaddl x<scalar32>, w<resident_hi0_8>, w<resident_hi1_7>, x<scalar32>
    smlal v<diag33>.2d, v<rotated>.2s, v8.2s
    smaddl x<scalar33>, w<resident_hi0_8>, w13, x<scalar33>
    umov x<low>, v<diag32>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1824]
    ldr x<term>, [x3, #1248]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #20
    asr x6, x<coefficient>, #44
    umov x7, v<diag32>.d[1]
    sub x<odd>, x<scalar32>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1832]
    ldr x<term>, [x3, #1256]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #15
    adds x5, x5, x<coefficient>, lsl #49
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #360]
    umov x<low>, v<diag33>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1840]
    ldr x<term>, [x3, #1264]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #14
    asr x6, x<coefficient>, #50
    umov x7, v<diag33>.d[1]
    sub x<odd>, x<scalar33>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1848]
    ldr x<term>, [x3, #1272]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #21
    adds x5, x5, x<coefficient>, lsl #43
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #368]
slothy_zone93_end:

    // Co-schedule two vector diagonals with the scalar parity-sum convolution.
slothy_zone94_begin:
    lsr x<resident_hi0_8>, x9, #32
    smull2 v<diag34>.2d, v17.4s, v8.4s
    lsr x<resident_hi1_8>, x13, #32
    smull x<scalar34>, w<resident_hi0_8>, w<resident_hi1_8>
    umov x<low>, v<diag34>.d[0]
    add x<even>, x<low>, x7
    ldr x<coefficient>, [x3, #1856]
    ldr x<term>, [x3, #1280]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<even>
    lsl x5, x<coefficient>, #8
    asr x6, x<coefficient>, #56
    umov x7, v<diag34>.d[1]
    sub x<odd>, x<scalar34>, x<low>
    sub x<odd>, x<odd>, x7
    ldr x<coefficient>, [x3, #1864]
    ldr x<term>, [x3, #1288]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x<odd>
    asr x<part_hi>, x<coefficient>, #27
    adds x5, x5, x<coefficient>, lsl #37
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #376]
slothy_zone94_end:

    // Consume the last delayed odd diagonal.
slothy_zone95_begin:
    ldr x<coefficient>, [x3, #1872]
    ldr x<term>, [x3, #1296]
    add x<coefficient>, x<coefficient>, x<term>
    sub x<coefficient>, x<coefficient>, x7
    lsl x5, x<coefficient>, #2
    asr x6, x<coefficient>, #62
slothy_zone95_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone96_begin:
    ldr x<coefficient>, [x3, #1592]
    asr x<part_hi>, x<coefficient>, #33
    adds x5, x5, x<coefficient>, lsl #31
    adc x6, x6, x<part_hi>
    ldr x<coefficient>, [x3, #1600]
    asr x<part_hi>, x<coefficient>, #4
    adds x5, x5, x<coefficient>, lsl #60
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #384]
    ldr x<coefficient>, [x3, #1608]
    lsl x5, x<coefficient>, #25
    asr x6, x<coefficient>, #39
    ldr x<coefficient>, [x3, #1616]
    asr x<part_hi>, x<coefficient>, #10
    adds x5, x5, x<coefficient>, lsl #54
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #392]
    ldr x<coefficient>, [x3, #1624]
    lsl x5, x<coefficient>, #19
    asr x6, x<coefficient>, #45
    ldr x<coefficient>, [x3, #1632]
    asr x<part_hi>, x<coefficient>, #16
    adds x5, x5, x<coefficient>, lsl #48
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #400]
    ldr x<coefficient>, [x3, #1640]
    lsl x5, x<coefficient>, #13
    asr x6, x<coefficient>, #51
    ldr x<coefficient>, [x3, #1648]
    asr x<part_hi>, x<coefficient>, #22
    adds x5, x5, x<coefficient>, lsl #42
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #408]
slothy_zone96_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone97_begin:
    ldr x<coefficient>, [x3, #1656]
    lsl x5, x<coefficient>, #7
    asr x6, x<coefficient>, #57
    ldr x<coefficient>, [x3, #1664]
    asr x<part_hi>, x<coefficient>, #28
    adds x5, x5, x<coefficient>, lsl #36
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #416]
    ldr x<coefficient>, [x3, #1672]
    lsl x5, x<coefficient>, #1
    asr x6, x<coefficient>, #63
    ldr x<coefficient>, [x3, #1680]
    asr x<part_hi>, x<coefficient>, #34
    adds x5, x5, x<coefficient>, lsl #30
    adc x6, x6, x<part_hi>
    ldr x<coefficient>, [x3, #1688]
    asr x<part_hi>, x<coefficient>, #5
    adds x5, x5, x<coefficient>, lsl #59
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #424]
    ldr x<coefficient>, [x3, #1696]
    lsl x5, x<coefficient>, #24
    asr x6, x<coefficient>, #40
    ldr x<coefficient>, [x3, #1704]
    asr x<part_hi>, x<coefficient>, #11
    adds x5, x5, x<coefficient>, lsl #53
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #432]
    ldr x<coefficient>, [x3, #1712]
    lsl x5, x<coefficient>, #18
    asr x6, x<coefficient>, #46
slothy_zone97_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone98_begin:
    ldr x<coefficient>, [x3, #1720]
    asr x<part_hi>, x<coefficient>, #17
    adds x5, x5, x<coefficient>, lsl #47
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #440]
    ldr x<coefficient>, [x3, #1728]
    lsl x5, x<coefficient>, #12
    asr x6, x<coefficient>, #52
    ldr x<coefficient>, [x3, #1736]
    asr x<part_hi>, x<coefficient>, #23
    adds x5, x5, x<coefficient>, lsl #41
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #448]
    ldr x<coefficient>, [x3, #1744]
    lsl x5, x<coefficient>, #6
    asr x6, x<coefficient>, #58
    ldr x<coefficient>, [x3, #1752]
    asr x<part_hi>, x<coefficient>, #29
    adds x5, x5, x<coefficient>, lsl #35
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #456]
    ldr x<coefficient>, [x3, #1760]
    mov x5, x<coefficient>
    asr x6, x<coefficient>, #63
    ldr x<coefficient>, [x3, #1768]
    asr x<part_hi>, x<coefficient>, #35
    adds x5, x5, x<coefficient>, lsl #29
    adc x6, x6, x<part_hi>
    ldr x<coefficient>, [x3, #1776]
    asr x<part_hi>, x<coefficient>, #6
    adds x5, x5, x<coefficient>, lsl #58
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #464]
slothy_zone98_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone99_begin:
    ldr x<coefficient>, [x3, #1784]
    lsl x5, x<coefficient>, #23
    asr x6, x<coefficient>, #41
    ldr x<coefficient>, [x3, #1792]
    asr x<part_hi>, x<coefficient>, #12
    adds x5, x5, x<coefficient>, lsl #52
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #472]
    ldr x<coefficient>, [x3, #1800]
    lsl x5, x<coefficient>, #17
    asr x6, x<coefficient>, #47
    ldr x<coefficient>, [x3, #1808]
    asr x<part_hi>, x<coefficient>, #18
    adds x5, x5, x<coefficient>, lsl #46
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #480]
    ldr x<coefficient>, [x3, #1816]
    lsl x5, x<coefficient>, #11
    asr x6, x<coefficient>, #53
    ldr x<coefficient>, [x3, #1824]
    asr x<part_hi>, x<coefficient>, #24
    adds x5, x5, x<coefficient>, lsl #40
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #488]
    ldr x<coefficient>, [x3, #1832]
    lsl x5, x<coefficient>, #5
    asr x6, x<coefficient>, #59
    ldr x<coefficient>, [x3, #1840]
    asr x<part_hi>, x<coefficient>, #30
    adds x5, x5, x<coefficient>, lsl #34
    adc x6, x6, x<part_hi>
slothy_zone99_end:

    // Recombine the coefficients and propagate the radix-28 carries.
slothy_zone100_begin:
    ldr x<coefficient>, [x3, #1848]
    asr x<part_hi>, x<coefficient>, #1
    adds x5, x5, x<coefficient>, lsl #63
    adc x6, x6, x<part_hi>
    asr x<carry_sign>, x4, #63
    adds x5, x5, x4
    adc x4, x6, x<carry_sign>
    str x5, [x0, #496]
    ldr x<coefficient>, [x3, #1856]
    lsl x5, x<coefficient>, #28
    ldr x<coefficient>, [x3, #1864]
    add x5, x5, x<coefficient>, lsl #57
    add x5, x5, x4
    str x5, [x0, #504]
slothy_zone100_end:
    add sp, sp, #1888
    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #144
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
