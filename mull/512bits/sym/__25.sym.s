// @id: mull_512bits__25
// @tags: radix64, scalar, split-carry, karatsuba, wrapped-difference
// @parent:
// @note: Combine both masked terms in parallel with the signed tree.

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
// CFGpreprocessor v1 input=6e2db77def4ab8f6078c8fb7efbc41c5dd0af50eb0d58e664b35617d1f1c5da7 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    // R=2^256. Form r=a0-a1+E R and s=b1-b0+F R in [0,R).
    ldp x<al0>, x<al1>, [x1, #0]
    ldp x<ah0_dag1>, x<ah1_dag1>, [x1, #32]
    ldp x<bl0>, x<bl1>, [x2, #0]
    ldp x<ah2_dag5>, x<ah3_dag5>, [x1, #48]
    subs x<r0>, x<al0>, x<ah0_dag1>
    ldp x<al2>, x<al3>, [x1, #16]
    ldp x<bh0_dag10>, x<bh1_dag10>, [x2, #32]
    ldp x<bh2_dag14>, x<bh3_dag14>, [x2, #48]
    ldp x<bl2>, x<bl3>, [x2, #16]
    sbcs x<r1>, x<al1>, x<ah1_dag1>
    sbcs x<r2>, x<al2>, x<ah2_dag5>
    mul x<pt1>, x<al0>, x<bl3>
    umulh x<pt4>, x<al0>, x<bl3>
    umulh x<pt8>, x<al0>, x<bl1>
    // P=A+R*B. Store A and retain both pieces for the seeded trees.
    // P bounded tree 53+42++53+1+42+33+1+++6420+++++, permutation 1174, reverse 1.
    mul x<pt0>, x<al1>, x<bl2>
    umulh x<pt3>, x<al1>, x<bl2>
    mul x<pt7>, x<al1>, x<bl1>
    umulh x<pt10>, x<al1>, x<bl1>
    sbcs x<r3>, x<al3>, x<ah3_dag5>
    csetm x<negE>, cc
    subs x<s0>, x<bh0_dag10>, x<bl0>
    sbcs x<s1>, x<bh1_dag10>, x<bl1>
    sbcs x<s2>, x<bh2_dag14>, x<bl2>
    sbcs x<s3>, x<bh3_dag14>, x<bl3>
    csetm x<negF>, cc
    adds x<pt2>, x<pt0>, x<pt1>
    adcs x<pt5>, x<pt3>, x<pt4>
    adc x<pt6>, xzr, xzr
    adds x<pt9>, x<pt7>, x<pt8>
    adcs x<pt11>, x<pt10>, x<pt2>
    mul x<pt12>, x<al1>, x<bl3>
    umulh x<pt14>, x<al1>, x<bl3>
    adcs x<pt13>, x<pt12>, x<pt5>
    mul x<pt16>, x<al1>, x<bl0>
    mul x<pt17>, x<al0>, x<bl1>
    adc x<pt15>, x<pt14>, x<pt6>
    adds x<pt18>, x<pt16>, x<pt17>
    umulh x<pt19>, x<al1>, x<bl0>
    umulh x<pt27>, x<al2>, x<bl3>
    adcs x<pt20>, x<pt19>, x<pt9>
    umulh x<pt29>, x<al0>, x<bl0>
    mul x<pt21>, x<al3>, x<bl0>
    adcs x<pt22>, x<pt21>, x<pt11>
    umulh x<pt23>, x<al3>, x<bl0>
    adcs x<pt24>, x<pt23>, x<pt13>
    mul x<pt25>, x<al2>, x<bl3>
    adcs x<pt26>, x<pt25>, x<pt15>
    umulh x<pt33>, x<al2>, x<bl0>
    adc x<pt28>, x<pt27>, xzr
    adds x<p1>, x<pt18>, x<pt29>
    mul x<pt31>, x<al2>, x<bl0>
    adcs x<pt32>, x<pt20>, x<pt31>
    mul x<pt35>, x<al3>, x<bl1>
    adcs x<pt34>, x<pt22>, x<pt33>
    umulh x<pt37>, x<al3>, x<bl1>
    adcs x<pt36>, x<pt24>, x<pt35>
    mul x<pt39>, x<al3>, x<bl3>
    adcs x<pt38>, x<pt26>, x<pt37>
    umulh x<pt41>, x<al3>, x<bl3>
    mul x<pt43>, x<al2>, x<bl1>
    adcs x<pt40>, x<pt28>, x<pt39>
    umulh x<pt44>, x<al0>, x<bl2>
    adc x<pt42>, xzr, x<pt41>
    adds x<pt45>, x<pt43>, x<pt44>
    umulh x<pt46>, x<al2>, x<bl1>
    mul x<pt47>, x<al2>, x<bl2>
    adcs x<pt48>, x<pt46>, x<pt47>
    umulh x<pt50>, x<al2>, x<bl2>
    mul x<pt49>, x<al3>, x<bl2>
    adcs x<pt51>, x<pt49>, x<pt50>
    umulh x<pt52>, x<al3>, x<bl2>
    adc x<pt53>, x<pt52>, xzr
    mul x<pt54>, x<al0>, x<bl2>
    // M=A+r*s-R*(E*s+F*r)+R^2*E*F=A+Delta.
    // M bounded tree s4+3+42++5231++++6342+++0++531+++, permutation 2832, reverse 0.
    mul x<mt0>, x<r2>, x<s1>
    adds x<p2>, x<pt54>, x<pt32>
    adcs x<p3>, x<pt45>, x<pt34>
    adcs x<p4>, x<pt48>, x<pt36>
    adcs x<p5>, x<pt51>, x<pt38>
    umulh x<mt3>, x<r2>, x<s1>
    adcs x<p6>, x<pt53>, x<pt40>
    adc x<p7>, xzr, x<pt42>
    adds x<mt1>, x<p3>, x<mt0>
    mul x<mt2>, x<r1>, x<s3>
    adcs x<mt4>, x<mt2>, x<mt3>
    umulh x<mt5>, x<r1>, x<s3>
    adc x<mt6>, x<mt5>, xzr
    umulh x<mt9>, x<r2>, x<s0>
    mul x<mt7>, x<r2>, x<s0>
    mul x<mt11>, x<r3>, x<s1>
    adds x<mt8>, x<p2>, x<mt7>
    adcs x<mt10>, x<mt1>, x<mt9>
    adcs x<mt12>, x<mt4>, x<mt11>
    stp x<p2>, x<p3>, [x0, #16]
    mul x<mt20>, x<r0>, x<s3>
    mul x<mt16>, x<r1>, x<s1>
    mul x<p0>, x<al0>, x<bl0>
    umulh x<mt22>, x<r0>, x<s3>
    umulh x<mt17>, x<r1>, x<s0>
    umulh x<mt13>, x<r3>, x<s1>
    adcs x<mt14>, x<mt6>, x<mt13>
    adc x<mt15>, xzr, xzr
    adds x<mt18>, x<mt16>, x<mt17>
    umulh x<mt19>, x<r1>, x<s1>
    adcs x<mt21>, x<mt19>, x<mt20>
    mul x<mt24>, x<r1>, x<s0>
    adc x<mt23>, xzr, x<mt22>
    adds x<mt25>, x<p1>, x<mt24>
    adcs x<mt26>, x<mt8>, x<mt18>
    umulh x<mt31>, x<r2>, x<s3>
    adcs x<mt27>, x<mt10>, x<mt21>
    adcs x<mt28>, x<mt12>, x<mt23>
    mul x<mt29>, x<r2>, x<s3>
    mul x<mt37>, x<r2>, x<s2>
    adcs x<mt30>, x<mt14>, x<mt29>
    umulh x<mt34>, x<r0>, x<s2>
    adc x<mt32>, x<mt15>, x<mt31>
    mul x<mt33>, x<r1>, x<s2>
    stp x<p0>, x<p1>, [x0, #0]
    adds x<mt35>, x<mt33>, x<mt34>
    umulh x<mt36>, x<r1>, x<s2>
    adcs x<mt38>, x<mt36>, x<mt37>
    umulh x<mt39>, x<r2>, x<s2>
    mul x<mt41>, x<r0>, x<s0>
    adc x<mt40>, xzr, x<mt39>
    adds x<m0_dag124>, x<p0>, x<mt41>
    umulh x<mt43>, x<r0>, x<s0>
    adcs x<mt44>, x<mt25>, x<mt43>
    mul x<mt45>, x<r0>, x<s2>
    adcs x<mt46>, x<mt26>, x<mt45>
    adcs x<mt47>, x<mt27>, x<mt35>
    adcs x<mt48>, x<mt28>, x<mt38>
    mul x<mt50>, x<r3>, x<s3>
    adcs x<mt49>, x<mt30>, x<mt40>
    adcs x<mt51>, x<mt32>, x<mt50>
    umulh x<mt52>, x<r3>, x<s3>
    mul x<mt54>, x<r0>, x<s1>
    umulh x<mt56>, x<r0>, x<s1>
    and x<maskR2>, x<r2>, x<negF>
    adc x<mt53>, xzr, x<mt52>
    adds x<m1_dag137>, x<mt44>, x<mt54>
    and x<maskR1>, x<r1>, x<negF>
    and x<maskS3>, x<s3>, x<negE>
    umulh x<mt60>, x<r3>, x<s0>
    adcs x<m2_dag139>, x<mt46>, x<mt56>
    mul x<mt58>, x<r3>, x<s0>
    adcs x<m3_dag141>, x<mt47>, x<mt58>
    and x<maskS2>, x<s2>, x<negE>
    adcs x<m4_dag143>, x<mt48>, x<mt60>
    mul x<mt62>, x<r3>, x<s2>
    and x<maskS0>, x<s0>, x<negE>
    umulh x<mt64>, x<r3>, x<s2>
    adcs x<m5_dag145>, x<mt49>, x<mt62>
    and x<maskR0>, x<r0>, x<negF>
    ldp x<bh0>, x<bh1>, [x2, #32]
    adcs x<m6_dag147>, x<mt51>, x<mt64>
    adc x<m7_dag148>, x<mt53>, xzr
    adds x<diff0>, x<maskS0>, x<maskR0>
    and x<maskS1>, x<s1>, x<negE>
    adcs x<diff1>, x<maskS1>, x<maskR1>
    ldp x<ah2>, x<ah3>, [x1, #48]
    adcs x<diff2>, x<maskS2>, x<maskR2>
    and x<maskR3>, x<r3>, x<negF>
    and x<both>, x<negE>, x<negF>
    adcs x<diff3>, x<maskS3>, x<maskR3>
    adc x<diff4>, x<both>, xzr
    // Compute U=Q+B.
    ldp x<ah0>, x<ah1>, [x1, #32]
    subs x<m4_dag163>, x<m4_dag143>, x<diff0>
    sbcs x<m5_dag164>, x<m5_dag145>, x<diff1>
    sbcs x<m6_dag165>, x<m6_dag147>, x<diff2>
    ldp x<bh2>, x<bh3>, [x2, #48]
    umulh x<qt14>, x<ah0>, x<bh1>
    umulh x<qt1>, x<ah0>, x<bh2>
    sbcs x<m7_dag166>, x<m7_dag148>, x<diff3>
    // Q bounded tree s4+32++31++53+1++6420++++53+42+++, permutation 2315, reverse 0.
    mul x<qt0>, x<ah3>, x<bh0>
    sbc x<ext_dag167>, xzr, x<diff4>
    umulh x<qt3>, x<ah3>, x<bh0>
    adds x<qt2>, x<qt0>, x<qt1>
    adc x<qt4>, x<qt3>, xzr
    mul x<qt5>, x<ah0>, x<bh2>
    adds x<qt6>, x<p6>, x<qt5>
    mul x<qt8>, x<ah3>, x<bh1>
    adcs x<qt7>, x<p7>, x<qt2>
    umulh x<qt10>, x<ah3>, x<bh1>
    adcs x<qt9>, x<qt8>, x<qt4>
    mul x<qt12>, x<ah0>, x<bh1>
    adc x<qt11>, x<qt10>, xzr
    adds x<qt13>, x<p5>, x<qt12>
    adcs x<qt15>, x<qt6>, x<qt14>
    mul x<qt16>, x<ah2>, x<bh1>
    adcs x<qt17>, x<qt7>, x<qt16>
    umulh x<qt18>, x<ah2>, x<bh1>
    adcs x<qt19>, x<qt9>, x<qt18>
    adc x<qt20>, x<qt11>, xzr
    mul x<qt21>, x<ah1>, x<bh0>
    umulh x<qt23>, x<ah1>, x<bh0>
    adds x<qt22>, x<qt13>, x<qt21>
    mul x<qt25>, x<ah1>, x<bh2>
    adcs x<qt24>, x<qt15>, x<qt23>
    umulh x<qt27>, x<ah1>, x<bh2>
    adcs x<qt26>, x<qt17>, x<qt25>
    adcs x<qt28>, x<qt19>, x<qt27>
    mul x<qt29>, x<ah2>, x<bh3>
    umulh x<qt31>, x<ah2>, x<bh3>
    adcs x<qt30>, x<qt20>, x<qt29>
    adc x<qt32>, xzr, x<qt31>
    mul x<qt33>, x<ah0>, x<bh0>
    adds x<q0>, x<p4>, x<qt33>
    umulh x<qt35>, x<ah0>, x<bh0>
    adcs x<q1>, x<qt22>, x<qt35>
    mul x<qt37>, x<ah1>, x<bh1>
    umulh x<qt39>, x<ah1>, x<bh1>
    adcs x<qt38>, x<qt24>, x<qt37>
    adcs x<qt40>, x<qt26>, x<qt39>
    mul x<qt41>, x<ah1>, x<bh3>
    umulh x<qt43>, x<ah1>, x<bh3>
    adcs x<qt42>, x<qt28>, x<qt41>
    mul x<qt45>, x<ah3>, x<bh3>
    adcs x<qt44>, x<qt30>, x<qt43>
    umulh x<qt50>, x<ah2>, x<bh0>
    umulh x<qt47>, x<ah3>, x<bh3>
    adcs x<qt46>, x<qt32>, x<qt45>
    mul x<qt49>, x<ah0>, x<bh3>
    adc x<qt48>, xzr, x<qt47>
    adds x<qt51>, x<qt49>, x<qt50>
    mul x<qt53>, x<ah2>, x<bh2>
    umulh x<qt52>, x<ah0>, x<bh3>
    umulh x<qt56>, x<ah2>, x<bh2>
    adcs x<qt54>, x<qt52>, x<qt53>
    mul x<qt60>, x<ah2>, x<bh0>
    umulh x<qt58>, x<ah3>, x<bh2>
    mul x<qt55>, x<ah3>, x<bh2>
    adcs x<qt57>, x<qt55>, x<qt56>
    adc x<qt59>, x<qt58>, xzr
    adds x<q2>, x<qt38>, x<qt60>
    adcs x<q3>, x<qt40>, x<qt51>
    adcs x<q4_dag235>, x<qt42>, x<qt54>
    adcs x<q5_dag236>, x<qt44>, x<qt57>
    adcs x<q6_dag237>, x<qt46>, x<qt59>
    adc x<q7_dag238>, x<qt48>, xzr
    adds x<joined4>, x<m4_dag163>, x<q0>
    adcs x<joined5>, x<m5_dag164>, x<q1>
    adcs x<joined6>, x<m6_dag165>, x<q2>
    adcs x<joined7>, x<m7_dag166>, x<q3>
    adc x<ext>, x<ext_dag167>, xzr
    adds x<m0>, x<m0_dag124>, x<q0>
    adcs x<m1>, x<m1_dag137>, x<q1>
    adcs x<m2>, x<m2_dag139>, x<q2>
    adcs x<m3>, x<m3_dag141>, x<q3>
    adcs x<m4>, x<joined4>, x<q4_dag235>
    adcs x<m5>, x<joined5>, x<q5_dag236>
    adcs x<m6>, x<joined6>, x<q6_dag237>
    adcs x<m7>, x<joined7>, x<q7_dag238>
    sbfx x<sign>, x<ext>, #63, #1
    adcs x<q4>, x<q4_dag235>, x<ext>
    adcs x<q5>, x<q5_dag236>, x<sign>
    stp x<m6>, x<m7>, [x0, #80]
    stp x<m0>, x<m1>, [x0, #32]
    stp x<m4>, x<m5>, [x0, #64]
    adcs x<q6>, x<q6_dag237>, x<sign>
    adc x<q7>, x<q7_dag238>, x<sign>
    stp x<q4>, x<q5>, [x0, #96]
    stp x<m2>, x<m3>, [x0, #48]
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
