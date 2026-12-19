// @id: mull_768bits__40
// @tags: karatsuba, signed-radix30, odd-first, neon, manual-stack
// @parent: mull_768bits__38
// @note: Seed both projections with the same biased upper triangle, fuse incoming quotients and use lane mask 0x0.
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
// Save the ABI in [0,112). The frame has no scratch slots.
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
.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
    sub sp, sp, #112
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp d8, d9, [sp, #48]
    stp d10, d11, [sp, #64]
    stp d12, d13, [sp, #80]
    stp d14, d15, [sp, #96]
slothy_zone0_begin:
// CFGpreprocessor v1 input=3a5aaf55ade15d13cba10f87a37692b774d7cc18d5cb5658180841a656ad319f preset=gq1 seed=12 iterations=0 latency=0 contention=0 ooo=0 rob=off
    ldr q<words_dag2>, [x1]
    ldr q<first_hi>, .Lfirst_hi
    ext v<lower_dag3>.16b, v<first_hi>.16b, v<words_dag2>.16b, #12
    ldr q<mid_lo>, .Lmid_lo
    ldr q<lower_dag13>, [x1, #11]
    ushl v<hi_dag5>.4s, v<words_dag2>.4s, v<first_hi>.4s
    urshl v<a0>.4s, v<lower_dag3>.4s, v<mid_lo>.4s
    ldr q<upper_dag14>, [x1, #15]
    urshl v<a1>.4s, v<lower_dag13>.4s, v<mid_lo>.4s
    ushl v<hi_dag16>.4s, v<upper_dag14>.4s, v<first_hi>.4s
    ssra v<a0>.4s, v<hi_dag5>.4s, #2
    ldr q<words>, [x2]
    ssra v<a1>.4s, v<hi_dag16>.4s, #2
    ext v<lower_dag8>.16b, v<first_hi>.16b, v<words>.16b, #12
    ldr q<upper_dag19>, [x2, #15]
    ldr q<lower_dag18>, [x2, #11]
    urshl v<b0>.4s, v<lower_dag8>.4s, v<mid_lo>.4s
    ushl v<hi_dag10>.4s, v<words>.4s, v<first_hi>.4s
    urshl v<b1>.4s, v<lower_dag18>.4s, v<mid_lo>.4s
    ushl v<hi_dag21>.4s, v<upper_dag19>.4s, v<first_hi>.4s
    ssra v<b1>.4s, v<hi_dag21>.4s, #2
    ssra v<b0>.4s, v<hi_dag10>.4s, #2
    addp v<rows0>.4s, v<a0>.4s, v<b0>.4s
    addp v<rows1>.4s, v<a1>.4s, v<b1>.4s
    str q<rows1>, [x0, #160] // @slothy:writes=[m1]
    str q<rows0>, [x0, #144] // @slothy:writes=[m0]
    ldr q<upper_dag27>, [x1, #30]
    ldr q<lower_dag26>, [x1, #26]
    urshl v<a2>.4s, v<lower_dag26>.4s, v<mid_lo>.4s
    ushl v<hi_dag29>.4s, v<upper_dag27>.4s, v<first_hi>.4s
    ssra v<a2>.4s, v<hi_dag29>.4s, #2
    ldr q<upper_dag32>, [x2, #30]
    ldr q<lower_dag31>, [x2, #26]
    ushl v<hi_dag34>.4s, v<upper_dag32>.4s, v<first_hi>.4s
    urshl v<b2>.4s, v<lower_dag31>.4s, v<mid_lo>.4s
    ssra v<b2>.4s, v<hi_dag34>.4s, #2
    addp v<rows2>.4s, v<a2>.4s, v<b2>.4s
    str q<rows2>, [x0, #176] // @slothy:writes=[m2]
    ldr q<lower_dag38>, [x1, #41]
    ldr q<upper_dag39>, [x1, #45]
    urshl v<a3>.4s, v<lower_dag38>.4s, v<mid_lo>.4s
    ushl v<hi_dag41>.4s, v<upper_dag39>.4s, v<first_hi>.4s
    ssra v<a3>.4s, v<hi_dag41>.4s, #2
    ldr q<lower_dag43>, [x2, #41]
    ldr q<upper_dag44>, [x2, #45]
    urshl v<b3>.4s, v<lower_dag43>.4s, v<mid_lo>.4s
    ushl v<hi_dag46>.4s, v<upper_dag44>.4s, v<first_hi>.4s
    ssra v<b3>.4s, v<hi_dag46>.4s, #2
    addp v<rows3_dag48>.4s, v<a3>.4s, v<b3>.4s
    str q<rows3_dag48>, [x0, #128] // @slothy:writes=[m3]
    sub v<diff_dag50>.4s, v<rows3_dag48>.4s, v<rows0>.4s
    str q<diff_dag50>, [x0, #48] // @slothy:writes=[m4]
    ldr q<upper_dag53>, [x1, #60]
    ldr q<lower_dag52>, [x1, #56]
    ushl v<hi_dag55>.4s, v<upper_dag53>.4s, v<first_hi>.4s
    urshl v<a4>.4s, v<lower_dag52>.4s, v<mid_lo>.4s
    ssra v<a4>.4s, v<hi_dag55>.4s, #2
    ldr q<upper_dag58>, [x2, #60]
    ldr q<lower_dag57>, [x2, #56]
    urshl v<b4>.4s, v<lower_dag57>.4s, v<mid_lo>.4s
    ushl v<hi_dag60>.4s, v<upper_dag58>.4s, v<first_hi>.4s
    ssra v<b4>.4s, v<hi_dag60>.4s, #2
    addp v<rows4_dag62>.4s, v<a4>.4s, v<b4>.4s
    sub v<diff_dag63>.4s, v<rows4_dag62>.4s, v<rows1>.4s
    str q<diff_dag63>, [x0, #64] // @slothy:writes=[m5]
    ldr q<lower_dag65>, [x1, #71]
    ldr q<upper_dag66>, [x1, #75]
    ushl v<hi_dag68>.4s, v<upper_dag66>.4s, v<first_hi>.4s
    urshl v<a5>.4s, v<lower_dag65>.4s, v<mid_lo>.4s
    ldr q<upper>, [x2, #75]
    ssra v<a5>.4s, v<hi_dag68>.4s, #2
    ushl v<hi>.4s, v<upper>.4s, v<first_hi>.4s
    smull2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    ldr q<lower>, [x2, #71]
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    ext v<flip_b0>.16b, v<b0>.16b, v<b0>.16b, #8
    urshl v<b5>.4s, v<lower>.4s, v<mid_lo>.4s
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    smlal v<eo2>.2d, v<a1>.2s, v<b0>.2s
    smull2 v<eo1>.2d, v<a0>.4s, v<flip_b0>.4s

    // Correct and pack chunks 0 and 1.
    ext v<neighbor0>.16b, v<eo0>.16b, v<eo2>.16b, #8
    smlal v<eo1>.2d, v<a0>.2s, v<flip_b0>.2s
    addp v<diag0>.2d, v<eo0>.2d, v<eo1>.2d
    add v<adj0>.2d, v<eo1>.2d, v<neighbor0>.2d
    ldr q<bias>, .Lpairbias
    sub v<projection0>.2d, v<bias>.2d, v<diag0>.2d
    zip1 v<prev0>.2d, v<eo0>.2d, v<adj0>.2d
    ssra v<projection0>.2d, v<prev0>.2d, #30
    shl v<bottom0>.2d, v<adj0>.2d, #34
    ext v<flip_b1>.16b, v<b1>.16b, v<b1>.16b, #8
    ssra v<b5>.4s, v<hi>.4s, #2
    usra v<projection0>.2d, v<bottom0>.2d, #4
    smull v<eo5>.2d, v<a1>.2s, v<flip_b1>.2s
    smull2 v<eo4>.2d, v<a0>.4s, v<b1>.4s
    addp v<rows5_dag75>.4s, v<a5>.4s, v<b5>.4s
    smlal v<eo4>.2d, v<a0>.2s, v<b2>.2s
    smlal2 v<eo5>.2d, v<a1>.4s, v<flip_b1>.4s
    stp q<rows4_dag62>, q<rows5_dag75>, [x0, #96] // @slothy:writes=[m6]
    ldp w<la2>, w<la3>, [x0, #160] // @slothy:reads=[m1] @slothy:writes=[m9]
    smlal2 v<eo4>.2d, v<a1>.4s, v<b0>.4s
    smull v<eo3>.2d, v<a1>.2s, v<flip_b0>.2s
    sub v<diff>.4s, v<rows5_dag75>.4s, v<rows2>.4s
    ldp w<la4>, w<la5>, [x0, #176] // @slothy:reads=[m2] @slothy:writes=[m10]
    ldp w<lb0>, w<lb1>, [x0, #152] // @slothy:reads=[m0] @slothy:writes=[m11]
    smlal v<eo5>.2d, v<a2>.2s, v<flip_b0>.2s
    ldp w<la0>, w<la1>, [x0, #144] // @slothy:reads=[m0] @slothy:writes=[m8]
    smlal v<eo4>.2d, v<a2>.2s, v<b0>.2s
    smull x<low3_dag95>, w<la2>, w<lb1>
    smull x<low4_dag96>, w<la3>, w<lb1>
    smlal2 v<eo5>.2d, v<a2>.4s, v<flip_b0>.4s
    str q<diff>, [x0, #80] // @slothy:writes=[m7]
    smull x<low2_dag94>, w<la1>, w<lb1>
    smull x<low5_dag97>, w<la4>, w<lb1>
    smlal2 v<eo3>.2d, v<a1>.4s, v<flip_b0>.4s
    smull x<low1_dag93>, w<la0>, w<lb1>
    smaddl x<low1_dag98>, w<la1>, w<lb0>, x<low1_dag93>
    smlal v<eo3>.2d, v<a0>.2s, v<flip_b1>.2s
    smaddl x<low5_dag102>, w<la5>, w<lb0>, x<low5_dag97>
    smull x<low0_dag92>, w<la0>, w<lb0>
    smaddl x<low3_dag100>, w<la3>, w<lb0>, x<low3_dag95>
    ldr d<tb>, [x2, #88]
    smaddl x<low2_dag99>, w<la2>, w<lb0>, x<low2_dag94>
    smull2 v<share0>.2d, v<a1>.4s, v<b1>.4s
    smaddl x<low4_dag101>, w<la4>, w<lb0>, x<low4_dag96>
    smlal v<eo4>.2d, v<a1>.2s, v<b1>.2s
    ldr d<ta>, [x1, #88]
    smlal2 v<eo3>.2d, v<a0>.4s, v<flip_b1>.4s
    umov x<e0>, v<eo0>.d[0]

    // Correct and pack chunks 2 and 3.
    ext v<neighbor2>.16b, v<eo2>.16b, v<eo4>.16b, #8
    smlal v<share0>.2d, v<a1>.2s, v<b2>.2s
    str q<projection0>, [x0, #144] // @slothy:reads=[m8,m11] @slothy:writes=[m14]
    smlal2 v<share0>.2d, v<a0>.4s, v<b2>.4s
    addp v<diag2>.2d, v<eo2>.2d, v<eo3>.2d
    ext v<flip_b2>.16b, v<b2>.16b, v<b2>.16b, #8
    lsr x<first16>, x<e0>, #14
    add v<adj2>.2d, v<eo3>.2d, v<neighbor2>.2d
    smlal v<share0>.2d, v<a2>.2s, v<b1>.2s
    ext v<prev2>.16b, v<adj0>.16b, v<adj2>.16b, #8
    sub v<projection2>.2d, v<bias>.2d, v<diag2>.2d
    smlal v<eo5>.2d, v<a0>.2s, v<flip_b2>.2s
    str w<first16>, [x0, #0] // @slothy:writes=[m12]
    ssra v<projection2>.2d, v<prev2>.2d, #30
    ldp w<lb2>, w<lb3>, [x0, #168] // @slothy:reads=[m1] @slothy:writes=[m13]
    smlal2 v<eo5>.2d, v<a0>.4s, v<flip_b2>.4s
    smlal2 v<share0>.2d, v<a2>.4s, v<b0>.4s
    sub v<za0>.4s, v<a3>.4s, v<a0>.4s
    smaddl x<low3_dag116>, w<la0>, w<lb3>, x<low3_dag100>
    smull x<shared1_dag120>, w<la4>, w<lb3>
    sub v<zb0>.4s, v<b3>.4s, v<b0>.4s
    smull x<shared0_dag103>, w<la5>, w<lb1>
    smaddl x<low5_dag118>, w<la2>, w<lb3>, x<low5_dag102>
    smaddl x<low4_dag117>, w<la1>, w<lb3>, x<low4_dag101>
    shl v<bottom2>.2d, v<adj2>.2d, #34
    smaddl x<shared1_dag125>, w<la5>, w<lb2>, x<shared1_dag120>
    smaddl x<low5_dag123>, w<la3>, w<lb2>, x<low5_dag118>
    smlal v<share0>.2d, v<a3>.2s, v<b3>.2s
    usra v<projection2>.2d, v<bottom2>.2d, #4
    smaddl x<low3_dag121>, w<la1>, w<lb2>, x<low3_dag116>
    smlsl v<eo0>.2d, v<za0>.2s, v<zb0>.2s
    smaddl x<shared0_dag119>, w<la4>, w<lb2>, x<shared0_dag103>
    smaddl x<low4_dag122>, w<la2>, w<lb2>, x<low4_dag117>
    smaddl x<low2_dag115>, w<la0>, w<lb2>, x<low2_dag99>
    str q<projection2>, [x0, #160] // @slothy:reads=[m9,m13] @slothy:writes=[m18]
    add v<eo6>.2d, v<eo0>.2d, v<share0>.2d
    ldp x<p0>, x<p1>, [x0, #144] // @slothy:reads=[m14] @slothy:writes=[m15]

    // Correct and pack chunks 4 and 5.
    ext v<neighbor4>.16b, v<eo4>.16b, v<eo6>.16b, #8
    add x<s0>, x<low0_dag92>, x<p0>
    str x<s0>, [x0, #2] // @slothy:reads=[m12] @slothy:writes=[m16]
    addp v<diag4>.2d, v<eo4>.2d, v<eo5>.2d
    add v<adj4>.2d, v<eo5>.2d, v<neighbor4>.2d
    lsr x<portion0>, x<s0>, #56
    add x<s1>, x<low1_dag98>, x<p1>
    ext v<prev4>.16b, v<adj2>.16b, v<adj4>.16b, #8
    sub v<projection4>.2d, v<bias>.2d, v<diag4>.2d
    adds x<packed0>, x<portion0>, x<s1>, lsl #4
    ssra v<projection4>.2d, v<prev4>.2d, #30
    str x<packed0>, [x0, #9] // @slothy:reads=[m16]
    shl v<bottom4>.2d, v<adj4>.2d, #34
    ldp w<lb4>, w<lb5>, [x0, #184] // @slothy:reads=[m2] @slothy:writes=[m17]
    usra v<projection4>.2d, v<bottom4>.2d, #4
    str q<projection4>, [x0, #176] // @slothy:reads=[m10,m17] @slothy:writes=[m21]
    ext v<flip_b3>.16b, v<b3>.16b, v<b3>.16b, #8
    smull v<share1>.2d, v<a2>.2s, v<flip_b1>.2s
    smull2 v<share2>.2d, v<a3>.4s, v<b3>.4s
    smlal v<share2>.2d, v<a4>.2s, v<b3>.2s
    smlal v<share1>.2d, v<a3>.2s, v<flip_b3>.2s
    smlal2 v<share1>.2d, v<a3>.4s, v<flip_b3>.4s
    smlal2 v<share2>.2d, v<a1>.4s, v<b2>.4s
    smlal v<share1>.2d, v<a1>.2s, v<flip_b2>.2s
    smlal v<share2>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<share2>.2d, v<a2>.4s, v<b1>.4s
    smlal2 v<share1>.2d, v<a2>.4s, v<flip_b1>.4s
    smlsl2 v<eo2>.2d, v<za0>.4s, v<zb0>.4s
    sub v<zb1>.4s, v<b4>.4s, v<b1>.4s
    smlal2 v<share1>.2d, v<a1>.4s, v<flip_b2>.4s
    smlsl v<eo2>.2d, v<za0>.2s, v<zb1>.2s
    ext v<flip_zb0>.16b, v<zb0>.16b, v<zb0>.16b, #8
    sub v<za1>.4s, v<a4>.4s, v<a1>.4s
    smlal v<share2>.2d, v<a3>.2s, v<b4>.2s
    smlsl v<eo2>.2d, v<za1>.2s, v<zb0>.2s
    smlsl2 v<eo1>.2d, v<za0>.4s, v<flip_zb0>.4s
    smlsl v<eo1>.2d, v<za0>.2s, v<flip_zb0>.2s
    add v<eo8>.2d, v<eo2>.2d, v<share2>.2d

    // Correct and pack chunks 6 and 7.
    ext v<neighbor6>.16b, v<eo6>.16b, v<eo8>.16b, #8
    add v<eo7>.2d, v<eo1>.2d, v<share1>.2d
    add v<adj6>.2d, v<eo7>.2d, v<neighbor6>.2d
    addp v<diag6>.2d, v<eo6>.2d, v<eo7>.2d
    ext v<prev6>.16b, v<adj4>.16b, v<adj6>.16b, #8
    sub v<projection6>.2d, v<bias>.2d, v<diag6>.2d
    ssra v<projection6>.2d, v<prev6>.2d, #30
    smaddl x<shared0_dag124>, w<la3>, w<lb3>, x<shared0_dag119>
    shl v<bottom6>.2d, v<adj6>.2d, #34
    smaddl x<shared1_dag158>, w<la2>, w<lb5>, x<shared1_dag125>
    smull2 v<share4>.2d, v<a3>.4s, v<b4>.4s
    smull x<shared2_dag126>, w<la5>, w<lb3>
    smaddl x<shared0_dag157>, w<la2>, w<lb4>, x<shared0_dag124>
    smlal v<share4>.2d, v<a3>.2s, v<b5>.2s
    usra v<projection6>.2d, v<bottom6>.2d, #4
    smaddl x<shared2_dag159>, w<la4>, w<lb4>, x<shared2_dag126>
    smull x<shared3_dag160>, w<la5>, w<lb4>
    smaddl x<low5_dag156>, w<la1>, w<lb4>, x<low5_dag123>
    smlal2 v<share4>.2d, v<a4>.4s, v<b3>.4s
    smaddl x<shared0_dag162>, w<la1>, w<lb5>, x<shared0_dag157>
    smaddl x<low5_dag161>, w<la0>, w<lb5>, x<low5_dag156>
    smull v<share3>.2d, v<a4>.2s, v<flip_b3>.2s
    smaddl x<shared3_dag165>, w<la4>, w<lb5>, x<shared3_dag160>
    smaddl x<shared2_dag164>, w<la3>, w<lb5>, x<shared2_dag159>
    smull x<shared4_dag166>, w<la5>, w<lb5>
    smlsl2 v<eo4>.2d, v<za0>.4s, v<zb1>.4s
    smlal2 v<share3>.2d, v<a4>.4s, v<flip_b3>.4s
    smlal v<share4>.2d, v<a4>.2s, v<b4>.2s
    add x<pre2>, x<low2_dag115>, x<s1>, asr #60
    smlsl v<eo4>.2d, v<za1>.2s, v<zb1>.2s
    smlal v<share3>.2d, v<a2>.2s, v<flip_b2>.2s
    smlal2 v<share4>.2d, v<a2>.4s, v<b2>.4s
    ldp x<p2>, x<p3>, [x0, #160] // @slothy:reads=[m18] @slothy:writes=[m19]
    sub v<zb2>.4s, v<b5>.4s, v<b2>.4s
    smlal2 v<share3>.2d, v<a2>.4s, v<flip_b2>.4s
    smlsl2 v<eo4>.2d, v<za1>.4s, v<zb0>.4s
    str q<projection6>, [x0, #144] // @slothy:reads=[m15] @slothy:writes=[m34]
    smlsl v<eo3>.2d, v<za1>.2s, v<flip_zb0>.2s
    adc x<s2>, x<pre2>, x<p2>
    smlsl v<eo4>.2d, v<za0>.2s, v<zb2>.2s
    str x<s2>, [x0, #17] // @slothy:writes=[m20]
    ext v<flip_b4>.16b, v<b4>.16b, v<b4>.16b, #8
    ext v<flip_zb1>.16b, v<zb1>.16b, v<zb1>.16b, #8
    smlsl2 v<eo3>.2d, v<za1>.4s, v<flip_zb0>.4s
    sub v<za2>.4s, v<a5>.4s, v<a2>.4s
    smlsl v<eo3>.2d, v<za0>.2s, v<flip_zb1>.2s
    smlsl v<eo4>.2d, v<za2>.2s, v<zb0>.2s
    lsr x<portion2>, x<s2>, #56
    smlal v<share4>.2d, v<a5>.2s, v<b3>.2s
    add x<s3>, x<low3_dag121>, x<p3>
    smlal v<share3>.2d, v<a3>.2s, v<flip_b4>.2s
    smlal2 v<share3>.2d, v<a3>.4s, v<flip_b4>.4s
    adds x<packed2>, x<portion2>, x<s3>, lsl #4
    smlsl2 v<eo3>.2d, v<za0>.4s, v<flip_zb1>.4s
    add v<eo10>.2d, v<eo4>.2d, v<share4>.2d
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    smaddl x<low4_dag155>, w<la0>, w<lb4>, x<low4_dag122>
    str x<packed2>, [x0, #24] // @slothy:reads=[m20]
    add v<eo9>.2d, v<eo3>.2d, v<share3>.2d

    // Correct and pack chunks 8 and 9.
    ext v<neighbor8>.16b, v<eo8>.16b, v<eo10>.16b, #8
    ldp x<p4>, x<p5>, [x0, #176] // @slothy:reads=[m21] @slothy:writes=[m22]
    add x<pre4>, x<low4_dag155>, x<s3>, asr #60
    add v<adj8>.2d, v<eo9>.2d, v<neighbor8>.2d
    ushr v<te>.2d, v<tails>.2d, #7
    ushr v<to>.2d, v<tails>.2d, #37
    addp v<diag8>.2d, v<eo8>.2d, v<eo9>.2d
    adc x<s4>, x<pre4>, x<p4>
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    ext v<prev8>.16b, v<adj6>.16b, v<adj8>.16b, #8
    sub v<projection8>.2d, v<bias>.2d, v<diag8>.2d
    str x<s4>, [x0, #32] // @slothy:writes=[m23]
    srshr v<a6>.4s, v<windows>.4s, #2
    ssra v<projection8>.2d, v<prev8>.2d, #30
    lsr x<portion4>, x<s4>, #56
    add x<s5>, x<low5_dag161>, x<p5>
    smlsl2 v<share0>.2d, v<za0>.4s, v<zb2>.4s
    zip2 v<b6>.2d, v<a6>.2d, v<a6>.2d
    adds x<packed4>, x<portion4>, x<s5>, lsl #4
    smull2 v<eo18>.2d, v<a3>.4s, v<b5>.4s
    shl v<bottom8>.2d, v<adj8>.2d, #34
    str x<packed4>, [x0, #39] // @slothy:reads=[m23]
    ldp w<ha4>, w<ha5>, [x0, #112] // @slothy:reads=[m6] @slothy:writes=[m26]
    ldp w<hb0>, w<hb1>, [x0, #136] // @slothy:reads=[m3] @slothy:writes=[m27]
    smaddl x<shared1_dag163>, w<la3>, w<lb4>, x<shared1_dag158>
    usra v<projection8>.2d, v<bottom8>.2d, #4
    smlsl v<share0>.2d, v<za1>.2s, v<zb2>.2s
    smlal v<eo18>.2d, v<a3>.2s, v<b6>.2s
    ext v<flip_zb2>.16b, v<zb2>.16b, v<zb2>.16b, #8
    ldp w<ha2>, w<ha3>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m25]
    smlsl2 v<share0>.2d, v<za1>.4s, v<zb1>.4s
    ldp w<ha0>, w<ha1>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m24]
    smlal2 v<eo18>.2d, v<a4>.4s, v<b4>.4s
    smull v<share5>.2d, v<a4>.2s, v<flip_b4>.2s
    smull x<shared5_dag227>, w<ha5>, w<hb0>
    smaddl x<shared4_dag226>, w<ha4>, w<hb0>, x<shared4_dag166>
    smlsl2 v<eo5>.2d, v<za0>.4s, v<flip_zb2>.4s
    smlal v<eo18>.2d, v<a4>.2s, v<b5>.2s
    smaddl x<shared3_dag225>, w<ha2>, w<hb1>, x<shared3_dag165>
    smlsl v<share0>.2d, v<a6>.2s, v<zb0>.2s
    smaddl x<shared5_dag232>, w<ha4>, w<hb1>, x<shared5_dag227>
    smlal2 v<share5>.2d, v<a4>.4s, v<flip_b4>.4s
    smaddl x<shared4_dag231>, w<ha3>, w<hb1>, x<shared4_dag226>
    smaddl x<shared1_dag223>, w<ha0>, w<hb1>, x<shared1_dag163>
    smlsl v<eo5>.2d, v<za0>.2s, v<flip_zb2>.2s
    smaddl x<shared2_dag224>, w<ha1>, w<hb1>, x<shared2_dag164>
    ldp w<hb2>, w<hb3>, [x0, #104] // @slothy:reads=[m6] @slothy:writes=[m28]
    smlsl v<share0>.2d, v<za0>.2s, v<b6>.2s
    str q<projection8>, [x0, #160] // @slothy:reads=[m19] @slothy:writes=[m38]
    smlal2 v<eo18>.2d, v<a5>.4s, v<b3>.4s
    smaddl x<shared3_dag230>, w<ha3>, w<hb0>, x<shared3_dag225>
    smlal v<share5>.2d, v<a5>.2s, v<flip_b3>.2s
    smlsl2 v<eo5>.2d, v<za1>.4s, v<flip_zb1>.4s
    smaddl x<shared2_dag229>, w<ha2>, w<hb0>, x<shared2_dag224>
    smlal v<eo18>.2d, v<a6>.2s, v<b3>.2s
    smaddl x<shared3_dag235>, w<ha1>, w<hb2>, x<shared3_dag230>
    ext v<flip_b5>.16b, v<b5>.16b, v<b5>.16b, #8
    smlal2 v<share5>.2d, v<a5>.4s, v<flip_b3>.4s
    smlsl v<share0>.2d, v<za2>.2s, v<zb1>.2s
    smaddl x<shared2_dag234>, w<ha0>, w<hb2>, x<shared2_dag229>
    smaddl x<shared4_dag236>, w<ha2>, w<hb2>, x<shared4_dag231>
    smlsl v<eo5>.2d, v<za1>.2s, v<flip_zb1>.2s
    smlal v<eo18>.2d, v<a5>.2s, v<b4>.2s
    smlal v<share5>.2d, v<a3>.2s, v<flip_b5>.2s
    smlsl2 v<share0>.2d, v<za2>.4s, v<zb0>.4s
    smlsl2 v<share1>.2d, v<za0>.4s, v<b6>.4s
    smaddl x<shared5_dag237>, w<ha3>, w<hb2>, x<shared5_dag232>
    smlsl2 v<eo5>.2d, v<za2>.4s, v<flip_zb0>.4s
    add v<eo12>.2d, v<eo18>.2d, v<share0>.2d
    smlsl2 v<share1>.2d, v<za1>.4s, v<flip_zb2>.4s
    smlsl v<eo5>.2d, v<za2>.2s, v<flip_zb0>.2s
    smaddl x<shared3_dag238>, w<ha0>, w<hb3>, x<shared3_dag235>
    smaddl x<shared4_dag239>, w<ha1>, w<hb3>, x<shared4_dag236>
    smlal2 v<share5>.2d, v<a3>.4s, v<flip_b5>.4s
    smaddl x<shared5_dag240>, w<ha2>, w<hb3>, x<shared5_dag237>
    smlsl v<share1>.2d, v<za1>.2s, v<flip_zb2>.2s

    // Correct and pack chunks 10 and 11.
    ext v<neighbor10>.16b, v<eo10>.16b, v<eo12>.16b, #8
    ldp w<hb4>, w<hb5>, [x0, #120] // @slothy:reads=[m6] @slothy:writes=[m29]
    add v<eo11>.2d, v<eo5>.2d, v<share5>.2d
    smaddl x<shared5_dag243>, w<ha0>, w<hb5>, x<shared5_dag240>
    add v<adj10>.2d, v<eo11>.2d, v<neighbor10>.2d
    smlsl2 v<share1>.2d, v<za2>.4s, v<flip_zb1>.4s
    smaddl x<shared0_dag222>, w<ha0>, w<hb0>, x<shared0_dag162>
    smaddl x<shared1_dag228>, w<ha1>, w<hb0>, x<shared1_dag223>
    smlsl v<share1>.2d, v<a6>.2s, v<flip_zb0>.2s
    smaddl x<shared4_dag242>, w<ha0>, w<hb4>, x<shared4_dag239>
    addp v<diag10>.2d, v<eo10>.2d, v<eo11>.2d
    smaddl x<shared5_dag244>, w<ha1>, w<hb4>, x<shared5_dag243>
    ldp w<dzb0>, w<dzb1>, [x0, #56] // @slothy:reads=[m4] @slothy:writes=[m33]
    ext v<prev10>.16b, v<adj8>.16b, v<adj10>.16b, #8
    sub v<projection10>.2d, v<bias>.2d, v<diag10>.2d
    smull2 v<eo19>.2d, v<a3>.4s, v<b6>.4s
    ldp w<dza0>, w<dza1>, [x0, #48] // @slothy:reads=[m4] @slothy:writes=[m30]
    smull2 v<eo20>.2d, v<a4>.4s, v<b5>.4s
    smlsl2 v<share2>.2d, v<za1>.4s, v<zb2>.4s
    smlsl v<share2>.2d, v<za1>.2s, v<b6>.2s
    smsubl x<low0>, w<dza0>, w<dzb0>, x<low0_dag92>
    smlal v<eo20>.2d, v<a4>.2s, v<b6>.2s
    ssra v<projection10>.2d, v<prev10>.2d, #30
    smlal v<eo19>.2d, v<a5>.2s, v<flip_b4>.2s
    smlal2 v<eo19>.2d, v<a5>.4s, v<flip_b4>.4s
    add x<left0>, x<low0>, x<shared0_dag222>
    smlsl2 v<share2>.2d, v<za2>.4s, v<zb1>.4s
    shl v<bottom10>.2d, v<adj10>.2d, #34
    smlal2 v<eo20>.2d, v<a5>.4s, v<b4>.4s
    smlal v<eo20>.2d, v<a6>.2s, v<b4>.2s
    smlsl v<share2>.2d, v<a6>.2s, v<zb1>.2s
    ldp x<p6>, x<p7>, [x0, #144] // @slothy:reads=[m34] @slothy:writes=[m35]
    smlal v<eo19>.2d, v<a4>.2s, v<flip_b5>.2s
    usra v<projection10>.2d, v<bottom10>.2d, #4
    add x<pre6>, x<left0>, x<s5>, asr #60
    smsubl x<low1_dag250>, w<dza0>, w<dzb1>, x<low1_dag98>
    ldr q<rows3>, [x0, #128] // @slothy:reads=[m3] @slothy:writes=[m45]
    ldp q<rows4>, q<rows5>, [x0, #96] // @slothy:reads=[m6] @slothy:writes=[m46]
    str q<projection10>, [x0, #176] // @slothy:reads=[m22] @slothy:writes=[m42]
    adc x<s6>, x<pre6>, x<p6>
    smsubl x<low1>, w<dza1>, w<dzb0>, x<low1_dag250>
    addp v<rows6>.4s, v<a6>.4s, v<b6>.4s
    smlal v<eo19>.2d, v<a6>.2s, v<flip_b3>.2s
    trn2 v<b46>.2d, v<rows5>.2d, v<rows6>.2d
    str x<s6>, [x0, #47] // @slothy:reads=[m30] @slothy:writes=[m36]
    add x<left1>, x<low1>, x<shared1_dag228>
    trn2 v<b03>.2d, v<rows3>.2d, v<rows4>.2d
    add x<s7>, x<left1>, x<p7>
    ext v<bridge>.16b, v<b03>.16b, v<b46>.16b, #4
    lsr x<portion6>, x<s6>, #56
    smull2 v<corner0_dag469>.2d, v<rows3>.4s, v<rows6>.s[0]
    adds x<packed6>, x<portion6>, x<s7>, lsl #4
    smlal v<corner0_dag469>.2d, v<bridge>.2s, v<rows5>.s[1]
    smlal2 v<corner0_dag469>.2d, v<rows4>.4s, v<rows5>.s[0]
    smsubl x<low2_dag251>, w<dza1>, w<dzb1>, x<low2_dag115>
    ldp w<dza2>, w<dza3>, [x0, #64] // @slothy:reads=[m5] @slothy:writes=[m31]
    str x<packed6>, [x0, #54] // @slothy:reads=[m30,m33,m36]
    smsubl x<low2_dag257>, w<dza2>, w<dzb0>, x<low2_dag251>
    smlal2 v<corner0_dag469>.2d, v<bridge>.4s, v<rows4>.s[1]
    ldp w<dzb2>, w<dzb3>, [x0, #72] // @slothy:reads=[m5] @slothy:writes=[m37]
    smsubl x<low2>, w<dza0>, w<dzb2>, x<low2_dag257>
    smlal2 v<corner0_dag469>.2d, v<rows5>.4s, v<rows4>.s[0]
    ext v<tip>.16b, v<b46>.16b, v<b46>.16b, #4
    smsubl x<low3_dag252>, w<dza2>, w<dzb1>, x<low3_dag121>
    add x<left2>, x<low2>, x<shared2_dag234>
    ushr v<limb6>.2d, v<rows6>.2d, #32
    smsubl x<low3_dag258>, w<dza3>, w<dzb0>, x<low3_dag252>
    smlal v<corner0_dag469>.2d, v<tip>.2s, v<rows3>.s[1]
    add x<pre8>, x<left2>, x<s7>, asr #60
    smlal v<corner0_dag469>.2d, v<limb6>.2s, v<rows3>.s[0]
    smsubl x<low3_dag305>, w<dza1>, w<dzb2>, x<low3_dag258>
    ldp x<p8>, x<p9>, [x0, #160] // @slothy:reads=[m38] @slothy:writes=[m39]
    smsubl x<low3>, w<dza0>, w<dzb3>, x<low3_dag305>
    smull2 v<corner2_dag476>.2d, v<rows4>.4s, v<rows6>.s[0]
    adc x<s8>, x<pre8>, x<p8>
    add x<left3>, x<low3>, x<shared3_dag238>
    str x<s8>, [x0, #62] // @slothy:reads=[m31,m33] @slothy:writes=[m40]
    smlal2 v<corner2_dag476>.2d, v<bridge>.4s, v<rows5>.s[1]
    add x<s9>, x<left3>, x<p9>
    smsubl x<low4_dag253>, w<dza3>, w<dzb1>, x<low4_dag155>
    smlal2 v<corner2_dag476>.2d, v<rows5>.4s, v<rows5>.s[0]
    lsr x<portion8>, x<s8>, #56
    ldp w<dza4>, w<dza5>, [x0, #80] // @slothy:reads=[m7] @slothy:writes=[m32]
    adds x<packed8>, x<portion8>, x<s9>, lsl #4
    smlal v<corner2_dag476>.2d, v<tip>.2s, v<rows4>.s[1]
    smsubl x<low4_dag259>, w<dza4>, w<dzb0>, x<low4_dag253>
    smlal v<corner2_dag476>.2d, v<limb6>.2s, v<rows4>.s[0]
    str x<packed8>, [x0, #69] // @slothy:reads=[m31,m37,m40]
    smsubl x<low4_dag306>, w<dza1>, w<dzb3>, x<low4_dag259>
    smsubl x<low5_dag254>, w<dza4>, w<dzb1>, x<low5_dag161>
    ldp w<dzb4>, w<dzb5>, [x0, #88] // @slothy:reads=[m7] @slothy:writes=[m41]
    smsubl x<low4_dag312>, w<dza2>, w<dzb2>, x<low4_dag306>
    add v<corner2>.2d, v<corner2_dag476>.2d, v<bias>.2d
    smsubl x<low5_dag260>, w<dza5>, w<dzb0>, x<low5_dag254>
    add v<corner0>.2d, v<corner0_dag469>.2d, v<bias>.2d
    smlal2 v<bias>.2d, v<rows5>.4s, v<rows6>.s[0]
    smsubl x<low4>, w<dza0>, w<dzb4>, x<low4_dag312>
    smsubl x<low5_dag307>, w<dza2>, w<dzb3>, x<low5_dag260>
    add x<left4>, x<low4>, x<shared4_dag242>
    smlal v<eo20>.2d, v<a5>.2s, v<b5>.2s
    smlsl2 v<share3>.2d, v<za1>.4s, v<b6>.4s
    smlal v<bias>.2d, v<tip>.2s, v<rows5>.s[1]
    smlsl v<share2>.2d, v<za2>.2s, v<zb2>.2s
    smsubl x<low5_dag313>, w<dza3>, w<dzb2>, x<low5_dag307>
    add v<eo14>.2d, v<eo20>.2d, v<share2>.2d
    add x<pre10>, x<left4>, x<s9>, asr #60
    ldp x<p10>, x<p11>, [x0, #176] // @slothy:reads=[m42] @slothy:writes=[m43]
    smlsl2 v<share3>.2d, v<za2>.4s, v<flip_zb2>.4s
    smlal v<bias>.2d, v<limb6>.2s, v<rows5>.s[0]
    smlsl v<share1>.2d, v<za2>.2s, v<flip_zb1>.2s
    smsubl x<low5_dag364>, w<dza0>, w<dzb5>, x<low5_dag313>
    smlal2 v<eo19>.2d, v<a4>.4s, v<flip_b5>.4s

    // Correct and pack chunks 12 and 13.
    ext v<neighbor12>.16b, v<eo12>.16b, v<eo14>.16b, #8
    adc x<s10>, x<pre10>, x<p10>
    add v<eo13>.2d, v<eo19>.2d, v<share1>.2d
    smlsl v<share3>.2d, v<a6>.2s, v<flip_zb1>.2s
    smsubl x<low5>, w<dza1>, w<dzb4>, x<low5_dag364>
    smull2 v<eo22>.2d, v<a5>.4s, v<b5>.4s
    add x<left5>, x<low5>, x<shared5_dag244>
    smsubl x<shared0_dag261>, w<dza5>, w<dzb1>, x<shared0_dag222>
    smlsl v<share4>.2d, v<a6>.2s, v<zb2>.2s
    str x<s10>, [x0, #77] // @slothy:reads=[m32,m37] @slothy:writes=[m44]
    smull2 v<eo21>.2d, v<a4>.4s, v<b6>.4s
    add v<adj12>.2d, v<eo13>.2d, v<neighbor12>.2d
    add x<s11>, x<left5>, x<p11>
    smlal2 v<eo21>.2d, v<a5>.4s, v<flip_b5>.4s
    smlal v<eo22>.2d, v<a6>.2s, v<b5>.2s
    lsr x<portion10>, x<s10>, #56
    smlsl v<share4>.2d, v<za2>.2s, v<b6>.2s
    addp v<diag12>.2d, v<eo12>.2d, v<eo13>.2d
    smsubl x<shared0_dag308>, w<dza3>, w<dzb3>, x<shared0_dag261>
    adds x<packed10>, x<portion10>, x<s11>, lsl #4
    smlal v<eo21>.2d, v<a6>.2s, v<flip_b4>.2s
    smsubl x<shared1_dag309>, w<dza4>, w<dzb3>, x<shared1_dag228>
    sub v<projection12>.2d, v<corner0>.2d, v<diag12>.2d
    smlal v<eo22>.2d, v<a5>.2s, v<b6>.2s
    smlsl2 v<share4>.2d, v<za2>.4s, v<zb2>.4s
    smsubl x<shared0_dag314>, w<dza4>, w<dzb2>, x<shared0_dag308>
    ext v<prev12>.16b, v<adj10>.16b, v<adj12>.16b, #8
    smsubl x<shared1_dag315>, w<dza5>, w<dzb2>, x<shared1_dag309>
    str x<packed10>, [x0, #84] // @slothy:reads=[m32,m41,m44]
    smsubl x<shared2_dag316>, w<dza5>, w<dzb3>, x<shared2_dag234>
    smsubl x<shared0_dag365>, w<dza1>, w<dzb5>, x<shared0_dag314>
    add v<eo16>.2d, v<eo22>.2d, v<share4>.2d
    smlal v<eo21>.2d, v<a5>.2s, v<flip_b5>.2s
    ssra v<projection12>.2d, v<prev12>.2d, #30
    smlsl v<share3>.2d, v<za2>.2s, v<flip_zb2>.2s
    smsubl x<shared0_dag371>, w<dza2>, w<dzb4>, x<shared0_dag365>

    // Correct and pack chunks 14 and 15.
    ext v<neighbor14>.16b, v<eo14>.16b, v<eo16>.16b, #8
    smsubl x<shared4_dag375>, w<dza5>, w<dzb5>, x<shared4_dag242>
    umov w<da12>, v<rows6>.s[0]
    shl v<bottom12>.2d, v<adj12>.2d, #34
    smsubl x<shared2_dag367>, w<dza3>, w<dzb5>, x<shared2_dag316>
    smsubl x<shared3_dag368>, w<dza4>, w<dzb5>, x<shared3_dag238>
    add v<eo15>.2d, v<eo21>.2d, v<share3>.2d
    smsubl x<shared1_dag366>, w<dza2>, w<dzb5>, x<shared1_dag315>
    smsubl x<shared0_dag426>, w<da12>, w<dzb0>, x<shared0_dag371>
    add v<adj14>.2d, v<eo15>.2d, v<neighbor14>.2d
    umov w<db12>, v<rows6>.s[2]
    usra v<projection12>.2d, v<bottom12>.2d, #4
    smsubl x<shared5_dag436>, w<da12>, w<dzb5>, x<shared5_dag244>
    smlsl v<share5>.2d, v<a6>.2s, v<flip_zb2>.2s
    smull v<eo23>.2d, v<a6>.2s, v<flip_b5>.2s
    smsubl x<shared3_dag374>, w<dza5>, w<dzb4>, x<shared3_dag368>
    smsubl x<shared5>, w<dza5>, w<db12>, x<shared5_dag436>
    addp v<diag14>.2d, v<eo14>.2d, v<eo15>.2d
    str q<projection12>, [x0, #144] // @slothy:reads=[m35] @slothy:writes=[m47]
    smlal2 v<eo23>.2d, v<a5>.4s, v<b6>.4s
    smsubl x<shared0>, w<dza0>, w<db12>, x<shared0_dag426>
    smlsl2 v<share5>.2d, v<za2>.4s, v<b6>.4s
    ext v<prev14>.16b, v<adj12>.16b, v<adj14>.16b, #8
    sub v<projection14>.2d, v<corner2>.2d, v<diag14>.2d
    add v<eo17>.2d, v<eo23>.2d, v<share5>.2d
    add x<pre12>, x<shared0>, x<s11>, asr #60

    // Correct and pack chunks 16 and 17.
    ext v<neighbor16>.16b, v<eo16>.16b, v<eo18>.16b, #8
    smsubl x<shared1_dag372>, w<dza3>, w<dzb4>, x<shared1_dag366>
    ldp x<p12>, x<p13>, [x0, #144] // @slothy:reads=[m47] @slothy:writes=[m48]
    smsubl x<shared1_dag428>, w<da12>, w<dzb1>, x<shared1_dag372>
    add v<adj16>.2d, v<eo17>.2d, v<neighbor16>.2d
    adc x<s12>, x<pre12>, x<p12>
    ssra v<projection14>.2d, v<prev14>.2d, #30
    str x<s12>, [x0, #92] // @slothy:reads=[m25,m41,m46] @slothy:writes=[m49]
    shl v<bottom14>.2d, v<adj14>.2d, #34
    addp v<diag16>.2d, v<eo16>.2d, v<eo17>.2d
    smsubl x<shared1>, w<dza1>, w<db12>, x<shared1_dag428>
    lsr x<portion12>, x<s12>, #56
    ext v<prev16>.16b, v<adj14>.16b, v<adj16>.16b, #8
    sub v<projection16>.2d, v<bias>.2d, v<diag16>.2d
    smsubl x<shared2_dag373>, w<dza4>, w<dzb4>, x<shared2_dag367>
    add x<s13>, x<shared1>, x<p13>
    ssra v<projection16>.2d, v<prev16>.2d, #30
    usra v<projection14>.2d, v<bottom14>.2d, #4
    smsubl x<shared2_dag430>, w<da12>, w<dzb2>, x<shared2_dag373>
    adds x<packed12>, x<portion12>, x<s13>, lsl #4
    str x<packed12>, [x0, #99] // @slothy:reads=[m25,m28,m46,m49]
    shl v<bottom16>.2d, v<adj16>.2d, #34
    smsubl x<shared2>, w<dza2>, w<db12>, x<shared2_dag430>
    str q<projection14>, [x0, #160] // @slothy:reads=[m39] @slothy:writes=[m50]
    add x<pre14>, x<shared2>, x<s13>, asr #60
    usra v<projection16>.2d, v<bottom16>.2d, #4
    ldp x<p14>, x<p15>, [x0, #160] // @slothy:reads=[m50] @slothy:writes=[m51]
    adc x<s14>, x<pre14>, x<p14>
    str q<projection16>, [x0, #176] // @slothy:reads=[m43] @slothy:writes=[m53]
    smsubl x<shared3_dag432>, w<da12>, w<dzb3>, x<shared3_dag374>
    str x<s14>, [x0, #107] // @slothy:reads=[m26,m28,m46] @slothy:writes=[m52]

    // Correct and pack chunks 18 and 19.
    ext v<neighbor18>.16b, v<eo18>.16b, v<eo20>.16b, #8
    smsubl x<shared3>, w<dza3>, w<db12>, x<shared3_dag432>
    add x<s15>, x<shared3>, x<p15>
    add v<adj18>.2d, v<eo19>.2d, v<neighbor18>.2d
    lsr x<portion14>, x<s14>, #56
    smsubl x<shared4_dag434>, w<da12>, w<dzb4>, x<shared4_dag375>
    addp v<diag18>.2d, v<eo18>.2d, v<eo19>.2d
    adds x<packed14>, x<portion14>, x<s15>, lsl #4
    ext v<prev18>.16b, v<adj16>.16b, v<adj18>.16b, #8
    smsubl x<shared4>, w<dza4>, w<db12>, x<shared4_dag434>
    str x<packed14>, [x0, #114] // @slothy:reads=[m26,m29,m46,m52]
    sub v<projection18>.2d, v<corner0>.2d, v<diag18>.2d
    ssra v<projection18>.2d, v<prev18>.2d, #30
    ldp x<p16>, x<p17>, [x0, #176] // @slothy:reads=[m53] @slothy:writes=[m54]
    add x<pre16>, x<shared4>, x<s15>, asr #60
    shl v<bottom18>.2d, v<adj18>.2d, #34
    adc x<s16>, x<pre16>, x<p16>
    str x<s16>, [x0, #122] // @slothy:reads=[m24,m29,m45,m46] @slothy:writes=[m55]
    usra v<projection18>.2d, v<bottom18>.2d, #4
    add x<s17>, x<shared5>, x<p17>
    str q<projection18>, [x0, #144] // @slothy:reads=[m48] @slothy:writes=[m56]
    lsr x<portion16>, x<s16>, #56
    adds x<packed16>, x<portion16>, x<s17>, lsl #4

    // Correct and pack chunks 20 and 21.
    ext v<neighbor20>.16b, v<eo20>.16b, v<eo22>.16b, #8
    add v<adj20>.2d, v<eo21>.2d, v<neighbor20>.2d
    str x<packed16>, [x0, #129] // @slothy:reads=[m24,m27,m45,m55]
    ldp x<p18>, x<s19>, [x0, #144] // @slothy:reads=[m56] @slothy:writes=[m57]
    addp v<diag20>.2d, v<eo20>.2d, v<eo21>.2d
    asr x<pre18>, x<s17>, #60
    sub v<projection20>.2d, v<corner2>.2d, v<diag20>.2d
    adc x<s18>, x<pre18>, x<p18>
    ext v<prev20>.16b, v<adj18>.16b, v<adj20>.16b, #8
    str x<s18>, [x0, #137] // @slothy:reads=[m27,m45,m57] @slothy:writes=[m58]
    ssra v<projection20>.2d, v<prev20>.2d, #30
    shl v<bottom20>.2d, v<adj20>.2d, #34
    lsr x<portion18>, x<s18>, #56
    smull v<eo24>.2d, v<a6>.2s, v<b6>.2s
    adds x<packed18>, x<portion18>, x<s19>, lsl #4
    usra v<projection20>.2d, v<bottom20>.2d, #4

    // Correct and pack chunks 22 and 23.
    ext v<neighbor22>.16b, v<eo22>.16b, v<eo24>.16b, #8
    add v<adj22>.2d, v<eo23>.2d, v<neighbor22>.2d
    str q<projection20>, [x0, #160] // @slothy:reads=[m51] @slothy:writes=[m59]
    str x<packed18>, [x0, #144] // @slothy:reads=[m57,m58]
    addp v<diag22>.2d, v<eo22>.2d, v<eo23>.2d
    asr x<pre20>, x<s19>, #60
    ldp x<p20>, x<s21>, [x0, #160] // @slothy:reads=[m59] @slothy:writes=[m60]
    ext v<prev22>.16b, v<adj20>.16b, v<adj22>.16b, #8
    sub v<projection22>.2d, v<bias>.2d, v<diag22>.2d
    adc x<s20>, x<pre20>, x<p20>
    ssra v<projection22>.2d, v<prev22>.2d, #30
    str x<s20>, [x0, #152] // @slothy:reads=[m57] @slothy:writes=[m61]
    shl v<bottom22>.2d, v<adj22>.2d, #34
    lsr x<portion20>, x<s20>, #56
    usra v<projection22>.2d, v<bottom22>.2d, #4
    adds x<packed20>, x<portion20>, x<s21>, lsl #4
    str q<projection22>, [x0, #176] // @slothy:reads=[m54] @slothy:writes=[m62]
    str x<packed20>, [x0, #159] // @slothy:reads=[m60,m61]
    ldp x<p22>, x<s23>, [x0, #176] // @slothy:reads=[m62] @slothy:writes=[m63]
    asr x<pre22>, x<s21>, #60
    adc x<s22>, x<pre22>, x<p22>
    str x<s22>, [x0, #167] // @slothy:reads=[m60] @slothy:writes=[m64]
    lsr x<portion22>, x<s22>, #56
    smull x<highest>, w<da12>, w<db12>
    adds x<packed22>, x<portion22>, x<s23>, lsl #4
    umov x<last_e>, v<eo24>.d[0]
    str x<packed22>, [x0, #174] // @slothy:reads=[m60,m63,m64]
    umov x<last_o>, v<eo24>.d[1]
    sub x<last_c_dag611>, x<highest>, x<last_e>
    sub x<last_c>, x<last_c_dag611>, x<last_o>
    umov x<last_adj>, v<adj22>.d[1]
    add x<top>, x<last_c>, x<last_adj>, asr #30
    asr x<quot23>, x<s23>, #60
    adc x<s24>, x<top>, x<quot23>
    str w<s24>, [x0, #182] // @slothy:reads=[m63] @slothy:writes=[m65]
    asr x<tail_word>, x<s24>, #16
    add x<joined>, x<tail_word>, x<last_o>, lsl #14
    str x<joined>, [x0, #184] // @slothy:reads=[m63,m65]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp d8, d9, [sp, #48]
    ldp d10, d11, [sp, #64]
    ldp d12, d13, [sp, #80]
    ldp d14, d15, [sp, #96]
    add sp, sp, #112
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
