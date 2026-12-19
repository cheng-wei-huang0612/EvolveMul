// @id: mull_768bits__30
// @tags: karatsuba, signed-radix30, even-odd, neon, pair-sums, rounded-fields, manual-stack
// @parent: mull_768bits__28
// @note: Split selected shifts in the scalar packing and carry path.
//
// x0 = out[24], x1 = a[12], x2 = b[12]. Disjoint, little-endian, 8-byte aligned.
// With B = 2^30, each column contributes E + B*C + B^2*O.
// S = (Ae+Ao)*(Be+Bo) may wrap mod 2^64. C = S-E-O is signed and exact.
// |E|, |O| <= 13*2^58 and |C| <= 26*2^58. A pair sum fits signed 32 bits.
// Form L and H from terms 0..5 and 6..11 of the scalar projections.
// Z multiplies high-minus-low differences. For t in [0,6), M=L[t+6]+H[t].
// The first two output blocks are L[t] and L[t]+M-Z[t]. Delay both
// products involving term 12 until their actual columns. They extend
// M-Z[t+6]+H[t+6] and H[t+6], with H[11]=Z[11]=0. Finish with 12 times 12.
// Output bytes 48..95 hold Z inputs, 96..143 hold H inputs in row order
// 1,2,0 and 144..191 hold L inputs. Consume each before the final stores.
// All projection arithmetic wraps modulo 2^64. Stack [0,80) saves the ABI.
// Rotate 3 E/O stack slots and wipe each one after use.
// Split E and O at term six. L and H multiply the low and high parts.
// Z multiplies their high-minus-low differences. For t in [0,6), share
// M[t] = L[t+6]+H[t]. After the L[t] transfer, accumulate L[t]-Z[t]
// in place while M[t] is computed. Add M[t] last. For the next block,
// update M[t] to M[t]-Z[t+6] in parallel with the H[t+6] dot product.
// Add H[t+6] last and reuse that vector for the high block.
// Save D8-D15 separately in [128,192).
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
    stp d8, d9, [sp, #128]
    stp d10, d11, [sp, #144]
    stp d12, d13, [sp, #160]
    stp d14, d15, [sp, #176]
slothy_zone0_begin:
    // At offset s, URSHL rounds the unsigned low part by the preceding sign.
    // SSRA adds sign_extend(next << (34-s)) >> 2, the upper 30-bit field.
    // The first digit has no low part. A right shift by 33 discards it.
    ldr q<first_left>, .Lfirst_left
    ldr q<first_right>, .Lfirst_right

    // Group 0. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #12
    ushl v<major>.4s, v<words>.4s, v<first_left>.4s
    urshl v<a0>.4s, v<next>.4s, v<first_right>.4s
    ssra v<a0>.4s, v<major>.4s, #2
    ldr q<words>, [x2]
    ext v<next>.16b, v<words>.16b, v<words>.16b, #12
    ushl v<major>.4s, v<words>.4s, v<first_left>.4s
    urshl v<b0>.4s, v<next>.4s, v<first_right>.4s
    ssra v<b0>.4s, v<major>.4s, #2
    ext v<flip0>.16b, v<b0>.16b, v<b0>.16b, #8
    addp v<rows0>.4s, v<a0>.4s, v<b0>.4s
    ldr q<middle_right>, .Lmiddle_right
    ldr q<middle_left>, .Lmiddle_left

    // Group 1. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #13]
    ldr q<next>, [x1, #17]
    urshl v<a1>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<a1>.4s, v<minor>.4s, #2
    ldr q<words>, [x2, #13]
    ldr q<next>, [x2, #17]
    urshl v<b1>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<b1>.4s, v<minor>.4s, #2
    ext v<flip1>.16b, v<b1>.16b, v<b1>.16b, #8
    addp v<rows1>.4s, v<a1>.4s, v<b1>.4s
    stp q<rows0>, q<rows1>, [x0, #144] // @slothy:writes=[m0]

    // Group 2. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #28]
    ldr q<next>, [x1, #32]
    urshl v<a2>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<a2>.4s, v<minor>.4s, #2
    ldr q<words>, [x2, #28]
    ldr q<next>, [x2, #32]
    urshl v<b2>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<b2>.4s, v<minor>.4s, #2
    ext v<flip2>.16b, v<b2>.16b, v<b2>.16b, #8
    addp v<rows2>.4s, v<a2>.4s, v<b2>.4s
    str q<rows2>, [x0, #176] // @slothy:writes=[m1]

    // Group 3. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #43]
    ldr q<next>, [x1, #47]
    urshl v<a3>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<a3>.4s, v<minor>.4s, #2
    ldr q<words>, [x2, #43]
    ldr q<next>, [x2, #47]
    urshl v<b3>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<b3>.4s, v<minor>.4s, #2
    ext v<flip3>.16b, v<b3>.16b, v<b3>.16b, #8
    addp v<rows3>.4s, v<a3>.4s, v<b3>.4s
    str q<rows3>, [x0, #128] // @slothy:writes=[m2]
    sub v<diff>.4s, v<rows3>.4s, v<rows0>.4s
    str q<diff>, [x0, #48] // @slothy:writes=[m3]

    // Group 4. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #58]
    ldr q<next>, [x1, #62]
    urshl v<a4>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<a4>.4s, v<minor>.4s, #2
    ldr q<words>, [x2, #58]
    ldr q<next>, [x2, #62]
    urshl v<b4>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<b4>.4s, v<minor>.4s, #2
    ext v<flip4>.16b, v<b4>.16b, v<b4>.16b, #8
    addp v<rows4>.4s, v<a4>.4s, v<b4>.4s
    sub v<diff>.4s, v<rows4>.4s, v<rows1>.4s
    str q<diff>, [x0, #64] // @slothy:writes=[m4]

    // Group 5. Sums are [Ae+Ao, Ae+Ao, Be+Bo, Be+Bo], consecutive pairs.
    ldr q<words>, [x1, #73]
    ldr q<next>, [x1, #77]
    urshl v<a5>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<a5>.4s, v<minor>.4s, #2
    ldr q<words>, [x2, #73]
    ldr q<next>, [x2, #77]
    urshl v<b5>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<minor>.4s, v<next>.4s, v<middle_left>.4s
    ssra v<b5>.4s, v<minor>.4s, #2
    ext v<flip5>.16b, v<b5>.16b, v<b5>.16b, #8
    addp v<rows5>.4s, v<a5>.4s, v<b5>.4s
    stp q<rows4>, q<rows5>, [x0, #96] // @slothy:writes=[m5]
    sub v<diff>.4s, v<rows5>.4s, v<rows2>.4s
    str q<diff>, [x0, #80] // @slothy:writes=[m6]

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

    // Each B column contributes six products. Fan them into L and M.
    ldp w<la0>, w<la1>, [x0, #144] // @slothy:reads=[m0] @slothy:writes=[m7]
    ldp w<la2>, w<la3>, [x0, #160] // @slothy:reads=[m0] @slothy:writes=[m8]
    ldp w<la4>, w<la5>, [x0, #176] // @slothy:reads=[m1] @slothy:writes=[m9]
    ldp w<lb0>, w<lb1>, [x0, #152] // @slothy:reads=[m0] @slothy:writes=[m10]
    smull x<low0>, w<la0>, w<lb0>
    smull x<low1>, w<la1>, w<lb0>
    smull x<low2>, w<la2>, w<lb0>
    smull x<low3>, w<la3>, w<lb0>
    smull x<low4>, w<la4>, w<lb0>
    smull x<low5>, w<la5>, w<lb0>
    // Column 0. Join the projected coefficient and the E/O pair.
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    str q<eo0>, [sp, #80] // @slothy:writes=[m11]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m11] @slothy:writes=[m12]
    sub x<cross>, x<low0>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    str x<chunk>, [x0, #0] // @slothy:writes=[m13]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<low1>, w<la0>, w<lb1>, x<low1>
    smaddl x<low2>, w<la1>, w<lb1>, x<low2>
    smaddl x<low3>, w<la2>, w<lb1>, x<low3>
    smaddl x<low4>, w<la3>, w<lb1>, x<low4>
    smaddl x<low5>, w<la4>, w<lb1>, x<low5>
    smull x<shared0>, w<la5>, w<lb1>
    // Column 1. Join the projected coefficient and the E/O pair.
    smull2 v<eo1>.2d, v<a0>.4s, v<flip0>.4s
    smlal v<eo1>.2d, v<a0>.2s, v<flip0>.2s
    str q<eo1>, [sp, #96] // @slothy:writes=[m14]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m14] @slothy:writes=[m15]
    sub x<cross>, x<low1>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #7] // @slothy:reads=[m13]
    ldp w<lb2>, w<lb3>, [x0, #168] // @slothy:reads=[m0] @slothy:writes=[m16]
    smaddl x<low2>, w<la0>, w<lb2>, x<low2>
    smaddl x<low3>, w<la1>, w<lb2>, x<low3>
    smaddl x<low4>, w<la2>, w<lb2>, x<low4>
    smaddl x<low5>, w<la3>, w<lb2>, x<low5>
    smaddl x<shared0>, w<la4>, w<lb2>, x<shared0>
    smull x<shared1>, w<la5>, w<lb2>
    // Column 2. Join the projected coefficient and the E/O pair.
    smull v<eo2>.2d, v<a1>.2s, v<b0>.2s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    str q<eo2>, [sp, #112] // @slothy:writes=[m17]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m17] @slothy:writes=[m18]
    sub x<cross>, x<low2>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    str x<chunk>, [x0, #15] // @slothy:writes=[m19]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<low3>, w<la0>, w<lb3>, x<low3>
    smaddl x<low4>, w<la1>, w<lb3>, x<low4>
    smaddl x<low5>, w<la2>, w<lb3>, x<low5>
    smaddl x<shared0>, w<la3>, w<lb3>, x<shared0>
    smaddl x<shared1>, w<la4>, w<lb3>, x<shared1>
    smull x<shared2>, w<la5>, w<lb3>
    // Column 3. Join the projected coefficient and the E/O pair.
    smull2 v<eo3>.2d, v<a1>.4s, v<flip0>.4s
    smlal v<eo3>.2d, v<a1>.2s, v<flip0>.2s
    smlal2 v<eo3>.2d, v<a0>.4s, v<flip1>.4s
    smlal v<eo3>.2d, v<a0>.2s, v<flip1>.2s
    str q<eo3>, [sp, #80] // @slothy:reads=[m12] @slothy:writes=[m20]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m20] @slothy:writes=[m21]
    sub x<cross>, x<low3>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    asr x<part172>, x<middle>, #30
    add x<incoming>, x<odd>, x<part172>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #22] // @slothy:reads=[m19]
    ldp w<lb4>, w<lb5>, [x0, #184] // @slothy:reads=[m1] @slothy:writes=[m22]
    smaddl x<low4>, w<la0>, w<lb4>, x<low4>
    smaddl x<low5>, w<la1>, w<lb4>, x<low5>
    smaddl x<shared0>, w<la2>, w<lb4>, x<shared0>
    smaddl x<shared1>, w<la3>, w<lb4>, x<shared1>
    smaddl x<shared2>, w<la4>, w<lb4>, x<shared2>
    smull x<shared3>, w<la5>, w<lb4>
    // Column 4. Join the projected coefficient and the E/O pair.
    smull v<eo4>.2d, v<a2>.2s, v<b0>.2s
    smlal2 v<eo4>.2d, v<a1>.4s, v<b0>.4s
    smlal v<eo4>.2d, v<a1>.2s, v<b1>.2s
    smlal2 v<eo4>.2d, v<a0>.4s, v<b1>.4s
    smlal v<eo4>.2d, v<a0>.2s, v<b2>.2s
    str q<eo4>, [sp, #96] // @slothy:reads=[m15] @slothy:writes=[m23]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m23] @slothy:writes=[m24]
    sub x<cross>, x<low4>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<part192>, x<cross>, #30
    add x<chunk>, x<even>, x<part192>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #30] // @slothy:writes=[m25]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<low5>, w<la0>, w<lb5>, x<low5>
    smaddl x<shared0>, w<la1>, w<lb5>, x<shared0>
    smaddl x<shared1>, w<la2>, w<lb5>, x<shared1>
    smaddl x<shared2>, w<la3>, w<lb5>, x<shared2>
    smaddl x<shared3>, w<la4>, w<lb5>, x<shared3>
    smull x<shared4>, w<la5>, w<lb5>
    // Column 5. Join the projected coefficient and the E/O pair.
    smull2 v<eo5>.2d, v<a2>.4s, v<flip0>.4s
    smlal v<eo5>.2d, v<a2>.2s, v<flip0>.2s
    smlal2 v<eo5>.2d, v<a1>.4s, v<flip1>.4s
    smlal v<eo5>.2d, v<a1>.2s, v<flip1>.2s
    smlal2 v<eo5>.2d, v<a0>.4s, v<flip2>.4s
    smlal v<eo5>.2d, v<a0>.2s, v<flip2>.2s
    str q<eo5>, [sp, #112] // @slothy:reads=[m18] @slothy:writes=[m26]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m26] @slothy:writes=[m27]
    sub x<cross>, x<low5>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<part216>, x<cross>, #30
    add x<chunk>, x<even>, x<part216>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #37] // @slothy:reads=[m25]

    // Finish H[0..5] by B columns. Retire its high A rows as Z enters.
    ldp w<ha0>, w<ha1>, [x0, #128] // @slothy:reads=[m2] @slothy:writes=[m28]
    ldp w<ha2>, w<ha3>, [x0, #96] // @slothy:reads=[m5] @slothy:writes=[m29]
    ldp w<ha4>, w<ha5>, [x0, #112] // @slothy:reads=[m5] @slothy:writes=[m30]
    ldp w<hb0>, w<hb1>, [x0, #136] // @slothy:reads=[m2] @slothy:writes=[m31]
    smaddl x<shared0>, w<ha0>, w<hb0>, x<shared0>
    smaddl x<shared1>, w<ha1>, w<hb0>, x<shared1>
    smaddl x<shared2>, w<ha2>, w<hb0>, x<shared2>
    smaddl x<shared3>, w<ha3>, w<hb0>, x<shared3>
    smaddl x<shared4>, w<ha4>, w<hb0>, x<shared4>
    smull x<shared5>, w<ha5>, w<hb0>
    smaddl x<shared1>, w<ha0>, w<hb1>, x<shared1>
    smaddl x<shared2>, w<ha1>, w<hb1>, x<shared2>
    smaddl x<shared3>, w<ha2>, w<hb1>, x<shared3>
    smaddl x<shared4>, w<ha3>, w<hb1>, x<shared4>
    smaddl x<shared5>, w<ha4>, w<hb1>, x<shared5>
    ldp w<hb2>, w<hb3>, [x0, #104] // @slothy:reads=[m5] @slothy:writes=[m32]
    smaddl x<shared2>, w<ha0>, w<hb2>, x<shared2>
    smaddl x<shared3>, w<ha1>, w<hb2>, x<shared3>
    smaddl x<shared4>, w<ha2>, w<hb2>, x<shared4>
    smaddl x<shared5>, w<ha3>, w<hb2>, x<shared5>
    smaddl x<shared3>, w<ha0>, w<hb3>, x<shared3>
    smaddl x<shared4>, w<ha1>, w<hb3>, x<shared4>
    smaddl x<shared5>, w<ha2>, w<hb3>, x<shared5>
    ldp w<hb4>, w<hb5>, [x0, #120] // @slothy:reads=[m5] @slothy:writes=[m33]
    smaddl x<shared4>, w<ha0>, w<hb4>, x<shared4>
    smaddl x<shared5>, w<ha1>, w<hb4>, x<shared5>
    smaddl x<shared5>, w<ha0>, w<hb5>, x<shared5>
    ldp w<dza0>, w<dza1>, [x0, #48] // @slothy:reads=[m3] @slothy:writes=[m34]
    ldp w<dza2>, w<dza3>, [x0, #64] // @slothy:reads=[m4] @slothy:writes=[m35]
    ldp w<dza4>, w<dza5>, [x0, #80] // @slothy:reads=[m6] @slothy:writes=[m36]
    ldp w<dzb0>, w<dzb1>, [x0, #56] // @slothy:reads=[m3] @slothy:writes=[m37]
    smsubl x<low0>, w<dza0>, w<dzb0>, x<low0>
    smsubl x<low1>, w<dza1>, w<dzb0>, x<low1>
    smsubl x<low2>, w<dza2>, w<dzb0>, x<low2>
    smsubl x<low3>, w<dza3>, w<dzb0>, x<low3>
    smsubl x<low4>, w<dza4>, w<dzb0>, x<low4>
    smsubl x<low5>, w<dza5>, w<dzb0>, x<low5>
    add x<left0>, x<low0>, x<shared0>
    // Column 6. Join the projected coefficient and the E/O pair.
    smull v<vm0>.2d, v<a3>.2s, v<b3>.2s
    smlal2 v<vm0>.2d, v<a2>.4s, v<b0>.4s
    smlal v<vm0>.2d, v<a2>.2s, v<b1>.2s
    smlal2 v<vm0>.2d, v<a1>.4s, v<b1>.4s
    smlal v<vm0>.2d, v<a1>.2s, v<b2>.2s
    smlal2 v<vm0>.2d, v<a0>.4s, v<b2>.4s
    sub v<za0>.4s, v<a3>.4s, v<a0>.4s
    sub v<zb0>.4s, v<b3>.4s, v<b0>.4s
    ext v<flipz0>.16b, v<zb0>.16b, v<zb0>.16b, #8
    smlsl v<eo0>.2d, v<za0>.2s, v<zb0>.2s
    add v<eo6>.2d, v<eo0>.2d, v<vm0>.2d
    str q<eo6>, [sp, #80] // @slothy:reads=[m21] @slothy:writes=[m38]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m38] @slothy:writes=[m39]
    sub x<cross>, x<left0>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #45] // @slothy:reads=[m34] @slothy:writes=[m40]
    ubfx x<nibble>, x<chunk>, #56, #4
    smsubl x<low1>, w<dza0>, w<dzb1>, x<low1>
    smsubl x<low2>, w<dza1>, w<dzb1>, x<low2>
    smsubl x<low3>, w<dza2>, w<dzb1>, x<low3>
    smsubl x<low4>, w<dza3>, w<dzb1>, x<low4>
    smsubl x<low5>, w<dza4>, w<dzb1>, x<low5>
    smsubl x<shared0>, w<dza5>, w<dzb1>, x<shared0>
    add x<left1>, x<low1>, x<shared1>
    // Column 7. Join the projected coefficient and the E/O pair.
    smull2 v<vm1>.2d, v<a3>.4s, v<flip3>.4s
    smlal v<vm1>.2d, v<a3>.2s, v<flip3>.2s
    smlal2 v<vm1>.2d, v<a2>.4s, v<flip1>.4s
    smlal v<vm1>.2d, v<a2>.2s, v<flip1>.2s
    smlal2 v<vm1>.2d, v<a1>.4s, v<flip2>.4s
    smlal v<vm1>.2d, v<a1>.2s, v<flip2>.2s
    smlsl2 v<eo1>.2d, v<za0>.4s, v<flipz0>.4s
    smlsl v<eo1>.2d, v<za0>.2s, v<flipz0>.2s
    add v<eo7>.2d, v<eo1>.2d, v<vm1>.2d
    str q<eo7>, [sp, #96] // @slothy:reads=[m24] @slothy:writes=[m41]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m41] @slothy:writes=[m42]
    sub x<cross>, x<left1>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #52] // @slothy:reads=[m34,m37,m40]
    ldp w<dzb2>, w<dzb3>, [x0, #72] // @slothy:reads=[m4] @slothy:writes=[m43]
    smsubl x<low2>, w<dza0>, w<dzb2>, x<low2>
    smsubl x<low3>, w<dza1>, w<dzb2>, x<low3>
    smsubl x<low4>, w<dza2>, w<dzb2>, x<low4>
    smsubl x<low5>, w<dza3>, w<dzb2>, x<low5>
    smsubl x<shared0>, w<dza4>, w<dzb2>, x<shared0>
    smsubl x<shared1>, w<dza5>, w<dzb2>, x<shared1>
    add x<left2>, x<low2>, x<shared2>
    // Column 8. Join the projected coefficient and the E/O pair.
    smull v<vm2>.2d, v<a4>.2s, v<b3>.2s
    smlal2 v<vm2>.2d, v<a3>.4s, v<b3>.4s
    smlal v<vm2>.2d, v<a3>.2s, v<b4>.2s
    smlal2 v<vm2>.2d, v<a2>.4s, v<b1>.4s
    smlal v<vm2>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<vm2>.2d, v<a1>.4s, v<b2>.4s
    sub v<za1>.4s, v<a4>.4s, v<a1>.4s
    sub v<zb1>.4s, v<b4>.4s, v<b1>.4s
    ext v<flipz1>.16b, v<zb1>.16b, v<zb1>.16b, #8
    smlsl v<eo2>.2d, v<za1>.2s, v<zb0>.2s
    smlsl2 v<eo2>.2d, v<za0>.4s, v<zb0>.4s
    smlsl v<eo2>.2d, v<za0>.2s, v<zb1>.2s
    add v<eo8>.2d, v<eo2>.2d, v<vm2>.2d
    str q<eo8>, [sp, #112] // @slothy:reads=[m27] @slothy:writes=[m44]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m44] @slothy:writes=[m45]
    sub x<cross>, x<left2>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #60] // @slothy:reads=[m35,m37] @slothy:writes=[m46]
    ubfx x<nibble>, x<chunk>, #56, #4
    smsubl x<low3>, w<dza0>, w<dzb3>, x<low3>
    smsubl x<low4>, w<dza1>, w<dzb3>, x<low4>
    smsubl x<low5>, w<dza2>, w<dzb3>, x<low5>
    smsubl x<shared0>, w<dza3>, w<dzb3>, x<shared0>
    smsubl x<shared1>, w<dza4>, w<dzb3>, x<shared1>
    smsubl x<shared2>, w<dza5>, w<dzb3>, x<shared2>
    add x<left3>, x<low3>, x<shared3>
    // Column 9. Join the projected coefficient and the E/O pair.
    smull2 v<vm3>.2d, v<a4>.4s, v<flip3>.4s
    smlal v<vm3>.2d, v<a4>.2s, v<flip3>.2s
    smlal2 v<vm3>.2d, v<a3>.4s, v<flip4>.4s
    smlal v<vm3>.2d, v<a3>.2s, v<flip4>.2s
    smlal2 v<vm3>.2d, v<a2>.4s, v<flip2>.4s
    smlal v<vm3>.2d, v<a2>.2s, v<flip2>.2s
    smlsl2 v<eo3>.2d, v<za1>.4s, v<flipz0>.4s
    smlsl v<eo3>.2d, v<za1>.2s, v<flipz0>.2s
    smlsl2 v<eo3>.2d, v<za0>.4s, v<flipz1>.4s
    smlsl v<eo3>.2d, v<za0>.2s, v<flipz1>.2s
    add v<eo9>.2d, v<eo3>.2d, v<vm3>.2d
    str q<eo9>, [sp, #80] // @slothy:reads=[m39] @slothy:writes=[m47]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m47] @slothy:writes=[m48]
    sub x<cross>, x<left3>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #67] // @slothy:reads=[m35,m43,m46]
    ldp w<dzb4>, w<dzb5>, [x0, #88] // @slothy:reads=[m6] @slothy:writes=[m49]
    smsubl x<low4>, w<dza0>, w<dzb4>, x<low4>
    smsubl x<low5>, w<dza1>, w<dzb4>, x<low5>
    smsubl x<shared0>, w<dza2>, w<dzb4>, x<shared0>
    smsubl x<shared1>, w<dza3>, w<dzb4>, x<shared1>
    smsubl x<shared2>, w<dza4>, w<dzb4>, x<shared2>
    smsubl x<shared3>, w<dza5>, w<dzb4>, x<shared3>
    add x<left4>, x<low4>, x<shared4>
    // Column 10. Join the projected coefficient and the E/O pair.
    smull v<vm4>.2d, v<a5>.2s, v<b3>.2s
    smlal2 v<vm4>.2d, v<a4>.4s, v<b3>.4s
    smlal v<vm4>.2d, v<a4>.2s, v<b4>.2s
    smlal2 v<vm4>.2d, v<a3>.4s, v<b4>.4s
    smlal v<vm4>.2d, v<a3>.2s, v<b5>.2s
    smlal2 v<vm4>.2d, v<a2>.4s, v<b2>.4s
    sub v<za2>.4s, v<a5>.4s, v<a2>.4s
    sub v<zb2>.4s, v<b5>.4s, v<b2>.4s
    ext v<flipz2>.16b, v<zb2>.16b, v<zb2>.16b, #8
    smlsl v<eo4>.2d, v<za2>.2s, v<zb0>.2s
    smlsl2 v<eo4>.2d, v<za1>.4s, v<zb0>.4s
    smlsl v<eo4>.2d, v<za1>.2s, v<zb1>.2s
    smlsl2 v<eo4>.2d, v<za0>.4s, v<zb1>.4s
    smlsl v<eo4>.2d, v<za0>.2s, v<zb2>.2s
    add v<eo10>.2d, v<eo4>.2d, v<vm4>.2d
    str q<eo10>, [sp, #96] // @slothy:reads=[m42] @slothy:writes=[m50]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m50] @slothy:writes=[m51]
    sub x<cross>, x<left4>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #75] // @slothy:reads=[m36,m43] @slothy:writes=[m52]
    ubfx x<nibble>, x<chunk>, #56, #4
    smsubl x<low5>, w<dza0>, w<dzb5>, x<low5>
    smsubl x<shared0>, w<dza1>, w<dzb5>, x<shared0>
    smsubl x<shared1>, w<dza2>, w<dzb5>, x<shared1>
    smsubl x<shared2>, w<dza3>, w<dzb5>, x<shared2>
    smsubl x<shared3>, w<dza4>, w<dzb5>, x<shared3>
    smsubl x<shared4>, w<dza5>, w<dzb5>, x<shared4>
    add x<left5>, x<low5>, x<shared5>
    // Column 11. Join the projected coefficient and the E/O pair.
    smull2 v<vm5>.2d, v<a5>.4s, v<flip3>.4s
    smlal v<vm5>.2d, v<a5>.2s, v<flip3>.2s
    smlal2 v<vm5>.2d, v<a4>.4s, v<flip4>.4s
    smlal v<vm5>.2d, v<a4>.2s, v<flip4>.2s
    smlal2 v<vm5>.2d, v<a3>.4s, v<flip5>.4s
    smlal v<vm5>.2d, v<a3>.2s, v<flip5>.2s
    smlsl2 v<eo5>.2d, v<za2>.4s, v<flipz0>.4s
    smlsl v<eo5>.2d, v<za2>.2s, v<flipz0>.2s
    smlsl2 v<eo5>.2d, v<za1>.4s, v<flipz1>.4s
    smlsl v<eo5>.2d, v<za1>.2s, v<flipz1>.2s
    smlsl2 v<eo5>.2d, v<za0>.4s, v<flipz2>.4s
    smlsl v<eo5>.2d, v<za0>.2s, v<flipz2>.2s
    add v<eo11>.2d, v<eo5>.2d, v<vm5>.2d
    str q<eo11>, [sp, #112] // @slothy:reads=[m45] @slothy:writes=[m53]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m53] @slothy:writes=[m54]
    sub x<cross>, x<left5>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<part435>, x<cross>, #30
    add x<chunk>, x<even>, x<part435>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #82] // @slothy:reads=[m36,m49,m52]

    // Add the fringe terms to M-Z. H[6..10] survives for the last block.
    addp v<tail_rows>.4s, v<a6>.4s, v<b6>.4s
    umov w<da12>, v<tail_rows>.s[0]
    umov w<db12>, v<tail_rows>.s[2]
    ldp w<la0>, w<la1>, [x0, #144] // @slothy:reads=[m0] @slothy:writes=[m55]
    ldp w<lb0>, w<lb1>, [x0, #152] // @slothy:reads=[m0] @slothy:writes=[m56]
    smaddl x<shared0>, w<la0>, w<db12>, x<shared0>
    smaddl x<shared0>, w<da12>, w<lb0>, x<shared0>
    ldr w<ha1>, [x0, #132] // @slothy:reads=[m2] @slothy:writes=[m57]
    ldr w<hb1>, [x0, #140] // @slothy:reads=[m2] @slothy:writes=[m58]
    ldp w<ha2>, w<ha3>, [x0, #96] // @slothy:reads=[m5] @slothy:writes=[m59]
    ldp w<hb2>, w<hb3>, [x0, #104] // @slothy:reads=[m5] @slothy:writes=[m60]
    ldp w<ha4>, w<ha5>, [x0, #112] // @slothy:reads=[m5] @slothy:writes=[m61]
    ldp w<hb4>, w<hb5>, [x0, #120] // @slothy:reads=[m5] @slothy:writes=[m62]
    smull x<high0>, w<ha1>, w<hb5>
    smaddl x<high0>, w<ha2>, w<hb4>, x<high0>
    smaddl x<high0>, w<ha3>, w<hb3>, x<high0>
    smaddl x<high0>, w<ha4>, w<hb2>, x<high0>
    smaddl x<high0>, w<ha5>, w<hb1>, x<high0>
    add x<right0>, x<shared0>, x<high0>
    // Column 12. Join the projected coefficient and the E/O pair.
    smull v<vh0>.2d, v<a6>.2s, v<b3>.2s
    smlal2 v<vh0>.2d, v<a5>.4s, v<b3>.4s
    smlal v<vh0>.2d, v<a5>.2s, v<b4>.2s
    smlal2 v<vh0>.2d, v<a4>.4s, v<b4>.4s
    smlal v<vh0>.2d, v<a4>.2s, v<b5>.2s
    smlal2 v<vh0>.2d, v<a3>.4s, v<b5>.4s
    smlal v<vh0>.2d, v<a3>.2s, v<b6>.2s
    smlsl v<vm0>.2d, v<a6>.2s, v<zb0>.2s
    smlsl2 v<vm0>.2d, v<za2>.4s, v<zb0>.4s
    smlsl v<vm0>.2d, v<za2>.2s, v<zb1>.2s
    smlsl2 v<vm0>.2d, v<za1>.4s, v<zb1>.4s
    smlsl v<vm0>.2d, v<za1>.2s, v<zb2>.2s
    smlsl2 v<vm0>.2d, v<za0>.4s, v<zb2>.4s
    smlsl v<vm0>.2d, v<za0>.2s, v<b6>.2s
    add v<eo12>.2d, v<vh0>.2d, v<vm0>.2d
    str q<eo12>, [sp, #80] // @slothy:reads=[m48] @slothy:writes=[m63]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m63] @slothy:writes=[m64]
    sub x<cross>, x<right0>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<part481>, x<cross>, #30
    add x<chunk>, x<even>, x<part481>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #90] // @slothy:reads=[m29,m49,m59] @slothy:writes=[m65]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<shared1>, w<la1>, w<db12>, x<shared1>
    smaddl x<shared1>, w<da12>, w<lb1>, x<shared1>
    smull x<high1>, w<ha2>, w<hb5>
    smaddl x<high1>, w<ha3>, w<hb4>, x<high1>
    smaddl x<high1>, w<ha4>, w<hb3>, x<high1>
    smaddl x<high1>, w<ha5>, w<hb2>, x<high1>
    add x<right1>, x<shared1>, x<high1>
    // Column 13. Join the projected coefficient and the E/O pair.
    smull v<vh1>.2d, v<a6>.2s, v<flip3>.2s
    smlal2 v<vh1>.2d, v<a5>.4s, v<flip4>.4s
    smlal v<vh1>.2d, v<a5>.2s, v<flip4>.2s
    smlal2 v<vh1>.2d, v<a4>.4s, v<flip5>.4s
    smlal v<vh1>.2d, v<a4>.2s, v<flip5>.2s
    smlal2 v<vh1>.2d, v<a3>.4s, v<flip6>.4s
    smlsl v<vm1>.2d, v<a6>.2s, v<flipz0>.2s
    smlsl2 v<vm1>.2d, v<za2>.4s, v<flipz1>.4s
    smlsl v<vm1>.2d, v<za2>.2s, v<flipz1>.2s
    smlsl2 v<vm1>.2d, v<za1>.4s, v<flipz2>.4s
    smlsl v<vm1>.2d, v<za1>.2s, v<flipz2>.2s
    smlsl2 v<vm1>.2d, v<za0>.4s, v<flip6>.4s
    add v<eo13>.2d, v<vh1>.2d, v<vm1>.2d
    str q<eo13>, [sp, #96] // @slothy:reads=[m51] @slothy:writes=[m66]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m66] @slothy:writes=[m67]
    sub x<cross>, x<right1>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #97] // @slothy:reads=[m29,m32,m59,m60,m65]
    ldp w<la2>, w<la3>, [x0, #160] // @slothy:reads=[m0] @slothy:writes=[m68]
    ldp w<lb2>, w<lb3>, [x0, #168] // @slothy:reads=[m0] @slothy:writes=[m69]
    smaddl x<shared2>, w<la2>, w<db12>, x<shared2>
    smaddl x<shared2>, w<da12>, w<lb2>, x<shared2>
    smull x<high2>, w<ha3>, w<hb5>
    smaddl x<high2>, w<ha4>, w<hb4>, x<high2>
    smaddl x<high2>, w<ha5>, w<hb3>, x<high2>
    add x<right2>, x<shared2>, x<high2>
    // Column 14. Join the projected coefficient and the E/O pair.
    smull v<vh2>.2d, v<a6>.2s, v<b4>.2s
    smlal2 v<vh2>.2d, v<a5>.4s, v<b4>.4s
    smlal v<vh2>.2d, v<a5>.2s, v<b5>.2s
    smlal2 v<vh2>.2d, v<a4>.4s, v<b5>.4s
    smlal v<vh2>.2d, v<a4>.2s, v<b6>.2s
    smlsl v<vm2>.2d, v<a6>.2s, v<zb1>.2s
    smlsl2 v<vm2>.2d, v<za2>.4s, v<zb1>.4s
    smlsl v<vm2>.2d, v<za2>.2s, v<zb2>.2s
    smlsl2 v<vm2>.2d, v<za1>.4s, v<zb2>.4s
    smlsl v<vm2>.2d, v<za1>.2s, v<b6>.2s
    add v<eo14>.2d, v<vh2>.2d, v<vm2>.2d
    str q<eo14>, [sp, #112] // @slothy:reads=[m54] @slothy:writes=[m70]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m70] @slothy:writes=[m71]
    sub x<cross>, x<right2>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #105] // @slothy:reads=[m30,m32,m60,m61] @slothy:writes=[m72]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<shared3>, w<la3>, w<db12>, x<shared3>
    smaddl x<shared3>, w<da12>, w<lb3>, x<shared3>
    smull x<high3>, w<ha4>, w<hb5>
    smaddl x<high3>, w<ha5>, w<hb4>, x<high3>
    add x<right3>, x<shared3>, x<high3>
    // Column 15. Join the projected coefficient and the E/O pair.
    smull v<vh3>.2d, v<a6>.2s, v<flip4>.2s
    smlal2 v<vh3>.2d, v<a5>.4s, v<flip5>.4s
    smlal v<vh3>.2d, v<a5>.2s, v<flip5>.2s
    smlal2 v<vh3>.2d, v<a4>.4s, v<flip6>.4s
    smlsl v<vm3>.2d, v<a6>.2s, v<flipz1>.2s
    smlsl2 v<vm3>.2d, v<za2>.4s, v<flipz2>.4s
    smlsl v<vm3>.2d, v<za2>.2s, v<flipz2>.2s
    smlsl2 v<vm3>.2d, v<za1>.4s, v<flip6>.4s
    add v<eo15>.2d, v<vh3>.2d, v<vm3>.2d
    str q<eo15>, [sp, #80] // @slothy:reads=[m64] @slothy:writes=[m73]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m73] @slothy:writes=[m74]
    sub x<cross>, x<right3>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #112] // @slothy:reads=[m30,m61,m72]
    ldp w<la4>, w<la5>, [x0, #176] // @slothy:reads=[m1] @slothy:writes=[m75]
    ldp w<lb4>, w<lb5>, [x0, #184] // @slothy:reads=[m1] @slothy:writes=[m76]
    smaddl x<shared4>, w<la4>, w<db12>, x<shared4>
    smaddl x<shared4>, w<da12>, w<lb4>, x<shared4>
    smull x<high4>, w<ha5>, w<hb5>
    add x<right4>, x<shared4>, x<high4>
    // Column 16. Join the projected coefficient and the E/O pair.
    smull v<vh4>.2d, v<a6>.2s, v<b5>.2s
    smlal2 v<vh4>.2d, v<a5>.4s, v<b5>.4s
    smlal v<vh4>.2d, v<a5>.2s, v<b6>.2s
    smlsl v<vm4>.2d, v<a6>.2s, v<zb2>.2s
    smlsl2 v<vm4>.2d, v<za2>.4s, v<zb2>.4s
    smlsl v<vm4>.2d, v<za2>.2s, v<b6>.2s
    add v<eo16>.2d, v<vh4>.2d, v<vm4>.2d
    str q<eo16>, [sp, #96] // @slothy:reads=[m67] @slothy:writes=[m77]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m77] @slothy:writes=[m78]
    sub x<cross>, x<right4>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<part595>, x<cross>, #30
    add x<chunk>, x<even>, x<part595>
    asr x<quotient>, x<even>, #30
    add x<middle>, x<cross>, x<quotient>
    asr x<quotient>, x<middle>, #30
    add x<incoming>, x<odd>, x<quotient>
    str x<chunk>, [x0, #120] // @slothy:reads=[m33,m62] @slothy:writes=[m79]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<shared5>, w<la5>, w<db12>, x<shared5>
    smaddl x<shared5>, w<da12>, w<lb5>, x<shared5>
    ldr w<ha0>, [x0, #128] // @slothy:reads=[m2] @slothy:writes=[m80]
    ldr w<hb0>, [x0, #136] // @slothy:reads=[m2] @slothy:writes=[m81]
    // Column 17. Join the projected coefficient and the E/O pair.
    smull v<vh5>.2d, v<a6>.2s, v<flip5>.2s
    smlal2 v<vh5>.2d, v<a5>.4s, v<flip6>.4s
    smlsl v<vm5>.2d, v<a6>.2s, v<flipz2>.2s
    smlsl2 v<vm5>.2d, v<za2>.4s, v<flip6>.4s
    add v<eo17>.2d, v<vh5>.2d, v<vm5>.2d
    str q<eo17>, [sp, #112] // @slothy:reads=[m71] @slothy:writes=[m82]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m82] @slothy:writes=[m83]
    sub x<cross>, x<shared5>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #127] // @slothy:reads=[m28,m57,m79,m80]

    // The remaining fringe uses two MACs per output and one last product.
    smaddl x<high0>, w<ha0>, w<db12>, x<high0>
    smaddl x<high0>, w<da12>, w<hb0>, x<high0>
    // Column 18. Join the projected coefficient and the E/O pair.
    str q<vh0>, [sp, #80] // @slothy:reads=[m74] @slothy:writes=[m84]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m84] @slothy:writes=[m85]
    sub x<cross>, x<high0>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<part629>, x<even>, #30
    add x<middle>, x<cross>, x<part629>
    asr x<part630>, x<middle>, #30
    add x<incoming>, x<odd>, x<part630>
    str x<chunk>, [x0, #135] // @slothy:reads=[m28,m31,m57,m58,m81] @slothy:writes=[m86]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<high1>, w<ha1>, w<db12>, x<high1>
    smaddl x<high1>, w<da12>, w<hb1>, x<high1>
    // Column 19. Join the projected coefficient and the E/O pair.
    str q<vh1>, [sp, #96] // @slothy:reads=[m78] @slothy:writes=[m87]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m87] @slothy:writes=[m88]
    sub x<cross>, x<high1>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    asr x<part641>, x<even>, #30
    add x<middle>, x<cross>, x<part641>
    asr x<part642>, x<middle>, #30
    add x<incoming>, x<odd>, x<part642>
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #142] // @slothy:reads=[m7,m31,m55,m58,m86]
    smaddl x<high2>, w<ha2>, w<db12>, x<high2>
    smaddl x<high2>, w<da12>, w<hb2>, x<high2>
    // Column 20. Join the projected coefficient and the E/O pair.
    str q<vh2>, [sp, #112] // @slothy:reads=[m83] @slothy:writes=[m89]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m89] @slothy:writes=[m90]
    sub x<cross>, x<high2>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    str x<chunk>, [x0, #150] // @slothy:reads=[m7,m10,m55,m56] @slothy:writes=[m91]
    ubfx x<nibble>, x<chunk>, #56, #4
    smaddl x<high3>, w<ha3>, w<db12>, x<high3>
    smaddl x<high3>, w<da12>, w<hb3>, x<high3>
    // Column 21. Join the projected coefficient and the E/O pair.
    str q<vh3>, [sp, #80] // @slothy:reads=[m85] @slothy:writes=[m92]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m92] @slothy:writes=[m93]
    sub x<cross>, x<high3>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #157] // @slothy:reads=[m8,m10,m56,m68,m91]
    smaddl x<high4>, w<ha4>, w<db12>, x<high4>
    smaddl x<high4>, w<da12>, w<hb4>, x<high4>
    // Column 22. Join the projected coefficient and the E/O pair.
    str q<vh4>, [sp, #96] // @slothy:reads=[m88] @slothy:writes=[m94]
    ldp x<even>, x<odd>, [sp, #96] // @slothy:reads=[m94] @slothy:writes=[m95]
    sub x<cross>, x<high4>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    str x<chunk>, [x0, #165] // @slothy:reads=[m8,m16,m68,m69] @slothy:writes=[m96]
    ubfx x<nibble>, x<chunk>, #56, #4
    smull x<high5>, w<ha5>, w<db12>
    smaddl x<high5>, w<da12>, w<hb5>, x<high5>
    // Column 23. Join the projected coefficient and the E/O pair.
    str q<vh5>, [sp, #112] // @slothy:reads=[m90] @slothy:writes=[m97]
    ldp x<even>, x<odd>, [sp, #112] // @slothy:reads=[m97] @slothy:writes=[m98]
    sub x<cross>, x<high5>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    add x<chunk>, x<even>, x<cross>, lsl #30
    add x<middle>, x<cross>, x<even>, asr #30
    add x<incoming>, x<odd>, x<middle>, asr #30
    orr x<joined>, x<nibble>, x<chunk>, lsl #4
    str x<joined>, [x0, #172] // @slothy:reads=[m9,m16,m69,m75,m96]
    smull x<highest>, w<da12>, w<db12>
    // Column 24. Join the projected coefficient and the E/O pair.
    smull v<eo24>.2d, v<a6>.2s, v<b6>.2s
    str q<eo24>, [sp, #80] // @slothy:reads=[m93] @slothy:writes=[m99]
    ldp x<even>, x<odd>, [sp, #80] // @slothy:reads=[m99] @slothy:writes=[m100]
    sub x<cross>, x<highest>, x<even>
    sub x<cross>, x<cross>, x<odd>
    add x<even>, x<even>, x<incoming>
    lsl x<part700>, x<cross>, #30
    add x<chunk>, x<even>, x<part700>
    add x<middle>, x<cross>, x<even>, asr #30
    asr x<part702>, x<middle>, #30
    add x<incoming>, x<odd>, x<part702>
    str w<chunk>, [x0, #180] // @slothy:reads=[m9,m75]
    ubfx x<last>, x<chunk>, #32, #28
    orr x<last>, x<last>, x<incoming>, lsl #28
    str x<last>, [x0, #184] // @slothy:reads=[m22,m76]

    // Clear the transfer slots.
    stp xzr, xzr, [sp, #80] // @slothy:reads=[m100]
    stp xzr, xzr, [sp, #96] // @slothy:reads=[m95]
    stp xzr, xzr, [sp, #112] // @slothy:reads=[m98]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x28, [sp, #64]
    ldp d8, d9, [sp, #128]
    ldp d10, d11, [sp, #144]
    ldp d12, d13, [sp, #160]
    ldp d14, d15, [sp, #176]
    add sp, sp, #192
    ret
.size mul768, .-mul768

.section .rodata
.p2align 4
.Lfirst_left:
    .word 2, 4, 6, 8
.Lfirst_right:
    .word -33, -30, -28, -26
.Lmiddle_right:
    .word -16, -14, -12, -10
.Lmiddle_left:
    .word 18, 20, 22, 24
.section .note.GNU-stack,"",%progbits
