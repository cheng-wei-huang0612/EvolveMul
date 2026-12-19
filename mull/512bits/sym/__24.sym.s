// @id: mull_512bits__24
// @tags: signed-radix30, even-odd, neon, paired-carry, karatsuba
// @parent: mull_512bits__16
// @note: Use a paired low-D frame and transfer consecutive projections under mask 0x0.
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
// The frame saves 64 ABI bytes and holds 0 bytes of fixed scratch.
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
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    stp d8, d9, [sp, #-64]!
    stp d10, d11, [sp, #16]
    stp d12, d13, [sp, #32]
    stp d14, d15, [sp, #48]
slothy_zone0_begin:
// CFGpreprocessor v1 input=b3492da60bf9e8d93ec8c9fadaaca102f594f21261c3aeb54d7ec3fe8413bc66 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldr q<upper_dag2>, [x1]
    ldr q<upper_dag7>, [x2]
    ldr q<first_hi>, .Lfirst_hi
    ext v<lower_dag8>.16b, v<first_hi>.16b, v<upper_dag7>.16b, #12
    ldr q<upper_dag19>, [x2, #15]
    ext v<lower_dag3>.16b, v<first_hi>.16b, v<upper_dag2>.16b, #12
    ldr q<lower_dag13>, [x1, #11]
    ldr q<mid_lo>, .Lmid_lo
    ldr q<lower_dag18>, [x2, #11]
    ldr q<upper_dag14>, [x1, #15]
    urshl v<b0>.4s, v<lower_dag8>.4s, v<mid_lo>.4s
    urshl v<a1>.4s, v<lower_dag13>.4s, v<mid_lo>.4s
    ushl v<high_dag16>.4s, v<upper_dag14>.4s, v<first_hi>.4s
    ushl v<high_dag10>.4s, v<upper_dag7>.4s, v<first_hi>.4s
    urshl v<b1>.4s, v<lower_dag18>.4s, v<mid_lo>.4s
    ushl v<high_dag5>.4s, v<upper_dag2>.4s, v<first_hi>.4s
    ushl v<high_dag21>.4s, v<upper_dag19>.4s, v<first_hi>.4s
    urshl v<a0>.4s, v<lower_dag3>.4s, v<mid_lo>.4s
    ssra v<a0>.4s, v<high_dag5>.4s, #2
    ssra v<b1>.4s, v<high_dag21>.4s, #2
    ssra v<a1>.4s, v<high_dag16>.4s, #2
    ssra v<b0>.4s, v<high_dag10>.4s, #2
    addp v<rows0>.4s, v<a0>.4s, v<b0>.4s
    addp v<rows1>.4s, v<a1>.4s, v<b1>.4s
    stp q<rows0>, q<rows1>, [x0, #0] // @slothy:writes=[m0]
    ldr q<upper_dag26>, [x1, #30]
    ldr q<lower_dag30>, [x2, #26]
    ldr q<upper_dag38>, [x1, #45]
    ldr q<lower_dag37>, [x1, #41]
    ldr q<lower_dag25>, [x1, #26]
    ldr q<upper>, [x2, #45]
    ldr q<upper_dag31>, [x2, #30]
    ldr q<lower>, [x2, #41]
    ushl v<high>.4s, v<upper>.4s, v<first_hi>.4s
    urshl v<a2>.4s, v<lower_dag25>.4s, v<mid_lo>.4s
    urshl v<a3>.4s, v<lower_dag37>.4s, v<mid_lo>.4s
    urshl v<b2>.4s, v<lower_dag30>.4s, v<mid_lo>.4s
    ushl v<high_dag28>.4s, v<upper_dag26>.4s, v<first_hi>.4s
    ushl v<high_dag33>.4s, v<upper_dag31>.4s, v<first_hi>.4s
    ushl v<high_dag40>.4s, v<upper_dag38>.4s, v<first_hi>.4s
    urshl v<b3>.4s, v<lower>.4s, v<mid_lo>.4s
    ssra v<b2>.4s, v<high_dag33>.4s, #2
    ssra v<a3>.4s, v<high_dag40>.4s, #2
    ssra v<b3>.4s, v<high>.4s, #2
    ssra v<a2>.4s, v<high_dag28>.4s, #2
    addp v<rows2>.4s, v<a2>.4s, v<b2>.4s
    addp v<rows3>.4s, v<a3>.4s, v<b3>.4s
    sub v<rows5>.4s, v<rows2>.4s, v<rows0>.4s
    sub v<rows6>.4s, v<rows3>.4s, v<rows1>.4s
    stp q<rows5>, q<rows6>, [x0, #80] // @slothy:writes=[m1]
    ldr d<tb>, [x2, #56]
    ldr d<ta>, [x1, #56]
    zip1 v<tails>.2d, v<ta>.2d, v<tb>.2d
    ushr v<te>.2d, v<tails>.2d, #15
    ushr v<to>.2d, v<tails>.2d, #45
    trn1 v<windows>.4s, v<te>.4s, v<to>.4s
    srshr v<a4>.4s, v<windows>.4s, #2
    smull v<eo12>.2d, v<a4>.2s, v<b2>.2s
    ext v<swapped_b1>.16b, v<b1>.16b, v<b1>.16b, #8
    smull v<eo2>.2d, v<a1>.2s, v<b0>.2s
    smull2 v<share0>.2d, v<a1>.4s, v<b0>.4s
    smlal2 v<eo12>.2d, v<a3>.4s, v<b2>.4s
    smull2 v<share2>.2d, v<a1>.4s, v<b1>.4s
    ext v<swapped_b2>.16b, v<b2>.16b, v<b2>.16b, #8
    smlal v<share2>.2d, v<a3>.2s, v<b2>.2s
    smlal v<share0>.2d, v<a1>.2s, v<b1>.2s
    smull2 v<share1>.2d, v<a1>.4s, v<swapped_b1>.4s
    smlal2 v<eo2>.2d, v<a0>.4s, v<b0>.4s
    smull v<eo13>.2d, v<a4>.2s, v<swapped_b2>.2s
    ext v<swapped_b3>.16b, v<b3>.16b, v<b3>.16b, #8
    smlal v<eo12>.2d, v<a3>.2s, v<b3>.2s
    ext v<swapped_b0>.16b, v<b0>.16b, v<b0>.16b, #8
    smlal2 v<eo12>.2d, v<a2>.4s, v<b3>.4s
    smull2 v<eo1>.2d, v<a0>.4s, v<swapped_b0>.4s
    zip2 v<b4>.2d, v<a4>.2d, v<a4>.2d
    smlal v<share1>.2d, v<a1>.2s, v<swapped_b1>.2s
    smlal v<eo2>.2d, v<a0>.2s, v<b1>.2s
    smlal2 v<share0>.2d, v<a0>.4s, v<b1>.4s
    smull v<eo0>.2d, v<a0>.2s, v<b0>.2s
    smlal2 v<share2>.2d, v<a2>.4s, v<b2>.4s
    smlal2 v<eo13>.2d, v<a3>.4s, v<swapped_b3>.4s
    smlal v<share0>.2d, v<a2>.2s, v<b2>.2s
    smlal2 v<share1>.2d, v<a2>.4s, v<swapped_b2>.4s
    smull2 v<eo3>.2d, v<a1>.4s, v<swapped_b0>.4s
    smlal v<share2>.2d, v<a2>.2s, v<b3>.2s
    smlal v<eo13>.2d, v<a3>.2s, v<swapped_b3>.2s
    ext v<joined_dag66>.16b, v<eo0>.16b, v<eo2>.16b, #8
    smull2 v<share3>.2d, v<a3>.4s, v<swapped_b2>.4s
    smlal v<eo1>.2d, v<a0>.2s, v<swapped_b0>.2s
    smlal v<eo12>.2d, v<a2>.2s, v<b4>.2s
    smlal v<share1>.2d, v<a2>.2s, v<swapped_b2>.2s
    add v<eo8>.2d, v<eo12>.2d, v<share0>.2d
    sub v<deltaa0>.4s, v<a2>.4s, v<a0>.4s
    smlal v<share3>.2d, v<a3>.2s, v<swapped_b2>.2s
    add v<eo4>.2d, v<eo0>.2d, v<share0>.2d
    sub v<deltaa1>.4s, v<a3>.4s, v<a1>.4s
    smlal v<eo3>.2d, v<a1>.2s, v<swapped_b0>.2s
    addp v<diag_dag68>.2d, v<eo0>.2d, v<eo1>.2d
    ldr q<bias>, .Lpairbias
    add v<eo6>.2d, v<eo2>.2d, v<share2>.2d
    smlal2 v<eo13>.2d, v<a2>.4s, v<b4>.4s
    sub v<deltab0>.4s, v<b2>.4s, v<b0>.4s
    add v<adj0>.2d, v<eo1>.2d, v<joined_dag66>.2d
    ext v<swapped_deltab0>.16b, v<deltab0>.16b, v<deltab0>.16b, #8
    smlsl v<eo4>.2d, v<deltaa0>.2s, v<deltab0>.2s
    smlal2 v<share3>.2d, v<a2>.4s, v<swapped_b3>.4s
    sub v<projection0>.2d, v<bias>.2d, v<diag_dag68>.2d
    zip1 v<previous_dag69>.2d, v<eo0>.2d, v<adj0>.2d
    smlsl v<eo8>.2d, v<a4>.2s, v<deltab0>.2s
    smlsl v<eo6>.2d, v<deltaa1>.2s, v<deltab0>.2s
    sub v<deltab1>.4s, v<b3>.4s, v<b1>.4s
    smlal2 v<eo3>.2d, v<a0>.4s, v<swapped_b1>.4s
    add v<eo5>.2d, v<eo1>.2d, v<share1>.2d
    add v<eo9>.2d, v<eo13>.2d, v<share1>.2d
    smlsl2 v<eo8>.2d, v<deltaa1>.4s, v<deltab0>.4s
    smlal v<eo3>.2d, v<a0>.2s, v<swapped_b1>.2s
    shl v<bottom_dag73>.2d, v<adj0>.2d, #34
    ext v<swapped_deltab1>.16b, v<deltab1>.16b, v<deltab1>.16b, #8
    smlsl2 v<eo6>.2d, v<deltaa0>.4s, v<deltab0>.4s
    ssra v<projection0>.2d, v<previous_dag69>.2d, #30
    ext v<joined_dag103>.16b, v<eo2>.16b, v<eo4>.16b, #8
    smlsl v<eo9>.2d, v<a4>.2s, v<swapped_deltab0>.2s
    smlal v<share3>.2d, v<a2>.2s, v<swapped_b3>.2s
    smlsl2 v<eo5>.2d, v<deltaa0>.4s, v<swapped_deltab0>.4s
    ldp w<xb2>, w<xb3>, [x0, #24] // @slothy:reads=[m0] @slothy:writes=[m5]
    ldp w<xa2>, w<xa3>, [x0, #16] // @slothy:reads=[m0] @slothy:writes=[m4]
    add v<eo7>.2d, v<eo3>.2d, v<share3>.2d
    smull v<eo14>.2d, v<a4>.2s, v<b3>.2s
    smlsl2 v<eo9>.2d, v<deltaa1>.4s, v<swapped_deltab1>.4s
    smlsl v<eo8>.2d, v<deltaa1>.2s, v<deltab1>.2s
    add v<adj2>.2d, v<eo3>.2d, v<joined_dag103>.2d
    usra v<projection0>.2d, v<bottom_dag73>.2d, #4
    smlsl v<eo6>.2d, v<deltaa0>.2s, v<deltab1>.2s
    smlsl2 v<eo7>.2d, v<deltaa1>.4s, v<swapped_deltab0>.4s
    smlsl v<eo5>.2d, v<deltaa0>.2s, v<swapped_deltab0>.2s
    smlsl v<eo9>.2d, v<deltaa1>.2s, v<swapped_deltab1>.2s
    addp v<diag_dag105>.2d, v<eo2>.2d, v<eo3>.2d
    addp v<rows4>.4s, v<a4>.4s, v<b4>.4s
    ldp w<xb0>, w<xb1>, [x0, #8] // @slothy:reads=[m0] @slothy:writes=[m3]
    smlsl2 v<eo8>.2d, v<deltaa0>.4s, v<deltab1>.4s
    smlal2 v<eo14>.2d, v<a3>.4s, v<b3>.4s
    ext v<previous_dag106>.16b, v<adj0>.16b, v<adj2>.16b, #8
    str q<projection0>, [x0, #16] // @slothy:reads=[m4,m5] @slothy:writes=[m6]
    sub v<projection2>.2d, v<bias>.2d, v<diag_dag105>.2d
    ext v<joined_dag146>.16b, v<eo4>.16b, v<eo6>.16b, #8
    ldp w<xa0>, w<xa1>, [x0, #0] // @slothy:reads=[m0] @slothy:writes=[m2]
    smlsl v<eo7>.2d, v<deltaa1>.2s, v<swapped_deltab0>.2s
    ldp x<p0>, x<p1>, [x0, #16] // @slothy:reads=[m6] @slothy:writes=[m7]
    smull x<xL2_dag111>, w<xa0>, w<xb2>
    shl v<bottom_dag109>.2d, v<adj2>.2d, #34
    addp v<diag_dag148>.2d, v<eo4>.2d, v<eo5>.2d
    ssra v<projection2>.2d, v<previous_dag106>.2d, #30
    smull x<xL1_dag80>, w<xa0>, w<xb1>
    ushr v<tip>.2d, v<rows4>.2d, #32
    smlal v<eo14>.2d, v<a3>.2s, v<b4>.2s
    smlsl2 v<eo9>.2d, v<deltaa0>.4s, v<b4>.4s
    trn2 v<qB>.2d, v<rows2>.2d, v<rows3>.2d
    smull x<xL0>, w<xa0>, w<xb0>
    add v<adj4>.2d, v<eo5>.2d, v<joined_dag146>.2d
    smlsl v<eo8>.2d, v<deltaa0>.2s, v<b4>.2s
    ext v<previous_dag154>.16b, v<adj2>.16b, v<adj4>.16b, #8
    smaddl x<xL1>, w<xa1>, w<xb0>, x<xL1_dag80>
    ext v<qodd>.16b, v<qB>.16b, v<tip>.16b, #4
    usra v<projection2>.2d, v<bottom_dag109>.2d, #4
    add v<eo10>.2d, v<eo14>.2d, v<share2>.2d
    add x<s0>, x<xL0>, x<p0>
    smull x<xL3_dag114>, w<xa0>, w<xb3>
    sub v<projection4_dag155>.2d, v<bias>.2d, v<diag_dag148>.2d
    trn2 v<dB>.2d, v<rows5>.2d, v<rows6>.2d
    smull v<eo15>.2d, v<a4>.2s, v<swapped_b3>.2s
    smull2 v<qcorner0_dag258>.2d, v<rows2>.4s, v<rows4>.s[0]
    smaddl x<xL2_dag112>, w<xa1>, w<xb1>, x<xL2_dag111>
    smlsl2 v<eo7>.2d, v<deltaa0>.4s, v<swapped_deltab1>.4s
    smlsl v<eo10>.2d, v<a4>.2s, v<deltab1>.2s
    add x<s1>, x<xL1>, x<p1>
    str x<s0>, [x0, #0] // @slothy:reads=[m2] @slothy:writes=[m8]
    smlsl v<eo7>.2d, v<deltaa0>.2s, v<swapped_deltab1>.2s
    addp v<diag_dag254>.2d, v<eo8>.2d, v<eo9>.2d
    smlal2 v<diag_dag254>.2d, v<rows5>.4s, v<rows4>.s[0]
    ext v<dodd>.16b, v<dB>.16b, v<tip>.16b, #4
    smlal2 v<eo15>.2d, v<a3>.4s, v<b4>.4s
    ext v<qprev>.16b, v<tip>.16b, v<qB>.16b, #12
    smlal v<qcorner0_dag258>.2d, v<qodd>.2s, v<rows3>.s[1]
    smull x<xM0_dag160>, w<xa1>, w<xb3>
    lsr x<portion_dag87>, x<s0>, #56
    str q<projection2>, [x0, #32] // @slothy:writes=[m9]
    smull v<head0>.2d, v<qB>.2s, v<rows2>.s[0]
    smaddl x<xL3_dag115>, w<xa1>, w<xb2>, x<xL3_dag114>
    smaddl x<xL2>, w<xa2>, w<xb0>, x<xL2_dag112>
    ssra v<projection4_dag155>.2d, v<previous_dag154>.2d, #30
    ext v<joined_dag203>.16b, v<eo6>.16b, v<eo8>.16b, #8
    smlal v<head0>.2d, v<qprev>.2s, v<rows2>.s[1]
    smaddl x<xL3_dag116>, w<xa2>, w<xb1>, x<xL3_dag115>
    add x<pre2>, x<xL2>, x<s1>, asr #60
    smlal v<diag_dag254>.2d, v<dodd>.2s, v<rows6>.s[1]
    add v<adj6>.2d, v<eo7>.2d, v<joined_dag203>.2d
    smaddl x<xM0_dag161>, w<xa2>, w<xb2>, x<xM0_dag160>
    addp v<diag_dag205>.2d, v<eo6>.2d, v<eo7>.2d
    shl v<bottom_dag157>.2d, v<adj4>.2d, #34
    usra v<projection4_dag155>.2d, v<bottom_dag157>.2d, #4
    smull2 v<head2>.2d, v<qB>.4s, v<rows2>.s[0]
    smlal2 v<qcorner0_dag258>.2d, v<rows3>.4s, v<rows3>.s[0]
    add v<eo11>.2d, v<eo15>.2d, v<share3>.2d
    adds x<pair_dag88>, x<portion_dag87>, x<s1>, lsl #4
    ldp w<za0>, w<za1>, [x0, #80] // @slothy:reads=[m1] @slothy:writes=[m12]
    smlsl2 v<eo10>.2d, v<deltaa1>.4s, v<deltab1>.4s
    str x<pair_dag88>, [x0, #7] // @slothy:reads=[m3,m8]
    smlal2 v<qcorner0_dag258>.2d, v<qodd>.4s, v<rows2>.s[1]
    smaddl x<xM0>, w<xa3>, w<xb1>, x<xM0_dag161>
    ldp x<p2>, x<p3>, [x0, #32] // @slothy:reads=[m9] @slothy:writes=[m10]
    ext v<previous_dag210>.16b, v<adj4>.16b, v<adj6>.16b, #8
    add v<projection4>.2d, v<projection4_dag155>.2d, v<head0>.2d
    smlal2 v<diag_dag254>.2d, v<rows6>.4s, v<rows6>.s[0]
    smlal2 v<head2>.2d, v<qprev>.4s, v<rows2>.s[1]
    adc x<s2>, x<pre2>, x<p2>
    smaddl x<xL3>, w<xa3>, w<xb0>, x<xL3_dag116>
    smlsl v<eo10>.2d, v<deltaa1>.2s, v<b4>.2s
    ldp w<zb0>, w<zb1>, [x0, #88] // @slothy:reads=[m1] @slothy:writes=[m13]
    sub v<projection6_dag211>.2d, v<bias>.2d, v<diag_dag205>.2d
    smsubl x<sum4_dag165>, w<za0>, w<zb0>, x<xL0>
    smlsl v<eo11>.2d, v<a4>.2s, v<swapped_deltab1>.2s
    str x<s2>, [x0, #15] // @slothy:reads=[m3,m7] @slothy:writes=[m11]
    add x<sum4>, x<sum4_dag165>, x<xM0>
    add x<s3>, x<xL3>, x<p3>
    ssra v<projection6_dag211>.2d, v<previous_dag210>.2d, #30
    smsubl x<sum5_dag169>, w<za0>, w<zb1>, x<xL1>
    smlal2 v<diag_dag254>.2d, v<dodd>.4s, v<rows5>.s[1]
    smull x<xM1_dag167>, w<xa2>, w<xb3>
    smlal v<qcorner0_dag258>.2d, v<tip>.2s, v<rows2>.s[0]
    smlal v<head2>.2d, v<qB>.2s, v<rows3>.s[0]
    smlsl2 v<eo11>.2d, v<deltaa1>.4s, v<b4>.4s
    str q<projection4>, [x0, #48] // @slothy:writes=[m14]
    shl v<bottom_dag213>.2d, v<adj6>.2d, #34
    ext v<joined_dag252>.16b, v<eo8>.16b, v<eo10>.16b, #8
    lsr x<portion_dag124>, x<s2>, #56
    smaddl x<xM1>, w<xa3>, w<xb2>, x<xM1_dag167>
    adds x<pair_dag125>, x<portion_dag124>, x<s3>, lsl #4
    add v<adj8>.2d, v<eo9>.2d, v<joined_dag252>.2d
    addp v<diag_dag291>.2d, v<eo10>.2d, v<eo11>.2d
    add x<pre4>, x<sum4>, x<s3>, asr #60
    ldp w<zb2>, w<zb3>, [x0, #104] // @slothy:reads=[m1] @slothy:writes=[m18]
    smsubl x<sum6_dag219>, w<za0>, w<zb2>, x<xL2>
    smlal v<head2>.2d, v<qprev>.2s, v<rows3>.s[1]
    smsubl x<sum5_dag170>, w<za1>, w<zb0>, x<sum5_dag169>
    usra v<projection6_dag211>.2d, v<bottom_dag213>.2d, #4
    smlal v<diag_dag254>.2d, v<tip>.2s, v<rows5>.s[0]
    add v<qcorner0>.2d, v<qcorner0_dag258>.2d, v<bias>.2d
    smlal2 v<bias>.2d, v<rows3>.4s, v<rows4>.s[0]
    add x<sum5>, x<sum5_dag170>, x<xM1>
    add v<projection6>.2d, v<projection6_dag211>.2d, v<head2>.2d
    sub v<projection8_dag270>.2d, v<qcorner0>.2d, v<diag_dag254>.2d
    smull x<xM2>, w<xa3>, w<xb3>
    smlal2 v<diag_dag291>.2d, v<rows6>.4s, v<rows4>.s[0]
    smsubl x<sum7_dag223>, w<za0>, w<zb3>, x<xL3>
    ldp w<za2>, w<za3>, [x0, #96] // @slothy:reads=[m1] @slothy:writes=[m17]
    ext v<previous_dag268>.16b, v<adj6>.16b, v<adj8>.16b, #8
    str x<pair_dag125>, [x0, #22] // @slothy:reads=[m7,m11]
    ldp x<p4>, x<p5>, [x0, #48] // @slothy:reads=[m14] @slothy:writes=[m15]
    adc x<s4>, x<pre4>, x<p4>
    str x<s4>, [x0, #30] // @slothy:reads=[m7,m10] @slothy:writes=[m16]
    smsubl x<sum6_dag220>, w<za1>, w<zb1>, x<sum6_dag219>
    smsubl x<sum6_dag221>, w<za2>, w<zb0>, x<sum6_dag220>
    add x<sum6>, x<sum6_dag221>, x<xM2>
    ext v<joined_dag289>.16b, v<eo10>.16b, v<eo12>.16b, #8
    smlal2 v<diag_dag291>.2d, v<dodd>.4s, v<rows6>.s[1]
    shl v<bottom_dag272>.2d, v<adj8>.2d, #34
    smlal2 v<bias>.2d, v<qodd>.4s, v<rows3>.s[1]
    add x<s5>, x<sum5>, x<p5>
    str q<projection6>, [x0, #64] // @slothy:writes=[m19]
    ssra v<projection8_dag270>.2d, v<previous_dag268>.2d, #30
    smsubl x<sum7_dag224>, w<za1>, w<zb2>, x<sum7_dag223>
    lsr x<portion_dag178>, x<s4>, #56
    adds x<pair_dag179>, x<portion_dag178>, x<s5>, lsl #4
    ldp x<p6>, x<p7>, [x0, #64] // @slothy:reads=[m19] @slothy:writes=[m20]
    smsubl x<sum7_dag225>, w<za2>, w<zb1>, x<sum7_dag224>
    add v<adj10>.2d, v<eo11>.2d, v<joined_dag289>.2d
    smlal v<bias>.2d, v<tip>.2s, v<rows3>.s[0]
    add x<pre6>, x<sum6>, x<s5>, asr #60
    smlal v<diag_dag291>.2d, v<tip>.2s, v<rows6>.s[0]
    usra v<projection8_dag270>.2d, v<bottom_dag272>.2d, #4
    str x<pair_dag179>, [x0, #37] // @slothy:reads=[m10,m16]
    add v<projection8>.2d, v<projection8_dag270>.2d, v<head0>.2d
    sub v<projection10_dag299>.2d, v<bias>.2d, v<diag_dag291>.2d
    ext v<previous_dag298>.16b, v<adj8>.16b, v<adj10>.16b, #8
    adc x<s6>, x<pre6>, x<p6>
    smsubl x<sum7>, w<za3>, w<zb0>, x<sum7_dag225>
    lsr x<portion_dag233>, x<s6>, #56
    shl v<bottom_dag301>.2d, v<adj10>.2d, #34
    ssra v<projection10_dag299>.2d, v<previous_dag298>.2d, #30
    add x<s7>, x<sum7>, x<p7>
    str x<s6>, [x0, #45] // @slothy:reads=[m10,m15] @slothy:writes=[m21]
    str q<projection8>, [x0, #80] // @slothy:reads=[m12,m13] @slothy:writes=[m22]
    ext v<joined_dag312>.16b, v<eo12>.16b, v<eo14>.16b, #8
    adds x<pair_dag234>, x<portion_dag233>, x<s7>, lsl #4
    add x<pre8>, x<xM0>, x<s7>, asr #60
    usra v<projection10_dag299>.2d, v<bottom_dag301>.2d, #4
    ldp x<p8>, x<p9>, [x0, #80] // @slothy:reads=[m22] @slothy:writes=[m23]
    str x<pair_dag234>, [x0, #52] // @slothy:reads=[m15,m21]
    addp v<diag_dag314>.2d, v<eo12>.2d, v<eo13>.2d
    add v<projection10>.2d, v<projection10_dag299>.2d, v<head2>.2d
    add v<adj12>.2d, v<eo13>.2d, v<joined_dag312>.2d
    adc x<s8>, x<pre8>, x<p8>
    ext v<previous_dag315>.16b, v<adj10>.16b, v<adj12>.16b, #8
    str q<projection10>, [x0, #96] // @slothy:reads=[m17,m18] @slothy:writes=[m25]
    sub v<projection12>.2d, v<qcorner0>.2d, v<diag_dag314>.2d
    lsr x<portion_dag281>, x<s8>, #56
    add x<s9>, x<xM1>, x<p9>
    str x<s8>, [x0, #60] // @slothy:reads=[m15,m20] @slothy:writes=[m24]
    adds x<pair_dag282>, x<portion_dag281>, x<s9>, lsl #4
    smull v<eo16>.2d, v<a4>.2s, v<b4>.2s
    shl v<bottom_dag318>.2d, v<adj12>.2d, #34
    ssra v<projection12>.2d, v<previous_dag315>.2d, #30
    add x<pre10>, x<xM2>, x<s9>, asr #60
    ldp x<p10>, x<p11>, [x0, #96] // @slothy:reads=[m25] @slothy:writes=[m26]
    ext v<joined>.16b, v<eo14>.16b, v<eo16>.16b, #8
    str x<pair_dag282>, [x0, #67] // @slothy:reads=[m20,m24]
    adc x<s10>, x<pre10>, x<p10>
    usra v<projection12>.2d, v<bottom_dag318>.2d, #4
    addp v<diag>.2d, v<eo14>.2d, v<eo15>.2d
    add v<adj14>.2d, v<eo15>.2d, v<joined>.2d
    lsr x<portion_dag309>, x<s10>, #56
    str q<projection12>, [x0, #112] // @slothy:writes=[m28]
    str x<s10>, [x0, #75] // @slothy:reads=[m20,m23] @slothy:writes=[m27]
    ext v<previous>.16b, v<adj12>.16b, v<adj14>.16b, #8
    adds x<pair_dag310>, x<portion_dag309>, x<p11>, lsl #4
    ldp x<p12>, x<p13>, [x0, #112] // @slothy:reads=[m28] @slothy:writes=[m29]
    asr x<pre12>, x<p11>, #60
    sub v<projection14>.2d, v<bias>.2d, v<diag>.2d
    str x<pair_dag310>, [x0, #82] // @slothy:reads=[m23,m27]
    shl v<bottom>.2d, v<adj14>.2d, #34
    ssra v<projection14>.2d, v<previous>.2d, #30
    adc x<s12>, x<pre12>, x<p12>
    str x<s12>, [x0, #90] // @slothy:reads=[m23,m26] @slothy:writes=[m30]
    lsr x<portion_dag325>, x<s12>, #56
    usra v<projection14>.2d, v<bottom>.2d, #4
    umov x<p14>, v<projection14>.d[0]
    asr x<pre14>, x<p13>, #60
    shl v<fold_dag348>.2d, v<eo16>.2d, #30
    addp v<diagonal16>.2d, v<eo16>.2d, v<eo16>.2d
    adds x<pair_dag326>, x<portion_dag325>, x<p13>, lsl #4
    str x<pair_dag326>, [x0, #97] // @slothy:reads=[m26,m30]
    adc x<s14>, x<pre14>, x<p14>
    ssra v<fold_dag348>.2d, v<adj14>.2d, #30
    smlsl v<diagonal16>.2d, v<rows4>.2s, v<rows4>.s[0]
    str x<s14>, [x0, #105] // @slothy:reads=[m26,m29] @slothy:writes=[m31]
    sub v<fold>.2d, v<fold_dag348>.2d, v<diagonal16>.2d
    lsr x<portion>, x<s14>, #56
    umov x<p15>, v<projection14>.d[1]
    asr x<quot15>, x<p15>, #60
    umov x<lastY>, v<fold>.d[1]
    adds x<pair>, x<portion>, x<p15>, lsl #4
    str x<pair>, [x0, #112] // @slothy:reads=[m29,m31]
    adc x<top>, x<lastY>, x<quot15>
    str x<top>, [x0, #120] // @slothy:reads=[m29]
slothy_zone0_end:
    ldp d10, d11, [sp, #16]
    ldp d12, d13, [sp, #32]
    ldp d14, d15, [sp, #48]
    ldp d8, d9, [sp], #64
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
