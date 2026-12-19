// @id: mull_512bits__22
// @tags: radix64, scalar, split-carry, karatsuba, wrapped-difference
// @parent:
// @note: Join contiguous 128-bit subproducts and fold B into the high product.

// Input buffers x1 and x2 hold eight limbs. Output x0 holds sixteen limbs.
// Buffers are disjoint, little-endian, 8-byte aligned. Only ABI saves use stack.
// For R=2^256, write a=a0+R*a1 and b=b0+R*b1.
// Delta=(a0-a1)*(b1-b0) is strictly between -R^2 and R^2.
// The sign word follows both conditional corrections and the product of the borrows.
// P+Q+Delta=a0*b1+a1*b0 lies in [0,2R^2). The full product fits below R^4.
// Write P=A+R*B and U=Q+B. Then ab=A+R*(Delta+A+U+R*U).
// For W=2^64, every prefix of i high rows plus B is at most
// (W^i-1)*(R-1)+(R-2)=W^i*(R-1)-1. No top carry is lost.
// In each tree a digit d denotes a complete 128-bit term at degree d,
// s denotes the four-word seed B, and + joins contiguous subtrees.
// An extra high word is kept whenever the sum of the two maxima needs it.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
slothy_zone0_begin:
// CFGpreprocessor v1 input=d53c4ef4c7e00bcbb31549f8e63468282e0f4bb4ed2212a491ffce83ba781e7c preset=gq1 seed=12 iterations=0 latency=0 contention=0 ooo=0 rob=off
    // R=2^256. Form r=a0-a1+E R and s=b1-b0+F R in [0,R).
    ldp x<al0>, x<al1>, [x1, #0]
    ldp x<ah0_dag1>, x<ah1_dag1>, [x1, #32]
    subs x<r0>, x<al0>, x<ah0_dag1>
    sbcs x<r1>, x<al1>, x<ah1_dag1>
    ldp x<ah2_dag5>, x<ah3_dag5>, [x1, #48]
    ldp x<al2>, x<al3>, [x1, #16]
    sbcs x<r2>, x<al2>, x<ah2_dag5>
    sbcs x<r3>, x<al3>, x<ah3_dag5>
    csetm x<negE>, cc
    ldp x<bl0>, x<bl1>, [x2, #0]
    ldp x<bh0_dag10>, x<bh1_dag10>, [x2, #32]
    subs x<s0>, x<bh0_dag10>, x<bl0>
    sbcs x<s1>, x<bh1_dag10>, x<bl1>
    ldp x<bl2_dag13>, x<bl3_dag13>, [x2, #16]
    ldp x<bh2_dag14>, x<bh3_dag14>, [x2, #48]
    sbcs x<s2>, x<bh2_dag14>, x<bl2_dag13>
    sbcs x<s3>, x<bh3_dag14>, x<bl3_dag13>
    umulh x<mt1>, x<r1>, x<s1>
    csetm x<negF>, cc
    // Delta = r*s - R*(E*s+F*r) + R^2*E*F. Borrow out extends each subtraction.
    // M bounded tree 531++64+2+53+1+342++342+0++++++, permutation 1657, reverse 0.
    mul x<mt0>, x<r0>, x<s3>
    mul x<mt4>, x<r2>, x<s2>
    adds x<mt2>, x<mt0>, x<mt1>
    umulh x<mt3>, x<r0>, x<s3>
    adcs x<mt5>, x<mt3>, x<mt4>
    umulh x<mt6>, x<r2>, x<s2>
    umulh x<mt9>, x<r0>, x<s2>
    adc x<mt7>, xzr, x<mt6>
    mul x<mt8>, x<r3>, x<s0>
    mul x<mt12>, x<r3>, x<s1>
    adds x<mt10>, x<mt8>, x<mt9>
    umulh x<mt11>, x<r3>, x<s0>
    umulh x<mt14>, x<r3>, x<s1>
    adcs x<mt13>, x<mt11>, x<mt12>
    mul x<mt16>, x<r1>, x<s1>
    mul x<mt17>, x<r0>, x<s2>
    adc x<mt15>, xzr, x<mt14>
    adds x<mt18>, x<mt16>, x<mt17>
    adcs x<mt19>, x<mt2>, x<mt10>
    adcs x<mt20>, x<mt5>, x<mt13>
    adcs x<mt21>, x<mt7>, x<mt15>
    umulh x<mt24>, x<r0>, x<s0>
    adc x<mt22>, xzr, xzr
    mul x<mt23>, x<r1>, x<s0>
    adds x<mt25>, x<mt23>, x<mt24>
    umulh x<mt26>, x<r1>, x<s0>
    adcs x<mt27>, x<mt26>, x<mt18>
    mul x<mt28>, x<r1>, x<s2>
    umulh x<mt30>, x<r1>, x<s2>
    adcs x<mt29>, x<mt28>, x<mt19>
    mul x<mt32>, x<r2>, x<s3>
    adcs x<mt31>, x<mt30>, x<mt20>
    adcs x<mt33>, x<mt32>, x<mt21>
    umulh x<mt34>, x<r2>, x<s3>
    adc x<mt35>, x<mt34>, x<mt22>
    mul x<mt36>, x<r2>, x<s0>
    adds x<mt37>, x<mt36>, x<mt27>
    umulh x<mt38>, x<r2>, x<s0>
    mul x<mt40>, x<r1>, x<s3>
    adcs x<mt39>, x<mt38>, x<mt29>
    adcs x<mt41>, x<mt40>, x<mt31>
    umulh x<mt42>, x<r1>, x<s3>
    adcs x<mt43>, x<mt42>, x<mt33>
    mul x<mt44>, x<r3>, x<s3>
    adcs x<mt45>, x<mt44>, x<mt35>
    umulh x<mt46>, x<r3>, x<s3>
    adc x<mt47>, x<mt46>, xzr
    mul x<mt48>, x<r0>, x<s1>
    umulh x<mt50>, x<r0>, x<s1>
    adds x<m1_dag67>, x<mt48>, x<mt25>
    adcs x<m2_dag69>, x<mt50>, x<mt37>
    mul x<mt52>, x<r2>, x<s1>
    adcs x<m3_dag71>, x<mt52>, x<mt39>
    umulh x<mt54>, x<r2>, x<s1>
    adcs x<m4_dag73>, x<mt54>, x<mt41>
    mul x<mt56>, x<r3>, x<s2>
    umulh x<mt58>, x<r3>, x<s2>
    adcs x<m5_dag75>, x<mt56>, x<mt43>
    adcs x<m6_dag77>, x<mt58>, x<mt45>
    and x<term_dag81>, x<s0>, x<negE>
    adc x<m7_dag78>, xzr, x<mt47>
    and x<term_dag83>, x<s1>, x<negE>
    subs x<m4_dag82>, x<m4_dag73>, x<term_dag81>
    and x<term_dag85>, x<s2>, x<negE>
    sbcs x<m5_dag84>, x<m5_dag75>, x<term_dag83>
    sbcs x<m6_dag86>, x<m6_dag77>, x<term_dag85>
    and x<term_dag87>, x<s3>, x<negE>
    sbcs x<m7_dag88>, x<m7_dag78>, x<term_dag87>
    csetm x<ext_dag89>, cc
    and x<term_dag90>, x<r0>, x<negF>
    and x<term_dag92>, x<r1>, x<negF>
    subs x<m4_dag91>, x<m4_dag82>, x<term_dag90>
    and x<term_dag94>, x<r2>, x<negF>
    sbcs x<m5_dag93>, x<m5_dag84>, x<term_dag92>
    sbcs x<m6_dag95>, x<m6_dag86>, x<term_dag94>
    and x<term>, x<r3>, x<negF>
    sbcs x<m7_dag97>, x<m7_dag88>, x<term>
    and x<both>, x<negE>, x<negF>
    // P=A+R*B=a0*b0. Store A. Defer the carry of A plus the low half of Delta.
    ldp x<bl2>, x<bl3>, [x2, #16]
    sbc x<ext_dag98>, x<ext_dag89>, x<both>
    // P bounded tree 53+42++531++42+33+1+++64+20++++, permutation 755, reverse 1.
    mul x<pt0>, x<al1>, x<bl2>
    mul x<pt1>, x<al2>, x<bl1>
    adds x<pt2>, x<pt0>, x<pt1>
    umulh x<pt4>, x<al2>, x<bl1>
    umulh x<pt3>, x<al1>, x<bl2>
    adcs x<pt5>, x<pt3>, x<pt4>
    umulh x<pt8>, x<al1>, x<bl0>
    adc x<pt6>, xzr, xzr
    mul x<pt7>, x<al1>, x<bl1>
    umulh x<pt10>, x<al1>, x<bl1>
    adds x<pt9>, x<pt7>, x<pt8>
    adcs x<pt11>, x<pt10>, x<pt2>
    mul x<pt12>, x<al1>, x<bl3>
    umulh x<pt14>, x<al1>, x<bl3>
    adcs x<pt13>, x<pt12>, x<pt5>
    mul x<pt16>, x<al0>, x<bl1>
    mul x<pt17>, x<al1>, x<bl0>
    adc x<pt15>, x<pt14>, x<pt6>
    umulh x<pt19>, x<al0>, x<bl1>
    adds x<pt18>, x<pt16>, x<pt17>
    mul x<pt21>, x<al0>, x<bl3>
    adcs x<pt20>, x<pt19>, x<pt9>
    umulh x<pt23>, x<al0>, x<bl3>
    adcs x<pt22>, x<pt21>, x<pt11>
    mul x<pt25>, x<al2>, x<bl3>
    adcs x<pt24>, x<pt23>, x<pt13>
    umulh x<pt27>, x<al2>, x<bl3>
    adcs x<pt26>, x<pt25>, x<pt15>
    adc x<pt28>, x<pt27>, xzr
    umulh x<pt29>, x<al0>, x<bl0>
    mul x<pt31>, x<al2>, x<bl0>
    adds x<p1>, x<pt18>, x<pt29>
    adcs x<pt32>, x<pt20>, x<pt31>
    umulh x<pt33>, x<al2>, x<bl0>
    mul x<pt35>, x<al2>, x<bl2>
    adcs x<pt34>, x<pt22>, x<pt33>
    umulh x<pt37>, x<al2>, x<bl2>
    adcs x<pt36>, x<pt24>, x<pt35>
    mul x<pt39>, x<al3>, x<bl3>
    adcs x<pt38>, x<pt26>, x<pt37>
    umulh x<pt41>, x<al3>, x<bl3>
    adcs x<pt40>, x<pt28>, x<pt39>
    mul x<pt43>, x<al3>, x<bl0>
    adc x<pt42>, xzr, x<pt41>
    umulh x<pt44>, x<al0>, x<bl2>
    umulh x<pt46>, x<al3>, x<bl0>
    adds x<pt45>, x<pt43>, x<pt44>
    mul x<pt47>, x<al3>, x<bl1>
    adcs x<pt48>, x<pt46>, x<pt47>
    mul x<pt49>, x<al3>, x<bl2>
    umulh x<pt50>, x<al3>, x<bl1>
    adcs x<pt51>, x<pt49>, x<pt50>
    umulh x<pt52>, x<al3>, x<bl2>
    adc x<pt53>, x<pt52>, xzr
    mul x<pt54>, x<al0>, x<bl2>
    adds x<p2>, x<pt54>, x<pt32>
    adcs x<p3>, x<pt45>, x<pt34>
    adcs x<p4>, x<pt48>, x<pt36>
    adcs x<p5>, x<pt51>, x<pt38>
    adcs x<p6>, x<pt53>, x<pt40>
    mul x<p0>, x<al0>, x<bl0>
    adc x<p7>, xzr, x<pt42>
    mul x<m0_dag79>, x<r0>, x<s0>
    adds x<m0_dag164>, x<m0_dag79>, x<p0>
    adcs x<m1_dag165>, x<m1_dag67>, x<p1>
    stp x<p0>, x<p1>, [x0, #0]
    adcs x<m2_dag166>, x<m2_dag69>, x<p2>
    stp x<p2>, x<p3>, [x0, #16]
    // Compute U=Q+B.
    ldp x<ah0>, x<ah1>, [x1, #32]
    adcs x<m3_dag167>, x<m3_dag71>, x<p3>
    ldp x<bh2>, x<bh3>, [x2, #48]
    cset x<pending>, cs
    // Q bounded tree s3+42++31++531+++42++53++6420++++, permutation 3429, reverse 0.
    mul x<qt0>, x<ah0>, x<bh3>
    umulh x<qt2>, x<ah0>, x<bh3>
    adds x<qt1>, x<p7>, x<qt0>
    ldp x<bh0>, x<bh1>, [x2, #32]
    mul x<qt4>, x<ah1>, x<bh1>
    adc x<qt3>, xzr, x<qt2>
    umulh x<qt6>, x<ah1>, x<bh1>
    adds x<qt5>, x<p6>, x<qt4>
    adcs x<qt7>, x<qt1>, x<qt6>
    mul x<qt8>, x<ah1>, x<bh3>
    adcs x<qt9>, x<qt3>, x<qt8>
    umulh x<qt10>, x<ah1>, x<bh3>
    adc x<qt11>, xzr, x<qt10>
    mul x<qt12>, x<ah0>, x<bh1>
    umulh x<qt14>, x<ah0>, x<bh1>
    adds x<qt13>, x<p5>, x<qt12>
    ldp x<ah2>, x<ah3>, [x1, #48]
    adcs x<qt15>, x<qt5>, x<qt14>
    mul x<qt16>, x<ah2>, x<bh1>
    adcs x<qt17>, x<qt7>, x<qt16>
    umulh x<qt18>, x<ah2>, x<bh1>
    adcs x<qt19>, x<qt9>, x<qt18>
    adc x<qt20>, x<qt11>, xzr
    mul x<qt21>, x<ah1>, x<bh0>
    adds x<qt22>, x<qt13>, x<qt21>
    umulh x<qt23>, x<ah1>, x<bh0>
    adcs x<qt24>, x<qt15>, x<qt23>
    mul x<qt25>, x<ah1>, x<bh2>
    adcs x<qt26>, x<qt17>, x<qt25>
    umulh x<qt27>, x<ah1>, x<bh2>
    adcs x<qt28>, x<qt19>, x<qt27>
    mul x<qt29>, x<ah2>, x<bh3>
    umulh x<qt31>, x<ah2>, x<bh3>
    adcs x<qt30>, x<qt20>, x<qt29>
    mul x<qt33>, x<ah0>, x<bh2>
    adc x<qt32>, xzr, x<qt31>
    adds x<qt34>, x<qt24>, x<qt33>
    umulh x<qt35>, x<ah0>, x<bh2>
    adcs x<qt36>, x<qt26>, x<qt35>
    mul x<qt37>, x<ah2>, x<bh2>
    adcs x<qt38>, x<qt28>, x<qt37>
    umulh x<qt39>, x<ah2>, x<bh2>
    adcs x<qt40>, x<qt30>, x<qt39>
    mul x<qt42>, x<ah3>, x<bh0>
    adc x<qt41>, x<qt32>, xzr
    adds x<qt43>, x<qt36>, x<qt42>
    umulh x<qt44>, x<ah3>, x<bh0>
    adcs x<qt45>, x<qt38>, x<qt44>
    mul x<qt46>, x<ah3>, x<bh2>
    adcs x<qt47>, x<qt40>, x<qt46>
    umulh x<qt48>, x<ah3>, x<bh2>
    adcs x<qt49>, x<qt41>, x<qt48>
    adc x<qt50>, xzr, xzr
    mul x<qt51>, x<ah0>, x<bh0>
    adds x<q0>, x<p4>, x<qt51>
    umulh x<qt53>, x<ah0>, x<bh0>
    mul x<qt55>, x<ah2>, x<bh0>
    adcs x<q1>, x<qt22>, x<qt53>
    umulh x<qt57>, x<ah2>, x<bh0>
    adcs x<q2>, x<qt34>, x<qt55>
    mul x<qt59>, x<ah3>, x<bh1>
    adcs x<q3>, x<qt43>, x<qt57>
    adcs x<q4_dag233>, x<qt45>, x<qt59>
    umulh x<qt61>, x<ah3>, x<bh1>
    adcs x<q5_dag235>, x<qt47>, x<qt61>
    mul x<qt63>, x<ah3>, x<bh3>
    umulh x<qt65>, x<ah3>, x<bh3>
    adcs x<q6_dag237>, x<qt49>, x<qt63>
    adc x<q7_dag239>, x<qt50>, x<qt65>
    adds x<m0>, x<m0_dag164>, x<q0>
    adcs x<m1>, x<m1_dag165>, x<q1>
    adcs x<m2>, x<m2_dag166>, x<q2>
    stp x<m0>, x<m1>, [x0, #32]
    adcs x<m3>, x<m3_dag167>, x<q3>
    stp x<m2>, x<m3>, [x0, #48]
    adcs x<m4_dag244>, x<m4_dag91>, x<q4_dag233>
    adcs x<m5_dag245>, x<m5_dag93>, x<q5_dag235>
    adcs x<m6_dag246>, x<m6_dag95>, x<q6_dag237>
    adcs x<m7_dag247>, x<m7_dag97>, x<q7_dag239>
    adc x<ext_dag248>, x<ext_dag98>, xzr
    cmp x<pending>, #1
    adcs x<m4>, x<m4_dag244>, x<q0>
    adcs x<m5>, x<m5_dag245>, x<q1>
    stp x<m4>, x<m5>, [x0, #64]
    adcs x<m6>, x<m6_dag246>, x<q2>
    adcs x<m7>, x<m7_dag247>, x<q3>
    stp x<m6>, x<m7>, [x0, #80]
    adc x<ext>, x<ext_dag248>, xzr
    // If U carries out of its lower band, the net change to Uhi may
    // be -1. The final signed adjustment is between -1 and 2.
    sbfx x<sign>, x<ext>, #63, #1
    adds x<q4>, x<q4_dag233>, x<ext>
    adcs x<q5>, x<q5_dag235>, x<sign>
    stp x<q4>, x<q5>, [x0, #96]
    adcs x<q6>, x<q6_dag237>, x<sign>
    adc x<q7>, x<q7_dag239>, x<sign>
    stp x<q6>, x<q7>, [x0, #112]
slothy_zone0_end:
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
