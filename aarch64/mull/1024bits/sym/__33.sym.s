// @id: mull_1024bits__33
// @tags: karatsuba, short9, signed-digits, radix58, grouped-projection
// @parent: mull_1024bits__30
// @note: Hand off all signed coordinate pairs in registers, storing only the projected sums.
// @wide-recipe: short9-resident 1 58 12 2 1 0 0
// @region-live-gprs: x3, x4, x5, x6, x7
// @region-live-vectors: v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05

// The public operands and result are disjoint, little-endian and eight-byte aligned.
// Use 18 centered pairs with 29 and 29 bits in radix U=2^58.
// Each digit is its signed bit field plus the sign bit of the prior uncorrected field.
// The short top field is unsigned. Every adjacent carry therefore cancels exactly.
// E and O are diagonal products. S multiplies pair sums. All three use 64-bit residues.
// The archived 18-pair arithmetic consumes v0 through v17 directly in place of 18 Q loads.
// For 29/29, E and O in one input cannot both be +2^28 or both be -2^28.
// The raw sign of E added to O excludes these endpoints. Thus |E+O| <= 2^29-1.
// Every four-term signed combination fits 32 bits. The 29/28 bound is smaller.
// T[i]=E[i]+2^(58-log2(U))*O[i-1] and M[i]=S[i]-E[i]-O[i] are signed 64-bit.
// |T| and |M| are at most 72*2^56. Adding one split digit and carry still fits.
// Split M at log2(U)-29. Merge its low part above bit 28 and propagate the high part.
// Stack [0,160) saves X19-X30 and D8-D15. x30 holds the output pointer.
// [160,304) holds prepared S records. [304,1152) holds EO and S products.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    sub sp, sp, #1152
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp x29, x30, [sp, #80]
    stp d8, d9, [sp, #96]
    stp d10, d11, [sp, #112]
    stp d12, d13, [sp, #128]
    stp d14, d15, [sp, #144]
    mov x30, x0
    // Form input half 0 and both signed pair sums.
    add x0, sp, #160
slothy_zone0_begin:
// CFGpreprocessor v1 input=1a65b17549975a9ff8628d57d5c606ba54e1a925503d2dc0c2d4f52c59bdba58 preset=gq2 seed=24 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldp x<cell_word0_0>, x<cell_word0_1>, [x1, #0]
    lsl x<cell_part_c0_0_0_0>, x<cell_word0_0>, #3
    extr x<cell_part_c0_0_0_1>, x<cell_word0_1>, x<cell_word0_0>, #55
    dup v<cell_tmpc0_0_0>.2d, x<cell_part_c0_0_0_0>
    ins v<cell_tmpc0_0_0>.d[1], x<cell_part_c0_0_0_1>
    ushr v<cell_hic0_0_0>.2d, v<cell_tmpc0_0_0>.2d, #29
    trn1 v<cell_eoc0_0_0>.4s, v<cell_tmpc0_0_0>.4s, v<cell_hic0_0_0>.4s
    ldp x<cell_word1_0>, x<cell_word1_1>, [x2, #0]
    lsl x<cell_part_c0_1_0_0>, x<cell_word1_0>, #3
    extr x<cell_part_c0_1_0_1>, x<cell_word1_1>, x<cell_word1_0>, #55
    srshr v0.4s, v<cell_eoc0_0_0>.4s, #3
    dup v<cell_tmpc0_1_0>.2d, x<cell_part_c0_1_0_0>
    ins v<cell_tmpc0_1_0>.d[1], x<cell_part_c0_1_0_1>
    ldp x<cell_word0_2>, x<cell_word0_3>, [x1, #16]
    ushr v<cell_hic0_1_0>.2d, v<cell_tmpc0_1_0>.2d, #29
    trn1 v<cell_eoc0_1_0>.4s, v<cell_tmpc0_1_0>.4s, v<cell_hic0_1_0>.4s
    extr x<cell_part_c0_0_2_0>, x<cell_word0_2>, x<cell_word0_1>, #49
    dup v<cell_tmpc0_0_2>.2d, x<cell_part_c0_0_2_0>
    extr x<cell_part_c0_0_2_1>, x<cell_word0_3>, x<cell_word0_2>, #43
    ins v<cell_tmpc0_0_2>.d[1], x<cell_part_c0_0_2_1>
    ushr v<cell_hic0_0_2>.2d, v<cell_tmpc0_0_2>.2d, #29
    trn1 v<cell_eoc0_0_2>.4s, v<cell_tmpc0_0_2>.4s, v<cell_hic0_0_2>.4s
    ldp x<cell_word1_2>, x<cell_word1_3>, [x2, #16]
    srshr v1.4s, v<cell_eoc0_0_2>.4s, #3
    extr x<cell_part_c0_1_2_0>, x<cell_word1_2>, x<cell_word1_1>, #49
    extr x<cell_part_c0_1_2_1>, x<cell_word1_3>, x<cell_word1_2>, #43
    dup v<cell_tmpc0_1_2>.2d, x<cell_part_c0_1_2_0>
    ins v<cell_tmpc0_1_2>.d[1], x<cell_part_c0_1_2_1>
    ushr v<cell_hic0_1_2>.2d, v<cell_tmpc0_1_2>.2d, #29
    trn1 v<cell_eoc0_1_2>.4s, v<cell_tmpc0_1_2>.4s, v<cell_hic0_1_2>.4s
    srshr v4.4s, v<cell_eoc0_1_2>.4s, #3
    srshr v3.4s, v<cell_eoc0_1_0>.4s, #3
    addp v<cell_in0_2_2>.4s, v1.4s, v4.4s
    addp v<cell_in0_2_0>.4s, v0.4s, v3.4s
    stp q<cell_in0_2_0>, q<cell_in0_2_2>, [x0, #0]
    ldp x<cell_word0_4>, x<cell_word0_5>, [x1, #32]
    extr x<cell_part_c0_0_4_0>, x<cell_word0_4>, x<cell_word0_3>, #37
    extr x<cell_part_c0_0_4_1>, x<cell_word0_5>, x<cell_word0_4>, #31
    dup v<cell_tmpc0_0_4>.2d, x<cell_part_c0_0_4_0>
    ins v<cell_tmpc0_0_4>.d[1], x<cell_part_c0_0_4_1>
    ushr v<cell_hic0_0_4>.2d, v<cell_tmpc0_0_4>.2d, #29
    ldp x<cell_word1_4>, x<cell_word1_5>, [x2, #32]
    trn1 v<cell_eoc0_0_4>.4s, v<cell_tmpc0_0_4>.4s, v<cell_hic0_0_4>.4s
    extr x<cell_part_c0_1_4_0>, x<cell_word1_4>, x<cell_word1_3>, #37
    srshr v5.4s, v<cell_eoc0_0_4>.4s, #3
    extr x<cell_part_c0_1_4_1>, x<cell_word1_5>, x<cell_word1_4>, #31
    dup v<cell_tmpc0_1_4>.2d, x<cell_part_c0_1_4_0>
    ins v<cell_tmpc0_1_4>.d[1], x<cell_part_c0_1_4_1>
    ushr v<cell_hic0_1_4>.2d, v<cell_tmpc0_1_4>.2d, #29
    ldp x<cell_word0_6>, x<cell_word0_7>, [x1, #48]
    extr x<cell_part_c0_0_6_0>, x<cell_word0_6>, x<cell_word0_5>, #25
    trn1 v<cell_eoc0_1_4>.4s, v<cell_tmpc0_1_4>.4s, v<cell_hic0_1_4>.4s
    dup v<cell_tmpc0_0_6>.2d, x<cell_part_c0_0_6_0>
    extr x<cell_part_c0_0_6_1>, x<cell_word0_7>, x<cell_word0_6>, #19
    ins v<cell_tmpc0_0_6>.d[1], x<cell_part_c0_0_6_1>
    ushr v<cell_hic0_0_6>.2d, v<cell_tmpc0_0_6>.2d, #29
    trn1 v<cell_eoc0_0_6>.4s, v<cell_tmpc0_0_6>.4s, v<cell_hic0_0_6>.4s
    ldp x<cell_word1_6>, x<cell_word1_7>, [x2, #48]
    extr x<cell_part_c0_1_6_0>, x<cell_word1_6>, x<cell_word1_5>, #25
    srshr v6.4s, v<cell_eoc0_0_6>.4s, #3
    extr x<cell_part_c0_1_6_1>, x<cell_word1_7>, x<cell_word1_6>, #19
    dup v<cell_tmpc0_1_6>.2d, x<cell_part_c0_1_6_0>
    ins v<cell_tmpc0_1_6>.d[1], x<cell_part_c0_1_6_1>
    ushr v<cell_hic0_1_6>.2d, v<cell_tmpc0_1_6>.2d, #29
    trn1 v<cell_eoc0_1_6>.4s, v<cell_tmpc0_1_6>.4s, v<cell_hic0_1_6>.4s
    srshr v7.4s, v<cell_eoc0_1_4>.4s, #3
    srshr v8.4s, v<cell_eoc0_1_6>.4s, #3
    addp v<cell_in0_2_6>.4s, v6.4s, v8.4s
    addp v<cell_in0_2_4>.4s, v5.4s, v7.4s
    stp q<cell_in0_2_4>, q<cell_in0_2_6>, [x0, #32]
    ldp x<cell_word0_8>, x<cell_word0_9>, [x1, #64]
    extr x<cell_part_c0_0_8_0>, x<cell_word0_8>, x<cell_word0_7>, #13
    dup v<cell_tmpc0_0_8>.2d, x<cell_part_c0_0_8_0>
    extr x<cell_part_c0_0_8_1>, x<cell_word0_9>, x<cell_word0_8>, #7
    ins v<cell_tmpc0_0_8>.d[1], x<cell_part_c0_0_8_1>
    ushr v<cell_hic0_0_8>.2d, v<cell_tmpc0_0_8>.2d, #29
    ldp x<cell_word1_8>, x<cell_word1_9>, [x2, #64]
    trn1 v<cell_eoc0_0_8>.4s, v<cell_tmpc0_0_8>.4s, v<cell_hic0_0_8>.4s
    extr x<cell_part_c0_1_8_0>, x<cell_word1_8>, x<cell_word1_7>, #13
    srshr v12.4s, v<cell_eoc0_0_8>.4s, #3
    extr x<cell_part_c0_1_8_1>, x<cell_word1_9>, x<cell_word1_8>, #7
    dup v<cell_tmpc0_1_8>.2d, x<cell_part_c0_1_8_0>
    ins v<cell_tmpc0_1_8>.d[1], x<cell_part_c0_1_8_1>
    ushr v<cell_hic0_1_8>.2d, v<cell_tmpc0_1_8>.2d, #29
    lsr x<cell_part_c0_0_10_0>, x<cell_word0_9>, #1
    trn1 v<cell_eoc0_1_8>.4s, v<cell_tmpc0_1_8>.4s, v<cell_hic0_1_8>.4s
    dup v<cell_tmpc0_0_10>.2d, x<cell_part_c0_0_10_0>
    ldp x<cell_word0_10>, x<cell_word0_11>, [x1, #80]
    extr x<cell_part_c0_0_10_1>, x<cell_word0_10>, x<cell_word0_9>, #59
    ins v<cell_tmpc0_0_10>.d[1], x<cell_part_c0_0_10_1>
    ushr v<cell_hic0_0_10>.2d, v<cell_tmpc0_0_10>.2d, #29
    trn1 v<cell_eoc0_0_10>.4s, v<cell_tmpc0_0_10>.4s, v<cell_hic0_0_10>.4s
    lsr x<cell_part_c0_1_10_0>, x<cell_word1_9>, #1
    srshr v13.4s, v<cell_eoc0_0_10>.4s, #3
    dup v<cell_tmpc0_1_10>.2d, x<cell_part_c0_1_10_0>
    ldp x<cell_word1_10>, x<cell_word1_11>, [x2, #80]
    extr x<cell_part_c0_1_10_1>, x<cell_word1_10>, x<cell_word1_9>, #59
    ins v<cell_tmpc0_1_10>.d[1], x<cell_part_c0_1_10_1>
    ushr v<cell_hic0_1_10>.2d, v<cell_tmpc0_1_10>.2d, #29
    trn1 v<cell_eoc0_1_10>.4s, v<cell_tmpc0_1_10>.4s, v<cell_hic0_1_10>.4s
    srshr v9.4s, v<cell_eoc0_1_8>.4s, #3
    srshr v10.4s, v<cell_eoc0_1_10>.4s, #3
    addp v<cell_in0_2_8>.4s, v12.4s, v9.4s
    addp v<cell_in0_2_10>.4s, v13.4s, v10.4s
    extr x<cell_part_c0_0_12_0>, x<cell_word0_11>, x<cell_word0_10>, #53
    stp q<cell_in0_2_8>, q<cell_in0_2_10>, [x0, #64]
    dup v<cell_tmpc0_0_12>.2d, x<cell_part_c0_0_12_0>
    ldp x<cell_word0_12>, x<cell_word0_13>, [x1, #96]
    extr x<cell_part_c0_0_12_1>, x<cell_word0_12>, x<cell_word0_11>, #47
    ins v<cell_tmpc0_0_12>.d[1], x<cell_part_c0_0_12_1>
    ushr v<cell_hic0_0_12>.2d, v<cell_tmpc0_0_12>.2d, #29
    trn1 v<cell_eoc0_0_12>.4s, v<cell_tmpc0_0_12>.4s, v<cell_hic0_0_12>.4s
    srshr v14.4s, v<cell_eoc0_0_12>.4s, #3
    extr x<cell_part_c0_1_12_0>, x<cell_word1_11>, x<cell_word1_10>, #53
    dup v<cell_tmpc0_1_12>.2d, x<cell_part_c0_1_12_0>
    ldp x<cell_word1_12>, x<cell_word1_13>, [x2, #96]
    extr x<cell_part_c0_1_12_1>, x<cell_word1_12>, x<cell_word1_11>, #47
    ins v<cell_tmpc0_1_12>.d[1], x<cell_part_c0_1_12_1>
    ushr v<cell_hic0_1_12>.2d, v<cell_tmpc0_1_12>.2d, #29
    trn1 v<cell_eoc0_1_12>.4s, v<cell_tmpc0_1_12>.4s, v<cell_hic0_1_12>.4s
    extr x<cell_part_c0_0_14_0>, x<cell_word0_13>, x<cell_word0_12>, #41
    dup v<cell_tmpc0_0_14>.2d, x<cell_part_c0_0_14_0>
    ldp x<cell_word0_14>, x<cell_word0_15>, [x1, #112]
    extr x<cell_part_c0_0_14_1>, x<cell_word0_14>, x<cell_word0_13>, #35
    ins v<cell_tmpc0_0_14>.d[1], x<cell_part_c0_0_14_1>
    ushr v<cell_hic0_0_14>.2d, v<cell_tmpc0_0_14>.2d, #29
    trn1 v<cell_eoc0_0_14>.4s, v<cell_tmpc0_0_14>.4s, v<cell_hic0_0_14>.4s
    extr x<cell_part_c0_1_14_0>, x<cell_word1_13>, x<cell_word1_12>, #41
    srshr v15.4s, v<cell_eoc0_0_14>.4s, #3
    dup v<cell_tmpc0_1_14>.2d, x<cell_part_c0_1_14_0>
    ldp x<cell_word1_14>, x<cell_word1_15>, [x2, #112]
    extr x<cell_part_c0_1_14_1>, x<cell_word1_14>, x<cell_word1_13>, #35
    ins v<cell_tmpc0_1_14>.d[1], x<cell_part_c0_1_14_1>
    ushr v<cell_hic0_1_14>.2d, v<cell_tmpc0_1_14>.2d, #29
    trn1 v<cell_eoc0_1_14>.4s, v<cell_tmpc0_1_14>.4s, v<cell_hic0_1_14>.4s
    srshr v16.4s, v<cell_eoc0_1_12>.4s, #3
    srshr v17.4s, v<cell_eoc0_1_14>.4s, #3
    addp v<cell_in0_2_12>.4s, v14.4s, v16.4s
    addp v<cell_in0_2_14>.4s, v15.4s, v17.4s
    extr x<cell_part_c0_0_16_0>, x<cell_word0_15>, x<cell_word0_14>, #29
    stp q<cell_in0_2_12>, q<cell_in0_2_14>, [x0, #96]
    lsr x<cell_part_c0_0_16_1>, x<cell_word0_15>, #23
    dup v<cell_tmpc0_0_16>.2d, x<cell_part_c0_0_16_0>
    ins v<cell_tmpc0_0_16>.d[1], x<cell_part_c0_0_16_1>
    ushr v<cell_hic0_0_16>.2d, v<cell_tmpc0_0_16>.2d, #29
    trn1 v<cell_eoc0_0_16>.4s, v<cell_tmpc0_0_16>.4s, v<cell_hic0_0_16>.4s
    srshr v2.4s, v<cell_eoc0_0_16>.4s, #3
    extr x<cell_part_c0_1_16_0>, x<cell_word1_15>, x<cell_word1_14>, #29
    lsr x<cell_part_c0_1_16_1>, x<cell_word1_15>, #23
    dup v<cell_tmpc0_1_16>.2d, x<cell_part_c0_1_16_0>
    ins v<cell_tmpc0_1_16>.d[1], x<cell_part_c0_1_16_1>
    ushr v<cell_hic0_1_16>.2d, v<cell_tmpc0_1_16>.2d, #29
    trn1 v<cell_eoc0_1_16>.4s, v<cell_tmpc0_1_16>.4s, v<cell_hic0_1_16>.4s
    srshr v11.4s, v<cell_eoc0_1_16>.4s, #3
    addp v<cell_in0_2_16>.4s, v2.4s, v11.4s
    str q<cell_in0_2_16>, [x0, #128]
slothy_zone0_end:
    mov x3, x0
    add x0, sp, #624
    ldp w12, w13, [x3, #40]
    ldp w4, w29, [x3, #16]
    ldp w10, w11, [x3, #24]
    ldp w6, w7, [x3, #32]
    ldp w1, w2, [x3, #0]
    ext v18.16B, v0.16B, v0.16B, #8
    smull2 v19.2D, v18.4S, v3.4S
    ldp w8, w9, [x3, #8]
    smull v20.2D, v1.2S, v4.2S
    ext v21.16B, v1.16B, v1.16B, #8
    smull v22.2D, v0.2S, v3.2S
    ext v23.16B, v1.16B, v5.16B, #8
    smull2 v24.2D, v1.4S, v7.4S
    smlal v19.2D, v18.2S, v3.2S
    smull x24, w4, w10
    smull v18.2D, v18.2S, v4.2S
    smlal v20.2D, v21.2S, v7.2S
    smull x26, w29, w13
    smlal2 v20.2D, v23.4S, v4.4S
    smaddl x24, w29, w12, x24
    smull v25.2D, v0.2S, v4.2S
    smull x27, w6, w13
    sub v26.4S, v0.4S, v23.4S
    smlal2 v18.2D, v21.4S, v3.4S
    smull x28, w7, w13
    smlal2 v18.2D, v1.4S, v4.4S
    ext v27.16B, v4.16B, v7.16B, #8
    smaddl x26, w6, w12, x26
    ext v28.16B, v4.16B, v4.16B, #8
    smlal v24.2D, v5.2S, v7.2S
    smull x14, w1, w8
    sub v21.4S, v21.4S, v5.4S
    sub v28.4S, v28.4S, v7.4S
    smull x15, w1, w9
    smlal2 v25.2D, v0.4S, v3.4S
    sub v29.4S, v3.4S, v27.4S
    smull x16, w1, w10
    add v30.2D, v19.2D, v20.2D
    smull x21, w2, w10
    smaddl x16, w2, w9, x16
    sub w1, w1, w29
    add v31.2D, v22.2D, v18.2D
    smaddl x21, w4, w9, x21
    smlsl2 v18.2D, v26.4S, v28.4S
    smlsl2 v18.2D, v21.4S, v29.4S
    smlsl2 v20.2D, v21.4S, v28.4S
    smlal2 v24.2D, v5.4S, v4.4S
    smaddl x26, w7, w11, x26
    sub w9, w9, w12
    smaddl x15, w2, w8, x15
    ext v21.16B, v21.16B, v26.16B, #8
    smull2 v28.2D, v21.4S, v28.4S
    smaddl x27, w7, w12, x27
    smlsl v31.2D, v26.2S, v29.2S
    sub w10, w10, w13
    ldp w12, w13, [x3, #88]
    smlal v25.2D, v1.2S, v3.2S
    smaddl x21, w29, w11, x21
    sub w2, w2, w6
    ext v29.16B, v29.16B, v29.16B, #8
    smaddl x16, w4, w8, x16
    smull2 v23.2D, v23.4S, v7.4S
    stp q22, q19, [x0, #-320]
    smaddl x24, w6, w11, x24
    ldp w6, w5, [x3, #80]
    smlsl v30.2D, v26.2S, v29.2S
    sub w8, w8, w11
    sub w4, w4, w7
    smlsl2 v30.2D, v26.4S, v29.4S
    add x20, x16, x26
    smsubl x20, w1, w10, x20
    smull2 v19.2D, v12.4S, v10.4S
    smsubl x20, w4, w8, x20
    smull v22.2D, v6.2S, v9.2S
    ext v29.16B, v29.16B, v29.16B, #8
    sub v28.2D, v24.2D, v28.2D
    add x17, x14, x21
    smsubl x20, w2, w9, x20
    add x19, x15, x24
    smsubl x19, w1, w9, x19
    stp x14, x15, [x0, #240]
    add v28.2D, v25.2D, v28.2D
    smlsl v28.2D, v21.2S, v29.2S
    smlsl2 v28.2D, v26.4S, v29.4S
    smsubl x19, w2, w8, x19
    smlal2 v23.2D, v5.4S, v27.4S
    ext v27.16B, v9.16B, v10.16B, #8
    smsubl x21, w2, w10, x21
    smsubl x17, w1, w8, x17
    ldp w1, w2, [x3, #48]
    smull2 v29.2D, v5.4S, v7.4S
    ext v26.16B, v12.16B, v13.16B, #8
    smsubl x24, w4, w10, x24
    ldp w10, w11, [x3, #72]
    stp q25, q31, [x0, #-288]
    smlal v19.2D, v13.2S, v10.2S
    smsubl x21, w4, w9, x21
    ldp w4, w29, [x3, #64]
    ldp w8, w9, [x3, #56]
    smlal2 v22.2D, v6.4S, v8.4S
    smull x22, w6, w13
    smull x23, w5, w13
    ext v31.16B, v6.16B, v6.16B, #8
    sub v25.4S, v8.4S, v27.4S
    smull x15, w2, w10
    smlal v22.2D, v12.2S, v8.2S
    smull x7, w29, w13
    smlal2 v29.2D, v31.4S, v8.4S
    smaddl x25, w5, w12, x22
    sub v21.4S, v6.4S, v26.4S
    smull x14, w4, w10
    smlal v29.2D, v31.2S, v8.2S
    stp x19, x20, [x0, #272]
    stp x16, x17, [x0, #256]
    smull v31.2D, v31.2S, v9.2S
    stp q30, q28, [x0, #-256]
    smaddl x28, w1, w9, x28
    smaddl x28, w2, w8, x28
    ext v28.16B, v6.16B, v12.16B, #8
    smlal v23.2D, v6.2S, v8.2S
    smull x22, w1, w10
    add v24.2D, v24.2D, v22.2D
    sub w10, w10, w13
    smaddl x15, w4, w9, x15
    smull v30.2D, v12.2S, v9.2S
    add x24, x24, x28
    smlal2 v19.2D, v13.4S, v9.4S
    smaddl x19, w2, w9, x22
    smlal2 v31.2D, v28.4S, v8.4S
    sub w2, w2, w6
    add v20.2D, v20.2D, v29.2D
    smaddl x20, w4, w8, x19
    sub w9, w9, w12
    add v18.2D, v18.2D, v23.2D
    smaddl x17, w6, w12, x7
    smlal2 v31.2D, v12.4S, v9.4S
    sub w4, w4, w5
    smlal v30.2D, v26.2S, v10.2S
    smaddl x17, w5, w11, x17
    add x26, x26, x20
    sub v28.4S, v28.4S, v13.4S
    smlal2 v30.2D, v26.4S, v9.4S
    smaddl x27, w1, w8, x27
    add v22.2D, v22.2D, v19.2D
    sub w8, w8, w11
    add x16, x20, x17
    add v23.2D, v23.2D, v31.2D
    smlsl2 v31.2D, v28.4S, v25.4S
    smaddl x15, w29, w11, x15
    smlsl2 v22.2D, v21.4S, v25.4S
    smsubl x13, w2, w9, x16
    smlsl v23.2D, v21.2S, v25.2S
    add v29.2D, v29.2D, v30.2D
    add x21, x21, x27
    stp x21, x24, [x0, #288]
    smsubl x22, w4, w8, x13
    smull2 v26.2D, v26.4S, v10.4S
    stp q24, q23, [x0, #-192]
    ldp w19, w13, [x3, #136]
    sub w1, w1, w29
    add x27, x27, x15
    ext v23.16B, v28.16B, v21.16B, #8
    ldp w7, w5, [x3, #128]
    smsubl x15, w4, w9, x15
    smlsl v22.2D, v23.2S, v25.2S
    smlsl2 v29.2D, v23.4S, v25.4S
    smaddl x16, w29, w12, x14
    ldp w20, w29, [x3, #112]
    smaddl x16, w6, w11, x16
    ldp w21, w11, [x3, #120]
    smlsl v29.2D, v28.2S, v25.2S
    stp q18, q20, [x0, #-224]
    smull v20.2D, v14.2S, v17.2S
    smlal2 v26.2D, v13.4S, v27.4S
    smsubl x27, w1, w8, x27
    stp x26, x27, [x0, #304]
    sub v0.4S, v0.4S, v6.4S
    smsubl x14, w1, w10, x22
    smlal v26.2D, v14.2S, v16.2S
    smull2 v27.2D, v13.4S, v10.4S
    ldp w24, w12, [x3, #96]
    smsubl x15, w2, w10, x15
    ext v18.16B, v9.16B, v9.16B, #8
    add x28, x28, x16
    smsubl x28, w1, w9, x28
    sub v18.4S, v18.4S, v10.4S
    ldp w26, w9, [x3, #104]
    smlsl2 v22.2D, v23.4S, v18.4S
    smlsl2 v31.2D, v21.4S, v18.4S
    smsubl x16, w4, w10, x16
    sub v1.4S, v1.4S, v12.4S
    smull x27, w29, w13
    smlal2 v20.2D, v14.4S, v16.4S
    smsubl x28, w2, w8, x28
    stp q29, q22, [x0, #-160]
    stp x28, x14, [x0, #320]
    smlal v20.2D, v15.2S, v16.2S
    sub w10, w24, w29
    smull2 v22.2D, v15.4S, v11.4S
    smaddl x27, w7, w19, x27
    ext v29.16B, v16.16B, v17.16B, #8
    smlsl2 v30.2D, v28.4S, v18.4S
    smull x28, w7, w13
    ext v18.16B, v14.16B, v15.16B, #8
    smlal v27.2D, v14.2S, v29.2S
    smlal v27.2D, v18.2S, v16.2S
    ext v28.16B, v15.16B, v2.16B, #8
    ext v21.16B, v17.16B, v11.16B, #8
    smull2 v23.2D, v14.4S, v29.4S
    smull x6, w20, w21
    smull x22, w24, w21
    sub w8, w21, w13
    smlal2 v22.2D, v28.4S, v21.4S
    sub v5.4S, v5.4S, v13.4S
    smlal2 v22.2D, v2.4S, v17.4S
    add v31.2D, v31.2D, v26.2D
    smaddl x1, w24, w9, x23
    smlal2 v23.2D, v18.4S, v16.4S
    smaddl x4, w24, w26, x25
    smull2 v25.2D, v18.4S, v29.4S
    sub v3.4S, v3.4S, v8.4S
    sub v8.4S, v8.4S, v16.4S
    sub w25, w26, w11
    smull x24, w12, w21
    smlal2 v23.2D, v15.4S, v17.4S
    sub v7.4S, v7.4S, v10.4S
    add v19.2D, v19.2D, v20.2D
    smaddl x2, w12, w9, x22
    add x15, x15, x4
    smull2 v24.2D, v28.4S, v11.4S
    smaddl x24, w20, w9, x24
    smlal2 v25.2D, v15.4S, v21.4S
    smaddl x24, w29, w11, x24
    smlal2 v25.2D, v28.4S, v17.4S
    smaddl x21, w20, w26, x2
    add v20.2D, v20.2D, v22.2D
    add x14, x4, x24
    smaddl x23, w12, w26, x1
    smlal2 v24.2D, v2.4S, v21.4S
    add x17, x17, x21
    add v26.2D, v26.2D, v23.2D
    add x16, x16, x23
    smaddl x27, w5, w11, x27
    smsubl x22, w10, w25, x14
    sub v4.4S, v4.4S, v9.4S
    sub w2, w12, w7
    ldp w14, w12, [x3, #80]
    sub v28.4S, v14.4S, v28.4S
    sub w9, w9, w19
    sub w4, w20, w5
    smaddl x28, w5, w19, x28
    add x21, x21, x27
    smaddl x26, w29, w19, x6
    add x1, x17, x27
    sub v21.4S, v16.4S, v21.4S
    smull2 v16.2D, v2.4S, v11.4S
    add v23.2D, v23.2D, v24.2D
    add x24, x24, x28
    sub v18.4S, v18.4S, v2.4S
    add x20, x22, x28
    add v30.2D, v30.2D, v27.2D
    stp x27, x28, [x0, #496]
    smlsl v26.2D, v28.2S, v21.2S
    smsubl x21, w2, w9, x21
    sub v29.4S, v29.4S, v11.4S
    smlsl2 v23.2D, v18.4S, v21.4S
    stp x15, x16, [x0, #336]
    smull x29, w5, w13
    add v27.2D, v27.2D, v25.2D
    smlsl2 v20.2D, v28.4S, v21.4S
    ext v21.16B, v29.16B, v21.16B, #8
    sub w6, w12, w5
    smaddl x26, w7, w11, x26
    smlsl2 v20.2D, v18.4S, v21.4S
    sub w27, w14, w7
    str x29, [x0, #512]
    sub v14.4S, v6.4S, v14.4S
    smsubl x21, w4, w25, x21
    smsubl x24, w4, w9, x24
    sub v15.4S, v12.4S, v15.4S
    add x28, x23, x26
    ldp w12, w5, [x3, #88]
    add x26, x26, x29
    smlsl v27.2D, v28.2S, v29.2S
    smsubl x26, w4, w8, x26
    ldp w4, w11, [x3, #112]
    smlsl2 v27.2D, v28.4S, v21.4S
    smsubl x14, w10, w9, x28
    ldp x7, x23, [x0, #320]
    stp q22, q24, [x0, #192]
    ldp q12, q6, [x0, #-192]
    add v22.2D, v19.2D, v22.2D
    smsubl x21, w10, w8, x21
    add x16, x16, x26
    ldp w9, w28, [x3, #64]
    smsubl x24, w2, w8, x24
    sub w13, w5, w13
    smlsl2 v23.2D, v28.4S, v29.4S
    sub v11.4S, v10.4S, v11.4S
    sub w12, w12, w19
    smsubl x10, w2, w25, x14
    sub v17.4S, v9.4S, v17.4S
    ldp q9, q10, [x0, #-160]
    str x21, [x0, #472]
    stp x24, x26, [x0, #480]
    ldp x8, x26, [x0, #288]
    stp x10, x21, [x0, #368]
    add v12.2D, v12.2D, v22.2D
    smlsl v20.2D, v28.2S, v21.2S
    add x21, x21, x23
    add x15, x15, x24
    ldp w5, w2, [x3, #96]
    ldp w19, w25, [x3, #48]
    add x14, x10, x29
    add v25.2D, v25.2D, v16.2D
    sub w4, w9, w4
    sub w29, w28, w11
    smlsl v12.2D, v14.2S, v17.2S
    str q16, [x0, #224]
    ldp w10, w11, [x3, #120]
    smlsl2 v22.2D, v15.4S, v11.4S
    sub v2.4S, v13.4S, v2.4S
    smlsl2 v12.2D, v14.4S, v8.4S
    add v16.2D, v27.2D, v16.2D
    add x26, x26, x16
    smsubl x16, w4, w13, x16
    smlsl v12.2D, v15.2S, v8.2S
    add x24, x8, x15
    ldp w8, w9, [x3, #104]
    smsubl x16, w29, w12, x16
    ldp w23, w28, [x3, #72]
    sub w19, w19, w5
    smlsl v22.2D, v2.2S, v11.2S
    add x5, x7, x14
    smsubl x7, w6, w13, x14
    smsubl x21, w19, w13, x21
    add v10.2D, v20.2D, v10.2D
    sub w2, w25, w2
    smlsl2 v25.2D, v18.4S, v29.4S
    smsubl x15, w2, w13, x15
    ldp w14, w25, [x3, #56]
    sub w11, w28, w11
    ext v29.16B, v14.16B, v14.16B, #8
    ldp q18, q13, [x0, #-224]
    smsubl x15, w4, w12, x15
    smlsl2 v22.2D, v2.4S, v17.4S
    sub w10, w23, w10
    add v9.2D, v9.2D, v16.2D
    smsubl x21, w2, w12, x21
    smlsl2 v16.2D, v2.4S, v11.4S
    ext v21.16B, v15.16B, v15.16B, #8
    smlsl2 v10.2D, v29.4S, v11.4S
    smsubl x21, w4, w11, x21
    stp q23, q25, [x0, #160]
    smsubl x28, w19, w12, x5
    smlsl v10.2D, v29.2S, v11.2S
    add v25.2D, v30.2D, v25.2D
    str q20, [x0, #144]
    smlsl2 v10.2D, v21.4S, v17.4S
    ext v28.16B, v2.16B, v2.16B, #8
    smsubl x21, w29, w10, x21
    smlsl v10.2D, v21.2S, v17.2S
    add v23.2D, v31.2D, v23.2D
    ldp x23, x5, [x0, #304]
    smsubl x28, w2, w11, x28
    sub w8, w14, w8
    smlsl v9.2D, v14.2S, v11.2S
    smsubl x16, w27, w11, x16
    sub w9, w25, w9
    add v13.2D, v13.2D, v25.2D
    smlsl2 v9.2D, v14.4S, v17.4S
    smsubl x24, w19, w8, x24
    add v18.2D, v18.2D, v23.2D
    smlsl2 v23.2D, v14.4S, v11.4S
    add v24.2D, v26.2D, v24.2D
    smsubl x26, w19, w9, x26
    smlsl2 v10.2D, v28.4S, v8.4S
    smlsl2 v13.2D, v29.4S, v8.4S
    smsubl x16, w6, w10, x16
    smsubl x26, w2, w8, x26
    add v6.2D, v6.2D, v24.2D
    add x14, x5, x20
    smlsl v23.2D, v15.2S, v11.2S
    smsubl x25, w27, w13, x20
    add x20, x23, x1
    smlsl v9.2D, v15.2S, v17.2S
    smsubl x25, w6, w12, x25
    smsubl x13, w29, w13, x1
    smlsl2 v24.2D, v28.4S, v11.4S
    stp x25, x7, [x0, #456]
    ldp w1, w25, [x3, #40]
    smsubl x7, w27, w12, x13
    ldp w12, w13, [x3, #136]
    smlsl v24.2D, v28.2S, v11.2S
    smsubl x14, w19, w11, x14
    smlsl2 v9.2D, v15.4S, v8.4S
    smsubl x14, w2, w10, x14
    smlsl2 v25.2D, v21.4S, v11.4S
    smsubl x19, w19, w10, x20
    smlsl v25.2D, v21.2S, v11.2S
    smsubl x20, w2, w9, x19
    ldp w2, w19, [x3, #0]
    sub w12, w1, w12
    smlsl v13.2D, v29.2S, v8.2S
    stp q24, q16, [x0, #112]
    sub w13, w25, w13
    ldp w1, w25, [x3, #96]
    add v11.4S, v7.4S, v11.4S
    smsubl x28, w4, w10, x28
    smlsl2 v23.2D, v15.4S, v17.4S
    add v15.4S, v1.4S, v15.4S
    smlsl v23.2D, v2.2S, v17.2S
    smsubl x7, w6, w11, x7
    smsubl x15, w29, w11, x15
    smlsl v18.2D, v14.2S, v8.2S
    smsubl x15, w27, w10, x15
    ldp w10, w11, [x3, #24]
    stp x16, x7, [x0, #440]
    ldp w16, w7, [x3, #120]
    smlsl v10.2D, v28.2S, v8.2S
    sub w1, w2, w1
    smsubl x2, w4, w8, x20
    add v14.4S, v0.4S, v14.4S
    sub w20, w19, w25
    smlsl2 v23.2D, v2.4S, v8.4S
    smsubl x19, w29, w9, x28
    ext v16.16B, v15.16B, v15.16B, #8
    smlsl2 v6.2D, v29.4S, v17.4S
    ext v24.16B, v14.16B, v14.16B, #8
    smlsl2 v25.2D, v28.4S, v17.4S
    ldp w25, w28, [x3, #112]
    smsubl x4, w4, w9, x14
    smlsl v25.2D, v28.2S, v17.2S
    smsubl x21, w27, w9, x21
    smlsl v6.2D, v29.2S, v17.2S
    sub w11, w11, w7
    add v17.4S, v4.4S, v17.4S
    ldp w14, w7, [x3, #104]
    sub w10, w10, w16
    stp q10, q23, [x0, #48]
    smlsl v27.2D, v14.2S, v11.2S
    smsubl x15, w6, w9, x15
    ldp w16, w9, [x3, #16]
    smlsl v9.2D, v2.2S, v8.2S
    smsubl x29, w29, w8, x4
    stp q25, q22, [x0, #80]
    smlsl2 v20.2D, v24.4S, v11.4S
    smsubl x21, w6, w8, x21
    ldp w6, w4, [x3, #32]
    add v2.4S, v5.4S, v2.4S
    smsubl x22, w1, w11, x22
    smlsl v19.2D, v14.2S, v17.2S
    smsubl x27, w27, w8, x19
    ldp x8, x19, [x0, #336]
    sub w9, w9, w28
    sub w28, w16, w25
    ldp w16, w25, [x3, #8]
    ext v22.16B, v2.16B, v2.16B, #8
    stp x21, x15, [x0, #424]
    ldp w21, w15, [x3, #128]
    sub w25, w25, w7
    sub w7, w16, w14
    ldp x16, x14, [x0, #368]
    smlsl2 v26.2D, v24.4S, v17.4S
    smlsl v26.2D, v24.2S, v17.2S
    smsubl x24, w20, w13, x24
    smlsl2 v9.2D, v2.4S, v11.4S
    str q9, [x0, #32]
    sub w4, w4, w15
    smlsl v20.2D, v24.2S, v11.2S
    smsubl x15, w9, w13, x2
    sub w6, w6, w21
    smlsl2 v18.2D, v14.4S, v11.4S
    smsubl x24, w28, w12, x24
    add v9.4S, v3.4S, v8.4S
    smlsl2 v27.2D, v14.4S, v17.4S
    smlsl2 v20.2D, v16.4S, v17.4S
    smsubl x26, w28, w13, x26
    ldp w2, w21, [x3, #72]
    smlsl2 v6.2D, v21.4S, v8.4S
    ldp q25, q23, [x0, #-256]
    smsubl x26, w9, w12, x26
    smsubl x17, w1, w10, x17
    smlsl v20.2D, v16.2S, v17.2S
    smlsl v18.2D, v15.2S, v11.2S
    smsubl x24, w9, w11, x24
    smlsl2 v12.2D, v15.4S, v11.4S
    smsubl x27, w4, w13, x27
    str x27, [x0, #416]
    smlsl v6.2D, v21.2S, v8.2S
    smsubl x24, w6, w10, x24
    smlsl v27.2D, v15.2S, v17.2S
    smsubl x26, w6, w11, x26
    smlsl2 v13.2D, v16.4S, v11.4S
    smsubl x24, w4, w25, x24
    smlsl v12.2D, v2.2S, v11.2S
    smsubl x27, w6, w12, x15
    smlsl2 v12.2D, v2.4S, v17.4S
    smlsl2 v18.2D, v15.4S, v17.4S
    smsubl x27, w4, w11, x27
    smlsl2 v30.2D, v24.4S, v9.4S
    smsubl x15, w1, w12, x16
    smsubl x16, w1, w13, x14
    smlsl2 v6.2D, v22.4S, v11.4S
    ldp q8, q21, [x0, #-160]
    smsubl x14, w6, w13, x29
    ldp x13, x29, [x0, #272]
    smlsl v6.2D, v22.2S, v11.2S
    stp q12, q6, [x0, #0]
    smsubl x15, w20, w11, x15
    ldp q6, q12, [x0, #-224]
    smlsl2 v20.2D, v22.4S, v9.4S
    smsubl x16, w20, w12, x16
    smlsl v20.2D, v22.2S, v9.2S
    smsubl x11, w28, w11, x16
    smlsl v18.2D, v2.2S, v17.2S
    smsubl x16, w4, w12, x14
    ldp w12, w14, [x3, #24]
    stp x27, x16, [x0, #400]
    ldp x27, x16, [x0, #256]
    smsubl x15, w28, w10, x15
    smlsl2 v19.2D, v14.4S, v9.4S
    smsubl x11, w9, w10, x11
    smlsl2 v26.2D, v16.4S, v9.4S
    sub w12, w12, w2
    smsubl x2, w20, w10, x22
    smlsl2 v18.2D, v2.4S, v9.4S
    sub w22, w14, w21
    ldp x14, x21, [x0, #320]
    smlsl2 v27.2D, v15.4S, v9.4S
    smsubl x26, w4, w10, x26
    stp x24, x26, [x0, #384]
    ldp w10, w24, [x3, #80]
    ldp q10, q29, [x0, #-192]
    smsubl x26, w6, w25, x11
    smlsl v27.2D, v2.2S, v9.2S
    ldp q2, q28, [x0, #-288]
    smlsl v26.2D, v16.2S, v9.2S
    smsubl x11, w4, w7, x26
    ldp w4, w26, [x3, #32]
    add x13, x13, x14
    smlsl v30.2D, v24.2S, v9.2S
    smsubl x14, w9, w25, x15
    add x15, x29, x21
    ldp x29, x21, [x0, #288]
    smlsl v31.2D, v14.2S, v9.2S
    smsubl x6, w6, w7, x14
    add x14, x6, x13
    add v8.2D, v25.2D, v8.2D
    add x6, x11, x15
    smsubl x11, w20, w25, x17
    smlsl v19.2D, v15.2S, v9.2S
    smlsl v13.2D, v16.2S, v11.2S
    add v21.2D, v23.2D, v21.2D
    smsubl x17, w1, w25, x19
    str x6, [x0, #376]
    sub w26, w26, w24
    ldp x19, x6, [x0, #240]
    smsubl x20, w20, w7, x17
    sub w17, w4, w10
    add v27.2D, v27.2D, v8.2D
    ldp w4, w10, [x3, #8]
    smlsl2 v13.2D, v22.4S, v17.4S
    smsubl x24, w28, w25, x2
    ldp w25, w2, [x3, #56]
    sub w10, w10, w2
    sub w2, w4, w25
    smlsl v13.2D, v22.2S, v17.2S
    stp q18, q13, [x0, #-32]
    smsubl x9, w9, w7, x24
    add x24, x19, x29
    ldp w19, w29, [x3, #48]
    ldp w4, w25, [x3, #0]
    smsubl x1, w1, w7, x8
    add x8, x6, x21
    ldp q13, q18, [x0, #-320]
    smsubl x6, w28, w7, x11
    ldp w21, w28, [x3, #16]
    ext v17.16B, v0.16B, v0.16B, #8
    add x7, x20, x8
    ldp w11, w20, [x3, #64]
    sub w4, w4, w19
    add x1, x1, x24
    sub w19, w25, w29
    add v20.2D, v20.2D, v21.2D
    smlsl v8.2D, v0.2S, v7.2S
    smlsl2 v8.2D, v0.4S, v4.4S
    smlsl2 v27.2D, v5.4S, v7.4S
    add v29.2D, v28.2D, v29.2D
    add x25, x27, x23
    add x27, x16, x5
    add v10.2D, v2.2D, v10.2D
    smsubl x29, w4, w2, x24
    smlsl v8.2D, v1.2S, v4.2S
    smsubl x24, w4, w10, x8
    ldp w23, w16, [x3, #88]
    ldp w5, w8, [x3, #40]
    smsubl x24, w19, w2, x24
    stp x29, x24, [x0, #288]
    add x29, x6, x25
    add v19.2D, v19.2D, v10.2D
    add x24, x9, x27
    smlsl v10.2D, v0.2S, v4.2S
    add v26.2D, v26.2D, v29.2D
    smsubl x6, w4, w12, x25
    sub w25, w28, w20
    smlsl2 v29.2D, v17.4S, v4.4S
    smsubl x9, w19, w10, x6
    sub w6, w21, w11
    add v6.2D, v13.2D, v6.2D
    ext v13.16B, v1.16B, v1.16B, #8
    smsubl x27, w4, w22, x27
    smlsl2 v10.2D, v0.4S, v3.4S
    sub w20, w5, w23
    smlsl2 v19.2D, v1.4S, v7.4S
    smsubl x27, w19, w12, x27
    smsubl x28, w6, w2, x9
    add v12.2D, v18.2D, v12.2D
    sub w21, w8, w16
    smsubl x27, w6, w10, x27
    smlsl v10.2D, v1.2S, v3.2S
    smlsl2 v21.2D, v17.4S, v7.4S
    smsubl x27, w25, w2, x27
    smlsl v19.2D, v5.2S, v7.2S
    add v30.2D, v30.2D, v12.2D
    smsubl x11, w4, w20, x13
    smlsl v29.2D, v17.2S, v4.2S
    smsubl x9, w4, w21, x15
    add v31.2D, v31.2D, v6.2D
    ext v18.16B, v5.16B, v5.16B, #8
    smsubl x5, w19, w22, x11
    smsubl x23, w19, w20, x9
    smlsl v21.2D, v17.2S, v7.2S
    smlsl2 v31.2D, v0.4S, v7.4S
    smsubl x15, w6, w21, x7
    smsubl x8, w19, w21, x1
    smlsl2 v29.2D, v13.4S, v3.4S
    smsubl x16, w6, w12, x5
    smlsl2 v21.2D, v13.4S, v4.4S
    smlsl2 v30.2D, v13.4S, v7.4S
    smsubl x13, w6, w22, x23
    smlsl2 v8.2D, v1.4S, v3.4S
    smsubl x4, w6, w20, x8
    smlsl v21.2D, v13.2S, v4.2S
    smsubl x11, w25, w10, x16
    stp x28, x27, [x0, #304]
    smsubl x9, w25, w22, x4
    smlsl v30.2D, v13.2S, v7.2S
    smlsl2 v12.2D, v17.4S, v3.4S
    smsubl x7, w25, w12, x13
    smlsl v6.2D, v0.2S, v3.2S
    smsubl x16, w25, w21, x29
    smlsl2 v30.2D, v18.4S, v4.4S
    smsubl x28, w17, w2, x11
    smlsl v12.2D, v17.2S, v3.2S
    stp q6, q12, [x0, #-224]
    smsubl x15, w25, w20, x15
    smsubl x19, w17, w10, x7
    smlsl v30.2D, v18.2S, v4.2S
    smlsl v31.2D, v1.2S, v7.2S
    smsubl x1, w17, w12, x9
    smlsl2 v31.2D, v1.4S, v4.4S
    smsubl x15, w17, w22, x15
    smsubl x5, w17, w21, x24
    smlsl v31.2D, v5.2S, v4.2S
    smlsl2 v21.2D, v18.4S, v3.4S
    smsubl x23, w26, w2, x19
    stp x28, x23, [x0, #320]
    smlsl2 v26.2D, v18.4S, v7.4S
    stp q27, q20, [x0, #-64]
    smlsl v21.2D, v18.2S, v3.2S
    smsubl x19, w26, w21, x14
    str x19, [x0, #368]
    smsubl x21, w26, w10, x1
    smlsl2 v31.2D, v5.4S, v3.4S
    stp q31, q30, [x0, #-128]
    smlsl2 v19.2D, v5.4S, v4.4S
    smsubl x15, w26, w12, x15
    stp x21, x15, [x0, #336]
    smsubl x16, w17, w20, x16
    smlsl v26.2D, v18.2S, v7.2S
    stp q19, q26, [x0, #-96]
    smsubl x17, w26, w20, x5
    smlsl v29.2D, v13.2S, v3.2S
    stp q10, q29, [x0, #-192]
    smsubl x16, w26, w22, x16
    stp x16, x17, [x0, #352]
    smlsl v8.2D, v5.2S, v3.2S
    stp q8, q21, [x0, #-160]
    mov x0, x30
    // Recover and normalize signed columns 0 through 35.
    add x1, sp, #560
    add x2, sp, #864
slothy_zone1_begin:
    ldp x<cell_even0>, x<cell_odd0>, [x1, #-256]
    ldp x<cell_total0>, x<cell_total1>, [x2, #0]
    sub x<cell_sumdiff0>, x<cell_total0>, x<cell_odd0>
    sub x<cell_mix0>, x<cell_sumdiff0>, x<cell_even0>
    and x<cell_low0>, x<cell_mix0>, #0x1fffffff
    ldp x<cell_even1>, x<cell_odd1>, [x1, #-240]
    sub x<cell_sumdiff1>, x<cell_total1>, x<cell_odd1>
    add x<cell_first1>, x<cell_even1>, x<cell_odd0>
    add x5, x<cell_even0>, x<cell_low0>, lsl #29
    sub x<cell_mix1>, x<cell_sumdiff1>, x<cell_even1>
    and x<cell_low1>, x<cell_mix1>, #0x1fffffff
    add x<cell_second1>, x<cell_first1>, x<cell_mix0>, asr #29
    add x<cell_full1>, x<cell_second1>, x<cell_low1>, lsl #29
    and x6, x5, #0x3ffffffffffffff
    ldp x<cell_total2>, x<cell_total3>, [x2, #16]
    add x5, x<cell_full1>, x5, asr #58
    ldp x<cell_even2>, x<cell_odd2>, [x1, #-224]
    add x<cell_first2>, x<cell_even2>, x<cell_odd1>
    sub x<cell_sumdiff2>, x<cell_total2>, x<cell_odd2>
    add x<cell_second2>, x<cell_first2>, x<cell_mix1>, asr #29
    sub x<cell_mix2>, x<cell_sumdiff2>, x<cell_even2>
    and x<cell_low2>, x<cell_mix2>, #0x1fffffff
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #52
    add x<cell_full2>, x<cell_second2>, x<cell_low2>, lsl #29
    add x5, x<cell_full2>, x5, asr #58
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #0]
    ldp x<cell_even3>, x<cell_odd3>, [x1, #-208]
    sub x<cell_sumdiff3>, x<cell_total3>, x<cell_odd3>
    add x<cell_first3>, x<cell_even3>, x<cell_odd2>
    sub x<cell_mix3>, x<cell_sumdiff3>, x<cell_even3>
    and x<cell_low3>, x<cell_mix3>, #0x1fffffff
    add x<cell_second3>, x<cell_first3>, x<cell_mix2>, asr #29
    ubfx x6, x5, #12, #46
    ldp x<cell_total4>, x<cell_total5>, [x2, #32]
    add x<cell_full3>, x<cell_second3>, x<cell_low3>, lsl #29
    add x5, x<cell_full3>, x5, asr #58
    ldp x<cell_even4>, x<cell_odd4>, [x1, #-192]
    sub x<cell_sumdiff4>, x<cell_total4>, x<cell_odd4>
    add x<cell_first4>, x<cell_even4>, x<cell_odd3>
    sub x<cell_mix4>, x<cell_sumdiff4>, x<cell_even4>
    and x<cell_low4>, x<cell_mix4>, #0x1fffffff
    orr x7, x6, x5, lsl #46
    add x<cell_second4>, x<cell_first4>, x<cell_mix3>, asr #29
    ubfx x6, x5, #18, #40
    add x<cell_full4>, x<cell_second4>, x<cell_low4>, lsl #29
    add x5, x<cell_full4>, x5, asr #58
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #16]
    ldp x<cell_even5>, x<cell_odd5>, [x1, #-176]
    sub x<cell_sumdiff5>, x<cell_total5>, x<cell_odd5>
    sub x<cell_mix5>, x<cell_sumdiff5>, x<cell_even5>
    and x<cell_low5>, x<cell_mix5>, #0x1fffffff
    add x<cell_first5>, x<cell_even5>, x<cell_odd4>
    add x<cell_second5>, x<cell_first5>, x<cell_mix4>, asr #29
    ubfx x6, x5, #24, #34
    add x<cell_full5>, x<cell_second5>, x<cell_low5>, lsl #29
    add x5, x<cell_full5>, x5, asr #58
    ldp x<cell_total6>, x<cell_total7>, [x2, #48]
    orr x7, x6, x5, lsl #34
    ldp x<cell_even6>, x<cell_odd6>, [x1, #-160]
    sub x<cell_sumdiff6>, x<cell_total6>, x<cell_odd6>
    sub x<cell_mix6>, x<cell_sumdiff6>, x<cell_even6>
    add x<cell_first6>, x<cell_even6>, x<cell_odd5>
    add x<cell_second6>, x<cell_first6>, x<cell_mix5>, asr #29
    and x<cell_low6>, x<cell_mix6>, #0x1fffffff
    ubfx x6, x5, #30, #28
    add x<cell_full6>, x<cell_second6>, x<cell_low6>, lsl #29
    add x5, x<cell_full6>, x5, asr #58
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #32]
    ldp x<cell_even7>, x<cell_odd7>, [x1, #-144]
    sub x<cell_sumdiff7>, x<cell_total7>, x<cell_odd7>
    sub x<cell_mix7>, x<cell_sumdiff7>, x<cell_even7>
    add x<cell_first7>, x<cell_even7>, x<cell_odd6>
    add x<cell_second7>, x<cell_first7>, x<cell_mix6>, asr #29
    and x<cell_low7>, x<cell_mix7>, #0x1fffffff
    ubfx x6, x5, #36, #22
    add x<cell_full7>, x<cell_second7>, x<cell_low7>, lsl #29
    ldp x<cell_total8>, x<cell_total9>, [x2, #64]
    add x5, x<cell_full7>, x5, asr #58
    ldp x<cell_even8>, x<cell_odd8>, [x1, #-128]
    sub x<cell_sumdiff8>, x<cell_total8>, x<cell_odd8>
    sub x<cell_mix8>, x<cell_sumdiff8>, x<cell_even8>
    add x<cell_first8>, x<cell_even8>, x<cell_odd7>
    orr x7, x6, x5, lsl #22
    and x<cell_low8>, x<cell_mix8>, #0x1fffffff
    add x<cell_second8>, x<cell_first8>, x<cell_mix7>, asr #29
    ubfx x6, x5, #42, #16
    add x<cell_full8>, x<cell_second8>, x<cell_low8>, lsl #29
    add x5, x<cell_full8>, x5, asr #58
    orr x6, x6, x5, lsl #16
    stp x7, x6, [x0, #48]
    ldp x<cell_even9>, x<cell_odd9>, [x1, #-112]
    sub x<cell_sumdiff9>, x<cell_total9>, x<cell_odd9>
    add x<cell_first9>, x<cell_even9>, x<cell_odd8>
    sub x<cell_mix9>, x<cell_sumdiff9>, x<cell_even9>
    and x<cell_low9>, x<cell_mix9>, #0x1fffffff
    add x<cell_second9>, x<cell_first9>, x<cell_mix8>, asr #29
    add x<cell_full9>, x<cell_second9>, x<cell_low9>, lsl #29
    ldp x<cell_even10>, x<cell_odd10>, [x1, #-96]
    ldp x<cell_total10>, x<cell_total11>, [x2, #80]
    ubfx x6, x5, #48, #10
    add x5, x<cell_full9>, x5, asr #58
    sub x<cell_sumdiff10>, x<cell_total10>, x<cell_odd10>
    orr x7, x6, x5, lsl #10
    add x<cell_first10>, x<cell_even10>, x<cell_odd9>
    add x<cell_second10>, x<cell_first10>, x<cell_mix9>, asr #29
    sub x<cell_mix10>, x<cell_sumdiff10>, x<cell_even10>
    and x<cell_low10>, x<cell_mix10>, #0x1fffffff
    add x<cell_full10>, x<cell_second10>, x<cell_low10>, lsl #29
    ldp x<cell_even11>, x3, [x1, #-80]
    ubfx x6, x5, #54, #4
    add x<cell_first11>, x<cell_even11>, x<cell_odd10>
    add x<cell_second11>, x<cell_first11>, x<cell_mix10>, asr #29
    sub x<cell_sumdiff11>, x<cell_total11>, x3
    add x5, x<cell_full10>, x5, asr #58
    sub x4, x<cell_sumdiff11>, x<cell_even11>
    and x<cell_low11>, x4, #0x1fffffff
    add x<cell_full11>, x<cell_second11>, x<cell_low11>, lsl #29
    bfi x6, x5, #4, #58
    add x5, x<cell_full11>, x5, asr #58
    orr x6, x6, x5, lsl #62
    stp x7, x6, [x0, #64]
    ubfx x6, x5, #2, #56
slothy_zone1_end:
slothy_zone2_begin:
    ldp x<cell_even12>, x<cell_odd12>, [x1, #-64]
    ldp x<cell_total12>, x<cell_total13>, [x2, #96]
    sub x<cell_sumdiff12>, x<cell_total12>, x<cell_odd12>
    sub x<cell_mix12>, x<cell_sumdiff12>, x<cell_even12>
    add x<cell_first12>, x<cell_even12>, x3
    and x<cell_low12>, x<cell_mix12>, #0x1fffffff
    add x<cell_second12>, x<cell_first12>, x4, asr #29
    ldp x<cell_even13>, x<cell_odd13>, [x1, #-48]
    add x<cell_full12>, x<cell_second12>, x<cell_low12>, lsl #29
    add x5, x<cell_full12>, x5, asr #58
    sub x<cell_sumdiff13>, x<cell_total13>, x<cell_odd13>
    sub x<cell_mix13>, x<cell_sumdiff13>, x<cell_even13>
    and x<cell_low13>, x<cell_mix13>, #0x1fffffff
    orr x7, x6, x5, lsl #56
    add x<cell_first13>, x<cell_even13>, x<cell_odd12>
    add x<cell_second13>, x<cell_first13>, x<cell_mix12>, asr #29
    add x<cell_full13>, x<cell_second13>, x<cell_low13>, lsl #29
    ubfx x6, x5, #8, #50
    add x5, x<cell_full13>, x5, asr #58
    orr x6, x6, x5, lsl #50
    stp x7, x6, [x0, #80]
    ldp x<cell_total14>, x<cell_total15>, [x2, #112]
    ldp x<cell_even14>, x<cell_odd14>, [x1, #-32]
    sub x<cell_sumdiff14>, x<cell_total14>, x<cell_odd14>
    add x<cell_first14>, x<cell_even14>, x<cell_odd13>
    add x<cell_second14>, x<cell_first14>, x<cell_mix13>, asr #29
    sub x<cell_mix14>, x<cell_sumdiff14>, x<cell_even14>
    and x<cell_low14>, x<cell_mix14>, #0x1fffffff
    add x<cell_full14>, x<cell_second14>, x<cell_low14>, lsl #29
    ubfx x6, x5, #14, #44
    ldp x<cell_even15>, x<cell_odd15>, [x1, #-16]
    sub x<cell_sumdiff15>, x<cell_total15>, x<cell_odd15>
    add x5, x<cell_full14>, x5, asr #58
    add x<cell_first15>, x<cell_even15>, x<cell_odd14>
    add x<cell_second15>, x<cell_first15>, x<cell_mix14>, asr #29
    orr x7, x6, x5, lsl #44
    sub x<cell_mix15>, x<cell_sumdiff15>, x<cell_even15>
    and x<cell_low15>, x<cell_mix15>, #0x1fffffff
    add x<cell_full15>, x<cell_second15>, x<cell_low15>, lsl #29
    ubfx x6, x5, #20, #38
    add x5, x<cell_full15>, x5, asr #58
    orr x6, x6, x5, lsl #38
    stp x7, x6, [x0, #96]
    ldp x<cell_total16>, x<cell_total17>, [x2, #128]
    ldp x<cell_even16>, x<cell_odd16>, [x1, #0]
    sub x<cell_sumdiff16>, x<cell_total16>, x<cell_odd16>
    sub x<cell_mix16>, x<cell_sumdiff16>, x<cell_even16>
    add x<cell_first16>, x<cell_even16>, x<cell_odd15>
    add x<cell_second16>, x<cell_first16>, x<cell_mix15>, asr #29
    and x<cell_low16>, x<cell_mix16>, #0x1fffffff
    ubfx x6, x5, #26, #32
    add x<cell_full16>, x<cell_second16>, x<cell_low16>, lsl #29
    add x5, x<cell_full16>, x5, asr #58
    orr x7, x6, x5, lsl #32
    ldp x<cell_even17>, x<cell_odd17>, [x1, #16]
    add x<cell_first17>, x<cell_even17>, x<cell_odd16>
    sub x<cell_sumdiff17>, x<cell_total17>, x<cell_odd17>
    sub x<cell_mix17>, x<cell_sumdiff17>, x<cell_even17>
    and x<cell_low17>, x<cell_mix17>, #0x1fffffff
    add x<cell_second17>, x<cell_first17>, x<cell_mix16>, asr #29
    add x<cell_full17>, x<cell_second17>, x<cell_low17>, lsl #29
    ubfx x6, x5, #32, #26
    add x5, x<cell_full17>, x5, asr #58
    orr x6, x6, x5, lsl #26
    stp x7, x6, [x0, #112]
    ldp x<cell_even18>, x<cell_odd18>, [x1, #32]
    ldp x<cell_total18>, x<cell_total19>, [x2, #144]
    sub x<cell_sumdiff18>, x<cell_total18>, x<cell_odd18>
    add x<cell_first18>, x<cell_even18>, x<cell_odd17>
    add x<cell_second18>, x<cell_first18>, x<cell_mix17>, asr #29
    sub x<cell_mix18>, x<cell_sumdiff18>, x<cell_even18>
    and x<cell_low18>, x<cell_mix18>, #0x1fffffff
    add x<cell_full18>, x<cell_second18>, x<cell_low18>, lsl #29
    ubfx x6, x5, #38, #20
    add x5, x<cell_full18>, x5, asr #58
    ldp x<cell_even19>, x<cell_odd19>, [x1, #48]
    sub x<cell_sumdiff19>, x<cell_total19>, x<cell_odd19>
    sub x<cell_mix19>, x<cell_sumdiff19>, x<cell_even19>
    orr x7, x6, x5, lsl #20
    add x<cell_first19>, x<cell_even19>, x<cell_odd18>
    and x<cell_low19>, x<cell_mix19>, #0x1fffffff
    add x<cell_second19>, x<cell_first19>, x<cell_mix18>, asr #29
    add x<cell_full19>, x<cell_second19>, x<cell_low19>, lsl #29
    ubfx x6, x5, #44, #14
    add x5, x<cell_full19>, x5, asr #58
    orr x6, x6, x5, lsl #14
    stp x7, x6, [x0, #128]
    ldp x<cell_total20>, x<cell_total21>, [x2, #160]
    ldp x<cell_even20>, x<cell_odd20>, [x1, #64]
    sub x<cell_sumdiff20>, x<cell_total20>, x<cell_odd20>
    add x<cell_first20>, x<cell_even20>, x<cell_odd19>
    sub x<cell_mix20>, x<cell_sumdiff20>, x<cell_even20>
    and x<cell_low20>, x<cell_mix20>, #0x1fffffff
    add x<cell_second20>, x<cell_first20>, x<cell_mix19>, asr #29
    add x<cell_full20>, x<cell_second20>, x<cell_low20>, lsl #29
    ubfx x6, x5, #50, #8
    ldp x<cell_even21>, x<cell_odd21>, [x1, #80]
    add x5, x<cell_full20>, x5, asr #58
    sub x<cell_sumdiff21>, x<cell_total21>, x<cell_odd21>
    sub x<cell_mix21>, x<cell_sumdiff21>, x<cell_even21>
    orr x7, x6, x5, lsl #8
    add x<cell_first21>, x<cell_even21>, x<cell_odd20>
    add x<cell_second21>, x<cell_first21>, x<cell_mix20>, asr #29
    and x<cell_low21>, x<cell_mix21>, #0x1fffffff
    ldp x<cell_even22>, x<cell_odd22>, [x1, #96]
    add x<cell_full21>, x<cell_second21>, x<cell_low21>, lsl #29
    ubfx x6, x5, #56, #2
    ldp x<cell_total22>, x<cell_total23>, [x2, #176]
    sub x<cell_sumdiff22>, x<cell_total22>, x<cell_odd22>
    add x5, x<cell_full21>, x5, asr #58
    sub x<cell_mix22>, x<cell_sumdiff22>, x<cell_even22>
    and x<cell_low22>, x<cell_mix22>, #0x1fffffff
    add x<cell_first22>, x<cell_even22>, x<cell_odd21>
    add x<cell_second22>, x<cell_first22>, x<cell_mix21>, asr #29
    add x<cell_full22>, x<cell_second22>, x<cell_low22>, lsl #29
    bfi x6, x5, #2, #58
    add x5, x<cell_full22>, x5, asr #58
    orr x6, x6, x5, lsl #60
    stp x7, x6, [x0, #144]
    ldp x<cell_even23>, x3, [x1, #112]
    sub x<cell_sumdiff23>, x<cell_total23>, x3
    add x<cell_first23>, x<cell_even23>, x<cell_odd22>
    sub x4, x<cell_sumdiff23>, x<cell_even23>
    and x<cell_low23>, x4, #0x1fffffff
    add x<cell_second23>, x<cell_first23>, x<cell_mix22>, asr #29
    ubfx x6, x5, #4, #54
    add x<cell_full23>, x<cell_second23>, x<cell_low23>, lsl #29
    add x5, x<cell_full23>, x5, asr #58
    orr x7, x6, x5, lsl #54
    ubfx x6, x5, #10, #48
slothy_zone2_end:
slothy_zone3_begin:
    ldp x<cell_even24>, x<cell_odd24>, [x1, #128]
    ldp x<cell_total24>, x<cell_total25>, [x2, #192]
    sub x<cell_sumdiff24>, x<cell_total24>, x<cell_odd24>
    sub x<cell_mix24>, x<cell_sumdiff24>, x<cell_even24>
    add x<cell_first24>, x<cell_even24>, x3
    and x<cell_low24>, x<cell_mix24>, #0x1fffffff
    add x<cell_second24>, x<cell_first24>, x4, asr #29
    add x<cell_full24>, x<cell_second24>, x<cell_low24>, lsl #29
    add x5, x<cell_full24>, x5, asr #58
    orr x6, x6, x5, lsl #48
    stp x7, x6, [x0, #160]
    ldp x<cell_even25>, x<cell_odd25>, [x1, #144]
    sub x<cell_sumdiff25>, x<cell_total25>, x<cell_odd25>
    add x<cell_first25>, x<cell_even25>, x<cell_odd24>
    sub x<cell_mix25>, x<cell_sumdiff25>, x<cell_even25>
    add x<cell_second25>, x<cell_first25>, x<cell_mix24>, asr #29
    ubfx x6, x5, #16, #42
    and x<cell_low25>, x<cell_mix25>, #0x1fffffff
    add x<cell_full25>, x<cell_second25>, x<cell_low25>, lsl #29
    ldp x<cell_total26>, x<cell_total27>, [x2, #208]
    ldp x<cell_even26>, x<cell_odd26>, [x1, #160]
    sub x<cell_sumdiff26>, x<cell_total26>, x<cell_odd26>
    add x5, x<cell_full25>, x5, asr #58
    add x<cell_first26>, x<cell_even26>, x<cell_odd25>
    add x<cell_second26>, x<cell_first26>, x<cell_mix25>, asr #29
    orr x7, x6, x5, lsl #42
    sub x<cell_mix26>, x<cell_sumdiff26>, x<cell_even26>
    and x<cell_low26>, x<cell_mix26>, #0x1fffffff
    add x<cell_full26>, x<cell_second26>, x<cell_low26>, lsl #29
    ubfx x6, x5, #22, #36
    add x5, x<cell_full26>, x5, asr #58
    orr x6, x6, x5, lsl #36
    stp x7, x6, [x0, #176]
    ldp x<cell_even27>, x<cell_odd27>, [x1, #176]
    sub x<cell_sumdiff27>, x<cell_total27>, x<cell_odd27>
    sub x<cell_mix27>, x<cell_sumdiff27>, x<cell_even27>
    add x<cell_first27>, x<cell_even27>, x<cell_odd26>
    add x<cell_second27>, x<cell_first27>, x<cell_mix26>, asr #29
    and x<cell_low27>, x<cell_mix27>, #0x1fffffff
    ubfx x6, x5, #28, #30
    add x<cell_full27>, x<cell_second27>, x<cell_low27>, lsl #29
    ldp x<cell_total28>, x<cell_total29>, [x2, #224]
    add x5, x<cell_full27>, x5, asr #58
    ldp x<cell_even28>, x<cell_odd28>, [x1, #192]
    sub x<cell_sumdiff28>, x<cell_total28>, x<cell_odd28>
    sub x<cell_mix28>, x<cell_sumdiff28>, x<cell_even28>
    orr x7, x6, x5, lsl #30
    add x<cell_first28>, x<cell_even28>, x<cell_odd27>
    add x<cell_second28>, x<cell_first28>, x<cell_mix27>, asr #29
    and x<cell_low28>, x<cell_mix28>, #0x1fffffff
    ubfx x6, x5, #34, #24
    add x<cell_full28>, x<cell_second28>, x<cell_low28>, lsl #29
    add x5, x<cell_full28>, x5, asr #58
    orr x6, x6, x5, lsl #24
    stp x7, x6, [x0, #192]
    ldp x<cell_even29>, x<cell_odd29>, [x1, #208]
    sub x<cell_sumdiff29>, x<cell_total29>, x<cell_odd29>
    sub x<cell_mix29>, x<cell_sumdiff29>, x<cell_even29>
    add x<cell_first29>, x<cell_even29>, x<cell_odd28>
    add x<cell_second29>, x<cell_first29>, x<cell_mix28>, asr #29
    and x<cell_low29>, x<cell_mix29>, #0x1fffffff
    add x<cell_full29>, x<cell_second29>, x<cell_low29>, lsl #29
    ubfx x6, x5, #40, #18
    add x5, x<cell_full29>, x5, asr #58
    ldp x<cell_even30>, x<cell_odd30>, [x1, #224]
    ldp x<cell_total30>, x<cell_total31>, [x2, #240]
    sub x<cell_sumdiff30>, x<cell_total30>, x<cell_odd30>
    add x<cell_first30>, x<cell_even30>, x<cell_odd29>
    add x<cell_second30>, x<cell_first30>, x<cell_mix29>, asr #29
    orr x7, x6, x5, lsl #18
    sub x<cell_mix30>, x<cell_sumdiff30>, x<cell_even30>
    and x<cell_low30>, x<cell_mix30>, #0x1fffffff
    add x<cell_full30>, x<cell_second30>, x<cell_low30>, lsl #29
    ubfx x6, x5, #46, #12
    add x5, x<cell_full30>, x5, asr #58
    orr x6, x6, x5, lsl #12
    stp x7, x6, [x0, #208]
    ldp x<cell_even31>, x<cell_odd31>, [x1, #240]
    sub x<cell_sumdiff31>, x<cell_total31>, x<cell_odd31>
    sub x<cell_mix31>, x<cell_sumdiff31>, x<cell_even31>
    add x<cell_first31>, x<cell_even31>, x<cell_odd30>
    add x<cell_second31>, x<cell_first31>, x<cell_mix30>, asr #29
    and x<cell_low31>, x<cell_mix31>, #0x1fffffff
    ldp x<cell_even32>, x<cell_odd32>, [x1, #256]
    add x<cell_full31>, x<cell_second31>, x<cell_low31>, lsl #29
    ldp x<cell_total32>, x<cell_total33>, [x2, #256]
    sub x<cell_sumdiff32>, x<cell_total32>, x<cell_odd32>
    ubfx x6, x5, #52, #6
    add x5, x<cell_full31>, x5, asr #58
    add x<cell_first32>, x<cell_even32>, x<cell_odd31>
    add x<cell_second32>, x<cell_first32>, x<cell_mix31>, asr #29
    sub x<cell_mix32>, x<cell_sumdiff32>, x<cell_even32>
    and x<cell_low32>, x<cell_mix32>, #0x1fffffff
    orr x7, x6, x5, lsl #6
    ldp x<cell_even33>, x<cell_odd33>, [x1, #272]
    sub x<cell_sumdiff33>, x<cell_total33>, x<cell_odd33>
    sub x<cell_mix33>, x<cell_sumdiff33>, x<cell_even33>
    add x<cell_full32>, x<cell_second32>, x<cell_low32>, lsl #29
    add x<cell_first33>, x<cell_even33>, x<cell_odd32>
    add x5, x<cell_full32>, x5, asr #58
    add x<cell_second33>, x<cell_first33>, x<cell_mix32>, asr #29
    and x<cell_low33>, x<cell_mix33>, #0x1fffffff
    add x<cell_full33>, x<cell_second33>, x<cell_low33>, lsl #29
    and x6, x5, #0x3ffffffffffffff
    add x5, x<cell_full33>, x5, asr #58
    orr x6, x6, x5, lsl #58
    stp x7, x6, [x0, #224]
    ldp x<cell_even34>, x<cell_odd34>, [x1, #288]
    ldr x<cell_total34>, [x2, #272]
    sub x<cell_sumdiff34>, x<cell_total34>, x<cell_odd34>
    sub x<cell_mix34>, x<cell_sumdiff34>, x<cell_even34>
    and x<cell_low34>, x<cell_mix34>, #0x1fffffff
    add x<cell_first34>, x<cell_even34>, x<cell_odd33>
    add x<cell_second34>, x<cell_first34>, x<cell_mix33>, asr #29
    add x<cell_full34>, x<cell_second34>, x<cell_low34>, lsl #29
    ubfx x6, x5, #6, #52
    add x5, x<cell_full34>, x5, asr #58
    add x<cell_combined>, x<cell_odd34>, x<cell_mix34>, asr #29
    orr x7, x6, x5, lsl #52
    ubfx x6, x5, #12, #46
    add x5, x<cell_combined>, x5, asr #58
    orr x6, x6, x5, lsl #46
    stp x7, x6, [x0, #240]
slothy_zone3_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x28, [sp, #64]
    ldp x29, x30, [sp, #80]
    ldp d8, d9, [sp, #96]
    ldp d10, d11, [sp, #112]
    ldp d12, d13, [sp, #128]
    ldp d14, d15, [sp, #144]
    add sp, sp, #1152
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
