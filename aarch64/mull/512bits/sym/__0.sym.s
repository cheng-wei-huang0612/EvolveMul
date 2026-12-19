// @id: mull_512bits__0
// @tags: comba, scalar, radix64, streamed-inputs
// @parent:
// @note: Full 512x512-bit Comba product with streamed A limbs and register-resident B limbs.

// ABI: x0 = out[16], x1 = a[8], x2 = b[8]; uint64_t limbs.
// Little-endian limbs; eight-byte alignment; disjoint buffers; inputs preserved.
.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
slothy_zone0_begin:
    // Load B once. Stream A directly from its public, fixed offsets.
    ldp x<b0>, x<b1>, [x2, #0]
    ldp x<b2>, x<b3>, [x2, #16]
    ldp x<b4>, x<b5>, [x2, #32]
    ldp x<b6>, x<b7>, [x2, #48]

    // c0 + 2^64*c1 + 2^128*c2 holds the unfinished column sum.
    mov x<c0>, #0
    mov x<c1>, #0
    mov x<c2>, #0

    // Column 0: a[i]*b[j] for i+j=0, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #0]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 1: a[i]*b[j] for i+j=1, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #8]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 2: a[i]*b[j] for i+j=2, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #16]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 3: a[i]*b[j] for i+j=3, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #24]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 4: a[i]*b[j] for i+j=4, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #32]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 5: a[i]*b[j] for i+j=5, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #40]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 6: a[i]*b[j] for i+j=6, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #48]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 7: a[i]*b[j] for i+j=7, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #0]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b0>
    umulh x<hi>, x<a>, x<b0>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #56]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 8: a[i]*b[j] for i+j=8, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #8]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b1>
    umulh x<hi>, x<a>, x<b1>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #64]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 9: a[i]*b[j] for i+j=9, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #16]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b2>
    umulh x<hi>, x<a>, x<b2>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #72]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 10: a[i]*b[j] for i+j=10, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #24]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b3>
    umulh x<hi>, x<a>, x<b3>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #80]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 11: a[i]*b[j] for i+j=11, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #32]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b4>
    umulh x<hi>, x<a>, x<b4>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #88]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 12: a[i]*b[j] for i+j=12, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #40]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b5>
    umulh x<hi>, x<a>, x<b5>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #96]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 13: a[i]*b[j] for i+j=13, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #48]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b6>
    umulh x<hi>, x<a>, x<b6>
    adds x<c0>, x<c0>, x<lo>
    adcs x<c1>, x<c1>, x<hi>
    adc x<c2>, x<c2>, xzr
    str x<c0>, [x0, #104]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>

    // Column 14: a[i]*b[j] for i+j=14, plus incoming carry.
    // At most 8 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #56]
    mul x<lo>, x<a>, x<b7>
    umulh x<hi>, x<a>, x<b7>
    adds x<c0>, x<c0>, x<lo>
    adc x<c1>, x<c1>, x<hi>
    str x<c0>, [x0, #112]
    str x<c1>, [x0, #120]
slothy_zone0_end:
    ret
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
