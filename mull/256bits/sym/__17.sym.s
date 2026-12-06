// @id: mull_256bits__17
// @tags: karatsuba, scalar, additive, exact-carry, two-level
// @parent: mull_256bits__7
// @note: Full 256-bit additive Karatsuba with exact 129-bit sums; nine scalar products at two additive levels.

// ABI: x0 = out[8], x1 = a[4], x2 = b[4].
// Full unsigned little-endian product; disjoint eight-byte-aligned buffers.
// Inputs are preserved; only public fixed offsets are used.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
    stp x19, x20, [sp, #-64]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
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
    // low: three-product additive Karatsuba.
    mul x<low0>, x<a0>, x<b0>
    umulh x<low1>, x<a0>, x<b0>
    mul x<low2>, x<a1>, x<b1>
    umulh x<low3>, x<a1>, x<b1>
    adds x<lowsa>, x<a0>, x<a1>
    csetm x<lowma>, cs
    adds x<lowsb>, x<b0>, x<b1>
    csetm x<lowmb>, cs
    and x<lowxa>, x<lowsa>, x<lowmb>
    and x<lowxb>, x<lowsb>, x<lowma>
    and x<lowtop>, x<lowma>, x<lowmb>
    and x<lowtop>, x<lowtop>, #1
    mul x<lowlo>, x<lowsa>, x<lowsb>
    umulh x<lowhi>, x<lowsa>, x<lowsb>
    adds x<lowhi>, x<lowhi>, x<lowxa>
    adc x<lowtop>, x<lowtop>, xzr
    adds x<lowhi>, x<lowhi>, x<lowxb>
    adc x<lowtop>, x<lowtop>, xzr
    subs x<lowlo>, x<lowlo>, x<low0>
    sbcs x<lowhi>, x<lowhi>, x<low1>
    sbc x<lowtop>, x<lowtop>, xzr
    subs x<lowlo>, x<lowlo>, x<low2>
    sbcs x<lowhi>, x<lowhi>, x<low3>
    sbc x<lowtop>, x<lowtop>, xzr
    adds x<low1>, x<low1>, x<lowlo>
    adcs x<low2>, x<low2>, x<lowhi>
    adc x<low3>, x<low3>, x<lowtop>
    // high: three-product additive Karatsuba.
    mul x<high0>, x<a2>, x<b2>
    umulh x<high1>, x<a2>, x<b2>
    mul x<high2>, x<a3>, x<b3>
    umulh x<high3>, x<a3>, x<b3>
    adds x<highsa>, x<a2>, x<a3>
    csetm x<highma>, cs
    adds x<highsb>, x<b2>, x<b3>
    csetm x<highmb>, cs
    and x<highxa>, x<highsa>, x<highmb>
    and x<highxb>, x<highsb>, x<highma>
    and x<hightop>, x<highma>, x<highmb>
    and x<hightop>, x<hightop>, #1
    mul x<highlo>, x<highsa>, x<highsb>
    umulh x<highhi>, x<highsa>, x<highsb>
    adds x<highhi>, x<highhi>, x<highxa>
    adc x<hightop>, x<hightop>, xzr
    adds x<highhi>, x<highhi>, x<highxb>
    adc x<hightop>, x<hightop>, xzr
    subs x<highlo>, x<highlo>, x<high0>
    sbcs x<highhi>, x<highhi>, x<high1>
    sbc x<hightop>, x<hightop>, xzr
    subs x<highlo>, x<highlo>, x<high2>
    sbcs x<highhi>, x<highhi>, x<high3>
    sbc x<hightop>, x<hightop>, xzr
    adds x<high1>, x<high1>, x<highlo>
    adcs x<high2>, x<high2>, x<highhi>
    adc x<high3>, x<high3>, x<hightop>
    // middle: three-product additive Karatsuba.
    mul x<middle0>, x<asum0>, x<bsum0>
    umulh x<middle1>, x<asum0>, x<bsum0>
    mul x<middle2>, x<asum1>, x<bsum1>
    umulh x<middle3>, x<asum1>, x<bsum1>
    adds x<middlesa>, x<asum0>, x<asum1>
    csetm x<middlema>, cs
    adds x<middlesb>, x<bsum0>, x<bsum1>
    csetm x<middlemb>, cs
    and x<middlexa>, x<middlesa>, x<middlemb>
    and x<middlexb>, x<middlesb>, x<middlema>
    and x<middletop>, x<middlema>, x<middlemb>
    and x<middletop>, x<middletop>, #1
    mul x<middlelo>, x<middlesa>, x<middlesb>
    umulh x<middlehi>, x<middlesa>, x<middlesb>
    adds x<middlehi>, x<middlehi>, x<middlexa>
    adc x<middletop>, x<middletop>, xzr
    adds x<middlehi>, x<middlehi>, x<middlexb>
    adc x<middletop>, x<middletop>, xzr
    subs x<middlelo>, x<middlelo>, x<middle0>
    sbcs x<middlehi>, x<middlehi>, x<middle1>
    sbc x<middletop>, x<middletop>, xzr
    subs x<middlelo>, x<middlelo>, x<middle2>
    sbcs x<middlehi>, x<middlehi>, x<middle3>
    sbc x<middletop>, x<middletop>, xzr
    adds x<middle1>, x<middle1>, x<middlelo>
    adcs x<middle2>, x<middle2>, x<middlehi>
    adc x<middle3>, x<middle3>, x<middletop>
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
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #64
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
