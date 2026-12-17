// @id: mull_2048bits__15
// @tags: karatsuba, short9, signed-digits, radix57, grouped-projection
// @parent: mull_2048bits__14
// @note: Use 18 signed digit pairs per raw product, then fold signed carries into the full result.
// @wide-recipe: short9-compact 6 0 3
// @region-live-gprs: x3, x4, x5, x6, x7
// Child archive: mull/8192bits/opt/__49.opt.9934f295bd350ece.s; SHA-256: 9934f295bd350ece7b1bb80e6f356ae70affc6385992099b7328ac53fa17ee05

// The public operands and result are disjoint, little-endian and eight-byte aligned.
// Use 36 centered pairs with 29 and 28 bits in radix U=2^57.
// Each digit is its signed bit field plus the sign bit of the prior uncorrected field.
// The short top field is unsigned. Every adjacent carry therefore cancels exactly.
// E and O are diagonal products. S multiplies pair sums. All three use 64-bit residues.
// The 18-pair kernel comes from the recorded 8192-bit archive with unchanged instructions.
// Four-term combinations obey abs(x)<=4*(2^28+2^27)<2^31.
// Recover T[i]=E[i]+2*O[i-1] and M[i]=S[i]-E[i]-O[i] as signed 64-bit values.
// T[i]+((M[i] mod 2^28)<<29)+(M[i-1]>>28) fits after the previous signed carry.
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
    // Pack input half 0 as paired EO and interleaved S records.
    add x0, sp, #176
slothy_zone0_begin:
    ldp x<proj_block0_0>, x<proj_block0_1>, [x1, #0]
    lsl x<proj_windowrow0_0_0>, x<proj_block0_0>, #1
    dup v<proj_packrow0_0>.2d, x<proj_windowrow0_0_0>
    extr x<proj_windowrow0_0_1>, x<proj_block0_1>, x<proj_block0_0>, #56
    ins v<proj_packrow0_0>.d[1], x<proj_windowrow0_0_1>
    shl v<proj_xlrow0_0>.2d, v<proj_packrow0_0>.2d, #2
    ushr v<proj_xhrow0_0>.2d, v<proj_packrow0_0>.2d, #26
    srshr v<proj_lerow0_0>.4s, v<proj_xlrow0_0>.4s, #3
    srshr v<proj_hirow0_0>.4s, v<proj_xhrow0_0>.4s, #4
    trn1 v<proj_row0_0>.4s, v<proj_lerow0_0>.4s, v<proj_hirow0_0>.4s
    str q<proj_row0_0>, [x0, #0]
    ldp x<proj_block1_0>, x<proj_block1_1>, [x2, #0]
    lsl x<proj_windowrow1_0_0>, x<proj_block1_0>, #1
    dup v<proj_packrow1_0>.2d, x<proj_windowrow1_0_0>
    extr x<proj_windowrow1_0_1>, x<proj_block1_1>, x<proj_block1_0>, #56
    ins v<proj_packrow1_0>.d[1], x<proj_windowrow1_0_1>
    shl v<proj_xlrow1_0>.2d, v<proj_packrow1_0>.2d, #2
    ushr v<proj_xhrow1_0>.2d, v<proj_packrow1_0>.2d, #26
    srshr v<proj_lerow1_0>.4s, v<proj_xlrow1_0>.4s, #3
    srshr v<proj_hirow1_0>.4s, v<proj_xhrow1_0>.4s, #4
    trn1 v<proj_row1_0>.4s, v<proj_lerow1_0>.4s, v<proj_hirow1_0>.4s
    str q<proj_row1_0>, [x0, #144]
    addp v<proj_both0>.4s, v<proj_row0_0>.4s, v<proj_row1_0>.4s
    str q<proj_both0>, [x0, #288]
    ldp x<proj_block0_2>, x<proj_block0_3>, [x1, #16]
    extr x<proj_windowrow0_2_0>, x<proj_block0_2>, x<proj_block0_1>, #49
    dup v<proj_packrow0_2>.2d, x<proj_windowrow0_2_0>
    extr x<proj_windowrow0_2_1>, x<proj_block0_3>, x<proj_block0_2>, #42
    ins v<proj_packrow0_2>.d[1], x<proj_windowrow0_2_1>
    shl v<proj_xlrow0_2>.2d, v<proj_packrow0_2>.2d, #2
    ushr v<proj_xhrow0_2>.2d, v<proj_packrow0_2>.2d, #26
    srshr v<proj_lerow0_2>.4s, v<proj_xlrow0_2>.4s, #3
    srshr v<proj_hirow0_2>.4s, v<proj_xhrow0_2>.4s, #4
    trn1 v<proj_row0_2>.4s, v<proj_lerow0_2>.4s, v<proj_hirow0_2>.4s
    str q<proj_row0_2>, [x0, #16]
    ldp x<proj_block1_2>, x<proj_block1_3>, [x2, #16]
    extr x<proj_windowrow1_2_0>, x<proj_block1_2>, x<proj_block1_1>, #49
    dup v<proj_packrow1_2>.2d, x<proj_windowrow1_2_0>
    extr x<proj_windowrow1_2_1>, x<proj_block1_3>, x<proj_block1_2>, #42
    ins v<proj_packrow1_2>.d[1], x<proj_windowrow1_2_1>
    shl v<proj_xlrow1_2>.2d, v<proj_packrow1_2>.2d, #2
    ushr v<proj_xhrow1_2>.2d, v<proj_packrow1_2>.2d, #26
    srshr v<proj_lerow1_2>.4s, v<proj_xlrow1_2>.4s, #3
    srshr v<proj_hirow1_2>.4s, v<proj_xhrow1_2>.4s, #4
    trn1 v<proj_row1_2>.4s, v<proj_lerow1_2>.4s, v<proj_hirow1_2>.4s
    str q<proj_row1_2>, [x0, #160]
    addp v<proj_both2>.4s, v<proj_row0_2>.4s, v<proj_row1_2>.4s
    str q<proj_both2>, [x0, #304]
    ldp x<proj_block0_4>, x<proj_block0_5>, [x1, #32]
    extr x<proj_windowrow0_4_0>, x<proj_block0_4>, x<proj_block0_3>, #35
    dup v<proj_packrow0_4>.2d, x<proj_windowrow0_4_0>
    extr x<proj_windowrow0_4_1>, x<proj_block0_5>, x<proj_block0_4>, #28
    ins v<proj_packrow0_4>.d[1], x<proj_windowrow0_4_1>
    shl v<proj_xlrow0_4>.2d, v<proj_packrow0_4>.2d, #2
    ushr v<proj_xhrow0_4>.2d, v<proj_packrow0_4>.2d, #26
    srshr v<proj_lerow0_4>.4s, v<proj_xlrow0_4>.4s, #3
    srshr v<proj_hirow0_4>.4s, v<proj_xhrow0_4>.4s, #4
    trn1 v<proj_row0_4>.4s, v<proj_lerow0_4>.4s, v<proj_hirow0_4>.4s
    str q<proj_row0_4>, [x0, #32]
    ldp x<proj_block1_4>, x<proj_block1_5>, [x2, #32]
    extr x<proj_windowrow1_4_0>, x<proj_block1_4>, x<proj_block1_3>, #35
    dup v<proj_packrow1_4>.2d, x<proj_windowrow1_4_0>
    extr x<proj_windowrow1_4_1>, x<proj_block1_5>, x<proj_block1_4>, #28
    ins v<proj_packrow1_4>.d[1], x<proj_windowrow1_4_1>
    shl v<proj_xlrow1_4>.2d, v<proj_packrow1_4>.2d, #2
    ushr v<proj_xhrow1_4>.2d, v<proj_packrow1_4>.2d, #26
    srshr v<proj_lerow1_4>.4s, v<proj_xlrow1_4>.4s, #3
    srshr v<proj_hirow1_4>.4s, v<proj_xhrow1_4>.4s, #4
    trn1 v<proj_row1_4>.4s, v<proj_lerow1_4>.4s, v<proj_hirow1_4>.4s
    str q<proj_row1_4>, [x0, #176]
    addp v<proj_both4>.4s, v<proj_row0_4>.4s, v<proj_row1_4>.4s
    str q<proj_both4>, [x0, #320]
    ldp x<proj_block0_6>, x<proj_block0_7>, [x1, #48]
    extr x<proj_windowrow0_6_0>, x<proj_block0_6>, x<proj_block0_5>, #21
    dup v<proj_packrow0_6>.2d, x<proj_windowrow0_6_0>
    extr x<proj_windowrow0_6_1>, x<proj_block0_7>, x<proj_block0_6>, #14
    ins v<proj_packrow0_6>.d[1], x<proj_windowrow0_6_1>
    shl v<proj_xlrow0_6>.2d, v<proj_packrow0_6>.2d, #2
    ushr v<proj_xhrow0_6>.2d, v<proj_packrow0_6>.2d, #26
    srshr v<proj_lerow0_6>.4s, v<proj_xlrow0_6>.4s, #3
    srshr v<proj_hirow0_6>.4s, v<proj_xhrow0_6>.4s, #4
    trn1 v<proj_row0_6>.4s, v<proj_lerow0_6>.4s, v<proj_hirow0_6>.4s
    str q<proj_row0_6>, [x0, #48]
    ldp x<proj_block1_6>, x<proj_block1_7>, [x2, #48]
    extr x<proj_windowrow1_6_0>, x<proj_block1_6>, x<proj_block1_5>, #21
    dup v<proj_packrow1_6>.2d, x<proj_windowrow1_6_0>
    extr x<proj_windowrow1_6_1>, x<proj_block1_7>, x<proj_block1_6>, #14
    ins v<proj_packrow1_6>.d[1], x<proj_windowrow1_6_1>
    shl v<proj_xlrow1_6>.2d, v<proj_packrow1_6>.2d, #2
    ushr v<proj_xhrow1_6>.2d, v<proj_packrow1_6>.2d, #26
    srshr v<proj_lerow1_6>.4s, v<proj_xlrow1_6>.4s, #3
    srshr v<proj_hirow1_6>.4s, v<proj_xhrow1_6>.4s, #4
    trn1 v<proj_row1_6>.4s, v<proj_lerow1_6>.4s, v<proj_hirow1_6>.4s
    str q<proj_row1_6>, [x0, #192]
    addp v<proj_both6>.4s, v<proj_row0_6>.4s, v<proj_row1_6>.4s
    str q<proj_both6>, [x0, #336]
    ldp x<proj_block0_8>, x<proj_block0_9>, [x1, #64]
    extr x<proj_windowrow0_8_0>, x<proj_block0_8>, x<proj_block0_7>, #7
    dup v<proj_packrow0_8>.2d, x<proj_windowrow0_8_0>
    ins v<proj_packrow0_8>.d[1], x<proj_block0_8>
    shl v<proj_xlrow0_8>.2d, v<proj_packrow0_8>.2d, #2
    ushr v<proj_xhrow0_8>.2d, v<proj_packrow0_8>.2d, #26
    srshr v<proj_lerow0_8>.4s, v<proj_xlrow0_8>.4s, #3
    srshr v<proj_hirow0_8>.4s, v<proj_xhrow0_8>.4s, #4
    trn1 v<proj_row0_8>.4s, v<proj_lerow0_8>.4s, v<proj_hirow0_8>.4s
    str q<proj_row0_8>, [x0, #64]
    ldp x<proj_block1_8>, x<proj_block1_9>, [x2, #64]
    extr x<proj_windowrow1_8_0>, x<proj_block1_8>, x<proj_block1_7>, #7
    dup v<proj_packrow1_8>.2d, x<proj_windowrow1_8_0>
    ins v<proj_packrow1_8>.d[1], x<proj_block1_8>
    shl v<proj_xlrow1_8>.2d, v<proj_packrow1_8>.2d, #2
    ushr v<proj_xhrow1_8>.2d, v<proj_packrow1_8>.2d, #26
    srshr v<proj_lerow1_8>.4s, v<proj_xlrow1_8>.4s, #3
    srshr v<proj_hirow1_8>.4s, v<proj_xhrow1_8>.4s, #4
    trn1 v<proj_row1_8>.4s, v<proj_lerow1_8>.4s, v<proj_hirow1_8>.4s
    str q<proj_row1_8>, [x0, #208]
    addp v<proj_both8>.4s, v<proj_row0_8>.4s, v<proj_row1_8>.4s
    str q<proj_both8>, [x0, #352]
    extr x<proj_windowrow0_10_0>, x<proj_block0_9>, x<proj_block0_8>, #57
    dup v<proj_packrow0_10>.2d, x<proj_windowrow0_10_0>
    ldp x<proj_block0_10>, x<proj_block0_11>, [x1, #80]
    extr x<proj_windowrow0_10_1>, x<proj_block0_10>, x<proj_block0_9>, #50
    ins v<proj_packrow0_10>.d[1], x<proj_windowrow0_10_1>
    shl v<proj_xlrow0_10>.2d, v<proj_packrow0_10>.2d, #2
    ushr v<proj_xhrow0_10>.2d, v<proj_packrow0_10>.2d, #26
    srshr v<proj_lerow0_10>.4s, v<proj_xlrow0_10>.4s, #3
    srshr v<proj_hirow0_10>.4s, v<proj_xhrow0_10>.4s, #4
    trn1 v<proj_row0_10>.4s, v<proj_lerow0_10>.4s, v<proj_hirow0_10>.4s
    str q<proj_row0_10>, [x0, #80]
    extr x<proj_windowrow1_10_0>, x<proj_block1_9>, x<proj_block1_8>, #57
    dup v<proj_packrow1_10>.2d, x<proj_windowrow1_10_0>
    ldp x<proj_block1_10>, x<proj_block1_11>, [x2, #80]
    extr x<proj_windowrow1_10_1>, x<proj_block1_10>, x<proj_block1_9>, #50
    ins v<proj_packrow1_10>.d[1], x<proj_windowrow1_10_1>
    shl v<proj_xlrow1_10>.2d, v<proj_packrow1_10>.2d, #2
    ushr v<proj_xhrow1_10>.2d, v<proj_packrow1_10>.2d, #26
    srshr v<proj_lerow1_10>.4s, v<proj_xlrow1_10>.4s, #3
    srshr v<proj_hirow1_10>.4s, v<proj_xhrow1_10>.4s, #4
    trn1 v<proj_row1_10>.4s, v<proj_lerow1_10>.4s, v<proj_hirow1_10>.4s
    str q<proj_row1_10>, [x0, #224]
    addp v<proj_both10>.4s, v<proj_row0_10>.4s, v<proj_row1_10>.4s
    str q<proj_both10>, [x0, #368]
    extr x<proj_windowrow0_12_0>, x<proj_block0_11>, x<proj_block0_10>, #43
    dup v<proj_packrow0_12>.2d, x<proj_windowrow0_12_0>
    ldp x<proj_block0_12>, x<proj_block0_13>, [x1, #96]
    extr x<proj_windowrow0_12_1>, x<proj_block0_12>, x<proj_block0_11>, #36
    ins v<proj_packrow0_12>.d[1], x<proj_windowrow0_12_1>
    shl v<proj_xlrow0_12>.2d, v<proj_packrow0_12>.2d, #2
    ushr v<proj_xhrow0_12>.2d, v<proj_packrow0_12>.2d, #26
    srshr v<proj_lerow0_12>.4s, v<proj_xlrow0_12>.4s, #3
    srshr v<proj_hirow0_12>.4s, v<proj_xhrow0_12>.4s, #4
    trn1 v<proj_row0_12>.4s, v<proj_lerow0_12>.4s, v<proj_hirow0_12>.4s
    str q<proj_row0_12>, [x0, #96]
    extr x<proj_windowrow1_12_0>, x<proj_block1_11>, x<proj_block1_10>, #43
    dup v<proj_packrow1_12>.2d, x<proj_windowrow1_12_0>
    ldp x<proj_block1_12>, x<proj_block1_13>, [x2, #96]
    extr x<proj_windowrow1_12_1>, x<proj_block1_12>, x<proj_block1_11>, #36
    ins v<proj_packrow1_12>.d[1], x<proj_windowrow1_12_1>
    shl v<proj_xlrow1_12>.2d, v<proj_packrow1_12>.2d, #2
    ushr v<proj_xhrow1_12>.2d, v<proj_packrow1_12>.2d, #26
    srshr v<proj_lerow1_12>.4s, v<proj_xlrow1_12>.4s, #3
    srshr v<proj_hirow1_12>.4s, v<proj_xhrow1_12>.4s, #4
    trn1 v<proj_row1_12>.4s, v<proj_lerow1_12>.4s, v<proj_hirow1_12>.4s
    str q<proj_row1_12>, [x0, #240]
    addp v<proj_both12>.4s, v<proj_row0_12>.4s, v<proj_row1_12>.4s
    str q<proj_both12>, [x0, #384]
    extr x<proj_windowrow0_14_0>, x<proj_block0_13>, x<proj_block0_12>, #29
    dup v<proj_packrow0_14>.2d, x<proj_windowrow0_14_0>
    ldp x<proj_block0_14>, x<proj_block0_15>, [x1, #112]
    extr x<proj_windowrow0_14_1>, x<proj_block0_14>, x<proj_block0_13>, #22
    ins v<proj_packrow0_14>.d[1], x<proj_windowrow0_14_1>
    shl v<proj_xlrow0_14>.2d, v<proj_packrow0_14>.2d, #2
    ushr v<proj_xhrow0_14>.2d, v<proj_packrow0_14>.2d, #26
    srshr v<proj_lerow0_14>.4s, v<proj_xlrow0_14>.4s, #3
    srshr v<proj_hirow0_14>.4s, v<proj_xhrow0_14>.4s, #4
    trn1 v<proj_row0_14>.4s, v<proj_lerow0_14>.4s, v<proj_hirow0_14>.4s
    str q<proj_row0_14>, [x0, #112]
    extr x<proj_windowrow1_14_0>, x<proj_block1_13>, x<proj_block1_12>, #29
    dup v<proj_packrow1_14>.2d, x<proj_windowrow1_14_0>
    ldp x<proj_block1_14>, x<proj_block1_15>, [x2, #112]
    extr x<proj_windowrow1_14_1>, x<proj_block1_14>, x<proj_block1_13>, #22
    ins v<proj_packrow1_14>.d[1], x<proj_windowrow1_14_1>
    shl v<proj_xlrow1_14>.2d, v<proj_packrow1_14>.2d, #2
    ushr v<proj_xhrow1_14>.2d, v<proj_packrow1_14>.2d, #26
    srshr v<proj_lerow1_14>.4s, v<proj_xlrow1_14>.4s, #3
    srshr v<proj_hirow1_14>.4s, v<proj_xhrow1_14>.4s, #4
    trn1 v<proj_row1_14>.4s, v<proj_lerow1_14>.4s, v<proj_hirow1_14>.4s
    str q<proj_row1_14>, [x0, #256]
    addp v<proj_both14>.4s, v<proj_row0_14>.4s, v<proj_row1_14>.4s
    str q<proj_both14>, [x0, #400]
    extr x<proj_windowrow0_16_0>, x<proj_block0_15>, x<proj_block0_14>, #15
    dup v<proj_packrow0_16>.2d, x<proj_windowrow0_16_0>
    ldp x<proj_block0_16>, x<proj_block0_17>, [x1, #128]
    extr x<proj_windowrow0_16_1>, x<proj_block0_16>, x<proj_block0_15>, #8
    ins v<proj_packrow0_16>.d[1], x<proj_windowrow0_16_1>
    shl v<proj_xlrow0_16>.2d, v<proj_packrow0_16>.2d, #2
    ushr v<proj_xhrow0_16>.2d, v<proj_packrow0_16>.2d, #26
    srshr v<proj_lerow0_16>.4s, v<proj_xlrow0_16>.4s, #3
    srshr v<proj_hirow0_16>.4s, v<proj_xhrow0_16>.4s, #4
    trn1 v<proj_row0_16>.4s, v<proj_lerow0_16>.4s, v<proj_hirow0_16>.4s
    str q<proj_row0_16>, [x0, #128]
    extr x<proj_windowrow1_16_0>, x<proj_block1_15>, x<proj_block1_14>, #15
    dup v<proj_packrow1_16>.2d, x<proj_windowrow1_16_0>
    ldp x<proj_block1_16>, x<proj_block1_17>, [x2, #128]
    extr x<proj_windowrow1_16_1>, x<proj_block1_16>, x<proj_block1_15>, #8
    ins v<proj_packrow1_16>.d[1], x<proj_windowrow1_16_1>
    shl v<proj_xlrow1_16>.2d, v<proj_packrow1_16>.2d, #2
    ushr v<proj_xhrow1_16>.2d, v<proj_packrow1_16>.2d, #26
    srshr v<proj_lerow1_16>.4s, v<proj_xlrow1_16>.4s, #3
    srshr v<proj_hirow1_16>.4s, v<proj_xhrow1_16>.4s, #4
    trn1 v<proj_row1_16>.4s, v<proj_lerow1_16>.4s, v<proj_hirow1_16>.4s
    str q<proj_row1_16>, [x0, #272]
    addp v<proj_both16>.4s, v<proj_row0_16>.4s, v<proj_row1_16>.4s
    str q<proj_both16>, [x0, #416]
slothy_zone0_end:
    // Pack input half 1 as paired EO and interleaved S records.
    add x0, sp, #608
slothy_zone1_begin:
    ldp x<proj_block0_16>, x<proj_block0_17>, [x1, #128]
    lsr x<proj_windowrow0_0_0>, x<proj_block0_16>, #1
    dup v<proj_packrow0_0>.2d, x<proj_windowrow0_0_0>
    extr x<proj_windowrow0_0_1>, x<proj_block0_17>, x<proj_block0_16>, #58
    ins v<proj_packrow0_0>.d[1], x<proj_windowrow0_0_1>
    shl v<proj_xlrow0_0>.2d, v<proj_packrow0_0>.2d, #2
    ushr v<proj_xhrow0_0>.2d, v<proj_packrow0_0>.2d, #26
    srshr v<proj_lerow0_0>.4s, v<proj_xlrow0_0>.4s, #3
    srshr v<proj_hirow0_0>.4s, v<proj_xhrow0_0>.4s, #4
    trn1 v<proj_row0_0>.4s, v<proj_lerow0_0>.4s, v<proj_hirow0_0>.4s
    str q<proj_row0_0>, [x0, #0]
    ldp x<proj_block1_16>, x<proj_block1_17>, [x2, #128]
    lsr x<proj_windowrow1_0_0>, x<proj_block1_16>, #1
    dup v<proj_packrow1_0>.2d, x<proj_windowrow1_0_0>
    extr x<proj_windowrow1_0_1>, x<proj_block1_17>, x<proj_block1_16>, #58
    ins v<proj_packrow1_0>.d[1], x<proj_windowrow1_0_1>
    shl v<proj_xlrow1_0>.2d, v<proj_packrow1_0>.2d, #2
    ushr v<proj_xhrow1_0>.2d, v<proj_packrow1_0>.2d, #26
    srshr v<proj_lerow1_0>.4s, v<proj_xlrow1_0>.4s, #3
    srshr v<proj_hirow1_0>.4s, v<proj_xhrow1_0>.4s, #4
    trn1 v<proj_row1_0>.4s, v<proj_lerow1_0>.4s, v<proj_hirow1_0>.4s
    str q<proj_row1_0>, [x0, #144]
    addp v<proj_both0>.4s, v<proj_row0_0>.4s, v<proj_row1_0>.4s
    str q<proj_both0>, [x0, #288]
    ldp x<proj_block0_18>, x<proj_block0_19>, [x1, #144]
    extr x<proj_windowrow0_2_0>, x<proj_block0_18>, x<proj_block0_17>, #51
    dup v<proj_packrow0_2>.2d, x<proj_windowrow0_2_0>
    extr x<proj_windowrow0_2_1>, x<proj_block0_19>, x<proj_block0_18>, #44
    ins v<proj_packrow0_2>.d[1], x<proj_windowrow0_2_1>
    shl v<proj_xlrow0_2>.2d, v<proj_packrow0_2>.2d, #2
    ushr v<proj_xhrow0_2>.2d, v<proj_packrow0_2>.2d, #26
    srshr v<proj_lerow0_2>.4s, v<proj_xlrow0_2>.4s, #3
    srshr v<proj_hirow0_2>.4s, v<proj_xhrow0_2>.4s, #4
    trn1 v<proj_row0_2>.4s, v<proj_lerow0_2>.4s, v<proj_hirow0_2>.4s
    str q<proj_row0_2>, [x0, #16]
    ldp x<proj_block1_18>, x<proj_block1_19>, [x2, #144]
    extr x<proj_windowrow1_2_0>, x<proj_block1_18>, x<proj_block1_17>, #51
    dup v<proj_packrow1_2>.2d, x<proj_windowrow1_2_0>
    extr x<proj_windowrow1_2_1>, x<proj_block1_19>, x<proj_block1_18>, #44
    ins v<proj_packrow1_2>.d[1], x<proj_windowrow1_2_1>
    shl v<proj_xlrow1_2>.2d, v<proj_packrow1_2>.2d, #2
    ushr v<proj_xhrow1_2>.2d, v<proj_packrow1_2>.2d, #26
    srshr v<proj_lerow1_2>.4s, v<proj_xlrow1_2>.4s, #3
    srshr v<proj_hirow1_2>.4s, v<proj_xhrow1_2>.4s, #4
    trn1 v<proj_row1_2>.4s, v<proj_lerow1_2>.4s, v<proj_hirow1_2>.4s
    str q<proj_row1_2>, [x0, #160]
    addp v<proj_both2>.4s, v<proj_row0_2>.4s, v<proj_row1_2>.4s
    str q<proj_both2>, [x0, #304]
    ldp x<proj_block0_20>, x<proj_block0_21>, [x1, #160]
    extr x<proj_windowrow0_4_0>, x<proj_block0_20>, x<proj_block0_19>, #37
    dup v<proj_packrow0_4>.2d, x<proj_windowrow0_4_0>
    extr x<proj_windowrow0_4_1>, x<proj_block0_21>, x<proj_block0_20>, #30
    ins v<proj_packrow0_4>.d[1], x<proj_windowrow0_4_1>
    shl v<proj_xlrow0_4>.2d, v<proj_packrow0_4>.2d, #2
    ushr v<proj_xhrow0_4>.2d, v<proj_packrow0_4>.2d, #26
    srshr v<proj_lerow0_4>.4s, v<proj_xlrow0_4>.4s, #3
    srshr v<proj_hirow0_4>.4s, v<proj_xhrow0_4>.4s, #4
    trn1 v<proj_row0_4>.4s, v<proj_lerow0_4>.4s, v<proj_hirow0_4>.4s
    str q<proj_row0_4>, [x0, #32]
    ldp x<proj_block1_20>, x<proj_block1_21>, [x2, #160]
    extr x<proj_windowrow1_4_0>, x<proj_block1_20>, x<proj_block1_19>, #37
    dup v<proj_packrow1_4>.2d, x<proj_windowrow1_4_0>
    extr x<proj_windowrow1_4_1>, x<proj_block1_21>, x<proj_block1_20>, #30
    ins v<proj_packrow1_4>.d[1], x<proj_windowrow1_4_1>
    shl v<proj_xlrow1_4>.2d, v<proj_packrow1_4>.2d, #2
    ushr v<proj_xhrow1_4>.2d, v<proj_packrow1_4>.2d, #26
    srshr v<proj_lerow1_4>.4s, v<proj_xlrow1_4>.4s, #3
    srshr v<proj_hirow1_4>.4s, v<proj_xhrow1_4>.4s, #4
    trn1 v<proj_row1_4>.4s, v<proj_lerow1_4>.4s, v<proj_hirow1_4>.4s
    str q<proj_row1_4>, [x0, #176]
    addp v<proj_both4>.4s, v<proj_row0_4>.4s, v<proj_row1_4>.4s
    str q<proj_both4>, [x0, #320]
    ldp x<proj_block0_22>, x<proj_block0_23>, [x1, #176]
    extr x<proj_windowrow0_6_0>, x<proj_block0_22>, x<proj_block0_21>, #23
    dup v<proj_packrow0_6>.2d, x<proj_windowrow0_6_0>
    extr x<proj_windowrow0_6_1>, x<proj_block0_23>, x<proj_block0_22>, #16
    ins v<proj_packrow0_6>.d[1], x<proj_windowrow0_6_1>
    shl v<proj_xlrow0_6>.2d, v<proj_packrow0_6>.2d, #2
    ushr v<proj_xhrow0_6>.2d, v<proj_packrow0_6>.2d, #26
    srshr v<proj_lerow0_6>.4s, v<proj_xlrow0_6>.4s, #3
    srshr v<proj_hirow0_6>.4s, v<proj_xhrow0_6>.4s, #4
    trn1 v<proj_row0_6>.4s, v<proj_lerow0_6>.4s, v<proj_hirow0_6>.4s
    str q<proj_row0_6>, [x0, #48]
    ldp x<proj_block1_22>, x<proj_block1_23>, [x2, #176]
    extr x<proj_windowrow1_6_0>, x<proj_block1_22>, x<proj_block1_21>, #23
    dup v<proj_packrow1_6>.2d, x<proj_windowrow1_6_0>
    extr x<proj_windowrow1_6_1>, x<proj_block1_23>, x<proj_block1_22>, #16
    ins v<proj_packrow1_6>.d[1], x<proj_windowrow1_6_1>
    shl v<proj_xlrow1_6>.2d, v<proj_packrow1_6>.2d, #2
    ushr v<proj_xhrow1_6>.2d, v<proj_packrow1_6>.2d, #26
    srshr v<proj_lerow1_6>.4s, v<proj_xlrow1_6>.4s, #3
    srshr v<proj_hirow1_6>.4s, v<proj_xhrow1_6>.4s, #4
    trn1 v<proj_row1_6>.4s, v<proj_lerow1_6>.4s, v<proj_hirow1_6>.4s
    str q<proj_row1_6>, [x0, #192]
    addp v<proj_both6>.4s, v<proj_row0_6>.4s, v<proj_row1_6>.4s
    str q<proj_both6>, [x0, #336]
    ldp x<proj_block0_24>, x<proj_block0_25>, [x1, #192]
    extr x<proj_windowrow0_8_0>, x<proj_block0_24>, x<proj_block0_23>, #9
    dup v<proj_packrow0_8>.2d, x<proj_windowrow0_8_0>
    lsr x<proj_windowrow0_8_1>, x<proj_block0_24>, #2
    ins v<proj_packrow0_8>.d[1], x<proj_windowrow0_8_1>
    shl v<proj_xlrow0_8>.2d, v<proj_packrow0_8>.2d, #2
    ushr v<proj_xhrow0_8>.2d, v<proj_packrow0_8>.2d, #26
    srshr v<proj_lerow0_8>.4s, v<proj_xlrow0_8>.4s, #3
    srshr v<proj_hirow0_8>.4s, v<proj_xhrow0_8>.4s, #4
    trn1 v<proj_row0_8>.4s, v<proj_lerow0_8>.4s, v<proj_hirow0_8>.4s
    str q<proj_row0_8>, [x0, #64]
    ldp x<proj_block1_24>, x<proj_block1_25>, [x2, #192]
    extr x<proj_windowrow1_8_0>, x<proj_block1_24>, x<proj_block1_23>, #9
    dup v<proj_packrow1_8>.2d, x<proj_windowrow1_8_0>
    lsr x<proj_windowrow1_8_1>, x<proj_block1_24>, #2
    ins v<proj_packrow1_8>.d[1], x<proj_windowrow1_8_1>
    shl v<proj_xlrow1_8>.2d, v<proj_packrow1_8>.2d, #2
    ushr v<proj_xhrow1_8>.2d, v<proj_packrow1_8>.2d, #26
    srshr v<proj_lerow1_8>.4s, v<proj_xlrow1_8>.4s, #3
    srshr v<proj_hirow1_8>.4s, v<proj_xhrow1_8>.4s, #4
    trn1 v<proj_row1_8>.4s, v<proj_lerow1_8>.4s, v<proj_hirow1_8>.4s
    str q<proj_row1_8>, [x0, #208]
    addp v<proj_both8>.4s, v<proj_row0_8>.4s, v<proj_row1_8>.4s
    str q<proj_both8>, [x0, #352]
    extr x<proj_windowrow0_10_0>, x<proj_block0_25>, x<proj_block0_24>, #59
    dup v<proj_packrow0_10>.2d, x<proj_windowrow0_10_0>
    ldp x<proj_block0_26>, x<proj_block0_27>, [x1, #208]
    extr x<proj_windowrow0_10_1>, x<proj_block0_26>, x<proj_block0_25>, #52
    ins v<proj_packrow0_10>.d[1], x<proj_windowrow0_10_1>
    shl v<proj_xlrow0_10>.2d, v<proj_packrow0_10>.2d, #2
    ushr v<proj_xhrow0_10>.2d, v<proj_packrow0_10>.2d, #26
    srshr v<proj_lerow0_10>.4s, v<proj_xlrow0_10>.4s, #3
    srshr v<proj_hirow0_10>.4s, v<proj_xhrow0_10>.4s, #4
    trn1 v<proj_row0_10>.4s, v<proj_lerow0_10>.4s, v<proj_hirow0_10>.4s
    str q<proj_row0_10>, [x0, #80]
    extr x<proj_windowrow1_10_0>, x<proj_block1_25>, x<proj_block1_24>, #59
    dup v<proj_packrow1_10>.2d, x<proj_windowrow1_10_0>
    ldp x<proj_block1_26>, x<proj_block1_27>, [x2, #208]
    extr x<proj_windowrow1_10_1>, x<proj_block1_26>, x<proj_block1_25>, #52
    ins v<proj_packrow1_10>.d[1], x<proj_windowrow1_10_1>
    shl v<proj_xlrow1_10>.2d, v<proj_packrow1_10>.2d, #2
    ushr v<proj_xhrow1_10>.2d, v<proj_packrow1_10>.2d, #26
    srshr v<proj_lerow1_10>.4s, v<proj_xlrow1_10>.4s, #3
    srshr v<proj_hirow1_10>.4s, v<proj_xhrow1_10>.4s, #4
    trn1 v<proj_row1_10>.4s, v<proj_lerow1_10>.4s, v<proj_hirow1_10>.4s
    str q<proj_row1_10>, [x0, #224]
    addp v<proj_both10>.4s, v<proj_row0_10>.4s, v<proj_row1_10>.4s
    str q<proj_both10>, [x0, #368]
    extr x<proj_windowrow0_12_0>, x<proj_block0_27>, x<proj_block0_26>, #45
    dup v<proj_packrow0_12>.2d, x<proj_windowrow0_12_0>
    ldp x<proj_block0_28>, x<proj_block0_29>, [x1, #224]
    extr x<proj_windowrow0_12_1>, x<proj_block0_28>, x<proj_block0_27>, #38
    ins v<proj_packrow0_12>.d[1], x<proj_windowrow0_12_1>
    shl v<proj_xlrow0_12>.2d, v<proj_packrow0_12>.2d, #2
    ushr v<proj_xhrow0_12>.2d, v<proj_packrow0_12>.2d, #26
    srshr v<proj_lerow0_12>.4s, v<proj_xlrow0_12>.4s, #3
    srshr v<proj_hirow0_12>.4s, v<proj_xhrow0_12>.4s, #4
    trn1 v<proj_row0_12>.4s, v<proj_lerow0_12>.4s, v<proj_hirow0_12>.4s
    str q<proj_row0_12>, [x0, #96]
    extr x<proj_windowrow1_12_0>, x<proj_block1_27>, x<proj_block1_26>, #45
    dup v<proj_packrow1_12>.2d, x<proj_windowrow1_12_0>
    ldp x<proj_block1_28>, x<proj_block1_29>, [x2, #224]
    extr x<proj_windowrow1_12_1>, x<proj_block1_28>, x<proj_block1_27>, #38
    ins v<proj_packrow1_12>.d[1], x<proj_windowrow1_12_1>
    shl v<proj_xlrow1_12>.2d, v<proj_packrow1_12>.2d, #2
    ushr v<proj_xhrow1_12>.2d, v<proj_packrow1_12>.2d, #26
    srshr v<proj_lerow1_12>.4s, v<proj_xlrow1_12>.4s, #3
    srshr v<proj_hirow1_12>.4s, v<proj_xhrow1_12>.4s, #4
    trn1 v<proj_row1_12>.4s, v<proj_lerow1_12>.4s, v<proj_hirow1_12>.4s
    str q<proj_row1_12>, [x0, #240]
    addp v<proj_both12>.4s, v<proj_row0_12>.4s, v<proj_row1_12>.4s
    str q<proj_both12>, [x0, #384]
    extr x<proj_windowrow0_14_0>, x<proj_block0_29>, x<proj_block0_28>, #31
    dup v<proj_packrow0_14>.2d, x<proj_windowrow0_14_0>
    ldp x<proj_block0_30>, x<proj_block0_31>, [x1, #240]
    extr x<proj_windowrow0_14_1>, x<proj_block0_30>, x<proj_block0_29>, #24
    ins v<proj_packrow0_14>.d[1], x<proj_windowrow0_14_1>
    shl v<proj_xlrow0_14>.2d, v<proj_packrow0_14>.2d, #2
    ushr v<proj_xhrow0_14>.2d, v<proj_packrow0_14>.2d, #26
    srshr v<proj_lerow0_14>.4s, v<proj_xlrow0_14>.4s, #3
    srshr v<proj_hirow0_14>.4s, v<proj_xhrow0_14>.4s, #4
    trn1 v<proj_row0_14>.4s, v<proj_lerow0_14>.4s, v<proj_hirow0_14>.4s
    str q<proj_row0_14>, [x0, #112]
    extr x<proj_windowrow1_14_0>, x<proj_block1_29>, x<proj_block1_28>, #31
    dup v<proj_packrow1_14>.2d, x<proj_windowrow1_14_0>
    ldp x<proj_block1_30>, x<proj_block1_31>, [x2, #240]
    extr x<proj_windowrow1_14_1>, x<proj_block1_30>, x<proj_block1_29>, #24
    ins v<proj_packrow1_14>.d[1], x<proj_windowrow1_14_1>
    shl v<proj_xlrow1_14>.2d, v<proj_packrow1_14>.2d, #2
    ushr v<proj_xhrow1_14>.2d, v<proj_packrow1_14>.2d, #26
    srshr v<proj_lerow1_14>.4s, v<proj_xlrow1_14>.4s, #3
    srshr v<proj_hirow1_14>.4s, v<proj_xhrow1_14>.4s, #4
    trn1 v<proj_row1_14>.4s, v<proj_lerow1_14>.4s, v<proj_hirow1_14>.4s
    str q<proj_row1_14>, [x0, #256]
    addp v<proj_both14>.4s, v<proj_row0_14>.4s, v<proj_row1_14>.4s
    str q<proj_both14>, [x0, #400]
    extr x<proj_windowrow0_16_0>, x<proj_block0_31>, x<proj_block0_30>, #17
    dup v<proj_packrow0_16>.2d, x<proj_windowrow0_16_0>
    lsr x<proj_windowrow0_16_1>, x<proj_block0_31>, #10
    ins v<proj_packrow0_16>.d[1], x<proj_windowrow0_16_1>
    shl v<proj_xlrow0_16>.2d, v<proj_packrow0_16>.2d, #2
    ushr v<proj_xhrow0_16>.2d, v<proj_packrow0_16>.2d, #26
    srshr v<proj_lerow0_16>.4s, v<proj_xlrow0_16>.4s, #3
    srshr v<proj_hirow0_16>.4s, v<proj_xhrow0_16>.4s, #4
    trn1 v<proj_row0_16>.4s, v<proj_lerow0_16>.4s, v<proj_hirow0_16>.4s
    str q<proj_row0_16>, [x0, #128]
    extr x<proj_windowrow1_16_0>, x<proj_block1_31>, x<proj_block1_30>, #17
    dup v<proj_packrow1_16>.2d, x<proj_windowrow1_16_0>
    lsr x<proj_windowrow1_16_1>, x<proj_block1_31>, #10
    ins v<proj_packrow1_16>.d[1], x<proj_windowrow1_16_1>
    shl v<proj_xlrow1_16>.2d, v<proj_packrow1_16>.2d, #2
    ushr v<proj_xhrow1_16>.2d, v<proj_packrow1_16>.2d, #26
    srshr v<proj_lerow1_16>.4s, v<proj_xlrow1_16>.4s, #3
    srshr v<proj_hirow1_16>.4s, v<proj_xhrow1_16>.4s, #4
    trn1 v<proj_row1_16>.4s, v<proj_lerow1_16>.4s, v<proj_hirow1_16>.4s
    str q<proj_row1_16>, [x0, #272]
    addp v<proj_both16>.4s, v<proj_row0_16>.4s, v<proj_row1_16>.4s
    str q<proj_both16>, [x0, #416]
slothy_zone1_end:
    // The third record holds coordinate-wise L minus H for each stream.
    add x1, sp, #176
    add x2, x1, #432
    add x0, x2, #432
slothy_zone2_begin:
    ldp q<proj_l0>, q<proj_l1>, [x1, #0]
    ldp q<proj_h0>, q<proj_h1>, [x2, #0]
    sub v<proj_d0>.4s, v<proj_l0>.4s, v<proj_h0>.4s
    sub v<proj_d1>.4s, v<proj_l1>.4s, v<proj_h1>.4s
    stp q<proj_d0>, q<proj_d1>, [x0, #0]
    ldp q<proj_l2>, q<proj_l3>, [x1, #32]
    ldp q<proj_h2>, q<proj_h3>, [x2, #32]
    sub v<proj_d2>.4s, v<proj_l2>.4s, v<proj_h2>.4s
    sub v<proj_d3>.4s, v<proj_l3>.4s, v<proj_h3>.4s
    stp q<proj_d2>, q<proj_d3>, [x0, #32]
    ldp q<proj_l4>, q<proj_l5>, [x1, #64]
    ldp q<proj_h4>, q<proj_h5>, [x2, #64]
    sub v<proj_d4>.4s, v<proj_l4>.4s, v<proj_h4>.4s
    sub v<proj_d5>.4s, v<proj_l5>.4s, v<proj_h5>.4s
    stp q<proj_d4>, q<proj_d5>, [x0, #64]
    ldp q<proj_l6>, q<proj_l7>, [x1, #96]
    ldp q<proj_h6>, q<proj_h7>, [x2, #96]
    sub v<proj_d6>.4s, v<proj_l6>.4s, v<proj_h6>.4s
    sub v<proj_d7>.4s, v<proj_l7>.4s, v<proj_h7>.4s
    stp q<proj_d6>, q<proj_d7>, [x0, #96]
    ldp q<proj_l8>, q<proj_l9>, [x1, #128]
    ldp q<proj_h8>, q<proj_h9>, [x2, #128]
    sub v<proj_d8>.4s, v<proj_l8>.4s, v<proj_h8>.4s
    sub v<proj_d9>.4s, v<proj_l9>.4s, v<proj_h9>.4s
    stp q<proj_d8>, q<proj_d9>, [x0, #128]
    ldp q<proj_l10>, q<proj_l11>, [x1, #160]
    ldp q<proj_h10>, q<proj_h11>, [x2, #160]
    sub v<proj_d10>.4s, v<proj_l10>.4s, v<proj_h10>.4s
    sub v<proj_d11>.4s, v<proj_l11>.4s, v<proj_h11>.4s
    stp q<proj_d10>, q<proj_d11>, [x0, #160]
    ldp q<proj_l12>, q<proj_l13>, [x1, #192]
    ldp q<proj_h12>, q<proj_h13>, [x2, #192]
    sub v<proj_d12>.4s, v<proj_l12>.4s, v<proj_h12>.4s
    sub v<proj_d13>.4s, v<proj_l13>.4s, v<proj_h13>.4s
    stp q<proj_d12>, q<proj_d13>, [x0, #192]
    ldp q<proj_l14>, q<proj_l15>, [x1, #224]
    ldp q<proj_h14>, q<proj_h15>, [x2, #224]
    sub v<proj_d14>.4s, v<proj_l14>.4s, v<proj_h14>.4s
    sub v<proj_d15>.4s, v<proj_l15>.4s, v<proj_h15>.4s
    stp q<proj_d14>, q<proj_d15>, [x0, #224]
    ldp q<proj_l16>, q<proj_l17>, [x1, #256]
    ldp q<proj_h16>, q<proj_h17>, [x2, #256]
    sub v<proj_d16>.4s, v<proj_l16>.4s, v<proj_h16>.4s
    sub v<proj_d17>.4s, v<proj_l17>.4s, v<proj_h17>.4s
    stp q<proj_d16>, q<proj_d17>, [x0, #256]
    ldp q<proj_l18>, q<proj_l19>, [x1, #288]
    ldp q<proj_h18>, q<proj_h19>, [x2, #288]
    sub v<proj_d18>.4s, v<proj_l18>.4s, v<proj_h18>.4s
    sub v<proj_d19>.4s, v<proj_l19>.4s, v<proj_h19>.4s
    stp q<proj_d18>, q<proj_d19>, [x0, #288]
    ldp q<proj_l20>, q<proj_l21>, [x1, #320]
    ldp q<proj_h20>, q<proj_h21>, [x2, #320]
    sub v<proj_d20>.4s, v<proj_l20>.4s, v<proj_h20>.4s
    sub v<proj_d21>.4s, v<proj_l21>.4s, v<proj_h21>.4s
    stp q<proj_d20>, q<proj_d21>, [x0, #320]
    ldp q<proj_l22>, q<proj_l23>, [x1, #352]
    ldp q<proj_h22>, q<proj_h23>, [x2, #352]
    sub v<proj_d22>.4s, v<proj_l22>.4s, v<proj_h22>.4s
    sub v<proj_d23>.4s, v<proj_l23>.4s, v<proj_h23>.4s
    stp q<proj_d22>, q<proj_d23>, [x0, #352]
    ldp q<proj_l24>, q<proj_l25>, [x1, #384]
    ldp q<proj_h24>, q<proj_h25>, [x2, #384]
    sub v<proj_d24>.4s, v<proj_l24>.4s, v<proj_h24>.4s
    sub v<proj_d25>.4s, v<proj_l25>.4s, v<proj_h25>.4s
    stp q<proj_d24>, q<proj_d25>, [x0, #384]
    ldr q<proj_l26>, [x1, #416]
    ldr q<proj_h26>, [x2, #416]
    sub v<proj_d26>.4s, v<proj_l26>.4s, v<proj_h26>.4s
    str q<proj_d26>, [x0, #416]
slothy_zone2_end:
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
slothy_zone3_begin:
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
slothy_zone3_end:
slothy_zone4_begin:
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
slothy_zone4_end:
    ldr x0, [sp, #160]
    mov x3, xzr
    mov x4, xzr
    mov x5, xzr
    // Recover and normalize columns 0 through 17.
    add x1, sp, #1728
    add x2, sp, #2032
slothy_zone5_begin:
    ldp x<proj_s0>, x<proj_s1>, [x2, #0]
    ldp x<proj_e0>, x<proj_o0>, [x1, #-256]
    sub x<proj_d0>, x<proj_s0>, x<proj_e0>
    sub x<proj_m0>, x<proj_d0>, x<proj_o0>
    add x<proj_t0>, x<proj_e0>, x3, lsl #1
    and x<proj_cut0>, x<proj_m0>, #0xfffffff
    add x<proj_l0>, x<proj_t0>, x4, asr #28
    add x<proj_j0>, x<proj_l0>, x<proj_cut0>, lsl #29
    add x5, x<proj_j0>, x5, asr #57
    and x6, x5, #0x1ffffffffffffff
    ldp x<proj_e1>, x<proj_o1>, [x1, #-240]
    sub x<proj_d1>, x<proj_s1>, x<proj_e1>
    sub x<proj_m1>, x<proj_d1>, x<proj_o1>
    add x<proj_t1>, x<proj_e1>, x<proj_o0>, lsl #1
    and x<proj_cut1>, x<proj_m1>, #0xfffffff
    add x<proj_l1>, x<proj_t1>, x<proj_m0>, asr #28
    add x<proj_j1>, x<proj_l1>, x<proj_cut1>, lsl #29
    add x5, x<proj_j1>, x5, asr #57
    orr x7, x6, x5, lsl #57
    ubfx x6, x5, #7, #50
    ldp x<proj_s2>, x<proj_s3>, [x2, #16]
    ldp x<proj_e2>, x<proj_o2>, [x1, #-224]
    sub x<proj_d2>, x<proj_s2>, x<proj_e2>
    sub x<proj_m2>, x<proj_d2>, x<proj_o2>
    add x<proj_t2>, x<proj_e2>, x<proj_o1>, lsl #1
    and x<proj_cut2>, x<proj_m2>, #0xfffffff
    add x<proj_l2>, x<proj_t2>, x<proj_m1>, asr #28
    add x<proj_j2>, x<proj_l2>, x<proj_cut2>, lsl #29
    add x5, x<proj_j2>, x5, asr #57
    orr x6, x6, x5, lsl #50
    stp x7, x6, [x0, #0]
    ubfx x6, x5, #14, #43
    ldp x<proj_e3>, x<proj_o3>, [x1, #-208]
    sub x<proj_d3>, x<proj_s3>, x<proj_e3>
    sub x<proj_m3>, x<proj_d3>, x<proj_o3>
    add x<proj_t3>, x<proj_e3>, x<proj_o2>, lsl #1
    and x<proj_cut3>, x<proj_m3>, #0xfffffff
    add x<proj_l3>, x<proj_t3>, x<proj_m2>, asr #28
    add x<proj_j3>, x<proj_l3>, x<proj_cut3>, lsl #29
    add x5, x<proj_j3>, x5, asr #57
    orr x7, x6, x5, lsl #43
    ubfx x6, x5, #21, #36
    ldp x<proj_s4>, x<proj_s5>, [x2, #32]
    ldp x<proj_e4>, x<proj_o4>, [x1, #-192]
    sub x<proj_d4>, x<proj_s4>, x<proj_e4>
    sub x<proj_m4>, x<proj_d4>, x<proj_o4>
    add x<proj_t4>, x<proj_e4>, x<proj_o3>, lsl #1
    and x<proj_cut4>, x<proj_m4>, #0xfffffff
    add x<proj_l4>, x<proj_t4>, x<proj_m3>, asr #28
    add x<proj_j4>, x<proj_l4>, x<proj_cut4>, lsl #29
    add x5, x<proj_j4>, x5, asr #57
    orr x6, x6, x5, lsl #36
    stp x7, x6, [x0, #16]
    ubfx x6, x5, #28, #29
    ldp x<proj_e5>, x3, [x1, #-176]
    sub x<proj_d5>, x<proj_s5>, x<proj_e5>
    sub x4, x<proj_d5>, x3
    add x<proj_t5>, x<proj_e5>, x<proj_o4>, lsl #1
    and x<proj_cut5>, x4, #0xfffffff
    add x<proj_l5>, x<proj_t5>, x<proj_m4>, asr #28
    add x<proj_j5>, x<proj_l5>, x<proj_cut5>, lsl #29
    add x5, x<proj_j5>, x5, asr #57
    orr x7, x6, x5, lsl #29
    ubfx x6, x5, #35, #22
slothy_zone5_end:
slothy_zone6_begin:
    ldp x<proj_s6>, x<proj_s7>, [x2, #48]
    ldp x<proj_e6>, x<proj_o6>, [x1, #-160]
    sub x<proj_d6>, x<proj_s6>, x<proj_e6>
    sub x<proj_m6>, x<proj_d6>, x<proj_o6>
    add x<proj_t6>, x<proj_e6>, x3, lsl #1
    and x<proj_cut6>, x<proj_m6>, #0xfffffff
    add x<proj_l6>, x<proj_t6>, x4, asr #28
    add x<proj_j6>, x<proj_l6>, x<proj_cut6>, lsl #29
    add x5, x<proj_j6>, x5, asr #57
    orr x6, x6, x5, lsl #22
    stp x7, x6, [x0, #32]
    ubfx x6, x5, #42, #15
    ldp x<proj_e7>, x<proj_o7>, [x1, #-144]
    sub x<proj_d7>, x<proj_s7>, x<proj_e7>
    sub x<proj_m7>, x<proj_d7>, x<proj_o7>
    add x<proj_t7>, x<proj_e7>, x<proj_o6>, lsl #1
    and x<proj_cut7>, x<proj_m7>, #0xfffffff
    add x<proj_l7>, x<proj_t7>, x<proj_m6>, asr #28
    add x<proj_j7>, x<proj_l7>, x<proj_cut7>, lsl #29
    add x5, x<proj_j7>, x5, asr #57
    orr x7, x6, x5, lsl #15
    ubfx x6, x5, #49, #8
    ldp x<proj_s8>, x<proj_s9>, [x2, #64]
    ldp x<proj_e8>, x<proj_o8>, [x1, #-128]
    sub x<proj_d8>, x<proj_s8>, x<proj_e8>
    sub x<proj_m8>, x<proj_d8>, x<proj_o8>
    add x<proj_t8>, x<proj_e8>, x<proj_o7>, lsl #1
    and x<proj_cut8>, x<proj_m8>, #0xfffffff
    add x<proj_l8>, x<proj_t8>, x<proj_m7>, asr #28
    add x<proj_j8>, x<proj_l8>, x<proj_cut8>, lsl #29
    add x5, x<proj_j8>, x5, asr #57
    orr x6, x6, x5, lsl #8
    stp x7, x6, [x0, #48]
    ubfx x6, x5, #56, #1
    ldp x<proj_e9>, x<proj_o9>, [x1, #-112]
    sub x<proj_d9>, x<proj_s9>, x<proj_e9>
    sub x<proj_m9>, x<proj_d9>, x<proj_o9>
    add x<proj_t9>, x<proj_e9>, x<proj_o8>, lsl #1
    and x<proj_cut9>, x<proj_m9>, #0xfffffff
    add x<proj_l9>, x<proj_t9>, x<proj_m8>, asr #28
    add x<proj_j9>, x<proj_l9>, x<proj_cut9>, lsl #29
    add x5, x<proj_j9>, x5, asr #57
    bfi x6, x5, #1, #57
    ldp x<proj_s10>, x<proj_s11>, [x2, #80]
    ldp x<proj_e10>, x<proj_o10>, [x1, #-96]
    sub x<proj_d10>, x<proj_s10>, x<proj_e10>
    sub x<proj_m10>, x<proj_d10>, x<proj_o10>
    add x<proj_t10>, x<proj_e10>, x<proj_o9>, lsl #1
    and x<proj_cut10>, x<proj_m10>, #0xfffffff
    add x<proj_l10>, x<proj_t10>, x<proj_m9>, asr #28
    add x<proj_j10>, x<proj_l10>, x<proj_cut10>, lsl #29
    add x5, x<proj_j10>, x5, asr #57
    orr x7, x6, x5, lsl #58
    ubfx x6, x5, #6, #51
    ldp x<proj_e11>, x3, [x1, #-80]
    sub x<proj_d11>, x<proj_s11>, x<proj_e11>
    sub x4, x<proj_d11>, x3
    add x<proj_t11>, x<proj_e11>, x<proj_o10>, lsl #1
    and x<proj_cut11>, x4, #0xfffffff
    add x<proj_l11>, x<proj_t11>, x<proj_m10>, asr #28
    add x<proj_j11>, x<proj_l11>, x<proj_cut11>, lsl #29
    add x5, x<proj_j11>, x5, asr #57
    orr x6, x6, x5, lsl #51
    stp x7, x6, [x0, #64]
    ubfx x6, x5, #13, #44
slothy_zone6_end:
slothy_zone7_begin:
    ldp x<proj_s12>, x<proj_s13>, [x2, #96]
    ldp x<proj_e12>, x<proj_o12>, [x1, #-64]
    sub x<proj_d12>, x<proj_s12>, x<proj_e12>
    sub x<proj_m12>, x<proj_d12>, x<proj_o12>
    add x<proj_t12>, x<proj_e12>, x3, lsl #1
    and x<proj_cut12>, x<proj_m12>, #0xfffffff
    add x<proj_l12>, x<proj_t12>, x4, asr #28
    add x<proj_j12>, x<proj_l12>, x<proj_cut12>, lsl #29
    add x5, x<proj_j12>, x5, asr #57
    orr x7, x6, x5, lsl #44
    ubfx x6, x5, #20, #37
    ldp x<proj_e13>, x<proj_o13>, [x1, #-48]
    sub x<proj_d13>, x<proj_s13>, x<proj_e13>
    sub x<proj_m13>, x<proj_d13>, x<proj_o13>
    add x<proj_t13>, x<proj_e13>, x<proj_o12>, lsl #1
    and x<proj_cut13>, x<proj_m13>, #0xfffffff
    add x<proj_l13>, x<proj_t13>, x<proj_m12>, asr #28
    add x<proj_j13>, x<proj_l13>, x<proj_cut13>, lsl #29
    add x5, x<proj_j13>, x5, asr #57
    orr x6, x6, x5, lsl #37
    stp x7, x6, [x0, #80]
    ubfx x6, x5, #27, #30
    ldp x<proj_s14>, x<proj_s15>, [x2, #112]
    ldp x<proj_e14>, x<proj_o14>, [x1, #-32]
    sub x<proj_d14>, x<proj_s14>, x<proj_e14>
    sub x<proj_m14>, x<proj_d14>, x<proj_o14>
    add x<proj_t14>, x<proj_e14>, x<proj_o13>, lsl #1
    and x<proj_cut14>, x<proj_m14>, #0xfffffff
    add x<proj_l14>, x<proj_t14>, x<proj_m13>, asr #28
    add x<proj_j14>, x<proj_l14>, x<proj_cut14>, lsl #29
    add x5, x<proj_j14>, x5, asr #57
    orr x7, x6, x5, lsl #30
    ubfx x6, x5, #34, #23
    ldp x<proj_e15>, x<proj_o15>, [x1, #-16]
    sub x<proj_d15>, x<proj_s15>, x<proj_e15>
    sub x<proj_m15>, x<proj_d15>, x<proj_o15>
    add x<proj_t15>, x<proj_e15>, x<proj_o14>, lsl #1
    and x<proj_cut15>, x<proj_m15>, #0xfffffff
    add x<proj_l15>, x<proj_t15>, x<proj_m14>, asr #28
    add x<proj_j15>, x<proj_l15>, x<proj_cut15>, lsl #29
    add x5, x<proj_j15>, x5, asr #57
    orr x6, x6, x5, lsl #23
    stp x7, x6, [x0, #96]
    ubfx x6, x5, #41, #16
    ldp x<proj_s16>, x<proj_s17>, [x2, #128]
    ldp x<proj_e16>, x<proj_o16>, [x1, #0]
    sub x<proj_d16>, x<proj_s16>, x<proj_e16>
    sub x<proj_m16>, x<proj_d16>, x<proj_o16>
    add x<proj_t16>, x<proj_e16>, x<proj_o15>, lsl #1
    and x<proj_cut16>, x<proj_m16>, #0xfffffff
    add x<proj_l16>, x<proj_t16>, x<proj_m15>, asr #28
    add x<proj_j16>, x<proj_l16>, x<proj_cut16>, lsl #29
    add x5, x<proj_j16>, x5, asr #57
    orr x7, x6, x5, lsl #16
    ubfx x6, x5, #48, #9
    ldp x<proj_e17>, x3, [x1, #16]
    sub x<proj_d17>, x<proj_s17>, x<proj_e17>
    sub x4, x<proj_d17>, x3
    add x<proj_t17>, x<proj_e17>, x<proj_o16>, lsl #1
    and x<proj_cut17>, x4, #0xfffffff
    add x<proj_l17>, x<proj_t17>, x<proj_m16>, asr #28
    add x<proj_j17>, x<proj_l17>, x<proj_cut17>, lsl #29
    add x5, x<proj_j17>, x5, asr #57
    orr x6, x6, x5, lsl #9
    stp x7, x6, [x0, #112]
    ubfx x6, x5, #55, #2
slothy_zone7_end:
    // Recover and normalize columns 18 through 53.
    add x1, sp, #432
    add x2, sp, #752
slothy_zone8_begin:
    ldp x<proj_s18>, x<proj_s19>, [x2, #0]
    ldp x<proj_e18>, x<proj_o18>, [x1, #-256]
    sub x<proj_d18>, x<proj_s18>, x<proj_e18>
    sub x<proj_m18>, x<proj_d18>, x<proj_o18>
    add x<proj_t18>, x<proj_e18>, x3, lsl #1
    and x<proj_cut18>, x<proj_m18>, #0xfffffff
    add x<proj_l18>, x<proj_t18>, x4, asr #28
    add x<proj_j18>, x<proj_l18>, x<proj_cut18>, lsl #29
    add x5, x<proj_j18>, x5, asr #57
    bfi x6, x5, #2, #57
    ldp x<proj_e19>, x<proj_o19>, [x1, #-240]
    sub x<proj_d19>, x<proj_s19>, x<proj_e19>
    sub x<proj_m19>, x<proj_d19>, x<proj_o19>
    add x<proj_t19>, x<proj_e19>, x<proj_o18>, lsl #1
    and x<proj_cut19>, x<proj_m19>, #0xfffffff
    add x<proj_l19>, x<proj_t19>, x<proj_m18>, asr #28
    add x<proj_j19>, x<proj_l19>, x<proj_cut19>, lsl #29
    add x5, x<proj_j19>, x5, asr #57
    orr x7, x6, x5, lsl #59
    ubfx x6, x5, #5, #52
    ldp x<proj_s20>, x<proj_s21>, [x2, #16]
    ldp x<proj_e20>, x<proj_o20>, [x1, #-224]
    sub x<proj_d20>, x<proj_s20>, x<proj_e20>
    sub x<proj_m20>, x<proj_d20>, x<proj_o20>
    add x<proj_t20>, x<proj_e20>, x<proj_o19>, lsl #1
    and x<proj_cut20>, x<proj_m20>, #0xfffffff
    add x<proj_l20>, x<proj_t20>, x<proj_m19>, asr #28
    add x<proj_j20>, x<proj_l20>, x<proj_cut20>, lsl #29
    add x5, x<proj_j20>, x5, asr #57
    orr x6, x6, x5, lsl #52
    stp x7, x6, [x0, #128]
    ubfx x6, x5, #12, #45
    ldp x<proj_e21>, x<proj_o21>, [x1, #-208]
    sub x<proj_d21>, x<proj_s21>, x<proj_e21>
    sub x<proj_m21>, x<proj_d21>, x<proj_o21>
    add x<proj_t21>, x<proj_e21>, x<proj_o20>, lsl #1
    and x<proj_cut21>, x<proj_m21>, #0xfffffff
    add x<proj_l21>, x<proj_t21>, x<proj_m20>, asr #28
    add x<proj_j21>, x<proj_l21>, x<proj_cut21>, lsl #29
    add x5, x<proj_j21>, x5, asr #57
    orr x7, x6, x5, lsl #45
    ubfx x6, x5, #19, #38
    ldp x<proj_s22>, x<proj_s23>, [x2, #32]
    ldp x<proj_e22>, x<proj_o22>, [x1, #-192]
    sub x<proj_d22>, x<proj_s22>, x<proj_e22>
    sub x<proj_m22>, x<proj_d22>, x<proj_o22>
    add x<proj_t22>, x<proj_e22>, x<proj_o21>, lsl #1
    and x<proj_cut22>, x<proj_m22>, #0xfffffff
    add x<proj_l22>, x<proj_t22>, x<proj_m21>, asr #28
    add x<proj_j22>, x<proj_l22>, x<proj_cut22>, lsl #29
    add x5, x<proj_j22>, x5, asr #57
    orr x6, x6, x5, lsl #38
    stp x7, x6, [x0, #144]
    ubfx x6, x5, #26, #31
    ldp x<proj_e23>, x3, [x1, #-176]
    sub x<proj_d23>, x<proj_s23>, x<proj_e23>
    sub x4, x<proj_d23>, x3
    add x<proj_t23>, x<proj_e23>, x<proj_o22>, lsl #1
    and x<proj_cut23>, x4, #0xfffffff
    add x<proj_l23>, x<proj_t23>, x<proj_m22>, asr #28
    add x<proj_j23>, x<proj_l23>, x<proj_cut23>, lsl #29
    add x5, x<proj_j23>, x5, asr #57
    orr x7, x6, x5, lsl #31
    ubfx x6, x5, #33, #24
slothy_zone8_end:
slothy_zone9_begin:
    ldp x<proj_s24>, x<proj_s25>, [x2, #48]
    ldp x<proj_e24>, x<proj_o24>, [x1, #-160]
    sub x<proj_d24>, x<proj_s24>, x<proj_e24>
    sub x<proj_m24>, x<proj_d24>, x<proj_o24>
    add x<proj_t24>, x<proj_e24>, x3, lsl #1
    and x<proj_cut24>, x<proj_m24>, #0xfffffff
    add x<proj_l24>, x<proj_t24>, x4, asr #28
    add x<proj_j24>, x<proj_l24>, x<proj_cut24>, lsl #29
    add x5, x<proj_j24>, x5, asr #57
    orr x6, x6, x5, lsl #24
    stp x7, x6, [x0, #160]
    ubfx x6, x5, #40, #17
    ldp x<proj_e25>, x<proj_o25>, [x1, #-144]
    sub x<proj_d25>, x<proj_s25>, x<proj_e25>
    sub x<proj_m25>, x<proj_d25>, x<proj_o25>
    add x<proj_t25>, x<proj_e25>, x<proj_o24>, lsl #1
    and x<proj_cut25>, x<proj_m25>, #0xfffffff
    add x<proj_l25>, x<proj_t25>, x<proj_m24>, asr #28
    add x<proj_j25>, x<proj_l25>, x<proj_cut25>, lsl #29
    add x5, x<proj_j25>, x5, asr #57
    orr x7, x6, x5, lsl #17
    ubfx x6, x5, #47, #10
    ldp x<proj_s26>, x<proj_s27>, [x2, #64]
    ldp x<proj_e26>, x<proj_o26>, [x1, #-128]
    sub x<proj_d26>, x<proj_s26>, x<proj_e26>
    sub x<proj_m26>, x<proj_d26>, x<proj_o26>
    add x<proj_t26>, x<proj_e26>, x<proj_o25>, lsl #1
    and x<proj_cut26>, x<proj_m26>, #0xfffffff
    add x<proj_l26>, x<proj_t26>, x<proj_m25>, asr #28
    add x<proj_j26>, x<proj_l26>, x<proj_cut26>, lsl #29
    add x5, x<proj_j26>, x5, asr #57
    orr x6, x6, x5, lsl #10
    stp x7, x6, [x0, #176]
    ubfx x6, x5, #54, #3
    ldp x<proj_e27>, x<proj_o27>, [x1, #-112]
    sub x<proj_d27>, x<proj_s27>, x<proj_e27>
    sub x<proj_m27>, x<proj_d27>, x<proj_o27>
    add x<proj_t27>, x<proj_e27>, x<proj_o26>, lsl #1
    and x<proj_cut27>, x<proj_m27>, #0xfffffff
    add x<proj_l27>, x<proj_t27>, x<proj_m26>, asr #28
    add x<proj_j27>, x<proj_l27>, x<proj_cut27>, lsl #29
    add x5, x<proj_j27>, x5, asr #57
    bfi x6, x5, #3, #57
    ldp x<proj_s28>, x<proj_s29>, [x2, #80]
    ldp x<proj_e28>, x<proj_o28>, [x1, #-96]
    sub x<proj_d28>, x<proj_s28>, x<proj_e28>
    sub x<proj_m28>, x<proj_d28>, x<proj_o28>
    add x<proj_t28>, x<proj_e28>, x<proj_o27>, lsl #1
    and x<proj_cut28>, x<proj_m28>, #0xfffffff
    add x<proj_l28>, x<proj_t28>, x<proj_m27>, asr #28
    add x<proj_j28>, x<proj_l28>, x<proj_cut28>, lsl #29
    add x5, x<proj_j28>, x5, asr #57
    orr x7, x6, x5, lsl #60
    ubfx x6, x5, #4, #53
    ldp x<proj_e29>, x3, [x1, #-80]
    sub x<proj_d29>, x<proj_s29>, x<proj_e29>
    sub x4, x<proj_d29>, x3
    add x<proj_t29>, x<proj_e29>, x<proj_o28>, lsl #1
    and x<proj_cut29>, x4, #0xfffffff
    add x<proj_l29>, x<proj_t29>, x<proj_m28>, asr #28
    add x<proj_j29>, x<proj_l29>, x<proj_cut29>, lsl #29
    add x5, x<proj_j29>, x5, asr #57
    orr x6, x6, x5, lsl #53
    stp x7, x6, [x0, #192]
    ubfx x6, x5, #11, #46
slothy_zone9_end:
slothy_zone10_begin:
    ldp x<proj_s30>, x<proj_s31>, [x2, #96]
    ldp x<proj_e30>, x<proj_o30>, [x1, #-64]
    sub x<proj_d30>, x<proj_s30>, x<proj_e30>
    sub x<proj_m30>, x<proj_d30>, x<proj_o30>
    add x<proj_t30>, x<proj_e30>, x3, lsl #1
    and x<proj_cut30>, x<proj_m30>, #0xfffffff
    add x<proj_l30>, x<proj_t30>, x4, asr #28
    add x<proj_j30>, x<proj_l30>, x<proj_cut30>, lsl #29
    add x5, x<proj_j30>, x5, asr #57
    orr x7, x6, x5, lsl #46
    ubfx x6, x5, #18, #39
    ldp x<proj_e31>, x<proj_o31>, [x1, #-48]
    sub x<proj_d31>, x<proj_s31>, x<proj_e31>
    sub x<proj_m31>, x<proj_d31>, x<proj_o31>
    add x<proj_t31>, x<proj_e31>, x<proj_o30>, lsl #1
    and x<proj_cut31>, x<proj_m31>, #0xfffffff
    add x<proj_l31>, x<proj_t31>, x<proj_m30>, asr #28
    add x<proj_j31>, x<proj_l31>, x<proj_cut31>, lsl #29
    add x5, x<proj_j31>, x5, asr #57
    orr x6, x6, x5, lsl #39
    stp x7, x6, [x0, #208]
    ubfx x6, x5, #25, #32
    ldp x<proj_s32>, x<proj_s33>, [x2, #112]
    ldp x<proj_e32>, x<proj_o32>, [x1, #-32]
    sub x<proj_d32>, x<proj_s32>, x<proj_e32>
    sub x<proj_m32>, x<proj_d32>, x<proj_o32>
    add x<proj_t32>, x<proj_e32>, x<proj_o31>, lsl #1
    and x<proj_cut32>, x<proj_m32>, #0xfffffff
    add x<proj_l32>, x<proj_t32>, x<proj_m31>, asr #28
    add x<proj_j32>, x<proj_l32>, x<proj_cut32>, lsl #29
    add x5, x<proj_j32>, x5, asr #57
    orr x7, x6, x5, lsl #32
    ubfx x6, x5, #32, #25
    ldp x<proj_e33>, x<proj_o33>, [x1, #-16]
    sub x<proj_d33>, x<proj_s33>, x<proj_e33>
    sub x<proj_m33>, x<proj_d33>, x<proj_o33>
    add x<proj_t33>, x<proj_e33>, x<proj_o32>, lsl #1
    and x<proj_cut33>, x<proj_m33>, #0xfffffff
    add x<proj_l33>, x<proj_t33>, x<proj_m32>, asr #28
    add x<proj_j33>, x<proj_l33>, x<proj_cut33>, lsl #29
    add x5, x<proj_j33>, x5, asr #57
    orr x6, x6, x5, lsl #25
    stp x7, x6, [x0, #224]
    ubfx x6, x5, #39, #18
    ldp x<proj_s34>, x<proj_s35>, [x2, #128]
    ldp x<proj_e34>, x<proj_o34>, [x1, #0]
    sub x<proj_d34>, x<proj_s34>, x<proj_e34>
    sub x<proj_m34>, x<proj_d34>, x<proj_o34>
    add x<proj_t34>, x<proj_e34>, x<proj_o33>, lsl #1
    and x<proj_cut34>, x<proj_m34>, #0xfffffff
    add x<proj_l34>, x<proj_t34>, x<proj_m33>, asr #28
    add x<proj_j34>, x<proj_l34>, x<proj_cut34>, lsl #29
    add x5, x<proj_j34>, x5, asr #57
    orr x7, x6, x5, lsl #18
    ubfx x6, x5, #46, #11
    ldp x<proj_e35>, x3, [x1, #16]
    sub x<proj_d35>, x<proj_s35>, x<proj_e35>
    sub x4, x<proj_d35>, x3
    add x<proj_t35>, x<proj_e35>, x<proj_o34>, lsl #1
    and x<proj_cut35>, x4, #0xfffffff
    add x<proj_l35>, x<proj_t35>, x<proj_m34>, asr #28
    add x<proj_j35>, x<proj_l35>, x<proj_cut35>, lsl #29
    add x5, x<proj_j35>, x5, asr #57
    orr x6, x6, x5, lsl #11
    stp x7, x6, [x0, #240]
    ubfx x6, x5, #53, #4
slothy_zone10_end:
slothy_zone11_begin:
    ldp x<proj_s36>, x<proj_s37>, [x2, #144]
    ldp x<proj_e36>, x<proj_o36>, [x1, #32]
    sub x<proj_d36>, x<proj_s36>, x<proj_e36>
    sub x<proj_m36>, x<proj_d36>, x<proj_o36>
    add x<proj_t36>, x<proj_e36>, x3, lsl #1
    and x<proj_cut36>, x<proj_m36>, #0xfffffff
    add x<proj_l36>, x<proj_t36>, x4, asr #28
    add x<proj_j36>, x<proj_l36>, x<proj_cut36>, lsl #29
    add x5, x<proj_j36>, x5, asr #57
    bfi x6, x5, #4, #57
    ldp x<proj_e37>, x<proj_o37>, [x1, #48]
    sub x<proj_d37>, x<proj_s37>, x<proj_e37>
    sub x<proj_m37>, x<proj_d37>, x<proj_o37>
    add x<proj_t37>, x<proj_e37>, x<proj_o36>, lsl #1
    and x<proj_cut37>, x<proj_m37>, #0xfffffff
    add x<proj_l37>, x<proj_t37>, x<proj_m36>, asr #28
    add x<proj_j37>, x<proj_l37>, x<proj_cut37>, lsl #29
    add x5, x<proj_j37>, x5, asr #57
    orr x7, x6, x5, lsl #61
    ubfx x6, x5, #3, #54
    ldp x<proj_s38>, x<proj_s39>, [x2, #160]
    ldp x<proj_e38>, x<proj_o38>, [x1, #64]
    sub x<proj_d38>, x<proj_s38>, x<proj_e38>
    sub x<proj_m38>, x<proj_d38>, x<proj_o38>
    add x<proj_t38>, x<proj_e38>, x<proj_o37>, lsl #1
    and x<proj_cut38>, x<proj_m38>, #0xfffffff
    add x<proj_l38>, x<proj_t38>, x<proj_m37>, asr #28
    add x<proj_j38>, x<proj_l38>, x<proj_cut38>, lsl #29
    add x5, x<proj_j38>, x5, asr #57
    orr x6, x6, x5, lsl #54
    stp x7, x6, [x0, #256]
    ubfx x6, x5, #10, #47
    ldp x<proj_e39>, x<proj_o39>, [x1, #80]
    sub x<proj_d39>, x<proj_s39>, x<proj_e39>
    sub x<proj_m39>, x<proj_d39>, x<proj_o39>
    add x<proj_t39>, x<proj_e39>, x<proj_o38>, lsl #1
    and x<proj_cut39>, x<proj_m39>, #0xfffffff
    add x<proj_l39>, x<proj_t39>, x<proj_m38>, asr #28
    add x<proj_j39>, x<proj_l39>, x<proj_cut39>, lsl #29
    add x5, x<proj_j39>, x5, asr #57
    orr x7, x6, x5, lsl #47
    ubfx x6, x5, #17, #40
    ldp x<proj_s40>, x<proj_s41>, [x2, #176]
    ldp x<proj_e40>, x<proj_o40>, [x1, #96]
    sub x<proj_d40>, x<proj_s40>, x<proj_e40>
    sub x<proj_m40>, x<proj_d40>, x<proj_o40>
    add x<proj_t40>, x<proj_e40>, x<proj_o39>, lsl #1
    and x<proj_cut40>, x<proj_m40>, #0xfffffff
    add x<proj_l40>, x<proj_t40>, x<proj_m39>, asr #28
    add x<proj_j40>, x<proj_l40>, x<proj_cut40>, lsl #29
    add x5, x<proj_j40>, x5, asr #57
    orr x6, x6, x5, lsl #40
    stp x7, x6, [x0, #272]
    ubfx x6, x5, #24, #33
    ldp x<proj_e41>, x3, [x1, #112]
    sub x<proj_d41>, x<proj_s41>, x<proj_e41>
    sub x4, x<proj_d41>, x3
    add x<proj_t41>, x<proj_e41>, x<proj_o40>, lsl #1
    and x<proj_cut41>, x4, #0xfffffff
    add x<proj_l41>, x<proj_t41>, x<proj_m40>, asr #28
    add x<proj_j41>, x<proj_l41>, x<proj_cut41>, lsl #29
    add x5, x<proj_j41>, x5, asr #57
    orr x7, x6, x5, lsl #33
    ubfx x6, x5, #31, #26
slothy_zone11_end:
slothy_zone12_begin:
    ldp x<proj_s42>, x<proj_s43>, [x2, #192]
    ldp x<proj_e42>, x<proj_o42>, [x1, #128]
    sub x<proj_d42>, x<proj_s42>, x<proj_e42>
    sub x<proj_m42>, x<proj_d42>, x<proj_o42>
    add x<proj_t42>, x<proj_e42>, x3, lsl #1
    and x<proj_cut42>, x<proj_m42>, #0xfffffff
    add x<proj_l42>, x<proj_t42>, x4, asr #28
    add x<proj_j42>, x<proj_l42>, x<proj_cut42>, lsl #29
    add x5, x<proj_j42>, x5, asr #57
    orr x6, x6, x5, lsl #26
    stp x7, x6, [x0, #288]
    ubfx x6, x5, #38, #19
    ldp x<proj_e43>, x<proj_o43>, [x1, #144]
    sub x<proj_d43>, x<proj_s43>, x<proj_e43>
    sub x<proj_m43>, x<proj_d43>, x<proj_o43>
    add x<proj_t43>, x<proj_e43>, x<proj_o42>, lsl #1
    and x<proj_cut43>, x<proj_m43>, #0xfffffff
    add x<proj_l43>, x<proj_t43>, x<proj_m42>, asr #28
    add x<proj_j43>, x<proj_l43>, x<proj_cut43>, lsl #29
    add x5, x<proj_j43>, x5, asr #57
    orr x7, x6, x5, lsl #19
    ubfx x6, x5, #45, #12
    ldp x<proj_s44>, x<proj_s45>, [x2, #208]
    ldp x<proj_e44>, x<proj_o44>, [x1, #160]
    sub x<proj_d44>, x<proj_s44>, x<proj_e44>
    sub x<proj_m44>, x<proj_d44>, x<proj_o44>
    add x<proj_t44>, x<proj_e44>, x<proj_o43>, lsl #1
    and x<proj_cut44>, x<proj_m44>, #0xfffffff
    add x<proj_l44>, x<proj_t44>, x<proj_m43>, asr #28
    add x<proj_j44>, x<proj_l44>, x<proj_cut44>, lsl #29
    add x5, x<proj_j44>, x5, asr #57
    orr x6, x6, x5, lsl #12
    stp x7, x6, [x0, #304]
    ubfx x6, x5, #52, #5
    ldp x<proj_e45>, x<proj_o45>, [x1, #176]
    sub x<proj_d45>, x<proj_s45>, x<proj_e45>
    sub x<proj_m45>, x<proj_d45>, x<proj_o45>
    add x<proj_t45>, x<proj_e45>, x<proj_o44>, lsl #1
    and x<proj_cut45>, x<proj_m45>, #0xfffffff
    add x<proj_l45>, x<proj_t45>, x<proj_m44>, asr #28
    add x<proj_j45>, x<proj_l45>, x<proj_cut45>, lsl #29
    add x5, x<proj_j45>, x5, asr #57
    bfi x6, x5, #5, #57
    ldp x<proj_s46>, x<proj_s47>, [x2, #224]
    ldp x<proj_e46>, x<proj_o46>, [x1, #192]
    sub x<proj_d46>, x<proj_s46>, x<proj_e46>
    sub x<proj_m46>, x<proj_d46>, x<proj_o46>
    add x<proj_t46>, x<proj_e46>, x<proj_o45>, lsl #1
    and x<proj_cut46>, x<proj_m46>, #0xfffffff
    add x<proj_l46>, x<proj_t46>, x<proj_m45>, asr #28
    add x<proj_j46>, x<proj_l46>, x<proj_cut46>, lsl #29
    add x5, x<proj_j46>, x5, asr #57
    orr x7, x6, x5, lsl #62
    ubfx x6, x5, #2, #55
    ldp x<proj_e47>, x3, [x1, #208]
    sub x<proj_d47>, x<proj_s47>, x<proj_e47>
    sub x4, x<proj_d47>, x3
    add x<proj_t47>, x<proj_e47>, x<proj_o46>, lsl #1
    and x<proj_cut47>, x4, #0xfffffff
    add x<proj_l47>, x<proj_t47>, x<proj_m46>, asr #28
    add x<proj_j47>, x<proj_l47>, x<proj_cut47>, lsl #29
    add x5, x<proj_j47>, x5, asr #57
    orr x6, x6, x5, lsl #55
    stp x7, x6, [x0, #320]
    ubfx x6, x5, #9, #48
slothy_zone12_end:
slothy_zone13_begin:
    ldp x<proj_s48>, x<proj_s49>, [x2, #240]
    ldp x<proj_e48>, x<proj_o48>, [x1, #224]
    sub x<proj_d48>, x<proj_s48>, x<proj_e48>
    sub x<proj_m48>, x<proj_d48>, x<proj_o48>
    add x<proj_t48>, x<proj_e48>, x3, lsl #1
    and x<proj_cut48>, x<proj_m48>, #0xfffffff
    add x<proj_l48>, x<proj_t48>, x4, asr #28
    add x<proj_j48>, x<proj_l48>, x<proj_cut48>, lsl #29
    add x5, x<proj_j48>, x5, asr #57
    orr x7, x6, x5, lsl #48
    ubfx x6, x5, #16, #41
    ldp x<proj_e49>, x<proj_o49>, [x1, #240]
    sub x<proj_d49>, x<proj_s49>, x<proj_e49>
    sub x<proj_m49>, x<proj_d49>, x<proj_o49>
    add x<proj_t49>, x<proj_e49>, x<proj_o48>, lsl #1
    and x<proj_cut49>, x<proj_m49>, #0xfffffff
    add x<proj_l49>, x<proj_t49>, x<proj_m48>, asr #28
    add x<proj_j49>, x<proj_l49>, x<proj_cut49>, lsl #29
    add x5, x<proj_j49>, x5, asr #57
    orr x6, x6, x5, lsl #41
    stp x7, x6, [x0, #336]
    ubfx x6, x5, #23, #34
    ldp x<proj_s50>, x<proj_s51>, [x2, #256]
    ldp x<proj_e50>, x<proj_o50>, [x1, #256]
    sub x<proj_d50>, x<proj_s50>, x<proj_e50>
    sub x<proj_m50>, x<proj_d50>, x<proj_o50>
    add x<proj_t50>, x<proj_e50>, x<proj_o49>, lsl #1
    and x<proj_cut50>, x<proj_m50>, #0xfffffff
    add x<proj_l50>, x<proj_t50>, x<proj_m49>, asr #28
    add x<proj_j50>, x<proj_l50>, x<proj_cut50>, lsl #29
    add x5, x<proj_j50>, x5, asr #57
    orr x7, x6, x5, lsl #34
    ubfx x6, x5, #30, #27
    ldp x<proj_e51>, x<proj_o51>, [x1, #272]
    sub x<proj_d51>, x<proj_s51>, x<proj_e51>
    sub x<proj_m51>, x<proj_d51>, x<proj_o51>
    add x<proj_t51>, x<proj_e51>, x<proj_o50>, lsl #1
    and x<proj_cut51>, x<proj_m51>, #0xfffffff
    add x<proj_l51>, x<proj_t51>, x<proj_m50>, asr #28
    add x<proj_j51>, x<proj_l51>, x<proj_cut51>, lsl #29
    add x5, x<proj_j51>, x5, asr #57
    orr x6, x6, x5, lsl #27
    stp x7, x6, [x0, #352]
    ubfx x6, x5, #37, #20
    ldp x<proj_s52>, x<proj_s53>, [x2, #272]
    ldp x<proj_e52>, x<proj_o52>, [x1, #288]
    sub x<proj_d52>, x<proj_s52>, x<proj_e52>
    sub x<proj_m52>, x<proj_d52>, x<proj_o52>
    add x<proj_t52>, x<proj_e52>, x<proj_o51>, lsl #1
    and x<proj_cut52>, x<proj_m52>, #0xfffffff
    add x<proj_l52>, x<proj_t52>, x<proj_m51>, asr #28
    add x<proj_j52>, x<proj_l52>, x<proj_cut52>, lsl #29
    add x5, x<proj_j52>, x5, asr #57
    orr x7, x6, x5, lsl #20
    ubfx x6, x5, #44, #13
    ldp x<proj_e53>, x3, [x1, #304]
    sub x<proj_d53>, x<proj_s53>, x<proj_e53>
    sub x4, x<proj_d53>, x3
    add x<proj_t53>, x<proj_e53>, x<proj_o52>, lsl #1
    and x<proj_cut53>, x4, #0xfffffff
    add x<proj_l53>, x<proj_t53>, x<proj_m52>, asr #28
    add x<proj_j53>, x<proj_l53>, x<proj_cut53>, lsl #29
    add x5, x<proj_j53>, x5, asr #57
    orr x6, x6, x5, lsl #13
    stp x7, x6, [x0, #368]
    ubfx x6, x5, #51, #6
slothy_zone13_end:
    // Recover and normalize columns 54 through 71.
    add x1, sp, #2864
    add x2, sp, #3024
slothy_zone14_begin:
    ldp x<proj_s54>, x<proj_s55>, [x2, #0]
    ldp x<proj_e54>, x<proj_o54>, [x1, #-256]
    sub x<proj_d54>, x<proj_s54>, x<proj_e54>
    sub x<proj_m54>, x<proj_d54>, x<proj_o54>
    add x<proj_t54>, x<proj_e54>, x3, lsl #1
    and x<proj_cut54>, x<proj_m54>, #0xfffffff
    add x<proj_l54>, x<proj_t54>, x4, asr #28
    add x<proj_j54>, x<proj_l54>, x<proj_cut54>, lsl #29
    add x5, x<proj_j54>, x5, asr #57
    bfi x6, x5, #6, #57
    ldp x<proj_e55>, x<proj_o55>, [x1, #-240]
    sub x<proj_d55>, x<proj_s55>, x<proj_e55>
    sub x<proj_m55>, x<proj_d55>, x<proj_o55>
    add x<proj_t55>, x<proj_e55>, x<proj_o54>, lsl #1
    and x<proj_cut55>, x<proj_m55>, #0xfffffff
    add x<proj_l55>, x<proj_t55>, x<proj_m54>, asr #28
    add x<proj_j55>, x<proj_l55>, x<proj_cut55>, lsl #29
    add x5, x<proj_j55>, x5, asr #57
    orr x7, x6, x5, lsl #63
    ubfx x6, x5, #1, #56
    ldp x<proj_s56>, x<proj_s57>, [x2, #16]
    ldp x<proj_e56>, x<proj_o56>, [x1, #-224]
    sub x<proj_d56>, x<proj_s56>, x<proj_e56>
    sub x<proj_m56>, x<proj_d56>, x<proj_o56>
    add x<proj_t56>, x<proj_e56>, x<proj_o55>, lsl #1
    and x<proj_cut56>, x<proj_m56>, #0xfffffff
    add x<proj_l56>, x<proj_t56>, x<proj_m55>, asr #28
    add x<proj_j56>, x<proj_l56>, x<proj_cut56>, lsl #29
    add x5, x<proj_j56>, x5, asr #57
    orr x6, x6, x5, lsl #56
    stp x7, x6, [x0, #384]
    ubfx x6, x5, #8, #49
    ldp x<proj_e57>, x<proj_o57>, [x1, #-208]
    sub x<proj_d57>, x<proj_s57>, x<proj_e57>
    sub x<proj_m57>, x<proj_d57>, x<proj_o57>
    add x<proj_t57>, x<proj_e57>, x<proj_o56>, lsl #1
    and x<proj_cut57>, x<proj_m57>, #0xfffffff
    add x<proj_l57>, x<proj_t57>, x<proj_m56>, asr #28
    add x<proj_j57>, x<proj_l57>, x<proj_cut57>, lsl #29
    add x5, x<proj_j57>, x5, asr #57
    orr x7, x6, x5, lsl #49
    ubfx x6, x5, #15, #42
    ldp x<proj_s58>, x<proj_s59>, [x2, #32]
    ldp x<proj_e58>, x<proj_o58>, [x1, #-192]
    sub x<proj_d58>, x<proj_s58>, x<proj_e58>
    sub x<proj_m58>, x<proj_d58>, x<proj_o58>
    add x<proj_t58>, x<proj_e58>, x<proj_o57>, lsl #1
    and x<proj_cut58>, x<proj_m58>, #0xfffffff
    add x<proj_l58>, x<proj_t58>, x<proj_m57>, asr #28
    add x<proj_j58>, x<proj_l58>, x<proj_cut58>, lsl #29
    add x5, x<proj_j58>, x5, asr #57
    orr x6, x6, x5, lsl #42
    stp x7, x6, [x0, #400]
    ubfx x6, x5, #22, #35
    ldp x<proj_e59>, x3, [x1, #-176]
    sub x<proj_d59>, x<proj_s59>, x<proj_e59>
    sub x4, x<proj_d59>, x3
    add x<proj_t59>, x<proj_e59>, x<proj_o58>, lsl #1
    and x<proj_cut59>, x4, #0xfffffff
    add x<proj_l59>, x<proj_t59>, x<proj_m58>, asr #28
    add x<proj_j59>, x<proj_l59>, x<proj_cut59>, lsl #29
    add x5, x<proj_j59>, x5, asr #57
    orr x7, x6, x5, lsl #35
    ubfx x6, x5, #29, #28
slothy_zone14_end:
slothy_zone15_begin:
    ldp x<proj_s60>, x<proj_s61>, [x2, #48]
    ldp x<proj_e60>, x<proj_o60>, [x1, #-160]
    sub x<proj_d60>, x<proj_s60>, x<proj_e60>
    sub x<proj_m60>, x<proj_d60>, x<proj_o60>
    add x<proj_t60>, x<proj_e60>, x3, lsl #1
    and x<proj_cut60>, x<proj_m60>, #0xfffffff
    add x<proj_l60>, x<proj_t60>, x4, asr #28
    add x<proj_j60>, x<proj_l60>, x<proj_cut60>, lsl #29
    add x5, x<proj_j60>, x5, asr #57
    orr x6, x6, x5, lsl #28
    stp x7, x6, [x0, #416]
    ubfx x6, x5, #36, #21
    ldp x<proj_e61>, x<proj_o61>, [x1, #-144]
    sub x<proj_d61>, x<proj_s61>, x<proj_e61>
    sub x<proj_m61>, x<proj_d61>, x<proj_o61>
    add x<proj_t61>, x<proj_e61>, x<proj_o60>, lsl #1
    and x<proj_cut61>, x<proj_m61>, #0xfffffff
    add x<proj_l61>, x<proj_t61>, x<proj_m60>, asr #28
    add x<proj_j61>, x<proj_l61>, x<proj_cut61>, lsl #29
    add x5, x<proj_j61>, x5, asr #57
    orr x7, x6, x5, lsl #21
    ubfx x6, x5, #43, #14
    ldp x<proj_s62>, x<proj_s63>, [x2, #64]
    ldp x<proj_e62>, x<proj_o62>, [x1, #-128]
    sub x<proj_d62>, x<proj_s62>, x<proj_e62>
    sub x<proj_m62>, x<proj_d62>, x<proj_o62>
    add x<proj_t62>, x<proj_e62>, x<proj_o61>, lsl #1
    and x<proj_cut62>, x<proj_m62>, #0xfffffff
    add x<proj_l62>, x<proj_t62>, x<proj_m61>, asr #28
    add x<proj_j62>, x<proj_l62>, x<proj_cut62>, lsl #29
    add x5, x<proj_j62>, x5, asr #57
    orr x6, x6, x5, lsl #14
    stp x7, x6, [x0, #432]
    ubfx x6, x5, #50, #7
    ldp x<proj_e63>, x<proj_o63>, [x1, #-112]
    sub x<proj_d63>, x<proj_s63>, x<proj_e63>
    sub x<proj_m63>, x<proj_d63>, x<proj_o63>
    add x<proj_t63>, x<proj_e63>, x<proj_o62>, lsl #1
    and x<proj_cut63>, x<proj_m63>, #0xfffffff
    add x<proj_l63>, x<proj_t63>, x<proj_m62>, asr #28
    add x<proj_j63>, x<proj_l63>, x<proj_cut63>, lsl #29
    add x5, x<proj_j63>, x5, asr #57
    orr x7, x6, x5, lsl #7
    ldp x<proj_s64>, x<proj_s65>, [x2, #80]
    ldp x<proj_e64>, x<proj_o64>, [x1, #-96]
    sub x<proj_d64>, x<proj_s64>, x<proj_e64>
    sub x<proj_m64>, x<proj_d64>, x<proj_o64>
    add x<proj_t64>, x<proj_e64>, x<proj_o63>, lsl #1
    and x<proj_cut64>, x<proj_m64>, #0xfffffff
    add x<proj_l64>, x<proj_t64>, x<proj_m63>, asr #28
    add x<proj_j64>, x<proj_l64>, x<proj_cut64>, lsl #29
    add x5, x<proj_j64>, x5, asr #57
    and x6, x5, #0x1ffffffffffffff
    ldp x<proj_e65>, x3, [x1, #-80]
    sub x<proj_d65>, x<proj_s65>, x<proj_e65>
    sub x4, x<proj_d65>, x3
    add x<proj_t65>, x<proj_e65>, x<proj_o64>, lsl #1
    and x<proj_cut65>, x4, #0xfffffff
    add x<proj_l65>, x<proj_t65>, x<proj_m64>, asr #28
    add x<proj_j65>, x<proj_l65>, x<proj_cut65>, lsl #29
    add x5, x<proj_j65>, x5, asr #57
    orr x6, x6, x5, lsl #57
    stp x7, x6, [x0, #448]
    ubfx x6, x5, #7, #50
slothy_zone15_end:
slothy_zone16_begin:
    ldp x<proj_s66>, x<proj_s67>, [x2, #96]
    ldp x<proj_e66>, x<proj_o66>, [x1, #-64]
    sub x<proj_d66>, x<proj_s66>, x<proj_e66>
    sub x<proj_m66>, x<proj_d66>, x<proj_o66>
    add x<proj_t66>, x<proj_e66>, x3, lsl #1
    and x<proj_cut66>, x<proj_m66>, #0xfffffff
    add x<proj_l66>, x<proj_t66>, x4, asr #28
    add x<proj_j66>, x<proj_l66>, x<proj_cut66>, lsl #29
    add x5, x<proj_j66>, x5, asr #57
    orr x7, x6, x5, lsl #50
    ubfx x6, x5, #14, #43
    ldp x<proj_e67>, x<proj_o67>, [x1, #-48]
    sub x<proj_d67>, x<proj_s67>, x<proj_e67>
    sub x<proj_m67>, x<proj_d67>, x<proj_o67>
    add x<proj_t67>, x<proj_e67>, x<proj_o66>, lsl #1
    and x<proj_cut67>, x<proj_m67>, #0xfffffff
    add x<proj_l67>, x<proj_t67>, x<proj_m66>, asr #28
    add x<proj_j67>, x<proj_l67>, x<proj_cut67>, lsl #29
    add x5, x<proj_j67>, x5, asr #57
    orr x6, x6, x5, lsl #43
    stp x7, x6, [x0, #464]
    ubfx x6, x5, #21, #36
    ldp x<proj_s68>, x<proj_s69>, [x2, #112]
    ldp x<proj_e68>, x<proj_o68>, [x1, #-32]
    sub x<proj_d68>, x<proj_s68>, x<proj_e68>
    sub x<proj_m68>, x<proj_d68>, x<proj_o68>
    add x<proj_t68>, x<proj_e68>, x<proj_o67>, lsl #1
    and x<proj_cut68>, x<proj_m68>, #0xfffffff
    add x<proj_l68>, x<proj_t68>, x<proj_m67>, asr #28
    add x<proj_j68>, x<proj_l68>, x<proj_cut68>, lsl #29
    add x5, x<proj_j68>, x5, asr #57
    orr x7, x6, x5, lsl #36
    ubfx x6, x5, #28, #29
    ldp x<proj_e69>, x<proj_o69>, [x1, #-16]
    sub x<proj_d69>, x<proj_s69>, x<proj_e69>
    sub x<proj_m69>, x<proj_d69>, x<proj_o69>
    add x<proj_t69>, x<proj_e69>, x<proj_o68>, lsl #1
    and x<proj_cut69>, x<proj_m69>, #0xfffffff
    add x<proj_l69>, x<proj_t69>, x<proj_m68>, asr #28
    add x<proj_j69>, x<proj_l69>, x<proj_cut69>, lsl #29
    add x5, x<proj_j69>, x5, asr #57
    orr x6, x6, x5, lsl #29
    stp x7, x6, [x0, #480]
    ubfx x6, x5, #35, #22
    ldp x<proj_s70>, x<proj_s71>, [x2, #128]
    ldp x<proj_e70>, x<proj_o70>, [x1, #0]
    sub x<proj_d70>, x<proj_s70>, x<proj_e70>
    sub x<proj_m70>, x<proj_d70>, x<proj_o70>
    add x<proj_t70>, x<proj_e70>, x<proj_o69>, lsl #1
    and x<proj_cut70>, x<proj_m70>, #0xfffffff
    add x<proj_l70>, x<proj_t70>, x<proj_m69>, asr #28
    add x<proj_j70>, x<proj_l70>, x<proj_cut70>, lsl #29
    add x5, x<proj_j70>, x5, asr #57
    orr x7, x6, x5, lsl #22
    ubfx x6, x5, #42, #15
    lsl x<proj_t71>, x<proj_o70>, #1
    add x<proj_j71>, x<proj_t71>, x<proj_m70>, asr #28
    add x5, x<proj_j71>, x5, asr #57
    orr x6, x6, x5, lsl #15
    stp x7, x6, [x0, #496]
slothy_zone16_end:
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
