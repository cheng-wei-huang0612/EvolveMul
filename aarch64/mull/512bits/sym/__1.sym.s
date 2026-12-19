// @id: mull_512bits__1
// @tags: comba, karatsuba, scalar, radix128, blocked-products
// @parent: mull_512bits__0
// @note: Radix-2^128 Comba with subtractive Karatsuba block products.

// ABI: x0 = out[16], x1 = a[8], x2 = b[8].
// Unsigned little-endian limbs; disjoint eight-byte-aligned buffers.
// Inputs are preserved. Public fixed offsets and branchless sign correction.
// A column has at most eight 256-bit products, fitting in 320 bits.

// Each macro adds one exact 128x128 product to a five-limb accumulator.
// All 23 GPR arguments are distinct; scratch outputs have no live results.
.macro KARATSUBA128_ACC c0, c1, c2, c3, c4, a0, a1, b0, b1, p0, p1, p2, p3, da, db, sa, sb, mask, z0, z1, z2, ap, bp, ai, bi // @slothy:no-unfold
    ldp \a0, \a1, [\ap, \ai]
    ldp \b0, \b1, [\bp, \bi]
    mul \p0, \a0, \b0
    umulh \p1, \a0, \b0
    mul \p2, \a1, \b1
    umulh \p3, \a1, \b1
    subs \da, \a1, \a0
    csetm \sa, cc
    cneg \da, \da, cc
    subs \db, \b1, \b0
    csetm \sb, cc
    cneg \db, \db, cc
    eon \mask, \sa, \sb
    mul \z0, \da, \db
    umulh \z1, \da, \db
    eor \z0, \z0, \mask
    eor \z1, \z1, \mask
    and \sa, \mask, #1
    adds \z0, \z0, \sa
    adcs \z1, \z1, xzr
    adc \z2, \mask, xzr
    adds \z0, \z0, \p0
    adcs \z1, \z1, \p1
    adc \z2, \z2, xzr
    adds \z0, \z0, \p2
    adcs \z1, \z1, \p3
    adc \z2, \z2, xzr
    adds \p1, \p1, \z0
    adcs \p2, \p2, \z1
    adc \p3, \p3, \z2
    adds \c0, \c0, \p0
    adcs \c1, \c1, \p1
    adcs \c2, \c2, \p2
    adcs \c3, \c3, \p3
    adc \c4, \c4, xzr
.endm

.text
.p2align 6
.global mul512
.type mul512, %function
mul512:
    stp x19, x20, [sp, #-80]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
slothy_zone0_begin:
    mov x<c0>, #0
    mov x<c1>, #0
    mov x<c2>, #0
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 0: sum A[i]*B[j] for i+j=0, in radix 2^128.
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #0, #0
    stp x<c0>, x<c1>, [x0, #0]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 1: sum A[i]*B[j] for i+j=1, in radix 2^128.
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #0, #16
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #16, #0
    stp x<c0>, x<c1>, [x0, #16]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 2: sum A[i]*B[j] for i+j=2, in radix 2^128.
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #0, #32
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #16, #16
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #32, #0
    stp x<c0>, x<c1>, [x0, #32]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 3: sum A[i]*B[j] for i+j=3, in radix 2^128.
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #0, #48
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #16, #32
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #32, #16
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #48, #0
    stp x<c0>, x<c1>, [x0, #48]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 4: sum A[i]*B[j] for i+j=4, in radix 2^128.
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #16, #48
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #32, #32
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #48, #16
    stp x<c0>, x<c1>, [x0, #64]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 5: sum A[i]*B[j] for i+j=5, in radix 2^128.
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #32, #48
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #48, #32
    stp x<c0>, x<c1>, [x0, #80]
    // Carry the three upper 64-bit limbs into the next column.
    mov x<c0>, x<c2>
    mov x<c1>, x<c3>
    mov x<c2>, x<c4>
    mov x<c3>, #0
    mov x<c4>, #0

    // Column 6: sum A[i]*B[j] for i+j=6, in radix 2^128.
    KARATSUBA128_ACC x<c0>, x<c1>, x<c2>, x<c3>, x<c4>, x<a0>, x<a1>, x<b0>, x<b1>, x<p0>, x<p1>, x<p2>, x<p3>, x<da>, x<db>, x<sa>, x<sb>, x<mask>, x<z0>, x<z1>, x<z2>, x1, x2, #48, #48
    stp x<c0>, x<c1>, [x0, #96]
    stp x<c2>, x<c3>, [x0, #112]
slothy_zone0_end:
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #80
    ret
.size mul512, .-mul512
.section .note.GNU-stack,"",%progbits
