// @id: mull_768bits__28
// @tags: karatsuba, signed-radix30, even-odd, neon, pair-sums, manual-stack
// @parent: mull_768bits__27
// @note: Separate shifts in dense columns to overlap the widening products.
//
// x0 = out[24], x1 = a[12], x2 = b[12]. Disjoint, little-endian, 8-byte aligned.
// With B = 2^30, each column contributes E + B*C + B^2*O.
// S = (Ae+Ao)*(Be+Bo) may wrap mod 2^64. C = S-E-O is signed and exact.
// |E|, |O| <= 13*2^58 and |C| <= 26*2^58. A pair sum fits signed 32 bits.
// The first 6 B sums stay in registers. Reuse each later reload after
// the corresponding low A and B inputs expire. Wipe the stack before return.
//
// Frame [0,80) saves ABI registers, [80,144) holds pair sums.
// Rotate 3 stack handoff slots. Reuse only untouched output bytes.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    sub sp, sp, #192
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
slothy_zone0_begin:
    // Decode four centered digits from each input. SRSHR folds in the prior sign bit.
    ldr q<first_left>, .Lfirst_left
    ldr q<first_right>, .Lfirst_right

    // Group 0. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #12
    ushl v<major>.4s, v<words>.4s, v<first_left>.4s
    ushl v<minor>.4s, v<next>.4s, v<first_right>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<a0>.4s, v<windows>.4s, #2
    ldr q<words>, [x2]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #12
    ushl v<major>.4s, v<words>.4s, v<first_left>.4s
    ushl v<minor>.4s, v<next>.4s, v<first_right>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<b0>.4s, v<windows>.4s, #2
    ext v<flip0>.16b, v<b0>.16b, v<b0>.16b, #8
    addp v<sums>.4s, v<a0>.4s, v<b0>.4s
    str q<sums>, [sp, #80] // @slothy:writes=[m0]
    ldp w<sa0>, w<sa1>, [sp, #80] // @slothy:reads=[m0] @slothy:writes=[m1]
    ldp w<sb0>, w<sb1>, [sp, #88] // @slothy:reads=[m0] @slothy:writes=[m2]
    ldr q<middle_right>, .Lmiddle_right
    ldr q<middle_left>, .Lmiddle_left

    // Group 1. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #14]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<a1>.4s, v<windows>.4s, #2
    ldr q<words>, [x2, #14]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<b1>.4s, v<windows>.4s, #2
    ext v<flip1>.16b, v<b1>.16b, v<b1>.16b, #8
    addp v<sums>.4s, v<a1>.4s, v<b1>.4s
    str q<sums>, [sp, #80] // @slothy:reads=[m1,m2] @slothy:writes=[m3]
    ldp w<sa2>, w<sa3>, [sp, #80] // @slothy:reads=[m3] @slothy:writes=[m4]
    ldp w<sb2>, w<sb3>, [sp, #88] // @slothy:reads=[m3] @slothy:writes=[m5]

    // Group 2. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #29]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<a2>.4s, v<windows>.4s, #2
    ldr q<words>, [x2, #29]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<b2>.4s, v<windows>.4s, #2
    ext v<flip2>.16b, v<b2>.16b, v<b2>.16b, #8
    addp v<sums>.4s, v<a2>.4s, v<b2>.4s
    str q<sums>, [sp, #80] // @slothy:reads=[m4,m5] @slothy:writes=[m6]
    ldp w<sa4>, w<sa5>, [sp, #80] // @slothy:reads=[m6] @slothy:writes=[m7]
    ldp w<sb4>, w<sb5>, [sp, #88] // @slothy:reads=[m6] @slothy:writes=[m8]

    // Group 3. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #44]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<a3>.4s, v<windows>.4s, #2
    ldr q<words>, [x2, #44]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<b3>.4s, v<windows>.4s, #2
    ext v<flip3>.16b, v<b3>.16b, v<b3>.16b, #8
    addp v<sums>.4s, v<a3>.4s, v<b3>.4s
    str q<sums>, [sp, #80] // @slothy:reads=[m7,m8] @slothy:writes=[m9]
    ldp w<sa6>, w<sa7>, [sp, #80] // @slothy:reads=[m9] @slothy:writes=[m10]

    // Group 4. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #59]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<a4>.4s, v<windows>.4s, #2
    ldr q<words>, [x2, #59]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<b4>.4s, v<windows>.4s, #2
    ext v<flip4>.16b, v<b4>.16b, v<b4>.16b, #8
    addp v<sums>.4s, v<a4>.4s, v<b4>.4s
    str q<sums>, [sp, #96] // @slothy:writes=[m11]
    ldp w<sa8>, w<sa9>, [sp, #96] // @slothy:reads=[m11] @slothy:writes=[m12]

    // Group 5. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #74]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<a5>.4s, v<windows>.4s, #2
    ldr q<words>, [x2, #74]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<major>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<major>.16b, v<minor>.16b
    srshr v<b5>.4s, v<windows>.4s, #2
    ext v<flip5>.16b, v<b5>.16b, v<b5>.16b, #8
    addp v<sums>.4s, v<a5>.4s, v<b5>.4s
    str q<sums>, [sp, #112] // @slothy:writes=[m13]
    ldp w<sa10>, w<sa11>, [sp, #112] // @slothy:reads=[m13] @slothy:writes=[m14]

    // Group 6. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr x<tail>, [x1, #88]
    lsr x<fields>, x<tail>, #12
    bfxil x<fields>, x<fields>, #2, #32
    fmov d<windows>, x<fields>
    srshr v<a6>.4s, v<windows>.4s, #2
    ldr x<tail>, [x2, #88]
    lsr x<fields>, x<tail>, #12
    bfxil x<fields>, x<fields>, #2, #32
    fmov d<windows>, x<fields>
    srshr v<b6>.4s, v<windows>.4s, #2
    ext v<flip6>.16b, v<b6>.16b, v<b6>.16b, #8
    addp v<sums>.4s, v<a6>.4s, v<b6>.4s
    str q<sums>, [sp, #128] // @slothy:writes=[m15]
    ldr w<sa12>, [sp, #128] // @slothy:reads=[m15] @slothy:writes=[m16]

    // Normalize the low digit, then the high digit. Each output chunk holds 60 bits.

    // Column 0. Lane products E and O, then the scalar sum product S.
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    str q<eo0>, [sp, #144] // @slothy:writes=[m17]
    smull x<sum0>, w<sa0>, w<sb0>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m17] @slothy:writes=[m18]
    sub x<cross>, x<sum0>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    str x<chunk>, [x0, #0] // @slothy:writes=[m19]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 1. Lane products E and O, then the scalar sum product S.
    smull2 v<eo1>.2d, v<a0>.4s, v<flip0>.4s
    smlal v<eo1>.2d, v<a0>.2s, v<flip0>.2s
    str q<eo1>, [sp, #160] // @slothy:writes=[m20]
    smull x<sum1>, w<sa1>, w<sb0>
    smaddl x<sum1>, w<sa0>, w<sb1>, x<sum1>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m20] @slothy:writes=[m21]
    sub x<cross>, x<sum1>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #7] // @slothy:reads=[m19]

    // Column 2. Lane products E and O, then the scalar sum product S.
    smull v<eo2>.2d, v<a1>.2s, v<b0>.2s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    str q<eo2>, [sp, #176] // @slothy:writes=[m22]
    smull x<sum2>, w<sa2>, w<sb0>
    smaddl x<sum2>, w<sa1>, w<sb1>, x<sum2>
    smaddl x<sum2>, w<sa0>, w<sb2>, x<sum2>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m22] @slothy:writes=[m23]
    sub x<cross>, x<sum2>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #15] // @slothy:writes=[m24]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 3. Lane products E and O, then the scalar sum product S.
    smull2 v<eo3>.2d, v<a1>.4s, v<flip0>.4s
    smlal v<eo3>.2d, v<a1>.2s, v<flip0>.2s
    smlal2 v<eo3>.2d, v<a0>.4s, v<flip1>.4s
    smlal v<eo3>.2d, v<a0>.2s, v<flip1>.2s
    str q<eo3>, [sp, #144] // @slothy:reads=[m18] @slothy:writes=[m25]
    smull x<sum3>, w<sa3>, w<sb0>
    smaddl x<sum3>, w<sa2>, w<sb1>, x<sum3>
    smaddl x<sum3>, w<sa1>, w<sb2>, x<sum3>
    smaddl x<sum3>, w<sa0>, w<sb3>, x<sum3>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m25] @slothy:writes=[m26]
    sub x<cross>, x<sum3>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #22] // @slothy:reads=[m24]

    // Column 4. Lane products E and O, then the scalar sum product S.
    smull v<eo4>.2d, v<a2>.2s, v<b0>.2s
    smlal2 v<eo4>.2d, v<a1>.4s, v<b0>.4s
    smlal v<eo4>.2d, v<a1>.2s, v<b1>.2s
    smlal2 v<eo4>.2d, v<a0>.4s, v<b1>.4s
    smlal v<eo4>.2d, v<a0>.2s, v<b2>.2s
    str q<eo4>, [sp, #160] // @slothy:reads=[m21] @slothy:writes=[m27]
    smull x<sum4>, w<sa4>, w<sb0>
    smaddl x<sum4>, w<sa3>, w<sb1>, x<sum4>
    smaddl x<sum4>, w<sa2>, w<sb2>, x<sum4>
    smaddl x<sum4>, w<sa1>, w<sb3>, x<sum4>
    smaddl x<sum4>, w<sa0>, w<sb4>, x<sum4>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m27] @slothy:writes=[m28]
    sub x<cross>, x<sum4>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #30] // @slothy:writes=[m29]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 5. Lane products E and O, then the scalar sum product S.
    smull2 v<eo5>.2d, v<a2>.4s, v<flip0>.4s
    smlal v<eo5>.2d, v<a2>.2s, v<flip0>.2s
    smlal2 v<eo5>.2d, v<a1>.4s, v<flip1>.4s
    smlal v<eo5>.2d, v<a1>.2s, v<flip1>.2s
    smlal2 v<eo5>.2d, v<a0>.4s, v<flip2>.4s
    smlal v<eo5>.2d, v<a0>.2s, v<flip2>.2s
    str q<eo5>, [sp, #176] // @slothy:reads=[m23] @slothy:writes=[m30]
    smull x<sum5>, w<sa5>, w<sb0>
    smaddl x<sum5>, w<sa4>, w<sb1>, x<sum5>
    smaddl x<sum5>, w<sa3>, w<sb2>, x<sum5>
    smaddl x<sum5>, w<sa2>, w<sb3>, x<sum5>
    smaddl x<sum5>, w<sa1>, w<sb4>, x<sum5>
    smaddl x<sum5>, w<sa0>, w<sb5>, x<sum5>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m30] @slothy:writes=[m31]
    sub x<cross>, x<sum5>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    lsl x<scaled>, x<chunk>, #4
    orr x<joined>, x<nibble>, x<scaled>
    str x<joined>, [x0, #37] // @slothy:reads=[m29]

    // Column 6. Lane products E and O, then the scalar sum product S.
    smull v<eo6>.2d, v<a3>.2s, v<b0>.2s
    smlal2 v<eo6>.2d, v<a2>.4s, v<b0>.4s
    smlal v<eo6>.2d, v<a2>.2s, v<b1>.2s
    smlal2 v<eo6>.2d, v<a1>.4s, v<b1>.4s
    smlal v<eo6>.2d, v<a1>.2s, v<b2>.2s
    smlal2 v<eo6>.2d, v<a0>.4s, v<b2>.4s
    smlal v<eo6>.2d, v<a0>.2s, v<b3>.2s
    str q<eo6>, [sp, #144] // @slothy:reads=[m26] @slothy:writes=[m32]
    smull x<sum6>, w<sa6>, w<sb0>
    smaddl x<sum6>, w<sa5>, w<sb1>, x<sum6>
    smaddl x<sum6>, w<sa4>, w<sb2>, x<sum6>
    smaddl x<sum6>, w<sa3>, w<sb3>, x<sum6>
    smaddl x<sum6>, w<sa2>, w<sb4>, x<sum6>
    smaddl x<sum6>, w<sa1>, w<sb5>, x<sum6>
    ldr w<sb6>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m33]
    smaddl x<sum6>, w<sa0>, w<sb6>, x<sum6>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m32] @slothy:writes=[m34]
    sub x<cross>, x<sum6>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #45] // @slothy:writes=[m35]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 7. Lane products E and O, then the scalar sum product S.
    smull2 v<eo7>.2d, v<a3>.4s, v<flip0>.4s
    smlal v<eo7>.2d, v<a3>.2s, v<flip0>.2s
    smlal2 v<eo7>.2d, v<a2>.4s, v<flip1>.4s
    smlal v<eo7>.2d, v<a2>.2s, v<flip1>.2s
    smlal2 v<eo7>.2d, v<a1>.4s, v<flip2>.4s
    smlal v<eo7>.2d, v<a1>.2s, v<flip2>.2s
    smlal2 v<eo7>.2d, v<a0>.4s, v<flip3>.4s
    smlal v<eo7>.2d, v<a0>.2s, v<flip3>.2s
    str q<eo7>, [sp, #160] // @slothy:reads=[m28] @slothy:writes=[m36]
    smull x<sum7>, w<sa7>, w<sb0>
    smaddl x<sum7>, w<sa6>, w<sb1>, x<sum7>
    smaddl x<sum7>, w<sa5>, w<sb2>, x<sum7>
    smaddl x<sum7>, w<sa4>, w<sb3>, x<sum7>
    smaddl x<sum7>, w<sa3>, w<sb4>, x<sum7>
    smaddl x<sum7>, w<sa2>, w<sb5>, x<sum7>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m37]
    smaddl x<sum7>, w<sa1>, w<sb6>, x<sum7>
    smaddl x<sum7>, w<sa0>, w<sb7>, x<sum7>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m36] @slothy:writes=[m38]
    sub x<cross>, x<sum7>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    lsl x<scaled>, x<chunk>, #4
    orr x<joined>, x<nibble>, x<scaled>
    str x<joined>, [x0, #52] // @slothy:reads=[m35]

    // Column 8. Lane products E and O, then the scalar sum product S.
    smull v<eo8>.2d, v<a4>.2s, v<b0>.2s
    smlal2 v<eo8>.2d, v<a3>.4s, v<b0>.4s
    smlal v<eo8>.2d, v<a3>.2s, v<b1>.2s
    smlal2 v<eo8>.2d, v<a2>.4s, v<b1>.4s
    smlal v<eo8>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<eo8>.2d, v<a1>.4s, v<b2>.4s
    smlal v<eo8>.2d, v<a1>.2s, v<b3>.2s
    smlal2 v<eo8>.2d, v<a0>.4s, v<b3>.4s
    smlal v<eo8>.2d, v<a0>.2s, v<b4>.2s
    str q<eo8>, [sp, #176] // @slothy:reads=[m31] @slothy:writes=[m39]
    smull x<sum8>, w<sa8>, w<sb0>
    smaddl x<sum8>, w<sa7>, w<sb1>, x<sum8>
    smaddl x<sum8>, w<sa6>, w<sb2>, x<sum8>
    smaddl x<sum8>, w<sa5>, w<sb3>, x<sum8>
    smaddl x<sum8>, w<sa4>, w<sb4>, x<sum8>
    smaddl x<sum8>, w<sa3>, w<sb5>, x<sum8>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m40]
    smaddl x<sum8>, w<sa2>, w<sb6>, x<sum8>
    smaddl x<sum8>, w<sa1>, w<sb7>, x<sum8>
    ldr w<sb8>, [sp, #104] // @slothy:reads=[m11] @slothy:writes=[m41]
    smaddl x<sum8>, w<sa0>, w<sb8>, x<sum8>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m39] @slothy:writes=[m42]
    sub x<cross>, x<sum8>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #60] // @slothy:writes=[m43]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 9. Lane products E and O, then the scalar sum product S.
    smull2 v<eo9>.2d, v<a4>.4s, v<flip0>.4s
    smlal v<eo9>.2d, v<a4>.2s, v<flip0>.2s
    smlal2 v<eo9>.2d, v<a3>.4s, v<flip1>.4s
    smlal v<eo9>.2d, v<a3>.2s, v<flip1>.2s
    smlal2 v<eo9>.2d, v<a2>.4s, v<flip2>.4s
    smlal v<eo9>.2d, v<a2>.2s, v<flip2>.2s
    smlal2 v<eo9>.2d, v<a1>.4s, v<flip3>.4s
    smlal v<eo9>.2d, v<a1>.2s, v<flip3>.2s
    smlal2 v<eo9>.2d, v<a0>.4s, v<flip4>.4s
    smlal v<eo9>.2d, v<a0>.2s, v<flip4>.2s
    str q<eo9>, [sp, #144] // @slothy:reads=[m34] @slothy:writes=[m44]
    smull x<sum9>, w<sa9>, w<sb0>
    smaddl x<sum9>, w<sa8>, w<sb1>, x<sum9>
    smaddl x<sum9>, w<sa7>, w<sb2>, x<sum9>
    smaddl x<sum9>, w<sa6>, w<sb3>, x<sum9>
    smaddl x<sum9>, w<sa5>, w<sb4>, x<sum9>
    smaddl x<sum9>, w<sa4>, w<sb5>, x<sum9>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m45]
    smaddl x<sum9>, w<sa3>, w<sb6>, x<sum9>
    smaddl x<sum9>, w<sa2>, w<sb7>, x<sum9>
    ldp w<sb8>, w<sb9>, [sp, #104] // @slothy:reads=[m11] @slothy:writes=[m46]
    smaddl x<sum9>, w<sa1>, w<sb8>, x<sum9>
    smaddl x<sum9>, w<sa0>, w<sb9>, x<sum9>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m44] @slothy:writes=[m47]
    sub x<cross>, x<sum9>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    lsl x<scaled>, x<chunk>, #4
    orr x<joined>, x<nibble>, x<scaled>
    str x<joined>, [x0, #67] // @slothy:reads=[m43]

    // Column 10. Lane products E and O, then the scalar sum product S.
    smull v<eo10>.2d, v<a5>.2s, v<b0>.2s
    smlal2 v<eo10>.2d, v<a4>.4s, v<b0>.4s
    smlal v<eo10>.2d, v<a4>.2s, v<b1>.2s
    smlal2 v<eo10>.2d, v<a3>.4s, v<b1>.4s
    smlal v<eo10>.2d, v<a3>.2s, v<b2>.2s
    smlal2 v<eo10>.2d, v<a2>.4s, v<b2>.4s
    smlal v<eo10>.2d, v<a2>.2s, v<b3>.2s
    smlal2 v<eo10>.2d, v<a1>.4s, v<b3>.4s
    smlal v<eo10>.2d, v<a1>.2s, v<b4>.2s
    smlal2 v<eo10>.2d, v<a0>.4s, v<b4>.4s
    smlal v<eo10>.2d, v<a0>.2s, v<b5>.2s
    str q<eo10>, [sp, #160] // @slothy:reads=[m38] @slothy:writes=[m48]
    smull x<sum10>, w<sa10>, w<sb0>
    smaddl x<sum10>, w<sa9>, w<sb1>, x<sum10>
    smaddl x<sum10>, w<sa8>, w<sb2>, x<sum10>
    smaddl x<sum10>, w<sa7>, w<sb3>, x<sum10>
    smaddl x<sum10>, w<sa6>, w<sb4>, x<sum10>
    smaddl x<sum10>, w<sa5>, w<sb5>, x<sum10>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m49]
    smaddl x<sum10>, w<sa4>, w<sb6>, x<sum10>
    smaddl x<sum10>, w<sa3>, w<sb7>, x<sum10>
    ldp w<sb8>, w<sb9>, [sp, #104] // @slothy:reads=[m11] @slothy:writes=[m50]
    smaddl x<sum10>, w<sa2>, w<sb8>, x<sum10>
    smaddl x<sum10>, w<sa1>, w<sb9>, x<sum10>
    ldr w<sb10>, [sp, #120] // @slothy:reads=[m13] @slothy:writes=[m51]
    smaddl x<sum10>, w<sa0>, w<sb10>, x<sum10>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m48] @slothy:writes=[m52]
    sub x<cross>, x<sum10>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #75] // @slothy:writes=[m53]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 11. Lane products E and O, then the scalar sum product S.
    smull2 v<eo11>.2d, v<a5>.4s, v<flip0>.4s
    smlal v<eo11>.2d, v<a5>.2s, v<flip0>.2s
    smlal2 v<eo11>.2d, v<a4>.4s, v<flip1>.4s
    smlal v<eo11>.2d, v<a4>.2s, v<flip1>.2s
    smlal2 v<eo11>.2d, v<a3>.4s, v<flip2>.4s
    smlal v<eo11>.2d, v<a3>.2s, v<flip2>.2s
    smlal2 v<eo11>.2d, v<a2>.4s, v<flip3>.4s
    smlal v<eo11>.2d, v<a2>.2s, v<flip3>.2s
    smlal2 v<eo11>.2d, v<a1>.4s, v<flip4>.4s
    smlal v<eo11>.2d, v<a1>.2s, v<flip4>.2s
    smlal2 v<eo11>.2d, v<a0>.4s, v<flip5>.4s
    smlal v<eo11>.2d, v<a0>.2s, v<flip5>.2s
    str q<eo11>, [sp, #176] // @slothy:reads=[m42] @slothy:writes=[m54]
    smull x<sum11>, w<sa11>, w<sb0>
    smaddl x<sum11>, w<sa10>, w<sb1>, x<sum11>
    smaddl x<sum11>, w<sa9>, w<sb2>, x<sum11>
    smaddl x<sum11>, w<sa8>, w<sb3>, x<sum11>
    smaddl x<sum11>, w<sa7>, w<sb4>, x<sum11>
    smaddl x<sum11>, w<sa6>, w<sb5>, x<sum11>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m55]
    smaddl x<sum11>, w<sa5>, w<sb6>, x<sum11>
    smaddl x<sum11>, w<sa4>, w<sb7>, x<sum11>
    ldp w<sb8>, w<sb9>, [sp, #104] // @slothy:reads=[m11] @slothy:writes=[m56]
    smaddl x<sum11>, w<sa3>, w<sb8>, x<sum11>
    smaddl x<sum11>, w<sa2>, w<sb9>, x<sum11>
    ldp w<sb10>, w<sb11>, [sp, #120] // @slothy:reads=[m13] @slothy:writes=[m57]
    smaddl x<sum11>, w<sa1>, w<sb10>, x<sum11>
    smaddl x<sum11>, w<sa0>, w<sb11>, x<sum11>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m54] @slothy:writes=[m58]
    sub x<cross>, x<sum11>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    lsl x<scaled>, x<chunk>, #4
    orr x<joined>, x<nibble>, x<scaled>
    str x<joined>, [x0, #82] // @slothy:reads=[m53]

    // Column 12. Lane products E and O, then the scalar sum product S.
    smull v<eo12>.2d, v<a6>.2s, v<b0>.2s
    smlal2 v<eo12>.2d, v<a5>.4s, v<b0>.4s
    smlal v<eo12>.2d, v<a5>.2s, v<b1>.2s
    smlal2 v<eo12>.2d, v<a4>.4s, v<b1>.4s
    smlal v<eo12>.2d, v<a4>.2s, v<b2>.2s
    smlal2 v<eo12>.2d, v<a3>.4s, v<b2>.4s
    smlal v<eo12>.2d, v<a3>.2s, v<b3>.2s
    smlal2 v<eo12>.2d, v<a2>.4s, v<b3>.4s
    smlal v<eo12>.2d, v<a2>.2s, v<b4>.2s
    smlal2 v<eo12>.2d, v<a1>.4s, v<b4>.4s
    smlal v<eo12>.2d, v<a1>.2s, v<b5>.2s
    smlal2 v<eo12>.2d, v<a0>.4s, v<b5>.4s
    smlal v<eo12>.2d, v<a0>.2s, v<b6>.2s
    str q<eo12>, [sp, #144] // @slothy:reads=[m47] @slothy:writes=[m59]
    smull x<sum12>, w<sa12>, w<sb0>
    smaddl x<sum12>, w<sa11>, w<sb1>, x<sum12>
    smaddl x<sum12>, w<sa10>, w<sb2>, x<sum12>
    smaddl x<sum12>, w<sa9>, w<sb3>, x<sum12>
    smaddl x<sum12>, w<sa8>, w<sb4>, x<sum12>
    smaddl x<sum12>, w<sa7>, w<sb5>, x<sum12>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m60]
    smaddl x<sum12>, w<sa6>, w<sb6>, x<sum12>
    smaddl x<sum12>, w<sa5>, w<sb7>, x<sum12>
    ldp w<sb8>, w<sb9>, [sp, #104] // @slothy:reads=[m11] @slothy:writes=[m61]
    smaddl x<sum12>, w<sa4>, w<sb8>, x<sum12>
    smaddl x<sum12>, w<sa3>, w<sb9>, x<sum12>
    ldp w<sb10>, w<sb11>, [sp, #120] // @slothy:reads=[m13] @slothy:writes=[m62]
    smaddl x<sum12>, w<sa2>, w<sb10>, x<sum12>
    smaddl x<sum12>, w<sa1>, w<sb11>, x<sum12>
    ldr w<sb12>, [sp, #136] // @slothy:reads=[m15] @slothy:writes=[m63]
    smaddl x<sum12>, w<sa0>, w<sb12>, x<sum12>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m59] @slothy:writes=[m64]
    sub x<cross>, x<sum12>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #90] // @slothy:writes=[m65]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 13. Lane products E and O, then the scalar sum product S.
    smull v<eo13>.2d, v<a6>.2s, v<flip0>.2s
    smlal2 v<eo13>.2d, v<a5>.4s, v<flip1>.4s
    smlal v<eo13>.2d, v<a5>.2s, v<flip1>.2s
    smlal2 v<eo13>.2d, v<a4>.4s, v<flip2>.4s
    smlal v<eo13>.2d, v<a4>.2s, v<flip2>.2s
    smlal2 v<eo13>.2d, v<a3>.4s, v<flip3>.4s
    smlal v<eo13>.2d, v<a3>.2s, v<flip3>.2s
    smlal2 v<eo13>.2d, v<a2>.4s, v<flip4>.4s
    smlal v<eo13>.2d, v<a2>.2s, v<flip4>.2s
    smlal2 v<eo13>.2d, v<a1>.4s, v<flip5>.4s
    smlal v<eo13>.2d, v<a1>.2s, v<flip5>.2s
    smlal2 v<eo13>.2d, v<a0>.4s, v<flip6>.4s
    str q<eo13>, [sp, #160] // @slothy:reads=[m52] @slothy:writes=[m66]
    smull x<sum13>, w<sa12>, w<sb1>
    smaddl x<sum13>, w<sa11>, w<sb2>, x<sum13>
    smaddl x<sum13>, w<sa10>, w<sb3>, x<sum13>
    smaddl x<sum13>, w<sa9>, w<sb4>, x<sum13>
    smaddl x<sum13>, w<sa8>, w<sb5>, x<sum13>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m67]
    smaddl x<sum13>, w<sa7>, w<sb6>, x<sum13>
    smaddl x<sum13>, w<sa6>, w<sb7>, x<sum13>
    ldp w<sb8>, w<sb9>, [sp, #104] // @slothy:reads=[m11] @slothy:writes=[m68]
    smaddl x<sum13>, w<sa5>, w<sb8>, x<sum13>
    smaddl x<sum13>, w<sa4>, w<sb9>, x<sum13>
    smaddl x<sum13>, w<sa3>, w<sb10>, x<sum13>
    smaddl x<sum13>, w<sa2>, w<sb11>, x<sum13>
    smaddl x<sum13>, w<sa1>, w<sb12>, x<sum13>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m66] @slothy:writes=[m69]
    sub x<cross>, x<sum13>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    lsl x<scaled>, x<chunk>, #4
    orr x<joined>, x<nibble>, x<scaled>
    str x<joined>, [x0, #97] // @slothy:reads=[m65]

    // Column 14. Lane products E and O, then the scalar sum product S.
    smull v<eo14>.2d, v<a6>.2s, v<b1>.2s
    smlal2 v<eo14>.2d, v<a5>.4s, v<b1>.4s
    smlal v<eo14>.2d, v<a5>.2s, v<b2>.2s
    smlal2 v<eo14>.2d, v<a4>.4s, v<b2>.4s
    smlal v<eo14>.2d, v<a4>.2s, v<b3>.2s
    smlal2 v<eo14>.2d, v<a3>.4s, v<b3>.4s
    smlal v<eo14>.2d, v<a3>.2s, v<b4>.2s
    smlal2 v<eo14>.2d, v<a2>.4s, v<b4>.4s
    smlal v<eo14>.2d, v<a2>.2s, v<b5>.2s
    smlal2 v<eo14>.2d, v<a1>.4s, v<b5>.4s
    smlal v<eo14>.2d, v<a1>.2s, v<b6>.2s
    str q<eo14>, [sp, #176] // @slothy:reads=[m58] @slothy:writes=[m70]
    smull x<sum14>, w<sa12>, w<sb2>
    smaddl x<sum14>, w<sa11>, w<sb3>, x<sum14>
    smaddl x<sum14>, w<sa10>, w<sb4>, x<sum14>
    smaddl x<sum14>, w<sa9>, w<sb5>, x<sum14>
    ldp w<sb6>, w<sb7>, [sp, #88] // @slothy:reads=[m9] @slothy:writes=[m71]
    smaddl x<sum14>, w<sa8>, w<sb6>, x<sum14>
    smaddl x<sum14>, w<sa7>, w<sb7>, x<sum14>
    smaddl x<sum14>, w<sa6>, w<sb8>, x<sum14>
    smaddl x<sum14>, w<sa5>, w<sb9>, x<sum14>
    smaddl x<sum14>, w<sa4>, w<sb10>, x<sum14>
    smaddl x<sum14>, w<sa3>, w<sb11>, x<sum14>
    smaddl x<sum14>, w<sa2>, w<sb12>, x<sum14>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m70] @slothy:writes=[m72]
    sub x<cross>, x<sum14>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #105] // @slothy:writes=[m73]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 15. Lane products E and O, then the scalar sum product S.
    smull v<eo15>.2d, v<a6>.2s, v<flip1>.2s
    smlal2 v<eo15>.2d, v<a5>.4s, v<flip2>.4s
    smlal v<eo15>.2d, v<a5>.2s, v<flip2>.2s
    smlal2 v<eo15>.2d, v<a4>.4s, v<flip3>.4s
    smlal v<eo15>.2d, v<a4>.2s, v<flip3>.2s
    smlal2 v<eo15>.2d, v<a3>.4s, v<flip4>.4s
    smlal v<eo15>.2d, v<a3>.2s, v<flip4>.2s
    smlal2 v<eo15>.2d, v<a2>.4s, v<flip5>.4s
    smlal v<eo15>.2d, v<a2>.2s, v<flip5>.2s
    smlal2 v<eo15>.2d, v<a1>.4s, v<flip6>.4s
    str q<eo15>, [sp, #144] // @slothy:reads=[m64] @slothy:writes=[m74]
    smull x<sum15>, w<sa12>, w<sb3>
    smaddl x<sum15>, w<sa11>, w<sb4>, x<sum15>
    smaddl x<sum15>, w<sa10>, w<sb5>, x<sum15>
    smaddl x<sum15>, w<sa9>, w<sb6>, x<sum15>
    smaddl x<sum15>, w<sa8>, w<sb7>, x<sum15>
    smaddl x<sum15>, w<sa7>, w<sb8>, x<sum15>
    smaddl x<sum15>, w<sa6>, w<sb9>, x<sum15>
    smaddl x<sum15>, w<sa5>, w<sb10>, x<sum15>
    smaddl x<sum15>, w<sa4>, w<sb11>, x<sum15>
    smaddl x<sum15>, w<sa3>, w<sb12>, x<sum15>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m74] @slothy:writes=[m75]
    sub x<cross>, x<sum15>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    lsl x<scaled>, x<chunk>, #4
    orr x<joined>, x<nibble>, x<scaled>
    str x<joined>, [x0, #112] // @slothy:reads=[m73]

    // Column 16. Lane products E and O, then the scalar sum product S.
    smull v<eo16>.2d, v<a6>.2s, v<b2>.2s
    smlal2 v<eo16>.2d, v<a5>.4s, v<b2>.4s
    smlal v<eo16>.2d, v<a5>.2s, v<b3>.2s
    smlal2 v<eo16>.2d, v<a4>.4s, v<b3>.4s
    smlal v<eo16>.2d, v<a4>.2s, v<b4>.2s
    smlal2 v<eo16>.2d, v<a3>.4s, v<b4>.4s
    smlal v<eo16>.2d, v<a3>.2s, v<b5>.2s
    smlal2 v<eo16>.2d, v<a2>.4s, v<b5>.4s
    smlal v<eo16>.2d, v<a2>.2s, v<b6>.2s
    str q<eo16>, [sp, #160] // @slothy:reads=[m69] @slothy:writes=[m76]
    smull x<sum16>, w<sa12>, w<sb4>
    smaddl x<sum16>, w<sa11>, w<sb5>, x<sum16>
    smaddl x<sum16>, w<sa10>, w<sb6>, x<sum16>
    smaddl x<sum16>, w<sa9>, w<sb7>, x<sum16>
    smaddl x<sum16>, w<sa8>, w<sb8>, x<sum16>
    smaddl x<sum16>, w<sa7>, w<sb9>, x<sum16>
    smaddl x<sum16>, w<sa6>, w<sb10>, x<sum16>
    smaddl x<sum16>, w<sa5>, w<sb11>, x<sum16>
    smaddl x<sum16>, w<sa4>, w<sb12>, x<sum16>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m76] @slothy:writes=[m77]
    sub x<cross>, x<sum16>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #120] // @slothy:writes=[m78]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 17. Lane products E and O, then the scalar sum product S.
    smull v<eo17>.2d, v<a6>.2s, v<flip2>.2s
    smlal2 v<eo17>.2d, v<a5>.4s, v<flip3>.4s
    smlal v<eo17>.2d, v<a5>.2s, v<flip3>.2s
    smlal2 v<eo17>.2d, v<a4>.4s, v<flip4>.4s
    smlal v<eo17>.2d, v<a4>.2s, v<flip4>.2s
    smlal2 v<eo17>.2d, v<a3>.4s, v<flip5>.4s
    smlal v<eo17>.2d, v<a3>.2s, v<flip5>.2s
    smlal2 v<eo17>.2d, v<a2>.4s, v<flip6>.4s
    str q<eo17>, [sp, #176] // @slothy:reads=[m72] @slothy:writes=[m79]
    smull x<sum17>, w<sa12>, w<sb5>
    smaddl x<sum17>, w<sa11>, w<sb6>, x<sum17>
    smaddl x<sum17>, w<sa10>, w<sb7>, x<sum17>
    smaddl x<sum17>, w<sa9>, w<sb8>, x<sum17>
    smaddl x<sum17>, w<sa8>, w<sb9>, x<sum17>
    smaddl x<sum17>, w<sa7>, w<sb10>, x<sum17>
    smaddl x<sum17>, w<sa6>, w<sb11>, x<sum17>
    smaddl x<sum17>, w<sa5>, w<sb12>, x<sum17>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m79] @slothy:writes=[m80]
    sub x<cross>, x<sum17>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    lsl x<scaled>, x<chunk>, #4
    orr x<joined>, x<nibble>, x<scaled>
    str x<joined>, [x0, #127] // @slothy:reads=[m78]

    // Column 18. Lane products E and O, then the scalar sum product S.
    smull v<eo18>.2d, v<a6>.2s, v<b3>.2s
    smlal2 v<eo18>.2d, v<a5>.4s, v<b3>.4s
    smlal v<eo18>.2d, v<a5>.2s, v<b4>.2s
    smlal2 v<eo18>.2d, v<a4>.4s, v<b4>.4s
    smlal v<eo18>.2d, v<a4>.2s, v<b5>.2s
    smlal2 v<eo18>.2d, v<a3>.4s, v<b5>.4s
    smlal v<eo18>.2d, v<a3>.2s, v<b6>.2s
    str q<eo18>, [sp, #144] // @slothy:reads=[m75] @slothy:writes=[m81]
    smull x<sum18>, w<sa12>, w<sb6>
    smaddl x<sum18>, w<sa11>, w<sb7>, x<sum18>
    smaddl x<sum18>, w<sa10>, w<sb8>, x<sum18>
    smaddl x<sum18>, w<sa9>, w<sb9>, x<sum18>
    smaddl x<sum18>, w<sa8>, w<sb10>, x<sum18>
    smaddl x<sum18>, w<sa7>, w<sb11>, x<sum18>
    smaddl x<sum18>, w<sa6>, w<sb12>, x<sum18>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m81] @slothy:writes=[m82]
    sub x<cross>, x<sum18>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<scaled>, x<cross>, #30
    add x<chunk>, x<even>, x<scaled>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #135] // @slothy:writes=[m83]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 19. Lane products E and O, then the scalar sum product S.
    smull v<eo19>.2d, v<a6>.2s, v<flip3>.2s
    smlal2 v<eo19>.2d, v<a5>.4s, v<flip4>.4s
    smlal v<eo19>.2d, v<a5>.2s, v<flip4>.2s
    smlal2 v<eo19>.2d, v<a4>.4s, v<flip5>.4s
    smlal v<eo19>.2d, v<a4>.2s, v<flip5>.2s
    smlal2 v<eo19>.2d, v<a3>.4s, v<flip6>.4s
    str q<eo19>, [sp, #160] // @slothy:reads=[m77] @slothy:writes=[m84]
    smull x<sum19>, w<sa12>, w<sb7>
    smaddl x<sum19>, w<sa11>, w<sb8>, x<sum19>
    smaddl x<sum19>, w<sa10>, w<sb9>, x<sum19>
    smaddl x<sum19>, w<sa9>, w<sb10>, x<sum19>
    smaddl x<sum19>, w<sa8>, w<sb11>, x<sum19>
    smaddl x<sum19>, w<sa7>, w<sb12>, x<sum19>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m84] @slothy:writes=[m85]
    sub x<cross>, x<sum19>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #142] // @slothy:reads=[m83]

    // Column 20. Lane products E and O, then the scalar sum product S.
    smull v<eo20>.2d, v<a6>.2s, v<b4>.2s
    smlal2 v<eo20>.2d, v<a5>.4s, v<b4>.4s
    smlal v<eo20>.2d, v<a5>.2s, v<b5>.2s
    smlal2 v<eo20>.2d, v<a4>.4s, v<b5>.4s
    smlal v<eo20>.2d, v<a4>.2s, v<b6>.2s
    str q<eo20>, [sp, #176] // @slothy:reads=[m80] @slothy:writes=[m86]
    smull x<sum20>, w<sa12>, w<sb8>
    smaddl x<sum20>, w<sa11>, w<sb9>, x<sum20>
    smaddl x<sum20>, w<sa10>, w<sb10>, x<sum20>
    smaddl x<sum20>, w<sa9>, w<sb11>, x<sum20>
    smaddl x<sum20>, w<sa8>, w<sb12>, x<sum20>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m86] @slothy:writes=[m87]
    sub x<cross>, x<sum20>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #150] // @slothy:writes=[m88]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 21. Lane products E and O, then the scalar sum product S.
    smull v<eo21>.2d, v<a6>.2s, v<flip4>.2s
    smlal2 v<eo21>.2d, v<a5>.4s, v<flip5>.4s
    smlal v<eo21>.2d, v<a5>.2s, v<flip5>.2s
    smlal2 v<eo21>.2d, v<a4>.4s, v<flip6>.4s
    str q<eo21>, [sp, #144] // @slothy:reads=[m82] @slothy:writes=[m89]
    smull x<sum21>, w<sa12>, w<sb9>
    smaddl x<sum21>, w<sa11>, w<sb10>, x<sum21>
    smaddl x<sum21>, w<sa10>, w<sb11>, x<sum21>
    smaddl x<sum21>, w<sa9>, w<sb12>, x<sum21>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m89] @slothy:writes=[m90]
    sub x<cross>, x<sum21>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #157] // @slothy:reads=[m88]

    // Column 22. Lane products E and O, then the scalar sum product S.
    smull v<eo22>.2d, v<a6>.2s, v<b5>.2s
    smlal2 v<eo22>.2d, v<a5>.4s, v<b5>.4s
    smlal v<eo22>.2d, v<a5>.2s, v<b6>.2s
    str q<eo22>, [sp, #160] // @slothy:reads=[m85] @slothy:writes=[m91]
    smull x<sum22>, w<sa12>, w<sb10>
    smaddl x<sum22>, w<sa11>, w<sb11>, x<sum22>
    smaddl x<sum22>, w<sa10>, w<sb12>, x<sum22>
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m91] @slothy:writes=[m92]
    sub x<cross>, x<sum22>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    str x<chunk>, [x0, #165] // @slothy:writes=[m93]
    ubfx x<nibble>, x<chunk>, #56, #4

    // Column 23. Lane products E and O, then the scalar sum product S.
    smull v<eo23>.2d, v<a6>.2s, v<flip5>.2s
    smlal2 v<eo23>.2d, v<a5>.4s, v<flip6>.4s
    str q<eo23>, [sp, #176] // @slothy:reads=[m87] @slothy:writes=[m94]
    smull x<sum23>, w<sa12>, w<sb11>
    smaddl x<sum23>, w<sa11>, w<sb12>, x<sum23>
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m94] @slothy:writes=[m95]
    sub x<cross>, x<sum23>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #172] // @slothy:reads=[m93]

    // Column 24. Lane products E and O, then the scalar sum product S.
    smull v<eo24>.2d, v<a6>.2s, v<b6>.2s
    str q<eo24>, [sp, #144] // @slothy:reads=[m90] @slothy:writes=[m96]
    smull x<sum24>, w<sa12>, w<sb12>
    ldp x<even>, x<odd>, [sp, #144] // @slothy:reads=[m96] @slothy:writes=[m97]
    sub x<cross>, x<sum24>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    str w<chunk>, [x0, #180]
    ubfx x<last>, x<chunk>, #32, #28
    orr x<last>, x<last>, x<incoming>, lsl #28
    str x<last>, [x0, #184]

    // Clear every temporary stack slot after its last load.
    stp xzr, xzr, [sp, #80] // @slothy:reads=[m10,m33,m37,m40,m45,m49,m55,m60,m67,m71]
    stp xzr, xzr, [sp, #96] // @slothy:reads=[m12,m41,m46,m50,m56,m61,m68]
    stp xzr, xzr, [sp, #112] // @slothy:reads=[m14,m51,m57,m62]
    stp xzr, xzr, [sp, #128] // @slothy:reads=[m15,m16,m63]
    stp xzr, xzr, [sp, #144] // @slothy:reads=[m97]
    stp xzr, xzr, [sp, #160] // @slothy:reads=[m92]
    stp xzr, xzr, [sp, #176] // @slothy:reads=[m95]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x28, [sp, #64]
    add sp, sp, #192
    ret
.size mul768, .-mul768

.section .rodata
.p2align 4
.Lfirst_left:
    .word 2, 4, 6, 8
.Lfirst_right:
    .word -32, -28, -26, -24
.Lmiddle_right:
    .word -6, -4, -2, 0
.Lmiddle_left:
    .word 26, 28, 30, 32
.section .note.GNU-stack,"",%progbits
