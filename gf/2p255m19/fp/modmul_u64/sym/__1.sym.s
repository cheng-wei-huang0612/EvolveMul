// @id: gf_fp_2p255m19modmul_u64__1
// @tags: scalar, radix64, canonical, word-direct
// @parent: gf_fp_2p255m19modmul_u64__0
// @note: Fold the full word product directly at bit 255 with a signed correction.

// Field arguments and result are canonical in [0, 2^255-19).
// The word multiplier, when present, accepts all uint64_t values.
// The shared memory tag orders input loads before stores for in-place calls.
.text
.p2align 6
.global fe25519_mul_u64
.type fe25519_mul_u64, %function
fe25519_mul_u64:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x2, x<a0>
    umulh x<row_high0>, x2, x<a0>
    mul x<product1>, x2, x<a1>
    umulh x<row_high1>, x2, x<a1>
    mul x<product2>, x2, x<a2>
    umulh x<row_high2>, x2, x<a2>
    mul x<product3>, x2, x<a3>
    umulh x<row_high3>, x2, x<a3>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adcs x<product3>, x<product3>, x<row_high2>
    adc x<product4>, x<row_high3>, xzr

    // q = floor(A*B / 2^255) + 1 fits in 64 bits for canonical A.
    // The signed residue A*B-q*p is in [-p,p) even for UINT64_MAX B.
    extr x<q>, x<product4>, x<product3>, #63
    add x<q>, x<q>, #1
    mov x<factor19>, #19
    mul x<folded_low>, x<q>, x<factor19>
    umulh x<folded_high>, x<q>, x<factor19>
    adds x<product0>, x<product0>, x<folded_low>
    adcs x<product1>, x<product1>, x<folded_high>
    adcs x<product2>, x<product2>, xzr
    adc x<product3>, x<product3>, xzr
    eor x<product3>, x<product3>, x<q>, lsl #63

    // Signed Y fits in 256 bits. If negative, clear its sign bit and subtract 19.
    mov x<prime_gap>, #19
    cmp x<product3>, #0
    csel x<sign_correction>, x<prime_gap>, xzr, mi
    subs x<product0>, x<product0>, x<sign_correction>
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbc x<product3>, x<product3>, xzr
    and x<product3>, x<product3>, #0x7fffffffffffffff
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    ret
.size fe25519_mul_u64, .-fe25519_mul_u64
.section .note.GNU-stack,"",%progbits
