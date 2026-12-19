// @id: mull_256bits__1
// @tags: schoolbook, scalar, radix64, split-carry, high-first
// @parent: mull_256bits__0
// @note: Row schoolbook with high-half products issued first.

// ABI: x0 = uint64_t out[8], x1 = const uint64_t a[4], x2 = const uint64_t b[4].
// Buffers must not overlap. Little-endian 64-bit limbs; no data-dependent control flow.
.text
.p2align 6
.global mul256
.type mul256, %function
mul256:
slothy_zone0_begin:
    // Load all four little-endian limbs of each operand.
    ldp x<a0>, x<a1>, [x1, #0]
    ldp x<b0>, x<b1>, [x2, #0]
    ldp x<a2>, x<a3>, [x1, #16]
    ldp x<b2>, x<b3>, [x2, #16]
    
    // Row 0: a[0] * b[0..3], shifted by 0 bits.
    // Merge low halves first; MUL and UMULH preserve the carry flag.
    umulh x<h0>, x<a0>, x<b0>
    mul x<r0>, x<a0>, x<b0>
    umulh x<h1>, x<a0>, x<b1>
    mul x<r1>, x<a0>, x<b1>
    adds x<r1>, x<r1>, x<h0>
    umulh x<h2>, x<a0>, x<b2>
    mul x<r2>, x<a0>, x<b2>
    adcs x<r2>, x<r2>, x<h1>
    umulh x<h3>, x<a0>, x<b3>
    mul x<r3>, x<a0>, x<b3>
    adcs x<r3>, x<r3>, x<h2>
    adc x<r4>, x<h3>, xzr
    str x<r0>, [x0, #0]
    
    // Row 1: a[1] * b[0..3], shifted by 64 bits.
    // Merge low halves first; MUL and UMULH preserve the carry flag.
    umulh x<h0>, x<a1>, x<b0>
    mul x<lo>, x<a1>, x<b0>
    adds x<r1>, x<r1>, x<lo>
    umulh x<h1>, x<a1>, x<b1>
    mul x<lo>, x<a1>, x<b1>
    adcs x<r2>, x<r2>, x<lo>
    umulh x<h2>, x<a1>, x<b2>
    mul x<lo>, x<a1>, x<b2>
    adcs x<r3>, x<r3>, x<lo>
    umulh x<h3>, x<a1>, x<b3>
    mul x<lo>, x<a1>, x<b3>
    adcs x<r4>, x<r4>, x<lo>
    adc x<r5>, xzr, xzr
    // Add high halves one limb above their corresponding low halves.
    adds x<r2>, x<r2>, x<h0>
    adcs x<r3>, x<r3>, x<h1>
    adcs x<r4>, x<r4>, x<h2>
    adc x<r5>, x<r5>, x<h3>
    str x<r1>, [x0, #8]
    
    // Row 2: a[2] * b[0..3], shifted by 128 bits.
    // Merge low halves first; MUL and UMULH preserve the carry flag.
    umulh x<h0>, x<a2>, x<b0>
    mul x<lo>, x<a2>, x<b0>
    adds x<r2>, x<r2>, x<lo>
    umulh x<h1>, x<a2>, x<b1>
    mul x<lo>, x<a2>, x<b1>
    adcs x<r3>, x<r3>, x<lo>
    umulh x<h2>, x<a2>, x<b2>
    mul x<lo>, x<a2>, x<b2>
    adcs x<r4>, x<r4>, x<lo>
    umulh x<h3>, x<a2>, x<b3>
    mul x<lo>, x<a2>, x<b3>
    adcs x<r5>, x<r5>, x<lo>
    adc x<r6>, xzr, xzr
    // Add high halves one limb above their corresponding low halves.
    adds x<r3>, x<r3>, x<h0>
    adcs x<r4>, x<r4>, x<h1>
    adcs x<r5>, x<r5>, x<h2>
    adc x<r6>, x<r6>, x<h3>
    str x<r2>, [x0, #16]
    
    // Row 3: a[3] * b[0..3], shifted by 192 bits.
    // Merge low halves first; MUL and UMULH preserve the carry flag.
    umulh x<h0>, x<a3>, x<b0>
    mul x<lo>, x<a3>, x<b0>
    adds x<r3>, x<r3>, x<lo>
    umulh x<h1>, x<a3>, x<b1>
    mul x<lo>, x<a3>, x<b1>
    adcs x<r4>, x<r4>, x<lo>
    umulh x<h2>, x<a3>, x<b2>
    mul x<lo>, x<a3>, x<b2>
    adcs x<r5>, x<r5>, x<lo>
    umulh x<h3>, x<a3>, x<b3>
    mul x<lo>, x<a3>, x<b3>
    adcs x<r6>, x<r6>, x<lo>
    adc x<r7>, xzr, xzr
    // Add high halves one limb above their corresponding low halves.
    adds x<r4>, x<r4>, x<h0>
    adcs x<r5>, x<r5>, x<h1>
    adcs x<r6>, x<r6>, x<h2>
    adc x<r7>, x<r7>, x<h3>
    str x<r3>, [x0, #24]
    stp x<r4>, x<r5>, [x0, #32]
    stp x<r6>, x<r7>, [x0, #48]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
