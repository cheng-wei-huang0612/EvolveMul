// @id: mull_1024bits__2
// @tags: comba, karatsuba, scalar, radix128, blocked-products, compact-workspace
// @parent: mull_1024bits__1
// @note: Radix-2^128 Comba with subtractive Karatsuba block products. Ten scratch GPRs avoid callee saves.

// ABI: x0 = out[32], x1 = a[16], x2 = b[16].
// Unsigned little-endian limbs; disjoint eight-byte-aligned buffers.
// Inputs are preserved. Public fixed offsets and branchless sign correction.
// A column has at most eight 256-bit products, fitting in 320 bits.

// Ten workspace limbs share dead input/sign slots across arithmetic phases.
// All 17 macro GPR arguments are distinct and fit in caller-saved registers.
.macro KARATSUBA128_COMPACT_ACC c0, c1, c2, c3, c4, w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, ap, bp, ai, bi // @slothy:no-unfold
    ldp \w0, \w1, [\ap, \ai]
    ldp \w2, \w3, [\bp, \bi]
    mul \w4, \w0, \w2
    umulh \w5, \w0, \w2
    mul \w6, \w1, \w3
    umulh \w7, \w1, \w3
    subs \w0, \w1, \w0
    csetm \w8, cc
    cneg \w0, \w0, cc
    subs \w2, \w3, \w2
    csetm \w9, cc
    cneg \w2, \w2, cc
    eon \w8, \w8, \w9
    mul \w1, \w0, \w2
    umulh \w3, \w0, \w2
    eor \w1, \w1, \w8
    eor \w3, \w3, \w8
    and \w9, \w8, #1
    adds \w1, \w1, \w9
    adcs \w3, \w3, xzr
    adc \w9, \w8, xzr
    adds \w1, \w1, \w4
    adcs \w3, \w3, \w5
    adc \w9, \w9, xzr
    adds \w1, \w1, \w6
    adcs \w3, \w3, \w7
    adc \w9, \w9, xzr
    adds \w5, \w5, \w1
    adcs \w6, \w6, \w3
    adc \w7, \w7, \w9
    adds \c0, \c0, \w4
    adcs \c1, \c1, \w5
    adcs \c2, \c2, \w6
    adcs \c3, \c3, \w7
    adc \c4, \c4, xzr
.endm

.text
.p2align 6
.global mul1024
.type mul1024, %function
mul1024:
slothy_zone0_begin:
    mov x<c0>, #0
    mov x<c1>, #0
    mov x<c2>, #0
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 0: sum A[i]*B[j] for i+j=0, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #0
    stp x<c0>, x<c1>, [x0, #0]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 1: sum A[i]*B[j] for i+j=1, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #16
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #0
    stp x<c0>, x<c1>, [x0, #16]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 2: sum A[i]*B[j] for i+j=2, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #32
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #16
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #0
    stp x<c0>, x<c1>, [x0, #32]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 3: sum A[i]*B[j] for i+j=3, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #48
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #32
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #16
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #0
    stp x<c0>, x<c1>, [x0, #48]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 4: sum A[i]*B[j] for i+j=4, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #64
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #48
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #32
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #16
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #0
    stp x<c0>, x<c1>, [x0, #64]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 5: sum A[i]*B[j] for i+j=5, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #80
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #64
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #48
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #32
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #16
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #0
    stp x<c0>, x<c1>, [x0, #80]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 6: sum A[i]*B[j] for i+j=6, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #96
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #80
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #64
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #48
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #32
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #16
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #0
    stp x<c0>, x<c1>, [x0, #96]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 7: sum A[i]*B[j] for i+j=7, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #112
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #96
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #80
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #64
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #48
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #32
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #16
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #0
    stp x<c0>, x<c1>, [x0, #112]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 8: sum A[i]*B[j] for i+j=8, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #112
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #96
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #80
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #64
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #48
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #32
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #16
    stp x<c0>, x<c1>, [x0, #128]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 9: sum A[i]*B[j] for i+j=9, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #112
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #96
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #80
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #64
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #48
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #32
    stp x<c0>, x<c1>, [x0, #144]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 10: sum A[i]*B[j] for i+j=10, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #112
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #96
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #80
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #64
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #48
    stp x<c0>, x<c1>, [x0, #160]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 11: sum A[i]*B[j] for i+j=11, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #112
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #96
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #80
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #64
    stp x<c0>, x<c1>, [x0, #176]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 12: sum A[i]*B[j] for i+j=12, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #112
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #96
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #80
    stp x<c0>, x<c1>, [x0, #192]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 13: sum A[i]*B[j] for i+j=13, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #96, #112
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #96
    stp x<c0>, x<c1>, [x0, #208]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 14: sum A[i]*B[j] for i+j=14, in radix 2^128.
    KARATSUBA128_COMPACT_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #112, #112
    stp x<c0>, x<c1>, [x0, #224]
    stp x<c2>, x<c3>, [x0, #240]
slothy_zone0_end:
    ret
.size mul1024, .-mul1024
.section .note.GNU-stack,"",%progbits
