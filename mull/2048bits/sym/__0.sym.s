// @id: mull_2048bits__0
// @tags: comba, scalar, radix64, streamed-inputs
// @parent:
// @note: Full 2048x2048-bit Comba product with both operands streamed from fixed offsets.

// ABI: x0 = out[64], x1 = a[32], x2 = b[32]; uint64_t limbs.
// Little-endian limbs; eight-byte alignment; disjoint buffers; inputs preserved.
// @region-live-gprs: x3, x4
// Each group of four columns passes the two carry limbs to the next group.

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
.global mul2048
.type mul2048, %function
mul2048:
slothy_zone0_begin:
    // Stream both operands to keep register pressure independent of input size.

    // c0 + 2^64*c1 + 2^128*c2 holds the unfinished column sum.
    mov x3, #0
    mov x4, #0
    mov x<c2>, #0

    // Column 0: a[i]*b[j] for i+j=0, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #0
    str x3, [x0, #0]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 1: a[i]*b[j] for i+j=1, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #0
    str x3, [x0, #8]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 2: a[i]*b[j] for i+j=2, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #0
    str x3, [x0, #16]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 3: a[i]*b[j] for i+j=3, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #0
    str x3, [x0, #24]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone0_end:

slothy_zone1_begin:
    mov x<c2>, #0

    // Column 4: a[i]*b[j] for i+j=4, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #0
    str x3, [x0, #32]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 5: a[i]*b[j] for i+j=5, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #0
    str x3, [x0, #40]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 6: a[i]*b[j] for i+j=6, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #0
    str x3, [x0, #48]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 7: a[i]*b[j] for i+j=7, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #0
    str x3, [x0, #56]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone1_end:

slothy_zone2_begin:
    mov x<c2>, #0

    // Column 8: a[i]*b[j] for i+j=8, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #0
    str x3, [x0, #64]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 9: a[i]*b[j] for i+j=9, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #0
    str x3, [x0, #72]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 10: a[i]*b[j] for i+j=10, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #0
    str x3, [x0, #80]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 11: a[i]*b[j] for i+j=11, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #0
    str x3, [x0, #88]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone2_end:

slothy_zone3_begin:
    mov x<c2>, #0

    // Column 12: a[i]*b[j] for i+j=12, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #0
    str x3, [x0, #96]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 13: a[i]*b[j] for i+j=13, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #0
    str x3, [x0, #104]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 14: a[i]*b[j] for i+j=14, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #0
    str x3, [x0, #112]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 15: a[i]*b[j] for i+j=15, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #0
    str x3, [x0, #120]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone3_end:

slothy_zone4_begin:
    mov x<c2>, #0

    // Column 16: a[i]*b[j] for i+j=16, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #0
    str x3, [x0, #128]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 17: a[i]*b[j] for i+j=17, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #0
    str x3, [x0, #136]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 18: a[i]*b[j] for i+j=18, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #0
    str x3, [x0, #144]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 19: a[i]*b[j] for i+j=19, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #0
    str x3, [x0, #152]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone4_end:

slothy_zone5_begin:
    mov x<c2>, #0

    // Column 20: a[i]*b[j] for i+j=20, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #0
    str x3, [x0, #160]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 21: a[i]*b[j] for i+j=21, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #0
    str x3, [x0, #168]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 22: a[i]*b[j] for i+j=22, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #0
    str x3, [x0, #176]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 23: a[i]*b[j] for i+j=23, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #0
    str x3, [x0, #184]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone5_end:

slothy_zone6_begin:
    mov x<c2>, #0

    // Column 24: a[i]*b[j] for i+j=24, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #0
    str x3, [x0, #192]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 25: a[i]*b[j] for i+j=25, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #0
    str x3, [x0, #200]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 26: a[i]*b[j] for i+j=26, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #0
    str x3, [x0, #208]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 27: a[i]*b[j] for i+j=27, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #0
    str x3, [x0, #216]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone6_end:

slothy_zone7_begin:
    mov x<c2>, #0

    // Column 28: a[i]*b[j] for i+j=28, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #0
    str x3, [x0, #224]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 29: a[i]*b[j] for i+j=29, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #0
    str x3, [x0, #232]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 30: a[i]*b[j] for i+j=30, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #0
    str x3, [x0, #240]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 31: a[i]*b[j] for i+j=31, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #0, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #8
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #0
    str x3, [x0, #248]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone7_end:

slothy_zone8_begin:
    mov x<c2>, #0

    // Column 32: a[i]*b[j] for i+j=32, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #8, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #16
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #8
    str x3, [x0, #256]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 33: a[i]*b[j] for i+j=33, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #16, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #24
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #16
    str x3, [x0, #264]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 34: a[i]*b[j] for i+j=34, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #24, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #32
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #24
    str x3, [x0, #272]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 35: a[i]*b[j] for i+j=35, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #32, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #40
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #32
    str x3, [x0, #280]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone8_end:

slothy_zone9_begin:
    mov x<c2>, #0

    // Column 36: a[i]*b[j] for i+j=36, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #40, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #48
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #40
    str x3, [x0, #288]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 37: a[i]*b[j] for i+j=37, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #48, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #56
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #48
    str x3, [x0, #296]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 38: a[i]*b[j] for i+j=38, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #56, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #64
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #56
    str x3, [x0, #304]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 39: a[i]*b[j] for i+j=39, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #64, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #72
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #64
    str x3, [x0, #312]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone9_end:

slothy_zone10_begin:
    mov x<c2>, #0

    // Column 40: a[i]*b[j] for i+j=40, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #72, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #80
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #72
    str x3, [x0, #320]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 41: a[i]*b[j] for i+j=41, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #80, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #88
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #80
    str x3, [x0, #328]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 42: a[i]*b[j] for i+j=42, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #88, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #96
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #88
    str x3, [x0, #336]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 43: a[i]*b[j] for i+j=43, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #96, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #104
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #96
    str x3, [x0, #344]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone10_end:

slothy_zone11_begin:
    mov x<c2>, #0

    // Column 44: a[i]*b[j] for i+j=44, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #104, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #112
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #104
    str x3, [x0, #352]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 45: a[i]*b[j] for i+j=45, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #112, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #120
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #112
    str x3, [x0, #360]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 46: a[i]*b[j] for i+j=46, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #120, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #128
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #120
    str x3, [x0, #368]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 47: a[i]*b[j] for i+j=47, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #128, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #136
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #128
    str x3, [x0, #376]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone11_end:

slothy_zone12_begin:
    mov x<c2>, #0

    // Column 48: a[i]*b[j] for i+j=48, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #136, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #144
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #136
    str x3, [x0, #384]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 49: a[i]*b[j] for i+j=49, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #144, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #152
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #144
    str x3, [x0, #392]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 50: a[i]*b[j] for i+j=50, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #152, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #160
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #152
    str x3, [x0, #400]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 51: a[i]*b[j] for i+j=51, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #160, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #168
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #160
    str x3, [x0, #408]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone12_end:

slothy_zone13_begin:
    mov x<c2>, #0

    // Column 52: a[i]*b[j] for i+j=52, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #168, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #176
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #168
    str x3, [x0, #416]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 53: a[i]*b[j] for i+j=53, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #176, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #184
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #176
    str x3, [x0, #424]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 54: a[i]*b[j] for i+j=54, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #184, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #192
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #184
    str x3, [x0, #432]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 55: a[i]*b[j] for i+j=55, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #192, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #200
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #192
    str x3, [x0, #440]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone13_end:

slothy_zone14_begin:
    mov x<c2>, #0

    // Column 56: a[i]*b[j] for i+j=56, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #200, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #208
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #200
    str x3, [x0, #448]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 57: a[i]*b[j] for i+j=57, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #208, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #216
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #208
    str x3, [x0, #456]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 58: a[i]*b[j] for i+j=58, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #216, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #224
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #216
    str x3, [x0, #464]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 59: a[i]*b[j] for i+j=59, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #224, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #232
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #224
    str x3, [x0, #472]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
slothy_zone14_end:

slothy_zone15_begin:
    mov x<c2>, #0

    // Column 60: a[i]*b[j] for i+j=60, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #232, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #240
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #232
    str x3, [x0, #480]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>
    mov x<c2>, #0

    // Column 61: a[i]*b[j] for i+j=61, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #240, #248
    COMBA_ACC x3, x4, x<c2>, x<a>, x<b>, x<lo>, x<hi>, x1, x2, #248, #240
    str x3, [x0, #488]
    // Commit this limb and advance the carry by one radix-2^64 position.
    mov x3, x4
    mov x4, x<c2>

    // Column 62: a[i]*b[j] for i+j=62, plus incoming carry.
    // At most 32 products fit in the three-limb accumulator.
    ldr x<a>, [x1, #248]
    ldr x<b>, [x2, #248]
    mul x<lo>, x<a>, x<b>
    umulh x<hi>, x<a>, x<b>
    adds x3, x3, x<lo>
    adc x4, x4, x<hi>
    str x3, [x0, #496]
    str x4, [x0, #504]
slothy_zone15_end:
    ret
.size mul2048, .-mul2048
.section .note.GNU-stack,"",%progbits
