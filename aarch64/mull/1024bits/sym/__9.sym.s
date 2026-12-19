// @id: mull_1024bits__9
// @tags: karatsuba, scalar, radix256, signed-differences, scatter-output
// @parent: mull_1024bits__0
// @note: Full 1024-bit Karatsuba with unnormalized signed 256-bit differences; 90 full scalar products. Public polynomial bounds shorten per-contribution carry tails. Explicit per-word memory dependencies preserve output updates.

// ABI: x0 = out[32], x1 = a[16], x2 = b[16].
// Full unsigned little-endian product; disjoint eight-byte-aligned buffers.
// Each region computes a leaf entirely in registers and updates the mathematical output.
// Signed scatter is finite-width arithmetic modulo the full output width.
// Diagonal 512-bit tiles need at most one public carry word above each tile.
.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp xzr, xzr, [x0, #0]
    stp xzr, xzr, [x0, #16]
    stp xzr, xzr, [x0, #32]
    stp xzr, xzr, [x0, #48]
    stp xzr, xzr, [x0, #64]
    stp xzr, xzr, [x0, #80]
    stp xzr, xzr, [x0, #96]
    stp xzr, xzr, [x0, #112]
    stp xzr, xzr, [x0, #128]
    stp xzr, xzr, [x0, #144]
    stp xzr, xzr, [x0, #160]
    stp xzr, xzr, [x0, #176]
    stp xzr, xzr, [x0, #192]
    stp xzr, xzr, [x0, #208]
    stp xzr, xzr, [x0, #224]
    stp xzr, xzr, [x0, #240]

// Leaf 0: A chunks (0,), B chunks (0,), coefficient 1.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0]
    ldp x<a2>, x<a3>, [x1, #16]
    ldp x<b0>, x<b1>, [x2, #0]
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 0; public propagation ends at limb 8.
    ldr x<old>, [x0, #0] // @slothy:reads=[out_word_0]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #0] // @slothy:writes=[out_word_0]
    ldr x<old>, [x0, #8] // @slothy:reads=[out_word_1]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #8] // @slothy:writes=[out_word_1]
    ldr x<old>, [x0, #16] // @slothy:reads=[out_word_2]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #16] // @slothy:writes=[out_word_2]
    ldr x<old>, [x0, #24] // @slothy:reads=[out_word_3]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #24] // @slothy:writes=[out_word_3]
    ldr x<old>, [x0, #32] // @slothy:reads=[out_word_4]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #32] // @slothy:writes=[out_word_4]
    ldr x<old>, [x0, #40] // @slothy:reads=[out_word_5]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #40] // @slothy:writes=[out_word_5]
    ldr x<old>, [x0, #48] // @slothy:reads=[out_word_6]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #48] // @slothy:writes=[out_word_6]
    ldr x<old>, [x0, #56] // @slothy:reads=[out_word_7]
    adc x<old>, x<old>, x<high3>
    str x<old>, [x0, #56] // @slothy:writes=[out_word_7]
    // Accumulate this product at bit 256; public propagation ends at limb 12.
    ldr x<old>, [x0, #32] // @slothy:reads=[out_word_4]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #32] // @slothy:writes=[out_word_4]
    ldr x<old>, [x0, #40] // @slothy:reads=[out_word_5]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #40] // @slothy:writes=[out_word_5]
    ldr x<old>, [x0, #48] // @slothy:reads=[out_word_6]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #48] // @slothy:writes=[out_word_6]
    ldr x<old>, [x0, #56] // @slothy:reads=[out_word_7]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #56] // @slothy:writes=[out_word_7]
    ldr x<old>, [x0, #64] // @slothy:reads=[out_word_8]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #64] // @slothy:writes=[out_word_8]
    ldr x<old>, [x0, #72] // @slothy:reads=[out_word_9]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #72] // @slothy:writes=[out_word_9]
    ldr x<old>, [x0, #80] // @slothy:reads=[out_word_10]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #80] // @slothy:writes=[out_word_10]
    ldr x<old>, [x0, #88] // @slothy:reads=[out_word_11]
    adc x<old>, x<old>, x<high3>
    str x<old>, [x0, #88] // @slothy:writes=[out_word_11]
    // Accumulate this product at bit 512; public propagation ends at limb 16.
    ldr x<old>, [x0, #64] // @slothy:reads=[out_word_8]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #64] // @slothy:writes=[out_word_8]
    ldr x<old>, [x0, #72] // @slothy:reads=[out_word_9]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #72] // @slothy:writes=[out_word_9]
    ldr x<old>, [x0, #80] // @slothy:reads=[out_word_10]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #80] // @slothy:writes=[out_word_10]
    ldr x<old>, [x0, #88] // @slothy:reads=[out_word_11]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #88] // @slothy:writes=[out_word_11]
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adc x<old>, x<old>, x<high3>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    // Accumulate this product at bit 768; public propagation ends at limb 20.
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adc x<old>, x<old>, x<high3>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
slothy_zone0_end:

// Leaf 1: A chunks (1,), B chunks (1,), coefficient 1.
slothy_zone1_begin:
    ldp x<a0>, x<a1>, [x1, #32]
    ldp x<a2>, x<a3>, [x1, #48]
    ldp x<b0>, x<b1>, [x2, #32]
    ldp x<b2>, x<b3>, [x2, #48]
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 256; public propagation ends at limb 20.
    ldr x<old>, [x0, #32] // @slothy:reads=[out_word_4]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #32] // @slothy:writes=[out_word_4]
    ldr x<old>, [x0, #40] // @slothy:reads=[out_word_5]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #40] // @slothy:writes=[out_word_5]
    ldr x<old>, [x0, #48] // @slothy:reads=[out_word_6]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #48] // @slothy:writes=[out_word_6]
    ldr x<old>, [x0, #56] // @slothy:reads=[out_word_7]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #56] // @slothy:writes=[out_word_7]
    ldr x<old>, [x0, #64] // @slothy:reads=[out_word_8]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #64] // @slothy:writes=[out_word_8]
    ldr x<old>, [x0, #72] // @slothy:reads=[out_word_9]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #72] // @slothy:writes=[out_word_9]
    ldr x<old>, [x0, #80] // @slothy:reads=[out_word_10]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #80] // @slothy:writes=[out_word_10]
    ldr x<old>, [x0, #88] // @slothy:reads=[out_word_11]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #88] // @slothy:writes=[out_word_11]
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    // Accumulate this product at bit 512; public propagation ends at limb 20.
    ldr x<old>, [x0, #64] // @slothy:reads=[out_word_8]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #64] // @slothy:writes=[out_word_8]
    ldr x<old>, [x0, #72] // @slothy:reads=[out_word_9]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #72] // @slothy:writes=[out_word_9]
    ldr x<old>, [x0, #80] // @slothy:reads=[out_word_10]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #80] // @slothy:writes=[out_word_10]
    ldr x<old>, [x0, #88] // @slothy:reads=[out_word_11]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #88] // @slothy:writes=[out_word_11]
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    // Accumulate this product at bit 768; public propagation ends at limb 21.
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    // Accumulate this product at bit 1024; public propagation ends at limb 24.
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adc x<old>, x<old>, x<high3>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
slothy_zone1_end:

// Leaf 2: A chunks (1, 0), B chunks (1, 0), coefficient -1.
slothy_zone2_begin:
    // Form the exact absolute 256-bit difference of input chunks 1 and 0.
    ldr x<read_hi>, [x1, #32]
    ldr x<read_lo>, [x1, #0]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #40]
    ldr x<read_lo>, [x1, #8]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #48]
    ldr x<read_lo>, [x1, #16]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #56]
    ldr x<read_lo>, [x1, #24]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 1 and 0.
    ldr x<read_hi>, [x2, #32]
    ldr x<read_lo>, [x2, #0]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #40]
    ldr x<read_lo>, [x2, #8]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #48]
    ldr x<read_lo>, [x2, #16]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #56]
    ldr x<read_lo>, [x2, #24]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 256; public propagation ends at limb 24.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #32] // @slothy:reads=[out_word_4]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #32] // @slothy:writes=[out_word_4]
    ldr x<old>, [x0, #40] // @slothy:reads=[out_word_5]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #40] // @slothy:writes=[out_word_5]
    ldr x<old>, [x0, #48] // @slothy:reads=[out_word_6]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #48] // @slothy:writes=[out_word_6]
    ldr x<old>, [x0, #56] // @slothy:reads=[out_word_7]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #56] // @slothy:writes=[out_word_7]
    ldr x<old>, [x0, #64] // @slothy:reads=[out_word_8]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #64] // @slothy:writes=[out_word_8]
    ldr x<old>, [x0, #72] // @slothy:reads=[out_word_9]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #72] // @slothy:writes=[out_word_9]
    ldr x<old>, [x0, #80] // @slothy:reads=[out_word_10]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #80] // @slothy:writes=[out_word_10]
    ldr x<old>, [x0, #88] // @slothy:reads=[out_word_11]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #88] // @slothy:writes=[out_word_11]
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    // Accumulate this product at bit 768; public propagation ends at limb 24.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
slothy_zone2_end:

// Leaf 3: A chunks (2,), B chunks (2,), coefficient 1.
slothy_zone3_begin:
    ldp x<a0>, x<a1>, [x1, #64]
    ldp x<a2>, x<a3>, [x1, #80]
    ldp x<b0>, x<b1>, [x2, #64]
    ldp x<b2>, x<b3>, [x2, #80]
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 512; public propagation ends at limb 24.
    ldr x<old>, [x0, #64] // @slothy:reads=[out_word_8]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #64] // @slothy:writes=[out_word_8]
    ldr x<old>, [x0, #72] // @slothy:reads=[out_word_9]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #72] // @slothy:writes=[out_word_9]
    ldr x<old>, [x0, #80] // @slothy:reads=[out_word_10]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #80] // @slothy:writes=[out_word_10]
    ldr x<old>, [x0, #88] // @slothy:reads=[out_word_11]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #88] // @slothy:writes=[out_word_11]
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    // Accumulate this product at bit 768; public propagation ends at limb 25.
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    // Accumulate this product at bit 1024; public propagation ends at limb 25.
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    // Accumulate this product at bit 1280; public propagation ends at limb 28.
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adc x<old>, x<old>, x<high3>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
slothy_zone3_end:

// Leaf 4: A chunks (3,), B chunks (3,), coefficient 1.
slothy_zone4_begin:
    ldp x<a0>, x<a1>, [x1, #96]
    ldp x<a2>, x<a3>, [x1, #112]
    ldp x<b0>, x<b1>, [x2, #96]
    ldp x<b2>, x<b3>, [x2, #112]
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 768; public propagation ends at limb 29.
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    // Accumulate this product at bit 1024; public propagation ends at limb 29.
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, xzr
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    // Accumulate this product at bit 1280; public propagation ends at limb 29.
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, x<high3>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adc x<old>, x<old>, xzr
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    // Accumulate this product at bit 1536; public propagation ends at limb 32.
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adds x<old>, x<old>, x<low0>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<low1>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<low2>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, x<low3>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adcs x<old>, x<old>, x<high0>
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    ldr x<old>, [x0, #232] // @slothy:reads=[out_word_29]
    adcs x<old>, x<old>, x<high1>
    str x<old>, [x0, #232] // @slothy:writes=[out_word_29]
    ldr x<old>, [x0, #240] // @slothy:reads=[out_word_30]
    adcs x<old>, x<old>, x<high2>
    str x<old>, [x0, #240] // @slothy:writes=[out_word_30]
    ldr x<old>, [x0, #248] // @slothy:reads=[out_word_31]
    adc x<old>, x<old>, x<high3>
    str x<old>, [x0, #248] // @slothy:writes=[out_word_31]
slothy_zone4_end:

// Leaf 5: A chunks (3, 2), B chunks (3, 2), coefficient -1.
slothy_zone5_begin:
    // Form the exact absolute 256-bit difference of input chunks 3 and 2.
    ldr x<read_hi>, [x1, #96]
    ldr x<read_lo>, [x1, #64]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #104]
    ldr x<read_lo>, [x1, #72]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #112]
    ldr x<read_lo>, [x1, #80]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #120]
    ldr x<read_lo>, [x1, #88]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 3 and 2.
    ldr x<read_hi>, [x2, #96]
    ldr x<read_lo>, [x2, #64]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #104]
    ldr x<read_lo>, [x2, #72]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #112]
    ldr x<read_lo>, [x2, #80]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #120]
    ldr x<read_lo>, [x2, #88]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    ldr x<old>, [x0, #232] // @slothy:reads=[out_word_29]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232] // @slothy:writes=[out_word_29]
    ldr x<old>, [x0, #240] // @slothy:reads=[out_word_30]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240] // @slothy:writes=[out_word_30]
    ldr x<old>, [x0, #248] // @slothy:reads=[out_word_31]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248] // @slothy:writes=[out_word_31]
    // Accumulate this product at bit 1280; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    ldr x<old>, [x0, #232] // @slothy:reads=[out_word_29]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232] // @slothy:writes=[out_word_29]
    ldr x<old>, [x0, #240] // @slothy:reads=[out_word_30]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240] // @slothy:writes=[out_word_30]
    ldr x<old>, [x0, #248] // @slothy:reads=[out_word_31]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248] // @slothy:writes=[out_word_31]
slothy_zone5_end:

// Leaf 6: A chunks (2, 0), B chunks (2, 0), coefficient -1.
slothy_zone6_begin:
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x1, #64]
    ldr x<read_lo>, [x1, #0]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #72]
    ldr x<read_lo>, [x1, #8]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #80]
    ldr x<read_lo>, [x1, #16]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #88]
    ldr x<read_lo>, [x1, #24]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x2, #64]
    ldr x<read_lo>, [x2, #0]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #72]
    ldr x<read_lo>, [x2, #8]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #80]
    ldr x<read_lo>, [x2, #16]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #88]
    ldr x<read_lo>, [x2, #24]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 512; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #64] // @slothy:reads=[out_word_8]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #64] // @slothy:writes=[out_word_8]
    ldr x<old>, [x0, #72] // @slothy:reads=[out_word_9]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #72] // @slothy:writes=[out_word_9]
    ldr x<old>, [x0, #80] // @slothy:reads=[out_word_10]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #80] // @slothy:writes=[out_word_10]
    ldr x<old>, [x0, #88] // @slothy:reads=[out_word_11]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #88] // @slothy:writes=[out_word_11]
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    ldr x<old>, [x0, #232] // @slothy:reads=[out_word_29]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232] // @slothy:writes=[out_word_29]
    ldr x<old>, [x0, #240] // @slothy:reads=[out_word_30]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240] // @slothy:writes=[out_word_30]
    ldr x<old>, [x0, #248] // @slothy:reads=[out_word_31]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248] // @slothy:writes=[out_word_31]
slothy_zone6_end:

// Leaf 7: A chunks (2, 0), B chunks (3, 1), coefficient -1.
slothy_zone7_begin:
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x1, #64]
    ldr x<read_lo>, [x1, #0]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #72]
    ldr x<read_lo>, [x1, #8]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #80]
    ldr x<read_lo>, [x1, #16]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #88]
    ldr x<read_lo>, [x1, #24]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x2, #96]
    ldr x<read_lo>, [x2, #32]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #104]
    ldr x<read_lo>, [x2, #40]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #112]
    ldr x<read_lo>, [x2, #48]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #120]
    ldr x<read_lo>, [x2, #56]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    ldr x<old>, [x0, #232] // @slothy:reads=[out_word_29]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232] // @slothy:writes=[out_word_29]
    ldr x<old>, [x0, #240] // @slothy:reads=[out_word_30]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240] // @slothy:writes=[out_word_30]
    ldr x<old>, [x0, #248] // @slothy:reads=[out_word_31]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248] // @slothy:writes=[out_word_31]
slothy_zone7_end:

// Leaf 8: A chunks (3, 1), B chunks (2, 0), coefficient -1.
slothy_zone8_begin:
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x1, #96]
    ldr x<read_lo>, [x1, #32]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #104]
    ldr x<read_lo>, [x1, #40]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #112]
    ldr x<read_lo>, [x1, #48]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #120]
    ldr x<read_lo>, [x1, #56]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 2 and 0.
    ldr x<read_hi>, [x2, #64]
    ldr x<read_lo>, [x2, #0]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #72]
    ldr x<read_lo>, [x2, #8]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #80]
    ldr x<read_lo>, [x2, #16]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #88]
    ldr x<read_lo>, [x2, #24]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 768; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #96] // @slothy:reads=[out_word_12]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #96] // @slothy:writes=[out_word_12]
    ldr x<old>, [x0, #104] // @slothy:reads=[out_word_13]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #104] // @slothy:writes=[out_word_13]
    ldr x<old>, [x0, #112] // @slothy:reads=[out_word_14]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #112] // @slothy:writes=[out_word_14]
    ldr x<old>, [x0, #120] // @slothy:reads=[out_word_15]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #120] // @slothy:writes=[out_word_15]
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    ldr x<old>, [x0, #232] // @slothy:reads=[out_word_29]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232] // @slothy:writes=[out_word_29]
    ldr x<old>, [x0, #240] // @slothy:reads=[out_word_30]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240] // @slothy:writes=[out_word_30]
    ldr x<old>, [x0, #248] // @slothy:reads=[out_word_31]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248] // @slothy:writes=[out_word_31]
slothy_zone8_end:

// Leaf 9: A chunks (3, 1), B chunks (3, 1), coefficient -1.
slothy_zone9_begin:
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x1, #96]
    ldr x<read_lo>, [x1, #32]
    subs x<a0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #104]
    ldr x<read_lo>, [x1, #40]
    sbcs x<a1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #112]
    ldr x<read_lo>, [x1, #48]
    sbcs x<a2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x1, #120]
    ldr x<read_lo>, [x1, #56]
    sbcs x<a3>, x<read_hi>, x<read_lo>
    csetm x<outer_a_sign>, cc
    eor x<a0>, x<a0>, x<outer_a_sign>
    eor x<a1>, x<a1>, x<outer_a_sign>
    eor x<a2>, x<a2>, x<outer_a_sign>
    eor x<a3>, x<a3>, x<outer_a_sign>
    and x<outer_bit>, x<outer_a_sign>, #1
    adds x<a0>, x<a0>, x<outer_bit>
    adcs x<a1>, x<a1>, xzr
    adcs x<a2>, x<a2>, xzr
    adc x<a3>, x<a3>, xzr
    // Form the exact absolute 256-bit difference of input chunks 3 and 1.
    ldr x<read_hi>, [x2, #96]
    ldr x<read_lo>, [x2, #32]
    subs x<b0>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #104]
    ldr x<read_lo>, [x2, #40]
    sbcs x<b1>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #112]
    ldr x<read_lo>, [x2, #48]
    sbcs x<b2>, x<read_hi>, x<read_lo>
    ldr x<read_hi>, [x2, #120]
    ldr x<read_lo>, [x2, #56]
    sbcs x<b3>, x<read_hi>, x<read_lo>
    csetm x<outer_b_sign>, cc
    eor x<b0>, x<b0>, x<outer_b_sign>
    eor x<b1>, x<b1>, x<outer_b_sign>
    eor x<b2>, x<b2>, x<outer_b_sign>
    eor x<b3>, x<b3>, x<outer_b_sign>
    and x<outer_bit>, x<outer_b_sign>, #1
    adds x<b0>, x<b0>, x<outer_bit>
    adcs x<b1>, x<b1>, xzr
    adcs x<b2>, x<b2>, xzr
    adc x<b3>, x<b3>, xzr
    eon x<outer_negative>, x<outer_a_sign>, x<outer_b_sign>
    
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
    adds x<low2>, x<low2>, x<cross0>
    adcs x<low3>, x<low3>, x<cross1>
    adcs x<high0>, x<high0>, x<cross2>
    adcs x<high1>, x<high1>, x<cross3>
    adcs x<high2>, x<high2>, x<cross4>
    adc x<high3>, x<high3>, xzr
    // Accumulate this product at bit 1024; public propagation ends at limb 32.
    adds xzr, x<outer_negative>, #1
    ldr x<old>, [x0, #128] // @slothy:reads=[out_word_16]
    eor x<signed_digit>, x<low0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #128] // @slothy:writes=[out_word_16]
    ldr x<old>, [x0, #136] // @slothy:reads=[out_word_17]
    eor x<signed_digit>, x<low1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #136] // @slothy:writes=[out_word_17]
    ldr x<old>, [x0, #144] // @slothy:reads=[out_word_18]
    eor x<signed_digit>, x<low2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #144] // @slothy:writes=[out_word_18]
    ldr x<old>, [x0, #152] // @slothy:reads=[out_word_19]
    eor x<signed_digit>, x<low3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #152] // @slothy:writes=[out_word_19]
    ldr x<old>, [x0, #160] // @slothy:reads=[out_word_20]
    eor x<signed_digit>, x<high0>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #160] // @slothy:writes=[out_word_20]
    ldr x<old>, [x0, #168] // @slothy:reads=[out_word_21]
    eor x<signed_digit>, x<high1>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #168] // @slothy:writes=[out_word_21]
    ldr x<old>, [x0, #176] // @slothy:reads=[out_word_22]
    eor x<signed_digit>, x<high2>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #176] // @slothy:writes=[out_word_22]
    ldr x<old>, [x0, #184] // @slothy:reads=[out_word_23]
    eor x<signed_digit>, x<high3>, x<outer_negative>
    adcs x<old>, x<old>, x<signed_digit>
    str x<old>, [x0, #184] // @slothy:writes=[out_word_23]
    ldr x<old>, [x0, #192] // @slothy:reads=[out_word_24]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #192] // @slothy:writes=[out_word_24]
    ldr x<old>, [x0, #200] // @slothy:reads=[out_word_25]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #200] // @slothy:writes=[out_word_25]
    ldr x<old>, [x0, #208] // @slothy:reads=[out_word_26]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #208] // @slothy:writes=[out_word_26]
    ldr x<old>, [x0, #216] // @slothy:reads=[out_word_27]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #216] // @slothy:writes=[out_word_27]
    ldr x<old>, [x0, #224] // @slothy:reads=[out_word_28]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #224] // @slothy:writes=[out_word_28]
    ldr x<old>, [x0, #232] // @slothy:reads=[out_word_29]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #232] // @slothy:writes=[out_word_29]
    ldr x<old>, [x0, #240] // @slothy:reads=[out_word_30]
    adcs x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #240] // @slothy:writes=[out_word_30]
    ldr x<old>, [x0, #248] // @slothy:reads=[out_word_31]
    adc x<old>, x<old>, x<outer_negative>
    str x<old>, [x0, #248] // @slothy:writes=[out_word_31]
slothy_zone9_end:
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
