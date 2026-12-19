// @id: mull_256bits__29
// @tags: radix64, scalar, split-carry, paired-stores
// @parent: mull_256bits__0
// @note: Use adjacent complete product bands with bounded carries.
// Combine full 128-bit terms only where their radix-64 intervals overlap.
// Adjacent intervals concatenate without arithmetic. Internal node bounds
// are exact at all-one inputs. A final ADC may drop its carry only when
// the bound on the two complete subtrees fits through that word.
// Plan 8529, permutation 2549, reversed children 0.
// Leaves are degrees. Interior entries are (left, right, first sum, count).
// ((((5, 3, 5, 0), 1, 3, 0), ((4, 2, 4, 0), ((3, (3, (4, 2, 4, 0), 3, 3), 3, 3), ((5, 3, 5, 0), 1, 3, 0), 2, 5), 2, 5), 1, 7), ((6, (4, 2, 4, 0), 6, 0), 0, 2, 0), 1, 7)
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
// CFGpreprocessor v1 input=5e815afa66d9a80f0191b83da1361bfb0f21aa2fc7452a0217396bfa0edc250a preset=gq1 seed=12 iterations=512 latency=0 contention=0 ooo=0 rob=off
    ldp x<b2>, x<b3>, [x2, #16]
    ldp x<a0>, x<a1>, [x1, #0]
    mul x<lo13>, x<a1>, x<b3>
    umulh x<hi02>, x<a0>, x<b2>
    mul x<lo03>, x<a0>, x<b3>
    mul x<lo12>, x<a1>, x<b2>
    ldp x<b0>, x<b1>, [x2, #0]
    umulh x<hi13>, x<a1>, x<b3>
    umulh x<hi03>, x<a0>, x<b3>
    adds x<column3_0>, x<lo03>, x<hi02>
    umulh x<hi01>, x<a0>, x<b1>
    umulh x<hi12>, x<a1>, x<b2>
    ldp x<a2>, x<a3>, [x1, #16]
    adcs x<column4_1>, x<hi03>, x<lo13>
    mul x<lo02>, x<a0>, x<b2>
    adc x<column5_2>, xzr, x<hi13>
    adds x<column3_3>, x<lo12>, x<column3_0>
    adcs x<column4_4>, x<hi12>, x<column4_1>
    mul x<lo21>, x<a2>, x<b1>
    mul x<lo22>, x<a2>, x<b2>
    adc x<column5_5>, xzr, x<column5_2>
    adds x<column2_6>, x<lo02>, x<hi01>
    umulh x<hi21>, x<a2>, x<b1>
    adcs x<column3_7>, x<column3_3>, x<lo21>
    adcs x<column4_8>, x<column4_4>, x<hi21>
    mul x<lo23>, x<a2>, x<b3>
    mul x<lo11>, x<a1>, x<b1>
    adcs x<column5_9>, x<column5_5>, x<lo23>
    umulh x<hi23>, x<a2>, x<b3>
    adc x<column6_10>, xzr, x<hi23>
    adds x<column2_11>, x<lo11>, x<column2_6>
    umulh x<hi11>, x<a1>, x<b1>
    adcs x<column3_12>, x<hi11>, x<column3_7>
    mul x<lo01>, x<a0>, x<b1>
    adcs x<column4_13>, x<lo22>, x<column4_8>
    umulh x<hi22>, x<a2>, x<b2>
    adcs x<column5_14>, x<hi22>, x<column5_9>
    mul x<lo10>, x<a1>, x<b0>
    adc x<column6_15>, xzr, x<column6_10>
    adds x<column1_16>, x<lo10>, x<lo01>
    umulh x<hi10>, x<a1>, x<b0>
    adcs x<column2_17>, x<hi10>, x<column2_11>
    mul x<lo30>, x<a3>, x<b0>
    umulh x<hi30>, x<a3>, x<b0>
    adcs x<column3_18>, x<lo30>, x<column3_12>
    umulh x<hi32>, x<a3>, x<b2>
    mul x<lo32>, x<a3>, x<b2>
    adcs x<column4_19>, x<hi30>, x<column4_13>
    mul x<lo20>, x<a2>, x<b0>
    adcs x<column5_20>, x<lo32>, x<column5_14>
    umulh x<hi00>, x<a0>, x<b0>
    adcs x<column6_21>, x<hi32>, x<column6_15>
    adc x<column7_22>, xzr, xzr
    adds x<column1_23>, x<column1_16>, x<hi00>
    umulh x<hi20>, x<a2>, x<b0>
    umulh x<hi31>, x<a3>, x<b1>
    mul x<lo00>, x<a0>, x<b0>
    umulh x<hi33>, x<a3>, x<b3>
    adcs x<column2_24>, x<column2_17>, x<lo20>
    adcs x<column3_25>, x<column3_18>, x<hi20>
    mul x<lo33>, x<a3>, x<b3>
    mul x<lo31>, x<a3>, x<b1>
    stp x<lo00>, x<column1_23>, [x0, #0]
    adcs x<column4_26>, x<column4_19>, x<lo31>
    stp x<column2_24>, x<column3_25>, [x0, #16]
    adcs x<column5_27>, x<column5_20>, x<hi31>
    adcs x<column6_28>, x<column6_21>, x<lo33>
    stp x<column4_26>, x<column5_27>, [x0, #32]
    adc x<column7_29>, x<column7_22>, x<hi33>
    stp x<column6_28>, x<column7_29>, [x0, #48]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
