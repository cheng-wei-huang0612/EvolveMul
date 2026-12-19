// @id: mull_768bits__27
// @tags: karatsuba, signed-radix30, even-odd, neon, manual-stack, column-order
// @parent:
// @note: Write one complete parity convolution column at a time, before scheduling.
//
// x0 = out[24], x1 = a[12], x2 = b[12]. Unsigned little-endian limbs.
// The three buffers are disjoint and eight-byte aligned.
//
// Let B = 2^30. Split a into 26 signed digits and group them in pairs.
// Write a = Ae(B^2) + B*Ao(B^2), with the same convention for b.
// NEON accumulates (E, O) = (Ae*Be, Ao*Bo) in two signed 64-bit lanes.
// A scalar dot product D = (Ae - Ao)*(Be - Bo) gives the cross term E + O - D.
// Column k emits digits 2k and 2k+1. The even input includes O[k-1] and carry.
//
// Stack layout in bytes from sp
//    16..63   temporary b differences, with db[j] at 4*j for j = 5..12
//    64..143  saved x19..x28
//   144..159  one vector of four signed digits, read back as two word pairs
//   160..207  three independent (E, O) transfer slots, indexed by k mod 3
// The memory tags protect overlapping accesses, including the packed output.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    sub sp, sp, #208
    stp x19, x20, [sp, #64]
    stp x21, x22, [sp, #80]
    stp x23, x24, [sp, #96]
    stp x25, x26, [sp, #112]
    stp x27, x28, [sp, #128]
slothy_zone0_begin:
    // 1. Decode the two operands and form da[i] and db[i].
    // Each 32-bit window holds a signed 30-bit field above two low bits.
    // SRSHR adds the preceding sign bit. Corrections cancel between digits.
    // Pair vector a0 holds (ae[0], ao[0], ae[1], ao[1]), and so on.
    // Swapping the two pairs in each b vector aligns odd columns.

    // Shift counts for the first four digits.
    ldr q<first_left>, .Lfirst_left
    ldr q<first_right>, .Lfirst_right

    // a digits 0..3
    ldr q<words>, [x1]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #12
    ushl v<main_bits>.4s, v<words>.4s, v<first_left>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<first_right>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<a0>.4s, v<windows>.4s, #2
    str q<a0>, [sp, #144] // @slothy:writes=[m0]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m0] @slothy:writes=[m1]
    sub w<da0>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m0] @slothy:writes=[m2]
    sub w<da1>, w<even_digit>, w<odd_digit>

    // b digits 0..3
    ldr q<words>, [x2]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #12
    ushl v<main_bits>.4s, v<words>.4s, v<first_left>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<first_right>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<b0>.4s, v<windows>.4s, #2
    ext v<b_swap0>.16b, v<b0>.16b, v<b0>.16b, #8
    str q<b0>, [sp, #144] // @slothy:reads=[m1,m2] @slothy:writes=[m3]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m3] @slothy:writes=[m4]
    sub w<db0>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m3] @slothy:writes=[m5]
    sub w<db1>, w<even_digit>, w<odd_digit>

    // Shift counts for the remaining full vectors.
    ldr q<middle_right>, .Lmiddle_right
    ldr q<middle_left>, .Lmiddle_left

    // a digits 4..7
    ldr q<words>, [x1, #14]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<a1>.4s, v<windows>.4s, #2
    str q<a1>, [sp, #144] // @slothy:reads=[m4,m5] @slothy:writes=[m6]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m6] @slothy:writes=[m7]
    sub w<da2>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m6] @slothy:writes=[m8]
    sub w<da3>, w<even_digit>, w<odd_digit>

    // b digits 4..7
    ldr q<words>, [x2, #14]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<b1>.4s, v<windows>.4s, #2
    ext v<b_swap1>.16b, v<b1>.16b, v<b1>.16b, #8
    str q<b1>, [sp, #144] // @slothy:reads=[m7,m8] @slothy:writes=[m9]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m9] @slothy:writes=[m10]
    sub w<db2>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m9] @slothy:writes=[m11]
    sub w<db3>, w<even_digit>, w<odd_digit>

    // a digits 8..11
    ldr q<words>, [x1, #29]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<a2>.4s, v<windows>.4s, #2
    str q<a2>, [sp, #144] // @slothy:reads=[m10,m11] @slothy:writes=[m12]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m12] @slothy:writes=[m13]
    sub w<da4>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m12] @slothy:writes=[m14]
    sub w<da5>, w<even_digit>, w<odd_digit>

    // b digits 8..11
    ldr q<words>, [x2, #29]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<b2>.4s, v<windows>.4s, #2
    ext v<b_swap2>.16b, v<b2>.16b, v<b2>.16b, #8
    str q<b2>, [sp, #144] // @slothy:reads=[m13,m14] @slothy:writes=[m15]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m15] @slothy:writes=[m16]
    sub w<db4>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m15] @slothy:writes=[m17]
    sub w<db5>, w<even_digit>, w<odd_digit>
    str w<db5>, [sp, #20] // @slothy:writes=[m18]

    // a digits 12..15
    ldr q<words>, [x1, #44]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<a3>.4s, v<windows>.4s, #2
    str q<a3>, [sp, #144] // @slothy:reads=[m16,m17] @slothy:writes=[m19]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m19] @slothy:writes=[m20]
    sub w<da6>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m19] @slothy:writes=[m21]
    sub w<da7>, w<even_digit>, w<odd_digit>

    // b digits 12..15
    ldr q<words>, [x2, #44]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<b3>.4s, v<windows>.4s, #2
    ext v<b_swap3>.16b, v<b3>.16b, v<b3>.16b, #8
    str q<b3>, [sp, #144] // @slothy:reads=[m20,m21] @slothy:writes=[m22]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m22] @slothy:writes=[m23]
    sub w<db6>, w<even_digit>, w<odd_digit>
    str w<db6>, [sp, #24] // @slothy:writes=[m24]
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m22] @slothy:writes=[m25]
    sub w<db7>, w<even_digit>, w<odd_digit>
    str w<db7>, [sp, #28] // @slothy:writes=[m26]

    // a digits 16..19
    ldr q<words>, [x1, #59]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<a4>.4s, v<windows>.4s, #2
    str q<a4>, [sp, #144] // @slothy:reads=[m23,m25] @slothy:writes=[m27]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m27] @slothy:writes=[m28]
    sub w<da8>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m27] @slothy:writes=[m29]
    sub w<da9>, w<even_digit>, w<odd_digit>

    // b digits 16..19
    ldr q<words>, [x2, #59]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<b4>.4s, v<windows>.4s, #2
    ext v<b_swap4>.16b, v<b4>.16b, v<b4>.16b, #8
    str q<b4>, [sp, #144] // @slothy:reads=[m28,m29] @slothy:writes=[m30]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m30] @slothy:writes=[m31]
    sub w<db8>, w<even_digit>, w<odd_digit>
    str w<db8>, [sp, #32] // @slothy:writes=[m32]
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m30] @slothy:writes=[m33]
    sub w<db9>, w<even_digit>, w<odd_digit>
    str w<db9>, [sp, #36] // @slothy:writes=[m34]

    // a digits 20..23
    ldr q<words>, [x1, #74]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<a5>.4s, v<windows>.4s, #2
    str q<a5>, [sp, #144] // @slothy:reads=[m31,m33] @slothy:writes=[m35]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m35] @slothy:writes=[m36]
    sub w<da10>, w<even_digit>, w<odd_digit>
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m35] @slothy:writes=[m37]
    sub w<da11>, w<even_digit>, w<odd_digit>

    // b digits 20..23
    ldr q<words>, [x2, #74]
    ext v<adjacent>.16b, v<words>.16b, v<words>.16b, #4
    ushl v<main_bits>.4s, v<words>.4s, v<middle_right>.4s
    ushl v<extra_bits>.4s, v<adjacent>.4s, v<middle_left>.4s
    orr v<windows>.16b, v<main_bits>.16b, v<extra_bits>.16b
    srshr v<b5>.4s, v<windows>.4s, #2
    ext v<b_swap5>.16b, v<b5>.16b, v<b5>.16b, #8
    str q<b5>, [sp, #144] // @slothy:reads=[m36,m37] @slothy:writes=[m38]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m38] @slothy:writes=[m39]
    sub w<db10>, w<even_digit>, w<odd_digit>
    str w<db10>, [sp, #40] // @slothy:writes=[m40]
    ldp w<even_digit>, w<odd_digit>, [sp, #152] // @slothy:reads=[m38] @slothy:writes=[m41]
    sub w<db11>, w<even_digit>, w<odd_digit>
    str w<db11>, [sp, #44] // @slothy:writes=[m42]

    // a digits 24..25
    // Read exactly the final eight bytes. Digit 25 has only 18 value bits.
    ldr x<tail>, [x1, #88]
    lsr x<tail_fields>, x<tail>, #12
    bfxil x<tail_fields>, x<tail_fields>, #2, #32
    fmov d<windows>, x<tail_fields>
    srshr v<a6>.4s, v<windows>.4s, #2
    str q<a6>, [sp, #144] // @slothy:reads=[m39,m41] @slothy:writes=[m43]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m43] @slothy:writes=[m44]
    sub w<da12>, w<even_digit>, w<odd_digit>

    // b digits 24..25
    // Read exactly the final eight bytes. Digit 25 has only 18 value bits.
    ldr x<tail>, [x2, #88]
    lsr x<tail_fields>, x<tail>, #12
    bfxil x<tail_fields>, x<tail_fields>, #2, #32
    fmov d<windows>, x<tail_fields>
    srshr v<b6>.4s, v<windows>.4s, #2
    ext v<b_swap6>.16b, v<b6>.16b, v<b6>.16b, #8
    str q<b6>, [sp, #144] // @slothy:reads=[m43,m44] @slothy:writes=[m45]
    ldp w<even_digit>, w<odd_digit>, [sp, #144] // @slothy:reads=[m45] @slothy:writes=[m46]
    sub w<db12>, w<even_digit>, w<odd_digit>
    str w<db12>, [sp, #48] // @slothy:writes=[m47]
    stp xzr, xzr, [sp, #144] // @slothy:reads=[m45,m46]

    // 2. Multiply by columns and normalize immediately in base B.
    // Each digit has magnitude at most 2^29. D can wrap modulo 2^64.
    // The reconstructed sums fit signed 64 bits since 26*2^58 + 2^33 < 2^63.
    // Save the low 60 bits of two columns as 15 bytes. The second store
    // combines the final four bits of the first column with the next 60 bits.
    // Once low a differences die, keep more b differences in registers.

    // Column 0 writes digits 0 and 1.
    // E[0] and O[0] in parallel, with i + j = 0.
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    str q<eo0>, [sp, #160] // @slothy:writes=[m48]
    // D[0] = sum of da[i] * db[j].
    smull x<diff0>, w<da0>, w<db0>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m48] @slothy:writes=[m49]
    sub x<cross>, x<odd>, x<diff0>
    add x<cross>, x<cross>, x<even>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #0] // @slothy:writes=[m50]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 1 writes digits 2 and 3.
    // E[1] and O[1] in parallel, with i + j = 1.
    smull2 v<eo1>.2d, v<a0>.4s, v<b_swap0>.4s
    smlal v<eo1>.2d, v<a0>.2s, v<b_swap0>.2s
    str q<eo1>, [sp, #176] // @slothy:writes=[m51]
    // D[1] = sum of da[i] * db[j].
    smull x<diff1>, w<da1>, w<db0>
    smaddl x<diff1>, w<da0>, w<db1>, x<diff1>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m51] @slothy:writes=[m52]
    sub x<cross>, x<odd>, x<diff1>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #7] // @slothy:reads=[m50]

    // Column 2 writes digits 4 and 5.
    // E[2] and O[2] in parallel, with i + j = 2.
    smull v<eo2>.2d, v<a1>.2s, v<b0>.2s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    str q<eo2>, [sp, #192] // @slothy:writes=[m53]
    // D[2] = sum of da[i] * db[j].
    smull x<diff2>, w<da2>, w<db0>
    smaddl x<diff2>, w<da1>, w<db1>, x<diff2>
    smaddl x<diff2>, w<da0>, w<db2>, x<diff2>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m53] @slothy:writes=[m54]
    sub x<cross>, x<odd>, x<diff2>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #15] // @slothy:writes=[m55]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 3 writes digits 6 and 7.
    // E[3] and O[3] in parallel, with i + j = 3.
    smull2 v<eo3>.2d, v<a1>.4s, v<b_swap0>.4s
    smlal v<eo3>.2d, v<a1>.2s, v<b_swap0>.2s
    smlal2 v<eo3>.2d, v<a0>.4s, v<b_swap1>.4s
    smlal v<eo3>.2d, v<a0>.2s, v<b_swap1>.2s
    str q<eo3>, [sp, #160] // @slothy:reads=[m49] @slothy:writes=[m56]
    // D[3] = sum of da[i] * db[j].
    smull x<diff3>, w<da3>, w<db0>
    smaddl x<diff3>, w<da2>, w<db1>, x<diff3>
    smaddl x<diff3>, w<da1>, w<db2>, x<diff3>
    smaddl x<diff3>, w<da0>, w<db3>, x<diff3>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m56] @slothy:writes=[m57]
    sub x<cross>, x<odd>, x<diff3>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #22] // @slothy:reads=[m55]

    // Column 4 writes digits 8 and 9.
    // E[4] and O[4] in parallel, with i + j = 4.
    smull v<eo4>.2d, v<a2>.2s, v<b0>.2s
    smlal2 v<eo4>.2d, v<a1>.4s, v<b0>.4s
    smlal v<eo4>.2d, v<a1>.2s, v<b1>.2s
    smlal2 v<eo4>.2d, v<a0>.4s, v<b1>.4s
    smlal v<eo4>.2d, v<a0>.2s, v<b2>.2s
    str q<eo4>, [sp, #176] // @slothy:reads=[m52] @slothy:writes=[m58]
    // D[4] = sum of da[i] * db[j].
    smull x<diff4>, w<da4>, w<db0>
    smaddl x<diff4>, w<da3>, w<db1>, x<diff4>
    smaddl x<diff4>, w<da2>, w<db2>, x<diff4>
    smaddl x<diff4>, w<da1>, w<db3>, x<diff4>
    smaddl x<diff4>, w<da0>, w<db4>, x<diff4>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m58] @slothy:writes=[m59]
    sub x<cross>, x<odd>, x<diff4>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #30] // @slothy:writes=[m60]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 5 writes digits 10 and 11.
    // E[5] and O[5] in parallel, with i + j = 5.
    smull2 v<eo5>.2d, v<a2>.4s, v<b_swap0>.4s
    smlal v<eo5>.2d, v<a2>.2s, v<b_swap0>.2s
    smlal2 v<eo5>.2d, v<a1>.4s, v<b_swap1>.4s
    smlal v<eo5>.2d, v<a1>.2s, v<b_swap1>.2s
    smlal2 v<eo5>.2d, v<a0>.4s, v<b_swap2>.4s
    smlal v<eo5>.2d, v<a0>.2s, v<b_swap2>.2s
    str q<eo5>, [sp, #192] // @slothy:reads=[m54] @slothy:writes=[m61]
    // D[5] = sum of da[i] * db[j].
    smull x<diff5>, w<da5>, w<db0>
    smaddl x<diff5>, w<da4>, w<db1>, x<diff5>
    smaddl x<diff5>, w<da3>, w<db2>, x<diff5>
    smaddl x<diff5>, w<da2>, w<db3>, x<diff5>
    smaddl x<diff5>, w<da1>, w<db4>, x<diff5>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m62]
    smaddl x<diff5>, w<da0>, w<db5>, x<diff5>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m61] @slothy:writes=[m63]
    sub x<cross>, x<odd>, x<diff5>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #37] // @slothy:reads=[m60]

    // Column 6 writes digits 12 and 13.
    // E[6] and O[6] in parallel, with i + j = 6.
    smull v<eo6>.2d, v<a3>.2s, v<b0>.2s
    smlal2 v<eo6>.2d, v<a2>.4s, v<b0>.4s
    smlal v<eo6>.2d, v<a2>.2s, v<b1>.2s
    smlal2 v<eo6>.2d, v<a1>.4s, v<b1>.4s
    smlal v<eo6>.2d, v<a1>.2s, v<b2>.2s
    smlal2 v<eo6>.2d, v<a0>.4s, v<b2>.4s
    smlal v<eo6>.2d, v<a0>.2s, v<b3>.2s
    str q<eo6>, [sp, #160] // @slothy:reads=[m57] @slothy:writes=[m64]
    // D[6] = sum of da[i] * db[j].
    smull x<diff6>, w<da6>, w<db0>
    smaddl x<diff6>, w<da5>, w<db1>, x<diff6>
    smaddl x<diff6>, w<da4>, w<db2>, x<diff6>
    smaddl x<diff6>, w<da3>, w<db3>, x<diff6>
    smaddl x<diff6>, w<da2>, w<db4>, x<diff6>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m65]
    smaddl x<diff6>, w<da1>, w<db5>, x<diff6>
    ldr w<db6>, [sp, #24] // @slothy:reads=[m24] @slothy:writes=[m66]
    smaddl x<diff6>, w<da0>, w<db6>, x<diff6>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m64] @slothy:writes=[m67]
    sub x<cross>, x<odd>, x<diff6>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #45] // @slothy:writes=[m68]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 7 writes digits 14 and 15.
    // E[7] and O[7] in parallel, with i + j = 7.
    smull2 v<eo7>.2d, v<a3>.4s, v<b_swap0>.4s
    smlal v<eo7>.2d, v<a3>.2s, v<b_swap0>.2s
    smlal2 v<eo7>.2d, v<a2>.4s, v<b_swap1>.4s
    smlal v<eo7>.2d, v<a2>.2s, v<b_swap1>.2s
    smlal2 v<eo7>.2d, v<a1>.4s, v<b_swap2>.4s
    smlal v<eo7>.2d, v<a1>.2s, v<b_swap2>.2s
    smlal2 v<eo7>.2d, v<a0>.4s, v<b_swap3>.4s
    smlal v<eo7>.2d, v<a0>.2s, v<b_swap3>.2s
    str q<eo7>, [sp, #176] // @slothy:reads=[m59] @slothy:writes=[m69]
    // D[7] = sum of da[i] * db[j].
    smull x<diff7>, w<da7>, w<db0>
    smaddl x<diff7>, w<da6>, w<db1>, x<diff7>
    smaddl x<diff7>, w<da5>, w<db2>, x<diff7>
    smaddl x<diff7>, w<da4>, w<db3>, x<diff7>
    smaddl x<diff7>, w<da3>, w<db4>, x<diff7>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m70]
    smaddl x<diff7>, w<da2>, w<db5>, x<diff7>
    ldp w<db6>, w<db7>, [sp, #24] // @slothy:reads=[m24,m26] @slothy:writes=[m71]
    smaddl x<diff7>, w<da1>, w<db6>, x<diff7>
    smaddl x<diff7>, w<da0>, w<db7>, x<diff7>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m69] @slothy:writes=[m72]
    sub x<cross>, x<odd>, x<diff7>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #52] // @slothy:reads=[m68]

    // Column 8 writes digits 16 and 17.
    // E[8] and O[8] in parallel, with i + j = 8.
    smull v<eo8>.2d, v<a4>.2s, v<b0>.2s
    smlal2 v<eo8>.2d, v<a3>.4s, v<b0>.4s
    smlal v<eo8>.2d, v<a3>.2s, v<b1>.2s
    smlal2 v<eo8>.2d, v<a2>.4s, v<b1>.4s
    smlal v<eo8>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<eo8>.2d, v<a1>.4s, v<b2>.4s
    smlal v<eo8>.2d, v<a1>.2s, v<b3>.2s
    smlal2 v<eo8>.2d, v<a0>.4s, v<b3>.4s
    smlal v<eo8>.2d, v<a0>.2s, v<b4>.2s
    str q<eo8>, [sp, #192] // @slothy:reads=[m63] @slothy:writes=[m73]
    // D[8] = sum of da[i] * db[j].
    smull x<diff8>, w<da8>, w<db0>
    smaddl x<diff8>, w<da7>, w<db1>, x<diff8>
    smaddl x<diff8>, w<da6>, w<db2>, x<diff8>
    smaddl x<diff8>, w<da5>, w<db3>, x<diff8>
    smaddl x<diff8>, w<da4>, w<db4>, x<diff8>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m74]
    smaddl x<diff8>, w<da3>, w<db5>, x<diff8>
    ldp w<db6>, w<db7>, [sp, #24] // @slothy:reads=[m24,m26] @slothy:writes=[m75]
    smaddl x<diff8>, w<da2>, w<db6>, x<diff8>
    smaddl x<diff8>, w<da1>, w<db7>, x<diff8>
    ldr w<db8>, [sp, #32] // @slothy:reads=[m32] @slothy:writes=[m76]
    smaddl x<diff8>, w<da0>, w<db8>, x<diff8>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m73] @slothy:writes=[m77]
    sub x<cross>, x<odd>, x<diff8>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #60] // @slothy:writes=[m78]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 9 writes digits 18 and 19.
    // E[9] and O[9] in parallel, with i + j = 9.
    smull2 v<eo9>.2d, v<a4>.4s, v<b_swap0>.4s
    smlal v<eo9>.2d, v<a4>.2s, v<b_swap0>.2s
    smlal2 v<eo9>.2d, v<a3>.4s, v<b_swap1>.4s
    smlal v<eo9>.2d, v<a3>.2s, v<b_swap1>.2s
    smlal2 v<eo9>.2d, v<a2>.4s, v<b_swap2>.4s
    smlal v<eo9>.2d, v<a2>.2s, v<b_swap2>.2s
    smlal2 v<eo9>.2d, v<a1>.4s, v<b_swap3>.4s
    smlal v<eo9>.2d, v<a1>.2s, v<b_swap3>.2s
    smlal2 v<eo9>.2d, v<a0>.4s, v<b_swap4>.4s
    smlal v<eo9>.2d, v<a0>.2s, v<b_swap4>.2s
    str q<eo9>, [sp, #160] // @slothy:reads=[m67] @slothy:writes=[m79]
    // D[9] = sum of da[i] * db[j].
    smull x<diff9>, w<da9>, w<db0>
    smaddl x<diff9>, w<da8>, w<db1>, x<diff9>
    smaddl x<diff9>, w<da7>, w<db2>, x<diff9>
    smaddl x<diff9>, w<da6>, w<db3>, x<diff9>
    smaddl x<diff9>, w<da5>, w<db4>, x<diff9>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m80]
    smaddl x<diff9>, w<da4>, w<db5>, x<diff9>
    ldp w<db6>, w<db7>, [sp, #24] // @slothy:reads=[m24,m26] @slothy:writes=[m81]
    smaddl x<diff9>, w<da3>, w<db6>, x<diff9>
    smaddl x<diff9>, w<da2>, w<db7>, x<diff9>
    ldp w<db8>, w<db9>, [sp, #32] // @slothy:reads=[m32,m34] @slothy:writes=[m82]
    smaddl x<diff9>, w<da1>, w<db8>, x<diff9>
    smaddl x<diff9>, w<da0>, w<db9>, x<diff9>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m79] @slothy:writes=[m83]
    sub x<cross>, x<odd>, x<diff9>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #67] // @slothy:reads=[m78]

    // Column 10 writes digits 20 and 21.
    // E[10] and O[10] in parallel, with i + j = 10.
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
    str q<eo10>, [sp, #176] // @slothy:reads=[m72] @slothy:writes=[m84]
    // D[10] = sum of da[i] * db[j].
    smull x<diff10>, w<da10>, w<db0>
    smaddl x<diff10>, w<da9>, w<db1>, x<diff10>
    smaddl x<diff10>, w<da8>, w<db2>, x<diff10>
    smaddl x<diff10>, w<da7>, w<db3>, x<diff10>
    smaddl x<diff10>, w<da6>, w<db4>, x<diff10>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m85]
    smaddl x<diff10>, w<da5>, w<db5>, x<diff10>
    ldp w<db6>, w<db7>, [sp, #24] // @slothy:reads=[m24,m26] @slothy:writes=[m86]
    smaddl x<diff10>, w<da4>, w<db6>, x<diff10>
    smaddl x<diff10>, w<da3>, w<db7>, x<diff10>
    ldp w<db8>, w<db9>, [sp, #32] // @slothy:reads=[m32,m34] @slothy:writes=[m87]
    smaddl x<diff10>, w<da2>, w<db8>, x<diff10>
    smaddl x<diff10>, w<da1>, w<db9>, x<diff10>
    ldr w<db10>, [sp, #40] // @slothy:reads=[m40] @slothy:writes=[m88]
    smaddl x<diff10>, w<da0>, w<db10>, x<diff10>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m84] @slothy:writes=[m89]
    sub x<cross>, x<odd>, x<diff10>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #75] // @slothy:writes=[m90]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 11 writes digits 22 and 23.
    // E[11] and O[11] in parallel, with i + j = 11.
    smull2 v<eo11>.2d, v<a5>.4s, v<b_swap0>.4s
    smlal v<eo11>.2d, v<a5>.2s, v<b_swap0>.2s
    smlal2 v<eo11>.2d, v<a4>.4s, v<b_swap1>.4s
    smlal v<eo11>.2d, v<a4>.2s, v<b_swap1>.2s
    smlal2 v<eo11>.2d, v<a3>.4s, v<b_swap2>.4s
    smlal v<eo11>.2d, v<a3>.2s, v<b_swap2>.2s
    smlal2 v<eo11>.2d, v<a2>.4s, v<b_swap3>.4s
    smlal v<eo11>.2d, v<a2>.2s, v<b_swap3>.2s
    smlal2 v<eo11>.2d, v<a1>.4s, v<b_swap4>.4s
    smlal v<eo11>.2d, v<a1>.2s, v<b_swap4>.2s
    smlal2 v<eo11>.2d, v<a0>.4s, v<b_swap5>.4s
    smlal v<eo11>.2d, v<a0>.2s, v<b_swap5>.2s
    str q<eo11>, [sp, #192] // @slothy:reads=[m77] @slothy:writes=[m91]
    // D[11] = sum of da[i] * db[j].
    smull x<diff11>, w<da11>, w<db0>
    smaddl x<diff11>, w<da10>, w<db1>, x<diff11>
    smaddl x<diff11>, w<da9>, w<db2>, x<diff11>
    smaddl x<diff11>, w<da8>, w<db3>, x<diff11>
    smaddl x<diff11>, w<da7>, w<db4>, x<diff11>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m92]
    smaddl x<diff11>, w<da6>, w<db5>, x<diff11>
    ldp w<db6>, w<db7>, [sp, #24] // @slothy:reads=[m24,m26] @slothy:writes=[m93]
    smaddl x<diff11>, w<da5>, w<db6>, x<diff11>
    smaddl x<diff11>, w<da4>, w<db7>, x<diff11>
    ldp w<db8>, w<db9>, [sp, #32] // @slothy:reads=[m32,m34] @slothy:writes=[m94]
    smaddl x<diff11>, w<da3>, w<db8>, x<diff11>
    smaddl x<diff11>, w<da2>, w<db9>, x<diff11>
    ldp w<db10>, w<db11>, [sp, #40] // @slothy:reads=[m40,m42] @slothy:writes=[m95]
    smaddl x<diff11>, w<da1>, w<db10>, x<diff11>
    smaddl x<diff11>, w<da0>, w<db11>, x<diff11>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m91] @slothy:writes=[m96]
    sub x<cross>, x<odd>, x<diff11>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #82] // @slothy:reads=[m90]

    // Column 12 writes digits 24 and 25.
    // E[12] and O[12] in parallel, with i + j = 12.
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
    str q<eo12>, [sp, #160] // @slothy:reads=[m83] @slothy:writes=[m97]
    // D[12] = sum of da[i] * db[j].
    smull x<diff12>, w<da12>, w<db0>
    smaddl x<diff12>, w<da11>, w<db1>, x<diff12>
    smaddl x<diff12>, w<da10>, w<db2>, x<diff12>
    smaddl x<diff12>, w<da9>, w<db3>, x<diff12>
    smaddl x<diff12>, w<da8>, w<db4>, x<diff12>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m98]
    smaddl x<diff12>, w<da7>, w<db5>, x<diff12>
    ldp w<db6>, w<db7>, [sp, #24] // @slothy:reads=[m24,m26] @slothy:writes=[m99]
    smaddl x<diff12>, w<da6>, w<db6>, x<diff12>
    smaddl x<diff12>, w<da5>, w<db7>, x<diff12>
    ldp w<db8>, w<db9>, [sp, #32] // @slothy:reads=[m32,m34] @slothy:writes=[m100]
    smaddl x<diff12>, w<da4>, w<db8>, x<diff12>
    smaddl x<diff12>, w<da3>, w<db9>, x<diff12>
    ldp w<db10>, w<db11>, [sp, #40] // @slothy:reads=[m40,m42] @slothy:writes=[m101]
    smaddl x<diff12>, w<da2>, w<db10>, x<diff12>
    smaddl x<diff12>, w<da1>, w<db11>, x<diff12>
    ldr w<db12>, [sp, #48] // @slothy:reads=[m47] @slothy:writes=[m102]
    smaddl x<diff12>, w<da0>, w<db12>, x<diff12>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m97] @slothy:writes=[m103]
    sub x<cross>, x<odd>, x<diff12>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #90] // @slothy:writes=[m104]
    ubfx x<shared_nibble>, x<packed>, #56, #4
    // Keep these differences for all remaining columns.
    ldr w<db10>, [sp, #40] // @slothy:reads=[m40] @slothy:writes=[m105]
    ldr w<db11>, [sp, #44] // @slothy:reads=[m42] @slothy:writes=[m106]
    ldr w<db12>, [sp, #48] // @slothy:reads=[m47] @slothy:writes=[m107]

    // Column 13 writes digits 26 and 27.
    // E[13] and O[13] in parallel, with i + j = 13.
    smull v<eo13>.2d, v<a6>.2s, v<b_swap0>.2s
    smlal2 v<eo13>.2d, v<a5>.4s, v<b_swap1>.4s
    smlal v<eo13>.2d, v<a5>.2s, v<b_swap1>.2s
    smlal2 v<eo13>.2d, v<a4>.4s, v<b_swap2>.4s
    smlal v<eo13>.2d, v<a4>.2s, v<b_swap2>.2s
    smlal2 v<eo13>.2d, v<a3>.4s, v<b_swap3>.4s
    smlal v<eo13>.2d, v<a3>.2s, v<b_swap3>.2s
    smlal2 v<eo13>.2d, v<a2>.4s, v<b_swap4>.4s
    smlal v<eo13>.2d, v<a2>.2s, v<b_swap4>.2s
    smlal2 v<eo13>.2d, v<a1>.4s, v<b_swap5>.4s
    smlal v<eo13>.2d, v<a1>.2s, v<b_swap5>.2s
    smlal2 v<eo13>.2d, v<a0>.4s, v<b_swap6>.4s
    str q<eo13>, [sp, #176] // @slothy:reads=[m89] @slothy:writes=[m108]
    // D[13] = sum of da[i] * db[j].
    smull x<diff13>, w<da12>, w<db1>
    smaddl x<diff13>, w<da11>, w<db2>, x<diff13>
    smaddl x<diff13>, w<da10>, w<db3>, x<diff13>
    smaddl x<diff13>, w<da9>, w<db4>, x<diff13>
    ldp w<db5>, w<db6>, [sp, #20] // @slothy:reads=[m18,m24] @slothy:writes=[m109]
    smaddl x<diff13>, w<da8>, w<db5>, x<diff13>
    smaddl x<diff13>, w<da7>, w<db6>, x<diff13>
    ldp w<db7>, w<db8>, [sp, #28] // @slothy:reads=[m26,m32] @slothy:writes=[m110]
    smaddl x<diff13>, w<da6>, w<db7>, x<diff13>
    smaddl x<diff13>, w<da5>, w<db8>, x<diff13>
    ldr w<db9>, [sp, #36] // @slothy:reads=[m34] @slothy:writes=[m111]
    smaddl x<diff13>, w<da4>, w<db9>, x<diff13>
    smaddl x<diff13>, w<da3>, w<db10>, x<diff13>
    smaddl x<diff13>, w<da2>, w<db11>, x<diff13>
    smaddl x<diff13>, w<da1>, w<db12>, x<diff13>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m108] @slothy:writes=[m112]
    sub x<cross>, x<odd>, x<diff13>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #97] // @slothy:reads=[m104]
    // Keep these differences for all remaining columns.
    ldr w<db9>, [sp, #36] // @slothy:reads=[m34] @slothy:writes=[m113]

    // Column 14 writes digits 28 and 29.
    // E[14] and O[14] in parallel, with i + j = 14.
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
    str q<eo14>, [sp, #192] // @slothy:reads=[m96] @slothy:writes=[m114]
    // D[14] = sum of da[i] * db[j].
    smull x<diff14>, w<da12>, w<db2>
    smaddl x<diff14>, w<da11>, w<db3>, x<diff14>
    smaddl x<diff14>, w<da10>, w<db4>, x<diff14>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m115]
    smaddl x<diff14>, w<da9>, w<db5>, x<diff14>
    ldp w<db6>, w<db7>, [sp, #24] // @slothy:reads=[m24,m26] @slothy:writes=[m116]
    smaddl x<diff14>, w<da8>, w<db6>, x<diff14>
    smaddl x<diff14>, w<da7>, w<db7>, x<diff14>
    ldr w<db8>, [sp, #32] // @slothy:reads=[m32] @slothy:writes=[m117]
    smaddl x<diff14>, w<da6>, w<db8>, x<diff14>
    smaddl x<diff14>, w<da5>, w<db9>, x<diff14>
    smaddl x<diff14>, w<da4>, w<db10>, x<diff14>
    smaddl x<diff14>, w<da3>, w<db11>, x<diff14>
    smaddl x<diff14>, w<da2>, w<db12>, x<diff14>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m114] @slothy:writes=[m118]
    sub x<cross>, x<odd>, x<diff14>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #105] // @slothy:writes=[m119]
    ubfx x<shared_nibble>, x<packed>, #56, #4
    // Keep these differences for all remaining columns.
    ldr w<db8>, [sp, #32] // @slothy:reads=[m32] @slothy:writes=[m120]

    // Column 15 writes digits 30 and 31.
    // E[15] and O[15] in parallel, with i + j = 15.
    smull v<eo15>.2d, v<a6>.2s, v<b_swap1>.2s
    smlal2 v<eo15>.2d, v<a5>.4s, v<b_swap2>.4s
    smlal v<eo15>.2d, v<a5>.2s, v<b_swap2>.2s
    smlal2 v<eo15>.2d, v<a4>.4s, v<b_swap3>.4s
    smlal v<eo15>.2d, v<a4>.2s, v<b_swap3>.2s
    smlal2 v<eo15>.2d, v<a3>.4s, v<b_swap4>.4s
    smlal v<eo15>.2d, v<a3>.2s, v<b_swap4>.2s
    smlal2 v<eo15>.2d, v<a2>.4s, v<b_swap5>.4s
    smlal v<eo15>.2d, v<a2>.2s, v<b_swap5>.2s
    smlal2 v<eo15>.2d, v<a1>.4s, v<b_swap6>.4s
    str q<eo15>, [sp, #160] // @slothy:reads=[m103] @slothy:writes=[m121]
    // D[15] = sum of da[i] * db[j].
    smull x<diff15>, w<da12>, w<db3>
    smaddl x<diff15>, w<da11>, w<db4>, x<diff15>
    ldp w<db5>, w<db6>, [sp, #20] // @slothy:reads=[m18,m24] @slothy:writes=[m122]
    smaddl x<diff15>, w<da10>, w<db5>, x<diff15>
    smaddl x<diff15>, w<da9>, w<db6>, x<diff15>
    ldr w<db7>, [sp, #28] // @slothy:reads=[m26] @slothy:writes=[m123]
    smaddl x<diff15>, w<da8>, w<db7>, x<diff15>
    smaddl x<diff15>, w<da7>, w<db8>, x<diff15>
    smaddl x<diff15>, w<da6>, w<db9>, x<diff15>
    smaddl x<diff15>, w<da5>, w<db10>, x<diff15>
    smaddl x<diff15>, w<da4>, w<db11>, x<diff15>
    smaddl x<diff15>, w<da3>, w<db12>, x<diff15>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m121] @slothy:writes=[m124]
    sub x<cross>, x<odd>, x<diff15>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #112] // @slothy:reads=[m119]
    // Keep these differences for all remaining columns.
    ldr w<db7>, [sp, #28] // @slothy:reads=[m26] @slothy:writes=[m125]

    // Column 16 writes digits 32 and 33.
    // E[16] and O[16] in parallel, with i + j = 16.
    smull v<eo16>.2d, v<a6>.2s, v<b2>.2s
    smlal2 v<eo16>.2d, v<a5>.4s, v<b2>.4s
    smlal v<eo16>.2d, v<a5>.2s, v<b3>.2s
    smlal2 v<eo16>.2d, v<a4>.4s, v<b3>.4s
    smlal v<eo16>.2d, v<a4>.2s, v<b4>.2s
    smlal2 v<eo16>.2d, v<a3>.4s, v<b4>.4s
    smlal v<eo16>.2d, v<a3>.2s, v<b5>.2s
    smlal2 v<eo16>.2d, v<a2>.4s, v<b5>.4s
    smlal v<eo16>.2d, v<a2>.2s, v<b6>.2s
    str q<eo16>, [sp, #176] // @slothy:reads=[m112] @slothy:writes=[m126]
    // D[16] = sum of da[i] * db[j].
    smull x<diff16>, w<da12>, w<db4>
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m127]
    smaddl x<diff16>, w<da11>, w<db5>, x<diff16>
    ldr w<db6>, [sp, #24] // @slothy:reads=[m24] @slothy:writes=[m128]
    smaddl x<diff16>, w<da10>, w<db6>, x<diff16>
    smaddl x<diff16>, w<da9>, w<db7>, x<diff16>
    smaddl x<diff16>, w<da8>, w<db8>, x<diff16>
    smaddl x<diff16>, w<da7>, w<db9>, x<diff16>
    smaddl x<diff16>, w<da6>, w<db10>, x<diff16>
    smaddl x<diff16>, w<da5>, w<db11>, x<diff16>
    smaddl x<diff16>, w<da4>, w<db12>, x<diff16>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m126] @slothy:writes=[m129]
    sub x<cross>, x<odd>, x<diff16>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    asr x<carry>, x<even>, #30
    add x<cross>, x<cross>, x<carry>
    asr x<carry>, x<cross>, #30
    add x<odd_carry>, x<odd>, x<carry>
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #120] // @slothy:writes=[m130]
    ubfx x<shared_nibble>, x<packed>, #56, #4
    // Keep these differences for all remaining columns.
    ldr w<db6>, [sp, #24] // @slothy:reads=[m24] @slothy:writes=[m131]

    // Column 17 writes digits 34 and 35.
    // E[17] and O[17] in parallel, with i + j = 17.
    smull v<eo17>.2d, v<a6>.2s, v<b_swap2>.2s
    smlal2 v<eo17>.2d, v<a5>.4s, v<b_swap3>.4s
    smlal v<eo17>.2d, v<a5>.2s, v<b_swap3>.2s
    smlal2 v<eo17>.2d, v<a4>.4s, v<b_swap4>.4s
    smlal v<eo17>.2d, v<a4>.2s, v<b_swap4>.2s
    smlal2 v<eo17>.2d, v<a3>.4s, v<b_swap5>.4s
    smlal v<eo17>.2d, v<a3>.2s, v<b_swap5>.2s
    smlal2 v<eo17>.2d, v<a2>.4s, v<b_swap6>.4s
    str q<eo17>, [sp, #192] // @slothy:reads=[m118] @slothy:writes=[m132]
    // D[17] = sum of da[i] * db[j].
    ldr w<db5>, [sp, #20] // @slothy:reads=[m18] @slothy:writes=[m133]
    smull x<diff17>, w<da12>, w<db5>
    smaddl x<diff17>, w<da11>, w<db6>, x<diff17>
    smaddl x<diff17>, w<da10>, w<db7>, x<diff17>
    smaddl x<diff17>, w<da9>, w<db8>, x<diff17>
    smaddl x<diff17>, w<da8>, w<db9>, x<diff17>
    smaddl x<diff17>, w<da7>, w<db10>, x<diff17>
    smaddl x<diff17>, w<da6>, w<db11>, x<diff17>
    smaddl x<diff17>, w<da5>, w<db12>, x<diff17>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m132] @slothy:writes=[m134]
    sub x<cross>, x<odd>, x<diff17>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #127] // @slothy:reads=[m130]

    // Column 18 writes digits 36 and 37.
    // E[18] and O[18] in parallel, with i + j = 18.
    smull v<eo18>.2d, v<a6>.2s, v<b3>.2s
    smlal2 v<eo18>.2d, v<a5>.4s, v<b3>.4s
    smlal v<eo18>.2d, v<a5>.2s, v<b4>.2s
    smlal2 v<eo18>.2d, v<a4>.4s, v<b4>.4s
    smlal v<eo18>.2d, v<a4>.2s, v<b5>.2s
    smlal2 v<eo18>.2d, v<a3>.4s, v<b5>.4s
    smlal v<eo18>.2d, v<a3>.2s, v<b6>.2s
    str q<eo18>, [sp, #160] // @slothy:reads=[m124] @slothy:writes=[m135]
    // D[18] = sum of da[i] * db[j].
    smull x<diff18>, w<da12>, w<db6>
    smaddl x<diff18>, w<da11>, w<db7>, x<diff18>
    smaddl x<diff18>, w<da10>, w<db8>, x<diff18>
    smaddl x<diff18>, w<da9>, w<db9>, x<diff18>
    smaddl x<diff18>, w<da8>, w<db10>, x<diff18>
    smaddl x<diff18>, w<da7>, w<db11>, x<diff18>
    smaddl x<diff18>, w<da6>, w<db12>, x<diff18>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m135] @slothy:writes=[m136]
    sub x<cross>, x<odd>, x<diff18>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #135] // @slothy:writes=[m137]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 19 writes digits 38 and 39.
    // E[19] and O[19] in parallel, with i + j = 19.
    smull v<eo19>.2d, v<a6>.2s, v<b_swap3>.2s
    smlal2 v<eo19>.2d, v<a5>.4s, v<b_swap4>.4s
    smlal v<eo19>.2d, v<a5>.2s, v<b_swap4>.2s
    smlal2 v<eo19>.2d, v<a4>.4s, v<b_swap5>.4s
    smlal v<eo19>.2d, v<a4>.2s, v<b_swap5>.2s
    smlal2 v<eo19>.2d, v<a3>.4s, v<b_swap6>.4s
    str q<eo19>, [sp, #176] // @slothy:reads=[m129] @slothy:writes=[m138]
    // D[19] = sum of da[i] * db[j].
    smull x<diff19>, w<da12>, w<db7>
    smaddl x<diff19>, w<da11>, w<db8>, x<diff19>
    smaddl x<diff19>, w<da10>, w<db9>, x<diff19>
    smaddl x<diff19>, w<da9>, w<db10>, x<diff19>
    smaddl x<diff19>, w<da8>, w<db11>, x<diff19>
    smaddl x<diff19>, w<da7>, w<db12>, x<diff19>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m138] @slothy:writes=[m139]
    sub x<cross>, x<odd>, x<diff19>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #142] // @slothy:reads=[m137]

    // Column 20 writes digits 40 and 41.
    // E[20] and O[20] in parallel, with i + j = 20.
    smull v<eo20>.2d, v<a6>.2s, v<b4>.2s
    smlal2 v<eo20>.2d, v<a5>.4s, v<b4>.4s
    smlal v<eo20>.2d, v<a5>.2s, v<b5>.2s
    smlal2 v<eo20>.2d, v<a4>.4s, v<b5>.4s
    smlal v<eo20>.2d, v<a4>.2s, v<b6>.2s
    str q<eo20>, [sp, #192] // @slothy:reads=[m134] @slothy:writes=[m140]
    // D[20] = sum of da[i] * db[j].
    smull x<diff20>, w<da12>, w<db8>
    smaddl x<diff20>, w<da11>, w<db9>, x<diff20>
    smaddl x<diff20>, w<da10>, w<db10>, x<diff20>
    smaddl x<diff20>, w<da9>, w<db11>, x<diff20>
    smaddl x<diff20>, w<da8>, w<db12>, x<diff20>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m140] @slothy:writes=[m141]
    sub x<cross>, x<odd>, x<diff20>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #150] // @slothy:writes=[m142]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 21 writes digits 42 and 43.
    // E[21] and O[21] in parallel, with i + j = 21.
    smull v<eo21>.2d, v<a6>.2s, v<b_swap4>.2s
    smlal2 v<eo21>.2d, v<a5>.4s, v<b_swap5>.4s
    smlal v<eo21>.2d, v<a5>.2s, v<b_swap5>.2s
    smlal2 v<eo21>.2d, v<a4>.4s, v<b_swap6>.4s
    str q<eo21>, [sp, #160] // @slothy:reads=[m136] @slothy:writes=[m143]
    // D[21] = sum of da[i] * db[j].
    smull x<diff21>, w<da12>, w<db9>
    smaddl x<diff21>, w<da11>, w<db10>, x<diff21>
    smaddl x<diff21>, w<da10>, w<db11>, x<diff21>
    smaddl x<diff21>, w<da9>, w<db12>, x<diff21>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m143] @slothy:writes=[m144]
    sub x<cross>, x<odd>, x<diff21>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #157] // @slothy:reads=[m142]

    // Column 22 writes digits 44 and 45.
    // E[22] and O[22] in parallel, with i + j = 22.
    smull v<eo22>.2d, v<a6>.2s, v<b5>.2s
    smlal2 v<eo22>.2d, v<a5>.4s, v<b5>.4s
    smlal v<eo22>.2d, v<a5>.2s, v<b6>.2s
    str q<eo22>, [sp, #176] // @slothy:reads=[m139] @slothy:writes=[m145]
    // D[22] = sum of da[i] * db[j].
    smull x<diff22>, w<da12>, w<db10>
    smaddl x<diff22>, w<da11>, w<db11>, x<diff22>
    smaddl x<diff22>, w<da10>, w<db12>, x<diff22>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #176] // @slothy:reads=[m145] @slothy:writes=[m146]
    sub x<cross>, x<odd>, x<diff22>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    str x<packed>, [x0, #165] // @slothy:writes=[m147]
    ubfx x<shared_nibble>, x<packed>, #56, #4

    // Column 23 writes digits 46 and 47.
    // E[23] and O[23] in parallel, with i + j = 23.
    smull v<eo23>.2d, v<a6>.2s, v<b_swap5>.2s
    smlal2 v<eo23>.2d, v<a5>.4s, v<b_swap6>.4s
    str q<eo23>, [sp, #192] // @slothy:reads=[m141] @slothy:writes=[m148]
    // D[23] = sum of da[i] * db[j].
    smull x<diff23>, w<da12>, w<db11>
    smaddl x<diff23>, w<da11>, w<db12>, x<diff23>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #192] // @slothy:reads=[m148] @slothy:writes=[m149]
    sub x<cross>, x<odd>, x<diff23>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    orr x<next_word>, x<shared_nibble>, x<packed>, lsl #4
    str x<next_word>, [x0, #172] // @slothy:reads=[m147]

    // Column 24 writes digits 48 and 49.
    // E[24] and O[24] in parallel, with i + j = 24.
    smull v<eo24>.2d, v<a6>.2s, v<b6>.2s
    str q<eo24>, [sp, #160] // @slothy:reads=[m144] @slothy:writes=[m150]
    // D[24] = sum of da[i] * db[j].
    smull x<diff24>, w<da12>, w<db12>
    // Reconstruct the two coefficients, then carry from low to high.
    ldp x<even>, x<odd>, [sp, #160] // @slothy:reads=[m150] @slothy:writes=[m151]
    sub x<cross>, x<odd>, x<diff24>
    add x<cross>, x<cross>, x<even>
    add x<even>, x<even>, x<odd_carry>
    add x<cross>, x<cross>, x<even>, asr #30
    add x<odd_carry>, x<odd>, x<cross>, asr #30
    and x<low_digit>, x<even>, #0x3fffffff
    orr x<packed>, x<low_digit>, x<cross>, lsl #30
    // The last 96 bits consist of 60 packed bits and 36 bits of carry.
    str w<packed>, [x0, #180]
    ubfx x<high>, x<packed>, #32, #28
    orr x<high>, x<high>, x<odd_carry>, lsl #28
    str x<high>, [x0, #184]

    // 3. Clear the scratch slots before returning.
    stp xzr, xzr, [sp, #16] // @slothy:reads=[m62,m65,m66,m70,m71,m74,m75,m80,m81,m85,m86,m92,m93,m98,m99,m109,m110,m115,m116,m122,m123,m125,m127,m128,m131,m133]
    stp xzr, xzr, [sp, #32] // @slothy:reads=[m76,m82,m87,m88,m94,m95,m100,m101,m105,m106,m110,m111,m113,m117,m120]
    stp xzr, xzr, [sp, #48] // @slothy:reads=[m102,m107]
    stp xzr, xzr, [sp, #160] // @slothy:reads=[m151]
    stp xzr, xzr, [sp, #176] // @slothy:reads=[m146]
    stp xzr, xzr, [sp, #192] // @slothy:reads=[m149]
slothy_zone0_end:
    ldp x19, x20, [sp, #64]
    ldp x21, x22, [sp, #80]
    ldp x23, x24, [sp, #96]
    ldp x25, x26, [sp, #112]
    ldp x27, x28, [sp, #128]
    add sp, sp, #208
    ret
.size mul768, .-mul768

// Per-lane USHL counts. Negative counts shift right.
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
