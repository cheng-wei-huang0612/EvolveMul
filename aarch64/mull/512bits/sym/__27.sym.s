// @id: mull_512bits__27
// @tags: radix64, scalar, split-carry, karatsuba, wrapped-difference
// @parent:
// @note: Seeded product trees chosen by unweighted word depth with diagonal plans 4, 7, 6.

// Input buffers x1 and x2 hold eight limbs. Output x0 holds sixteen limbs.
// Buffers are disjoint, little-endian, 8-byte aligned. Only ABI saves use stack.
// For R=2^256, write a=a0+R*a1 and b=b0+R*b1.
// Delta=(a0-a1)*(b1-b0) is strictly between -R^2 and R^2.
// The sign word follows both conditional corrections and the product of the borrows.
// P+Q+Delta=a0*b1+a1*b0 lies in [0,2R^2). The full product fits below R^4.
// Write P=A+R*B and U=Q+B. Then ab=A+R*(Delta+A+U+R*U).
// T=r*s+A and U=a1*b1+B each fit eight words. Their maxima are
// (R-1)^2+R-1=R^2-R and (R-1)^2+R-2=R^2-R-1.
// D=E*s+F*r-R*E*F has high word carry-E*F in {-1,0}.
// Subtract D from the upper half of T and extend its borrow once.
// The last carry joins the sign-extended correction in the upper band.
// A tree digit means a complete two-word product at that degree.
// The seed s denotes A in M and B in Q. A plus sign joins adjacent nodes.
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
// CFGpreprocessor v1 input=06754fa1afab5cb486ab37b4d97ff4e1e21d5b36ec1641e07b3e6afa331bbe8d preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    // R=2^256. Form r=a0-a1+E R and s=b1-b0+F R in [0,R).
    ldp x<al0>, x<al1>, [x1, #0]
    ldp x<bl2>, x<bl3>, [x2, #16]
    ldp x<bh0_dag10>, x<bh1_dag10>, [x2, #32]
    ldp x<bl0>, x<bl1>, [x2, #0]
    ldp x<al2>, x<al3>, [x1, #16]
    ldp x<ah0_dag1>, x<ah1_dag1>, [x1, #32]
    ldp x<bh2_dag14>, x<bh3_dag14>, [x2, #48]
    umulh x<pt1>, x<al2>, x<bl0>
    ldp x<ah2_dag5>, x<ah3_dag5>, [x1, #48]
    umulh x<pt13>, x<al2>, x<bl1>
    umulh x<pt9>, x<al1>, x<bl0>
    mul x<pt8>, x<al2>, x<bl0>
    mul x<pt4>, x<al1>, x<bl3>
    subs x<r0>, x<al0>, x<ah0_dag1>
    sbcs x<r1>, x<al1>, x<ah1_dag1>
    sbcs x<r2>, x<al2>, x<ah2_dag5>
    sbcs x<r3>, x<al3>, x<ah3_dag5>
    csetm x<negE>, cc
    subs x<s0>, x<bh0_dag10>, x<bl0>
    // P=A+R*B. Store A and retain both pieces for the seeded trees.
    // P bounded tree 53+42++531++342++31+++642++0+++, permutation 1327, reverse 1.
    mul x<pt0>, x<al1>, x<bl2>
    sbcs x<s1>, x<bh1_dag10>, x<bl1>
    umulh x<pt3>, x<al1>, x<bl2>
    sbcs x<s2>, x<bh2_dag14>, x<bl2>
    sbcs x<s3>, x<bh3_dag14>, x<bl3>
    csetm x<negF>, cc
    adds x<pt2>, x<pt0>, x<pt1>
    adcs x<pt5>, x<pt3>, x<pt4>
    umulh x<pt6>, x<al1>, x<bl3>
    adc x<pt7>, xzr, x<pt6>
    adds x<pt10>, x<pt8>, x<pt9>
    mul x<pt11>, x<al2>, x<bl1>
    adcs x<pt12>, x<pt2>, x<pt11>
    mul x<pt17>, x<al1>, x<bl0>
    adcs x<pt14>, x<pt5>, x<pt13>
    mul x<pt16>, x<al0>, x<bl1>
    adc x<pt15>, x<pt7>, xzr
    adds x<pt18>, x<pt16>, x<pt17>
    umulh x<pt19>, x<al0>, x<bl1>
    adcs x<pt20>, x<pt19>, x<pt10>
    umulh x<pt27>, x<al2>, x<bl3>
    mul x<pt21>, x<al0>, x<bl3>
    adcs x<pt22>, x<pt21>, x<pt12>
    umulh x<pt23>, x<al0>, x<bl3>
    adcs x<pt24>, x<pt23>, x<pt14>
    mul x<pt25>, x<al2>, x<bl3>
    adcs x<pt26>, x<pt25>, x<pt15>
    adc x<pt28>, x<pt27>, xzr
    umulh x<pt29>, x<al0>, x<bl0>
    adds x<p1>, x<pt18>, x<pt29>
    mul x<pt31>, x<al1>, x<bl1>
    umulh x<pt33>, x<al1>, x<bl1>
    adcs x<pt32>, x<pt20>, x<pt31>
    mul x<pt35>, x<al3>, x<bl1>
    adcs x<pt34>, x<pt22>, x<pt33>
    umulh x<pt37>, x<al3>, x<bl1>
    mul x<pt39>, x<al3>, x<bl3>
    adcs x<pt36>, x<pt24>, x<pt35>
    adcs x<pt38>, x<pt26>, x<pt37>
    mul x<pt43>, x<al3>, x<bl0>
    adcs x<pt40>, x<pt28>, x<pt39>
    umulh x<pt41>, x<al3>, x<bl3>
    umulh x<pt44>, x<al0>, x<bl2>
    adc x<pt42>, xzr, x<pt41>
    adds x<pt45>, x<pt43>, x<pt44>
    umulh x<pt46>, x<al3>, x<bl0>
    mul x<pt47>, x<al2>, x<bl2>
    adcs x<pt48>, x<pt46>, x<pt47>
    umulh x<pt50>, x<al2>, x<bl2>
    mul x<pt49>, x<al3>, x<bl2>
    adcs x<pt51>, x<pt49>, x<pt50>
    umulh x<pt52>, x<al3>, x<bl2>
    mul x<pt54>, x<al0>, x<bl2>
    adc x<pt53>, x<pt52>, xzr
    mul x<mt13>, x<r0>, x<s2>
    adds x<p2>, x<pt54>, x<pt32>
    umulh x<mt1>, x<r1>, x<s1>
    adcs x<p3>, x<pt45>, x<pt34>
    adcs x<p4>, x<pt48>, x<pt36>
    // M=A+r*s-R*(E*s+F*r)+R^2*E*F=A+Delta.
    // M bounded tree s31++5+42+3342++++531++++642+0+++, permutation 2710, reverse 1.
    mul x<mt0>, x<r2>, x<s1>
    umulh x<mt3>, x<r2>, x<s1>
    adcs x<p5>, x<pt51>, x<pt38>
    adcs x<p6>, x<pt53>, x<pt40>
    adc x<p7>, xzr, x<pt42>
    adds x<mt2>, x<mt0>, x<mt1>
    mul x<mt8>, x<r3>, x<s0>
    mul x<mt4>, x<r3>, x<s1>
    adcs x<mt5>, x<mt3>, x<mt4>
    umulh x<mt10>, x<r3>, x<s0>
    umulh x<mt6>, x<r3>, x<s1>
    adc x<mt7>, xzr, x<mt6>
    adds x<mt9>, x<mt8>, x<mt2>
    adcs x<mt11>, x<mt10>, x<mt5>
    adc x<mt12>, xzr, x<mt7>
    mul x<mt14>, x<r1>, x<s1>
    adds x<mt15>, x<mt13>, x<mt14>
    umulh x<mt16>, x<r0>, x<s2>
    adcs x<mt17>, x<mt16>, x<mt9>
    mul x<mt18>, x<r1>, x<s3>
    umulh x<mt20>, x<r1>, x<s3>
    adcs x<mt19>, x<mt18>, x<mt11>
    umulh x<mt23>, x<r0>, x<s1>
    adcs x<mt21>, x<mt20>, x<mt12>
    adc x<mt22>, xzr, xzr
    adds x<mt24>, x<mt15>, x<mt23>
    mul x<mt25>, x<r1>, x<s2>
    adcs x<mt26>, x<mt17>, x<mt25>
    umulh x<mt27>, x<r1>, x<s2>
    adcs x<mt28>, x<mt19>, x<mt27>
    mul x<mt29>, x<r3>, x<s2>
    adcs x<mt30>, x<mt21>, x<mt29>
    umulh x<mt31>, x<r3>, x<s2>
    adc x<mt32>, x<mt22>, x<mt31>
    mul x<mt33>, x<r1>, x<s0>
    adds x<mt34>, x<p1>, x<mt33>
    mul x<p0>, x<al0>, x<bl0>
    umulh x<mt35>, x<r1>, x<s0>
    adcs x<mt36>, x<p2>, x<mt35>
    and x<maskR1>, x<r1>, x<negF>
    stp x<p2>, x<p3>, [x0, #16]
    mul x<mt37>, x<r0>, x<s3>
    adcs x<mt38>, x<p3>, x<mt37>
    umulh x<mt39>, x<r0>, x<s3>
    stp x<p0>, x<p1>, [x0, #0]
    adc x<mt40>, xzr, x<mt39>
    mul x<mt41>, x<r0>, x<s1>
    adds x<mt42>, x<mt34>, x<mt41>
    mul x<mt55>, x<r2>, x<s0>
    adcs x<mt43>, x<mt36>, x<mt24>
    adcs x<mt44>, x<mt38>, x<mt26>
    mul x<mt46>, x<r2>, x<s3>
    adcs x<mt45>, x<mt40>, x<mt28>
    umulh x<mt48>, x<r2>, x<s3>
    adcs x<mt47>, x<mt46>, x<mt30>
    mul x<mt51>, x<r0>, x<s0>
    and x<maskR0>, x<r0>, x<negF>
    umulh x<mt53>, x<r0>, x<s0>
    and x<maskS1>, x<s1>, x<negE>
    adcs x<mt49>, x<mt48>, x<mt32>
    adc x<mt50>, xzr, xzr
    adds x<m0_dag134>, x<p0>, x<mt51>
    and x<maskS3>, x<s3>, x<negE>
    adcs x<m1_dag136>, x<mt42>, x<mt53>
    adcs x<m2_dag138>, x<mt43>, x<mt55>
    mul x<mt63>, x<r3>, x<s3>
    umulh x<mt57>, x<r2>, x<s0>
    adcs x<m3_dag140>, x<mt44>, x<mt57>
    mul x<mt59>, x<r2>, x<s2>
    adcs x<m4_dag142>, x<mt45>, x<mt59>
    umulh x<mt65>, x<r3>, x<s3>
    and x<maskS0>, x<s0>, x<negE>
    umulh x<mt61>, x<r2>, x<s2>
    adcs x<m5_dag144>, x<mt47>, x<mt61>
    adcs x<m6_dag146>, x<mt49>, x<mt63>
    adc x<m7_dag148>, x<mt50>, x<mt65>
    adds x<diff0>, x<maskS0>, x<maskR0>
    and x<both>, x<negE>, x<negF>
    and x<maskR3>, x<r3>, x<negF>
    and x<maskR2>, x<r2>, x<negF>
    and x<maskS2>, x<s2>, x<negE>
    adcs x<diff1>, x<maskS1>, x<maskR1>
    adcs x<diff2>, x<maskS2>, x<maskR2>
    adcs x<diff3>, x<maskS3>, x<maskR3>
    adc x<diff4>, x<both>, xzr
    ldp x<bh0>, x<bh1>, [x2, #32]
    // Compute U=Q+B.
    ldp x<ah0>, x<ah1>, [x1, #32]
    subs x<m4_dag163>, x<m4_dag142>, x<diff0>
    sbcs x<m5_dag164>, x<m5_dag144>, x<diff1>
    sbcs x<m6_dag165>, x<m6_dag146>, x<diff2>
    // Q bounded tree s4+5231++++42+0++531+++63342+++++, permutation 2157, reverse 0.
    mul x<qt0>, x<ah1>, x<bh1>
    ldp x<bh2>, x<bh3>, [x2, #48]
    umulh x<qt1>, x<ah0>, x<bh1>
    umulh x<qt3>, x<ah1>, x<bh1>
    mul x<qt4>, x<ah0>, x<bh3>
    mul x<qt8>, x<ah0>, x<bh1>
    sbcs x<m7_dag166>, x<m7_dag148>, x<diff3>
    sbc x<ext_dag167>, xzr, x<diff4>
    adds x<qt2>, x<qt0>, x<qt1>
    adcs x<qt5>, x<qt3>, x<qt4>
    umulh x<qt6>, x<ah0>, x<bh3>
    adc x<qt7>, xzr, x<qt6>
    adds x<qt9>, x<p5>, x<qt8>
    ldp x<ah2>, x<ah3>, [x1, #48]
    adcs x<qt10>, x<p6>, x<qt2>
    adcs x<qt11>, x<p7>, x<qt5>
    mul x<qt12>, x<ah2>, x<bh2>
    adcs x<qt13>, x<qt12>, x<qt7>
    umulh x<qt14>, x<ah2>, x<bh2>
    mul x<qt15>, x<ah2>, x<bh3>
    adcs x<qt16>, x<qt14>, x<qt15>
    umulh x<qt17>, x<ah2>, x<bh3>
    mul x<qt19>, x<ah0>, x<bh0>
    adc x<qt18>, xzr, x<qt17>
    adds x<q0>, x<p4>, x<qt19>
    umulh x<qt21>, x<ah0>, x<bh0>
    adcs x<qt22>, x<qt9>, x<qt21>
    mul x<qt23>, x<ah0>, x<bh2>
    adcs x<qt24>, x<qt10>, x<qt23>
    umulh x<qt25>, x<ah0>, x<bh2>
    mul x<qt27>, x<ah3>, x<bh1>
    adcs x<qt26>, x<qt11>, x<qt25>
    umulh x<qt29>, x<ah3>, x<bh1>
    adcs x<qt28>, x<qt13>, x<qt27>
    adcs x<qt30>, x<qt16>, x<qt29>
    mul x<qt32>, x<ah1>, x<bh0>
    adc x<qt31>, x<qt18>, xzr
    adds x<q1>, x<qt22>, x<qt32>
    umulh x<qt34>, x<ah1>, x<bh0>
    mul x<qt36>, x<ah2>, x<bh1>
    adcs x<qt35>, x<qt24>, x<qt34>
    umulh x<qt38>, x<ah2>, x<bh1>
    adcs x<qt37>, x<qt26>, x<qt36>
    mul x<qt40>, x<ah3>, x<bh2>
    umulh x<qt42>, x<ah3>, x<bh2>
    adcs x<qt39>, x<qt28>, x<qt38>
    adcs x<qt41>, x<qt30>, x<qt40>
    adcs x<qt43>, x<qt31>, x<qt42>
    mul x<qt45>, x<ah1>, x<bh2>
    umulh x<qt46>, x<ah2>, x<bh0>
    adc x<qt44>, xzr, xzr
    adds x<qt47>, x<qt45>, x<qt46>
    umulh x<qt48>, x<ah1>, x<bh2>
    mul x<qt49>, x<ah1>, x<bh3>
    umulh x<qt51>, x<ah1>, x<bh3>
    adcs x<qt50>, x<qt48>, x<qt49>
    mul x<qt53>, x<ah3>, x<bh0>
    adc x<qt52>, xzr, x<qt51>
    mul x<qt58>, x<ah2>, x<bh0>
    umulh x<qt55>, x<ah3>, x<bh0>
    adds x<qt54>, x<qt53>, x<qt47>
    mul x<qt63>, x<ah3>, x<bh3>
    umulh x<qt65>, x<ah3>, x<bh3>
    adcs x<qt56>, x<qt55>, x<qt50>
    adc x<qt57>, xzr, x<qt52>
    adds x<q2>, x<qt35>, x<qt58>
    adcs x<q3>, x<qt37>, x<qt54>
    adcs x<q4_dag233>, x<qt39>, x<qt56>
    adcs x<q5_dag234>, x<qt41>, x<qt57>
    adcs x<q6_dag236>, x<qt43>, x<qt63>
    adc x<q7_dag238>, x<qt44>, x<qt65>
    adds x<joined4>, x<m4_dag163>, x<q0>
    adcs x<joined5>, x<m5_dag164>, x<q1>
    adcs x<joined6>, x<m6_dag165>, x<q2>
    adcs x<joined7>, x<m7_dag166>, x<q3>
    adc x<ext>, x<ext_dag167>, xzr
    adds x<m0>, x<m0_dag134>, x<q0>
    adcs x<m1>, x<m1_dag136>, x<q1>
    adcs x<m2>, x<m2_dag138>, x<q2>
    adcs x<m3>, x<m3_dag140>, x<q3>
    adcs x<m4>, x<joined4>, x<q4_dag233>
    sbfx x<sign>, x<ext>, #63, #1
    adcs x<m5>, x<joined5>, x<q5_dag234>
    adcs x<m6>, x<joined6>, x<q6_dag236>
    adcs x<m7>, x<joined7>, x<q7_dag238>
    adcs x<q4>, x<q4_dag233>, x<ext>
    adcs x<q5>, x<q5_dag234>, x<sign>
    stp x<m4>, x<m5>, [x0, #64]
    stp x<m6>, x<m7>, [x0, #80]
    adcs x<q6>, x<q6_dag236>, x<sign>
    adc x<q7>, x<q7_dag238>, x<sign>
    stp x<q4>, x<q5>, [x0, #96]
    stp x<m0>, x<m1>, [x0, #32]
    stp x<q6>, x<q7>, [x0, #112]
    stp x<m2>, x<m3>, [x0, #48]
slothy_zone0_end:
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
