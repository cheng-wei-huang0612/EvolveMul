// @id: mull_512bits__17
// @tags: signed-radix30, even-odd, neon, paired-carry
// @parent: mull_768bits__38
// @note: Shift by 15, direct E/O and direct S, 0 scalar chunks.
//
// x0 = out[16], x1 = a[8], x2 = b[8]. Disjoint, eight-byte aligned.
// Recode each operand times 2^15 into 18 centered digits in base B=2^30.
// A digit is its signed field plus the preceding field sign bit.
// Two adjacent digits have sum in [1-B,B-1]. All differences fit W.
// With R=B^2, E and O are even-even and odd-odd convolutions in V.
// S in X multiplies pair sums. C=S-E-O, T[i]=O[i]+E[i+1], T[-1]=E[0].
// Intermediate arithmetic wraps modulo 2^64 until C and T are recovered.
// Their magnitudes are at most 18*2^58. One raw chunk is
// C[i]+floor(T[i-1]/B)+B*(T[i] mod B), with magnitude below 2^63-8.
// Bias the first of two chunks by 2^63 and the second by -8.
// The first seven bytes and the overlapping sum form the 120-bit pair.
// ADC adds the carry flag and the signed quotient from the preceding pair.
// The frame saves 144 ABI bytes and holds 0 bytes of fixed scratch.
// Every output temporary is read before its final bytes are written.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    sub sp, sp, #144
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    // Decode adjacent 30-bit fields, two pairs per vector.
    ldr q<first_hi>, .Lfirst_hi
    ldr q<first_lo>, .Lfirst_lo
    ldr q<upper>, [x1]
    ext v<lower>.16b, v<upper>.16b, v<upper>.16b, #12
    urshl v<a0>.4s, v<lower>.4s, v<first_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<a0>.4s, v<high>.4s, #2
    ldr q<upper>, [x2]
    ext v<lower>.16b, v<upper>.16b, v<upper>.16b, #12
    urshl v<b0>.4s, v<lower>.4s, v<first_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<b0>.4s, v<high>.4s, #2
    addp v<rows0>.4s, v<a0>.4s, v<b0>.4s
    str q<rows0>, [x0, #0] // @slothy:writes=[m0]
    ldr q<mid_lo>, .Lmid_lo
    ldr q<lower>, [x1, #11]
    ldr q<upper>, [x1, #15]
    urshl v<a1>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<a1>.4s, v<high>.4s, #2
    ldr q<lower>, [x2, #11]
    ldr q<upper>, [x2, #15]
    urshl v<b1>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<b1>.4s, v<high>.4s, #2
    addp v<rows1>.4s, v<a1>.4s, v<b1>.4s
    str q<rows1>, [x0, #16] // @slothy:writes=[m1]
    ldr q<lower>, [x1, #26]
    ldr q<upper>, [x1, #30]
    urshl v<a2>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<a2>.4s, v<high>.4s, #2
    ldr q<lower>, [x2, #26]
    ldr q<upper>, [x2, #30]
    urshl v<b2>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<b2>.4s, v<high>.4s, #2
    addp v<rows2>.4s, v<a2>.4s, v<b2>.4s
    str q<rows2>, [x0, #32] // @slothy:writes=[m2]
    ldr q<lower>, [x1, #41]
    ldr q<upper>, [x1, #45]
    urshl v<a3>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<a3>.4s, v<high>.4s, #2
    ldr q<lower>, [x2, #41]
    ldr q<upper>, [x2, #45]
    urshl v<b3>.4s, v<lower>.4s, v<mid_lo>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<b3>.4s, v<high>.4s, #2
    addp v<rows3>.4s, v<a3>.4s, v<b3>.4s
    str q<rows3>, [x0, #48] // @slothy:writes=[m3]
    ldr d<ta>, [x1, #56]
    ldr d<tb>, [x2, #56]
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    ushr v<te>.2d, v<tails>.2d, #15
    ushr v<to>.2d, v<tails>.2d, #45
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    srshr v<a4>.4s, v<windows>.4s, #2
    zip2 v<b4>.2d, v<a4>.2d, v<a4>.2d
    addp v<rows4>.4s, v<a4>.4s, v<b4>.4s
    str q<rows4>, [x0, #64] // @slothy:writes=[m4]
    // Columns 0 and 1. Project the adjacent sums before the paired carry.
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    ext v<flip_b0>.16b, v<b0>.16b, v<b0>.16b, #8
    smull v<eo1>.2d, v<a0>.2s, v<flip_b0>.2s
    smlal2 v<eo1>.2d, v<a0>.4s, v<flip_b0>.4s
    smull v<eo2>.2d, v<a0>.2s, v<b1>.2s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smlal v<eo2>.2d, v<a1>.2s, v<b0>.2s
    ext v<joined>.16b, v<eo0>.16b, v<eo2>.16b, #8
    add v<adj0>.2d, v<eo1>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo0>.2d, v<eo1>.2d
    zip1 v<previous>.2d, v<eo0>.2d, v<adj0>.2d
    ldr q<bias>, .Lpairbias
    sub v<projection0>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection0>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj0>.2d, #34
    usra v<projection0>.2d, v<bottom>.2d, #4
    ldp w<xa0>, w<xa1>, [x0, #0] // @slothy:reads=[m0] @slothy:writes=[m5]
    ldp w<xb0>, w<xb1>, [x0, #8] // @slothy:reads=[m0] @slothy:writes=[m6]
    ldp w<xa2>, w<xa3>, [x0, #16] // @slothy:reads=[m1] @slothy:writes=[m7]
    ldp w<xb2>, w<xb3>, [x0, #24] // @slothy:reads=[m1] @slothy:writes=[m8]
    smull x<sum0>, w<xa0>, w<xb0>
    smull x<sum1>, w<xa0>, w<xb1>
    smaddl x<sum1>, w<xa1>, w<xb0>, x<sum1>
    str q<projection0>, [x0, #16] // @slothy:reads=[m7,m8] @slothy:writes=[m9]
    ldp x<p0>, x<p1>, [x0, #16] // @slothy:reads=[m9] @slothy:writes=[m10]
    add x<s0>, x<sum0>, x<p0>
    add x<s1>, x<sum1>, x<p1>
    asr x<quot1>, x<s1>, #60
    str x<s0>, [x0] // @slothy:reads=[m5] @slothy:writes=[m11]
    lsr x<portion>, x<s0>, #56
    adds x<pair>, x<portion>, x<s1>, lsl #4
    str x<pair>, [x0, #7] // @slothy:reads=[m6,m11]
    // Columns 2 and 3. Project the adjacent sums before the paired carry.
    ext v<flip_b1>.16b, v<b1>.16b, v<b1>.16b, #8
    smull v<eo3>.2d, v<a0>.2s, v<flip_b1>.2s
    smlal2 v<eo3>.2d, v<a0>.4s, v<flip_b1>.4s
    smlal v<eo3>.2d, v<a1>.2s, v<flip_b0>.2s
    smlal2 v<eo3>.2d, v<a1>.4s, v<flip_b0>.4s
    smull v<eo4>.2d, v<a0>.2s, v<b2>.2s
    smlal2 v<eo4>.2d, v<a0>.4s, v<b1>.4s
    smlal v<eo4>.2d, v<a1>.2s, v<b1>.2s
    smlal2 v<eo4>.2d, v<a1>.4s, v<b0>.4s
    smlal v<eo4>.2d, v<a2>.2s, v<b0>.2s
    ext v<joined>.16b, v<eo2>.16b, v<eo4>.16b, #8
    add v<adj2>.2d, v<eo3>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo2>.2d, v<eo3>.2d
    ext v<previous>.16b, v<adj0>.16b, v<adj2>.16b, #8
    sub v<projection2>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection2>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj2>.2d, #34
    usra v<projection2>.2d, v<bottom>.2d, #4
    ldp w<xa4>, w<xa5>, [x0, #32] // @slothy:reads=[m2] @slothy:writes=[m12]
    ldp w<xb4>, w<xb5>, [x0, #40] // @slothy:reads=[m2] @slothy:writes=[m13]
    smull x<sum2>, w<xa0>, w<xb2>
    smaddl x<sum2>, w<xa1>, w<xb1>, x<sum2>
    smaddl x<sum2>, w<xa2>, w<xb0>, x<sum2>
    smull x<sum3>, w<xa0>, w<xb3>
    smaddl x<sum3>, w<xa1>, w<xb2>, x<sum3>
    smaddl x<sum3>, w<xa2>, w<xb1>, x<sum3>
    smaddl x<sum3>, w<xa3>, w<xb0>, x<sum3>
    str q<projection2>, [x0, #32] // @slothy:reads=[m12,m13] @slothy:writes=[m14]
    ldp x<p2>, x<p3>, [x0, #32] // @slothy:reads=[m14] @slothy:writes=[m15]
    add x<s2>, x<sum2>, x<p2>
    add x<s3>, x<sum3>, x<p3>
    adc x<s2>, x<s2>, x<quot1>
    asr x<quot3>, x<s3>, #60
    str x<s2>, [x0, #15] // @slothy:reads=[m6,m10] @slothy:writes=[m16]
    lsr x<portion>, x<s2>, #56
    adds x<pair>, x<portion>, x<s3>, lsl #4
    str x<pair>, [x0, #22] // @slothy:reads=[m10,m16]
    // Columns 4 and 5. Project the adjacent sums before the paired carry.
    ext v<flip_b2>.16b, v<b2>.16b, v<b2>.16b, #8
    smull v<eo5>.2d, v<a0>.2s, v<flip_b2>.2s
    smlal2 v<eo5>.2d, v<a0>.4s, v<flip_b2>.4s
    smlal v<eo5>.2d, v<a1>.2s, v<flip_b1>.2s
    smlal2 v<eo5>.2d, v<a1>.4s, v<flip_b1>.4s
    smlal v<eo5>.2d, v<a2>.2s, v<flip_b0>.2s
    smlal2 v<eo5>.2d, v<a2>.4s, v<flip_b0>.4s
    smull v<eo6>.2d, v<a0>.2s, v<b3>.2s
    smlal2 v<eo6>.2d, v<a0>.4s, v<b2>.4s
    smlal v<eo6>.2d, v<a1>.2s, v<b2>.2s
    smlal2 v<eo6>.2d, v<a1>.4s, v<b1>.4s
    smlal v<eo6>.2d, v<a2>.2s, v<b1>.2s
    smlal2 v<eo6>.2d, v<a2>.4s, v<b0>.4s
    smlal v<eo6>.2d, v<a3>.2s, v<b0>.2s
    ext v<joined>.16b, v<eo4>.16b, v<eo6>.16b, #8
    add v<adj4>.2d, v<eo5>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo4>.2d, v<eo5>.2d
    ext v<previous>.16b, v<adj2>.16b, v<adj4>.16b, #8
    sub v<projection4>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection4>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj4>.2d, #34
    usra v<projection4>.2d, v<bottom>.2d, #4
    ldp w<xa6>, w<xa7>, [x0, #48] // @slothy:reads=[m3] @slothy:writes=[m17]
    ldp w<xb6>, w<xb7>, [x0, #56] // @slothy:reads=[m3] @slothy:writes=[m18]
    smull x<sum4>, w<xa0>, w<xb4>
    smaddl x<sum4>, w<xa1>, w<xb3>, x<sum4>
    smaddl x<sum4>, w<xa2>, w<xb2>, x<sum4>
    smaddl x<sum4>, w<xa3>, w<xb1>, x<sum4>
    smaddl x<sum4>, w<xa4>, w<xb0>, x<sum4>
    smull x<sum5>, w<xa0>, w<xb5>
    smaddl x<sum5>, w<xa1>, w<xb4>, x<sum5>
    smaddl x<sum5>, w<xa2>, w<xb3>, x<sum5>
    smaddl x<sum5>, w<xa3>, w<xb2>, x<sum5>
    smaddl x<sum5>, w<xa4>, w<xb1>, x<sum5>
    smaddl x<sum5>, w<xa5>, w<xb0>, x<sum5>
    str q<projection4>, [x0, #48] // @slothy:reads=[m17,m18] @slothy:writes=[m19]
    ldp x<p4>, x<p5>, [x0, #48] // @slothy:reads=[m19] @slothy:writes=[m20]
    add x<s4>, x<sum4>, x<p4>
    add x<s5>, x<sum5>, x<p5>
    adc x<s4>, x<s4>, x<quot3>
    asr x<quot5>, x<s5>, #60
    str x<s4>, [x0, #30] // @slothy:reads=[m10,m15] @slothy:writes=[m21]
    lsr x<portion>, x<s4>, #56
    adds x<pair>, x<portion>, x<s5>, lsl #4
    str x<pair>, [x0, #37] // @slothy:reads=[m15,m21]
    // Columns 6 and 7. Project the adjacent sums before the paired carry.
    ext v<flip_b3>.16b, v<b3>.16b, v<b3>.16b, #8
    smull v<eo7>.2d, v<a0>.2s, v<flip_b3>.2s
    smlal2 v<eo7>.2d, v<a0>.4s, v<flip_b3>.4s
    smlal v<eo7>.2d, v<a1>.2s, v<flip_b2>.2s
    smlal2 v<eo7>.2d, v<a1>.4s, v<flip_b2>.4s
    smlal v<eo7>.2d, v<a2>.2s, v<flip_b1>.2s
    smlal2 v<eo7>.2d, v<a2>.4s, v<flip_b1>.4s
    smlal v<eo7>.2d, v<a3>.2s, v<flip_b0>.2s
    smlal2 v<eo7>.2d, v<a3>.4s, v<flip_b0>.4s
    smull v<eo8>.2d, v<a0>.2s, v<b4>.2s
    smlal2 v<eo8>.2d, v<a0>.4s, v<b3>.4s
    smlal v<eo8>.2d, v<a1>.2s, v<b3>.2s
    smlal2 v<eo8>.2d, v<a1>.4s, v<b2>.4s
    smlal v<eo8>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<eo8>.2d, v<a2>.4s, v<b1>.4s
    smlal v<eo8>.2d, v<a3>.2s, v<b1>.2s
    smlal2 v<eo8>.2d, v<a3>.4s, v<b0>.4s
    smlal v<eo8>.2d, v<a4>.2s, v<b0>.2s
    ext v<joined>.16b, v<eo6>.16b, v<eo8>.16b, #8
    add v<adj6>.2d, v<eo7>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo6>.2d, v<eo7>.2d
    ext v<previous>.16b, v<adj4>.16b, v<adj6>.16b, #8
    sub v<projection6>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection6>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj6>.2d, #34
    usra v<projection6>.2d, v<bottom>.2d, #4
    ldp w<xa8>, w<xb8>, [x0, #64] // @slothy:reads=[m4] @slothy:writes=[m22]
    smull x<sum6>, w<xa0>, w<xb6>
    smaddl x<sum6>, w<xa1>, w<xb5>, x<sum6>
    smaddl x<sum6>, w<xa2>, w<xb4>, x<sum6>
    smaddl x<sum6>, w<xa3>, w<xb3>, x<sum6>
    smaddl x<sum6>, w<xa4>, w<xb2>, x<sum6>
    smaddl x<sum6>, w<xa5>, w<xb1>, x<sum6>
    smaddl x<sum6>, w<xa6>, w<xb0>, x<sum6>
    smull x<sum7>, w<xa0>, w<xb7>
    smaddl x<sum7>, w<xa1>, w<xb6>, x<sum7>
    smaddl x<sum7>, w<xa2>, w<xb5>, x<sum7>
    smaddl x<sum7>, w<xa3>, w<xb4>, x<sum7>
    smaddl x<sum7>, w<xa4>, w<xb3>, x<sum7>
    smaddl x<sum7>, w<xa5>, w<xb2>, x<sum7>
    smaddl x<sum7>, w<xa6>, w<xb1>, x<sum7>
    smaddl x<sum7>, w<xa7>, w<xb0>, x<sum7>
    str q<projection6>, [x0, #64] // @slothy:reads=[m4,m22] @slothy:writes=[m23]
    ldp x<p6>, x<p7>, [x0, #64] // @slothy:reads=[m23] @slothy:writes=[m24]
    add x<s6>, x<sum6>, x<p6>
    add x<s7>, x<sum7>, x<p7>
    adc x<s6>, x<s6>, x<quot5>
    asr x<quot7>, x<s7>, #60
    str x<s6>, [x0, #45] // @slothy:reads=[m15,m20] @slothy:writes=[m25]
    lsr x<portion>, x<s6>, #56
    adds x<pair>, x<portion>, x<s7>, lsl #4
    str x<pair>, [x0, #52] // @slothy:reads=[m20,m25]
    // Columns 8 and 9. Project the adjacent sums before the paired carry.
    smull2 v<eo9>.2d, v<a0>.4s, v<b4>.4s
    smlal v<eo9>.2d, v<a1>.2s, v<flip_b3>.2s
    smlal2 v<eo9>.2d, v<a1>.4s, v<flip_b3>.4s
    smlal v<eo9>.2d, v<a2>.2s, v<flip_b2>.2s
    smlal2 v<eo9>.2d, v<a2>.4s, v<flip_b2>.4s
    smlal v<eo9>.2d, v<a3>.2s, v<flip_b1>.2s
    smlal2 v<eo9>.2d, v<a3>.4s, v<flip_b1>.4s
    smlal v<eo9>.2d, v<a4>.2s, v<flip_b0>.2s
    smull v<eo10>.2d, v<a1>.2s, v<b4>.2s
    smlal2 v<eo10>.2d, v<a1>.4s, v<b3>.4s
    smlal v<eo10>.2d, v<a2>.2s, v<b3>.2s
    smlal2 v<eo10>.2d, v<a2>.4s, v<b2>.4s
    smlal v<eo10>.2d, v<a3>.2s, v<b2>.2s
    smlal2 v<eo10>.2d, v<a3>.4s, v<b1>.4s
    smlal v<eo10>.2d, v<a4>.2s, v<b1>.2s
    ext v<joined>.16b, v<eo8>.16b, v<eo10>.16b, #8
    add v<adj8>.2d, v<eo9>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo8>.2d, v<eo9>.2d
    ext v<previous>.16b, v<adj6>.16b, v<adj8>.16b, #8
    sub v<projection8>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection8>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj8>.2d, #34
    usra v<projection8>.2d, v<bottom>.2d, #4
    smull x<sum8>, w<xa0>, w<xb8>
    smaddl x<sum8>, w<xa1>, w<xb7>, x<sum8>
    smaddl x<sum8>, w<xa2>, w<xb6>, x<sum8>
    smaddl x<sum8>, w<xa3>, w<xb5>, x<sum8>
    smaddl x<sum8>, w<xa4>, w<xb4>, x<sum8>
    smaddl x<sum8>, w<xa5>, w<xb3>, x<sum8>
    smaddl x<sum8>, w<xa6>, w<xb2>, x<sum8>
    smaddl x<sum8>, w<xa7>, w<xb1>, x<sum8>
    smaddl x<sum8>, w<xa8>, w<xb0>, x<sum8>
    smull x<sum9>, w<xa1>, w<xb8>
    smaddl x<sum9>, w<xa2>, w<xb7>, x<sum9>
    smaddl x<sum9>, w<xa3>, w<xb6>, x<sum9>
    smaddl x<sum9>, w<xa4>, w<xb5>, x<sum9>
    smaddl x<sum9>, w<xa5>, w<xb4>, x<sum9>
    smaddl x<sum9>, w<xa6>, w<xb3>, x<sum9>
    smaddl x<sum9>, w<xa7>, w<xb2>, x<sum9>
    smaddl x<sum9>, w<xa8>, w<xb1>, x<sum9>
    str q<projection8>, [x0, #80] // @slothy:writes=[m26]
    ldp x<p8>, x<p9>, [x0, #80] // @slothy:reads=[m26] @slothy:writes=[m27]
    add x<s8>, x<sum8>, x<p8>
    add x<s9>, x<sum9>, x<p9>
    adc x<s8>, x<s8>, x<quot7>
    asr x<quot9>, x<s9>, #60
    str x<s8>, [x0, #60] // @slothy:reads=[m20,m24] @slothy:writes=[m28]
    lsr x<portion>, x<s8>, #56
    adds x<pair>, x<portion>, x<s9>, lsl #4
    str x<pair>, [x0, #67] // @slothy:reads=[m24,m28]
    // Columns 10 and 11. Project the adjacent sums before the paired carry.
    smull2 v<eo11>.2d, v<a1>.4s, v<b4>.4s
    smlal v<eo11>.2d, v<a2>.2s, v<flip_b3>.2s
    smlal2 v<eo11>.2d, v<a2>.4s, v<flip_b3>.4s
    smlal v<eo11>.2d, v<a3>.2s, v<flip_b2>.2s
    smlal2 v<eo11>.2d, v<a3>.4s, v<flip_b2>.4s
    smlal v<eo11>.2d, v<a4>.2s, v<flip_b1>.2s
    smull v<eo12>.2d, v<a2>.2s, v<b4>.2s
    smlal2 v<eo12>.2d, v<a2>.4s, v<b3>.4s
    smlal v<eo12>.2d, v<a3>.2s, v<b3>.2s
    smlal2 v<eo12>.2d, v<a3>.4s, v<b2>.4s
    smlal v<eo12>.2d, v<a4>.2s, v<b2>.2s
    ext v<joined>.16b, v<eo10>.16b, v<eo12>.16b, #8
    add v<adj10>.2d, v<eo11>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo10>.2d, v<eo11>.2d
    ext v<previous>.16b, v<adj8>.16b, v<adj10>.16b, #8
    sub v<projection10>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection10>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj10>.2d, #34
    usra v<projection10>.2d, v<bottom>.2d, #4
    smull x<sum10>, w<xa2>, w<xb8>
    smaddl x<sum10>, w<xa3>, w<xb7>, x<sum10>
    smaddl x<sum10>, w<xa4>, w<xb6>, x<sum10>
    smaddl x<sum10>, w<xa5>, w<xb5>, x<sum10>
    smaddl x<sum10>, w<xa6>, w<xb4>, x<sum10>
    smaddl x<sum10>, w<xa7>, w<xb3>, x<sum10>
    smaddl x<sum10>, w<xa8>, w<xb2>, x<sum10>
    smull x<sum11>, w<xa3>, w<xb8>
    smaddl x<sum11>, w<xa4>, w<xb7>, x<sum11>
    smaddl x<sum11>, w<xa5>, w<xb6>, x<sum11>
    smaddl x<sum11>, w<xa6>, w<xb5>, x<sum11>
    smaddl x<sum11>, w<xa7>, w<xb4>, x<sum11>
    smaddl x<sum11>, w<xa8>, w<xb3>, x<sum11>
    str q<projection10>, [x0, #96] // @slothy:writes=[m29]
    ldp x<p10>, x<p11>, [x0, #96] // @slothy:reads=[m29] @slothy:writes=[m30]
    add x<s10>, x<sum10>, x<p10>
    add x<s11>, x<sum11>, x<p11>
    adc x<s10>, x<s10>, x<quot9>
    asr x<quot11>, x<s11>, #60
    str x<s10>, [x0, #75] // @slothy:reads=[m24,m27] @slothy:writes=[m31]
    lsr x<portion>, x<s10>, #56
    adds x<pair>, x<portion>, x<s11>, lsl #4
    str x<pair>, [x0, #82] // @slothy:reads=[m27,m31]
    // Columns 12 and 13. Project the adjacent sums before the paired carry.
    smull2 v<eo13>.2d, v<a2>.4s, v<b4>.4s
    smlal v<eo13>.2d, v<a3>.2s, v<flip_b3>.2s
    smlal2 v<eo13>.2d, v<a3>.4s, v<flip_b3>.4s
    smlal v<eo13>.2d, v<a4>.2s, v<flip_b2>.2s
    smull v<eo14>.2d, v<a3>.2s, v<b4>.2s
    smlal2 v<eo14>.2d, v<a3>.4s, v<b3>.4s
    smlal v<eo14>.2d, v<a4>.2s, v<b3>.2s
    ext v<joined>.16b, v<eo12>.16b, v<eo14>.16b, #8
    add v<adj12>.2d, v<eo13>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo12>.2d, v<eo13>.2d
    ext v<previous>.16b, v<adj10>.16b, v<adj12>.16b, #8
    sub v<projection12>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection12>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj12>.2d, #34
    usra v<projection12>.2d, v<bottom>.2d, #4
    smull x<sum12>, w<xa4>, w<xb8>
    smaddl x<sum12>, w<xa5>, w<xb7>, x<sum12>
    smaddl x<sum12>, w<xa6>, w<xb6>, x<sum12>
    smaddl x<sum12>, w<xa7>, w<xb5>, x<sum12>
    smaddl x<sum12>, w<xa8>, w<xb4>, x<sum12>
    smull x<sum13>, w<xa5>, w<xb8>
    smaddl x<sum13>, w<xa6>, w<xb7>, x<sum13>
    smaddl x<sum13>, w<xa7>, w<xb6>, x<sum13>
    smaddl x<sum13>, w<xa8>, w<xb5>, x<sum13>
    str q<projection12>, [x0, #112] // @slothy:writes=[m32]
    ldp x<p12>, x<p13>, [x0, #112] // @slothy:reads=[m32] @slothy:writes=[m33]
    add x<s12>, x<sum12>, x<p12>
    add x<s13>, x<sum13>, x<p13>
    adc x<s12>, x<s12>, x<quot11>
    asr x<quot13>, x<s13>, #60
    str x<s12>, [x0, #90] // @slothy:reads=[m27,m30] @slothy:writes=[m34]
    lsr x<portion>, x<s12>, #56
    adds x<pair>, x<portion>, x<s13>, lsl #4
    str x<pair>, [x0, #97] // @slothy:reads=[m30,m34]
    // Columns 14 and 15. Project the adjacent sums before the paired carry.
    smull2 v<eo15>.2d, v<a3>.4s, v<b4>.4s
    smlal v<eo15>.2d, v<a4>.2s, v<flip_b3>.2s
    smull v<eo16>.2d, v<a4>.2s, v<b4>.2s
    ext v<joined>.16b, v<eo14>.16b, v<eo16>.16b, #8
    add v<adj14>.2d, v<eo15>.2d, v<joined>.2d
    addp v<diag>.2d, v<eo14>.2d, v<eo15>.2d
    ext v<previous>.16b, v<adj12>.16b, v<adj14>.16b, #8
    sub v<projection14>.2d, v<bias>.2d, v<diag>.2d
    ssra v<projection14>.2d, v<previous>.2d, #30
    shl v<bottom>.2d, v<adj14>.2d, #34
    usra v<projection14>.2d, v<bottom>.2d, #4
    smull x<sum14>, w<xa6>, w<xb8>
    smaddl x<sum14>, w<xa7>, w<xb7>, x<sum14>
    smaddl x<sum14>, w<xa8>, w<xb6>, x<sum14>
    smull x<sum15>, w<xa7>, w<xb8>
    smaddl x<sum15>, w<xa8>, w<xb7>, x<sum15>
    umov x<p14>, v<projection14>.d[0]
    umov x<p15>, v<projection14>.d[1]
    add x<s14>, x<sum14>, x<p14>
    add x<s15>, x<sum15>, x<p15>
    adc x<s14>, x<s14>, x<quot13>
    asr x<quot15>, x<s15>, #60
    str x<s14>, [x0, #105] // @slothy:reads=[m30,m33] @slothy:writes=[m35]
    lsr x<portion>, x<s14>, #56
    adds x<pair>, x<portion>, x<s15>, lsl #4
    str x<pair>, [x0, #112] // @slothy:reads=[m33,m35]
    // The final partial row occupies only the remaining bytes of out.
    smull v<last>.2d, v<a4>.2s, v<a4>.s[2]
    smlal2 v<last>.2d, v<a4>.4s, v<a4>.s[0]
    ssra v<last>.2d, v<adj14>.2d, #30
    umov x<lastY>, v<last>.d[1]
    umov x<lastO>, v<eo16>.d[1]
    adc x<top>, x<lastY>, x<quot15>
    add x<top>, x<top>, x<lastO>, lsl #30
    str x<top>, [x0, #120] // @slothy:reads=[m33]
slothy_zone0_end:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x25, x26, [sp, #48]
    ldp x27, x28, [sp, #64]
    ldp d8, d9, [sp, #80]
    ldp d10, d11, [sp, #96]
    ldp d12, d13, [sp, #112]
    ldp d14, d15, [sp, #128]
    add sp, sp, #144
    ret
.size mul512, .-mul512

.section .rodata
.p2align 4
.Lfirst_hi:
    .word 17, 19, 21, 23
.Lfirst_lo:
    .word -33, -15, -13, -11
.Lmid_lo:
    .word -17, -15, -13, -11
.Lpairbias:
    .word 0, -2147483648, -8, -1
.section .note.GNU-stack,"",%progbits
