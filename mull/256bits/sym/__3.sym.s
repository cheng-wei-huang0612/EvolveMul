// @id: mull_256bits__3
// @tags: comba, scalar, radix64, reversed-products
// @parent: mull_256bits__2
// @note: Comba with reversed product order within each column.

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
    // c0 + 2^64*c1 + 2^128*c2 holds the unfinished column sum.
    
    // Column 0: sum a[i]*b[j] for i+j=0, plus the previous carry.
    mul x<lo>, x<a0>, x<b0>
    umulh x<hi>, x<a0>, x<b0>
    mov x<c0>, x<lo>
    mov x<c1>, x<hi>
    mov x<c2>, #0
    str x<c0>, [x0, #0]
    // Emit the low limb and carry the upper two limbs into the next column.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0
    
    // Column 1: sum a[i]*b[j] for i+j=1, plus the previous carry.
    mul x<lo>, x<a1>, x<b0>
    umulh x<hi>, x<a1>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a0>, x<b1>
    umulh x<hi>, x<a0>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #8]
    // Emit the low limb and carry the upper two limbs into the next column.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0
    
    // Column 2: sum a[i]*b[j] for i+j=2, plus the previous carry.
    mul x<lo>, x<a2>, x<b0>
    umulh x<hi>, x<a2>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a1>, x<b1>
    umulh x<hi>, x<a1>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a0>, x<b2>
    umulh x<hi>, x<a0>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #16]
    // Emit the low limb and carry the upper two limbs into the next column.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0
    
    // Column 3: sum a[i]*b[j] for i+j=3, plus the previous carry.
    mul x<lo>, x<a3>, x<b0>
    umulh x<hi>, x<a3>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a2>, x<b1>
    umulh x<hi>, x<a2>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a1>, x<b2>
    umulh x<hi>, x<a1>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a0>, x<b3>
    umulh x<hi>, x<a0>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #24]
    // Emit the low limb and carry the upper two limbs into the next column.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0
    
    // Column 4: sum a[i]*b[j] for i+j=4, plus the previous carry.
    mul x<lo>, x<a3>, x<b1>
    umulh x<hi>, x<a3>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a2>, x<b2>
    umulh x<hi>, x<a2>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a1>, x<b3>
    umulh x<hi>, x<a1>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #32]
    // Emit the low limb and carry the upper two limbs into the next column.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0
    
    // Column 5: sum a[i]*b[j] for i+j=5, plus the previous carry.
    mul x<lo>, x<a3>, x<b2>
    umulh x<hi>, x<a3>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    mul x<lo>, x<a2>, x<b3>
    umulh x<hi>, x<a2>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #40]
    // Emit the low limb and carry the upper two limbs into the next column.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0
    
    // Column 6: sum a[i]*b[j] for i+j=6, plus the previous carry.
    mul x<lo>, x<a3>, x<b3>
    umulh x<hi>, x<a3>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #48]
    str x<c1>, [x0, #56]
slothy_zone0_end:
    ret
.size mul256, .-mul256
.section .note.GNU-stack,"",%progbits
