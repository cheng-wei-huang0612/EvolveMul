// @id: mull_256bits__16
// @tags: karatsuba, scalar, additive, exact-carry, one-level
// @parent: mull_256bits__6
// @note: Full 256-bit additive Karatsuba with exact 129-bit sums; twelve scalar products and schoolbook leaves.

// ABI: x0 = out[8], x1 = a[4], x2 = b[4].
// Full unsigned little-endian product; disjoint eight-byte-aligned buffers.
// Inputs are preserved; only public fixed offsets are used.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0]
    ldp x<b0>, x<b1>, [x2, #0]
    ldp x<a2>, x<a3>, [x1, #16]
    ldp x<b2>, x<b3>, [x2, #16]
    // Each 128-bit operand sum has an explicit 129th-bit mask.
    adds x<asum0>, x<a0>, x<a2>
    adcs x<asum1>, x<a1>, x<a3>
    csetm x<acarry>, cs
    adds x<bsum0>, x<b0>, x<b2>
    adcs x<bsum1>, x<b1>, x<b3>
    csetm x<bcarry>, cs
    // low: four-product schoolbook.
    mul x<low0>, x<a0>, x<b0>
    umulh x<low1>, x<a0>, x<b0>
    mul x<lowlo>, x<a0>, x<b1>
    umulh x<lowhi>, x<a0>, x<b1>
    adds x<low1>, x<low1>, x<lowlo>
    adc x<low2>, x<lowhi>, xzr
    mul x<lowlo>, x<a1>, x<b0>
    umulh x<lowhi>, x<a1>, x<b0>
    adds x<low1>, x<low1>, x<lowlo>
    adcs x<low2>, x<low2>, x<lowhi>
    adc x<low3>, xzr, xzr
    mul x<lowlo>, x<a1>, x<b1>
    umulh x<lowhi>, x<a1>, x<b1>
    adds x<low2>, x<low2>, x<lowlo>
    adc x<low3>, x<low3>, x<lowhi>
    // high: four-product schoolbook.
    mul x<high0>, x<a2>, x<b2>
    umulh x<high1>, x<a2>, x<b2>
    mul x<highlo>, x<a2>, x<b3>
    umulh x<highhi>, x<a2>, x<b3>
    adds x<high1>, x<high1>, x<highlo>
    adc x<high2>, x<highhi>, xzr
    mul x<highlo>, x<a3>, x<b2>
    umulh x<highhi>, x<a3>, x<b2>
    adds x<high1>, x<high1>, x<highlo>
    adcs x<high2>, x<high2>, x<highhi>
    adc x<high3>, xzr, xzr
    mul x<highlo>, x<a3>, x<b3>
    umulh x<highhi>, x<a3>, x<b3>
    adds x<high2>, x<high2>, x<highlo>
    adc x<high3>, x<high3>, x<highhi>
    // middle: four-product schoolbook.
    mul x<middle0>, x<asum0>, x<bsum0>
    umulh x<middle1>, x<asum0>, x<bsum0>
    mul x<middlelo>, x<asum0>, x<bsum1>
    umulh x<middlehi>, x<asum0>, x<bsum1>
    adds x<middle1>, x<middle1>, x<middlelo>
    adc x<middle2>, x<middlehi>, xzr
    mul x<middlelo>, x<asum1>, x<bsum0>
    umulh x<middlehi>, x<asum1>, x<bsum0>
    adds x<middle1>, x<middle1>, x<middlelo>
    adcs x<middle2>, x<middle2>, x<middlehi>
    adc x<middle3>, xzr, xzr
    mul x<middlelo>, x<asum1>, x<bsum1>
    umulh x<middlehi>, x<asum1>, x<bsum1>
    adds x<middle2>, x<middle2>, x<middlelo>
    adc x<middle3>, x<middle3>, x<middlehi>
    // Restore both masked cross terms and the carry-bit product.
    and x<middle4>, x<acarry>, x<bcarry>
    and x<middle4>, x<middle4>, #1
    and x<extra0>, x<asum0>, x<bcarry>
    and x<extra1>, x<asum1>, x<bcarry>
    adds x<middle2>, x<middle2>, x<extra0>
    adcs x<middle3>, x<middle3>, x<extra1>
    adc x<middle4>, x<middle4>, xzr
    and x<extra0>, x<bsum0>, x<acarry>
    and x<extra1>, x<bsum1>, x<acarry>
    adds x<middle2>, x<middle2>, x<extra0>
    adcs x<middle3>, x<middle3>, x<extra1>
    adc x<middle4>, x<middle4>, xzr
    subs x<middle0>, x<middle0>, x<low0>
    sbcs x<middle1>, x<middle1>, x<low1>
    sbcs x<middle2>, x<middle2>, x<low2>
    sbcs x<middle3>, x<middle3>, x<low3>
    sbc x<middle4>, x<middle4>, xzr
    subs x<middle0>, x<middle0>, x<high0>
    sbcs x<middle1>, x<middle1>, x<high1>
    sbcs x<middle2>, x<middle2>, x<high2>
    sbcs x<middle3>, x<middle3>, x<high3>
    sbc x<middle4>, x<middle4>, xzr
    // Assemble low + (middle << 128) + (high << 256).
    stp x<low0>, x<low1>, [x0, #0]
    adds x<low2>, x<low2>, x<middle0>
    adcs x<low3>, x<low3>, x<middle1>
    adcs x<high0>, x<high0>, x<middle2>
    adcs x<high1>, x<high1>, x<middle3>
    adcs x<high2>, x<high2>, x<middle4>
    adc x<high3>, x<high3>, xzr
    stp x<low2>, x<low3>, [x0, #16]
    stp x<high0>, x<high1>, [x0, #32]
    stp x<high2>, x<high3>, [x0, #48]
slothy_zone0_end:
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #32
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
