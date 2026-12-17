// @id: mull_512bits__16
// @tags: signed-radix30, even-odd, neon, paired-carry, karatsuba
// @parent: mull_768bits__38
// @note: Shift by 7, direct E/O and split S, 0 scalar chunks.
//
// x0 = out[16], x1 = a[8], x2 = b[8]. Disjoint, eight-byte aligned.
// Recode each operand times 2^7 into 18 centered digits in base B=2^30.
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
// Split nine coefficients as L[4],H[5]. Let P=L*L, Q=H*H, D=(H-L)*(H-L).
// Reuse M[j]=P[j+4]+Q[j]. The two interior rows are P[j]+M[j]-D[j]
// and Q[j+4]+M[j]-D[j+4]. D[8] cancels Q[8] in the middle.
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
    sub v<rows5>.4s, v<rows2>.4s, v<rows0>.4s
    str q<rows5>, [x0, #80] // @slothy:writes=[m3]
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
    str q<rows3>, [x0, #48] // @slothy:writes=[m4]
    sub v<rows6>.4s, v<rows3>.4s, v<rows1>.4s
    str q<rows6>, [x0, #96] // @slothy:writes=[m5]
    ldr d<ta>, [x1, #56]
    ldr d<tb>, [x2, #56]
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    ushr v<te>.2d, v<tails>.2d, #23
    ushr v<to>.2d, v<tails>.2d, #53
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    srshr v<a4>.4s, v<windows>.4s, #2
    zip2 v<b4>.2d, v<a4>.2d, v<a4>.2d
    addp v<rows4>.4s, v<a4>.4s, v<b4>.4s
    str q<rows4>, [x0, #64] // @slothy:writes=[m6]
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
    ldp w<xa0>, w<xa1>, [x0, #0] // @slothy:reads=[m0] @slothy:writes=[m7]
    ldp w<xb0>, w<xb1>, [x0, #8] // @slothy:reads=[m0] @slothy:writes=[m8]
    ldp w<xa2>, w<xa3>, [x0, #16] // @slothy:reads=[m1] @slothy:writes=[m9]
    ldp w<xb2>, w<xb3>, [x0, #24] // @slothy:reads=[m1] @slothy:writes=[m10]
    umov x<lowest>, v<eo0>.d[0]
    lsr x<low>, x<lowest>, #14
    str w<low>, [x0] // @slothy:reads=[m7] @slothy:writes=[m11]
    smull x<xL0>, w<xa0>, w<xb0>
    smull x<xL1>, w<xa0>, w<xb1>
    smaddl x<xL1>, w<xa1>, w<xb0>, x<xL1>
    str q<projection0>, [x0, #16] // @slothy:reads=[m9,m10] @slothy:writes=[m12]
    ldp x<p0>, x<p1>, [x0, #16] // @slothy:reads=[m12] @slothy:writes=[m13]
    add x<s0>, x<xL0>, x<p0>
    add x<s1>, x<xL1>, x<p1>
    asr x<quot1>, x<s1>, #60
    str x<s0>, [x0, #2] // @slothy:reads=[m7,m8,m11] @slothy:writes=[m14]
    lsr x<portion>, x<s0>, #56
    adds x<pair>, x<portion>, x<s1>, lsl #4
    str x<pair>, [x0, #9] // @slothy:reads=[m8,m13,m14]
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
    ldp w<xa4>, w<xa5>, [x0, #32] // @slothy:reads=[m2] @slothy:writes=[m15]
    ldp w<xb4>, w<xb5>, [x0, #40] // @slothy:reads=[m2] @slothy:writes=[m16]
    smull x<xL2>, w<xa0>, w<xb2>
    smaddl x<xL2>, w<xa1>, w<xb1>, x<xL2>
    smaddl x<xL2>, w<xa2>, w<xb0>, x<xL2>
    smull x<xL3>, w<xa0>, w<xb3>
    smaddl x<xL3>, w<xa1>, w<xb2>, x<xL3>
    smaddl x<xL3>, w<xa2>, w<xb1>, x<xL3>
    smaddl x<xL3>, w<xa3>, w<xb0>, x<xL3>
    str q<projection2>, [x0, #32] // @slothy:reads=[m15,m16] @slothy:writes=[m17]
    ldp x<p2>, x<p3>, [x0, #32] // @slothy:reads=[m17] @slothy:writes=[m18]
    add x<s2>, x<xL2>, x<p2>
    add x<s3>, x<xL3>, x<p3>
    adc x<s2>, x<s2>, x<quot1>
    asr x<quot3>, x<s3>, #60
    str x<s2>, [x0, #17] // @slothy:reads=[m13] @slothy:writes=[m19]
    lsr x<portion>, x<s2>, #56
    adds x<pair>, x<portion>, x<s3>, lsl #4
    str x<pair>, [x0, #24] // @slothy:reads=[m13,m19]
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
    ldp w<xa6>, w<xa7>, [x0, #48] // @slothy:reads=[m4] @slothy:writes=[m20]
    ldp w<xb6>, w<xb7>, [x0, #56] // @slothy:reads=[m4] @slothy:writes=[m21]
    smull x<xM0>, w<xa1>, w<xb3>
    smaddl x<xM0>, w<xa2>, w<xb2>, x<xM0>
    smaddl x<xM0>, w<xa3>, w<xb1>, x<xM0>
    smaddl x<xM0>, w<xa4>, w<xb4>, x<xM0>
    ldp w<za0>, w<za1>, [x0, #80] // @slothy:reads=[m3] @slothy:writes=[m22]
    ldp w<zb0>, w<zb1>, [x0, #88] // @slothy:reads=[m3] @slothy:writes=[m23]
    smsubl x<sum4>, w<za0>, w<zb0>, x<xL0>
    add x<sum4>, x<sum4>, x<xM0>
    smull x<xM1>, w<xa2>, w<xb3>
    smaddl x<xM1>, w<xa3>, w<xb2>, x<xM1>
    smaddl x<xM1>, w<xa4>, w<xb5>, x<xM1>
    smaddl x<xM1>, w<xa5>, w<xb4>, x<xM1>
    smsubl x<sum5>, w<za0>, w<zb1>, x<xL1>
    smsubl x<sum5>, w<za1>, w<zb0>, x<sum5>
    add x<sum5>, x<sum5>, x<xM1>
    str q<projection4>, [x0, #48] // @slothy:reads=[m20,m21] @slothy:writes=[m24]
    ldp x<p4>, x<p5>, [x0, #48] // @slothy:reads=[m24] @slothy:writes=[m25]
    add x<s4>, x<sum4>, x<p4>
    add x<s5>, x<sum5>, x<p5>
    adc x<s4>, x<s4>, x<quot3>
    asr x<quot5>, x<s5>, #60
    str x<s4>, [x0, #32] // @slothy:reads=[m18] @slothy:writes=[m26]
    lsr x<portion>, x<s4>, #56
    adds x<pair>, x<portion>, x<s5>, lsl #4
    str x<pair>, [x0, #39] // @slothy:reads=[m18,m26]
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
    ldp w<xa8>, w<xb8>, [x0, #64] // @slothy:reads=[m6] @slothy:writes=[m27]
    smull x<xM2>, w<xa3>, w<xb3>
    smaddl x<xM2>, w<xa4>, w<xb6>, x<xM2>
    smaddl x<xM2>, w<xa5>, w<xb5>, x<xM2>
    smaddl x<xM2>, w<xa6>, w<xb4>, x<xM2>
    ldp w<za2>, w<za3>, [x0, #96] // @slothy:reads=[m5] @slothy:writes=[m28]
    ldp w<zb2>, w<zb3>, [x0, #104] // @slothy:reads=[m5] @slothy:writes=[m29]
    smsubl x<sum6>, w<za0>, w<zb2>, x<xL2>
    smsubl x<sum6>, w<za1>, w<zb1>, x<sum6>
    smsubl x<sum6>, w<za2>, w<zb0>, x<sum6>
    add x<sum6>, x<sum6>, x<xM2>
    smull x<xM3>, w<xa4>, w<xb7>
    smaddl x<xM3>, w<xa5>, w<xb6>, x<xM3>
    smaddl x<xM3>, w<xa6>, w<xb5>, x<xM3>
    smaddl x<xM3>, w<xa7>, w<xb4>, x<xM3>
    smsubl x<sum7>, w<za0>, w<zb3>, x<xL3>
    smsubl x<sum7>, w<za1>, w<zb2>, x<sum7>
    smsubl x<sum7>, w<za2>, w<zb1>, x<sum7>
    smsubl x<sum7>, w<za3>, w<zb0>, x<sum7>
    add x<sum7>, x<sum7>, x<xM3>
    str q<projection6>, [x0, #64] // @slothy:reads=[m6,m27] @slothy:writes=[m30]
    ldp x<p6>, x<p7>, [x0, #64] // @slothy:reads=[m30] @slothy:writes=[m31]
    add x<s6>, x<sum6>, x<p6>
    add x<s7>, x<sum7>, x<p7>
    adc x<s6>, x<s6>, x<quot5>
    asr x<quot7>, x<s7>, #60
    str x<s6>, [x0, #47] // @slothy:reads=[m18,m25] @slothy:writes=[m32]
    lsr x<portion>, x<s6>, #56
    adds x<pair>, x<portion>, x<s7>, lsl #4
    str x<pair>, [x0, #54] // @slothy:reads=[m25,m32]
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
    smull x<xH4>, w<xa4>, w<xb8>
    smaddl x<xH4>, w<xa5>, w<xb7>, x<xH4>
    smaddl x<xH4>, w<xa6>, w<xb6>, x<xH4>
    smaddl x<xH4>, w<xa7>, w<xb5>, x<xH4>
    smaddl x<xH4>, w<xa8>, w<xb4>, x<xH4>
    smsubl x<xM0>, w<za0>, w<xb8>, x<xM0>
    smsubl x<xM0>, w<za1>, w<zb3>, x<xM0>
    smsubl x<xM0>, w<za2>, w<zb2>, x<xM0>
    smsubl x<xM0>, w<za3>, w<zb1>, x<xM0>
    smsubl x<xM0>, w<xa8>, w<zb0>, x<xM0>
    add x<sum8>, x<xM0>, x<xH4>
    smull x<xH5>, w<xa5>, w<xb8>
    smaddl x<xH5>, w<xa6>, w<xb7>, x<xH5>
    smaddl x<xH5>, w<xa7>, w<xb6>, x<xH5>
    smaddl x<xH5>, w<xa8>, w<xb5>, x<xH5>
    smsubl x<xM1>, w<za1>, w<xb8>, x<xM1>
    smsubl x<xM1>, w<za2>, w<zb3>, x<xM1>
    smsubl x<xM1>, w<za3>, w<zb2>, x<xM1>
    smsubl x<xM1>, w<xa8>, w<zb1>, x<xM1>
    add x<sum9>, x<xM1>, x<xH5>
    str q<projection8>, [x0, #80] // @slothy:reads=[m22,m23] @slothy:writes=[m33]
    ldp x<p8>, x<p9>, [x0, #80] // @slothy:reads=[m33] @slothy:writes=[m34]
    add x<s8>, x<sum8>, x<p8>
    add x<s9>, x<sum9>, x<p9>
    adc x<s8>, x<s8>, x<quot7>
    asr x<quot9>, x<s9>, #60
    str x<s8>, [x0, #62] // @slothy:reads=[m25,m31] @slothy:writes=[m35]
    lsr x<portion>, x<s8>, #56
    adds x<pair>, x<portion>, x<s9>, lsl #4
    str x<pair>, [x0, #69] // @slothy:reads=[m31,m35]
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
    smull x<xH6>, w<xa6>, w<xb8>
    smaddl x<xH6>, w<xa7>, w<xb7>, x<xH6>
    smaddl x<xH6>, w<xa8>, w<xb6>, x<xH6>
    smsubl x<xM2>, w<za2>, w<xb8>, x<xM2>
    smsubl x<xM2>, w<za3>, w<zb3>, x<xM2>
    smsubl x<xM2>, w<xa8>, w<zb2>, x<xM2>
    add x<sum10>, x<xM2>, x<xH6>
    smull x<xH7>, w<xa7>, w<xb8>
    smaddl x<xH7>, w<xa8>, w<xb7>, x<xH7>
    smsubl x<xM3>, w<za3>, w<xb8>, x<xM3>
    smsubl x<xM3>, w<xa8>, w<zb3>, x<xM3>
    add x<sum11>, x<xM3>, x<xH7>
    str q<projection10>, [x0, #96] // @slothy:reads=[m28,m29] @slothy:writes=[m36]
    ldp x<p10>, x<p11>, [x0, #96] // @slothy:reads=[m36] @slothy:writes=[m37]
    add x<s10>, x<sum10>, x<p10>
    add x<s11>, x<sum11>, x<p11>
    adc x<s10>, x<s10>, x<quot9>
    asr x<quot11>, x<s11>, #60
    str x<s10>, [x0, #77] // @slothy:reads=[m31,m34] @slothy:writes=[m38]
    lsr x<portion>, x<s10>, #56
    adds x<pair>, x<portion>, x<s11>, lsl #4
    str x<pair>, [x0, #84] // @slothy:reads=[m34,m38]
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
    str q<projection12>, [x0, #112] // @slothy:writes=[m39]
    ldp x<p12>, x<p13>, [x0, #112] // @slothy:reads=[m39] @slothy:writes=[m40]
    add x<s12>, x<xH4>, x<p12>
    add x<s13>, x<xH5>, x<p13>
    adc x<s12>, x<s12>, x<quot11>
    asr x<quot13>, x<s13>, #60
    str x<s12>, [x0, #92] // @slothy:reads=[m34,m37] @slothy:writes=[m41]
    lsr x<portion>, x<s12>, #56
    adds x<pair>, x<portion>, x<s13>, lsl #4
    str x<pair>, [x0, #99] // @slothy:reads=[m37,m41]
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
    umov x<p14>, v<projection14>.d[0]
    umov x<p15>, v<projection14>.d[1]
    add x<s14>, x<xH6>, x<p14>
    add x<s15>, x<xH7>, x<p15>
    adc x<s14>, x<s14>, x<quot13>
    asr x<quot15>, x<s15>, #60
    str x<s14>, [x0, #107] // @slothy:reads=[m37,m40] @slothy:writes=[m42]
    lsr x<portion>, x<s14>, #56
    adds x<pair>, x<portion>, x<s15>, lsl #4
    str x<pair>, [x0, #114] // @slothy:reads=[m40,m42]
    // The final partial row occupies only the remaining bytes of out.
    smull x<xH8>, w<xa8>, w<xb8>
    umov x<lastE>, v<eo16>.d[0]
    umov x<lastO>, v<eo16>.d[1]
    umov x<lastT>, v<adj14>.d[1]
    sub x<lastY>, x<xH8>, x<lastE>
    sub x<lastY>, x<lastY>, x<lastO>
    add x<lastY>, x<lastY>, x<lastT>, asr #30
    adc x<top>, x<lastY>, x<quot15>
    add x<top>, x<top>, x<lastO>, lsl #30
    str w<top>, [x0, #122] // @slothy:reads=[m40] @slothy:writes=[m43]
    lsr x<rest>, x<top>, #16
    str w<rest>, [x0, #124] // @slothy:reads=[m40,m43]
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
    .word 9, 11, 13, 15
.Lfirst_lo:
    .word -33, -23, -21, -19
.Lmid_lo:
    .word -25, -23, -21, -19
.Lpairbias:
    .word 0, -2147483648, -8, -1
.section .note.GNU-stack,"",%progbits
