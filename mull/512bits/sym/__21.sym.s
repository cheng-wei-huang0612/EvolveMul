// @id: mull_512bits__21
// @tags: signed-radix30, even-odd, neon, paired-carry, karatsuba
// @parent: mull_512bits__16
// @note: Shift by 15, fuse seven quotients, transfer mask 0x00.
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
// Split nine coefficients as L[4],H[5]. Let P=L*L, Q=H*H, D=(H-L)*(H-L).
// Reuse M[j]=P[j+4]+Q[j]. The two interior rows are P[j]+M[j]-D[j]
// and Q[j+4]+M[j]-D[j+4]. D[8] cancels Q[8] in the middle.
// Each input begins with 15 zero bits. E[0] is divisible by B.
// The first 16 chunks start at output bit zero. The last term occupies
// one full word and is evaluated modulo 2^64 with no high store.
// Form degree 4 through 7 of Q and D in two NEON pairs.
// Q contributes to two projections. D enters with the opposite sign.
// Advance all upper windows by one byte and compensate in the shift tables.
// Reuse Q+bias for both consumers, including the final corner pair.
// Split E and O independently as 4+5. Use 65 widening products.
// The highest difference product equals Q[8] and cancels at degree 12.
// Combine the last cross product, diagonal and quotient in lane one.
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
// CFGpreprocessor v1 input=6eabda12a03f9e1a48c7003a9b2d8128834603600293c6b1b185a418209c52db preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldr q<upper_dag2>, [x1]
    ldr q<upper_dag7>, [x2]
    ldr q<first_hi>, .Lfirst_hi
    ext v<lower_dag8>.16b, v<first_hi>.16b, v<upper_dag7>.16b, #12
    ext v<lower_dag3>.16b, v<first_hi>.16b, v<upper_dag2>.16b, #12
    ldr q<mid_lo>, .Lmid_lo
    urshl v<b0>.4s, v<lower_dag8>.4s, v<mid_lo>.4s
    ushl v<high_dag10>.4s, v<upper_dag7>.4s, v<first_hi>.4s
    ushl v<high_dag5>.4s, v<upper_dag2>.4s, v<first_hi>.4s
    urshl v<a0>.4s, v<lower_dag3>.4s, v<mid_lo>.4s
    ssra v<a0>.4s, v<high_dag5>.4s, #2
    ssra v<b0>.4s, v<high_dag10>.4s, #2
    addp v<rows0>.4s, v<a0>.4s, v<b0>.4s
    str q<rows0>, [x0, #0] // @slothy:writes=[m0]
    ldr q<lower_dag14>, [x1, #11]
    ldr q<upper_dag15>, [x1, #15]
    ldr q<lower_dag19>, [x2, #11]
    ldr q<upper_dag20>, [x2, #15]
    urshl v<a1>.4s, v<lower_dag14>.4s, v<mid_lo>.4s
    ushl v<high_dag22>.4s, v<upper_dag20>.4s, v<first_hi>.4s
    urshl v<b1>.4s, v<lower_dag19>.4s, v<mid_lo>.4s
    ushl v<high_dag17>.4s, v<upper_dag15>.4s, v<first_hi>.4s
    ssra v<a1>.4s, v<high_dag17>.4s, #2
    ssra v<b1>.4s, v<high_dag22>.4s, #2
    addp v<rows1>.4s, v<a1>.4s, v<b1>.4s
    str q<rows1>, [x0, #16] // @slothy:writes=[m1]
    ldr q<lower_dag31>, [x2, #26]
    urshl v<b2>.4s, v<lower_dag31>.4s, v<mid_lo>.4s
    ldr q<upper_dag27>, [x1, #30]
    ldr q<upper_dag32>, [x2, #30]
    ldr q<lower_dag26>, [x1, #26]
    ushl v<high_dag34>.4s, v<upper_dag32>.4s, v<first_hi>.4s
    urshl v<a2>.4s, v<lower_dag26>.4s, v<mid_lo>.4s
    ushl v<high_dag29>.4s, v<upper_dag27>.4s, v<first_hi>.4s
    ssra v<a2>.4s, v<high_dag29>.4s, #2
    ssra v<b2>.4s, v<high_dag34>.4s, #2
    addp v<rows2>.4s, v<a2>.4s, v<b2>.4s
    sub v<rows5>.4s, v<rows2>.4s, v<rows0>.4s
    str q<rows5>, [x0, #80] // @slothy:writes=[m3]
    str q<rows2>, [x0, #32] // @slothy:writes=[m2]
    ldr q<lower>, [x2, #41]
    ldr q<lower_dag40>, [x1, #41]
    ldr q<upper_dag41>, [x1, #45]
    ushl v<high_dag43>.4s, v<upper_dag41>.4s, v<first_hi>.4s
    ldr q<upper>, [x2, #45]
    urshl v<a3>.4s, v<lower_dag40>.4s, v<mid_lo>.4s
    urshl v<b3>.4s, v<lower>.4s, v<mid_lo>.4s
    ssra v<a3>.4s, v<high_dag43>.4s, #2
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    ssra v<b3>.4s, v<high>.4s, #2
    addp v<rows3>.4s, v<a3>.4s, v<b3>.4s
    sub v<rows6>.4s, v<rows3>.4s, v<rows1>.4s
    str q<rows6>, [x0, #96] // @slothy:writes=[m5]
    str q<rows3>, [x0, #48] // @slothy:writes=[m4]
    ldr d<tb>, [x2, #56]
    ldr d<ta>, [x1, #56]
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    ushr v<to>.2d, v<tails>.2d, #45
    ushr v<te>.2d, v<tails>.2d, #15
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    srshr v<a4>.4s, v<windows>.4s, #2
    smull v<eo12>.2d, v<a4>.2s, v<b2>.2s
    smull2 v<share0>.2d, v<a1>.4s, v<b0>.4s
    smull v<eo2>.2d, v<a1>.2s, v<b0>.2s
    ext v<swapped_b2>.16b, v<b2>.16b, v<b2>.16b, #8
    ext v<swapped_b1>.16b, v<b1>.16b, v<b1>.16b, #8
    smlal v<share0>.2d, v<a1>.2s, v<b1>.2s
    smlal2 v<eo12>.2d, v<a3>.4s, v<b2>.4s
    ext v<swapped_b0>.16b, v<b0>.16b, v<b0>.16b, #8
    smull2 v<share2>.2d, v<a1>.4s, v<b1>.4s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    smull2 v<share1>.2d, v<a1>.4s, v<swapped_b1>.4s
    ext v<swapped_b3>.16b, v<b3>.16b, v<b3>.16b, #8
    smlal v<eo12>.2d, v<a3>.2s, v<b3>.2s
    smlal v<share2>.2d, v<a3>.2s, v<b2>.2s
    smull2 v<eo1>.2d, v<a0>.4s, v<swapped_b0>.4s
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    smull v<eo13>.2d, v<a4>.2s, v<swapped_b2>.2s
    smlal2 v<share0>.2d, v<a0>.4s, v<b1>.4s
    smlal v<share0>.2d, v<a2>.2s, v<b2>.2s
    zip2 v<b4>.2d, v<a4>.2d, v<a4>.2d
    smlal v<share1>.2d, v<a1>.2s, v<swapped_b1>.2s
    sub v<deltab1>.4s, v<b3>.4s, v<b1>.4s
    smull2 v<eo3>.2d, v<a1>.4s, v<swapped_b0>.4s
    smlal2 v<eo13>.2d, v<a3>.4s, v<swapped_b3>.4s
    smlal v<eo1>.2d, v<a0>.2s, v<swapped_b0>.2s
    smlal2 v<eo12>.2d, v<a2>.4s, v<b3>.4s
    smlal2 v<share2>.2d, v<a2>.4s, v<b2>.4s
    ext v<joined_dag70>.16b, v<eo0>.16b, v<eo2>.16b, #8
    smlal v<eo3>.2d, v<a1>.2s, v<swapped_b0>.2s
    smlal2 v<share1>.2d, v<a2>.4s, v<swapped_b2>.4s
    add v<adj0>.2d, v<eo1>.2d, v<joined_dag70>.2d
    smull2 v<share3>.2d, v<a3>.4s, v<swapped_b2>.4s
    smlal v<eo12>.2d, v<a2>.2s, v<b4>.2s
    smlal v<eo13>.2d, v<a3>.2s, v<swapped_b3>.2s
    smlal v<share2>.2d, v<a2>.2s, v<b3>.2s
    sub v<deltab0>.4s, v<b2>.4s, v<b0>.4s
    sub v<deltaa0>.4s, v<a2>.4s, v<a0>.4s
    smlal v<share1>.2d, v<a2>.2s, v<swapped_b2>.2s
    smlal v<share3>.2d, v<a3>.2s, v<swapped_b2>.2s
    addp v<diag_dag72>.2d, v<eo0>.2d, v<eo1>.2d
    smlal2 v<eo3>.2d, v<a0>.4s, v<swapped_b1>.4s
    smlal2 v<eo13>.2d, v<a2>.4s, v<b4>.4s
    sub v<deltaa1>.4s, v<a3>.4s, v<a1>.4s
    smlal v<eo3>.2d, v<a0>.2s, v<swapped_b1>.2s
    add v<eo4>.2d, v<eo0>.2d, v<share0>.2d
    ldr q<bias>, .Lpairbias
    zip1 v<previous_dag73>.2d, v<eo0>.2d, v<adj0>.2d
    smlsl v<eo4>.2d, v<deltaa0>.2s, v<deltab0>.2s
    sub v<projection0>.2d, v<bias>.2d, v<diag_dag72>.2d
    add v<eo8>.2d, v<eo12>.2d, v<share0>.2d
    smlal2 v<share3>.2d, v<a2>.4s, v<swapped_b3>.4s
    ldp w<xb0>, w<xb1>, [x0, #8] // @slothy:reads=[m0] @slothy:writes=[m7]
    ssra v<projection0>.2d, v<previous_dag73>.2d, #30
    add v<eo6>.2d, v<eo2>.2d, v<share2>.2d
    smlsl v<eo6>.2d, v<deltaa1>.2s, v<deltab0>.2s
    smlsl v<eo8>.2d, v<a4>.2s, v<deltab0>.2s
    ldp w<xa2>, w<xa3>, [x0, #16] // @slothy:reads=[m1] @slothy:writes=[m8]
    smlsl2 v<eo8>.2d, v<deltaa1>.4s, v<deltab0>.4s
    add v<eo5>.2d, v<eo1>.2d, v<share1>.2d
    add v<eo9>.2d, v<eo13>.2d, v<share1>.2d
    smlsl2 v<eo6>.2d, v<deltaa0>.4s, v<deltab0>.4s
    ext v<swapped_deltab0>.16b, v<deltab0>.16b, v<deltab0>.16b, #8
    smlsl v<eo9>.2d, v<a4>.2s, v<swapped_deltab0>.2s
    ldp w<xb2>, w<xb3>, [x0, #24] // @slothy:reads=[m1] @slothy:writes=[m9]
    smlal v<share3>.2d, v<a2>.2s, v<swapped_b3>.2s
    shl v<bottom_dag77>.2d, v<adj0>.2d, #34
    ldp w<xb4>, w<xb5>, [x0, #40] // @slothy:reads=[m2] @slothy:writes=[m14]
    usra v<projection0>.2d, v<bottom_dag77>.2d, #4
    ext v<joined_dag107>.16b, v<eo2>.16b, v<eo4>.16b, #8
    addp v<diag_dag109>.2d, v<eo2>.2d, v<eo3>.2d
    add v<adj2>.2d, v<eo3>.2d, v<joined_dag107>.2d
    smlsl v<eo6>.2d, v<deltaa0>.2s, v<deltab1>.2s
    ext v<previous_dag110>.16b, v<adj0>.16b, v<adj2>.16b, #8
    smlsl2 v<eo5>.2d, v<deltaa0>.4s, v<swapped_deltab0>.4s
    sub v<projection2>.2d, v<bias>.2d, v<diag_dag109>.2d
    str q<projection0>, [x0, #16] // @slothy:reads=[m8,m9] @slothy:writes=[m10]
    ext v<swapped_deltab1>.16b, v<deltab1>.16b, v<deltab1>.16b, #8
    add v<eo7>.2d, v<eo3>.2d, v<share3>.2d
    smlsl v<eo8>.2d, v<deltaa1>.2s, v<deltab1>.2s
    ldp w<xa0>, w<xa1>, [x0, #0] // @slothy:reads=[m0] @slothy:writes=[m6]
    smlsl2 v<eo9>.2d, v<deltaa1>.4s, v<swapped_deltab1>.4s
    smlsl2 v<eo8>.2d, v<deltaa0>.4s, v<deltab1>.4s
    smull x<xL0>, w<xa0>, w<xb0>
    smull x<xL1_dag84>, w<xa0>, w<xb1>
    smlsl2 v<eo7>.2d, v<deltaa1>.4s, v<swapped_deltab0>.4s
    smlsl v<eo9>.2d, v<deltaa1>.2s, v<swapped_deltab1>.2s
    smlsl v<eo5>.2d, v<deltaa0>.2s, v<swapped_deltab0>.2s
    ldp x<p0>, x<p1>, [x0, #16] // @slothy:reads=[m10] @slothy:writes=[m11]
    ssra v<projection2>.2d, v<previous_dag110>.2d, #30
    smull v<eo14>.2d, v<a4>.2s, v<b3>.2s
    smull x<xL2_dag117>, w<xa0>, w<xb2>
    smlal2 v<eo14>.2d, v<a3>.4s, v<b3>.4s
    ext v<joined_dag152>.16b, v<eo4>.16b, v<eo6>.16b, #8
    add v<adj4>.2d, v<eo5>.2d, v<joined_dag152>.2d
    addp v<diag_dag154>.2d, v<eo4>.2d, v<eo5>.2d
    addp v<rows4>.4s, v<a4>.4s, v<b4>.4s
    smaddl x<xL1>, w<xa1>, w<xb0>, x<xL1_dag84>
    smlal v<eo14>.2d, v<a3>.2s, v<b4>.2s
    smull x<xM0_dag162>, w<xa1>, w<xb3>
    smull x<xL3_dag120>, w<xa0>, w<xb3>
    smlsl v<eo7>.2d, v<deltaa1>.2s, v<swapped_deltab0>.2s
    shl v<bottom_dag113>.2d, v<adj2>.2d, #34
    usra v<projection2>.2d, v<bottom_dag113>.2d, #4
    ushr v<tip>.2d, v<rows4>.2d, #32
    smlsl v<eo8>.2d, v<deltaa0>.2s, v<b4>.2s
    smaddl x<xL2_dag118>, w<xa1>, w<xb1>, x<xL2_dag117>
    ldp w<xa4>, w<xa5>, [x0, #32] // @slothy:reads=[m2] @slothy:writes=[m13]
    add x<s1>, x<xL1>, x<p1>
    add x<s0>, x<xL0>, x<p0>
    smlsl2 v<eo9>.2d, v<deltaa0>.4s, v<b4>.4s
    smlsl2 v<eo7>.2d, v<deltaa0>.4s, v<swapped_deltab1>.4s
    smull v<eo15>.2d, v<a4>.2s, v<swapped_b3>.2s
    smaddl x<xL3_dag121>, w<xa1>, w<xb2>, x<xL3_dag120>
    sub v<projection4>.2d, v<bias>.2d, v<diag_dag154>.2d
    str x<s0>, [x0, #0] // @slothy:reads=[m6] @slothy:writes=[m12]
    smaddl x<xM0_dag163>, w<xa2>, w<xb2>, x<xM0_dag162>
    str q<projection2>, [x0, #32] // @slothy:reads=[m13,m14] @slothy:writes=[m15]
    ext v<previous_dag155>.16b, v<adj2>.16b, v<adj4>.16b, #8
    smaddl x<xL2>, w<xa2>, w<xb0>, x<xL2_dag118>
    add v<eo10>.2d, v<eo14>.2d, v<share2>.2d
    lsr x<portion_dag91>, x<s0>, #56
    trn2 v<qB>.2d, v<rows2>.2d, v<rows3>.2d
    ext v<qodd>.16b, v<qB>.16b, v<tip>.16b, #4
    ldp x<p2>, x<p3>, [x0, #32] // @slothy:reads=[m15] @slothy:writes=[m16]
    adds x<pair_dag92>, x<portion_dag91>, x<s1>, lsl #4
    ldp w<za0>, w<za1>, [x0, #80] // @slothy:reads=[m3] @slothy:writes=[m20]
    smlsl v<eo10>.2d, v<a4>.2s, v<deltab1>.2s
    ldp w<zb0>, w<zb1>, [x0, #88] // @slothy:reads=[m3] @slothy:writes=[m21]
    smlal2 v<eo15>.2d, v<a3>.4s, v<b4>.4s
    trn2 v<dB>.2d, v<rows5>.2d, v<rows6>.2d
    smaddl x<xL3_dag122>, w<xa2>, w<xb1>, x<xL3_dag121>
    smull x<xM1_dag170>, w<xa2>, w<xb3>
    add x<pre2>, x<xL2>, x<s1>, asr #60
    ext v<dodd>.16b, v<dB>.16b, v<tip>.16b, #4
    ssra v<projection4>.2d, v<previous_dag155>.2d, #30
    addp v<diag_dag262>.2d, v<eo8>.2d, v<eo9>.2d
    smlal2 v<diag_dag262>.2d, v<rows5>.4s, v<rows4>.s[0]
    smaddl x<xM0_dag164>, w<xa3>, w<xb1>, x<xM0_dag163>
    smlsl v<eo7>.2d, v<deltaa0>.2s, v<swapped_deltab1>.2s
    smull2 v<qcorner0_dag268>.2d, v<rows2>.4s, v<rows4>.s[0]
    smlal v<qcorner0_dag268>.2d, v<qodd>.2s, v<rows3>.s[1]
    smlsl2 v<eo10>.2d, v<deltaa1>.4s, v<deltab1>.4s
    smsubl x<sum4_dag168>, w<za0>, w<zb0>, x<xL0>
    smlal v<diag_dag262>.2d, v<dodd>.2s, v<rows6>.s[1]
    smaddl x<xL3>, w<xa3>, w<xb0>, x<xL3_dag122>
    adc x<s2>, x<pre2>, x<p2>
    smlal2 v<qcorner0_dag268>.2d, v<rows3>.4s, v<rows3>.s[0]
    smaddl x<xM1_dag171>, w<xa3>, w<xb2>, x<xM1_dag170>
    smull x<xM2_dag216>, w<xa3>, w<xb3>
    add v<eo11>.2d, v<eo15>.2d, v<share3>.2d
    ldp w<xb6>, w<xb7>, [x0, #56] // @slothy:reads=[m4] @slothy:writes=[m19]
    ldp w<zb2>, w<zb3>, [x0, #104] // @slothy:reads=[m5] @slothy:writes=[m26]
    shl v<bottom_dag158>.2d, v<adj4>.2d, #34
    usra v<projection4>.2d, v<bottom_dag158>.2d, #4
    addp v<diag_dag210>.2d, v<eo6>.2d, v<eo7>.2d
    smaddl x<xM0>, w<xa4>, w<xb4>, x<xM0_dag164>
    str x<pair_dag92>, [x0, #7] // @slothy:reads=[m7,m12]
    ldp w<xa6>, w<xa7>, [x0, #48] // @slothy:reads=[m4] @slothy:writes=[m18]
    ext v<joined_dag208>.16b, v<eo6>.16b, v<eo8>.16b, #8
    add v<adj6>.2d, v<eo7>.2d, v<joined_dag208>.2d
    smaddl x<xM2_dag217>, w<xa4>, w<xb6>, x<xM2_dag216>
    str q<projection4>, [x0, #48] // @slothy:reads=[m18,m19] @slothy:writes=[m22]
    smsubl x<sum6_dag222>, w<za0>, w<zb2>, x<xL2>
    smlsl v<eo11>.2d, v<a4>.2s, v<swapped_deltab1>.2s
    add x<s3>, x<xL3>, x<p3>
    sub v<projection6>.2d, v<bias>.2d, v<diag_dag210>.2d
    add x<sum4>, x<sum4_dag168>, x<xM0>
    smsubl x<sum5_dag174>, w<za0>, w<zb1>, x<xL1>
    smlal2 v<qcorner0_dag268>.2d, v<qodd>.4s, v<rows2>.s[1]
    smlsl v<eo10>.2d, v<deltaa1>.2s, v<b4>.2s
    smlal2 v<diag_dag262>.2d, v<rows6>.4s, v<rows6>.s[0]
    smaddl x<xM1_dag172>, w<xa4>, w<xb5>, x<xM1_dag171>
    str x<s2>, [x0, #15] // @slothy:reads=[m7,m11] @slothy:writes=[m17]
    lsr x<portion_dag130>, x<s2>, #56
    ext v<previous_dag211>.16b, v<adj4>.16b, v<adj6>.16b, #8
    adds x<pair_dag131>, x<portion_dag130>, x<s3>, lsl #4
    smlal v<qcorner0_dag268>.2d, v<tip>.2s, v<rows2>.s[0]
    add x<pre4>, x<sum4>, x<s3>, asr #60
    smaddl x<xM2_dag218>, w<xa5>, w<xb5>, x<xM2_dag217>
    smsubl x<sum5_dag175>, w<za1>, w<zb0>, x<sum5_dag174>
    smaddl x<xM1>, w<xa5>, w<xb4>, x<xM1_dag172>
    smsubl x<sum7_dag230>, w<za0>, w<zb3>, x<xL3>
    ldp w<za2>, w<za3>, [x0, #96] // @slothy:reads=[m5] @slothy:writes=[m25]
    ext v<joined_dag260>.16b, v<eo8>.16b, v<eo10>.16b, #8
    shl v<bottom_dag214>.2d, v<adj6>.2d, #34
    smsubl x<sum6_dag223>, w<za1>, w<zb1>, x<sum6_dag222>
    ssra v<projection6>.2d, v<previous_dag211>.2d, #30
    smull x<xM3_dag226>, w<xa4>, w<xb7>
    smlsl2 v<eo11>.2d, v<deltaa1>.4s, v<b4>.4s
    ldp x<p4>, x<p5>, [x0, #48] // @slothy:reads=[m22] @slothy:writes=[m23]
    smlal2 v<diag_dag262>.2d, v<dodd>.4s, v<rows5>.s[1]
    str x<pair_dag131>, [x0, #22] // @slothy:reads=[m11,m17]
    smaddl x<xM2>, w<xa6>, w<xb4>, x<xM2_dag218>
    add v<adj8>.2d, v<eo9>.2d, v<joined_dag260>.2d
    usra v<projection6>.2d, v<bottom_dag214>.2d, #4
    addp v<diag_dag300>.2d, v<eo10>.2d, v<eo11>.2d
    add x<sum5>, x<sum5_dag175>, x<xM1>
    smsubl x<sum7_dag231>, w<za1>, w<zb2>, x<sum7_dag230>
    smlal v<diag_dag262>.2d, v<tip>.2s, v<rows5>.s[0]
    smaddl x<xM3_dag227>, w<xa5>, w<xb6>, x<xM3_dag226>
    adc x<s4>, x<pre4>, x<p4>
    smsubl x<sum6_dag224>, w<za2>, w<zb0>, x<sum6_dag223>
    add v<qcorner0>.2d, v<qcorner0_dag268>.2d, v<bias>.2d
    str q<projection6>, [x0, #64] // @slothy:writes=[m27]
    smlal2 v<diag_dag300>.2d, v<rows6>.4s, v<rows4>.s[0]
    add x<s5>, x<sum5>, x<p5>
    smlal2 v<bias>.2d, v<rows3>.4s, v<rows4>.s[0]
    smaddl x<xM3_dag228>, w<xa6>, w<xb5>, x<xM3_dag227>
    ext v<previous_dag278>.16b, v<adj6>.16b, v<adj8>.16b, #8
    add x<sum6>, x<sum6_dag224>, x<xM2>
    str x<s4>, [x0, #30] // @slothy:reads=[m11,m16] @slothy:writes=[m24]
    lsr x<portion_dag183>, x<s4>, #56
    smsubl x<sum7_dag232>, w<za2>, w<zb1>, x<sum7_dag231>
    sub v<projection8>.2d, v<qcorner0>.2d, v<diag_dag262>.2d
    smsubl x<sum7_dag233>, w<za3>, w<zb0>, x<sum7_dag232>
    shl v<bottom_dag282>.2d, v<adj8>.2d, #34
    ssra v<projection8>.2d, v<previous_dag278>.2d, #30
    adds x<pair_dag184>, x<portion_dag183>, x<s5>, lsl #4
    ldp x<p6>, x<p7>, [x0, #64] // @slothy:reads=[m27] @slothy:writes=[m28]
    smlal2 v<diag_dag300>.2d, v<dodd>.4s, v<rows6>.s[1]
    ext v<joined_dag298>.16b, v<eo10>.16b, v<eo12>.16b, #8
    smlal2 v<bias>.2d, v<qodd>.4s, v<rows3>.s[1]
    add x<pre6>, x<sum6>, x<s5>, asr #60
    smaddl x<xM3>, w<xa7>, w<xb4>, x<xM3_dag228>
    add x<sum7>, x<sum7_dag233>, x<xM3>
    usra v<projection8>.2d, v<bottom_dag282>.2d, #4
    add v<adj10>.2d, v<eo11>.2d, v<joined_dag298>.2d
    smlal v<diag_dag300>.2d, v<tip>.2s, v<rows6>.s[0]
    adc x<s6>, x<pre6>, x<p6>
    smlal v<bias>.2d, v<tip>.2s, v<rows3>.s[0]
    str x<pair_dag184>, [x0, #37] // @slothy:reads=[m16,m24]
    add x<s7>, x<sum7>, x<p7>
    lsr x<portion_dag241>, x<s6>, #56
    str x<s6>, [x0, #45] // @slothy:reads=[m16,m23] @slothy:writes=[m29]
    sub v<projection10>.2d, v<bias>.2d, v<diag_dag300>.2d
    str q<projection8>, [x0, #80] // @slothy:reads=[m20,m21] @slothy:writes=[m30]
    ext v<previous_dag307>.16b, v<adj8>.16b, v<adj10>.16b, #8
    shl v<bottom_dag310>.2d, v<adj10>.2d, #34
    ssra v<projection10>.2d, v<previous_dag307>.2d, #30
    ext v<joined_dag321>.16b, v<eo12>.16b, v<eo14>.16b, #8
    adds x<pair_dag242>, x<portion_dag241>, x<s7>, lsl #4
    ldp x<p8>, x<p9>, [x0, #80] // @slothy:reads=[m30] @slothy:writes=[m31]
    add x<pre8>, x<xM0>, x<s7>, asr #60
    str x<pair_dag242>, [x0, #52] // @slothy:reads=[m23,m29]
    usra v<projection10>.2d, v<bottom_dag310>.2d, #4
    add v<adj12>.2d, v<eo13>.2d, v<joined_dag321>.2d
    adc x<s8>, x<pre8>, x<p8>
    addp v<diag_dag323>.2d, v<eo12>.2d, v<eo13>.2d
    ext v<previous_dag324>.16b, v<adj10>.16b, v<adj12>.16b, #8
    str q<projection10>, [x0, #96] // @slothy:reads=[m25,m26] @slothy:writes=[m33]
    str x<s8>, [x0, #60] // @slothy:reads=[m23,m28] @slothy:writes=[m32]
    sub v<projection12>.2d, v<qcorner0>.2d, v<diag_dag323>.2d
    lsr x<portion_dag290>, x<s8>, #56
    add x<s9>, x<xM1>, x<p9>
    smull v<eo16>.2d, v<a4>.2s, v<b4>.2s
    adds x<pair_dag291>, x<portion_dag290>, x<s9>, lsl #4
    shl v<bottom_dag327>.2d, v<adj12>.2d, #34
    add x<pre10>, x<xM2>, x<s9>, asr #60
    ssra v<projection12>.2d, v<previous_dag324>.2d, #30
    ext v<joined>.16b, v<eo14>.16b, v<eo16>.16b, #8
    ldp x<p10>, x<p11>, [x0, #96] // @slothy:reads=[m33] @slothy:writes=[m34]
    adc x<s10>, x<pre10>, x<p10>
    usra v<projection12>.2d, v<bottom_dag327>.2d, #4
    str x<pair_dag291>, [x0, #67] // @slothy:reads=[m28,m32]
    add x<s11>, x<xM3>, x<p11>
    lsr x<portion_dag318>, x<s10>, #56
    add v<adj14>.2d, v<eo15>.2d, v<joined>.2d
    str q<projection12>, [x0, #112] // @slothy:writes=[m36]
    str x<s10>, [x0, #75] // @slothy:reads=[m28,m31] @slothy:writes=[m35]
    addp v<diag>.2d, v<eo14>.2d, v<eo15>.2d
    ext v<previous>.16b, v<adj12>.16b, v<adj14>.16b, #8
    asr x<pre12>, x<s11>, #60
    sub v<projection14>.2d, v<bias>.2d, v<diag>.2d
    ldp x<p12>, x<p13>, [x0, #112] // @slothy:reads=[m36] @slothy:writes=[m37]
    adds x<pair_dag319>, x<portion_dag318>, x<s11>, lsl #4
    adc x<s12>, x<pre12>, x<p12>
    ssra v<projection14>.2d, v<previous>.2d, #30
    str x<pair_dag319>, [x0, #82] // @slothy:reads=[m31,m35]
    shl v<bottom>.2d, v<adj14>.2d, #34
    shl v<fold_dag356>.2d, v<eo16>.2d, #30
    lsr x<portion_dag334>, x<s12>, #56
    usra v<projection14>.2d, v<bottom>.2d, #4
    str x<s12>, [x0, #90] // @slothy:reads=[m31,m34] @slothy:writes=[m38]
    addp v<diagonal16>.2d, v<eo16>.2d, v<eo16>.2d
    adds x<pair_dag335>, x<portion_dag334>, x<p13>, lsl #4
    asr x<pre14>, x<p13>, #60
    umov x<p14>, v<projection14>.d[0]
    ssra v<fold_dag356>.2d, v<adj14>.2d, #30
    sub v<fold>.2d, v<fold_dag356>.2d, v<diagonal16>.2d
    adc x<s14>, x<pre14>, x<p14>
    str x<pair_dag335>, [x0, #97] // @slothy:reads=[m34,m38]
    smlal v<fold>.2d, v<rows4>.2s, v<rows4>.s[0]
    str x<s14>, [x0, #105] // @slothy:reads=[m34,m37] @slothy:writes=[m39]
    lsr x<portion>, x<s14>, #56
    umov x<p15>, v<projection14>.d[1]
    umov x<lastY>, v<fold>.d[1]
    asr x<quot15>, x<p15>, #60
    adds x<pair>, x<portion>, x<p15>, lsl #4
    adc x<top>, x<lastY>, x<quot15>
    str x<pair>, [x0, #112] // @slothy:reads=[m37,m39]
    str x<top>, [x0, #120] // @slothy:reads=[m37]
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
.Lmid_lo:
    .word -17, -15, -13, -11
.Lpairbias:
    .word 0, -2147483648, -8, -1
.section .note.GNU-stack,"",%progbits
