// @id: mull_256bits__31
// @tags: radix64, scalar, seeded-karatsuba, paired-stores
// @parent: mull_256bits__0
// @note: Apply the two borrow corrections at the shared boundary. C00041.
// Split at R=2^128. P=A+R*B, U=a1*b1+B. The two opposed
// differences have residues r and s and borrow bits E and F.
// M=A+r*s-R*(E*s+F*r-E*F*R). Select F*r and -E*F from
// the high subtraction. Carry the signed top digit explicitly.
// The complete result is A+R*(M+U+R*U).
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
// CFGpreprocessor v1 input=632e25d5d53d1ed3a077d94183567ac23b0f7c1fe926e10222fe9756875cad3c preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldp x<bh0>, x<bh1>, [x2, #16]
    ldp x<bl0>, x<bl1>, [x2, #0]
    ldp x<al0>, x<al1>, [x1, #0]
    ldp x<ah0>, x<ah1>, [x1, #16]
    umulh x<wterm12>, x<al0>, x<bl1>
    mul x<wterm3>, x<al1>, x<bl0>
    umulh x<wterm2>, x<al0>, x<bl0>
    umulh x<wterm8>, x<al1>, x<bl1>
    mul x<wterm5>, x<al1>, x<bl1>
    adds x<wterm4>, x<wterm2>, x<wterm3>
    umulh x<wterm26>, x<ah0>, x<bh0>
    umulh x<wterm6>, x<al1>, x<bl0>
    mul x<wterm25>, x<ah0>, x<bh1>
    adcs x<wterm7>, x<wterm5>, x<wterm6>
    adc x<wterm9>, x<wterm8>, xzr
    mul x<wterm10>, x<al0>, x<bl1>
    adds x<wterm11>, x<wterm4>, x<wterm10>
    umulh x<wterm28>, x<ah0>, x<bh1>
    adcs x<wterm13>, x<wterm7>, x<wterm12>
    adc x<wterm14>, x<wterm9>, xzr
    adds x<wterm27>, x<wterm25>, x<wterm26>
    mul x<wterm30>, x<ah1>, x<bh0>
    umulh x<wterm32>, x<ah1>, x<bh0>
    adc x<wterm29>, x<wterm28>, xzr
    adds x<wterm31>, x<wterm27>, x<wterm30>
    mul x<wterm35>, x<ah0>, x<bh0>
    adcs x<wterm33>, x<wterm29>, x<wterm32>
    adc x<wterm34>, xzr, xzr
    adds x<wterm36>, x<wterm13>, x<wterm35>
    umulh x<wterm40>, x<ah1>, x<bh1>
    adcs x<wterm37>, x<wterm14>, x<wterm31>
    mul x<wterm38>, x<ah1>, x<bh1>
    adcs x<wterm39>, x<wterm38>, x<wterm33>
    adc x<wterm41>, x<wterm40>, x<wterm34>
    subs x<r0>, x<ah0>, x<al0>
    sbcs x<r1>, x<ah1>, x<al1>
    csetm x<rneg>, cc
    subs x<sdiff0>, x<bl0>, x<bh0>
    sbcs x<sdiff1>, x<bl1>, x<bh1>
    mul x<wterm15>, x<al0>, x<bl0>
    csel x<both>, xzr, x<rneg>, cs
    csel x<fc0>, xzr, x<r0>, cs
    and x<ec0>, x<rneg>, x<sdiff0>
    csel x<fc1>, xzr, x<r1>, cs
    and x<ec1>, x<rneg>, x<sdiff1>
    adds x<mask0>, x<fc0>, x<ec0>
    adcs x<mask1>, x<fc1>, x<ec1>
    mul x<wterm42>, x<r0>, x<sdiff1>
    umulh x<wterm44>, x<r0>, x<sdiff1>
    stp x<wterm15>, x<wterm11>, [x0, #0]
    adc x<maskext>, x<both>, xzr
    adds x<wterm43>, x<wterm11>, x<wterm42>
    adc x<wterm45>, xzr, x<wterm44>
    mul x<wterm46>, x<r1>, x<sdiff0>
    adds x<wterm47>, x<wterm43>, x<wterm46>
    umulh x<wterm48>, x<r1>, x<sdiff0>
    adcs x<wterm49>, x<wterm45>, x<wterm48>
    mul x<wterm51>, x<r0>, x<sdiff0>
    umulh x<wterm53>, x<r0>, x<sdiff0>
    mul x<wterm55>, x<r1>, x<sdiff1>
    umulh x<wterm57>, x<r1>, x<sdiff1>
    adc x<wterm50>, xzr, xzr
    adds x<wterm52>, x<wterm51>, x<wterm15>
    adcs x<wterm54>, x<wterm53>, x<wterm47>
    adcs x<wterm56>, x<wterm55>, x<wterm49>
    adc x<wterm58>, x<wterm57>, x<wterm50>
    subs x<adjust0>, x<wterm39>, x<mask0>
    sbcs x<adjust1>, x<wterm41>, x<mask1>
    sbc x<adjustext>, xzr, x<maskext>
    adds x<middle0>, x<wterm56>, x<adjust0>
    adcs x<middle1>, x<wterm58>, x<adjust1>
    adc x<middleext>, x<adjustext>, xzr
    adds x<z0>, x<wterm52>, x<wterm36>
    adcs x<z1>, x<wterm54>, x<wterm37>
    adcs x<z2>, x<middle0>, x<wterm36>
    adcs x<z3>, x<middle1>, x<wterm37>
    sbfx x<sign>, x<middleext>, #63, #1
    adcs x<z4>, x<middleext>, x<wterm39>
    stp x<z0>, x<z1>, [x0, #16]
    adc x<z5>, x<sign>, x<wterm41>
    stp x<z2>, x<z3>, [x0, #32]
    stp x<z4>, x<z5>, [x0, #48]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
