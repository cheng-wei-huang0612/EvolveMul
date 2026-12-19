// @id: mull_256bits__18
// @tags: karatsuba, scalar, neon, hybrid, radix29, fmov-pack
// @parent: mull_256bits__7
// @note: Outer subtractive Karatsuba with two scalar diagonal leaves and one radix-2^29 NEON difference leaf.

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
    
    // Five radix-2^29 digits multiply the 128-bit difference magnitudes.
    mov x<hybrid_digit>, x<adiff0>
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    mov x<hybrid_word>, x<hybrid_digit>
    lsr x<hybrid_digit>, x<adiff0>, #29
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    orr x<hybrid_word>, x<hybrid_word>, x<hybrid_digit>, lsl #32
    fmov d<hybrid_a0>, x<hybrid_word>
    lsr x<hybrid_digit>, x<adiff0>, #58
    orr x<hybrid_digit>, x<hybrid_digit>, x<adiff1>, lsl #6
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    mov x<hybrid_word>, x<hybrid_digit>
    lsr x<hybrid_digit>, x<adiff1>, #23
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    orr x<hybrid_word>, x<hybrid_word>, x<hybrid_digit>, lsl #32
    ins v<hybrid_a0>.d[1], x<hybrid_word>
    movi v<hybrid_a1>.16b, #0
    lsr x<hybrid_digit>, x<adiff1>, #52
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    mov x<hybrid_word>, x<hybrid_digit>
    ins v<hybrid_a1>.d[0], x<hybrid_word>
    mov x<hybrid_digit>, x<bdiff0>
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    mov x<hybrid_word>, x<hybrid_digit>
    lsr x<hybrid_digit>, x<bdiff0>, #29
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    orr x<hybrid_word>, x<hybrid_word>, x<hybrid_digit>, lsl #32
    fmov d<hybrid_b0>, x<hybrid_word>
    lsr x<hybrid_digit>, x<bdiff0>, #58
    orr x<hybrid_digit>, x<hybrid_digit>, x<bdiff1>, lsl #6
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    mov x<hybrid_word>, x<hybrid_digit>
    lsr x<hybrid_digit>, x<bdiff1>, #23
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    orr x<hybrid_word>, x<hybrid_word>, x<hybrid_digit>, lsl #32
    ins v<hybrid_b0>.d[1], x<hybrid_word>
    movi v<hybrid_b1>.16b, #0
    lsr x<hybrid_digit>, x<bdiff1>, #52
    and x<hybrid_digit>, x<hybrid_digit>, #0x1fffffff
    mov x<hybrid_word>, x<hybrid_digit>
    ins v<hybrid_b1>.d[0], x<hybrid_word>
    movi v<hybrid_zero>.16b, #0
    mov x<hybrid_carry>, #0
    mov x<hybrid_pack0>, #0
    umull v<hybrid_acc>.2d, v<hybrid_a0>.2s, v<hybrid_b0>.s[0]
    ext v<hybrid_shift>.16b, v<hybrid_zero>.16b, v<hybrid_a0>.16b, #12
    umlal v<hybrid_acc>.2d, v<hybrid_shift>.2s, v<hybrid_b0>.s[1]
    umov x<hybrid_raw>, v<hybrid_acc>.d[0]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack0>, x<hybrid_pack0>, x<hybrid_digit>, lsl #0
    umov x<hybrid_raw>, v<hybrid_acc>.d[1]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack0>, x<hybrid_pack0>, x<hybrid_digit>, lsl #29
    umull2 v<hybrid_acc>.2d, v<hybrid_a0>.4s, v<hybrid_b0>.s[0]
    ext v<hybrid_shift>.16b, v<hybrid_a0>.16b, v<hybrid_a1>.16b, #4
    umlal v<hybrid_acc>.2d, v<hybrid_shift>.2s, v<hybrid_b0>.s[1]
    umlal v<hybrid_acc>.2d, v<hybrid_a0>.2s, v<hybrid_b0>.s[2]
    ext v<hybrid_shift>.16b, v<hybrid_zero>.16b, v<hybrid_a0>.16b, #12
    umlal v<hybrid_acc>.2d, v<hybrid_shift>.2s, v<hybrid_b0>.s[3]
    umov x<hybrid_raw>, v<hybrid_acc>.d[0]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack0>, x<hybrid_pack0>, x<hybrid_digit>, lsl #58
    mov x<cross0>, x<hybrid_pack0>
    lsr x<hybrid_pack1>, x<hybrid_digit>, #6
    umov x<hybrid_raw>, v<hybrid_acc>.d[1]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack1>, x<hybrid_pack1>, x<hybrid_digit>, lsl #23
    umull v<hybrid_acc>.2d, v<hybrid_a1>.2s, v<hybrid_b0>.s[0]
    ext v<hybrid_shift>.16b, v<hybrid_a0>.16b, v<hybrid_a1>.16b, #12
    umlal v<hybrid_acc>.2d, v<hybrid_shift>.2s, v<hybrid_b0>.s[1]
    umlal2 v<hybrid_acc>.2d, v<hybrid_a0>.4s, v<hybrid_b0>.s[2]
    ext v<hybrid_shift>.16b, v<hybrid_a0>.16b, v<hybrid_a1>.16b, #4
    umlal v<hybrid_acc>.2d, v<hybrid_shift>.2s, v<hybrid_b0>.s[3]
    umlal v<hybrid_acc>.2d, v<hybrid_a0>.2s, v<hybrid_b1>.s[0]
    umov x<hybrid_raw>, v<hybrid_acc>.d[0]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack1>, x<hybrid_pack1>, x<hybrid_digit>, lsl #52
    mov x<cross1>, x<hybrid_pack1>
    lsr x<hybrid_pack0>, x<hybrid_digit>, #12
    umov x<hybrid_raw>, v<hybrid_acc>.d[1]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack0>, x<hybrid_pack0>, x<hybrid_digit>, lsl #17
    umull v<hybrid_acc>.2d, v<hybrid_a1>.2s, v<hybrid_b0>.s[2]
    ext v<hybrid_shift>.16b, v<hybrid_a0>.16b, v<hybrid_a1>.16b, #12
    umlal v<hybrid_acc>.2d, v<hybrid_shift>.2s, v<hybrid_b0>.s[3]
    umlal2 v<hybrid_acc>.2d, v<hybrid_a0>.4s, v<hybrid_b1>.s[0]
    umov x<hybrid_raw>, v<hybrid_acc>.d[0]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack0>, x<hybrid_pack0>, x<hybrid_digit>, lsl #46
    mov x<cross2>, x<hybrid_pack0>
    lsr x<hybrid_pack1>, x<hybrid_digit>, #18
    umov x<hybrid_raw>, v<hybrid_acc>.d[1]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    and x<hybrid_digit>, x<hybrid_carry>, #0x1fffffff
    orr x<hybrid_pack1>, x<hybrid_pack1>, x<hybrid_digit>, lsl #11
    umull v<hybrid_acc>.2d, v<hybrid_a1>.2s, v<hybrid_b1>.s[0]
    umov x<hybrid_raw>, v<hybrid_acc>.d[0]
    add x<hybrid_carry>, x<hybrid_raw>, x<hybrid_carry>, lsr #29
    mov x<hybrid_digit>, x<hybrid_carry>
    orr x<hybrid_pack1>, x<hybrid_pack1>, x<hybrid_digit>, lsl #40
    mov x<cross3>, x<hybrid_pack1>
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
