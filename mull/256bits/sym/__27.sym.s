// @id: mull_256bits__27
// @tags: radix64, scalar, split-carry, paired-stores
// @parent: mull_256bits__0
// @note: Keep the input instruction order of the pinned 4 by 4 control.
// Order-preserving control from s2n-bignum 421518da1a826fff2e412254ae2be79ab61ac1cc.
// Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
// SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT-0
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0]
    ldp x<b0>, x<b1>, [x2, #0]
    mul x<u0>, x<a0>, x<b0>
    umulh x<u1>, x<a0>, x<b0>
    mul x<t>, x<a0>, x<b1>
    umulh x<u2>, x<a0>, x<b1>
    adds x<u1>, x<u1>, x<t>
    ldp x<b2>, x<b3>, [x2, #16]
    mul x<t>, x<a0>, x<b2>
    umulh x<u3>, x<a0>, x<b2>
    adcs x<u2>, x<u2>, x<t>
    mul x<t>, x<a0>, x<b3>
    umulh x<u4>, x<a0>, x<b3>
    adcs x<u3>, x<u3>, x<t>
    adc x<u4>, x<u4>, xzr
    ldp x<a2>, x<a3>, [x1, #16]
    mul x<t>, x<a1>, x<b0>
    adds x<u1>, x<u1>, x<t>
    mul x<t>, x<a1>, x<b1>
    adcs x<u2>, x<u2>, x<t>
    mul x<t>, x<a1>, x<b2>
    adcs x<u3>, x<u3>, x<t>
    mul x<t>, x<a1>, x<b3>
    adcs x<u4>, x<u4>, x<t>
    umulh x<u5>, x<a1>, x<b3>
    adc x<u5>, x<u5>, xzr
    umulh x<t>, x<a1>, x<b0>
    adds x<u2>, x<u2>, x<t>
    umulh x<t>, x<a1>, x<b1>
    adcs x<u3>, x<u3>, x<t>
    umulh x<t>, x<a1>, x<b2>
    adcs x<u4>, x<u4>, x<t>
    adc x<u5>, x<u5>, xzr
    mul x<t>, x<a2>, x<b0>
    adds x<u2>, x<u2>, x<t>
    mul x<t>, x<a2>, x<b1>
    adcs x<u3>, x<u3>, x<t>
    mul x<t>, x<a2>, x<b2>
    adcs x<u4>, x<u4>, x<t>
    mul x<t>, x<a2>, x<b3>
    adcs x<u5>, x<u5>, x<t>
    umulh x<u6>, x<a2>, x<b3>
    adc x<u6>, x<u6>, xzr
    umulh x<t>, x<a2>, x<b0>
    adds x<u3>, x<u3>, x<t>
    umulh x<t>, x<a2>, x<b1>
    adcs x<u4>, x<u4>, x<t>
    umulh x<t>, x<a2>, x<b2>
    adcs x<u5>, x<u5>, x<t>
    adc x<u6>, x<u6>, xzr
    mul x<t>, x<a3>, x<b0>
    adds x<u3>, x<u3>, x<t>
    mul x<t>, x<a3>, x<b1>
    adcs x<u4>, x<u4>, x<t>
    mul x<t>, x<a3>, x<b2>
    adcs x<u5>, x<u5>, x<t>
    mul x<t>, x<a3>, x<b3>
    adcs x<u6>, x<u6>, x<t>
    umulh x<u7>, x<a3>, x<b3>
    adc x<u7>, x<u7>, xzr
    umulh x<t>, x<a3>, x<b0>
    adds x<u4>, x<u4>, x<t>
    umulh x<t>, x<a3>, x<b1>
    adcs x<u5>, x<u5>, x<t>
    umulh x<t>, x<a3>, x<b2>
    adcs x<u6>, x<u6>, x<t>
    adc x<u7>, x<u7>, xzr
    stp x<u0>, x<u1>, [x0, #0]
    stp x<u2>, x<u3>, [x0, #16]
    stp x<u4>, x<u5>, [x0, #32]
    stp x<u6>, x<u7>, [x0, #48]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
