// @id: mull_256bits__28
// @tags: radix64, scalar, split-carry, paired-stores
// @parent: mull_256bits__0
// @note: Equal-degree permutation 2713, upper-half mask 385, early store mask 2.
// Each row places four 128-bit products in consecutive columns.
// Permuting products on the same diagonal leaves their weight unchanged.
// With B = 2^64 the row is at most (B-1)(B^4-1). The prior four-word
// accumulator is below B^4. Both nonnegative partial sums fit five words.
// Only the upper four words are live after a row's first carry chain.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
// CFGpreprocessor v1 input=5d6596982b429990def7c363d1693d2d9d7cb567d8fb8079dfe7ee6572ea68b6 preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldp x<b0>, x<b1>, [x2, #0]
    // Build row zero and its independent upper halves.
    ldp x<a0>, x<a1>, [x1, #0]
    ldp x<a2>, x<a3>, [x1, #16]
    ldp x<b2>, x<b3>, [x2, #16]
    mul x<part_dag20>, x<a3>, x<b0>
    mul x<lo_dag3>, x<a1>, x<b0>
    umulh x<hi_dag8>, x<a1>, x<b0>
    mul x<lo_dag7>, x<a0>, x<b2>
    umulh x<hi_dag4>, x<a0>, x<b0>
    mul x<lo>, x<a1>, x<b2>
    adds x<r1_dag5>, x<lo_dag3>, x<hi_dag4>
    adcs x<r2_dag9>, x<lo_dag7>, x<hi_dag8>
    umulh x<r4_dag13>, x<a1>, x<b2>
    umulh x<hi>, x<a0>, x<b2>
    adcs x<r3_dag12>, x<lo>, x<hi>
    adc x<r4_dag14>, x<r4_dag13>, xzr
    // Row 1. Select one half per inner column, then add its complement.
    mul x<part_dag15>, x<a0>, x<b1>
    adds x<r1>, x<r1_dag5>, x<part_dag15>
    umulh x<part_dag17>, x<a0>, x<b1>
    adcs x<r2_dag18>, x<r2_dag9>, x<part_dag17>
    adcs x<r3_dag21>, x<r3_dag12>, x<part_dag20>
    mul x<part_dag22>, x<a2>, x<b2>
    mul x<part_dag26>, x<a1>, x<b1>
    adcs x<r4_dag23>, x<r4_dag14>, x<part_dag22>
    umulh x<last_dag24>, x<a2>, x<b2>
    umulh x<part_dag30>, x<a3>, x<b0>
    adc x<r5_dag25>, x<last_dag24>, xzr
    adds x<r2_dag27>, x<r2_dag18>, x<part_dag26>
    umulh x<part_dag28>, x<a1>, x<b1>
    adcs x<r3_dag29>, x<r3_dag21>, x<part_dag28>
    adcs x<r4_dag31>, x<r4_dag23>, x<part_dag30>
    // Row 2. Select one half per inner column, then add its complement.
    mul x<part_dag33>, x<a2>, x<b0>
    mul x<part_dag35>, x<a0>, x<b3>
    adc x<r5_dag32>, x<r5_dag25>, xzr
    adds x<r2>, x<r2_dag27>, x<part_dag33>
    adcs x<r3_dag36>, x<r3_dag29>, x<part_dag35>
    mul x<part_dag37>, x<a3>, x<b1>
    mul x<r0>, x<a0>, x<b0>
    umulh x<part_dag43>, x<a2>, x<b0>
    adcs x<r4_dag38>, x<r4_dag31>, x<part_dag37>
    mul x<part_dag39>, x<a3>, x<b2>
    umulh x<part_dag45>, x<a0>, x<b3>
    umulh x<last_dag41>, x<a3>, x<b2>
    adcs x<r5_dag40>, x<r5_dag32>, x<part_dag39>
    stp x<r0>, x<r1>, [x0, #0]
    adc x<r6_dag42>, x<last_dag41>, xzr
    adds x<r3_dag44>, x<r3_dag36>, x<part_dag43>
    mul x<part_dag53>, x<a1>, x<b3>
    umulh x<part_dag47>, x<a3>, x<b1>
    mul x<part_dag63>, x<a2>, x<b3>
    umulh x<part_dag57>, x<a2>, x<b3>
    adcs x<r4_dag46>, x<r4_dag38>, x<part_dag45>
    // Row 3. Select one half per inner column, then add its complement.
    mul x<part_dag50>, x<a2>, x<b1>
    adcs x<r5_dag48>, x<r5_dag40>, x<part_dag47>
    adc x<r6_dag49>, x<r6_dag42>, xzr
    mul x<part>, x<a3>, x<b3>
    adds x<r3>, x<r3_dag44>, x<part_dag50>
    umulh x<part_dag55>, x<a1>, x<b3>
    umulh x<last>, x<a3>, x<b3>
    adcs x<r4_dag54>, x<r4_dag46>, x<part_dag53>
    umulh x<part_dag61>, x<a2>, x<b1>
    adcs x<r5_dag56>, x<r5_dag48>, x<part_dag55>
    stp x<r2>, x<r3>, [x0, #16]
    adcs x<r6_dag58>, x<r6_dag49>, x<part_dag57>
    adc x<r7_dag60>, x<last>, xzr
    adds x<r4>, x<r4_dag54>, x<part_dag61>
    adcs x<r5>, x<r5_dag56>, x<part_dag63>
    adcs x<r6>, x<r6_dag58>, x<part>
    stp x<r4>, x<r5>, [x0, #32]
    adc x<r7>, x<r7_dag60>, xzr
    stp x<r6>, x<r7>, [x0, #48]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
