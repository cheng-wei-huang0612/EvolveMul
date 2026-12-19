// @id: mull_512bits__26
// @tags: signed-radix30, even-odd, neon, paired-carry, karatsuba
// @parent: mull_512bits__16
// @note: Cancel tips under mask 8, reverse differences under mask 1, shift temporary projections under mask 0.
//
// x0 = out[16], x1 = a[8], x2 = b[8]. Disjoint, eight-byte aligned.
// Recode each operand times 2^15 into 18 centered digits in base B=2^30.
// A digit is its signed field plus the preceding field sign bit.
// Two adjacent digits have sum in [1-B,B-1]. All differences fit W.
// With R=B^2, E and O are even-even and odd-odd convolutions in V.
// S multiplies pair sums. C=S-E-O, T[i]=O[i]+E[i+1], T[-1]=E[0].
// Intermediate arithmetic wraps modulo 2^64 until C and T are recovered.
// Their magnitudes are at most 18*2^58. One raw chunk is
// C[i]+floor(T[i-1]/B)+B*(T[i] mod B), with magnitude below 2^63-8.
// Bias the first of two chunks by 2^63 and the second by -8.
// The first seven bytes and the overlapping sum form the 120-bit pair.
// ADC adds the carry flag and the signed quotient from the preceding pair.
// The frame saves 48 ABI bytes and holds 0 bytes of fixed scratch.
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
// E/O split as 4+5. Compute the final diagonal minus its S first.
// Move Q degrees 0 through 3 to NEON.
// Each changed difference reverses one SUB. A product containing an odd
// number of changed differences uses SMLAL in place of SMLSL.
// Fold the two ninth-by-fourth products into share3 after consuming it
// in degree seven. Only the upper branch needs degree fifteen itself.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    stp d8, d9, [sp, #-48]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
slothy_zone0_begin:
// CFGpreprocessor v1 input=a42daf4e508d3034d1cecf956a2263f265ba39956996591b7dafcdf474b382b5 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldr q<first_hi>, .Lfirst_hi
// Live budget prepass input=b08022cdab8e574e19382b1ee590f85235d430b6ae326ca32455a4059f5d33f9 preset=gq1 seed=12 x=15 v=30
    ldr q<upper_dag2>, [x1]
    ldr q<upper_dag7>, [x2]
    ldr q<lower_dag18>, [x2, #11]
    ldr q<upper_dag14>, [x1, #15]
    ldr q<lower_dag13>, [x1, #11]
    ldr q<mid_lo>, .Lmid_lo
    ext v<lower_dag8>.16b, v<first_hi>.16b, v<upper_dag7>.16b, #12
    ext v<lower_dag3>.16b, v<first_hi>.16b, v<upper_dag2>.16b, #12
    ldr q<upper_dag19>, [x2, #15]
    ushl v<high_dag16>.4s, v<upper_dag14>.4s, v<first_hi>.4s
    ushl v<high_dag5>.4s, v<upper_dag2>.4s, v<first_hi>.4s
    ushl v<high_dag21>.4s, v<upper_dag19>.4s, v<first_hi>.4s
    urshl v<b0>.4s, v<lower_dag8>.4s, v<mid_lo>.4s
    urshl v<a0>.4s, v<lower_dag3>.4s, v<mid_lo>.4s
    urshl v<a1>.4s, v<lower_dag13>.4s, v<mid_lo>.4s
    urshl v<b1>.4s, v<lower_dag18>.4s, v<mid_lo>.4s
    ushl v<high_dag10>.4s, v<upper_dag7>.4s, v<first_hi>.4s
    ssra v<b1>.4s, v<high_dag21>.4s, #2
    ssra v<a1>.4s, v<high_dag16>.4s, #2
    ssra v<b0>.4s, v<high_dag10>.4s, #2
    ssra v<a0>.4s, v<high_dag5>.4s, #2
    addp v<rows0>.4s, v<a0>.4s, v<b0>.4s
    addp v<rows1>.4s, v<a1>.4s, v<b1>.4s
    stp q<rows0>, q<rows1>, [x0, #0] // @slothy:writes=[m0]
    ldr q<upper>, [x2, #45]
    ldr q<lower>, [x2, #41]
    ldr q<upper_dag26>, [x1, #30]
    ldr q<lower_dag30>, [x2, #26]
    ldr q<lower_dag37>, [x1, #41]
    ldr q<upper_dag31>, [x2, #30]
    ldr q<upper_dag38>, [x1, #45]
    ldr q<lower_dag25>, [x1, #26]
    urshl v<b2>.4s, v<lower_dag30>.4s, v<mid_lo>.4s
    ushl v<high_dag33>.4s, v<upper_dag31>.4s, v<first_hi>.4s
    urshl v<a2>.4s, v<lower_dag25>.4s, v<mid_lo>.4s
    urshl v<a3>.4s, v<lower_dag37>.4s, v<mid_lo>.4s
    ushl v<high_dag40>.4s, v<upper_dag38>.4s, v<first_hi>.4s
    ushl v<high_dag28>.4s, v<upper_dag26>.4s, v<first_hi>.4s
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    urshl v<b3>.4s, v<lower>.4s, v<mid_lo>.4s
    ssra v<a3>.4s, v<high_dag40>.4s, #2
    ssra v<b3>.4s, v<high>.4s, #2
    ssra v<b2>.4s, v<high_dag33>.4s, #2
    ssra v<a2>.4s, v<high_dag28>.4s, #2
    addp v<rows2>.4s, v<a2>.4s, v<b2>.4s
    addp v<rows3>.4s, v<a3>.4s, v<b3>.4s
    sub v<rows5>.4s, v<rows2>.4s, v<rows0>.4s
    sub v<rows6>.4s, v<rows3>.4s, v<rows1>.4s
    stp q<rows5>, q<rows6>, [x0, #80] // @slothy:writes=[m1]
    ldr d<ta>, [x1, #56]
    ldr d<tb>, [x2, #56]
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    ushr v<te>.2d, v<tails>.2d, #15
    ushr v<to>.2d, v<tails>.2d, #45
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    srshr v<a4>.4s, v<windows>.4s, #2
    smull v<eo12>.2d, v<a4>.2s, v<b2>.2s
    ext v<swapped_b1>.16b, v<b1>.16b, v<b1>.16b, #8
    smlal2 v<eo12>.2d, v<a3>.4s, v<b2>.4s
    smull2 v<share0>.2d, v<a1>.4s, v<b0>.4s
    smull2 v<share1>.2d, v<a1>.4s, v<swapped_b1>.4s
    ext v<swapped_b0>.16b, v<b0>.16b, v<b0>.16b, #8
    ext v<swapped_b2>.16b, v<b2>.16b, v<b2>.16b, #8
    smull v<eo2>.2d, v<a1>.2s, v<b0>.2s
    smull2 v<eo3>.2d, v<a1>.4s, v<swapped_b0>.4s
    smlal v<eo12>.2d, v<a3>.2s, v<b3>.2s
    smlal v<share0>.2d, v<a1>.2s, v<b1>.2s
    smull2 v<share2>.2d, v<a1>.4s, v<b1>.4s
    smlal v<share1>.2d, v<a1>.2s, v<swapped_b1>.2s
    smlal v<eo3>.2d, v<a1>.2s, v<swapped_b0>.2s
    smlal2 v<share0>.2d, v<a0>.4s, v<b1>.4s
    smlal v<share2>.2d, v<a3>.2s, v<b2>.2s
    smlal2 v<share1>.2d, v<a2>.4s, v<swapped_b2>.4s
    smlal2 v<eo12>.2d, v<a2>.4s, v<b3>.4s
    smull2 v<share3>.2d, v<a3>.4s, v<swapped_b2>.4s
    zip2 v<b4>.2d, v<a4>.2d, v<a4>.2d
    sub v<deltab0>.4s, v<b2>.4s, v<b0>.4s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smlal v<share0>.2d, v<a2>.2s, v<b2>.2s
    smull2 v<eo1>.2d, v<a0>.4s, v<swapped_b0>.4s
    smlal v<share3>.2d, v<a3>.2s, v<swapped_b2>.2s
    smlal v<eo12>.2d, v<a2>.2s, v<b4>.2s
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    smlal v<share1>.2d, v<a2>.2s, v<swapped_b2>.2s
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    ext v<swapped_b3>.16b, v<b3>.16b, v<b3>.16b, #8
    smlal2 v<eo3>.2d, v<a0>.4s, v<swapped_b1>.4s
    smull v<eo13>.2d, v<a4>.2s, v<swapped_b2>.2s
    smlal2 v<share2>.2d, v<a2>.4s, v<b2>.4s
    smlal v<eo1>.2d, v<a0>.2s, v<swapped_b0>.2s
    smlal v<eo3>.2d, v<a0>.2s, v<swapped_b1>.2s
    ext v<joined_dag66>.16b, v<eo0>.16b, v<eo2>.16b, #8
    smlal2 v<eo13>.2d, v<a3>.4s, v<swapped_b3>.4s
    add v<eo8>.2d, v<eo12>.2d, v<share0>.2d
    sub v<deltaa0>.4s, v<a0>.4s, v<a2>.4s
    smlal v<eo13>.2d, v<a3>.2s, v<swapped_b3>.2s
    ldr q<bias>, .Lpairbias
    smlal2 v<share3>.2d, v<a2>.4s, v<swapped_b3>.4s
    add v<adj0>.2d, v<eo1>.2d, v<joined_dag66>.2d
    add v<eo4>.2d, v<eo0>.2d, v<share0>.2d
    addp v<diag_dag68>.2d, v<eo0>.2d, v<eo1>.2d
    smlal v<share2>.2d, v<a2>.2s, v<b3>.2s
    sub v<projection0>.2d, v<bias>.2d, v<diag_dag68>.2d
    smlal v<share3>.2d, v<a2>.2s, v<swapped_b3>.2s
    smlal2 v<eo13>.2d, v<a2>.4s, v<b4>.4s
    zip1 v<previous_dag69>.2d, v<eo0>.2d, v<adj0>.2d
    shl v<bottom_dag73>.2d, v<adj0>.2d, #34
    ssra v<projection0>.2d, v<previous_dag69>.2d, #30
    ldp w<xa2>, w<xa3>, [x0, #16] // @slothy:reads=[m0] @slothy:writes=[m4]
    ldp w<xb2>, w<xb3>, [x0, #24] // @slothy:reads=[m0] @slothy:writes=[m5]
    usra v<projection0>.2d, v<bottom_dag73>.2d, #4
    str q<projection0>, [x0, #16] // @slothy:reads=[m4,m5] @slothy:writes=[m6]
    sub v<deltaa1>.4s, v<a3>.4s, v<a1>.4s
    add v<eo6>.2d, v<eo2>.2d, v<share2>.2d
    smlal v<eo4>.2d, v<deltaa0>.2s, v<deltab0>.2s
    ext v<joined_dag103>.16b, v<eo2>.16b, v<eo4>.16b, #8
    smlsl v<eo8>.2d, v<a4>.2s, v<deltab0>.2s
    smlsl v<eo6>.2d, v<deltaa1>.2s, v<deltab0>.2s
    smlal2 v<eo6>.2d, v<deltaa0>.4s, v<deltab0>.4s
    addp v<diag_dag105>.2d, v<eo2>.2d, v<eo3>.2d
    add v<adj2>.2d, v<eo3>.2d, v<joined_dag103>.2d
    smlsl2 v<eo8>.2d, v<deltaa1>.4s, v<deltab0>.4s
    add v<eo5>.2d, v<eo1>.2d, v<share1>.2d
    ext v<swapped_deltab0>.16b, v<deltab0>.16b, v<deltab0>.16b, #8
    add v<eo7>.2d, v<eo3>.2d, v<share3>.2d
    ldp w<xb0>, w<xb1>, [x0, #8] // @slothy:reads=[m0] @slothy:writes=[m3]
    smlsl2 v<eo7>.2d, v<deltaa1>.4s, v<swapped_deltab0>.4s
    smlal2 v<eo5>.2d, v<deltaa0>.4s, v<swapped_deltab0>.4s
    add v<eo9>.2d, v<eo13>.2d, v<share1>.2d
    ldp w<xa0>, w<xa1>, [x0, #0] // @slothy:reads=[m0] @slothy:writes=[m2]
    sub v<deltab1>.4s, v<b3>.4s, v<b1>.4s
    smlsl v<eo7>.2d, v<deltaa1>.2s, v<swapped_deltab0>.2s
    smull x<xL0>, w<xa0>, w<xb0>
    smlal v<eo6>.2d, v<deltaa0>.2s, v<deltab1>.2s
    sub v<projection2>.2d, v<bias>.2d, v<diag_dag105>.2d
    ext v<previous_dag106>.16b, v<adj0>.16b, v<adj2>.16b, #8
    ldp x<p0>, x<p1>, [x0, #16] // @slothy:reads=[m6] @slothy:writes=[m7]
    smlsl v<eo9>.2d, v<a4>.2s, v<swapped_deltab0>.2s
    smlal v<eo5>.2d, v<deltaa0>.2s, v<swapped_deltab0>.2s
    ext v<joined_dag146>.16b, v<eo4>.16b, v<eo6>.16b, #8
    add x<s0>, x<xL0>, x<p0>
    smull x<xL1_dag80>, w<xa0>, w<xb1>
    ssra v<projection2>.2d, v<previous_dag106>.2d, #30
    smlsl v<eo8>.2d, v<deltaa1>.2s, v<deltab1>.2s
    smull x<xL2_dag111>, w<xa0>, w<xb2>
    smaddl x<xL1>, w<xa1>, w<xb0>, x<xL1_dag80>
    str x<s0>, [x0, #0] // @slothy:reads=[m2] @slothy:writes=[m8]
    addp v<diag_dag148>.2d, v<eo4>.2d, v<eo5>.2d
    smull v<eo14>.2d, v<a4>.2s, v<b3>.2s
    add v<adj4>.2d, v<eo5>.2d, v<joined_dag146>.2d
    add x<s1>, x<xL1>, x<p1>
    ext v<swapped_deltab1>.16b, v<deltab1>.16b, v<deltab1>.16b, #8
    lsr x<portion_dag87>, x<s0>, #56
    smull x<xL3_dag114>, w<xa0>, w<xb3>
    smull x<xM0_dag160>, w<xa1>, w<xb3>
    smlal2 v<eo8>.2d, v<deltaa0>.4s, v<deltab1>.4s
    shl v<bottom_dag109>.2d, v<adj2>.2d, #34
    smlal2 v<eo14>.2d, v<a3>.4s, v<b3>.4s
    smlal v<share3>.2d, v<a4>.2s, v<swapped_b1>.2s
    smaddl x<xM0_dag161>, w<xa2>, w<xb2>, x<xM0_dag160>
    adds x<pair_dag88>, x<portion_dag87>, x<s1>, lsl #4
    smaddl x<xL3_dag115>, w<xa1>, w<xb2>, x<xL3_dag114>
    smaddl x<xL2_dag112>, w<xa1>, w<xb1>, x<xL2_dag111>
    smlal2 v<share3>.2d, v<a1>.4s, v<b4>.4s
    smlal v<eo8>.2d, v<deltaa0>.2s, v<b4>.2s
    usra v<projection2>.2d, v<bottom_dag109>.2d, #4
    smlal v<eo14>.2d, v<a3>.2s, v<b4>.2s
    smlal2 v<eo7>.2d, v<deltaa0>.4s, v<swapped_deltab1>.4s
    smaddl x<xL2>, w<xa2>, w<xb0>, x<xL2_dag112>
    smaddl x<xL3_dag116>, w<xa2>, w<xb1>, x<xL3_dag115>
    smlal v<eo7>.2d, v<deltaa0>.2s, v<swapped_deltab1>.2s
    str q<projection2>, [x0, #32] // @slothy:writes=[m9]
    smaddl x<xM0>, w<xa3>, w<xb1>, x<xM0_dag161>
    add v<eo10>.2d, v<eo14>.2d, v<share2>.2d
    add x<pre2>, x<xL2>, x<s1>, asr #60
    str x<pair_dag88>, [x0, #7] // @slothy:reads=[m3,m8]
    ext v<joined_dag205>.16b, v<eo6>.16b, v<eo8>.16b, #8
    smlsl2 v<eo9>.2d, v<deltaa1>.4s, v<swapped_deltab1>.4s
    smlsl v<eo9>.2d, v<deltaa1>.2s, v<swapped_deltab1>.2s
    add v<adj6>.2d, v<eo7>.2d, v<joined_dag205>.2d
    smlsl v<eo10>.2d, v<a4>.2s, v<deltab1>.2s
    ldp x<p2>, x<p3>, [x0, #32] // @slothy:reads=[m9] @slothy:writes=[m10]
    ext v<previous_dag154>.16b, v<adj2>.16b, v<adj4>.16b, #8
    addp v<rows4>.4s, v<a4>.4s, v<b4>.4s
    smaddl x<xL3>, w<xa3>, w<xb0>, x<xL3_dag116>
    addp v<diag_dag207>.2d, v<eo6>.2d, v<eo7>.2d
    sub v<projection4_dag155>.2d, v<bias>.2d, v<diag_dag148>.2d
    adc x<s2>, x<pre2>, x<p2>
    smlsl2 v<eo10>.2d, v<deltaa1>.4s, v<deltab1>.4s
    add x<s3>, x<xL3>, x<p3>
    str x<s2>, [x0, #15] // @slothy:reads=[m3,m7] @slothy:writes=[m11]
    smlsl v<eo10>.2d, v<deltaa1>.2s, v<b4>.2s
    ldp w<za0>, w<za1>, [x0, #80] // @slothy:reads=[m1] @slothy:writes=[m12]
    shl v<bottom_dag157>.2d, v<adj4>.2d, #34
    ushr v<tip>.2d, v<rows4>.2d, #32
    ssra v<projection4_dag155>.2d, v<previous_dag154>.2d, #30
    ldp w<zb0>, w<zb1>, [x0, #88] // @slothy:reads=[m1] @slothy:writes=[m13]
    trn2 v<qB>.2d, v<rows2>.2d, v<rows3>.2d
    smlal2 v<eo9>.2d, v<deltaa0>.4s, v<b4>.4s
    ext v<qprev>.16b, v<tip>.16b, v<qB>.16b, #12
    smsubl x<sum4_dag165>, w<za0>, w<zb0>, x<xL0>
    lsr x<portion_dag124>, x<s2>, #56
    usra v<projection4_dag155>.2d, v<bottom_dag157>.2d, #4
    adds x<pair_dag125>, x<portion_dag124>, x<s3>, lsl #4
    smull v<head0>.2d, v<qB>.2s, v<rows2>.s[0]
    addp v<diag_dag256>.2d, v<eo8>.2d, v<eo9>.2d
    smull2 v<qcorner0_dag260>.2d, v<rows2>.4s, v<rows4>.s[0]
    add x<sum4>, x<sum4_dag165>, x<xM0>
    ext v<qodd>.16b, v<qB>.16b, v<tip>.16b, #4
    trn2 v<dB>.2d, v<rows5>.2d, v<rows6>.2d
    smlal v<head0>.2d, v<qprev>.2s, v<rows2>.s[1]
    smull2 v<head2>.2d, v<qB>.4s, v<rows2>.s[0]
    smull x<xM1_dag167>, w<xa2>, w<xb3>
    smlal2 v<head2>.2d, v<qprev>.4s, v<rows2>.s[1]
    smlal v<qcorner0_dag260>.2d, v<qodd>.2s, v<rows3>.s[1]
    add v<projection4>.2d, v<projection4_dag155>.2d, v<head0>.2d
    ext v<dodd>.16b, v<dB>.16b, v<tip>.16b, #4
    smaddl x<xM1>, w<xa3>, w<xb2>, x<xM1_dag167>
    add x<pre4>, x<sum4>, x<s3>, asr #60
    smlal2 v<diag_dag256>.2d, v<rows5>.4s, v<rows4>.s[0]
    str x<pair_dag125>, [x0, #22] // @slothy:reads=[m7,m11]
    smull x<xM2>, w<xa3>, w<xb3>
    sub v<projection6_dag213>.2d, v<bias>.2d, v<diag_dag207>.2d
    ext v<previous_dag212>.16b, v<adj4>.16b, v<adj6>.16b, #8
    smlal v<diag_dag256>.2d, v<dodd>.2s, v<rows6>.s[1]
    ldp w<zb2>, w<zb3>, [x0, #104] // @slothy:reads=[m1] @slothy:writes=[m18]
    smlal v<head2>.2d, v<qB>.2s, v<rows3>.s[0]
    smlal2 v<qcorner0_dag260>.2d, v<rows3>.4s, v<rows3>.s[0]
    str q<projection4>, [x0, #48] // @slothy:writes=[m14]
    shl v<bottom_dag215>.2d, v<adj6>.2d, #34
    smlal2 v<diag_dag256>.2d, v<rows6>.4s, v<rows6>.s[0]
    ldp x<p4>, x<p5>, [x0, #48] // @slothy:reads=[m14] @slothy:writes=[m15]
    smlal2 v<qcorner0_dag260>.2d, v<qodd>.4s, v<rows2>.s[1]
    smsubl x<sum5_dag169>, w<za0>, w<zb1>, x<xL1>
    ssra v<projection6_dag213>.2d, v<previous_dag212>.2d, #30
    smsubl x<sum7_dag225>, w<za0>, w<zb3>, x<xL3>
    smsubl x<sum6_dag221>, w<za0>, w<zb2>, x<xL2>
    usra v<projection6_dag213>.2d, v<bottom_dag215>.2d, #4
    smlal v<head2>.2d, v<qprev>.2s, v<rows3>.s[1]
    ext v<joined_dag254>.16b, v<eo8>.16b, v<eo10>.16b, #8
    adc x<s4>, x<pre4>, x<p4>
    smlal2 v<diag_dag256>.2d, v<dodd>.4s, v<rows5>.s[1]
    smsubl x<sum5_dag170>, w<za1>, w<zb0>, x<sum5_dag169>
    smsubl x<sum6_dag222>, w<za1>, w<zb1>, x<sum6_dag221>
    smlal v<qcorner0_dag260>.2d, v<tip>.2s, v<rows2>.s[0]
    ldp w<za2>, w<za3>, [x0, #96] // @slothy:reads=[m1] @slothy:writes=[m17]
    add v<adj8>.2d, v<eo9>.2d, v<joined_dag254>.2d
    addp v<diag_dag290>.2d, v<eo10>.2d, v<share3>.2d
    add v<projection6>.2d, v<projection6_dag213>.2d, v<head2>.2d
    smsubl x<sum7_dag226>, w<za1>, w<zb2>, x<sum7_dag225>
    str x<s4>, [x0, #30] // @slothy:reads=[m7,m10] @slothy:writes=[m16]
    add v<qcorner0>.2d, v<qcorner0_dag260>.2d, v<bias>.2d
    smlal v<diag_dag256>.2d, v<tip>.2s, v<rows5>.s[0]
    smsubl x<sum6_dag223>, w<za2>, w<zb0>, x<sum6_dag222>
    add x<sum5>, x<sum5_dag170>, x<xM1>
    ext v<previous_dag270>.16b, v<adj6>.16b, v<adj8>.16b, #8
    add x<s5>, x<sum5>, x<p5>
    smlal2 v<diag_dag290>.2d, v<rows6>.4s, v<rows4>.s[0]
    str q<projection6>, [x0, #64] // @slothy:writes=[m19]
    add x<sum6>, x<sum6_dag223>, x<xM2>
    sub v<projection8_dag272>.2d, v<qcorner0>.2d, v<diag_dag256>.2d
    smlal2 v<bias>.2d, v<rows3>.4s, v<rows4>.s[0]
    lsr x<portion_dag178>, x<s4>, #56
    smsubl x<sum7_dag227>, w<za2>, w<zb1>, x<sum7_dag226>
    ext v<joined_dag288>.16b, v<eo10>.16b, v<eo12>.16b, #8
    ldp x<p6>, x<p7>, [x0, #64] // @slothy:reads=[m19] @slothy:writes=[m20]
    adds x<pair_dag179>, x<portion_dag178>, x<s5>, lsl #4
    shl v<bottom_dag274>.2d, v<adj8>.2d, #34
    smlal2 v<bias>.2d, v<qodd>.4s, v<rows3>.s[1]
    ssra v<projection8_dag272>.2d, v<previous_dag270>.2d, #30
    add x<pre6>, x<sum6>, x<s5>, asr #60
    smlal2 v<diag_dag290>.2d, v<dodd>.4s, v<rows6>.s[1]
    smlal v<bias>.2d, v<tip>.2s, v<rows3>.s[0]
    str x<pair_dag179>, [x0, #37] // @slothy:reads=[m10,m16]
    smlal v<diag_dag290>.2d, v<tip>.2s, v<rows6>.s[0]
    adc x<s6>, x<pre6>, x<p6>
    usra v<projection8_dag272>.2d, v<bottom_dag274>.2d, #4
    add v<adj10>.2d, v<share3>.2d, v<joined_dag288>.2d
    smsubl x<sum7>, w<za3>, w<zb0>, x<sum7_dag227>
    add v<projection8>.2d, v<projection8_dag272>.2d, v<head0>.2d
    ext v<previous_dag297>.16b, v<adj8>.16b, v<adj10>.16b, #8
    lsr x<portion_dag235>, x<s6>, #56
    sub v<projection10_dag298>.2d, v<bias>.2d, v<diag_dag290>.2d
    add x<s7>, x<sum7>, x<p7>
    adds x<pair_dag236>, x<portion_dag235>, x<s7>, lsl #4
    str x<s6>, [x0, #45] // @slothy:reads=[m10,m15] @slothy:writes=[m21]
    str q<projection8>, [x0, #80] // @slothy:reads=[m12,m13] @slothy:writes=[m22]
    shl v<bottom_dag300>.2d, v<adj10>.2d, #34
    ssra v<projection10_dag298>.2d, v<previous_dag297>.2d, #30
    usra v<projection10_dag298>.2d, v<bottom_dag300>.2d, #4
    ldp x<p8>, x<p9>, [x0, #80] // @slothy:reads=[m22] @slothy:writes=[m23]
    add x<pre8>, x<xM0>, x<s7>, asr #60
    adc x<s8>, x<pre8>, x<p8>
    ext v<joined_dag311>.16b, v<eo12>.16b, v<eo14>.16b, #8
    add v<projection10>.2d, v<projection10_dag298>.2d, v<head2>.2d
    str x<s8>, [x0, #60] // @slothy:reads=[m15,m20] @slothy:writes=[m24]
    add v<adj12>.2d, v<eo13>.2d, v<joined_dag311>.2d
    add x<s9>, x<xM1>, x<p9>
    str q<projection10>, [x0, #96] // @slothy:reads=[m17,m18] @slothy:writes=[m25]
    lsr x<portion_dag283>, x<s8>, #56
    add x<pre10>, x<xM2>, x<s9>, asr #60
    addp v<diag_dag313>.2d, v<eo12>.2d, v<eo13>.2d
    str x<pair_dag236>, [x0, #52] // @slothy:reads=[m15,m21]
    adds x<pair_dag284>, x<portion_dag283>, x<s9>, lsl #4
    sub v<projection12>.2d, v<qcorner0>.2d, v<diag_dag313>.2d
    ldp x<p10>, x<p11>, [x0, #96] // @slothy:reads=[m25] @slothy:writes=[m26]
    ext v<previous_dag314>.16b, v<adj10>.16b, v<adj12>.16b, #8
    str x<pair_dag284>, [x0, #67] // @slothy:reads=[m20,m24]
    ssra v<projection12>.2d, v<previous_dag314>.2d, #30
    adc x<s10>, x<pre10>, x<p10>
    shl v<bottom_dag317>.2d, v<adj12>.2d, #34
    smull v<eo15>.2d, v<a4>.2s, v<swapped_b3>.2s
    lsr x<portion_dag308>, x<s10>, #56
    usra v<projection12>.2d, v<bottom_dag317>.2d, #4
    smull v<eo16>.2d, v<a4>.2s, v<b4>.2s
    adds x<pair_dag309>, x<portion_dag308>, x<p11>, lsl #4
    smlal2 v<eo15>.2d, v<a3>.4s, v<b4>.4s
    ext v<joined>.16b, v<eo14>.16b, v<eo16>.16b, #8
    str x<s10>, [x0, #75] // @slothy:reads=[m20,m23] @slothy:writes=[m27]
    str q<projection12>, [x0, #112] // @slothy:writes=[m28]
    add v<adj14>.2d, v<eo15>.2d, v<joined>.2d
    asr x<pre12>, x<p11>, #60
    addp v<diag>.2d, v<eo14>.2d, v<eo15>.2d
    ldp x<p12>, x<p13>, [x0, #112] // @slothy:reads=[m28] @slothy:writes=[m29]
    adc x<s12>, x<pre12>, x<p12>
    ext v<previous>.16b, v<adj12>.16b, v<adj14>.16b, #8
    sub v<projection14>.2d, v<bias>.2d, v<diag>.2d
    lsr x<portion_dag324>, x<s12>, #56
    shl v<bottom>.2d, v<adj14>.2d, #34
    ssra v<projection14>.2d, v<previous>.2d, #30
    usra v<projection14>.2d, v<bottom>.2d, #4
    adds x<pair_dag325>, x<portion_dag324>, x<p13>, lsl #4
    str x<s12>, [x0, #90] // @slothy:reads=[m23,m26] @slothy:writes=[m30]
    asr x<pre14>, x<p13>, #60
    umov x<p14>, v<projection14>.d[0]
    addp v<diagonal16>.2d, v<eo16>.2d, v<eo16>.2d
    shl v<fold_dag347>.2d, v<eo16>.2d, #30
    adc x<s14>, x<pre14>, x<p14>
    smlsl v<diagonal16>.2d, v<rows4>.2s, v<rows4>.s[0]
    str x<pair_dag325>, [x0, #97] // @slothy:reads=[m26,m30]
    ssra v<fold_dag347>.2d, v<adj14>.2d, #30
    str x<s14>, [x0, #105] // @slothy:reads=[m26,m29] @slothy:writes=[m31]
    str x<pair_dag309>, [x0, #82] // @slothy:reads=[m23,m27]
    sub v<fold>.2d, v<fold_dag347>.2d, v<diagonal16>.2d
    lsr x<portion>, x<s14>, #56
    umov x<p15>, v<projection14>.d[1]
    asr x<quot15>, x<p15>, #60
    adds x<pair>, x<portion>, x<p15>, lsl #4
    umov x<lastY>, v<fold>.d[1]
    adc x<top>, x<lastY>, x<quot15>
    str x<pair>, [x0, #112] // @slothy:reads=[m29,m31]
    str x<top>, [x0, #120] // @slothy:reads=[m29]
slothy_zone0_end:
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d8, d9, [sp], #48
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
