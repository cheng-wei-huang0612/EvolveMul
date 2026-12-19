// @id: gf_fp_2p255m19modmul_u64__3
// @tags: scalar, canonical, neon, fmov-pack
// @parent: gf_fp_2p255m19modmul_u64__2
// @note: Use bounded partial products and a leading high quotient estimate.
// @p25519-recipe: bounded:leading:split

// Four canonical little-endian limbs. Exact aliases read the values at entry.
.text
.p2align 6
.global fe25519_mul_u64
.type fe25519_mul_u64, %function
fe25519_mul_u64:
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    // Use scalar MUL for the low halves and 32-bit vector products for the high halves.
    ldp q<raw_a0>, q<raw_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    fmov d<raw_b>, x2
    uzp1 v<even>.4s, v<raw_a0>.4s, v<raw_a1>.4s
    uzp2 v<odd>.4s, v<raw_a0>.4s, v<raw_a1>.4s
    mul x<product0>, x<a0>, x2
    mul x<product1>, x<a1>, x2
    mul x<product2>, x<a2>, x2
    mul x<product3>, x<a3>, x2
    movi v<low32_mask>.2d, #0xffffffff
    umull v<low_low>.2d, v<even>.2s, v<raw_b>.s[0]
    umull v<low_high>.2d, v<even>.2s, v<raw_b>.s[1]
    umull v<high_low>.2d, v<odd>.2s, v<raw_b>.s[0]
    umull v<high_high>.2d, v<odd>.2s, v<raw_b>.s[1]
    // Split the cross sum before addition so neither 64-bit lane can overflow.
    usra v<low_high>.2d, v<low_low>.2d, #32
    and v<cross_low>.16b, v<low_high>.16b, v<low32_mask>.16b
    add v<high_low>.2d, v<high_low>.2d, v<cross_low>.2d
    usra v<high_high>.2d, v<low_high>.2d, #32
    usra v<high_high>.2d, v<high_low>.2d, #32
    umov x<row_high0>, v<high_high>.d[0]
    umov x<row_high1>, v<high_high>.d[1]
    umull2 v<low_low>.2d, v<even>.4s, v<raw_b>.s[0]
    umull2 v<low_high>.2d, v<even>.4s, v<raw_b>.s[1]
    umull2 v<high_low>.2d, v<odd>.4s, v<raw_b>.s[0]
    umull2 v<high_high>.2d, v<odd>.4s, v<raw_b>.s[1]
    // Split the cross sum before addition so neither 64-bit lane can overflow.
    usra v<low_high>.2d, v<low_low>.2d, #32
    and v<cross_low>.16b, v<low_high>.16b, v<low32_mask>.16b
    add v<high_low>.2d, v<high_low>.2d, v<cross_low>.2d
    usra v<high_high>.2d, v<low_high>.2d, #32
    usra v<high_high>.2d, v<high_low>.2d, #32
    umov x<row_high2>, v<high_high>.d[0]
    extr x<leading>, x<a3>, x<a2>, #63
    umulh x<q>, x<leading>, x2
    add x<q>, x<q>, #1
    // Each 32-bit half multiplied by 19 fits in 37 bits.
    and x<quotient_low>, x<q>, #0xffffffff
    lsr x<quotient_high>, x<q>, #32
    add x<folded_low>, x<quotient_low>, x<quotient_low>, lsl #3
    add x<folded_low>, x<quotient_low>, x<folded_low>, lsl #1
    add x<folded_high>, x<quotient_high>, x<quotient_high>, lsl #3
    add x<folded_high>, x<quotient_high>, x<folded_high>, lsl #1
    add x<folded_high>, x<folded_high>, x<folded_low>, lsr #32
    bfi x<folded_low>, x<folded_high>, #32, #32
    lsr x<folded_high>, x<folded_high>, #32
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<product3>, x<row_high2>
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
