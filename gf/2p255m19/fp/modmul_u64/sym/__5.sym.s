// @id: gf_fp_2p255m19modmul_u64__5
// @tags: scalar, canonical, neon, fmov-pack
// @parent: gf_fp_2p255m19modmul_u64__2
// @note: Use fast-trn-split-0-1 partial products and a madd-leading high quotient estimate.
// @p25519-recipe: fast-trn-split-0-1:madd-leading:mixed

// Four canonical little-endian limbs. Exact aliases read the values at entry.
.text
.p2align 6
.global fe25519_mul_u64
.type fe25519_mul_u64, %function
fe25519_mul_u64:
slothy_zone0_begin:
    // A scalar MUL may replace either low result of each widening pair.
    ldr x<a1>, [x1, #8] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp q<raw01>, q<raw23>, [x1, #0] // @slothy:reads=[field_buffers]
    fmov d<word>, x2
    trn1 v<even>.4s, v<raw01>.4s, v<raw23>.4s
    trn2 v<odd>.4s, v<raw01>.4s, v<raw23>.4s
    movi v<half_mask>.2d, #0xffffffff
    // Retain the leading 64 bits before forming the tentative quotient.
    extr x<leading>, x<a3>, x<a2>, #63
    umulh x<q>, x<leading>, x2
    add x<q>, x<q>, #1
    umull v<ll>.2d, v<even>.2s, v<word>.s[0]
    umull v<hh>.2d, v<odd>.2s, v<word>.s[1]
    umull v<lh>.2d, v<even>.2s, v<word>.s[1]
    umull v<hl>.2d, v<odd>.2s, v<word>.s[0]
    usra v<lh>.2d, v<ll>.2d, #32
    and v<loCross>.16b, v<lh>.16b, v<half_mask>.16b
    add v<hl>.2d, v<loCross>.2d, v<hl>.2d
    usra v<hh>.2d, v<lh>.2d, #32
    usra v<hh>.2d, v<hl>.2d, #32
    sli v<ll>.2d, v<hl>.2d, #32
    umov x<row_high0>, v<hh>.d[0]
    umov x<product0>, v<ll>.d[0]
    umov x<row_high2>, v<hh>.d[1]
    umov x<product2>, v<ll>.d[1]
    mul x<product1>, x<a1>, x2
    umulh x<row_high1>, x<a1>, x2
    mov x<factor19>, #19
    umulh x<folded_high>, x<q>, x<factor19>
    add x<folded_low>, x<q>, x<q>, lsl #3
    add x<folded_low>, x<q>, x<folded_low>, lsl #1
    madd x<product3>, x<a3>, x2, x<row_high2>
    eor x<product3>, x<product3>, x<q>, lsl #63
    // Add the high part of 19q before merging the low and high rows.
    adds x<row_high0>, x<row_high0>, x<folded_high>
    adc x<row_high1>, x<row_high1>, xzr
    adds x<product0>, x<product0>, x<folded_low>
    adcs x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adcs x<product3>, x<product3>, xzr
    mov x<prime_gap>, #19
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
