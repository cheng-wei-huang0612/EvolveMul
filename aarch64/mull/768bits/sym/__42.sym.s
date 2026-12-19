// @id: mull_768bits__42
// @tags: karatsuba, signed-radix30, odd-first, neon, manual-stack
// @parent: mull_768bits__40
// @note: Separate the terminal products selected by mask 0xf00.
//
// x0 = out[24], x1 = a[12], x2 = b[12]. Little endian, disjoint, 8-byte aligned.
// Decode 128*a and 128*b into 26 centered digits of radix B=2^30. Write E and O
// for the even and odd polynomial products in B^2. S multiplies the pair sums.
// C[i]=S[i]-E[i]-O[i] is the cross coefficient. Set T[-1]=E[0] and
// T[i]=O[i]+E[i+1], with E[25]=0. Split every T across its two neighbors.
// The low 16 bits equal (E[0] mod B)/16384. Then 24 chunks of 60 bits begin at byte 2.
// Each chunk before carry is S[i] plus the following vector correction:
// P[i]=-E[i]-O[i]+B*(T[i] mod B)+floor(T[i-1]/B).
// The last 80 bits are Y+B*O[24], where Y=C[24]+floor(T[23]/B)
// plus the carry from the last pair. Write the low 16 bits starting
// at byte 182 and write (Y>>16) + (O[24]<<14) modulo 2^64
// at byte 184. The shifted O[24] may equal 2^64 if the last
// digits both round up. In that case the signed quotient is negative.
// Each digit has magnitude <= 2^29. E and O each have at most 13 products.
// |C|, |T| <= 26*2^58. S may wrap in its word. The complete signed chunk
// has magnitude <= 30*2^58+2^33+8 < 2^63 including the incoming carry.
//
// Save the ABI in [0,112). Use [112,128) for 1 explicit vector saves.
// Sum inputs use retired words of the output as a fixed scratch area.
// Load one table for each half of the shifted words. The first lower
// lane consumes the literal 15 shifted right by 25 with rounding, zero.
// E[0] is divisible by 2^14, so E[0] >> 14 gives the first 16 bits.
// ZIP1 presents E[0] and T[0] as the preceding pair. Repeat the same
// projection across all 12 consecutive 120-bit groups from bit 16.
// For pairs i,i+1 in [0,24) let X include the carry into i and Y
// be the raw next chunk. Put U=X+2^63 and V=Y-8 in the two lanes.
// X+2^60*Y=U+2^60*V exactly. The bounds above imply U is unsigned
// and V is signed, both 64-bit. Keep the first seven bytes of U.
// ADDS forms (U >> 56) + ((V << 4) mod 2^64). The low word supplies
// the next eight bytes. The carry into i+2 is floor(V/2^60) plus C.
// ADC consumes that flag before the next ADDS can change it.
// Even chunks fold the previous signed quotient into one
// operand before ADC consumes the other operand and the flag.
// For each later even index, add the previous signed quotient to S
// with a shifted ADD. ADC includes the vector correction and the carry
// of the preceding packed word. All partial sums wrap modulo 2^64.
// A set bit in the lane mask sends the projection directly to two X
// registers. A clear bit sends the same two lanes through output scratch.
// Reload the three vectors of high pair sums and share their upper
// triangle between the two coefficient ranges before propagation.
// Let a[p],b[p] be pair sums at p+6 and b[7]=0. Corner j holds
// sum over p=j..6 of a[p]*(b[6+j-p],b[7+j-p]), where j=0,2,4.
// Both the 12+j and 18+j pairs contain this vector. Add it to
// each NEON correction and omit it from the scalar convolutions.
// Each signed factor is in [-2^30,2^30] and seven terms fit in
// signed 64 bits. Addition before final projection is modulo 2^64.
// Share H+bias between both consumers of the same upper coefficient.
// The last upper pair accumulates directly into the original bias after
// the lower pairs have captured it. The pending additions commute in
// the word ring. The signed range guarantee applies to the final Y.
// M768T962 extends the projection of T011. For 0 <= j < 6,
// bit 2j replaces A12*B(6+j) - A12*(B(6+j)-B(j)) by A12*B(j).
// Bit 2j+1 exchanges the operand roles. The original high term
// is added only after the middle column consumes the shared sum.
// The last column has no residual diagonal when both bits are set.
// M768T1004. Every explicit scratch slot has one writer and one reader.
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    sub sp, sp, #128
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
slothy_zone0_begin:
// CFGpreprocessor v1 input=1123bd0b92ed4c37522b297de55c66a4d1def50fffdcfef5374928bd7f712d5f preset=gq1 seed=12 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldr q<words_r2_0>, [x1]
    ldr q<first_hi_r0_0>, .Lfirst_hi
    ext v<lower_r3_0>.16b, v<first_hi_r0_0>.16b, v<words_r2_0>.16b, #12
    ldr q<mid_lo_r1_0>, .Lmid_lo
    urshl v<a0_r4_0>.4s, v<lower_r3_0>.4s, v<mid_lo_r1_0>.4s
    ldr q<upper_r14_0>, [x1, #15]
    ushl v<hi_r5_0>.4s, v<words_r2_0>.4s, v<first_hi_r0_0>.4s
    ldr q<lower_r13_0>, [x1, #11]
    urshl v<a1_r15_0>.4s, v<lower_r13_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r16_0>.4s, v<upper_r14_0>.4s, v<first_hi_r0_0>.4s
    ssra v<a0_r4_0>.4s, v<hi_r5_0>.4s, #2
    ssra v<a1_r15_0>.4s, v<hi_r16_0>.4s, #2
    ldr q<words_r7_0>, [x2]
    ldr q<lower_r18_0>, [x2, #11]
    ext v<lower_r8_0>.16b, v<first_hi_r0_0>.16b, v<words_r7_0>.16b, #12
    ldr q<upper_r19_0>, [x2, #15]
    urshl v<b0_r9_0>.4s, v<lower_r8_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r21_0>.4s, v<upper_r19_0>.4s, v<first_hi_r0_0>.4s
    ushl v<hi_r10_0>.4s, v<words_r7_0>.4s, v<first_hi_r0_0>.4s
    urshl v<b1_r20_0>.4s, v<lower_r18_0>.4s, v<mid_lo_r1_0>.4s
    ssra v<b1_r20_0>.4s, v<hi_r21_0>.4s, #2
    ssra v<b0_r9_0>.4s, v<hi_r10_0>.4s, #2
    addp v<rows0_r12_0>.4s, v<a0_r4_0>.4s, v<b0_r9_0>.4s
    addp v<rows1_r23_0>.4s, v<a1_r15_0>.4s, v<b1_r20_0>.4s
    str q<rows0_r12_0>, [x0, #144] // @slothy:writes=[m1]
    str q<rows1_r23_0>, [x0, #160] // @slothy:writes=[m0]
    ldr q<lower_r26_0>, [x1, #26]
    ldr q<upper_r27_0>, [x1, #30]
    urshl v<a2_r28_0>.4s, v<lower_r26_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r29_0>.4s, v<upper_r27_0>.4s, v<first_hi_r0_0>.4s
    ssra v<a2_r28_0>.4s, v<hi_r29_0>.4s, #2
    ldr q<lower_r31_0>, [x2, #26]
    ldr q<upper_r32_0>, [x2, #30]
    urshl v<b2_r33_0>.4s, v<lower_r31_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r34_0>.4s, v<upper_r32_0>.4s, v<first_hi_r0_0>.4s
    ssra v<b2_r33_0>.4s, v<hi_r34_0>.4s, #2
    addp v<rows2_r36_0>.4s, v<a2_r28_0>.4s, v<b2_r33_0>.4s
    str q<rows2_r36_0>, [x0, #176] // @slothy:writes=[m2]
    ldr q<lower_r38_0>, [x1, #41]
    ldr q<upper_r39_0>, [x1, #45]
    urshl v<a3_r40_0>.4s, v<lower_r38_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r41_0>.4s, v<upper_r39_0>.4s, v<first_hi_r0_0>.4s
    ssra v<a3_r40_0>.4s, v<hi_r41_0>.4s, #2
    ldr q<lower_r43_0>, [x2, #41]
    ldr q<upper_r44_0>, [x2, #45]
    urshl v<b3_r45_0>.4s, v<lower_r43_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r46_0>.4s, v<upper_r44_0>.4s, v<first_hi_r0_0>.4s
    ssra v<b3_r45_0>.4s, v<hi_r46_0>.4s, #2
    addp v<rows3_r48_0>.4s, v<a3_r40_0>.4s, v<b3_r45_0>.4s
    str q<rows3_r48_0>, [x0, #128] // @slothy:writes=[m3]
    sub v<diff_r50_0>.4s, v<rows3_r48_0>.4s, v<rows0_r12_0>.4s
    str q<diff_r50_0>, [x0, #48] // @slothy:writes=[m4]
    ldr q<lower_r52_0>, [x1, #56]
    ldr q<upper_r53_0>, [x1, #60]
    urshl v<a4_r54_0>.4s, v<lower_r52_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r55_0>.4s, v<upper_r53_0>.4s, v<first_hi_r0_0>.4s
    ssra v<a4_r54_0>.4s, v<hi_r55_0>.4s, #2
    ldr q<lower_r57_0>, [x2, #56]
    ldr q<upper_r58_0>, [x2, #60]
    urshl v<b4_r59_0>.4s, v<lower_r57_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r60_0>.4s, v<upper_r58_0>.4s, v<first_hi_r0_0>.4s
    ssra v<b4_r59_0>.4s, v<hi_r60_0>.4s, #2
    addp v<rows4_r62_0>.4s, v<a4_r54_0>.4s, v<b4_r59_0>.4s
    sub v<diff_r63_0>.4s, v<rows4_r62_0>.4s, v<rows1_r23_0>.4s
    str q<diff_r63_0>, [x0, #64] // @slothy:writes=[m5]
    ldr q<lower_r65_0>, [x1, #71]
    ldr q<upper_r66_0>, [x1, #75]
    ldr q<upper_r71_0>, [x2, #75]
    urshl v<a5_r67_0>.4s, v<lower_r65_0>.4s, v<mid_lo_r1_0>.4s
    ushl v<hi_r68_0>.4s, v<upper_r66_0>.4s, v<first_hi_r0_0>.4s
    ushl v<hi_r73_0>.4s, v<upper_r71_0>.4s, v<first_hi_r0_0>.4s
    ssra v<a5_r67_0>.4s, v<hi_r68_0>.4s, #2
    ldr q<lower_r70_0>, [x2, #71]
    smull2 v<eo2_r107_0>.2d, v<a0_r4_0>.4s, v<b0_r9_0>.4s
    urshl v<b5_r72_0>.4s, v<lower_r70_0>.4s, v<mid_lo_r1_0>.4s
    ext v<flip_b0_r104_0>.16b, v<b0_r9_0>.16b, v<b0_r9_0>.16b, #8
    smlal v<eo2_r107_0>.2d, v<a0_r4_0>.2s, v<b1_r20_0>.2s
    smlal v<eo2_r107_0>.2d, v<a1_r15_0>.2s, v<b0_r9_0>.2s
    smull v<eo0_r110_0>.2d, v<a0_r4_0>.2s, v<b0_r9_0>.2s
    smull2 v<eo1_r105_0>.2d, v<a0_r4_0>.4s, v<flip_b0_r104_0>.4s
    smlal v<eo1_r105_0>.2d, v<a0_r4_0>.2s, v<flip_b0_r104_0>.2s
    ext v<neighbor0_r137_0>.16b, v<eo0_r110_0>.16b, v<eo2_r107_0>.16b, #8
    add v<adj0_r138_0>.2d, v<eo1_r105_0>.2d, v<neighbor0_r137_0>.2d
    ldr q<bias_r141_0>, .Lpairbias
    addp v<diag0_r139_0>.2d, v<eo0_r110_0>.2d, v<eo1_r105_0>.2d
    sub v<projection0_r142_0>.2d, v<bias_r141_0>.2d, v<diag0_r139_0>.2d
    zip1 v<prev0_r140_0>.2d, v<eo0_r110_0>.2d, v<adj0_r138_0>.2d
    ssra v<projection0_r142_0>.2d, v<prev0_r140_0>.2d, #30
    shl v<bottom0_r144_0>.2d, v<adj0_r138_0>.2d, #34
    ext v<flip_b1_r127_0>.16b, v<b1_r20_0>.16b, v<b1_r20_0>.16b, #8
    ssra v<b5_r72_0>.4s, v<hi_r73_0>.4s, #2
    usra v<projection0_r142_0>.2d, v<bottom0_r144_0>.2d, #4
    smull v<eo5_r168_0>.2d, v<a1_r15_0>.2s, v<flip_b1_r127_0>.2s
    addp v<rows5_r75_0>.4s, v<a5_r67_0>.4s, v<b5_r72_0>.4s
    smull2 v<eo4_r132_0>.2d, v<a0_r4_0>.4s, v<b1_r20_0>.4s
    ldp w<la2_r89_0>, w<la3_r89_1>, [x0, #160] // @slothy:reads=[m0] @slothy:writes=[m7]
    smlal v<eo4_r132_0>.2d, v<a0_r4_0>.2s, v<b2_r33_0>.2s
    smlal2 v<eo5_r168_0>.2d, v<a1_r15_0>.4s, v<flip_b1_r127_0>.4s
    ldp w<la4_r90_0>, w<la5_r90_1>, [x0, #176] // @slothy:reads=[m2] @slothy:writes=[m8]
    stp q<rows4_r62_0>, q<rows5_r75_0>, [x0, #96] // @slothy:writes=[m6]
    ldp w<lb0_r91_0>, w<lb1_r91_1>, [x0, #152] // @slothy:reads=[m1] @slothy:writes=[m9]
    ldp w<la0_r88_0>, w<la1_r88_1>, [x0, #144] // @slothy:reads=[m1] @slothy:writes=[m10]
    smull v<eo3_r128_0>.2d, v<a1_r15_0>.2s, v<flip_b0_r104_0>.2s
    smull x<low2_r94_0>, w<la1_r88_1>, w<lb1_r91_1>
    smull x<low1_r93_0>, w<la0_r88_0>, w<lb1_r91_1>
    smull x<low4_r96_0>, w<la3_r89_1>, w<lb1_r91_1>
    smlal2 v<eo4_r132_0>.2d, v<a1_r15_0>.4s, v<b0_r9_0>.4s
    smlal v<eo5_r168_0>.2d, v<a2_r28_0>.2s, v<flip_b0_r104_0>.2s
    smull x<low3_r95_0>, w<la2_r89_0>, w<lb1_r91_1>
    smull x<low5_r97_0>, w<la4_r90_0>, w<lb1_r91_1>
    sub v<diff_r77_0>.4s, v<rows5_r75_0>.4s, v<rows2_r36_0>.4s
    smaddl x<low4_r101_0>, w<la4_r90_0>, w<lb0_r91_0>, x<low4_r96_0>
    str q<diff_r77_0>, [x0, #80] // @slothy:writes=[m11]
    smlal2 v<eo5_r168_0>.2d, v<a2_r28_0>.4s, v<flip_b0_r104_0>.4s
    smaddl x<low2_r99_0>, w<la2_r89_0>, w<lb0_r91_0>, x<low2_r94_0>
    smaddl x<low3_r100_0>, w<la3_r89_1>, w<lb0_r91_0>, x<low3_r95_0>
    smlal v<eo4_r132_0>.2d, v<a2_r28_0>.2s, v<b0_r9_0>.2s
    smull x<low0_r92_0>, w<la0_r88_0>, w<lb0_r91_0>
    smaddl x<low5_r102_0>, w<la5_r90_1>, w<lb0_r91_0>, x<low5_r97_0>
    smaddl x<low1_r98_0>, w<la1_r88_1>, w<lb0_r91_0>, x<low1_r93_0>
    smlal2 v<eo3_r128_0>.2d, v<a1_r15_0>.4s, v<flip_b0_r104_0>.4s
    ldr d<ta_r79_0>, [x1, #88]
    smlal v<eo3_r128_0>.2d, v<a0_r4_0>.2s, v<flip_b1_r127_0>.2s
    umov x<e0_r111_0>, v<eo0_r110_0>.d[0]
    ldr d<tb_r80_0>, [x2, #88]
    smull2 v<share0_r174_0>.2d, v<a1_r15_0>.4s, v<b1_r20_0>.4s
    smlal v<eo4_r132_0>.2d, v<a1_r15_0>.2s, v<b1_r20_0>.2s
    str q<projection0_r142_0>, [x0, #144] // @slothy:reads=[m9,m10] @slothy:writes=[m12]
    lsr x<first16_r112_0>, x<e0_r111_0>, #14
    ext v<neighbor2_r184_0>.16b, v<eo2_r107_0>.16b, v<eo4_r132_0>.16b, #8
    smlal v<share0_r174_0>.2d, v<a1_r15_0>.2s, v<b2_r33_0>.2s
    smlal2 v<eo3_r128_0>.2d, v<a0_r4_0>.4s, v<flip_b1_r127_0>.4s
    addp v<diag2_r186_0>.2d, v<eo2_r107_0>.2d, v<eo3_r128_0>.2d
    smlal2 v<share0_r174_0>.2d, v<a0_r4_0>.4s, v<b2_r33_0>.4s
    ext v<flip_b2_r167_0>.16b, v<b2_r33_0>.16b, v<b2_r33_0>.16b, #8
    add v<adj2_r185_0>.2d, v<eo3_r128_0>.2d, v<neighbor2_r184_0>.2d
    str w<first16_r112_0>, [x0, #0] // @slothy:writes=[m13]
    ext v<prev2_r187_0>.16b, v<adj0_r138_0>.16b, v<adj2_r185_0>.16b, #8
    smlal v<eo5_r168_0>.2d, v<a0_r4_0>.2s, v<flip_b2_r167_0>.2s
    sub v<projection2_r188_0>.2d, v<bias_r141_0>.2d, v<diag2_r186_0>.2d
    ldp w<lb2_r114_0>, w<lb3_r114_1>, [x0, #168] // @slothy:reads=[m0] @slothy:writes=[m14]
    smlal v<share0_r174_0>.2d, v<a2_r28_0>.2s, v<b1_r20_0>.2s
    smaddl x<low4_r117_0>, w<la1_r88_1>, w<lb3_r114_1>, x<low4_r101_0>
    smlal2 v<eo5_r168_0>.2d, v<a0_r4_0>.4s, v<flip_b2_r167_0>.4s
    smull x<shared0_r103_0>, w<la5_r90_1>, w<lb1_r91_1>
    ssra v<projection2_r188_0>.2d, v<prev2_r187_0>.2d, #30
    smlal2 v<share0_r174_0>.2d, v<a2_r28_0>.4s, v<b0_r9_0>.4s
    smaddl x<low5_r118_0>, w<la2_r89_0>, w<lb3_r114_1>, x<low5_r102_0>
    smaddl x<low3_r116_0>, w<la0_r88_0>, w<lb3_r114_1>, x<low3_r100_0>
    smull x<shared1_r120_0>, w<la4_r90_0>, w<lb3_r114_1>
    smaddl x<shared1_r125_0>, w<la5_r90_1>, w<lb2_r114_0>, x<shared1_r120_0>
    shl v<bottom2_r190_0>.2d, v<adj2_r185_0>.2d, #34
    smaddl x<low5_r123_0>, w<la3_r89_1>, w<lb2_r114_0>, x<low5_r118_0>
    sub v<zb0_r181_0>.4s, v<b3_r45_0>.4s, v<b0_r9_0>.4s
    smaddl x<shared0_r119_0>, w<la4_r90_0>, w<lb2_r114_0>, x<shared0_r103_0>
    smaddl x<low4_r122_0>, w<la2_r89_0>, w<lb2_r114_0>, x<low4_r117_0>
    sub v<za0_r180_0>.4s, v<a3_r40_0>.4s, v<a0_r4_0>.4s
    smaddl x<low3_r121_0>, w<la1_r88_1>, w<lb2_r114_0>, x<low3_r116_0>
    smlsl v<eo0_r110_0>.2d, v<za0_r180_0>.2s, v<zb0_r181_0>.2s
    smaddl x<low2_r115_0>, w<la0_r88_0>, w<lb2_r114_0>, x<low2_r99_0>
    smlal v<share0_r174_0>.2d, v<a3_r40_0>.2s, v<b3_r45_0>.2s
    usra v<projection2_r188_0>.2d, v<bottom2_r190_0>.2d, #4
    str q<projection2_r188_0>, [x0, #160] // @slothy:reads=[m7,m14] @slothy:writes=[m15]
    add v<eo6_r183_0>.2d, v<eo0_r110_0>.2d, v<share0_r174_0>.2d
    ldp x<p0_r147_0>, x<p1_r147_1>, [x0, #144] // @slothy:reads=[m12] @slothy:writes=[m16]
    add x<s0_r149_0>, x<low0_r92_0>, x<p0_r147_0>
    ext v<neighbor4_r201_0>.16b, v<eo4_r132_0>.16b, v<eo6_r183_0>.16b, #8
    addp v<diag4_r203_0>.2d, v<eo4_r132_0>.2d, v<eo5_r168_0>.2d
    add v<adj4_r202_0>.2d, v<eo5_r168_0>.2d, v<neighbor4_r201_0>.2d
    str x<s0_r149_0>, [x0, #2] // @slothy:reads=[m13] @slothy:writes=[m17]
    add x<s1_r148_0>, x<low1_r98_0>, x<p1_r147_1>
    sub v<projection4_r205_0>.2d, v<bias_r141_0>.2d, v<diag4_r203_0>.2d
    lsr x<portion0_r151_0>, x<s0_r149_0>, #56
    ext v<prev4_r204_0>.16b, v<adj2_r185_0>.16b, v<adj4_r202_0>.16b, #8
    ssra v<projection4_r205_0>.2d, v<prev4_r204_0>.2d, #30
    adds x<packed0_r152_0>, x<portion0_r151_0>, x<s1_r148_0>, lsl #4
    shl v<bottom4_r207_0>.2d, v<adj4_r202_0>.2d, #34
    str x<packed0_r152_0>, [x0, #9] // @slothy:reads=[m17]
    usra v<projection4_r205_0>.2d, v<bottom4_r207_0>.2d, #4
    ldp w<lb4_r154_0>, w<lb5_r154_1>, [x0, #184] // @slothy:reads=[m2] @slothy:writes=[m18]
    str q<projection4_r205_0>, [x0, #176] // @slothy:reads=[m8,m18] @slothy:writes=[m19]
    smull v<share1_r264_0>.2d, v<a2_r28_0>.2s, v<flip_b1_r127_0>.2s
    smull2 v<share2_r273_0>.2d, v<a3_r40_0>.4s, v<b3_r45_0>.4s
    ext v<flip_b3_r263_0>.16b, v<b3_r45_0>.16b, v<b3_r45_0>.16b, #8
    smlal v<share2_r273_0>.2d, v<a4_r54_0>.2s, v<b3_r45_0>.2s
    smlal v<share1_r264_0>.2d, v<a3_r40_0>.2s, v<flip_b3_r263_0>.2s
    smlal2 v<share2_r273_0>.2d, v<a1_r15_0>.4s, v<b2_r33_0>.4s
    smlal2 v<share1_r264_0>.2d, v<a3_r40_0>.4s, v<flip_b3_r263_0>.4s
    smlal v<share1_r264_0>.2d, v<a1_r15_0>.2s, v<flip_b2_r167_0>.2s
    smlal v<share2_r273_0>.2d, v<a2_r28_0>.2s, v<b2_r33_0>.2s
    smlal2 v<share1_r264_0>.2d, v<a2_r28_0>.4s, v<flip_b1_r127_0>.4s
    smlal2 v<share2_r273_0>.2d, v<a2_r28_0>.4s, v<b1_r20_0>.4s
    smlsl2 v<eo2_r107_0>.2d, v<za0_r180_0>.4s, v<zb0_r181_0>.4s
    sub v<zb1_r280_0>.4s, v<b4_r59_0>.4s, v<b1_r20_0>.4s
    smlal2 v<share1_r264_0>.2d, v<a1_r15_0>.4s, v<flip_b2_r167_0>.4s
    sub v<za1_r279_0>.4s, v<a4_r54_0>.4s, v<a1_r15_0>.4s
    smlsl v<eo2_r107_0>.2d, v<za0_r180_0>.2s, v<zb1_r280_0>.2s
    ext v<flip_zb0_r270_0>.16b, v<zb0_r181_0>.16b, v<zb0_r181_0>.16b, #8
    smlsl v<eo2_r107_0>.2d, v<za1_r279_0>.2s, v<zb0_r181_0>.2s
    smlal v<share2_r273_0>.2d, v<a3_r40_0>.2s, v<b4_r59_0>.2s
    smlsl2 v<eo1_r105_0>.2d, v<za0_r180_0>.4s, v<flip_zb0_r270_0>.4s
    smlsl v<eo1_r105_0>.2d, v<za0_r180_0>.2s, v<flip_zb0_r270_0>.2s
    add v<eo8_r285_0>.2d, v<eo2_r107_0>.2d, v<share2_r273_0>.2d
    add v<eo7_r284_0>.2d, v<eo1_r105_0>.2d, v<share1_r264_0>.2d
    ext v<neighbor6_r286_0>.16b, v<eo6_r183_0>.16b, v<eo8_r285_0>.16b, #8
    add v<adj6_r287_0>.2d, v<eo7_r284_0>.2d, v<neighbor6_r286_0>.2d
    addp v<diag6_r288_0>.2d, v<eo6_r183_0>.2d, v<eo7_r284_0>.2d
    smaddl x<shared0_r124_0>, w<la3_r89_1>, w<lb3_r114_1>, x<shared0_r119_0>
    smaddl x<shared0_r157_0>, w<la2_r89_0>, w<lb4_r154_0>, x<shared0_r124_0>
    smaddl x<shared1_r158_0>, w<la2_r89_0>, w<lb5_r154_1>, x<shared1_r125_0>
    smull x<shared2_r126_0>, w<la5_r90_1>, w<lb3_r114_1>
    zip1 v<tails_r81_0>.2d, v<ta_r79_0>.2d, v<tb_r80_0>.2d
    sub v<projection6_r290_0>.2d, v<bias_r141_0>.2d, v<diag6_r288_0>.2d
    ext v<prev6_r289_0>.16b, v<adj4_r202_0>.16b, v<adj6_r287_0>.16b, #8
    smull v<share3_r319_0_dag221>.2d, v<a4_r54_0>.2s, v<flip_b3_r263_0>.2s
    smaddl x<low5_r156_0>, w<la1_r88_1>, w<lb4_r154_0>, x<low5_r123_0>
    ssra v<projection6_r290_0>.2d, v<prev6_r289_0>.2d, #30
    smull2 v<share4_r330_0>.2d, v<a3_r40_0>.4s, v<b4_r59_0>.4s
    smull x<shared3_r160_0>, w<la5_r90_1>, w<lb4_r154_0>
    smaddl x<shared2_r159_0>, w<la4_r90_0>, w<lb4_r154_0>, x<shared2_r126_0>
    shl v<bottom6_r292_0>.2d, v<adj6_r287_0>.2d, #34
    smlal v<share4_r330_0>.2d, v<a3_r40_0>.2s, v<b5_r72_0>.2s
    smaddl x<low5_r161_0>, w<la0_r88_0>, w<lb5_r154_1>, x<low5_r156_0>
    smlal2 v<share3_r319_0_dag221>.2d, v<a4_r54_0>.4s, v<flip_b3_r263_0>.4s
    smaddl x<shared0_r162_0>, w<la1_r88_1>, w<lb5_r154_1>, x<shared0_r157_0>
    smaddl x<shared2_r164_0>, w<la3_r89_1>, w<lb5_r154_1>, x<shared2_r159_0>
    smlsl2 v<eo4_r132_0>.2d, v<za0_r180_0>.4s, v<zb1_r280_0>.4s
    smaddl x<shared3_r165_0>, w<la4_r90_0>, w<lb5_r154_1>, x<shared3_r160_0>
    smlal2 v<share4_r330_0>.2d, v<a4_r54_0>.4s, v<b3_r45_0>.4s
    smlsl v<eo4_r132_0>.2d, v<za1_r279_0>.2s, v<zb1_r280_0>.2s
    smlal v<share3_r319_0_dag221>.2d, v<a2_r28_0>.2s, v<flip_b2_r167_0>.2s
    smull x<shared4_r166_0>, w<la5_r90_1>, w<lb5_r154_1>
    smlsl v<eo3_r128_0>.2d, v<za1_r279_0>.2s, v<flip_zb0_r270_0>.2s
    usra v<projection6_r290_0>.2d, v<bottom6_r292_0>.2d, #4
    smlal2 v<share3_r319_0_dag221>.2d, v<a2_r28_0>.4s, v<flip_b2_r167_0>.4s
    ldp x<p2_r193_0>, x<p3_r193_1>, [x0, #160] // @slothy:reads=[m15] @slothy:writes=[m21]
    smlal v<share4_r330_0>.2d, v<a4_r54_0>.2s, v<b4_r59_0>.2s
    smlsl2 v<eo4_r132_0>.2d, v<za1_r279_0>.4s, v<zb0_r181_0>.4s
    ext v<flip_b4_r318_0>.16b, v<b4_r59_0>.16b, v<b4_r59_0>.16b, #8
    smlsl2 v<eo3_r128_0>.2d, v<za1_r279_0>.4s, v<flip_zb0_r270_0>.4s
    ext v<flip_zb1_r325_0>.16b, v<zb1_r280_0>.16b, v<zb1_r280_0>.16b, #8
    str q<projection6_r290_0>, [x0, #144] // @slothy:reads=[m16] @slothy:writes=[m20]
    sub v<zb2_r337_0>.4s, v<b5_r72_0>.4s, v<b2_r33_0>.4s
    add x<pre2_r195_0>, x<low2_r115_0>, x<s1_r148_0>, asr #60
    smlal2 v<share4_r330_0>.2d, v<a2_r28_0>.4s, v<b2_r33_0>.4s
    sub v<za2_r336_0>.4s, v<a5_r67_0>.4s, v<a2_r28_0>.4s
    smlsl v<eo3_r128_0>.2d, v<za0_r180_0>.2s, v<flip_zb1_r325_0>.2s
    adc x<s2_r196_0>, x<pre2_r195_0>, x<p2_r193_0>
    smlsl v<eo4_r132_0>.2d, v<za0_r180_0>.2s, v<zb2_r337_0>.2s
    smlal v<share3_r319_0_dag221>.2d, v<a3_r40_0>.2s, v<flip_b4_r318_0>.2s
    smlsl v<eo4_r132_0>.2d, v<za2_r336_0>.2s, v<zb0_r181_0>.2s
    smlal v<share4_r330_0>.2d, v<a5_r67_0>.2s, v<b3_r45_0>.2s
    smlsl2 v<eo3_r128_0>.2d, v<za0_r180_0>.4s, v<flip_zb1_r325_0>.4s
    smlal2 v<share3_r319_0_dag221>.2d, v<a3_r40_0>.4s, v<flip_b4_r318_0>.4s
    str x<s2_r196_0>, [x0, #17] // @slothy:writes=[m22]
    add v<eo9_r343_0>.2d, v<eo3_r128_0>.2d, v<share3_r319_0_dag221>.2d
    add v<eo10_r344_0>.2d, v<eo4_r132_0>.2d, v<share4_r330_0>.2d
    lsr x<portion2_r198_0>, x<s2_r196_0>, #56
    add x<s3_r194_0>, x<low3_r121_0>, x<p3_r193_1>
    str q<share3_r319_0_dag221>, [sp, #112] // @slothy:writes=[m23]
    ext v<neighbor8_r347_0>.16b, v<eo8_r285_0>.16b, v<eo10_r344_0>.16b, #8
    adds x<packed2_r199_0>, x<portion2_r198_0>, x<s3_r194_0>, lsl #4
    smaddl x<low4_r155_0>, w<la0_r88_0>, w<lb4_r154_0>, x<low4_r122_0>
    add v<adj8_r348_0>.2d, v<eo9_r343_0>.2d, v<neighbor8_r347_0>.2d
    str x<packed2_r199_0>, [x0, #24] // @slothy:reads=[m22]
    add x<pre4_r212_0>, x<low4_r155_0>, x<s3_r194_0>, asr #60
    addp v<diag8_r349_0>.2d, v<eo8_r285_0>.2d, v<eo9_r343_0>.2d
    ldp x<p4_r210_0>, x<p5_r210_1>, [x0, #176] // @slothy:reads=[m19] @slothy:writes=[m24]
    sub v<projection8_r351_0>.2d, v<bias_r141_0>.2d, v<diag8_r349_0>.2d
    adc x<s4_r213_0>, x<pre4_r212_0>, x<p4_r210_0>
    ext v<prev8_r350_0>.16b, v<adj6_r287_0>.16b, v<adj8_r348_0>.16b, #8
    ssra v<projection8_r351_0>.2d, v<prev8_r350_0>.2d, #30
    ushr v<te_r82_0>.2d, v<tails_r81_0>.2d, #7
    str x<s4_r213_0>, [x0, #32] // @slothy:writes=[m25]
    ushr v<to_r83_0>.2d, v<tails_r81_0>.2d, #37
    lsr x<portion4_r215_0>, x<s4_r213_0>, #56
    add x<s5_r211_0>, x<low5_r161_0>, x<p5_r210_1>
    shl v<bottom8_r353_0>.2d, v<adj8_r348_0>.2d, #34
    adds x<packed4_r216_0>, x<portion4_r215_0>, x<s5_r211_0>, lsl #4
    usra v<projection8_r351_0>.2d, v<bottom8_r353_0>.2d, #4
    trn1 v<windows_r84_0>.4s, v<te_r82_0>.4s, v<to_r83_0>.4s
    str x<packed4_r216_0>, [x0, #39] // @slothy:reads=[m25]
    ext v<flip_zb2_r386_0>.16b, v<zb2_r337_0>.16b, v<zb2_r337_0>.16b, #8
    srshr v<a6_r85_0>.4s, v<windows_r84_0>.4s, #2
    smull v<share5_r380_0>.2d, v<a4_r54_0>.2s, v<flip_b4_r318_0>.2s
    smlsl2 v<eo5_r168_0>.2d, v<za0_r180_0>.4s, v<flip_zb2_r386_0>.4s
    smaddl x<shared1_r163_0>, w<la3_r89_1>, w<lb4_r154_0>, x<shared1_r158_0>
    ldp w<ha4_r220_0>, w<ha5_r220_1>, [x0, #112] // @slothy:reads=[m6] @slothy:writes=[m27]
    smlal v<share4_r330_0>.2d, v<a6_r85_0>.2s, v<b2_r33_0>.2s
    ldp w<hb0_r221_0>, w<hb1_r221_1>, [x0, #136] // @slothy:reads=[m3] @slothy:writes=[m28]
    ldp w<ha2_r219_0>, w<ha3_r219_1>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m29]
    smlsl v<eo5_r168_0>.2d, v<za0_r180_0>.2s, v<flip_zb2_r386_0>.2s
    smull x<shared5_r227_0>, w<ha5_r220_1>, w<hb0_r221_0>
    smlal2 v<share5_r380_0>.2d, v<a4_r54_0>.4s, v<flip_b4_r318_0>.4s
    smull2 v<eo18_r393_0>.2d, v<a3_r40_0>.4s, v<b5_r72_0>.4s
    ldp w<ha0_r218_0>, w<ha1_r218_1>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m30]
    smlsl2 v<share0_r174_0>.2d, v<za0_r180_0>.4s, v<zb2_r337_0>.4s
    smaddl x<shared4_r226_0>, w<ha4_r220_0>, w<hb0_r221_0>, x<shared4_r166_0>
    zip2 v<b6_r86_0>.2d, v<a6_r85_0>.2d, v<a6_r85_0>.2d
    smaddl x<shared1_r223_0>, w<ha0_r218_0>, w<hb1_r221_1>, x<shared1_r163_0>
    str q<projection8_r351_0>, [x0, #160] // @slothy:reads=[m21] @slothy:writes=[m26]
    smlal v<share5_r380_0>.2d, v<a5_r67_0>.2s, v<flip_b3_r263_0>.2s
    smaddl x<shared3_r225_0>, w<ha2_r219_0>, w<hb1_r221_1>, x<shared3_r165_0>
    smlal v<eo18_r393_0>.2d, v<a3_r40_0>.2s, v<b6_r86_0>.2s
    smlsl v<share0_r174_0>.2d, v<za1_r279_0>.2s, v<zb2_r337_0>.2s
    smlsl2 v<eo5_r168_0>.2d, v<za1_r279_0>.4s, v<flip_zb1_r325_0>.4s
    smaddl x<shared4_r231_0>, w<ha3_r219_1>, w<hb1_r221_1>, x<shared4_r226_0>
    smaddl x<shared5_r232_0>, w<ha4_r220_0>, w<hb1_r221_1>, x<shared5_r227_0>
    smlsl v<eo5_r168_0>.2d, v<za1_r279_0>.2s, v<flip_zb1_r325_0>.2s
    smaddl x<shared2_r224_0>, w<ha1_r218_1>, w<hb1_r221_1>, x<shared2_r164_0>
    smlsl2 v<share0_r174_0>.2d, v<za1_r279_0>.4s, v<zb1_r280_0>.4s
    ext v<flip_b5_r379_0>.16b, v<b5_r72_0>.16b, v<b5_r72_0>.16b, #8
    smlal2 v<eo18_r393_0>.2d, v<a4_r54_0>.4s, v<b4_r59_0>.4s
    smlal2 v<share5_r380_0>.2d, v<a5_r67_0>.4s, v<flip_b3_r263_0>.4s
    smlsl2 v<eo5_r168_0>.2d, v<za2_r336_0>.4s, v<flip_zb0_r270_0>.4s
    ldp w<hb2_r233_0>, w<hb3_r233_1>, [x0, #104] // @slothy:reads=[m6] @slothy:writes=[m31]
    smlsl v<share0_r174_0>.2d, v<a6_r85_0>.2s, v<zb0_r181_0>.2s
    smlal v<eo18_r393_0>.2d, v<a4_r54_0>.2s, v<b5_r72_0>.2s
    smaddl x<shared3_r230_0>, w<ha3_r219_1>, w<hb0_r221_0>, x<shared3_r225_0>
    smlal v<share5_r380_0>.2d, v<a3_r40_0>.2s, v<flip_b5_r379_0>.2s
    smaddl x<shared2_r229_0>, w<ha2_r219_0>, w<hb0_r221_0>, x<shared2_r224_0>
    smlal2 v<share5_r380_0>.2d, v<a3_r40_0>.4s, v<flip_b5_r379_0>.4s
    smaddl x<shared2_r234_0>, w<ha0_r218_0>, w<hb2_r233_0>, x<shared2_r229_0>
    smaddl x<shared4_r236_0>, w<ha2_r219_0>, w<hb2_r233_0>, x<shared4_r231_0>
    smaddl x<shared3_r235_0>, w<ha1_r218_1>, w<hb2_r233_0>, x<shared3_r230_0>
    smlsl v<share0_r174_0>.2d, v<za0_r180_0>.2s, v<b6_r86_0>.2s
    smlsl v<eo5_r168_0>.2d, v<za2_r336_0>.2s, v<flip_zb0_r270_0>.2s
    smlal2 v<eo18_r393_0>.2d, v<a5_r67_0>.4s, v<b3_r45_0>.4s
    smlsl v<share0_r174_0>.2d, v<za2_r336_0>.2s, v<zb1_r280_0>.2s
    smlal v<eo18_r393_0>.2d, v<a6_r85_0>.2s, v<b3_r45_0>.2s
    smaddl x<shared5_r237_0>, w<ha3_r219_1>, w<hb2_r233_0>, x<shared5_r232_0>
    add v<eo11_r407_0>.2d, v<eo5_r168_0>.2d, v<share5_r380_0>.2d
    smaddl x<shared4_r239_0>, w<ha1_r218_1>, w<hb3_r233_1>, x<shared4_r236_0>
    smaddl x<shared3_r238_0>, w<ha0_r218_0>, w<hb3_r233_1>, x<shared3_r235_0>
    smlsl2 v<share0_r174_0>.2d, v<za2_r336_0>.4s, v<zb0_r181_0>.4s
    smaddl x<shared5_r240_0>, w<ha2_r219_0>, w<hb3_r233_1>, x<shared5_r237_0>
    smlal v<eo18_r393_0>.2d, v<a5_r67_0>.2s, v<b4_r59_0>.2s
    smlal v<share5_r380_0>.2d, v<a6_r85_0>.2s, v<flip_b2_r167_0>.2s
    smlsl2 v<share1_r264_0>.2d, v<za0_r180_0>.4s, v<b6_r86_0>.4s
    smlal v<share4_r330_0>.2d, v<a2_r28_0>.2s, v<b6_r86_0>.2s
    smlal2 v<share5_r380_0>.2d, v<a2_r28_0>.4s, v<b6_r86_0>.4s
    ldp w<hb4_r241_0>, w<hb5_r241_1>, [x0, #120] // @slothy:reads=[m6] @slothy:writes=[m32]
    add v<eo12_r410_0>.2d, v<eo18_r393_0>.2d, v<share0_r174_0>.2d
    ext v<neighbor10_r411_0>.16b, v<eo10_r344_0>.16b, v<eo12_r410_0>.16b, #8
    smaddl x<shared5_r243_0>, w<ha0_r218_0>, w<hb5_r241_1>, x<shared5_r240_0>
    smlsl2 v<share1_r264_0>.2d, v<za1_r279_0>.4s, v<flip_zb2_r386_0>.4s
    smaddl x<shared1_r228_0>, w<ha1_r218_1>, w<hb0_r221_0>, x<shared1_r223_0>
    smaddl x<shared5_r244_0>, w<ha1_r218_1>, w<hb4_r241_0>, x<shared5_r243_0>
    add v<adj10_r412_0>.2d, v<eo11_r407_0>.2d, v<neighbor10_r411_0>.2d
    smaddl x<shared4_r242_0>, w<ha0_r218_0>, w<hb4_r241_0>, x<shared4_r239_0>
    smaddl x<shared0_r222_0>, w<ha0_r218_0>, w<hb0_r221_0>, x<shared0_r162_0>
    smlsl v<share1_r264_0>.2d, v<za1_r279_0>.2s, v<flip_zb2_r386_0>.2s
    ldp w<dzb0_r248_0>, w<dzb1_r248_1>, [x0, #56] // @slothy:reads=[m4] @slothy:writes=[m33]
    addp v<diag10_r413_0>.2d, v<eo10_r344_0>.2d, v<eo11_r407_0>.2d
    smlsl2 v<share1_r264_0>.2d, v<za2_r336_0>.4s, v<flip_zb1_r325_0>.4s
    ldp w<dza0_r245_0>, w<dza1_r245_1>, [x0, #48] // @slothy:reads=[m4] @slothy:writes=[m34]
    smull2 v<eo19_r442_0>.2d, v<a3_r40_0>.4s, v<b6_r86_0>.4s
    smsubl x<low0_r249_0>, w<dza0_r245_0>, w<dzb0_r248_0>, x<low0_r92_0>
    ext v<prev10_r414_0>.16b, v<adj8_r348_0>.16b, v<adj10_r412_0>.16b, #8
    sub v<projection10_r415_0>.2d, v<bias_r141_0>.2d, v<diag10_r413_0>.2d
    smlsl v<share1_r264_0>.2d, v<a6_r85_0>.2s, v<flip_zb0_r270_0>.2s
    smull2 v<eo20_r454_0>.2d, v<a4_r54_0>.4s, v<b5_r72_0>.4s
    smlsl2 v<share2_r273_0>.2d, v<za1_r279_0>.4s, v<zb2_r337_0>.4s
    ssra v<projection10_r415_0>.2d, v<prev10_r414_0>.2d, #30
    add x<left0_r255_0>, x<low0_r249_0>, x<shared0_r222_0>
    smlal v<eo19_r442_0>.2d, v<a5_r67_0>.2s, v<flip_b4_r318_0>.2s
    smlal2 v<eo19_r442_0>.2d, v<a5_r67_0>.4s, v<flip_b4_r318_0>.4s
    add x<pre6_r297_0>, x<left0_r255_0>, x<s5_r211_0>, asr #60
    ldp x<p6_r295_0>, x<p7_r295_1>, [x0, #144] // @slothy:reads=[m20] @slothy:writes=[m35]
    smlal v<eo20_r454_0>.2d, v<a4_r54_0>.2s, v<b6_r86_0>.2s
    smsubl x<low1_r250_0>, w<dza0_r245_0>, w<dzb1_r248_1>, x<low1_r98_0>
    shl v<bottom10_r417_0>.2d, v<adj10_r412_0>.2d, #34
    smlsl v<share2_r273_0>.2d, v<za1_r279_0>.2s, v<b6_r86_0>.2s
    smlsl2 v<share2_r273_0>.2d, v<za2_r336_0>.4s, v<zb1_r280_0>.4s
    smlal v<eo19_r442_0>.2d, v<a4_r54_0>.2s, v<flip_b5_r379_0>.2s
    adc x<s6_r298_0>, x<pre6_r297_0>, x<p6_r295_0>
    usra v<projection10_r415_0>.2d, v<bottom10_r417_0>.2d, #4
    smlal2 v<eo20_r454_0>.2d, v<a5_r67_0>.4s, v<b4_r59_0>.4s
    smsubl x<low1_r256_0>, w<dza1_r245_1>, w<dzb0_r248_0>, x<low1_r250_0>
    str q<projection10_r415_0>, [x0, #176] // @slothy:reads=[m24] @slothy:writes=[m37]
    smlal v<eo20_r454_0>.2d, v<a6_r85_0>.2s, v<b4_r59_0>.2s
    smlsl v<share2_r273_0>.2d, v<a6_r85_0>.2s, v<zb1_r280_0>.2s
    add x<left1_r262_0>, x<low1_r256_0>, x<shared1_r228_0>
    smlal v<eo19_r442_0>.2d, v<a6_r85_0>.2s, v<flip_b3_r263_0>.2s
    str x<s6_r298_0>, [x0, #47] // @slothy:reads=[m34] @slothy:writes=[m39]
    add x<s7_r296_0>, x<left1_r262_0>, x<p7_r295_1>
    ldr q<rows3_r466_0>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m36]
    lsr x<portion6_r300_0>, x<s6_r298_0>, #56
    ldp q<rows4_r467_0>, q<rows5_r467_1>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m38]
    addp v<rows6_r87_0>.4s, v<a6_r85_0>.4s, v<b6_r86_0>.4s
    adds x<packed6_r301_0>, x<portion6_r300_0>, x<s7_r296_0>, lsl #4
    trn2 v<b03_r468_0>.2d, v<rows3_r466_0>.2d, v<rows4_r467_0>.2d
    trn2 v<b46_r469_0>.2d, v<rows5_r467_1>.2d, v<rows6_r87_0>.2d
    ldp w<dza2_r246_0>, w<dza3_r246_1>, [x0, #64] // @slothy:reads=[m5] @slothy:writes=[m40]
    smsubl x<low2_r251_0>, w<dza1_r245_1>, w<dzb1_r248_1>, x<low2_r115_0>
    ext v<bridge_r470_0>.16b, v<b03_r468_0>.16b, v<b46_r469_0>.16b, #4
    smull2 v<corner0_r473_0>.2d, v<rows3_r466_0>.4s, v<rows6_r87_0>.s[0]
    str x<packed6_r301_0>, [x0, #54] // @slothy:reads=[m33,m34,m39]
    ldp w<dzb2_r303_0>, w<dzb3_r303_1>, [x0, #72] // @slothy:reads=[m5] @slothy:writes=[m41]
    smsubl x<low2_r257_0>, w<dza2_r246_0>, w<dzb0_r248_0>, x<low2_r251_0>
    smlal v<corner0_r473_0>.2d, v<bridge_r470_0>.2s, v<rows5_r467_1>.s[1]
    smsubl x<low3_r252_0>, w<dza2_r246_0>, w<dzb1_r248_1>, x<low3_r121_0>
    smlal2 v<corner0_r473_0>.2d, v<rows4_r467_0>.4s, v<rows5_r467_1>.s[0]
    smsubl x<low2_r304_0>, w<dza0_r245_0>, w<dzb2_r303_0>, x<low2_r257_0>
    add x<left2_r310_0>, x<low2_r304_0>, x<shared2_r234_0>
    smlal2 v<corner0_r473_0>.2d, v<bridge_r470_0>.4s, v<rows4_r467_0>.s[1]
    smsubl x<low3_r258_0>, w<dza3_r246_1>, w<dzb0_r248_0>, x<low3_r252_0>
    ldp x<p8_r356_0>, x<p9_r356_1>, [x0, #160] // @slothy:reads=[m26] @slothy:writes=[m42]
    ext v<tip_r471_0>.16b, v<b46_r469_0>.16b, v<b46_r469_0>.16b, #4
    add x<pre8_r358_0>, x<left2_r310_0>, x<s7_r296_0>, asr #60
    smsubl x<low3_r305_0>, w<dza1_r245_1>, w<dzb2_r303_0>, x<low3_r258_0>
    smlal2 v<corner0_r473_0>.2d, v<rows5_r467_1>.4s, v<rows4_r467_0>.s[0]
    adc x<s8_r359_0>, x<pre8_r358_0>, x<p8_r356_0>
    smsubl x<low3_r311_0>, w<dza0_r245_0>, w<dzb3_r303_1>, x<low3_r305_0>
    ushr v<limb6_r472_0>.2d, v<rows6_r87_0>.2d, #32
    smlal v<corner0_r473_0>.2d, v<tip_r471_0>.2s, v<rows3_r466_0>.s[1]
    str x<s8_r359_0>, [x0, #62] // @slothy:reads=[m33,m40] @slothy:writes=[m43]
    add x<left3_r317_0>, x<low3_r311_0>, x<shared3_r238_0>
    smlal v<corner0_r473_0>.2d, v<limb6_r472_0>.2s, v<rows3_r466_0>.s[0]
    lsr x<portion8_r361_0>, x<s8_r359_0>, #56
    ldp w<dza4_r247_0>, w<dza5_r247_1>, [x0, #80] // @slothy:reads=[m11] @slothy:writes=[m44]
    smsubl x<low4_r253_0>, w<dza3_r246_1>, w<dzb1_r248_1>, x<low4_r155_0>
    smull2 v<corner2_r480_0>.2d, v<rows4_r467_0>.4s, v<rows6_r87_0>.s[0]
    add x<s9_r357_0>, x<left3_r317_0>, x<p9_r356_1>
    adds x<packed8_r362_0>, x<portion8_r361_0>, x<s9_r357_0>, lsl #4
    smlal2 v<corner2_r480_0>.2d, v<bridge_r470_0>.4s, v<rows5_r467_1>.s[1]
    smsubl x<low4_r259_0>, w<dza4_r247_0>, w<dzb0_r248_0>, x<low4_r253_0>
    str x<packed8_r362_0>, [x0, #69] // @slothy:reads=[m40,m41,m43]
    smlal2 v<corner2_r480_0>.2d, v<rows5_r467_1>.4s, v<rows5_r467_1>.s[0]
    smsubl x<low4_r306_0>, w<dza1_r245_1>, w<dzb3_r303_1>, x<low4_r259_0>
    smsubl x<low4_r312_0>, w<dza2_r246_0>, w<dzb2_r303_0>, x<low4_r306_0>
    ldp w<dzb4_r364_0>, w<dzb5_r364_1>, [x0, #88] // @slothy:reads=[m11] @slothy:writes=[m45]
    smsubl x<low5_r254_0>, w<dza4_r247_0>, w<dzb1_r248_1>, x<low5_r161_0>
    smlal v<corner2_r480_0>.2d, v<tip_r471_0>.2s, v<rows4_r467_0>.s[1]
    smsubl x<low4_r365_0>, w<dza0_r245_0>, w<dzb4_r364_0>, x<low4_r312_0>
    smsubl x<low5_r260_0>, w<dza5_r247_1>, w<dzb0_r248_0>, x<low5_r254_0>
    smlal v<corner2_r480_0>.2d, v<limb6_r472_0>.2s, v<rows4_r467_0>.s[0]
    smsubl x<low5_r307_0>, w<dza2_r246_0>, w<dzb3_r303_1>, x<low5_r260_0>
    add x<left4_r371_0>, x<low4_r365_0>, x<shared4_r242_0>
    add v<corner2_r486_0>.2d, v<corner2_r480_0>.2d, v<bias_r141_0>.2d
    add v<corner0_r485_0>.2d, v<corner0_r473_0>.2d, v<bias_r141_0>.2d
    add x<pre10_r422_0>, x<left4_r371_0>, x<s9_r357_0>, asr #60
    ldr q<share3_r319_0>, [sp, #112] // @slothy:reads=[m23]
    smsubl x<low5_r313_0>, w<dza3_r246_1>, w<dzb2_r303_0>, x<low5_r307_0>
    smlal2 v<bias_r141_0>.2d, v<rows5_r467_1>.4s, v<rows6_r87_0>.s[0]
    smlal v<bias_r141_0>.2d, v<tip_r471_0>.2s, v<rows5_r467_1>.s[1]
    smlal v<eo20_r454_0>.2d, v<a5_r67_0>.2s, v<b5_r72_0>.2s
    smlsl v<share2_r273_0>.2d, v<za2_r336_0>.2s, v<zb2_r337_0>.2s
    smsubl x<low5_r366_0>, w<dza0_r245_0>, w<dzb5_r364_1>, x<low5_r313_0>
    ldp x<p10_r420_0>, x<p11_r420_1>, [x0, #176] // @slothy:reads=[m37] @slothy:writes=[m46]
    smlsl2 v<share3_r319_0>.2d, v<za1_r279_0>.4s, v<b6_r86_0>.4s
    adc x<s10_r423_0>, x<pre10_r422_0>, x<p10_r420_0>
    smlal v<bias_r141_0>.2d, v<limb6_r472_0>.2s, v<rows5_r467_1>.s[0]
    smlal2 v<eo19_r442_0>.2d, v<a4_r54_0>.4s, v<flip_b5_r379_0>.4s
    smlsl2 v<share3_r319_0>.2d, v<za2_r336_0>.4s, v<flip_zb2_r386_0>.4s
    add v<eo14_r465_0>.2d, v<eo20_r454_0>.2d, v<share2_r273_0>.2d
    smlsl v<share1_r264_0>.2d, v<za2_r336_0>.2s, v<flip_zb1_r325_0>.2s
    smsubl x<low5_r372_0>, w<dza1_r245_1>, w<dzb4_r364_0>, x<low5_r366_0>
    smsubl x<shared0_r261_0>, w<dza5_r247_1>, w<dzb1_r248_1>, x<shared0_r222_0>
    str x<s10_r423_0>, [x0, #77] // @slothy:reads=[m41,m44] @slothy:writes=[m47]
    ext v<neighbor12_r490_0>.16b, v<eo12_r410_0>.16b, v<eo14_r465_0>.16b, #8
    smlsl v<share3_r319_0>.2d, v<a6_r85_0>.2s, v<flip_zb1_r325_0>.2s
    add x<left5_r378_0>, x<low5_r372_0>, x<shared5_r244_0>
    add v<eo13_r464_0>.2d, v<eo19_r442_0>.2d, v<share1_r264_0>.2d
    smlsl v<share3_r319_0>.2d, v<za2_r336_0>.2s, v<flip_zb2_r386_0>.2s
    add v<adj12_r491_0>.2d, v<eo13_r464_0>.2d, v<neighbor12_r490_0>.2d
    smsubl x<shared0_r308_0>, w<dza3_r246_1>, w<dzb3_r303_1>, x<shared0_r261_0>
    smull2 v<eo21_r507_0>.2d, v<a4_r54_0>.4s, v<b6_r86_0>.4s
    smlsl2 v<share4_r330_0>.2d, v<za2_r336_0>.4s, v<zb2_r337_0>.4s
    add x<s11_r421_0>, x<left5_r378_0>, x<p11_r420_1>
    lsr x<portion10_r425_0>, x<s10_r423_0>, #56
    smsubl x<shared0_r314_0>, w<dza4_r247_0>, w<dzb2_r303_0>, x<shared0_r308_0>
    smull2 v<eo22_r515_0>.2d, v<a5_r67_0>.4s, v<b5_r72_0>.4s
    addp v<diag12_r492_0>.2d, v<eo12_r410_0>.2d, v<eo13_r464_0>.2d
    smlal2 v<eo21_r507_0>.2d, v<a5_r67_0>.4s, v<flip_b5_r379_0>.4s
    adds x<packed10_r426_0>, x<portion10_r425_0>, x<s11_r421_0>, lsl #4
    str x<packed10_r426_0>, [x0, #84] // @slothy:reads=[m44,m45,m47]
    smlal v<eo21_r507_0>.2d, v<a6_r85_0>.2s, v<flip_b4_r318_0>.2s
    smsubl x<shared1_r309_0>, w<dza4_r247_0>, w<dzb3_r303_1>, x<shared1_r228_0>
    ext v<prev12_r493_0>.16b, v<adj10_r412_0>.16b, v<adj12_r491_0>.16b, #8
    smsubl x<shared0_r367_0>, w<dza1_r245_1>, w<dzb5_r364_1>, x<shared0_r314_0>
    sub v<projection12_r494_0>.2d, v<corner0_r485_0>.2d, v<diag12_r492_0>.2d
    add v<eo16_r518_0>.2d, v<eo22_r515_0>.2d, v<share4_r330_0>.2d
    ssra v<projection12_r494_0>.2d, v<prev12_r493_0>.2d, #30
    smlal v<eo22_r515_0>.2d, v<a6_r85_0>.2s, v<b5_r72_0>.2s
    umov w<da12_r428_0>, v<rows6_r87_0>.s[0]
    smsubl x<shared2_r316_0>, w<dza5_r247_1>, w<dzb3_r303_1>, x<shared2_r234_0>
    smlal v<eo21_r507_0>.2d, v<a5_r67_0>.2s, v<flip_b5_r379_0>.2s
    smsubl x<shared0_r373_0>, w<dza2_r246_0>, w<dzb4_r364_0>, x<shared0_r367_0>
    smsubl x<shared1_r315_0>, w<dza5_r247_1>, w<dzb2_r303_0>, x<shared1_r309_0>
    smsubl x<shared0_r430_0>, w<da12_r428_0>, w<dzb0_r248_0>, x<shared0_r373_0>
    ext v<neighbor14_r521_0>.16b, v<eo14_r465_0>.16b, v<eo16_r518_0>.16b, #8
    smull v<eo23_r538_0>.2d, v<a6_r85_0>.2s, v<flip_b5_r379_0>.2s
    smsubl x<shared1_r368_0>, w<dza2_r246_0>, w<dzb5_r364_1>, x<shared1_r315_0>
    shl v<bottom12_r496_0>.2d, v<adj12_r491_0>.2d, #34
    smsubl x<shared3_r370_0>, w<dza4_r247_0>, w<dzb5_r364_1>, x<shared3_r238_0>
    smsubl x<shared2_r369_0>, w<dza3_r246_1>, w<dzb5_r364_1>, x<shared2_r316_0>
    smsubl x<shared4_r377_0>, w<dza5_r247_1>, w<dzb5_r364_1>, x<shared4_r242_0>
    add v<eo15_r517_0>.2d, v<eo21_r507_0>.2d, v<share3_r319_0>.2d
    smlal v<eo22_r515_0>.2d, v<a5_r67_0>.2s, v<b6_r86_0>.2s
    smlal2 v<eo23_r538_0>.2d, v<a5_r67_0>.4s, v<b6_r86_0>.4s
    usra v<projection12_r494_0>.2d, v<bottom12_r496_0>.2d, #4
    smsubl x<shared5_r440_0>, w<da12_r428_0>, w<dzb5_r364_1>, x<shared5_r244_0>
    add v<adj14_r522_0>.2d, v<eo15_r517_0>.2d, v<neighbor14_r521_0>.2d
    umov w<db12_r429_0>, v<rows6_r87_0>.s[2]
    smsubl x<shared5_r441_0>, w<dza5_r247_1>, w<db12_r429_0>, x<shared5_r440_0>
    smsubl x<shared3_r376_0>, w<dza5_r247_1>, w<dzb4_r364_0>, x<shared3_r370_0>
    smsubl x<shared0_r431_0>, w<dza0_r245_0>, w<db12_r429_0>, x<shared0_r430_0>
    ext v<neighbor16_r540_0>.16b, v<eo16_r518_0>.16b, v<eo18_r393_0>.16b, #8
    addp v<diag14_r523_0>.2d, v<eo14_r465_0>.2d, v<eo15_r517_0>.2d
    str q<projection12_r494_0>, [x0, #144] // @slothy:reads=[m35] @slothy:writes=[m48]
    addp v<diag16_r542_0>.2d, v<eo16_r518_0>.2d, v<share5_r380_0>.2d
    smsubl x<shared1_r374_0>, w<dza3_r246_1>, w<dzb4_r364_0>, x<shared1_r368_0>
    add x<pre12_r501_0>, x<shared0_r431_0>, x<s11_r421_0>, asr #60
    add v<adj16_r541_0>.2d, v<share5_r380_0>.2d, v<neighbor16_r540_0>.2d
    ext v<prev14_r524_0>.16b, v<adj12_r491_0>.16b, v<adj14_r522_0>.16b, #8
    ldp x<p12_r499_0>, x<p13_r499_1>, [x0, #144] // @slothy:reads=[m48] @slothy:writes=[m49]
    sub v<projection14_r525_0>.2d, v<corner2_r486_0>.2d, v<diag14_r523_0>.2d
    shl v<bottom14_r527_0>.2d, v<adj14_r522_0>.2d, #34
    smsubl x<shared1_r432_0>, w<da12_r428_0>, w<dzb1_r248_1>, x<shared1_r374_0>
    adc x<s12_r502_0>, x<pre12_r501_0>, x<p12_r499_0>
    ssra v<projection14_r525_0>.2d, v<prev14_r524_0>.2d, #30
    usra v<projection14_r525_0>.2d, v<bottom14_r527_0>.2d, #4
    str x<s12_r502_0>, [x0, #92] // @slothy:reads=[m29,m38,m45] @slothy:writes=[m50]
    smsubl x<shared1_r433_0>, w<dza1_r245_1>, w<db12_r429_0>, x<shared1_r432_0>
    add x<s13_r500_0>, x<shared1_r433_0>, x<p13_r499_1>
    sub v<projection16_r544_0>.2d, v<bias_r141_0>.2d, v<diag16_r542_0>.2d
    str q<projection14_r525_0>, [x0, #160] // @slothy:reads=[m42] @slothy:writes=[m51]
    ext v<prev16_r543_0>.16b, v<adj14_r522_0>.16b, v<adj16_r541_0>.16b, #8
    lsr x<portion12_r504_0>, x<s12_r502_0>, #56
    smsubl x<shared2_r375_0>, w<dza4_r247_0>, w<dzb4_r364_0>, x<shared2_r369_0>
    adds x<packed12_r505_0>, x<portion12_r504_0>, x<s13_r500_0>, lsl #4
    ssra v<projection16_r544_0>.2d, v<prev16_r543_0>.2d, #30
    smsubl x<shared2_r434_0>, w<da12_r428_0>, w<dzb2_r303_0>, x<shared2_r375_0>
    shl v<bottom16_r546_0>.2d, v<adj16_r541_0>.2d, #34
    smsubl x<shared2_r435_0>, w<dza2_r246_0>, w<db12_r429_0>, x<shared2_r434_0>
    str x<packed12_r505_0>, [x0, #99] // @slothy:reads=[m29,m31,m38,m50]
    usra v<projection16_r544_0>.2d, v<bottom16_r546_0>.2d, #4
    str q<projection16_r544_0>, [x0, #176] // @slothy:reads=[m46] @slothy:writes=[m53]
    add x<pre14_r532_0>, x<shared2_r435_0>, x<s13_r500_0>, asr #60
    ldp x<p14_r530_0>, x<p15_r530_1>, [x0, #160] // @slothy:reads=[m51] @slothy:writes=[m52]
    ext v<neighbor18_r557_0>.16b, v<eo18_r393_0>.16b, v<eo20_r454_0>.16b, #8
    adc x<s14_r533_0>, x<pre14_r532_0>, x<p14_r530_0>
    smsubl x<shared3_r436_0>, w<da12_r428_0>, w<dzb3_r303_1>, x<shared3_r376_0>
    str x<s14_r533_0>, [x0, #107] // @slothy:reads=[m27,m31,m38] @slothy:writes=[m54]
    add v<adj18_r558_0>.2d, v<eo19_r442_0>.2d, v<neighbor18_r557_0>.2d
    smsubl x<shared4_r438_0>, w<da12_r428_0>, w<dzb4_r364_0>, x<shared4_r377_0>
    smsubl x<shared3_r437_0>, w<dza3_r246_1>, w<db12_r429_0>, x<shared3_r436_0>
    lsr x<portion14_r535_0>, x<s14_r533_0>, #56
    add x<s15_r531_0>, x<shared3_r437_0>, x<p15_r530_1>
    addp v<diag18_r559_0>.2d, v<eo18_r393_0>.2d, v<eo19_r442_0>.2d
    smsubl x<shared4_r439_0>, w<dza4_r247_0>, w<db12_r429_0>, x<shared4_r438_0>
    adds x<packed14_r536_0>, x<portion14_r535_0>, x<s15_r531_0>, lsl #4
    add x<pre16_r551_0>, x<shared4_r439_0>, x<s15_r531_0>, asr #60
    sub v<projection18_r561_0>.2d, v<corner0_r485_0>.2d, v<diag18_r559_0>.2d
    ext v<prev18_r560_0>.16b, v<adj16_r541_0>.16b, v<adj18_r558_0>.16b, #8
    str x<packed14_r536_0>, [x0, #114] // @slothy:reads=[m27,m32,m38,m54]
    ssra v<projection18_r561_0>.2d, v<prev18_r560_0>.2d, #30
    ldp x<p16_r549_0>, x<p17_r549_1>, [x0, #176] // @slothy:reads=[m53] @slothy:writes=[m55]
    adc x<s16_r552_0>, x<pre16_r551_0>, x<p16_r549_0>
    shl v<bottom18_r563_0>.2d, v<adj18_r558_0>.2d, #34
    usra v<projection18_r561_0>.2d, v<bottom18_r563_0>.2d, #4
    str x<s16_r552_0>, [x0, #122] // @slothy:reads=[m30,m32,m36,m38] @slothy:writes=[m56]
    lsr x<portion16_r554_0>, x<s16_r552_0>, #56
    add x<s17_r550_0>, x<shared5_r441_0>, x<p17_r549_1>
    str q<projection18_r561_0>, [x0, #144] // @slothy:reads=[m49] @slothy:writes=[m57]
    adds x<packed16_r555_0>, x<portion16_r554_0>, x<s17_r550_0>, lsl #4
    ext v<neighbor20_r573_0>.16b, v<eo20_r454_0>.16b, v<eo22_r515_0>.16b, #8
    add v<adj20_r574_0>.2d, v<eo21_r507_0>.2d, v<neighbor20_r573_0>.2d
    str x<packed16_r555_0>, [x0, #129] // @slothy:reads=[m28,m30,m36,m56]
    asr x<pre18_r567_0>, x<s17_r550_0>, #60
    addp v<diag20_r575_0>.2d, v<eo20_r454_0>.2d, v<eo21_r507_0>.2d
    ldp x<p18_r566_0>, x<s19_r566_1>, [x0, #144] // @slothy:reads=[m57] @slothy:writes=[m58]
    smull v<eo24_r589_0>.2d, v<a6_r85_0>.2s, v<b6_r86_0>.2s
    adc x<s18_r568_0>, x<pre18_r567_0>, x<p18_r566_0>
    ext v<prev20_r576_0>.16b, v<adj18_r558_0>.16b, v<adj20_r574_0>.16b, #8
    sub v<projection20_r577_0>.2d, v<corner2_r486_0>.2d, v<diag20_r575_0>.2d
    shl v<bottom20_r579_0>.2d, v<adj20_r574_0>.2d, #34
    str x<s18_r568_0>, [x0, #137] // @slothy:reads=[m28,m36,m58] @slothy:writes=[m59]
    ssra v<projection20_r577_0>.2d, v<prev20_r576_0>.2d, #30
    usra v<projection20_r577_0>.2d, v<bottom20_r579_0>.2d, #4
    lsr x<portion18_r570_0>, x<s18_r568_0>, #56
    adds x<packed18_r571_0>, x<portion18_r570_0>, x<s19_r566_1>, lsl #4
    ext v<neighbor22_r590_0>.16b, v<eo22_r515_0>.16b, v<eo24_r589_0>.16b, #8
    str x<packed18_r571_0>, [x0, #144] // @slothy:reads=[m58,m59]
    str q<projection20_r577_0>, [x0, #160] // @slothy:reads=[m52] @slothy:writes=[m60]
    add v<adj22_r591_0>.2d, v<eo23_r538_0>.2d, v<neighbor22_r590_0>.2d
    addp v<diag22_r592_0>.2d, v<eo22_r515_0>.2d, v<eo23_r538_0>.2d
    asr x<pre20_r583_0>, x<s19_r566_1>, #60
    ldp x<p20_r582_0>, x<s21_r582_1>, [x0, #160] // @slothy:reads=[m60] @slothy:writes=[m61]
    sub v<projection22_r594_0>.2d, v<bias_r141_0>.2d, v<diag22_r592_0>.2d
    adc x<s20_r584_0>, x<pre20_r583_0>, x<p20_r582_0>
    ext v<prev22_r593_0>.16b, v<adj20_r574_0>.16b, v<adj22_r591_0>.16b, #8
    ssra v<projection22_r594_0>.2d, v<prev22_r593_0>.2d, #30
    str x<s20_r584_0>, [x0, #152] // @slothy:reads=[m58] @slothy:writes=[m62]
    shl v<bottom22_r596_0>.2d, v<adj22_r591_0>.2d, #34
    lsr x<portion20_r586_0>, x<s20_r584_0>, #56
    usra v<projection22_r594_0>.2d, v<bottom22_r596_0>.2d, #4
    adds x<packed20_r587_0>, x<portion20_r586_0>, x<s21_r582_1>, lsl #4
    str x<packed20_r587_0>, [x0, #159] // @slothy:reads=[m61,m62]
    str q<projection22_r594_0>, [x0, #176] // @slothy:reads=[m55] @slothy:writes=[m63]
    asr x<pre22_r600_0>, x<s21_r582_1>, #60
    ldp x<p22_r599_0>, x<s23_r599_1>, [x0, #176] // @slothy:reads=[m63] @slothy:writes=[m64]
    adc x<s22_r601_0>, x<pre22_r600_0>, x<p22_r599_0>
    str x<s22_r601_0>, [x0, #167] // @slothy:reads=[m61] @slothy:writes=[m65]
    lsr x<portion22_r603_0>, x<s22_r601_0>, #56
    smull x<highest_r606_0>, w<da12_r428_0>, w<db12_r429_0>
    adds x<packed22_r604_0>, x<portion22_r603_0>, x<s23_r599_1>, lsl #4
    str x<packed22_r604_0>, [x0, #174] // @slothy:reads=[m61,m64,m65]
    umov x<last_e_r607_0>, v<eo24_r589_0>.d[0]
    sub x<last_c_r610_0>, x<highest_r606_0>, x<last_e_r607_0>
    umov x<last_o_r608_0>, v<eo24_r589_0>.d[1]
    sub x<last_c_r611_0>, x<last_c_r610_0>, x<last_o_r608_0>
    umov x<last_adj_r609_0>, v<adj22_r591_0>.d[1]
    asr x<quot23_r613_0>, x<s23_r599_1>, #60
    add x<top_r612_0>, x<last_c_r611_0>, x<last_adj_r609_0>, asr #30
    adc x<s24_r614_0>, x<top_r612_0>, x<quot23_r613_0>
    str w<s24_r614_0>, [x0, #182] // @slothy:reads=[m64] @slothy:writes=[m66]
    asr x<tail_word_r616_0>, x<s24_r614_0>, #16
    add x<joined_r617_0>, x<tail_word_r616_0>, x<last_o_r608_0>, lsl #14
    str x<joined_r617_0>, [x0, #184] // @slothy:reads=[m64,m66]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #128
    ret
.size mul768, .-mul768

.section .rodata
.p2align 4
.Lfirst_hi:
    .word 9, 11, 13, 15
.Lmid_lo:
    .word -25, -23, -21, -19
.Lpairbias:
    .word 0, -2147483648, -8, -1
.section .note.GNU-stack,"",%progbits
