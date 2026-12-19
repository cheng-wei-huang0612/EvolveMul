// @id: mull_1024bits__0
// @tags: comba, scalar, radix64, streamed-inputs
// @parent:
// @note: Full 1024x1024-bit Comba product with both operands streamed from fixed offsets.

// ABI: x0 = out[32], x1 = a[16], x2 = b[16]; uint64_t limbs.
// Little-endian limbs; eight-byte alignment; disjoint buffers; inputs preserved.

// This allocation macro is expanded before real-instruction scheduling.
// c0:c1:c2 accumulates one full product. All nine GPR arguments are distinct.
.macro COMBA_ACC c0, c1, c2, a, b, lo, hi, ap, bp, ai, bi // @slothy:no-unfold
    ldr \a, [\ap, \ai]
    ldr \b, [\bp, \bi]
    mul \lo, \a, \b
    umulh \hi, \a, \b
    adds \c0, \c0, \lo
    adcs \c1, \c1, \hi
    adc \c2, \c2, xzr
.endm

.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
slothy_zone0_begin:
    // Stream both operands to keep register pressure independent of input size.

    // c0 + 2^64*c1 + 2^128*c2 holds the unfinished column sum.
    mov x<c0>, #0
    mov x<c1>, #0
    mov x<c2>, #0

    // Column 0: a[i]*b[j] for i+j=0, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #0
    str x<c0>, [x0, #0]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 1: a[i]*b[j] for i+j=1, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #0
    str x<c0>, [x0, #8]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 2: a[i]*b[j] for i+j=2, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #0
    str x<c0>, [x0, #16]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 3: a[i]*b[j] for i+j=3, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #0
    str x<c0>, [x0, #24]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 4: a[i]*b[j] for i+j=4, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #0
    str x<c0>, [x0, #32]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 5: a[i]*b[j] for i+j=5, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #0
    str x<c0>, [x0, #40]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 6: a[i]*b[j] for i+j=6, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #0
    str x<c0>, [x0, #48]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 7: a[i]*b[j] for i+j=7, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #0
    str x<c0>, [x0, #56]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 8: a[i]*b[j] for i+j=8, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #0
    str x<c0>, [x0, #64]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 9: a[i]*b[j] for i+j=9, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #0
    str x<c0>, [x0, #72]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 10: a[i]*b[j] for i+j=10, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #0
    str x<c0>, [x0, #80]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 11: a[i]*b[j] for i+j=11, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #0
    str x<c0>, [x0, #88]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 12: a[i]*b[j] for i+j=12, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #0
    str x<c0>, [x0, #96]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 13: a[i]*b[j] for i+j=13, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #0
    str x<c0>, [x0, #104]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 14: a[i]*b[j] for i+j=14, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #0
    str x<c0>, [x0, #112]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 15: a[i]*b[j] for i+j=15, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #8
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #0
    str x<c0>, [x0, #120]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 16: a[i]*b[j] for i+j=16, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #16
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #8
    str x<c0>, [x0, #128]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 17: a[i]*b[j] for i+j=17, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #24
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #16
    str x<c0>, [x0, #136]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 18: a[i]*b[j] for i+j=18, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #32
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #24
    str x<c0>, [x0, #144]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 19: a[i]*b[j] for i+j=19, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #40
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #32
    str x<c0>, [x0, #152]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 20: a[i]*b[j] for i+j=20, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #48
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #40
    str x<c0>, [x0, #160]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 21: a[i]*b[j] for i+j=21, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #56
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #48
    str x<c0>, [x0, #168]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 22: a[i]*b[j] for i+j=22, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #64
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #56
    str x<c0>, [x0, #176]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 23: a[i]*b[j] for i+j=23, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #72
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #64
    str x<c0>, [x0, #184]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 24: a[i]*b[j] for i+j=24, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #80
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #72
    str x<c0>, [x0, #192]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 25: a[i]*b[j] for i+j=25, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #88
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #80
    str x<c0>, [x0, #200]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 26: a[i]*b[j] for i+j=26, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #96
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #88
    str x<c0>, [x0, #208]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 27: a[i]*b[j] for i+j=27, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #104
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #96
    str x<c0>, [x0, #216]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 28: a[i]*b[j] for i+j=28, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #112
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #104
    str x<c0>, [x0, #224]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>
    mov x<c2>, #0

    // Column 29: a[i]*b[j] for i+j=29, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #120
    COMBA_ACC x<c0>, x<c1>, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #112
    str x<c0>, [x0, #232]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x<c0>, x<c1>
    mov x<c1>, x<c2>

    // Column 30: a[i]*b[j] for i+j=30, plus incoming carry.
    // At most 16 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #120]
    ldr x<b>, [x2, #120]
    mul x<lo>, x<a>, x<b>
    umulh x<hi>, x<a>, x<b>
    adds x<c0>, x<c0>, x<lo>
    adc x<c1>, x<c1>, x<hi>
    str x<c0>, [x0, #240]
    str x<c1>, [x0, #248]
slothy_zone0_end:
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
