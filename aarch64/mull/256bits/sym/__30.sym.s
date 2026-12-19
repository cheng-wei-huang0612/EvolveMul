// @id: mull_256bits__30
// @tags: radix64, scalar, seeded-karatsuba, paired-stores
// @parent: mull_256bits__0
// @note: Seeded two-word products with signed differences, K0166.
// R=2^128. Let a0*b0=A+R*B and U=a1*b1+B.
// Fold A into the product of wrapped differences, correcting the two
// sign masks and their joint high word to get M=A+(a0-a1)*(b1-b0).
// Full product = A + R*(M+U+R*U). The final high addition retains
// both middle-band carry bits and the signed extension of M.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
// CFGpreprocessor v1 input=f45aabc16ce49a0fd1a99b7640c17452acd795c006c850abb5db18a1c10ae78f preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldp x<bl0>, x<bl1>, [x2, #0]
    ldp x<al0>, x<al1>, [x1, #0]
    mul x<wterm2>, x<al0>, x<bl1>
    umulh x<wterm6>, x<al1>, x<bl0>
    umulh x<wterm5>, x<al0>, x<bl1>
    mul x<wterm3>, x<al1>, x<bl0>
    adds x<wterm4>, x<wterm2>, x<wterm3>
    umulh x<wterm9>, x<al0>, x<bl0>
    mul x<wterm11>, x<al1>, x<bl1>
    mul x<wterm15>, x<al0>, x<bl0>
    adcs x<wterm7>, x<wterm5>, x<wterm6>
    adc x<wterm8>, xzr, xzr
    adds x<wterm10>, x<wterm9>, x<wterm4>
    umulh x<wterm13>, x<al1>, x<bl1>
    stp x<wterm15>, x<wterm10>, [x0, #0]
    adcs x<wterm12>, x<wterm11>, x<wterm7>
    ldp x<ah0>, x<ah1>, [x1, #16]
    ldp x<bh0>, x<bh1>, [x2, #16]
    adc x<wterm14>, x<wterm13>, x<wterm8>
    subs x<r0>, x<al0>, x<ah0>
    sbcs x<r1>, x<al1>, x<ah1>
    umulh x<wterm25>, x<ah0>, x<bh0>
    mul x<wterm26>, x<ah0>, x<bh1>
    csetm x<rneg>, cc
    subs x<sdiff0>, x<bh0>, x<bl0>
    sbcs x<sdiff1>, x<bh1>, x<bl1>
    csetm x<sneg>, cc
    adds x<wterm27>, x<wterm25>, x<wterm26>
    mul x<wterm30>, x<ah0>, x<bh0>
    umulh x<wterm28>, x<ah0>, x<bh1>
    adc x<wterm29>, xzr, x<wterm28>
    adds x<wterm31>, x<wterm30>, x<wterm12>
    umulh x<wterm35>, x<ah1>, x<bh1>
    mul x<wterm33>, x<ah1>, x<bh1>
    adcs x<wterm32>, x<wterm27>, x<wterm14>
    adcs x<wterm34>, x<wterm29>, x<wterm33>
    umulh x<wterm39>, x<ah1>, x<bh0>
    and x<wterm65>, x<sdiff0>, x<rneg>
    adc x<wterm36>, xzr, x<wterm35>
    mul x<wterm37>, x<ah1>, x<bh0>
    umulh x<wterm42>, x<r0>, x<sdiff0>
    adds x<wterm38>, x<wterm37>, x<wterm32>
    adcs x<wterm40>, x<wterm39>, x<wterm34>
    mul x<wterm43>, x<r1>, x<sdiff0>
    mul x<wterm47>, x<r0>, x<sdiff0>
    umulh x<wterm45>, x<r1>, x<sdiff0>
    adc x<wterm41>, xzr, x<wterm36>
    adds x<wterm44>, x<wterm42>, x<wterm43>
    umulh x<wterm52>, x<r1>, x<sdiff1>
    adc x<wterm46>, xzr, x<wterm45>
    adds x<wterm48>, x<wterm47>, x<wterm15>
    mul x<wterm50>, x<r1>, x<sdiff1>
    adcs x<wterm49>, x<wterm44>, x<wterm10>
    adcs x<wterm51>, x<wterm46>, x<wterm50>
    mul x<wterm54>, x<r0>, x<sdiff1>
    adc x<wterm53>, xzr, x<wterm52>
    adds x<wterm55>, x<wterm54>, x<wterm49>
    umulh x<wterm56>, x<r0>, x<sdiff1>
    and x<wterm67>, x<sdiff1>, x<rneg>
    and x<wterm60>, x<r0>, x<sneg>
    and x<wterm62>, x<r1>, x<sneg>
    adcs x<wterm57>, x<wterm56>, x<wterm51>
    and x<both>, x<rneg>, x<sneg>
    adc x<wterm58>, xzr, x<wterm53>
    subs x<wterm61>, x<wterm57>, x<wterm60>
    sbcs x<wterm63>, x<wterm58>, x<wterm62>
    csetm x<dm>, cc
    subs x<wterm66>, x<wterm61>, x<wterm65>
    sbcs x<wterm68>, x<wterm63>, x<wterm67>
    sbc x<e>, x<dm>, x<both>
    adds x<h0>, x<wterm40>, x<wterm31>
    adcs x<h1>, x<wterm41>, x<wterm38>
    adc x<ee>, x<e>, xzr
    adds x<z0>, x<wterm48>, x<wterm31>
    adcs x<z1>, x<wterm55>, x<wterm38>
    adcs x<z2>, x<h0>, x<wterm66>
    sbfx x<sign>, x<ee>, #63, #1
    stp x<z0>, x<z1>, [x0, #16]
    adcs x<z3>, x<h1>, x<wterm68>
    adcs x<z4>, x<ee>, x<wterm40>
    adc x<z5>, x<sign>, x<wterm41>
    stp x<z2>, x<z3>, [x0, #32]
    stp x<z4>, x<z5>, [x0, #48]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
