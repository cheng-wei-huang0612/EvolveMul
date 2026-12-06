// @id: mull_256bits__6
// @tags: karatsuba, scalar, radix64, one-level
// @parent: 
// @note: One-level subtractive Karatsuba with twelve 64x64 products.

// ABI: x0 = uint64_t out[8], x1 = const uint64_t a[4], x2 = const uint64_t b[4].
// Buffers must not overlap. Little-endian 64-bit limbs; no data-dependent control flow.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
    stp x19, x20, [sp, #-32]!
    stp x21, x22, [sp, #16]
slothy_zone0_begin:
    // Load all four little-endian limbs of each operand.
    ldp x<a0>, x<a1>, [x1, #0]
    ldp x<b0>, x<b1>, [x2, #0]
    ldp x<a2>, x<a3>, [x1, #16]
    ldp x<b2>, x<b3>, [x2, #16]
    
    // Compute |a_high - a_low|; sign is 0 or -1, selected without branches.
    subs x<adiff0>, x<a2>, x<a0>
    sbcs x<adiff1>, x<a3>, x<a1>
    csetm x<asign>, cc
    eor x<adiff0>, x<adiff0>, x<asign>
    eor x<adiff1>, x<adiff1>, x<asign>
    and x<abit>, x<asign>, #1
    adds x<adiff0>, x<adiff0>, x<abit>
    adc x<adiff1>, x<adiff1>, xzr
    
    // Compute |b_high - b_low|; sign is 0 or -1, selected without branches.
    subs x<bdiff0>, x<b2>, x<b0>
    sbcs x<bdiff1>, x<b3>, x<b1>
    csetm x<bsign>, cc
    eor x<bdiff0>, x<bdiff0>, x<bsign>
    eor x<bdiff1>, x<bdiff1>, x<bsign>
    and x<bbit>, x<bsign>, #1
    adds x<bdiff0>, x<bdiff0>, x<bbit>
    adc x<bdiff1>, x<bdiff1>, xzr
    
    // cross = p_low + p_high - (a_high-a_low)*(b_high-b_low).
    // Equal difference signs require subtracting the absolute product.
    eon x<negative>, x<asign>, x<bsign>
    
    // low: exact 128x128 -> 256-bit schoolbook product.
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
    
    // high: exact 128x128 -> 256-bit schoolbook product.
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
    
    // cross: exact 128x128 -> 256-bit schoolbook product.
    mul x<cross0>, x<adiff0>, x<bdiff0>
    umulh x<cross1>, x<adiff0>, x<bdiff0>
    mul x<crosslo>, x<adiff0>, x<bdiff1>
    umulh x<crosshi>, x<adiff0>, x<bdiff1>
    adds x<cross1>, x<cross1>, x<crosslo>
    adc x<cross2>, x<crosshi>, xzr
    mul x<crosslo>, x<adiff1>, x<bdiff0>
    umulh x<crosshi>, x<adiff1>, x<bdiff0>
    adds x<cross1>, x<cross1>, x<crosslo>
    adcs x<cross2>, x<cross2>, x<crosshi>
    adc x<cross3>, xzr, xzr
    mul x<crosslo>, x<adiff1>, x<bdiff1>
    umulh x<crosshi>, x<adiff1>, x<bdiff1>
    adds x<cross2>, x<cross2>, x<crosslo>
    adc x<cross3>, x<cross3>, x<crosshi>
    
    // Form the signed five-limb difference product, including negative-zero carry.
    eor x<cross0>, x<cross0>, x<negative>
    eor x<cross1>, x<cross1>, x<negative>
    eor x<cross2>, x<cross2>, x<negative>
    eor x<cross3>, x<cross3>, x<negative>
    and x<negbit>, x<negative>, #1
    adds x<cross0>, x<cross0>, x<negbit>
    adcs x<cross1>, x<cross1>, xzr
    adcs x<cross2>, x<cross2>, xzr
    adcs x<cross3>, x<cross3>, xzr
    adc x<cross4>, x<negative>, xzr
    
    // Add p_low to obtain the nonnegative middle cross term.
    adds x<cross0>, x<cross0>, x<low0>
    adcs x<cross1>, x<cross1>, x<low1>
    adcs x<cross2>, x<cross2>, x<low2>
    adcs x<cross3>, x<cross3>, x<low3>
    adc x<cross4>, x<cross4>, xzr
    
    // Add p_high to obtain the nonnegative middle cross term.
    adds x<cross0>, x<cross0>, x<high0>
    adcs x<cross1>, x<cross1>, x<high1>
    adcs x<cross2>, x<cross2>, x<high2>
    adcs x<cross3>, x<cross3>, x<high3>
    adc x<cross4>, x<cross4>, xzr
    
    // Assemble p_low + (cross << 128) + (p_high << 256).
    stp x<low0>, x<low1>, [x0, #0]
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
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
