// @id: mull_2048bits__16
// @tags: karatsuba, short9, signed-digits, radix58, grouped-projection
// @parent: mull_2048bits__14
// @note: Use 18 signed digit pairs per raw product, then fold signed carries into the full result.
// @wide-recipe: short9-pairs 58 18 1 1 2 1 2 8
// @region-live-gprs: x3, x4, x5, x6, x7
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05

// The public operands and result are disjoint, little-endian and eight-byte aligned.
// Use 36 centered pairs with 29 and 29 bits in radix U=2^58.
// Each digit is its signed bit field plus the sign bit of the prior uncorrected field.
// The short top field is unsigned. Every adjacent carry therefore cancels exactly.
// E and O are diagonal products. S multiplies pair sums. All three use 64-bit residues.
// The 18-pair kernel comes from the recorded 8192-bit archive with unchanged instructions.
// For 29/29, E and O in one input cannot both be +2^28 or both be -2^28.
// The raw sign of E added to O excludes these endpoints. Thus |E+O| <= 2^29-1.
// Every four-term signed combination fits 32 bits. The 29/28 bound is smaller.
// T[i]=E[i]+2^(58-log2(U))*O[i-1] and M[i]=S[i]-E[i]-O[i] are signed 64-bit.
// |T| and |M| are at most 72*2^56. Adding one split digit and carry still fits.
// Split M at log2(U)-29. Merge its low part above bit 28 and propagate the high part.
// Pair 35 starts at bit 2030. Its odd digit is zero, so column 70 ends the result.
// Stack [0,160) saves X19-X30 and D8-D15. [160,176) protects the output pointer.
// [176,1472) holds prepared rows. [1472,4016) holds EO and S products.
// The two 18-pair halves L,H are joined with D=(A0-A1)*(B0-B1) in each channel.
// At each residue j below 18, share L[j+18]+H[j]. Subtract D[j] and D[j+18]
// after adding L[j] and H[j+18], respectively. Missing degree 35 is zero.
// The prepared rows are dead when the 36 central EO and S coordinates replace them.
.text
.p2align 6
.global mul2048
.type mul2048, %function
mul2048:
    sub sp, sp, #4016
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
    str x0, [sp, #160]
    // Form both halves and their differences before releasing the input words.
    add x0, sp, #176
slothy_zone0_begin:
    ldp x<cell_word0_0>, x<cell_word0_1>, [x1, #0]
    lsl x<cell_part_c0_0_0_0>, x<cell_word0_0>, #3
    dup v<cell_tmpc0_0_0>.2d, x<cell_part_c0_0_0_0>
    extr x<cell_part_c0_0_0_1>, x<cell_word0_1>, x<cell_word0_0>, #55
    ins v<cell_tmpc0_0_0>.d[1], x<cell_part_c0_0_0_1>
    ushr v<cell_hic0_0_0>.2d, v<cell_tmpc0_0_0>.2d, #29
    trn1 v<cell_eoc0_0_0>.4s, v<cell_tmpc0_0_0>.4s, v<cell_hic0_0_0>.4s
    srshr v<cell_in0_0_0>.4s, v<cell_eoc0_0_0>.4s, #3
    ldp x<cell_word0_16>, x<cell_word0_17>, [x1, #128]
    extr x<cell_part_c1_0_0_0>, x<cell_word0_17>, x<cell_word0_16>, #17
    dup v<cell_tmpc1_0_0>.2d, x<cell_part_c1_0_0_0>
    ldp x<cell_word0_18>, x<cell_word0_19>, [x1, #144]
    extr x<cell_part_c1_0_0_1>, x<cell_word0_18>, x<cell_word0_17>, #11
    ins v<cell_tmpc1_0_0>.d[1], x<cell_part_c1_0_0_1>
    ushr v<cell_hic1_0_0>.2d, v<cell_tmpc1_0_0>.2d, #29
    trn1 v<cell_eoc1_0_0>.4s, v<cell_tmpc1_0_0>.4s, v<cell_hic1_0_0>.4s
    srshr v<cell_in1_0_0>.4s, v<cell_eoc1_0_0>.4s, #3
    ldp x<cell_word1_0>, x<cell_word1_1>, [x2, #0]
    lsl x<cell_part_c0_1_0_0>, x<cell_word1_0>, #3
    dup v<cell_tmpc0_1_0>.2d, x<cell_part_c0_1_0_0>
    extr x<cell_part_c0_1_0_1>, x<cell_word1_1>, x<cell_word1_0>, #55
    ins v<cell_tmpc0_1_0>.d[1], x<cell_part_c0_1_0_1>
    ushr v<cell_hic0_1_0>.2d, v<cell_tmpc0_1_0>.2d, #29
    trn1 v<cell_eoc0_1_0>.4s, v<cell_tmpc0_1_0>.4s, v<cell_hic0_1_0>.4s
    srshr v<cell_in0_1_0>.4s, v<cell_eoc0_1_0>.4s, #3
    ldp x<cell_word1_16>, x<cell_word1_17>, [x2, #128]
    extr x<cell_part_c1_1_0_0>, x<cell_word1_17>, x<cell_word1_16>, #17
    dup v<cell_tmpc1_1_0>.2d, x<cell_part_c1_1_0_0>
    ldp x<cell_word1_18>, x<cell_word1_19>, [x2, #144]
    extr x<cell_part_c1_1_0_1>, x<cell_word1_18>, x<cell_word1_17>, #11
    ins v<cell_tmpc1_1_0>.d[1], x<cell_part_c1_1_0_1>
    ushr v<cell_hic1_1_0>.2d, v<cell_tmpc1_1_0>.2d, #29
    trn1 v<cell_eoc1_1_0>.4s, v<cell_tmpc1_1_0>.4s, v<cell_hic1_1_0>.4s
    srshr v<cell_in1_1_0>.4s, v<cell_eoc1_1_0>.4s, #3
    addp v<cell_in0_2_0>.4s, v<cell_in0_0_0>.4s, v<cell_in0_1_0>.4s
    addp v<cell_in1_2_0>.4s, v<cell_in1_0_0>.4s, v<cell_in1_1_0>.4s
    sub v<cell_in2_0_0>.4s, v<cell_in0_0_0>.4s, v<cell_in1_0_0>.4s
    sub v<cell_in2_1_0>.4s, v<cell_in0_1_0>.4s, v<cell_in1_1_0>.4s
    addp v<cell_in2_2_0>.4s, v<cell_in2_0_0>.4s, v<cell_in2_1_0>.4s
    str q<cell_in2_2_0>, [x0, #1152]
    ldp x<cell_word0_2>, x<cell_word0_3>, [x1, #16]
    extr x<cell_part_c0_0_2_0>, x<cell_word0_2>, x<cell_word0_1>, #49
    dup v<cell_tmpc0_0_2>.2d, x<cell_part_c0_0_2_0>
    extr x<cell_part_c0_0_2_1>, x<cell_word0_3>, x<cell_word0_2>, #43
    ins v<cell_tmpc0_0_2>.d[1], x<cell_part_c0_0_2_1>
    ushr v<cell_hic0_0_2>.2d, v<cell_tmpc0_0_2>.2d, #29
    trn1 v<cell_eoc0_0_2>.4s, v<cell_tmpc0_0_2>.4s, v<cell_hic0_0_2>.4s
    srshr v<cell_in0_0_2>.4s, v<cell_eoc0_0_2>.4s, #3
    stp q<cell_in0_0_0>, q<cell_in0_0_2>, [x0, #0]
    extr x<cell_part_c1_0_2_0>, x<cell_word0_19>, x<cell_word0_18>, #5
    dup v<cell_tmpc1_0_2>.2d, x<cell_part_c1_0_2_0>
    extr x<cell_part_c1_0_2_1>, x<cell_word0_19>, x<cell_word0_18>, #63
    ins v<cell_tmpc1_0_2>.d[1], x<cell_part_c1_0_2_1>
    ushr v<cell_hic1_0_2>.2d, v<cell_tmpc1_0_2>.2d, #29
    trn1 v<cell_eoc1_0_2>.4s, v<cell_tmpc1_0_2>.4s, v<cell_hic1_0_2>.4s
    srshr v<cell_in1_0_2>.4s, v<cell_eoc1_0_2>.4s, #3
    stp q<cell_in1_0_0>, q<cell_in1_0_2>, [x0, #432]
    ldp x<cell_word1_2>, x<cell_word1_3>, [x2, #16]
    extr x<cell_part_c0_1_2_0>, x<cell_word1_2>, x<cell_word1_1>, #49
    dup v<cell_tmpc0_1_2>.2d, x<cell_part_c0_1_2_0>
    extr x<cell_part_c0_1_2_1>, x<cell_word1_3>, x<cell_word1_2>, #43
    ins v<cell_tmpc0_1_2>.d[1], x<cell_part_c0_1_2_1>
    ushr v<cell_hic0_1_2>.2d, v<cell_tmpc0_1_2>.2d, #29
    trn1 v<cell_eoc0_1_2>.4s, v<cell_tmpc0_1_2>.4s, v<cell_hic0_1_2>.4s
    srshr v<cell_in0_1_2>.4s, v<cell_eoc0_1_2>.4s, #3
    stp q<cell_in0_1_0>, q<cell_in0_1_2>, [x0, #144]
    extr x<cell_part_c1_1_2_0>, x<cell_word1_19>, x<cell_word1_18>, #5
    dup v<cell_tmpc1_1_2>.2d, x<cell_part_c1_1_2_0>
    extr x<cell_part_c1_1_2_1>, x<cell_word1_19>, x<cell_word1_18>, #63
    ins v<cell_tmpc1_1_2>.d[1], x<cell_part_c1_1_2_1>
    ushr v<cell_hic1_1_2>.2d, v<cell_tmpc1_1_2>.2d, #29
    trn1 v<cell_eoc1_1_2>.4s, v<cell_tmpc1_1_2>.4s, v<cell_hic1_1_2>.4s
    srshr v<cell_in1_1_2>.4s, v<cell_eoc1_1_2>.4s, #3
    stp q<cell_in1_1_0>, q<cell_in1_1_2>, [x0, #576]
    addp v<cell_in0_2_2>.4s, v<cell_in0_0_2>.4s, v<cell_in0_1_2>.4s
    stp q<cell_in0_2_0>, q<cell_in0_2_2>, [x0, #288]
    addp v<cell_in1_2_2>.4s, v<cell_in1_0_2>.4s, v<cell_in1_1_2>.4s
    stp q<cell_in1_2_0>, q<cell_in1_2_2>, [x0, #720]
    sub v<cell_in2_0_2>.4s, v<cell_in0_0_2>.4s, v<cell_in1_0_2>.4s
    stp q<cell_in2_0_0>, q<cell_in2_0_2>, [x0, #864]
    sub v<cell_in2_1_2>.4s, v<cell_in0_1_2>.4s, v<cell_in1_1_2>.4s
    stp q<cell_in2_1_0>, q<cell_in2_1_2>, [x0, #1008]
    addp v<cell_in2_2_2>.4s, v<cell_in2_0_2>.4s, v<cell_in2_1_2>.4s
    str q<cell_in2_2_2>, [x0, #1168]
    ldp x<cell_word0_4>, x<cell_word0_5>, [x1, #32]
    extr x<cell_part_c0_0_4_0>, x<cell_word0_4>, x<cell_word0_3>, #37
    dup v<cell_tmpc0_0_4>.2d, x<cell_part_c0_0_4_0>
    extr x<cell_part_c0_0_4_1>, x<cell_word0_5>, x<cell_word0_4>, #31
    ins v<cell_tmpc0_0_4>.d[1], x<cell_part_c0_0_4_1>
    ushr v<cell_hic0_0_4>.2d, v<cell_tmpc0_0_4>.2d, #29
    trn1 v<cell_eoc0_0_4>.4s, v<cell_tmpc0_0_4>.4s, v<cell_hic0_0_4>.4s
    srshr v<cell_in0_0_4>.4s, v<cell_eoc0_0_4>.4s, #3
    ldp x<cell_word0_20>, x<cell_word0_21>, [x1, #160]
    extr x<cell_part_c1_0_4_0>, x<cell_word0_20>, x<cell_word0_19>, #57
    dup v<cell_tmpc1_0_4>.2d, x<cell_part_c1_0_4_0>
    extr x<cell_part_c1_0_4_1>, x<cell_word0_21>, x<cell_word0_20>, #51
    ins v<cell_tmpc1_0_4>.d[1], x<cell_part_c1_0_4_1>
    ushr v<cell_hic1_0_4>.2d, v<cell_tmpc1_0_4>.2d, #29
    trn1 v<cell_eoc1_0_4>.4s, v<cell_tmpc1_0_4>.4s, v<cell_hic1_0_4>.4s
    srshr v<cell_in1_0_4>.4s, v<cell_eoc1_0_4>.4s, #3
    ldp x<cell_word1_4>, x<cell_word1_5>, [x2, #32]
    extr x<cell_part_c0_1_4_0>, x<cell_word1_4>, x<cell_word1_3>, #37
    dup v<cell_tmpc0_1_4>.2d, x<cell_part_c0_1_4_0>
    extr x<cell_part_c0_1_4_1>, x<cell_word1_5>, x<cell_word1_4>, #31
    ins v<cell_tmpc0_1_4>.d[1], x<cell_part_c0_1_4_1>
    ushr v<cell_hic0_1_4>.2d, v<cell_tmpc0_1_4>.2d, #29
    trn1 v<cell_eoc0_1_4>.4s, v<cell_tmpc0_1_4>.4s, v<cell_hic0_1_4>.4s
    srshr v<cell_in0_1_4>.4s, v<cell_eoc0_1_4>.4s, #3
    ldp x<cell_word1_20>, x<cell_word1_21>, [x2, #160]
    extr x<cell_part_c1_1_4_0>, x<cell_word1_20>, x<cell_word1_19>, #57
    dup v<cell_tmpc1_1_4>.2d, x<cell_part_c1_1_4_0>
    extr x<cell_part_c1_1_4_1>, x<cell_word1_21>, x<cell_word1_20>, #51
    ins v<cell_tmpc1_1_4>.d[1], x<cell_part_c1_1_4_1>
    ushr v<cell_hic1_1_4>.2d, v<cell_tmpc1_1_4>.2d, #29
    trn1 v<cell_eoc1_1_4>.4s, v<cell_tmpc1_1_4>.4s, v<cell_hic1_1_4>.4s
    srshr v<cell_in1_1_4>.4s, v<cell_eoc1_1_4>.4s, #3
    addp v<cell_in0_2_4>.4s, v<cell_in0_0_4>.4s, v<cell_in0_1_4>.4s
    addp v<cell_in1_2_4>.4s, v<cell_in1_0_4>.4s, v<cell_in1_1_4>.4s
    sub v<cell_in2_0_4>.4s, v<cell_in0_0_4>.4s, v<cell_in1_0_4>.4s
    sub v<cell_in2_1_4>.4s, v<cell_in0_1_4>.4s, v<cell_in1_1_4>.4s
    str q<cell_in2_1_4>, [x0, #1040]
    addp v<cell_in2_2_4>.4s, v<cell_in2_0_4>.4s, v<cell_in2_1_4>.4s
    str q<cell_in2_2_4>, [x0, #1184]
    ldp x<cell_word0_6>, x<cell_word0_7>, [x1, #48]
    extr x<cell_part_c0_0_6_0>, x<cell_word0_6>, x<cell_word0_5>, #25
    dup v<cell_tmpc0_0_6>.2d, x<cell_part_c0_0_6_0>
    extr x<cell_part_c0_0_6_1>, x<cell_word0_7>, x<cell_word0_6>, #19
    ins v<cell_tmpc0_0_6>.d[1], x<cell_part_c0_0_6_1>
    ushr v<cell_hic0_0_6>.2d, v<cell_tmpc0_0_6>.2d, #29
    trn1 v<cell_eoc0_0_6>.4s, v<cell_tmpc0_0_6>.4s, v<cell_hic0_0_6>.4s
    srshr v<cell_in0_0_6>.4s, v<cell_eoc0_0_6>.4s, #3
    stp q<cell_in0_0_4>, q<cell_in0_0_6>, [x0, #32]
    ldp x<cell_word0_22>, x<cell_word0_23>, [x1, #176]
    extr x<cell_part_c1_0_6_0>, x<cell_word0_22>, x<cell_word0_21>, #45
    dup v<cell_tmpc1_0_6>.2d, x<cell_part_c1_0_6_0>
    extr x<cell_part_c1_0_6_1>, x<cell_word0_23>, x<cell_word0_22>, #39
    ins v<cell_tmpc1_0_6>.d[1], x<cell_part_c1_0_6_1>
    ushr v<cell_hic1_0_6>.2d, v<cell_tmpc1_0_6>.2d, #29
    trn1 v<cell_eoc1_0_6>.4s, v<cell_tmpc1_0_6>.4s, v<cell_hic1_0_6>.4s
    srshr v<cell_in1_0_6>.4s, v<cell_eoc1_0_6>.4s, #3
    stp q<cell_in1_0_4>, q<cell_in1_0_6>, [x0, #464]
    ldp x<cell_word1_6>, x<cell_word1_7>, [x2, #48]
    extr x<cell_part_c0_1_6_0>, x<cell_word1_6>, x<cell_word1_5>, #25
    dup v<cell_tmpc0_1_6>.2d, x<cell_part_c0_1_6_0>
    extr x<cell_part_c0_1_6_1>, x<cell_word1_7>, x<cell_word1_6>, #19
    ins v<cell_tmpc0_1_6>.d[1], x<cell_part_c0_1_6_1>
    ushr v<cell_hic0_1_6>.2d, v<cell_tmpc0_1_6>.2d, #29
    trn1 v<cell_eoc0_1_6>.4s, v<cell_tmpc0_1_6>.4s, v<cell_hic0_1_6>.4s
    srshr v<cell_in0_1_6>.4s, v<cell_eoc0_1_6>.4s, #3
    stp q<cell_in0_1_4>, q<cell_in0_1_6>, [x0, #176]
    ldp x<cell_word1_22>, x<cell_word1_23>, [x2, #176]
    extr x<cell_part_c1_1_6_0>, x<cell_word1_22>, x<cell_word1_21>, #45
    dup v<cell_tmpc1_1_6>.2d, x<cell_part_c1_1_6_0>
    extr x<cell_part_c1_1_6_1>, x<cell_word1_23>, x<cell_word1_22>, #39
    ins v<cell_tmpc1_1_6>.d[1], x<cell_part_c1_1_6_1>
    ushr v<cell_hic1_1_6>.2d, v<cell_tmpc1_1_6>.2d, #29
    trn1 v<cell_eoc1_1_6>.4s, v<cell_tmpc1_1_6>.4s, v<cell_hic1_1_6>.4s
    srshr v<cell_in1_1_6>.4s, v<cell_eoc1_1_6>.4s, #3
    stp q<cell_in1_1_4>, q<cell_in1_1_6>, [x0, #608]
    addp v<cell_in0_2_6>.4s, v<cell_in0_0_6>.4s, v<cell_in0_1_6>.4s
    stp q<cell_in0_2_4>, q<cell_in0_2_6>, [x0, #320]
    addp v<cell_in1_2_6>.4s, v<cell_in1_0_6>.4s, v<cell_in1_1_6>.4s
    stp q<cell_in1_2_4>, q<cell_in1_2_6>, [x0, #752]
    sub v<cell_in2_0_6>.4s, v<cell_in0_0_6>.4s, v<cell_in1_0_6>.4s
    stp q<cell_in2_0_4>, q<cell_in2_0_6>, [x0, #896]
    sub v<cell_in2_1_6>.4s, v<cell_in0_1_6>.4s, v<cell_in1_1_6>.4s
    str q<cell_in2_1_6>, [x0, #1056]
    addp v<cell_in2_2_6>.4s, v<cell_in2_0_6>.4s, v<cell_in2_1_6>.4s
    str q<cell_in2_2_6>, [x0, #1200]
    ldp x<cell_word0_8>, x<cell_word0_9>, [x1, #64]
    extr x<cell_part_c0_0_8_0>, x<cell_word0_8>, x<cell_word0_7>, #13
    dup v<cell_tmpc0_0_8>.2d, x<cell_part_c0_0_8_0>
    extr x<cell_part_c0_0_8_1>, x<cell_word0_9>, x<cell_word0_8>, #7
    ins v<cell_tmpc0_0_8>.d[1], x<cell_part_c0_0_8_1>
    ushr v<cell_hic0_0_8>.2d, v<cell_tmpc0_0_8>.2d, #29
    trn1 v<cell_eoc0_0_8>.4s, v<cell_tmpc0_0_8>.4s, v<cell_hic0_0_8>.4s
    srshr v<cell_in0_0_8>.4s, v<cell_eoc0_0_8>.4s, #3
    ldp x<cell_word0_24>, x<cell_word0_25>, [x1, #192]
    extr x<cell_part_c1_0_8_0>, x<cell_word0_24>, x<cell_word0_23>, #33
    dup v<cell_tmpc1_0_8>.2d, x<cell_part_c1_0_8_0>
    extr x<cell_part_c1_0_8_1>, x<cell_word0_25>, x<cell_word0_24>, #27
    ins v<cell_tmpc1_0_8>.d[1], x<cell_part_c1_0_8_1>
    ushr v<cell_hic1_0_8>.2d, v<cell_tmpc1_0_8>.2d, #29
    trn1 v<cell_eoc1_0_8>.4s, v<cell_tmpc1_0_8>.4s, v<cell_hic1_0_8>.4s
    srshr v<cell_in1_0_8>.4s, v<cell_eoc1_0_8>.4s, #3
    ldp x<cell_word1_8>, x<cell_word1_9>, [x2, #64]
    extr x<cell_part_c0_1_8_0>, x<cell_word1_8>, x<cell_word1_7>, #13
    dup v<cell_tmpc0_1_8>.2d, x<cell_part_c0_1_8_0>
    extr x<cell_part_c0_1_8_1>, x<cell_word1_9>, x<cell_word1_8>, #7
    ins v<cell_tmpc0_1_8>.d[1], x<cell_part_c0_1_8_1>
    ushr v<cell_hic0_1_8>.2d, v<cell_tmpc0_1_8>.2d, #29
    trn1 v<cell_eoc0_1_8>.4s, v<cell_tmpc0_1_8>.4s, v<cell_hic0_1_8>.4s
    srshr v<cell_in0_1_8>.4s, v<cell_eoc0_1_8>.4s, #3
    ldp x<cell_word1_24>, x<cell_word1_25>, [x2, #192]
    extr x<cell_part_c1_1_8_0>, x<cell_word1_24>, x<cell_word1_23>, #33
    dup v<cell_tmpc1_1_8>.2d, x<cell_part_c1_1_8_0>
    extr x<cell_part_c1_1_8_1>, x<cell_word1_25>, x<cell_word1_24>, #27
    ins v<cell_tmpc1_1_8>.d[1], x<cell_part_c1_1_8_1>
    ushr v<cell_hic1_1_8>.2d, v<cell_tmpc1_1_8>.2d, #29
    trn1 v<cell_eoc1_1_8>.4s, v<cell_tmpc1_1_8>.4s, v<cell_hic1_1_8>.4s
    srshr v<cell_in1_1_8>.4s, v<cell_eoc1_1_8>.4s, #3
    addp v<cell_in0_2_8>.4s, v<cell_in0_0_8>.4s, v<cell_in0_1_8>.4s
    addp v<cell_in1_2_8>.4s, v<cell_in1_0_8>.4s, v<cell_in1_1_8>.4s
    sub v<cell_in2_0_8>.4s, v<cell_in0_0_8>.4s, v<cell_in1_0_8>.4s
    sub v<cell_in2_1_8>.4s, v<cell_in0_1_8>.4s, v<cell_in1_1_8>.4s
    str q<cell_in2_1_8>, [x0, #1072]
    addp v<cell_in2_2_8>.4s, v<cell_in2_0_8>.4s, v<cell_in2_1_8>.4s
    str q<cell_in2_2_8>, [x0, #1216]
    lsr x<cell_part_c0_0_10_0>, x<cell_word0_9>, #1
    dup v<cell_tmpc0_0_10>.2d, x<cell_part_c0_0_10_0>
    ldp x<cell_word0_10>, x<cell_word0_11>, [x1, #80]
    extr x<cell_part_c0_0_10_1>, x<cell_word0_10>, x<cell_word0_9>, #59
    ins v<cell_tmpc0_0_10>.d[1], x<cell_part_c0_0_10_1>
    ushr v<cell_hic0_0_10>.2d, v<cell_tmpc0_0_10>.2d, #29
    trn1 v<cell_eoc0_0_10>.4s, v<cell_tmpc0_0_10>.4s, v<cell_hic0_0_10>.4s
    srshr v<cell_in0_0_10>.4s, v<cell_eoc0_0_10>.4s, #3
    stp q<cell_in0_0_8>, q<cell_in0_0_10>, [x0, #64]
    ldp x<cell_word0_26>, x<cell_word0_27>, [x1, #208]
    extr x<cell_part_c1_0_10_0>, x<cell_word0_26>, x<cell_word0_25>, #21
    dup v<cell_tmpc1_0_10>.2d, x<cell_part_c1_0_10_0>
    extr x<cell_part_c1_0_10_1>, x<cell_word0_27>, x<cell_word0_26>, #15
    ins v<cell_tmpc1_0_10>.d[1], x<cell_part_c1_0_10_1>
    ushr v<cell_hic1_0_10>.2d, v<cell_tmpc1_0_10>.2d, #29
    trn1 v<cell_eoc1_0_10>.4s, v<cell_tmpc1_0_10>.4s, v<cell_hic1_0_10>.4s
    srshr v<cell_in1_0_10>.4s, v<cell_eoc1_0_10>.4s, #3
    stp q<cell_in1_0_8>, q<cell_in1_0_10>, [x0, #496]
    lsr x<cell_part_c0_1_10_0>, x<cell_word1_9>, #1
    dup v<cell_tmpc0_1_10>.2d, x<cell_part_c0_1_10_0>
    ldp x<cell_word1_10>, x<cell_word1_11>, [x2, #80]
    extr x<cell_part_c0_1_10_1>, x<cell_word1_10>, x<cell_word1_9>, #59
    ins v<cell_tmpc0_1_10>.d[1], x<cell_part_c0_1_10_1>
    ushr v<cell_hic0_1_10>.2d, v<cell_tmpc0_1_10>.2d, #29
    trn1 v<cell_eoc0_1_10>.4s, v<cell_tmpc0_1_10>.4s, v<cell_hic0_1_10>.4s
    srshr v<cell_in0_1_10>.4s, v<cell_eoc0_1_10>.4s, #3
    stp q<cell_in0_1_8>, q<cell_in0_1_10>, [x0, #208]
    ldp x<cell_word1_26>, x<cell_word1_27>, [x2, #208]
    extr x<cell_part_c1_1_10_0>, x<cell_word1_26>, x<cell_word1_25>, #21
    dup v<cell_tmpc1_1_10>.2d, x<cell_part_c1_1_10_0>
    extr x<cell_part_c1_1_10_1>, x<cell_word1_27>, x<cell_word1_26>, #15
    ins v<cell_tmpc1_1_10>.d[1], x<cell_part_c1_1_10_1>
    ushr v<cell_hic1_1_10>.2d, v<cell_tmpc1_1_10>.2d, #29
    trn1 v<cell_eoc1_1_10>.4s, v<cell_tmpc1_1_10>.4s, v<cell_hic1_1_10>.4s
    srshr v<cell_in1_1_10>.4s, v<cell_eoc1_1_10>.4s, #3
    stp q<cell_in1_1_8>, q<cell_in1_1_10>, [x0, #640]
    addp v<cell_in0_2_10>.4s, v<cell_in0_0_10>.4s, v<cell_in0_1_10>.4s
    stp q<cell_in0_2_8>, q<cell_in0_2_10>, [x0, #352]
    addp v<cell_in1_2_10>.4s, v<cell_in1_0_10>.4s, v<cell_in1_1_10>.4s
    stp q<cell_in1_2_8>, q<cell_in1_2_10>, [x0, #784]
    sub v<cell_in2_0_10>.4s, v<cell_in0_0_10>.4s, v<cell_in1_0_10>.4s
    stp q<cell_in2_0_8>, q<cell_in2_0_10>, [x0, #928]
    sub v<cell_in2_1_10>.4s, v<cell_in0_1_10>.4s, v<cell_in1_1_10>.4s
    str q<cell_in2_1_10>, [x0, #1088]
    addp v<cell_in2_2_10>.4s, v<cell_in2_0_10>.4s, v<cell_in2_1_10>.4s
    str q<cell_in2_2_10>, [x0, #1232]
    extr x<cell_part_c0_0_12_0>, x<cell_word0_11>, x<cell_word0_10>, #53
    dup v<cell_tmpc0_0_12>.2d, x<cell_part_c0_0_12_0>
    ldp x<cell_word0_12>, x<cell_word0_13>, [x1, #96]
    extr x<cell_part_c0_0_12_1>, x<cell_word0_12>, x<cell_word0_11>, #47
    ins v<cell_tmpc0_0_12>.d[1], x<cell_part_c0_0_12_1>
    ushr v<cell_hic0_0_12>.2d, v<cell_tmpc0_0_12>.2d, #29
    trn1 v<cell_eoc0_0_12>.4s, v<cell_tmpc0_0_12>.4s, v<cell_hic0_0_12>.4s
    srshr v<cell_in0_0_12>.4s, v<cell_eoc0_0_12>.4s, #3
    ldp x<cell_word0_28>, x<cell_word0_29>, [x1, #224]
    extr x<cell_part_c1_0_12_0>, x<cell_word0_28>, x<cell_word0_27>, #9
    dup v<cell_tmpc1_0_12>.2d, x<cell_part_c1_0_12_0>
    lsr x<cell_part_c1_0_12_1>, x<cell_word0_28>, #3
    ins v<cell_tmpc1_0_12>.d[1], x<cell_part_c1_0_12_1>
    ushr v<cell_hic1_0_12>.2d, v<cell_tmpc1_0_12>.2d, #29
    trn1 v<cell_eoc1_0_12>.4s, v<cell_tmpc1_0_12>.4s, v<cell_hic1_0_12>.4s
    srshr v<cell_in1_0_12>.4s, v<cell_eoc1_0_12>.4s, #3
    extr x<cell_part_c0_1_12_0>, x<cell_word1_11>, x<cell_word1_10>, #53
    dup v<cell_tmpc0_1_12>.2d, x<cell_part_c0_1_12_0>
    ldp x<cell_word1_12>, x<cell_word1_13>, [x2, #96]
    extr x<cell_part_c0_1_12_1>, x<cell_word1_12>, x<cell_word1_11>, #47
    ins v<cell_tmpc0_1_12>.d[1], x<cell_part_c0_1_12_1>
    ushr v<cell_hic0_1_12>.2d, v<cell_tmpc0_1_12>.2d, #29
    trn1 v<cell_eoc0_1_12>.4s, v<cell_tmpc0_1_12>.4s, v<cell_hic0_1_12>.4s
    srshr v<cell_in0_1_12>.4s, v<cell_eoc0_1_12>.4s, #3
    ldp x<cell_word1_28>, x<cell_word1_29>, [x2, #224]
    extr x<cell_part_c1_1_12_0>, x<cell_word1_28>, x<cell_word1_27>, #9
    dup v<cell_tmpc1_1_12>.2d, x<cell_part_c1_1_12_0>
    lsr x<cell_part_c1_1_12_1>, x<cell_word1_28>, #3
    ins v<cell_tmpc1_1_12>.d[1], x<cell_part_c1_1_12_1>
    ushr v<cell_hic1_1_12>.2d, v<cell_tmpc1_1_12>.2d, #29
    trn1 v<cell_eoc1_1_12>.4s, v<cell_tmpc1_1_12>.4s, v<cell_hic1_1_12>.4s
    srshr v<cell_in1_1_12>.4s, v<cell_eoc1_1_12>.4s, #3
    addp v<cell_in0_2_12>.4s, v<cell_in0_0_12>.4s, v<cell_in0_1_12>.4s
    addp v<cell_in1_2_12>.4s, v<cell_in1_0_12>.4s, v<cell_in1_1_12>.4s
    sub v<cell_in2_0_12>.4s, v<cell_in0_0_12>.4s, v<cell_in1_0_12>.4s
    sub v<cell_in2_1_12>.4s, v<cell_in0_1_12>.4s, v<cell_in1_1_12>.4s
    str q<cell_in2_1_12>, [x0, #1104]
    addp v<cell_in2_2_12>.4s, v<cell_in2_0_12>.4s, v<cell_in2_1_12>.4s
    str q<cell_in2_2_12>, [x0, #1248]
    extr x<cell_part_c0_0_14_0>, x<cell_word0_13>, x<cell_word0_12>, #41
    dup v<cell_tmpc0_0_14>.2d, x<cell_part_c0_0_14_0>
    ldp x<cell_word0_14>, x<cell_word0_15>, [x1, #112]
    extr x<cell_part_c0_0_14_1>, x<cell_word0_14>, x<cell_word0_13>, #35
    ins v<cell_tmpc0_0_14>.d[1], x<cell_part_c0_0_14_1>
    ushr v<cell_hic0_0_14>.2d, v<cell_tmpc0_0_14>.2d, #29
    trn1 v<cell_eoc0_0_14>.4s, v<cell_tmpc0_0_14>.4s, v<cell_hic0_0_14>.4s
    srshr v<cell_in0_0_14>.4s, v<cell_eoc0_0_14>.4s, #3
    stp q<cell_in0_0_12>, q<cell_in0_0_14>, [x0, #96]
    extr x<cell_part_c1_0_14_0>, x<cell_word0_29>, x<cell_word0_28>, #61
    dup v<cell_tmpc1_0_14>.2d, x<cell_part_c1_0_14_0>
    ldp x<cell_word0_30>, x<cell_word0_31>, [x1, #240]
    extr x<cell_part_c1_0_14_1>, x<cell_word0_30>, x<cell_word0_29>, #55
    ins v<cell_tmpc1_0_14>.d[1], x<cell_part_c1_0_14_1>
    ushr v<cell_hic1_0_14>.2d, v<cell_tmpc1_0_14>.2d, #29
    trn1 v<cell_eoc1_0_14>.4s, v<cell_tmpc1_0_14>.4s, v<cell_hic1_0_14>.4s
    srshr v<cell_in1_0_14>.4s, v<cell_eoc1_0_14>.4s, #3
    stp q<cell_in1_0_12>, q<cell_in1_0_14>, [x0, #528]
    extr x<cell_part_c0_1_14_0>, x<cell_word1_13>, x<cell_word1_12>, #41
    dup v<cell_tmpc0_1_14>.2d, x<cell_part_c0_1_14_0>
    ldp x<cell_word1_14>, x<cell_word1_15>, [x2, #112]
    extr x<cell_part_c0_1_14_1>, x<cell_word1_14>, x<cell_word1_13>, #35
    ins v<cell_tmpc0_1_14>.d[1], x<cell_part_c0_1_14_1>
    ushr v<cell_hic0_1_14>.2d, v<cell_tmpc0_1_14>.2d, #29
    trn1 v<cell_eoc0_1_14>.4s, v<cell_tmpc0_1_14>.4s, v<cell_hic0_1_14>.4s
    srshr v<cell_in0_1_14>.4s, v<cell_eoc0_1_14>.4s, #3
    stp q<cell_in0_1_12>, q<cell_in0_1_14>, [x0, #240]
    extr x<cell_part_c1_1_14_0>, x<cell_word1_29>, x<cell_word1_28>, #61
    dup v<cell_tmpc1_1_14>.2d, x<cell_part_c1_1_14_0>
    ldp x<cell_word1_30>, x<cell_word1_31>, [x2, #240]
    extr x<cell_part_c1_1_14_1>, x<cell_word1_30>, x<cell_word1_29>, #55
    ins v<cell_tmpc1_1_14>.d[1], x<cell_part_c1_1_14_1>
    ushr v<cell_hic1_1_14>.2d, v<cell_tmpc1_1_14>.2d, #29
    trn1 v<cell_eoc1_1_14>.4s, v<cell_tmpc1_1_14>.4s, v<cell_hic1_1_14>.4s
    srshr v<cell_in1_1_14>.4s, v<cell_eoc1_1_14>.4s, #3
    stp q<cell_in1_1_12>, q<cell_in1_1_14>, [x0, #672]
    addp v<cell_in0_2_14>.4s, v<cell_in0_0_14>.4s, v<cell_in0_1_14>.4s
    stp q<cell_in0_2_12>, q<cell_in0_2_14>, [x0, #384]
    addp v<cell_in1_2_14>.4s, v<cell_in1_0_14>.4s, v<cell_in1_1_14>.4s
    stp q<cell_in1_2_12>, q<cell_in1_2_14>, [x0, #816]
    sub v<cell_in2_0_14>.4s, v<cell_in0_0_14>.4s, v<cell_in1_0_14>.4s
    stp q<cell_in2_0_12>, q<cell_in2_0_14>, [x0, #960]
    sub v<cell_in2_1_14>.4s, v<cell_in0_1_14>.4s, v<cell_in1_1_14>.4s
    str q<cell_in2_1_14>, [x0, #1120]
    addp v<cell_in2_2_14>.4s, v<cell_in2_0_14>.4s, v<cell_in2_1_14>.4s
    str q<cell_in2_2_14>, [x0, #1264]
    extr x<cell_part_c0_0_16_0>, x<cell_word0_15>, x<cell_word0_14>, #29
    dup v<cell_tmpc0_0_16>.2d, x<cell_part_c0_0_16_0>
    extr x<cell_part_c0_0_16_1>, x<cell_word0_16>, x<cell_word0_15>, #23
    ins v<cell_tmpc0_0_16>.d[1], x<cell_part_c0_0_16_1>
    ushr v<cell_hic0_0_16>.2d, v<cell_tmpc0_0_16>.2d, #29
    trn1 v<cell_eoc0_0_16>.4s, v<cell_tmpc0_0_16>.4s, v<cell_hic0_0_16>.4s
    srshr v<cell_in0_0_16>.4s, v<cell_eoc0_0_16>.4s, #3
    str q<cell_in0_0_16>, [x0, #128]
    extr x<cell_part_c1_0_16_0>, x<cell_word0_31>, x<cell_word0_30>, #49
    dup v<cell_tmpc1_0_16>.2d, x<cell_part_c1_0_16_0>
    lsr x<cell_part_c1_0_16_1>, x<cell_word0_31>, #43
    ins v<cell_tmpc1_0_16>.d[1], x<cell_part_c1_0_16_1>
    ushr v<cell_hic1_0_16>.2d, v<cell_tmpc1_0_16>.2d, #29
    trn1 v<cell_eoc1_0_16>.4s, v<cell_tmpc1_0_16>.4s, v<cell_hic1_0_16>.4s
    srshr v<cell_in1_0_16>.4s, v<cell_eoc1_0_16>.4s, #3
    str q<cell_in1_0_16>, [x0, #560]
    extr x<cell_part_c0_1_16_0>, x<cell_word1_15>, x<cell_word1_14>, #29
    dup v<cell_tmpc0_1_16>.2d, x<cell_part_c0_1_16_0>
    extr x<cell_part_c0_1_16_1>, x<cell_word1_16>, x<cell_word1_15>, #23
    ins v<cell_tmpc0_1_16>.d[1], x<cell_part_c0_1_16_1>
    ushr v<cell_hic0_1_16>.2d, v<cell_tmpc0_1_16>.2d, #29
    trn1 v<cell_eoc0_1_16>.4s, v<cell_tmpc0_1_16>.4s, v<cell_hic0_1_16>.4s
    srshr v<cell_in0_1_16>.4s, v<cell_eoc0_1_16>.4s, #3
    str q<cell_in0_1_16>, [x0, #272]
    extr x<cell_part_c1_1_16_0>, x<cell_word1_31>, x<cell_word1_30>, #49
    dup v<cell_tmpc1_1_16>.2d, x<cell_part_c1_1_16_0>
    lsr x<cell_part_c1_1_16_1>, x<cell_word1_31>, #43
    ins v<cell_tmpc1_1_16>.d[1], x<cell_part_c1_1_16_1>
    ushr v<cell_hic1_1_16>.2d, v<cell_tmpc1_1_16>.2d, #29
    trn1 v<cell_eoc1_1_16>.4s, v<cell_tmpc1_1_16>.4s, v<cell_hic1_1_16>.4s
    srshr v<cell_in1_1_16>.4s, v<cell_eoc1_1_16>.4s, #3
    str q<cell_in1_1_16>, [x0, #704]
    addp v<cell_in0_2_16>.4s, v<cell_in0_0_16>.4s, v<cell_in0_1_16>.4s
    str q<cell_in0_2_16>, [x0, #416]
    addp v<cell_in1_2_16>.4s, v<cell_in1_0_16>.4s, v<cell_in1_1_16>.4s
    str q<cell_in1_2_16>, [x0, #848]
    sub v<cell_in2_0_16>.4s, v<cell_in0_0_16>.4s, v<cell_in1_0_16>.4s
    str q<cell_in2_0_16>, [x0, #992]
    sub v<cell_in2_1_16>.4s, v<cell_in0_1_16>.4s, v<cell_in1_1_16>.4s
    str q<cell_in2_1_16>, [x0, #1136]
    addp v<cell_in2_2_16>.4s, v<cell_in2_0_16>.4s, v<cell_in2_1_16>.4s
    str q<cell_in2_2_16>, [x0, #1280]
slothy_zone0_end:
    add x0, sp, #1792
    add x1, sp, #176
    add x2, x1, #144
    add x3, x2, #144
    str xzr, [sp, #2312]
    bl .Lsingle_wk_fused_short9
    add x0, sp, #2640
    add x1, sp, #608
    add x2, x1, #144
    add x3, x2, #144
    str xzr, [sp, #3160]
    bl .Lsingle_wk_fused_short9
    add x0, sp, #3488
    add x1, sp, #1040
    add x2, x1, #144
    add x3, x2, #144
    str xzr, [sp, #4008]
    bl .Lsingle_wk_fused_short9
    // Use the prepared row bank for the 36 central coordinates.
    add x0, sp, #176
    add x1, sp, #1472
    add x2, x1, #848
    add x3, x2, #848
slothy_zone1_begin:
    ldp q<proj_a00_0>, q<proj_a00_1>, [x1, #0]
    ldp q<proj_a01_0>, q<proj_a01_1>, [x1, #288]
    ldp q<proj_a10_0>, q<proj_a10_1>, [x2, #0]
    ldp q<proj_a11_0>, q<proj_a11_1>, [x2, #288]
    ldp q<proj_a20_0>, q<proj_a20_1>, [x3, #0]
    ldp q<proj_a21_0>, q<proj_a21_1>, [x3, #288]
    add v<proj_both0>.2d, v<proj_a01_0>.2d, v<proj_a10_0>.2d
    sub v<proj_p0_0>.2d, v<proj_a00_0>.2d, v<proj_a20_0>.2d
    add v<proj_r0_0>.2d, v<proj_both0>.2d, v<proj_p0_0>.2d
    sub v<proj_p1_0>.2d, v<proj_a11_0>.2d, v<proj_a21_0>.2d
    add v<proj_r1_0>.2d, v<proj_both0>.2d, v<proj_p1_0>.2d
    add v<proj_both1>.2d, v<proj_a01_1>.2d, v<proj_a10_1>.2d
    sub v<proj_p0_1>.2d, v<proj_a00_1>.2d, v<proj_a20_1>.2d
    add v<proj_r0_1>.2d, v<proj_both1>.2d, v<proj_p0_1>.2d
    sub v<proj_p1_1>.2d, v<proj_a11_1>.2d, v<proj_a21_1>.2d
    add v<proj_r1_1>.2d, v<proj_both1>.2d, v<proj_p1_1>.2d
    stp q<proj_r0_0>, q<proj_r0_1>, [x0, #0]
    stp q<proj_r1_0>, q<proj_r1_1>, [x0, #288]
    ldp q<proj_a00_2>, q<proj_a00_3>, [x1, #32]
    ldp q<proj_a01_2>, q<proj_a01_3>, [x1, #320]
    ldp q<proj_a10_2>, q<proj_a10_3>, [x2, #32]
    ldp q<proj_a11_2>, q<proj_a11_3>, [x2, #320]
    ldp q<proj_a20_2>, q<proj_a20_3>, [x3, #32]
    ldp q<proj_a21_2>, q<proj_a21_3>, [x3, #320]
    add v<proj_both2>.2d, v<proj_a01_2>.2d, v<proj_a10_2>.2d
    sub v<proj_p0_2>.2d, v<proj_a00_2>.2d, v<proj_a20_2>.2d
    add v<proj_r0_2>.2d, v<proj_both2>.2d, v<proj_p0_2>.2d
    sub v<proj_p1_2>.2d, v<proj_a11_2>.2d, v<proj_a21_2>.2d
    add v<proj_r1_2>.2d, v<proj_both2>.2d, v<proj_p1_2>.2d
    add v<proj_both3>.2d, v<proj_a01_3>.2d, v<proj_a10_3>.2d
    sub v<proj_p0_3>.2d, v<proj_a00_3>.2d, v<proj_a20_3>.2d
    add v<proj_r0_3>.2d, v<proj_both3>.2d, v<proj_p0_3>.2d
    sub v<proj_p1_3>.2d, v<proj_a11_3>.2d, v<proj_a21_3>.2d
    add v<proj_r1_3>.2d, v<proj_both3>.2d, v<proj_p1_3>.2d
    stp q<proj_r0_2>, q<proj_r0_3>, [x0, #32]
    stp q<proj_r1_2>, q<proj_r1_3>, [x0, #320]
    ldp q<proj_a00_4>, q<proj_a00_5>, [x1, #64]
    ldp q<proj_a01_4>, q<proj_a01_5>, [x1, #352]
    ldp q<proj_a10_4>, q<proj_a10_5>, [x2, #64]
    ldp q<proj_a11_4>, q<proj_a11_5>, [x2, #352]
    ldp q<proj_a20_4>, q<proj_a20_5>, [x3, #64]
    ldp q<proj_a21_4>, q<proj_a21_5>, [x3, #352]
    add v<proj_both4>.2d, v<proj_a01_4>.2d, v<proj_a10_4>.2d
    sub v<proj_p0_4>.2d, v<proj_a00_4>.2d, v<proj_a20_4>.2d
    add v<proj_r0_4>.2d, v<proj_both4>.2d, v<proj_p0_4>.2d
    sub v<proj_p1_4>.2d, v<proj_a11_4>.2d, v<proj_a21_4>.2d
    add v<proj_r1_4>.2d, v<proj_both4>.2d, v<proj_p1_4>.2d
    add v<proj_both5>.2d, v<proj_a01_5>.2d, v<proj_a10_5>.2d
    sub v<proj_p0_5>.2d, v<proj_a00_5>.2d, v<proj_a20_5>.2d
    add v<proj_r0_5>.2d, v<proj_both5>.2d, v<proj_p0_5>.2d
    sub v<proj_p1_5>.2d, v<proj_a11_5>.2d, v<proj_a21_5>.2d
    add v<proj_r1_5>.2d, v<proj_both5>.2d, v<proj_p1_5>.2d
    stp q<proj_r0_4>, q<proj_r0_5>, [x0, #64]
    stp q<proj_r1_4>, q<proj_r1_5>, [x0, #352]
    ldp q<proj_a00_6>, q<proj_a00_7>, [x1, #96]
    ldp q<proj_a01_6>, q<proj_a01_7>, [x1, #384]
    ldp q<proj_a10_6>, q<proj_a10_7>, [x2, #96]
    ldp q<proj_a11_6>, q<proj_a11_7>, [x2, #384]
    ldp q<proj_a20_6>, q<proj_a20_7>, [x3, #96]
    ldp q<proj_a21_6>, q<proj_a21_7>, [x3, #384]
    add v<proj_both6>.2d, v<proj_a01_6>.2d, v<proj_a10_6>.2d
    sub v<proj_p0_6>.2d, v<proj_a00_6>.2d, v<proj_a20_6>.2d
    add v<proj_r0_6>.2d, v<proj_both6>.2d, v<proj_p0_6>.2d
    sub v<proj_p1_6>.2d, v<proj_a11_6>.2d, v<proj_a21_6>.2d
    add v<proj_r1_6>.2d, v<proj_both6>.2d, v<proj_p1_6>.2d
    add v<proj_both7>.2d, v<proj_a01_7>.2d, v<proj_a10_7>.2d
    sub v<proj_p0_7>.2d, v<proj_a00_7>.2d, v<proj_a20_7>.2d
    add v<proj_r0_7>.2d, v<proj_both7>.2d, v<proj_p0_7>.2d
    sub v<proj_p1_7>.2d, v<proj_a11_7>.2d, v<proj_a21_7>.2d
    add v<proj_r1_7>.2d, v<proj_both7>.2d, v<proj_p1_7>.2d
    stp q<proj_r0_6>, q<proj_r0_7>, [x0, #96]
    stp q<proj_r1_6>, q<proj_r1_7>, [x0, #384]
    ldp q<proj_a00_8>, q<proj_a00_9>, [x1, #128]
    ldp q<proj_a01_8>, q<proj_a01_9>, [x1, #416]
    ldp q<proj_a10_8>, q<proj_a10_9>, [x2, #128]
    ldp q<proj_a11_8>, q<proj_a11_9>, [x2, #416]
    ldp q<proj_a20_8>, q<proj_a20_9>, [x3, #128]
    ldp q<proj_a21_8>, q<proj_a21_9>, [x3, #416]
    add v<proj_both8>.2d, v<proj_a01_8>.2d, v<proj_a10_8>.2d
    sub v<proj_p0_8>.2d, v<proj_a00_8>.2d, v<proj_a20_8>.2d
    add v<proj_r0_8>.2d, v<proj_both8>.2d, v<proj_p0_8>.2d
    sub v<proj_p1_8>.2d, v<proj_a11_8>.2d, v<proj_a21_8>.2d
    add v<proj_r1_8>.2d, v<proj_both8>.2d, v<proj_p1_8>.2d
    add v<proj_both9>.2d, v<proj_a01_9>.2d, v<proj_a10_9>.2d
    sub v<proj_p0_9>.2d, v<proj_a00_9>.2d, v<proj_a20_9>.2d
    add v<proj_r0_9>.2d, v<proj_both9>.2d, v<proj_p0_9>.2d
    sub v<proj_p1_9>.2d, v<proj_a11_9>.2d, v<proj_a21_9>.2d
    add v<proj_r1_9>.2d, v<proj_both9>.2d, v<proj_p1_9>.2d
    stp q<proj_r0_8>, q<proj_r0_9>, [x0, #128]
    stp q<proj_r1_8>, q<proj_r1_9>, [x0, #416]
    ldp q<proj_a00_10>, q<proj_a00_11>, [x1, #160]
    ldp q<proj_a01_10>, q<proj_a01_11>, [x1, #448]
    ldp q<proj_a10_10>, q<proj_a10_11>, [x2, #160]
    ldp q<proj_a11_10>, q<proj_a11_11>, [x2, #448]
    ldp q<proj_a20_10>, q<proj_a20_11>, [x3, #160]
    ldp q<proj_a21_10>, q<proj_a21_11>, [x3, #448]
    add v<proj_both10>.2d, v<proj_a01_10>.2d, v<proj_a10_10>.2d
    sub v<proj_p0_10>.2d, v<proj_a00_10>.2d, v<proj_a20_10>.2d
    add v<proj_r0_10>.2d, v<proj_both10>.2d, v<proj_p0_10>.2d
    sub v<proj_p1_10>.2d, v<proj_a11_10>.2d, v<proj_a21_10>.2d
    add v<proj_r1_10>.2d, v<proj_both10>.2d, v<proj_p1_10>.2d
    add v<proj_both11>.2d, v<proj_a01_11>.2d, v<proj_a10_11>.2d
    sub v<proj_p0_11>.2d, v<proj_a00_11>.2d, v<proj_a20_11>.2d
    add v<proj_r0_11>.2d, v<proj_both11>.2d, v<proj_p0_11>.2d
    sub v<proj_p1_11>.2d, v<proj_a11_11>.2d, v<proj_a21_11>.2d
    add v<proj_r1_11>.2d, v<proj_both11>.2d, v<proj_p1_11>.2d
    stp q<proj_r0_10>, q<proj_r0_11>, [x0, #160]
    stp q<proj_r1_10>, q<proj_r1_11>, [x0, #448]
    ldp q<proj_a00_12>, q<proj_a00_13>, [x1, #192]
    ldp q<proj_a01_12>, q<proj_a01_13>, [x1, #480]
    ldp q<proj_a10_12>, q<proj_a10_13>, [x2, #192]
    ldp q<proj_a11_12>, q<proj_a11_13>, [x2, #480]
    ldp q<proj_a20_12>, q<proj_a20_13>, [x3, #192]
    ldp q<proj_a21_12>, q<proj_a21_13>, [x3, #480]
    add v<proj_both12>.2d, v<proj_a01_12>.2d, v<proj_a10_12>.2d
    sub v<proj_p0_12>.2d, v<proj_a00_12>.2d, v<proj_a20_12>.2d
    add v<proj_r0_12>.2d, v<proj_both12>.2d, v<proj_p0_12>.2d
    sub v<proj_p1_12>.2d, v<proj_a11_12>.2d, v<proj_a21_12>.2d
    add v<proj_r1_12>.2d, v<proj_both12>.2d, v<proj_p1_12>.2d
    add v<proj_both13>.2d, v<proj_a01_13>.2d, v<proj_a10_13>.2d
    sub v<proj_p0_13>.2d, v<proj_a00_13>.2d, v<proj_a20_13>.2d
    add v<proj_r0_13>.2d, v<proj_both13>.2d, v<proj_p0_13>.2d
    sub v<proj_p1_13>.2d, v<proj_a11_13>.2d, v<proj_a21_13>.2d
    add v<proj_r1_13>.2d, v<proj_both13>.2d, v<proj_p1_13>.2d
    stp q<proj_r0_12>, q<proj_r0_13>, [x0, #192]
    stp q<proj_r1_12>, q<proj_r1_13>, [x0, #480]
    ldp q<proj_a00_14>, q<proj_a00_15>, [x1, #224]
    ldp q<proj_a01_14>, q<proj_a01_15>, [x1, #512]
    ldp q<proj_a10_14>, q<proj_a10_15>, [x2, #224]
    ldp q<proj_a11_14>, q<proj_a11_15>, [x2, #512]
    ldp q<proj_a20_14>, q<proj_a20_15>, [x3, #224]
    ldp q<proj_a21_14>, q<proj_a21_15>, [x3, #512]
    add v<proj_both14>.2d, v<proj_a01_14>.2d, v<proj_a10_14>.2d
    sub v<proj_p0_14>.2d, v<proj_a00_14>.2d, v<proj_a20_14>.2d
    add v<proj_r0_14>.2d, v<proj_both14>.2d, v<proj_p0_14>.2d
    sub v<proj_p1_14>.2d, v<proj_a11_14>.2d, v<proj_a21_14>.2d
    add v<proj_r1_14>.2d, v<proj_both14>.2d, v<proj_p1_14>.2d
    add v<proj_both15>.2d, v<proj_a01_15>.2d, v<proj_a10_15>.2d
    sub v<proj_p0_15>.2d, v<proj_a00_15>.2d, v<proj_a20_15>.2d
    add v<proj_r0_15>.2d, v<proj_both15>.2d, v<proj_p0_15>.2d
    sub v<proj_p1_15>.2d, v<proj_a11_15>.2d, v<proj_a21_15>.2d
    add v<proj_r1_15>.2d, v<proj_both15>.2d, v<proj_p1_15>.2d
    stp q<proj_r0_14>, q<proj_r0_15>, [x0, #224]
    stp q<proj_r1_14>, q<proj_r1_15>, [x0, #512]
    ldp q<proj_a00_16>, q<proj_a00_17>, [x1, #256]
    ldr q<proj_a01_16>, [x1, #544]
    ldp q<proj_a10_16>, q<proj_a10_17>, [x2, #256]
    ldr q<proj_a11_16>, [x2, #544]
    ldp q<proj_a20_16>, q<proj_a20_17>, [x3, #256]
    ldr q<proj_a21_16>, [x3, #544]
    add v<proj_both16>.2d, v<proj_a01_16>.2d, v<proj_a10_16>.2d
    sub v<proj_p0_16>.2d, v<proj_a00_16>.2d, v<proj_a20_16>.2d
    add v<proj_r0_16>.2d, v<proj_both16>.2d, v<proj_p0_16>.2d
    sub v<proj_p1_16>.2d, v<proj_a11_16>.2d, v<proj_a21_16>.2d
    add v<proj_r1_16>.2d, v<proj_both16>.2d, v<proj_p1_16>.2d
    sub v<proj_p0_17>.2d, v<proj_a00_17>.2d, v<proj_a20_17>.2d
    add v<proj_r0_17>.2d, v<proj_a10_17>.2d, v<proj_p0_17>.2d
    stp q<proj_r0_16>, q<proj_r0_17>, [x0, #256]
    stp q<proj_r1_16>, q<proj_a10_17>, [x0, #544]
slothy_zone1_end:
slothy_zone2_begin:
    ldr q<proj_s00_0>, [x1, #560]
    ldr q<proj_s01_0>, [x1, #704]
    ldr q<proj_s10_0>, [x2, #560]
    ldr q<proj_s11_0>, [x2, #704]
    ldr q<proj_s20_0>, [x3, #560]
    ldr q<proj_s21_0>, [x3, #704]
    add v<proj_both0>.2d, v<proj_s01_0>.2d, v<proj_s10_0>.2d
    sub v<proj_p0_0>.2d, v<proj_s00_0>.2d, v<proj_s20_0>.2d
    add v<proj_r0_0>.2d, v<proj_both0>.2d, v<proj_p0_0>.2d
    str q<proj_r0_0>, [x0, #576]
    sub v<proj_p1_0>.2d, v<proj_s11_0>.2d, v<proj_s21_0>.2d
    add v<proj_r1_0>.2d, v<proj_both0>.2d, v<proj_p1_0>.2d
    str q<proj_r1_0>, [x0, #720]
    ldr q<proj_s00_2>, [x1, #576]
    ldr q<proj_s01_2>, [x1, #720]
    ldr q<proj_s10_2>, [x2, #576]
    ldr q<proj_s11_2>, [x2, #720]
    ldr q<proj_s20_2>, [x3, #576]
    ldr q<proj_s21_2>, [x3, #720]
    add v<proj_both2>.2d, v<proj_s01_2>.2d, v<proj_s10_2>.2d
    sub v<proj_p0_2>.2d, v<proj_s00_2>.2d, v<proj_s20_2>.2d
    add v<proj_r0_2>.2d, v<proj_both2>.2d, v<proj_p0_2>.2d
    str q<proj_r0_2>, [x0, #592]
    sub v<proj_p1_2>.2d, v<proj_s11_2>.2d, v<proj_s21_2>.2d
    add v<proj_r1_2>.2d, v<proj_both2>.2d, v<proj_p1_2>.2d
    str q<proj_r1_2>, [x0, #736]
    ldr q<proj_s00_4>, [x1, #592]
    ldr q<proj_s01_4>, [x1, #736]
    ldr q<proj_s10_4>, [x2, #592]
    ldr q<proj_s11_4>, [x2, #736]
    ldr q<proj_s20_4>, [x3, #592]
    ldr q<proj_s21_4>, [x3, #736]
    add v<proj_both4>.2d, v<proj_s01_4>.2d, v<proj_s10_4>.2d
    sub v<proj_p0_4>.2d, v<proj_s00_4>.2d, v<proj_s20_4>.2d
    add v<proj_r0_4>.2d, v<proj_both4>.2d, v<proj_p0_4>.2d
    str q<proj_r0_4>, [x0, #608]
    sub v<proj_p1_4>.2d, v<proj_s11_4>.2d, v<proj_s21_4>.2d
    add v<proj_r1_4>.2d, v<proj_both4>.2d, v<proj_p1_4>.2d
    str q<proj_r1_4>, [x0, #752]
    ldr q<proj_s00_6>, [x1, #608]
    ldr q<proj_s01_6>, [x1, #752]
    ldr q<proj_s10_6>, [x2, #608]
    ldr q<proj_s11_6>, [x2, #752]
    ldr q<proj_s20_6>, [x3, #608]
    ldr q<proj_s21_6>, [x3, #752]
    add v<proj_both6>.2d, v<proj_s01_6>.2d, v<proj_s10_6>.2d
    sub v<proj_p0_6>.2d, v<proj_s00_6>.2d, v<proj_s20_6>.2d
    add v<proj_r0_6>.2d, v<proj_both6>.2d, v<proj_p0_6>.2d
    str q<proj_r0_6>, [x0, #624]
    sub v<proj_p1_6>.2d, v<proj_s11_6>.2d, v<proj_s21_6>.2d
    add v<proj_r1_6>.2d, v<proj_both6>.2d, v<proj_p1_6>.2d
    str q<proj_r1_6>, [x0, #768]
    ldr q<proj_s00_8>, [x1, #624]
    ldr q<proj_s01_8>, [x1, #768]
    ldr q<proj_s10_8>, [x2, #624]
    ldr q<proj_s11_8>, [x2, #768]
    ldr q<proj_s20_8>, [x3, #624]
    ldr q<proj_s21_8>, [x3, #768]
    add v<proj_both8>.2d, v<proj_s01_8>.2d, v<proj_s10_8>.2d
    sub v<proj_p0_8>.2d, v<proj_s00_8>.2d, v<proj_s20_8>.2d
    add v<proj_r0_8>.2d, v<proj_both8>.2d, v<proj_p0_8>.2d
    str q<proj_r0_8>, [x0, #640]
    sub v<proj_p1_8>.2d, v<proj_s11_8>.2d, v<proj_s21_8>.2d
    add v<proj_r1_8>.2d, v<proj_both8>.2d, v<proj_p1_8>.2d
    str q<proj_r1_8>, [x0, #784]
    ldr q<proj_s00_10>, [x1, #640]
    ldr q<proj_s01_10>, [x1, #784]
    ldr q<proj_s10_10>, [x2, #640]
    ldr q<proj_s11_10>, [x2, #784]
    ldr q<proj_s20_10>, [x3, #640]
    ldr q<proj_s21_10>, [x3, #784]
    add v<proj_both10>.2d, v<proj_s01_10>.2d, v<proj_s10_10>.2d
    sub v<proj_p0_10>.2d, v<proj_s00_10>.2d, v<proj_s20_10>.2d
    add v<proj_r0_10>.2d, v<proj_both10>.2d, v<proj_p0_10>.2d
    str q<proj_r0_10>, [x0, #656]
    sub v<proj_p1_10>.2d, v<proj_s11_10>.2d, v<proj_s21_10>.2d
    add v<proj_r1_10>.2d, v<proj_both10>.2d, v<proj_p1_10>.2d
    str q<proj_r1_10>, [x0, #800]
    ldr q<proj_s00_12>, [x1, #656]
    ldr q<proj_s01_12>, [x1, #800]
    ldr q<proj_s10_12>, [x2, #656]
    ldr q<proj_s11_12>, [x2, #800]
    ldr q<proj_s20_12>, [x3, #656]
    ldr q<proj_s21_12>, [x3, #800]
    add v<proj_both12>.2d, v<proj_s01_12>.2d, v<proj_s10_12>.2d
    sub v<proj_p0_12>.2d, v<proj_s00_12>.2d, v<proj_s20_12>.2d
    add v<proj_r0_12>.2d, v<proj_both12>.2d, v<proj_p0_12>.2d
    str q<proj_r0_12>, [x0, #672]
    sub v<proj_p1_12>.2d, v<proj_s11_12>.2d, v<proj_s21_12>.2d
    add v<proj_r1_12>.2d, v<proj_both12>.2d, v<proj_p1_12>.2d
    str q<proj_r1_12>, [x0, #816]
    ldr q<proj_s00_14>, [x1, #672]
    ldr q<proj_s01_14>, [x1, #816]
    ldr q<proj_s10_14>, [x2, #672]
    ldr q<proj_s11_14>, [x2, #816]
    ldr q<proj_s20_14>, [x3, #672]
    ldr q<proj_s21_14>, [x3, #816]
    add v<proj_both14>.2d, v<proj_s01_14>.2d, v<proj_s10_14>.2d
    sub v<proj_p0_14>.2d, v<proj_s00_14>.2d, v<proj_s20_14>.2d
    add v<proj_r0_14>.2d, v<proj_both14>.2d, v<proj_p0_14>.2d
    str q<proj_r0_14>, [x0, #688]
    sub v<proj_p1_14>.2d, v<proj_s11_14>.2d, v<proj_s21_14>.2d
    add v<proj_r1_14>.2d, v<proj_both14>.2d, v<proj_p1_14>.2d
    str q<proj_r1_14>, [x0, #832]
    ldr q<proj_s00_16>, [x1, #688]
    ldr q<proj_s01_16>, [x1, #832]
    ldr q<proj_s10_16>, [x2, #688]
    ldr q<proj_s11_16>, [x2, #832]
    ldr q<proj_s20_16>, [x3, #688]
    ldr q<proj_s21_16>, [x3, #832]
    add v<proj_both16>.2d, v<proj_s01_16>.2d, v<proj_s10_16>.2d
    sub v<proj_p0_16>.2d, v<proj_s00_16>.2d, v<proj_s20_16>.2d
    add v<proj_r0_16>.2d, v<proj_both16>.2d, v<proj_p0_16>.2d
    str q<proj_r0_16>, [x0, #704]
    sub v<proj_p1_16>.2d, v<proj_s11_16>.2d, v<proj_s21_16>.2d
    add v<proj_r1_16>.2d, v<proj_both16>.2d, v<proj_p1_16>.2d
    str q<proj_r1_16>, [x0, #848]
slothy_zone2_end:
    ldr x0, [sp, #160]
    // Recover and normalize signed columns 0 through 17.
    add x1, sp, #1728
    add x2, sp, #2032
slothy_zone3_begin:
    ldp x<cell_total0>, x<cell_total1>, [x2, #0]
    ldp x<cell_even0>, x<cell_odd0>, [x1, #-256]
    sub x<cell_sumdiff0>, x<cell_total0>, x<cell_even0>
    sub x<cell_mix0>, x<cell_sumdiff0>, x<cell_odd0>
    and x<cell_low0>, x<cell_mix0>, #0x1fffffff
    add x5, x<cell_even0>, x<cell_low0>, lsl #29
    and x6, x5, #0x3ffffffffffffff
    ldp x<cell_even1>, x<cell_odd1>, [x1, #-240]
    sub x<cell_sumdiff1>, x<cell_total1>, x<cell_even1>
    sub x<cell_mix1>, x<cell_sumdiff1>, x<cell_odd1>
    and x<cell_low1>, x<cell_mix1>, #0x1fffffff
    add x<cell_first1>, x<cell_even1>, x<cell_odd0>
    add x<cell_second1>, x<cell_first1>, x<cell_mix0>, asr #29
    add x<cell_full1>, x<cell_second1>, x<cell_low1>, lsl #29
    add x5, x<cell_full1>, x5, asr #58
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #52
    ldp x<cell_total2>, x<cell_total3>, [x2, #16]
    ldp x<cell_even2>, x<cell_odd2>, [x1, #-224]
    sub x<cell_sumdiff2>, x<cell_total2>, x<cell_even2>
    sub x<cell_mix2>, x<cell_sumdiff2>, x<cell_odd2>
    and x<cell_low2>, x<cell_mix2>, #0x1fffffff
    add x<cell_first2>, x<cell_even2>, x<cell_odd1>
    add x<cell_second2>, x<cell_first2>, x<cell_mix1>, asr #29
    add x<cell_full2>, x<cell_second2>, x<cell_low2>, lsl #29
    add x5, x<cell_full2>, x5, asr #58
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #0]
    ubfx x6, x5, #12, #46
    ldp x<cell_even3>, x<cell_odd3>, [x1, #-208]
    sub x<cell_sumdiff3>, x<cell_total3>, x<cell_even3>
    sub x<cell_mix3>, x<cell_sumdiff3>, x<cell_odd3>
    and x<cell_low3>, x<cell_mix3>, #0x1fffffff
    add x<cell_first3>, x<cell_even3>, x<cell_odd2>
    add x<cell_second3>, x<cell_first3>, x<cell_mix2>, asr #29
    add x<cell_full3>, x<cell_second3>, x<cell_low3>, lsl #29
    add x5, x<cell_full3>, x5, asr #58
    orr x7, x6, x5, lsl #46
    ubfx x6, x5, #18, #40
    ldp x<cell_total4>, x<cell_total5>, [x2, #32]
    ldp x<cell_even4>, x<cell_odd4>, [x1, #-192]
    sub x<cell_sumdiff4>, x<cell_total4>, x<cell_even4>
    sub x<cell_mix4>, x<cell_sumdiff4>, x<cell_odd4>
    and x<cell_low4>, x<cell_mix4>, #0x1fffffff
    add x<cell_first4>, x<cell_even4>, x<cell_odd3>
    add x<cell_second4>, x<cell_first4>, x<cell_mix3>, asr #29
    add x<cell_full4>, x<cell_second4>, x<cell_low4>, lsl #29
    add x5, x<cell_full4>, x5, asr #58
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #16]
    ubfx x6, x5, #24, #34
    ldp x<cell_even5>, x<cell_odd5>, [x1, #-176]
    sub x<cell_sumdiff5>, x<cell_total5>, x<cell_even5>
    sub x<cell_mix5>, x<cell_sumdiff5>, x<cell_odd5>
    and x<cell_low5>, x<cell_mix5>, #0x1fffffff
    add x<cell_first5>, x<cell_even5>, x<cell_odd4>
    add x<cell_second5>, x<cell_first5>, x<cell_mix4>, asr #29
    add x<cell_full5>, x<cell_second5>, x<cell_low5>, lsl #29
    add x5, x<cell_full5>, x5, asr #58
    orr x7, x6, x5, lsl #34
    ubfx x6, x5, #30, #28
    ldp x<cell_total6>, x<cell_total7>, [x2, #48]
    ldp x<cell_even6>, x<cell_odd6>, [x1, #-160]
    sub x<cell_sumdiff6>, x<cell_total6>, x<cell_even6>
    sub x<cell_mix6>, x<cell_sumdiff6>, x<cell_odd6>
    and x<cell_low6>, x<cell_mix6>, #0x1fffffff
    add x<cell_first6>, x<cell_even6>, x<cell_odd5>
    add x<cell_second6>, x<cell_first6>, x<cell_mix5>, asr #29
    add x<cell_full6>, x<cell_second6>, x<cell_low6>, lsl #29
    add x5, x<cell_full6>, x5, asr #58
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #32]
    ubfx x6, x5, #36, #22
    ldp x<cell_even7>, x<cell_odd7>, [x1, #-144]
    sub x<cell_sumdiff7>, x<cell_total7>, x<cell_even7>
    sub x<cell_mix7>, x<cell_sumdiff7>, x<cell_odd7>
    and x<cell_low7>, x<cell_mix7>, #0x1fffffff
    add x<cell_first7>, x<cell_even7>, x<cell_odd6>
    add x<cell_second7>, x<cell_first7>, x<cell_mix6>, asr #29
    add x<cell_full7>, x<cell_second7>, x<cell_low7>, lsl #29
    add x5, x<cell_full7>, x5, asr #58
    orr x7, x6, x5, lsl #22
    ubfx x6, x5, #42, #16
    ldp x<cell_total8>, x<cell_total9>, [x2, #64]
    ldp x<cell_even8>, x<cell_odd8>, [x1, #-128]
    sub x<cell_sumdiff8>, x<cell_total8>, x<cell_odd8>
    sub x<cell_mix8>, x<cell_sumdiff8>, x<cell_even8>
    and x<cell_low8>, x<cell_mix8>, #0x1fffffff
    add x<cell_first8>, x<cell_even8>, x<cell_odd7>
    add x<cell_second8>, x<cell_first8>, x<cell_mix7>, asr #29
    add x<cell_full8>, x<cell_second8>, x<cell_low8>, lsl #29
    add x5, x<cell_full8>, x5, asr #58
    orr x6, x6, x5, lsl #16
    stp x7, x6, [x0, #48]
    ubfx x6, x5, #48, #10
    ldp x<cell_even9>, x<cell_odd9>, [x1, #-112]
    sub x<cell_sumdiff9>, x<cell_total9>, x<cell_odd9>
    sub x<cell_mix9>, x<cell_sumdiff9>, x<cell_even9>
    and x<cell_low9>, x<cell_mix9>, #0x1fffffff
    add x<cell_first9>, x<cell_even9>, x<cell_odd8>
    add x<cell_second9>, x<cell_first9>, x<cell_mix8>, asr #29
    add x<cell_full9>, x<cell_second9>, x<cell_low9>, lsl #29
    add x5, x<cell_full9>, x5, asr #58
    orr x7, x6, x5, lsl #10
    ubfx x6, x5, #54, #4
    ldp x<cell_total10>, x<cell_total11>, [x2, #80]
    ldp x<cell_even10>, x<cell_odd10>, [x1, #-96]
    sub x<cell_sumdiff10>, x<cell_total10>, x<cell_odd10>
    sub x<cell_mix10>, x<cell_sumdiff10>, x<cell_even10>
    and x<cell_low10>, x<cell_mix10>, #0x1fffffff
    add x<cell_first10>, x<cell_even10>, x<cell_odd9>
    add x<cell_second10>, x<cell_first10>, x<cell_mix9>, asr #29
    add x<cell_full10>, x<cell_second10>, x<cell_low10>, lsl #29
    add x5, x<cell_full10>, x5, asr #58
    bfi x6, x5, #4, #58
    ldp x<cell_even11>, x<cell_odd11>, [x1, #-80]
    sub x<cell_sumdiff11>, x<cell_total11>, x<cell_odd11>
    sub x<cell_mix11>, x<cell_sumdiff11>, x<cell_even11>
    and x<cell_low11>, x<cell_mix11>, #0x1fffffff
    add x<cell_first11>, x<cell_even11>, x<cell_odd10>
    add x<cell_second11>, x<cell_first11>, x<cell_mix10>, asr #29
    add x<cell_full11>, x<cell_second11>, x<cell_low11>, lsl #29
    add x5, x<cell_full11>, x5, asr #58
    orr x6, x6, x5, lsl #62
    stp x7, x6, [x0, #64]
    ubfx x6, x5, #2, #56
    ldp x<cell_total12>, x<cell_total13>, [x2, #96]
    ldp x<cell_even12>, x<cell_odd12>, [x1, #-64]
    sub x<cell_sumdiff12>, x<cell_total12>, x<cell_odd12>
    sub x<cell_mix12>, x<cell_sumdiff12>, x<cell_even12>
    and x<cell_low12>, x<cell_mix12>, #0x1fffffff
    add x<cell_first12>, x<cell_even12>, x<cell_odd11>
    add x<cell_second12>, x<cell_first12>, x<cell_mix11>, asr #29
    add x<cell_full12>, x<cell_second12>, x<cell_low12>, lsl #29
    add x5, x<cell_full12>, x5, asr #58
    orr x7, x6, x5, lsl #56
    ubfx x6, x5, #8, #50
    ldp x<cell_even13>, x<cell_odd13>, [x1, #-48]
    sub x<cell_sumdiff13>, x<cell_total13>, x<cell_odd13>
    sub x<cell_mix13>, x<cell_sumdiff13>, x<cell_even13>
    and x<cell_low13>, x<cell_mix13>, #0x1fffffff
    add x<cell_first13>, x<cell_even13>, x<cell_odd12>
    add x<cell_second13>, x<cell_first13>, x<cell_mix12>, asr #29
    add x<cell_full13>, x<cell_second13>, x<cell_low13>, lsl #29
    add x5, x<cell_full13>, x5, asr #58
    orr x6, x6, x5, lsl #50
    stp x7, x6, [x0, #80]
    ubfx x6, x5, #14, #44
    ldp x<cell_total14>, x<cell_total15>, [x2, #112]
    ldp x<cell_even14>, x<cell_odd14>, [x1, #-32]
    sub x<cell_sumdiff14>, x<cell_total14>, x<cell_odd14>
    sub x<cell_mix14>, x<cell_sumdiff14>, x<cell_even14>
    and x<cell_low14>, x<cell_mix14>, #0x1fffffff
    add x<cell_first14>, x<cell_even14>, x<cell_odd13>
    add x<cell_second14>, x<cell_first14>, x<cell_mix13>, asr #29
    add x<cell_full14>, x<cell_second14>, x<cell_low14>, lsl #29
    add x5, x<cell_full14>, x5, asr #58
    orr x7, x6, x5, lsl #44
    ubfx x6, x5, #20, #38
    ldp x<cell_even15>, x<cell_odd15>, [x1, #-16]
    sub x<cell_sumdiff15>, x<cell_total15>, x<cell_odd15>
    sub x<cell_mix15>, x<cell_sumdiff15>, x<cell_even15>
    and x<cell_low15>, x<cell_mix15>, #0x1fffffff
    add x<cell_first15>, x<cell_even15>, x<cell_odd14>
    add x<cell_second15>, x<cell_first15>, x<cell_mix14>, asr #29
    add x<cell_full15>, x<cell_second15>, x<cell_low15>, lsl #29
    add x5, x<cell_full15>, x5, asr #58
    orr x6, x6, x5, lsl #38
    stp x7, x6, [x0, #96]
    ubfx x6, x5, #26, #32
    ldp x<cell_total16>, x<cell_total17>, [x2, #128]
    ldp x<cell_even16>, x<cell_odd16>, [x1, #0]
    sub x<cell_sumdiff16>, x<cell_total16>, x<cell_even16>
    sub x<cell_mix16>, x<cell_sumdiff16>, x<cell_odd16>
    and x<cell_low16>, x<cell_mix16>, #0x1fffffff
    add x<cell_first16>, x<cell_even16>, x<cell_odd15>
    add x<cell_second16>, x<cell_first16>, x<cell_mix15>, asr #29
    add x<cell_full16>, x<cell_second16>, x<cell_low16>, lsl #29
    add x5, x<cell_full16>, x5, asr #58
    orr x7, x6, x5, lsl #32
    ubfx x6, x5, #32, #26
    ldp x<cell_even17>, x3, [x1, #16]
    sub x<cell_sumdiff17>, x<cell_total17>, x<cell_even17>
    sub x4, x<cell_sumdiff17>, x3
    and x<cell_low17>, x4, #0x1fffffff
    add x<cell_first17>, x<cell_even17>, x<cell_odd16>
    add x<cell_second17>, x<cell_first17>, x<cell_mix16>, asr #29
    add x<cell_full17>, x<cell_second17>, x<cell_low17>, lsl #29
    add x5, x<cell_full17>, x5, asr #58
    orr x6, x6, x5, lsl #26
    stp x7, x6, [x0, #112]
    ubfx x6, x5, #38, #20
slothy_zone3_end:
    // Recover and normalize signed columns 18 through 53.
    add x1, sp, #432
    add x2, sp, #752
slothy_zone4_begin:
    ldp x<cell_total18>, x<cell_total19>, [x2, #0]
    ldp x<cell_even18>, x<cell_odd18>, [x1, #-256]
    sub x<cell_sumdiff18>, x<cell_total18>, x<cell_even18>
    sub x<cell_mix18>, x<cell_sumdiff18>, x<cell_odd18>
    and x<cell_low18>, x<cell_mix18>, #0x1fffffff
    add x<cell_first18>, x<cell_even18>, x3
    add x<cell_second18>, x<cell_first18>, x4, asr #29
    add x<cell_full18>, x<cell_second18>, x<cell_low18>, lsl #29
    add x5, x<cell_full18>, x5, asr #58
    orr x7, x6, x5, lsl #20
    ubfx x6, x5, #44, #14
    ldp x<cell_even19>, x<cell_odd19>, [x1, #-240]
    sub x<cell_sumdiff19>, x<cell_total19>, x<cell_even19>
    sub x<cell_mix19>, x<cell_sumdiff19>, x<cell_odd19>
    and x<cell_low19>, x<cell_mix19>, #0x1fffffff
    add x<cell_first19>, x<cell_even19>, x<cell_odd18>
    add x<cell_second19>, x<cell_first19>, x<cell_mix18>, asr #29
    add x<cell_full19>, x<cell_second19>, x<cell_low19>, lsl #29
    add x5, x<cell_full19>, x5, asr #58
    orr x6, x6, x5, lsl #14
    stp x7, x6, [x0, #128]
    ubfx x6, x5, #50, #8
    ldp x<cell_total20>, x<cell_total21>, [x2, #16]
    ldp x<cell_even20>, x<cell_odd20>, [x1, #-224]
    sub x<cell_sumdiff20>, x<cell_total20>, x<cell_even20>
    sub x<cell_mix20>, x<cell_sumdiff20>, x<cell_odd20>
    and x<cell_low20>, x<cell_mix20>, #0x1fffffff
    add x<cell_first20>, x<cell_even20>, x<cell_odd19>
    add x<cell_second20>, x<cell_first20>, x<cell_mix19>, asr #29
    add x<cell_full20>, x<cell_second20>, x<cell_low20>, lsl #29
    add x5, x<cell_full20>, x5, asr #58
    orr x7, x6, x5, lsl #8
    ubfx x6, x5, #56, #2
    ldp x<cell_even21>, x<cell_odd21>, [x1, #-208]
    sub x<cell_sumdiff21>, x<cell_total21>, x<cell_even21>
    sub x<cell_mix21>, x<cell_sumdiff21>, x<cell_odd21>
    and x<cell_low21>, x<cell_mix21>, #0x1fffffff
    add x<cell_first21>, x<cell_even21>, x<cell_odd20>
    add x<cell_second21>, x<cell_first21>, x<cell_mix20>, asr #29
    add x<cell_full21>, x<cell_second21>, x<cell_low21>, lsl #29
    add x5, x<cell_full21>, x5, asr #58
    bfi x6, x5, #2, #58
    ldp x<cell_total22>, x<cell_total23>, [x2, #32]
    ldp x<cell_even22>, x<cell_odd22>, [x1, #-192]
    sub x<cell_sumdiff22>, x<cell_total22>, x<cell_even22>
    sub x<cell_mix22>, x<cell_sumdiff22>, x<cell_odd22>
    and x<cell_low22>, x<cell_mix22>, #0x1fffffff
    add x<cell_first22>, x<cell_even22>, x<cell_odd21>
    add x<cell_second22>, x<cell_first22>, x<cell_mix21>, asr #29
    add x<cell_full22>, x<cell_second22>, x<cell_low22>, lsl #29
    add x5, x<cell_full22>, x5, asr #58
    orr x6, x6, x5, lsl #60
    stp x7, x6, [x0, #144]
    ubfx x6, x5, #4, #54
    ldp x<cell_even23>, x<cell_odd23>, [x1, #-176]
    sub x<cell_sumdiff23>, x<cell_total23>, x<cell_even23>
    sub x<cell_mix23>, x<cell_sumdiff23>, x<cell_odd23>
    and x<cell_low23>, x<cell_mix23>, #0x1fffffff
    add x<cell_first23>, x<cell_even23>, x<cell_odd22>
    add x<cell_second23>, x<cell_first23>, x<cell_mix22>, asr #29
    add x<cell_full23>, x<cell_second23>, x<cell_low23>, lsl #29
    add x5, x<cell_full23>, x5, asr #58
    orr x7, x6, x5, lsl #54
    ubfx x6, x5, #10, #48
    ldp x<cell_total24>, x<cell_total25>, [x2, #48]
    ldp x<cell_even24>, x<cell_odd24>, [x1, #-160]
    sub x<cell_sumdiff24>, x<cell_total24>, x<cell_odd24>
    sub x<cell_mix24>, x<cell_sumdiff24>, x<cell_even24>
    and x<cell_low24>, x<cell_mix24>, #0x1fffffff
    add x<cell_first24>, x<cell_even24>, x<cell_odd23>
    add x<cell_second24>, x<cell_first24>, x<cell_mix23>, asr #29
    add x<cell_full24>, x<cell_second24>, x<cell_low24>, lsl #29
    add x5, x<cell_full24>, x5, asr #58
    orr x6, x6, x5, lsl #48
    stp x7, x6, [x0, #160]
    ubfx x6, x5, #16, #42
    ldp x<cell_even25>, x<cell_odd25>, [x1, #-144]
    sub x<cell_sumdiff25>, x<cell_total25>, x<cell_odd25>
    sub x<cell_mix25>, x<cell_sumdiff25>, x<cell_even25>
    and x<cell_low25>, x<cell_mix25>, #0x1fffffff
    add x<cell_first25>, x<cell_even25>, x<cell_odd24>
    add x<cell_second25>, x<cell_first25>, x<cell_mix24>, asr #29
    add x<cell_full25>, x<cell_second25>, x<cell_low25>, lsl #29
    add x5, x<cell_full25>, x5, asr #58
    orr x7, x6, x5, lsl #42
    ubfx x6, x5, #22, #36
    ldp x<cell_total26>, x<cell_total27>, [x2, #64]
    ldp x<cell_even26>, x<cell_odd26>, [x1, #-128]
    sub x<cell_sumdiff26>, x<cell_total26>, x<cell_odd26>
    sub x<cell_mix26>, x<cell_sumdiff26>, x<cell_even26>
    and x<cell_low26>, x<cell_mix26>, #0x1fffffff
    add x<cell_first26>, x<cell_even26>, x<cell_odd25>
    add x<cell_second26>, x<cell_first26>, x<cell_mix25>, asr #29
    add x<cell_full26>, x<cell_second26>, x<cell_low26>, lsl #29
    add x5, x<cell_full26>, x5, asr #58
    orr x6, x6, x5, lsl #36
    stp x7, x6, [x0, #176]
    ubfx x6, x5, #28, #30
    ldp x<cell_even27>, x<cell_odd27>, [x1, #-112]
    sub x<cell_sumdiff27>, x<cell_total27>, x<cell_odd27>
    sub x<cell_mix27>, x<cell_sumdiff27>, x<cell_even27>
    and x<cell_low27>, x<cell_mix27>, #0x1fffffff
    add x<cell_first27>, x<cell_even27>, x<cell_odd26>
    add x<cell_second27>, x<cell_first27>, x<cell_mix26>, asr #29
    add x<cell_full27>, x<cell_second27>, x<cell_low27>, lsl #29
    add x5, x<cell_full27>, x5, asr #58
    orr x7, x6, x5, lsl #30
    ubfx x6, x5, #34, #24
    ldp x<cell_total28>, x<cell_total29>, [x2, #80]
    ldp x<cell_even28>, x<cell_odd28>, [x1, #-96]
    sub x<cell_sumdiff28>, x<cell_total28>, x<cell_odd28>
    sub x<cell_mix28>, x<cell_sumdiff28>, x<cell_even28>
    and x<cell_low28>, x<cell_mix28>, #0x1fffffff
    add x<cell_first28>, x<cell_even28>, x<cell_odd27>
    add x<cell_second28>, x<cell_first28>, x<cell_mix27>, asr #29
    add x<cell_full28>, x<cell_second28>, x<cell_low28>, lsl #29
    add x5, x<cell_full28>, x5, asr #58
    orr x6, x6, x5, lsl #24
    stp x7, x6, [x0, #192]
    ubfx x6, x5, #40, #18
    ldp x<cell_even29>, x<cell_odd29>, [x1, #-80]
    sub x<cell_sumdiff29>, x<cell_total29>, x<cell_odd29>
    sub x<cell_mix29>, x<cell_sumdiff29>, x<cell_even29>
    and x<cell_low29>, x<cell_mix29>, #0x1fffffff
    add x<cell_first29>, x<cell_even29>, x<cell_odd28>
    add x<cell_second29>, x<cell_first29>, x<cell_mix28>, asr #29
    add x<cell_full29>, x<cell_second29>, x<cell_low29>, lsl #29
    add x5, x<cell_full29>, x5, asr #58
    orr x7, x6, x5, lsl #18
    ubfx x6, x5, #46, #12
    ldp x<cell_total30>, x<cell_total31>, [x2, #96]
    ldp x<cell_even30>, x<cell_odd30>, [x1, #-64]
    sub x<cell_sumdiff30>, x<cell_total30>, x<cell_odd30>
    sub x<cell_mix30>, x<cell_sumdiff30>, x<cell_even30>
    and x<cell_low30>, x<cell_mix30>, #0x1fffffff
    add x<cell_first30>, x<cell_even30>, x<cell_odd29>
    add x<cell_second30>, x<cell_first30>, x<cell_mix29>, asr #29
    add x<cell_full30>, x<cell_second30>, x<cell_low30>, lsl #29
    add x5, x<cell_full30>, x5, asr #58
    orr x6, x6, x5, lsl #12
    stp x7, x6, [x0, #208]
    ubfx x6, x5, #52, #6
    ldp x<cell_even31>, x<cell_odd31>, [x1, #-48]
    sub x<cell_sumdiff31>, x<cell_total31>, x<cell_odd31>
    sub x<cell_mix31>, x<cell_sumdiff31>, x<cell_even31>
    and x<cell_low31>, x<cell_mix31>, #0x1fffffff
    add x<cell_first31>, x<cell_even31>, x<cell_odd30>
    add x<cell_second31>, x<cell_first31>, x<cell_mix30>, asr #29
    add x<cell_full31>, x<cell_second31>, x<cell_low31>, lsl #29
    add x5, x<cell_full31>, x5, asr #58
    orr x7, x6, x5, lsl #6
    ldp x<cell_total32>, x<cell_total33>, [x2, #112]
    ldp x<cell_even32>, x<cell_odd32>, [x1, #-32]
    sub x<cell_sumdiff32>, x<cell_total32>, x<cell_even32>
    sub x<cell_mix32>, x<cell_sumdiff32>, x<cell_odd32>
    and x<cell_low32>, x<cell_mix32>, #0x1fffffff
    add x<cell_first32>, x<cell_even32>, x<cell_odd31>
    add x<cell_second32>, x<cell_first32>, x<cell_mix31>, asr #29
    add x<cell_full32>, x<cell_second32>, x<cell_low32>, lsl #29
    add x5, x<cell_full32>, x5, asr #58
    and x6, x5, #0x3ffffffffffffff
    ldp x<cell_even33>, x<cell_odd33>, [x1, #-16]
    sub x<cell_sumdiff33>, x<cell_total33>, x<cell_even33>
    sub x<cell_mix33>, x<cell_sumdiff33>, x<cell_odd33>
    and x<cell_low33>, x<cell_mix33>, #0x1fffffff
    add x<cell_first33>, x<cell_even33>, x<cell_odd32>
    add x<cell_second33>, x<cell_first33>, x<cell_mix32>, asr #29
    add x<cell_full33>, x<cell_second33>, x<cell_low33>, lsl #29
    add x5, x<cell_full33>, x5, asr #58
    orr x6, x6, x5, lsl #58
    stp x7, x6, [x0, #224]
    ubfx x6, x5, #6, #52
    ldp x<cell_total34>, x<cell_total35>, [x2, #128]
    ldp x<cell_even34>, x<cell_odd34>, [x1, #0]
    sub x<cell_sumdiff34>, x<cell_total34>, x<cell_even34>
    sub x<cell_mix34>, x<cell_sumdiff34>, x<cell_odd34>
    and x<cell_low34>, x<cell_mix34>, #0x1fffffff
    add x<cell_first34>, x<cell_even34>, x<cell_odd33>
    add x<cell_second34>, x<cell_first34>, x<cell_mix33>, asr #29
    add x<cell_full34>, x<cell_second34>, x<cell_low34>, lsl #29
    add x5, x<cell_full34>, x5, asr #58
    orr x7, x6, x5, lsl #52
    ubfx x6, x5, #12, #46
    ldp x<cell_even35>, x3, [x1, #16]
    sub x<cell_sumdiff35>, x<cell_total35>, x<cell_even35>
    sub x4, x<cell_sumdiff35>, x3
    and x<cell_low35>, x4, #0x1fffffff
    add x<cell_first35>, x<cell_even35>, x<cell_odd34>
    add x<cell_second35>, x<cell_first35>, x<cell_mix34>, asr #29
    add x<cell_full35>, x<cell_second35>, x<cell_low35>, lsl #29
    add x5, x<cell_full35>, x5, asr #58
    orr x6, x6, x5, lsl #46
    stp x7, x6, [x0, #240]
    ubfx x6, x5, #18, #40
slothy_zone4_end:
slothy_zone5_begin:
    ldp x<cell_total36>, x<cell_total37>, [x2, #144]
    ldp x<cell_even36>, x<cell_odd36>, [x1, #32]
    sub x<cell_sumdiff36>, x<cell_total36>, x<cell_even36>
    sub x<cell_mix36>, x<cell_sumdiff36>, x<cell_odd36>
    and x<cell_low36>, x<cell_mix36>, #0x1fffffff
    add x<cell_first36>, x<cell_even36>, x3
    add x<cell_second36>, x<cell_first36>, x4, asr #29
    add x<cell_full36>, x<cell_second36>, x<cell_low36>, lsl #29
    add x5, x<cell_full36>, x5, asr #58
    orr x7, x6, x5, lsl #40
    ubfx x6, x5, #24, #34
    ldp x<cell_even37>, x<cell_odd37>, [x1, #48]
    sub x<cell_sumdiff37>, x<cell_total37>, x<cell_even37>
    sub x<cell_mix37>, x<cell_sumdiff37>, x<cell_odd37>
    and x<cell_low37>, x<cell_mix37>, #0x1fffffff
    add x<cell_first37>, x<cell_even37>, x<cell_odd36>
    add x<cell_second37>, x<cell_first37>, x<cell_mix36>, asr #29
    add x<cell_full37>, x<cell_second37>, x<cell_low37>, lsl #29
    add x5, x<cell_full37>, x5, asr #58
    orr x6, x6, x5, lsl #34
    stp x7, x6, [x0, #256]
    ubfx x6, x5, #30, #28
    ldp x<cell_total38>, x<cell_total39>, [x2, #160]
    ldp x<cell_even38>, x<cell_odd38>, [x1, #64]
    sub x<cell_sumdiff38>, x<cell_total38>, x<cell_even38>
    sub x<cell_mix38>, x<cell_sumdiff38>, x<cell_odd38>
    and x<cell_low38>, x<cell_mix38>, #0x1fffffff
    add x<cell_first38>, x<cell_even38>, x<cell_odd37>
    add x<cell_second38>, x<cell_first38>, x<cell_mix37>, asr #29
    add x<cell_full38>, x<cell_second38>, x<cell_low38>, lsl #29
    add x5, x<cell_full38>, x5, asr #58
    orr x7, x6, x5, lsl #28
    ubfx x6, x5, #36, #22
    ldp x<cell_even39>, x<cell_odd39>, [x1, #80]
    sub x<cell_sumdiff39>, x<cell_total39>, x<cell_even39>
    sub x<cell_mix39>, x<cell_sumdiff39>, x<cell_odd39>
    and x<cell_low39>, x<cell_mix39>, #0x1fffffff
    add x<cell_first39>, x<cell_even39>, x<cell_odd38>
    add x<cell_second39>, x<cell_first39>, x<cell_mix38>, asr #29
    add x<cell_full39>, x<cell_second39>, x<cell_low39>, lsl #29
    add x5, x<cell_full39>, x5, asr #58
    orr x6, x6, x5, lsl #22
    stp x7, x6, [x0, #272]
    ubfx x6, x5, #42, #16
    ldp x<cell_total40>, x<cell_total41>, [x2, #176]
    ldp x<cell_even40>, x<cell_odd40>, [x1, #96]
    sub x<cell_sumdiff40>, x<cell_total40>, x<cell_odd40>
    sub x<cell_mix40>, x<cell_sumdiff40>, x<cell_even40>
    and x<cell_low40>, x<cell_mix40>, #0x1fffffff
    add x<cell_first40>, x<cell_even40>, x<cell_odd39>
    add x<cell_second40>, x<cell_first40>, x<cell_mix39>, asr #29
    add x<cell_full40>, x<cell_second40>, x<cell_low40>, lsl #29
    add x5, x<cell_full40>, x5, asr #58
    orr x7, x6, x5, lsl #16
    ubfx x6, x5, #48, #10
    ldp x<cell_even41>, x<cell_odd41>, [x1, #112]
    sub x<cell_sumdiff41>, x<cell_total41>, x<cell_odd41>
    sub x<cell_mix41>, x<cell_sumdiff41>, x<cell_even41>
    and x<cell_low41>, x<cell_mix41>, #0x1fffffff
    add x<cell_first41>, x<cell_even41>, x<cell_odd40>
    add x<cell_second41>, x<cell_first41>, x<cell_mix40>, asr #29
    add x<cell_full41>, x<cell_second41>, x<cell_low41>, lsl #29
    add x5, x<cell_full41>, x5, asr #58
    orr x6, x6, x5, lsl #10
    stp x7, x6, [x0, #288]
    ubfx x6, x5, #54, #4
    ldp x<cell_total42>, x<cell_total43>, [x2, #192]
    ldp x<cell_even42>, x<cell_odd42>, [x1, #128]
    sub x<cell_sumdiff42>, x<cell_total42>, x<cell_odd42>
    sub x<cell_mix42>, x<cell_sumdiff42>, x<cell_even42>
    and x<cell_low42>, x<cell_mix42>, #0x1fffffff
    add x<cell_first42>, x<cell_even42>, x<cell_odd41>
    add x<cell_second42>, x<cell_first42>, x<cell_mix41>, asr #29
    add x<cell_full42>, x<cell_second42>, x<cell_low42>, lsl #29
    add x5, x<cell_full42>, x5, asr #58
    bfi x6, x5, #4, #58
    ldp x<cell_even43>, x<cell_odd43>, [x1, #144]
    sub x<cell_sumdiff43>, x<cell_total43>, x<cell_odd43>
    sub x<cell_mix43>, x<cell_sumdiff43>, x<cell_even43>
    and x<cell_low43>, x<cell_mix43>, #0x1fffffff
    add x<cell_first43>, x<cell_even43>, x<cell_odd42>
    add x<cell_second43>, x<cell_first43>, x<cell_mix42>, asr #29
    add x<cell_full43>, x<cell_second43>, x<cell_low43>, lsl #29
    add x5, x<cell_full43>, x5, asr #58
    orr x7, x6, x5, lsl #62
    ubfx x6, x5, #2, #56
    ldp x<cell_total44>, x<cell_total45>, [x2, #208]
    ldp x<cell_even44>, x<cell_odd44>, [x1, #160]
    sub x<cell_sumdiff44>, x<cell_total44>, x<cell_odd44>
    sub x<cell_mix44>, x<cell_sumdiff44>, x<cell_even44>
    and x<cell_low44>, x<cell_mix44>, #0x1fffffff
    add x<cell_first44>, x<cell_even44>, x<cell_odd43>
    add x<cell_second44>, x<cell_first44>, x<cell_mix43>, asr #29
    add x<cell_full44>, x<cell_second44>, x<cell_low44>, lsl #29
    add x5, x<cell_full44>, x5, asr #58
    orr x6, x6, x5, lsl #56
    stp x7, x6, [x0, #304]
    ubfx x6, x5, #8, #50
    ldp x<cell_even45>, x<cell_odd45>, [x1, #176]
    sub x<cell_sumdiff45>, x<cell_total45>, x<cell_odd45>
    sub x<cell_mix45>, x<cell_sumdiff45>, x<cell_even45>
    and x<cell_low45>, x<cell_mix45>, #0x1fffffff
    add x<cell_first45>, x<cell_even45>, x<cell_odd44>
    add x<cell_second45>, x<cell_first45>, x<cell_mix44>, asr #29
    add x<cell_full45>, x<cell_second45>, x<cell_low45>, lsl #29
    add x5, x<cell_full45>, x5, asr #58
    orr x7, x6, x5, lsl #50
    ubfx x6, x5, #14, #44
    ldp x<cell_total46>, x<cell_total47>, [x2, #224]
    ldp x<cell_even46>, x<cell_odd46>, [x1, #192]
    sub x<cell_sumdiff46>, x<cell_total46>, x<cell_odd46>
    sub x<cell_mix46>, x<cell_sumdiff46>, x<cell_even46>
    and x<cell_low46>, x<cell_mix46>, #0x1fffffff
    add x<cell_first46>, x<cell_even46>, x<cell_odd45>
    add x<cell_second46>, x<cell_first46>, x<cell_mix45>, asr #29
    add x<cell_full46>, x<cell_second46>, x<cell_low46>, lsl #29
    add x5, x<cell_full46>, x5, asr #58
    orr x6, x6, x5, lsl #44
    stp x7, x6, [x0, #320]
    ubfx x6, x5, #20, #38
    ldp x<cell_even47>, x<cell_odd47>, [x1, #208]
    sub x<cell_sumdiff47>, x<cell_total47>, x<cell_odd47>
    sub x<cell_mix47>, x<cell_sumdiff47>, x<cell_even47>
    and x<cell_low47>, x<cell_mix47>, #0x1fffffff
    add x<cell_first47>, x<cell_even47>, x<cell_odd46>
    add x<cell_second47>, x<cell_first47>, x<cell_mix46>, asr #29
    add x<cell_full47>, x<cell_second47>, x<cell_low47>, lsl #29
    add x5, x<cell_full47>, x5, asr #58
    orr x7, x6, x5, lsl #38
    ubfx x6, x5, #26, #32
    ldp x<cell_total48>, x<cell_total49>, [x2, #240]
    ldp x<cell_even48>, x<cell_odd48>, [x1, #224]
    sub x<cell_sumdiff48>, x<cell_total48>, x<cell_even48>
    sub x<cell_mix48>, x<cell_sumdiff48>, x<cell_odd48>
    and x<cell_low48>, x<cell_mix48>, #0x1fffffff
    add x<cell_first48>, x<cell_even48>, x<cell_odd47>
    add x<cell_second48>, x<cell_first48>, x<cell_mix47>, asr #29
    add x<cell_full48>, x<cell_second48>, x<cell_low48>, lsl #29
    add x5, x<cell_full48>, x5, asr #58
    orr x6, x6, x5, lsl #32
    stp x7, x6, [x0, #336]
    ubfx x6, x5, #32, #26
    ldp x<cell_even49>, x<cell_odd49>, [x1, #240]
    sub x<cell_sumdiff49>, x<cell_total49>, x<cell_even49>
    sub x<cell_mix49>, x<cell_sumdiff49>, x<cell_odd49>
    and x<cell_low49>, x<cell_mix49>, #0x1fffffff
    add x<cell_first49>, x<cell_even49>, x<cell_odd48>
    add x<cell_second49>, x<cell_first49>, x<cell_mix48>, asr #29
    add x<cell_full49>, x<cell_second49>, x<cell_low49>, lsl #29
    add x5, x<cell_full49>, x5, asr #58
    orr x7, x6, x5, lsl #26
    ubfx x6, x5, #38, #20
    ldp x<cell_total50>, x<cell_total51>, [x2, #256]
    ldp x<cell_even50>, x<cell_odd50>, [x1, #256]
    sub x<cell_sumdiff50>, x<cell_total50>, x<cell_even50>
    sub x<cell_mix50>, x<cell_sumdiff50>, x<cell_odd50>
    and x<cell_low50>, x<cell_mix50>, #0x1fffffff
    add x<cell_first50>, x<cell_even50>, x<cell_odd49>
    add x<cell_second50>, x<cell_first50>, x<cell_mix49>, asr #29
    add x<cell_full50>, x<cell_second50>, x<cell_low50>, lsl #29
    add x5, x<cell_full50>, x5, asr #58
    orr x6, x6, x5, lsl #20
    stp x7, x6, [x0, #352]
    ubfx x6, x5, #44, #14
    ldp x<cell_even51>, x<cell_odd51>, [x1, #272]
    sub x<cell_sumdiff51>, x<cell_total51>, x<cell_even51>
    sub x<cell_mix51>, x<cell_sumdiff51>, x<cell_odd51>
    and x<cell_low51>, x<cell_mix51>, #0x1fffffff
    add x<cell_first51>, x<cell_even51>, x<cell_odd50>
    add x<cell_second51>, x<cell_first51>, x<cell_mix50>, asr #29
    add x<cell_full51>, x<cell_second51>, x<cell_low51>, lsl #29
    add x5, x<cell_full51>, x5, asr #58
    orr x7, x6, x5, lsl #14
    ubfx x6, x5, #50, #8
    ldp x<cell_total52>, x<cell_total53>, [x2, #272]
    ldp x<cell_even52>, x<cell_odd52>, [x1, #288]
    sub x<cell_sumdiff52>, x<cell_total52>, x<cell_even52>
    sub x<cell_mix52>, x<cell_sumdiff52>, x<cell_odd52>
    and x<cell_low52>, x<cell_mix52>, #0x1fffffff
    add x<cell_first52>, x<cell_even52>, x<cell_odd51>
    add x<cell_second52>, x<cell_first52>, x<cell_mix51>, asr #29
    add x<cell_full52>, x<cell_second52>, x<cell_low52>, lsl #29
    add x5, x<cell_full52>, x5, asr #58
    orr x6, x6, x5, lsl #8
    stp x7, x6, [x0, #368]
    ubfx x6, x5, #56, #2
    ldp x<cell_even53>, x3, [x1, #304]
    sub x<cell_sumdiff53>, x<cell_total53>, x<cell_even53>
    sub x4, x<cell_sumdiff53>, x3
    and x<cell_low53>, x4, #0x1fffffff
    add x<cell_first53>, x<cell_even53>, x<cell_odd52>
    add x<cell_second53>, x<cell_first53>, x<cell_mix52>, asr #29
    add x<cell_full53>, x<cell_second53>, x<cell_low53>, lsl #29
    add x5, x<cell_full53>, x5, asr #58
    bfi x6, x5, #2, #58
slothy_zone5_end:
    // Recover and normalize signed columns 54 through 70.
    add x1, sp, #2864
    add x2, sp, #3024
slothy_zone6_begin:
    ldp x<cell_total54>, x<cell_total55>, [x2, #0]
    ldp x<cell_even54>, x<cell_odd54>, [x1, #-256]
    sub x<cell_sumdiff54>, x<cell_total54>, x<cell_even54>
    sub x<cell_mix54>, x<cell_sumdiff54>, x<cell_odd54>
    and x<cell_low54>, x<cell_mix54>, #0x1fffffff
    add x<cell_first54>, x<cell_even54>, x3
    add x<cell_second54>, x<cell_first54>, x4, asr #29
    add x<cell_full54>, x<cell_second54>, x<cell_low54>, lsl #29
    add x5, x<cell_full54>, x5, asr #58
    orr x7, x6, x5, lsl #60
    ubfx x6, x5, #4, #54
    ldp x<cell_even55>, x<cell_odd55>, [x1, #-240]
    sub x<cell_sumdiff55>, x<cell_total55>, x<cell_even55>
    sub x<cell_mix55>, x<cell_sumdiff55>, x<cell_odd55>
    and x<cell_low55>, x<cell_mix55>, #0x1fffffff
    add x<cell_first55>, x<cell_even55>, x<cell_odd54>
    add x<cell_second55>, x<cell_first55>, x<cell_mix54>, asr #29
    add x<cell_full55>, x<cell_second55>, x<cell_low55>, lsl #29
    add x5, x<cell_full55>, x5, asr #58
    orr x6, x6, x5, lsl #54
    stp x7, x6, [x0, #384]
    ubfx x6, x5, #10, #48
    ldp x<cell_total56>, x<cell_total57>, [x2, #16]
    ldp x<cell_even56>, x<cell_odd56>, [x1, #-224]
    sub x<cell_sumdiff56>, x<cell_total56>, x<cell_odd56>
    sub x<cell_mix56>, x<cell_sumdiff56>, x<cell_even56>
    and x<cell_low56>, x<cell_mix56>, #0x1fffffff
    add x<cell_first56>, x<cell_even56>, x<cell_odd55>
    add x<cell_second56>, x<cell_first56>, x<cell_mix55>, asr #29
    add x<cell_full56>, x<cell_second56>, x<cell_low56>, lsl #29
    add x5, x<cell_full56>, x5, asr #58
    orr x7, x6, x5, lsl #48
    ubfx x6, x5, #16, #42
    ldp x<cell_even57>, x<cell_odd57>, [x1, #-208]
    sub x<cell_sumdiff57>, x<cell_total57>, x<cell_odd57>
    sub x<cell_mix57>, x<cell_sumdiff57>, x<cell_even57>
    and x<cell_low57>, x<cell_mix57>, #0x1fffffff
    add x<cell_first57>, x<cell_even57>, x<cell_odd56>
    add x<cell_second57>, x<cell_first57>, x<cell_mix56>, asr #29
    add x<cell_full57>, x<cell_second57>, x<cell_low57>, lsl #29
    add x5, x<cell_full57>, x5, asr #58
    orr x6, x6, x5, lsl #42
    stp x7, x6, [x0, #400]
    ubfx x6, x5, #22, #36
    ldp x<cell_total58>, x<cell_total59>, [x2, #32]
    ldp x<cell_even58>, x<cell_odd58>, [x1, #-192]
    sub x<cell_sumdiff58>, x<cell_total58>, x<cell_odd58>
    sub x<cell_mix58>, x<cell_sumdiff58>, x<cell_even58>
    and x<cell_low58>, x<cell_mix58>, #0x1fffffff
    add x<cell_first58>, x<cell_even58>, x<cell_odd57>
    add x<cell_second58>, x<cell_first58>, x<cell_mix57>, asr #29
    add x<cell_full58>, x<cell_second58>, x<cell_low58>, lsl #29
    add x5, x<cell_full58>, x5, asr #58
    orr x7, x6, x5, lsl #36
    ubfx x6, x5, #28, #30
    ldp x<cell_even59>, x<cell_odd59>, [x1, #-176]
    sub x<cell_sumdiff59>, x<cell_total59>, x<cell_odd59>
    sub x<cell_mix59>, x<cell_sumdiff59>, x<cell_even59>
    and x<cell_low59>, x<cell_mix59>, #0x1fffffff
    add x<cell_first59>, x<cell_even59>, x<cell_odd58>
    add x<cell_second59>, x<cell_first59>, x<cell_mix58>, asr #29
    add x<cell_full59>, x<cell_second59>, x<cell_low59>, lsl #29
    add x5, x<cell_full59>, x5, asr #58
    orr x6, x6, x5, lsl #30
    stp x7, x6, [x0, #416]
    ubfx x6, x5, #34, #24
    ldp x<cell_total60>, x<cell_total61>, [x2, #48]
    ldp x<cell_even60>, x<cell_odd60>, [x1, #-160]
    sub x<cell_sumdiff60>, x<cell_total60>, x<cell_odd60>
    sub x<cell_mix60>, x<cell_sumdiff60>, x<cell_even60>
    and x<cell_low60>, x<cell_mix60>, #0x1fffffff
    add x<cell_first60>, x<cell_even60>, x<cell_odd59>
    add x<cell_second60>, x<cell_first60>, x<cell_mix59>, asr #29
    add x<cell_full60>, x<cell_second60>, x<cell_low60>, lsl #29
    add x5, x<cell_full60>, x5, asr #58
    orr x7, x6, x5, lsl #24
    ubfx x6, x5, #40, #18
    ldp x<cell_even61>, x<cell_odd61>, [x1, #-144]
    sub x<cell_sumdiff61>, x<cell_total61>, x<cell_odd61>
    sub x<cell_mix61>, x<cell_sumdiff61>, x<cell_even61>
    and x<cell_low61>, x<cell_mix61>, #0x1fffffff
    add x<cell_first61>, x<cell_even61>, x<cell_odd60>
    add x<cell_second61>, x<cell_first61>, x<cell_mix60>, asr #29
    add x<cell_full61>, x<cell_second61>, x<cell_low61>, lsl #29
    add x5, x<cell_full61>, x5, asr #58
    orr x6, x6, x5, lsl #18
    stp x7, x6, [x0, #432]
    ubfx x6, x5, #46, #12
    ldp x<cell_total62>, x<cell_total63>, [x2, #64]
    ldp x<cell_even62>, x<cell_odd62>, [x1, #-128]
    sub x<cell_sumdiff62>, x<cell_total62>, x<cell_odd62>
    sub x<cell_mix62>, x<cell_sumdiff62>, x<cell_even62>
    and x<cell_low62>, x<cell_mix62>, #0x1fffffff
    add x<cell_first62>, x<cell_even62>, x<cell_odd61>
    add x<cell_second62>, x<cell_first62>, x<cell_mix61>, asr #29
    add x<cell_full62>, x<cell_second62>, x<cell_low62>, lsl #29
    add x5, x<cell_full62>, x5, asr #58
    orr x7, x6, x5, lsl #12
    ubfx x6, x5, #52, #6
    ldp x<cell_even63>, x<cell_odd63>, [x1, #-112]
    sub x<cell_sumdiff63>, x<cell_total63>, x<cell_odd63>
    sub x<cell_mix63>, x<cell_sumdiff63>, x<cell_even63>
    and x<cell_low63>, x<cell_mix63>, #0x1fffffff
    add x<cell_first63>, x<cell_even63>, x<cell_odd62>
    add x<cell_second63>, x<cell_first63>, x<cell_mix62>, asr #29
    add x<cell_full63>, x<cell_second63>, x<cell_low63>, lsl #29
    add x5, x<cell_full63>, x5, asr #58
    orr x6, x6, x5, lsl #6
    stp x7, x6, [x0, #448]
    ldp x<cell_total64>, x<cell_total65>, [x2, #80]
    ldp x<cell_even64>, x<cell_odd64>, [x1, #-96]
    sub x<cell_sumdiff64>, x<cell_total64>, x<cell_even64>
    sub x<cell_mix64>, x<cell_sumdiff64>, x<cell_odd64>
    and x<cell_low64>, x<cell_mix64>, #0x1fffffff
    add x<cell_first64>, x<cell_even64>, x<cell_odd63>
    add x<cell_second64>, x<cell_first64>, x<cell_mix63>, asr #29
    add x<cell_full64>, x<cell_second64>, x<cell_low64>, lsl #29
    add x5, x<cell_full64>, x5, asr #58
    and x6, x5, #0x3ffffffffffffff
    ldp x<cell_even65>, x<cell_odd65>, [x1, #-80]
    sub x<cell_sumdiff65>, x<cell_total65>, x<cell_even65>
    sub x<cell_mix65>, x<cell_sumdiff65>, x<cell_odd65>
    and x<cell_low65>, x<cell_mix65>, #0x1fffffff
    add x<cell_first65>, x<cell_even65>, x<cell_odd64>
    add x<cell_second65>, x<cell_first65>, x<cell_mix64>, asr #29
    add x<cell_full65>, x<cell_second65>, x<cell_low65>, lsl #29
    add x5, x<cell_full65>, x5, asr #58
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #52
    ldp x<cell_total66>, x<cell_total67>, [x2, #96]
    ldp x<cell_even66>, x<cell_odd66>, [x1, #-64]
    sub x<cell_sumdiff66>, x<cell_total66>, x<cell_even66>
    sub x<cell_mix66>, x<cell_sumdiff66>, x<cell_odd66>
    and x<cell_low66>, x<cell_mix66>, #0x1fffffff
    add x<cell_first66>, x<cell_even66>, x<cell_odd65>
    add x<cell_second66>, x<cell_first66>, x<cell_mix65>, asr #29
    add x<cell_full66>, x<cell_second66>, x<cell_low66>, lsl #29
    add x5, x<cell_full66>, x5, asr #58
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #464]
    ubfx x6, x5, #12, #46
    ldp x<cell_even67>, x<cell_odd67>, [x1, #-48]
    sub x<cell_sumdiff67>, x<cell_total67>, x<cell_even67>
    sub x<cell_mix67>, x<cell_sumdiff67>, x<cell_odd67>
    and x<cell_low67>, x<cell_mix67>, #0x1fffffff
    add x<cell_first67>, x<cell_even67>, x<cell_odd66>
    add x<cell_second67>, x<cell_first67>, x<cell_mix66>, asr #29
    add x<cell_full67>, x<cell_second67>, x<cell_low67>, lsl #29
    add x5, x<cell_full67>, x5, asr #58
    orr x7, x6, x5, lsl #46
    ubfx x6, x5, #18, #40
    ldp x<cell_total68>, x<cell_total69>, [x2, #112]
    ldp x<cell_even68>, x<cell_odd68>, [x1, #-32]
    sub x<cell_sumdiff68>, x<cell_total68>, x<cell_even68>
    sub x<cell_mix68>, x<cell_sumdiff68>, x<cell_odd68>
    and x<cell_low68>, x<cell_mix68>, #0x1fffffff
    add x<cell_first68>, x<cell_even68>, x<cell_odd67>
    add x<cell_second68>, x<cell_first68>, x<cell_mix67>, asr #29
    add x<cell_full68>, x<cell_second68>, x<cell_low68>, lsl #29
    add x5, x<cell_full68>, x5, asr #58
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #480]
    ubfx x6, x5, #24, #34
    ldp x<cell_even69>, x<cell_odd69>, [x1, #-16]
    sub x<cell_sumdiff69>, x<cell_total69>, x<cell_even69>
    sub x<cell_mix69>, x<cell_sumdiff69>, x<cell_odd69>
    and x<cell_low69>, x<cell_mix69>, #0x1fffffff
    add x<cell_first69>, x<cell_even69>, x<cell_odd68>
    add x<cell_second69>, x<cell_first69>, x<cell_mix68>, asr #29
    add x<cell_full69>, x<cell_second69>, x<cell_low69>, lsl #29
    add x5, x<cell_full69>, x5, asr #58
    orr x7, x6, x5, lsl #34
    ubfx x6, x5, #30, #28
    ldr x<cell_terminal>, [x1, #0]
    add x<cell_last>, x<cell_terminal>, x<cell_odd69>
    add x<cell_combined>, x<cell_last>, x<cell_mix69>, asr #29
    add x5, x<cell_combined>, x5, asr #58
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #496]
slothy_zone6_end:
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
    add sp, sp, #4016
    ret
.size mul2048, .-mul2048
.p2align 6
.Lsingle_wk_fused_short9:
    ldp q0, q1, [x1, #0]
    ldr q2, [x1, #128]
    ldp q3, q4, [x2, #0]
    ldp w12, w13, [x3, #40]
    ldp q5, q6, [x1, #32]
    ldp w4, w29, [x3, #16]
    ldp q7, q8, [x2, #32]
    ldp w10, w11, [x3, #24]
    ldp q9, q10, [x2, #64]
    ldr q11, [x2, #128]
    ldp q12, q13, [x1, #64]
    ldp w6, w7, [x3, #32]
    ldp q14, q15, [x1, #96]
    ldp q16, q17, [x2, #96]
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
    ret
.section .note.GNU-stack,"",%progbits
