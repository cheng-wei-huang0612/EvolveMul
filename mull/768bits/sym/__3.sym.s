// @id: mull_768bits__3
// @tags: comba, karatsuba, scalar, radix128, blocked-products, compact-workspace, additive
// @parent: mull_768bits__1
// @note: Radix-2^128 Comba with additive Karatsuba block products. Ten scratch GPRs avoid callee saves.

// ABI: x0 = out[24], x1 = a[12], x2 = b[12].
// Unsigned little-endian limbs; disjoint eight-byte-aligned buffers.
// Inputs are preserved. Public fixed offsets and branchless sign correction.
// A column has at most eight 256-bit products, fitting in 320 bits.

// Sum operands have 65 bits; masked cross terms recover the full 130-bit sum product.
// Subtract the diagonal products to obtain the exact nonnegative middle term.
.macro KARATSUBA128_ADDITIVE_ACC c0, c1, c2, c3, c4, w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, ap, bp, ai, bi // @slothy:no-unfold
    ldp \w0, \w1, [\ap, \ai]
    ldp \w2, \w3, [\bp, \bi]
    mul \w4, \w0, \w2
    umulh \w5, \w0, \w2
    mul \w6, \w1, \w3
    umulh \w7, \w1, \w3
    adds \w0, \w0, \w1
    csetm \w8, cs
    adds \w2, \w2, \w3
    csetm \w9, cs
    and \w1, \w0, \w9
    and \w3, \w2, \w8
    and \w9, \w8, \w9
    and \w9, \w9, #1
    mul \w8, \w0, \w2
    umulh \w0, \w0, \w2
    adds \w0, \w0, \w1
    adc \w9, \w9, xzr
    adds \w0, \w0, \w3
    adc \w9, \w9, xzr
    subs \w8, \w8, \w4
    sbcs \w0, \w0, \w5
    sbc \w9, \w9, xzr
    subs \w8, \w8, \w6
    sbcs \w0, \w0, \w7
    sbc \w9, \w9, xzr
    adds \w5, \w5, \w8
    adcs \w6, \w6, \w0
    adc \w7, \w7, \w9
    adds \c0, \c0, \w4
    adcs \c1, \c1, \w5
    adcs \c2, \c2, \w6
    adcs \c3, \c3, \w7
    adc \c4, \c4, xzr
.endm

.text
.p2align 6
.global mul768
.type mul768, %function
mul768:
slothy_zone0_begin:
    mov x<c0>, #0
    mov x<c1>, #0
    mov x<c2>, #0
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 0: sum A[i]*B[j] for i+j=0, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #0
    stp x<c0>, x<c1>, [x0, #0]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 1: sum A[i]*B[j] for i+j=1, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #16
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #0
    stp x<c0>, x<c1>, [x0, #16]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 2: sum A[i]*B[j] for i+j=2, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #32
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #16
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #0
    stp x<c0>, x<c1>, [x0, #32]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 3: sum A[i]*B[j] for i+j=3, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #48
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #32
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #16
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #0
    stp x<c0>, x<c1>, [x0, #48]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 4: sum A[i]*B[j] for i+j=4, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #64
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #48
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #32
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #16
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #0
    stp x<c0>, x<c1>, [x0, #64]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 5: sum A[i]*B[j] for i+j=5, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #0, #80
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #64
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #48
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #32
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #16
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #0
    stp x<c0>, x<c1>, [x0, #80]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 6: sum A[i]*B[j] for i+j=6, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #16, #80
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #64
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #48
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #32
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #16
    stp x<c0>, x<c1>, [x0, #96]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 7: sum A[i]*B[j] for i+j=7, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #32, #80
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #64
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #48
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #32
    stp x<c0>, x<c1>, [x0, #112]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 8: sum A[i]*B[j] for i+j=8, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #48, #80
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #64
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #48
    stp x<c0>, x<c1>, [x0, #128]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 9: sum A[i]*B[j] for i+j=9, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #64, #80
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #64
    stp x<c0>, x<c1>, [x0, #144]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 10: sum A[i]*B[j] for i+j=10, in radix 2^128.
    KARATSUBA128_ADDITIVE_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<w0>, x<w1>, x<w2>, x<w3>, x<w4>, x<w5>, x<w6>, x<w7>, x<w8>, x<w9>, x1, x2, #80, #80
    stp x<c0>, x<c1>, [x0, #160]
    stp x<c2>, x<c3>, [x0, #176]
slothy_zone0_end:
    ret
.size mul768, .-mul768
.section .note.GNU-stack,"",%progbits
