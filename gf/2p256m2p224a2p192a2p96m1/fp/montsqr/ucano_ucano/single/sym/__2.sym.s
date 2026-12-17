// @id: gf_sat64_2p256m2p224a2p192a2p96m1_fp_montsqr__2
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p256m2p224a2p192a2p96m1_fp_montsqr__1
// @sat64-recipe: p256-highproof-1-merged-combined-plus
// @note: Compare the vector reconstruction with the scalar carry and product paths
// @sat64-frame: 0

// Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
// SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT-0
// Based on arm/p256/bignum_montsqr_p256.S at s2n-bignum 421518da1a826fff2e412254ae2be79ab61ac1cc.
// @p256-reclaim: x1,x2
// ABI: x0 = out, x1 = a. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^256-2^224+2^192+2^96-1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p256m2p224a2p192a2p96m1_montsqr
.type fe2p256m2p224a2p192a2p96m1_montsqr, %function
fe2p256m2p224a2p192a2p96m1_montsqr:

// Compare the vector reconstruction with the scalar carry and product paths
slothy_zone0_begin:
    // Load both halves before the released input pointer is used as a limb.
    ldr q<val0000>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<limb0>, x<limb1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<val0020>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x1, x<limb3>, [x1, #16] // @slothy:reads=[field_buffers]
    // Launch the low square and the direct unsigned cross product together.
    // Recover low diagonal square limbs from u*v + floor(u*u / 2^33).
    uzp1 v<lowEven>.4s, v<val0000>.4s, v<val0000>.4s
    uzp2 v<lowOdd>.4s, v<val0000>.4s, v<val0000>.4s
    umull v<lowLow>.2d, v<lowEven>.2s, v<lowEven>.2s
    umull v<lowHigh>.2d, v<lowOdd>.2s, v<lowOdd>.2s
    umull v<lowHalf>.2d, v<lowEven>.2s, v<lowOdd>.2s
    usra v<lowHalf>.2d, v<lowLow>.2d, #33
    usra v<lowHigh>.2d, v<lowHalf>.2d, #31
    sli v<lowLow>.2d, v<lowHalf>.2d, #33
    umov x<val0300>, v<lowLow>.d[0]
    umov x<val0350>, v<lowHigh>.d[0]
    umov x<val0360>, v<lowLow>.d[1]
    umov x<val0400>, v<lowHigh>.d[1]
    // For x*y mod 2^64 use only the low 32 bits of each mixed product.
    ext v<bankSwap>.16b, v<val0020>.16b, v<val0020>.16b, #8
    uzp1 v<bankY>.4s, v<val0020>.4s, v<bankSwap>.4s
    rev64 v<bankRev>.4s, v<val0000>.4s
    mul v<bank0>.4s, v<bankRev>.4s, v<val0020>.4s
    mul v<bank1>.4s, v<bankRev>.4s, v<bankSwap>.4s
    uaddlp v<val0340>.2d, v<bank0>.4s
    shl v<val0340>.2d, v<val0340>.2d, #32
    uaddlp v<directlow>.2d, v<bank1>.4s
    shl v<directlow>.2d, v<directlow>.2d, #32
    umlal v<val0340>.2d, v<lowEven>.2s, v<bankY>.2s
    umlal2 v<directlow>.2d, v<lowEven>.4s, v<bankY>.4s
    umulh x<val0070>, x<limb0>, x<limb1>
    umulh x<val0130>, x<limb0>, x1
    lsr x<val0190>, x<val0070>, #63
    mul x<val0200>, x<limb0>, x<limb1>
    extr x<val0310>, x<val0070>, x<val0200>, #63
    lsl x<val0380>, x<val0300>, #32
    adds x<val0410>, x<val0350>, x<val0200>, lsl #1
    lsr x<val0420>, x<val0300>, #32
    adcs x<val0440>, x<val0360>, x<val0310>
    adc x<val0450>, x<val0400>, x<val0190>
    // Cancel the low pair with K = 2^64 - 2^32 + 1.
    subs x<val0460>, x<val0300>, x<val0380>
    sbc x<val0470>, x<val0300>, x<val0420>
    adds x<val0480>, x<val0410>, x<val0380>
    umov x<val0490>, v<val0340>.d[0]
    adcs x<val0510>, x<val0440>, x<val0420>
    lsl x<val0520>, x<val0480>, #32
    umulh x<val0530>, x<limb1>, x<limb3>
    adcs x<val0540>, x<val0450>, x<val0460>
    lsr x<val0550>, x<val0480>, #32
    adc x<val0560>, x<val0470>, xzr
    subs x<val0570>, x<val0480>, x<val0520>
    sbc x<val0580>, x<val0480>, x<val0550>
    adds x<val0590>, x<val0510>, x<val0520>
    umov x<val0600>, v<val0340>.d[1]
    adcs x<val0610>, x<val0540>, x<val0550>
    umulh x<val0620>, x1, x<limb3>
    adcs x<val0630>, x<val0560>, x<val0570>
    adc x<val0650>, x<val0580>, xzr
    // Form x*y without a signed intermediate. The sum is less than 2^256.
    mul x<val0700>, x1, x<limb3>
    umov x<directdiag0>, v<directlow>.d[0]
    umulh x<directdiag1>, x<limb0>, x<limb3>
    adds x<join0>, x<val0130>, x<directdiag0>
    adcs x<join1>, x<val0600>, x<directdiag1>
    adc x<join2>, x<val0530>, xzr
    umov x<directdiag2>, v<directlow>.d[1]
    umulh x<directdiag3>, x<limb1>, x1
    adds x<val0770>, x<join0>, x<directdiag2>
    adcs x<val0780>, x<join1>, x<directdiag3>
    adc x2, x<join2>, xzr
    mul x<val0760>, x<limb3>, x<limb3>
    umulh x<val0790>, x<limb3>, x<limb3>
    extr x<val0820>, x<val0770>, x<val0490>, #63
    extr x<val0830>, x<val0780>, x<val0770>, #63
    mul x<val0870>, x1, x1
    umulh x<val0920>, x1, x1
    // For the low square q mod 4 is 0 or 1. Its first result has F3 <= W - 2^32.
    // The carry out of the middle three words instead enters the upper square.
    adds x<val0700>, x<val0700>, x2
    adc x<val0620>, x<val0620>, xzr
    lsr x<val0990>, x<val0620>, #63
    extr x1, x<val0620>, x<val0700>, #63
    extr x2, x<val0700>, x<val0780>, #63
    adds x<val0860>, x<val0590>, x<val0490>, lsl #1
    adcs x<val0880>, x<val0820>, x<val0610>
    adcs x<val0900>, x<val0830>, x<val0630>
    adcs x<val0920>, x<val0920>, x2
    adcs x<val0760>, x<val0760>, x1
    adc x<val0790>, x<val0790>, x<val0990>
    // X < p ensures F_B(X)+R-p < R. At X=p the high bit would be significant.
    extr x<compact1>, x<val0880>, x<val0860>, #32
    adds x<compact0>, x<val0880>, x<val0860>, lsl #32
    lsr x<compact2>, x<compact0>, #32
    eor x<compact3>, x<compact2>, #0xffffffff
    orr x<compact4>, x<compact3>, x<val0860>, lsl #32
    adcs x<biasedWord0>, x<val0900>, x<compact1>
    adcs x<biasedWord1>, x<val0860>, x<val0650>
    adcs x<biasedWord2>, x<val0860>, x<compact0>
    adc x<biasedWord3>, x<compact0>, x<compact3>
    adds x<biasedWord0>, x<biasedWord0>, #1
    sbcs x<biasedWord1>, x<biasedWord1>, x<compact4>
    sbcs x<biasedWord2>, x<biasedWord2>, x<compact1>
    sbc x<biasedWord3>, x<biasedWord3>, xzr
    // The final carry tests against p. Repair the biased sum only if clear.
    adds x<val0870>, x<val0870>, x<biasedWord0>
    adcs x<val0920>, x<val0920>, x<biasedWord1>
    adcs x<val0760>, x<val0760>, x<biasedWord2>
    adcs x<val0790>, x<val0790>, x<biasedWord3>
    csetm x<fixMask>, cc
    and x<fixMid>, x<fixMask>, #0xffffffff
    and x<fixTop>, x<fixMask>, #0xffffffff00000001
    adds x<val0870>, x<val0870>, x<fixMask>
    adcs x<val0920>, x<val0920>, x<fixMid>
    adcs x<val0760>, x<val0760>, xzr
    adc x<val0790>, x<val0790>, x<fixTop>
    stp x<val0870>, x<val0920>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<val0760>, x<val0790>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p256m2p224a2p192a2p96m1_montsqr, .-fe2p256m2p224a2p192a2p96m1_montsqr
.section .note.GNU-stack,"",%progbits
