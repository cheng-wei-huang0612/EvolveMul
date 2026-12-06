// @id: mull_256bits__7
// @tags: karatsuba, scalar, radix64, two-level
// @parent: mull_256bits__6
// @note: Two-level subtractive Karatsuba with nine 64x64 products.

// ABI: x0 = uint64_t out[8], x1 = const uint64_t a[4], x2 = const uint64_t b[4].
// Buffers must not overlap. Little-endian 64-bit limbs; no data-dependent control flow.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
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
    
    // low: a second Karatsuba level uses three 64x64 products.
    mul x<low0>, x<a0>, x<b0>
    umulh x<low1>, x<a0>, x<b0>
    mul x<low2>, x<a1>, x<b1>
    umulh x<low3>, x<a1>, x<b1>
    subs x<lowda>, x<a1>, x<a0>
    csetm x<lowsa>, cc
    cneg x<lowda>, x<lowda>, cc
    subs x<lowdb>, x<b1>, x<b0>
    csetm x<lowsb>, cc
    cneg x<lowdb>, x<lowdb>, cc
    eon x<lowneg>, x<lowsa>, x<lowsb>
    mul x<lowz0>, x<lowda>, x<lowdb>
    umulh x<lowz1>, x<lowda>, x<lowdb>
    eor x<lowz0>, x<lowz0>, x<lowneg>
    eor x<lowz1>, x<lowz1>, x<lowneg>
    and x<lowbit>, x<lowneg>, #1
    adds x<lowz0>, x<lowz0>, x<lowbit>
    adcs x<lowz1>, x<lowz1>, xzr
    adc x<lowz2>, x<lowneg>, xzr
    // The middle term is nonnegative and may occupy 129 bits.
    adds x<lowz0>, x<lowz0>, x<low0>
    adcs x<lowz1>, x<lowz1>, x<low1>
    adc x<lowz2>, x<lowz2>, xzr
    adds x<lowz0>, x<lowz0>, x<low2>
    adcs x<lowz1>, x<lowz1>, x<low3>
    adc x<lowz2>, x<lowz2>, xzr
    adds x<low1>, x<low1>, x<lowz0>
    adcs x<low2>, x<low2>, x<lowz1>
    adc x<low3>, x<low3>, x<lowz2>
    
    // high: a second Karatsuba level uses three 64x64 products.
    mul x<high0>, x<a2>, x<b2>
    umulh x<high1>, x<a2>, x<b2>
    mul x<high2>, x<a3>, x<b3>
    umulh x<high3>, x<a3>, x<b3>
    subs x<highda>, x<a3>, x<a2>
    csetm x<highsa>, cc
    cneg x<highda>, x<highda>, cc
    subs x<highdb>, x<b3>, x<b2>
    csetm x<highsb>, cc
    cneg x<highdb>, x<highdb>, cc
    eon x<highneg>, x<highsa>, x<highsb>
    mul x<highz0>, x<highda>, x<highdb>
    umulh x<highz1>, x<highda>, x<highdb>
    eor x<highz0>, x<highz0>, x<highneg>
    eor x<highz1>, x<highz1>, x<highneg>
    and x<highbit>, x<highneg>, #1
    adds x<highz0>, x<highz0>, x<highbit>
    adcs x<highz1>, x<highz1>, xzr
    adc x<highz2>, x<highneg>, xzr
    // The middle term is nonnegative and may occupy 129 bits.
    adds x<highz0>, x<highz0>, x<high0>
    adcs x<highz1>, x<highz1>, x<high1>
    adc x<highz2>, x<highz2>, xzr
    adds x<highz0>, x<highz0>, x<high2>
    adcs x<highz1>, x<highz1>, x<high3>
    adc x<highz2>, x<highz2>, xzr
    adds x<high1>, x<high1>, x<highz0>
    adcs x<high2>, x<high2>, x<highz1>
    adc x<high3>, x<high3>, x<highz2>
    
    // cross: a second Karatsuba level uses three 64x64 products.
    mul x<cross0>, x<adiff0>, x<bdiff0>
    umulh x<cross1>, x<adiff0>, x<bdiff0>
    mul x<cross2>, x<adiff1>, x<bdiff1>
    umulh x<cross3>, x<adiff1>, x<bdiff1>
    subs x<crossda>, x<adiff1>, x<adiff0>
    csetm x<crosssa>, cc
    cneg x<crossda>, x<crossda>, cc
    subs x<crossdb>, x<bdiff1>, x<bdiff0>
    csetm x<crosssb>, cc
    cneg x<crossdb>, x<crossdb>, cc
    eon x<crossneg>, x<crosssa>, x<crosssb>
    mul x<crossz0>, x<crossda>, x<crossdb>
    umulh x<crossz1>, x<crossda>, x<crossdb>
    eor x<crossz0>, x<crossz0>, x<crossneg>
    eor x<crossz1>, x<crossz1>, x<crossneg>
    and x<crossbit>, x<crossneg>, #1
    adds x<crossz0>, x<crossz0>, x<crossbit>
    adcs x<crossz1>, x<crossz1>, xzr
    adc x<crossz2>, x<crossneg>, xzr
    // The middle term is nonnegative and may occupy 129 bits.
    adds x<crossz0>, x<crossz0>, x<cross0>
    adcs x<crossz1>, x<crossz1>, x<cross1>
    adc x<crossz2>, x<crossz2>, xzr
    adds x<crossz0>, x<crossz0>, x<cross2>
    adcs x<crossz1>, x<crossz1>, x<cross3>
    adc x<crossz2>, x<crossz2>, xzr
    adds x<cross1>, x<cross1>, x<crossz0>
    adcs x<cross2>, x<cross2>, x<crossz1>
    adc x<cross3>, x<cross3>, x<crossz2>
    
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
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
