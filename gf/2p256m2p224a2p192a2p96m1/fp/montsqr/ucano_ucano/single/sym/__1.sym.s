// @id: gf_sat64_2p256m2p224a2p192a2p96m1_fp_montsqr__1
// @tags: sat64, fp, montsqr, ucano-ucano, fixed-scratch, neon, fmov-pack
// @parent: gf_sat64_2p256m2p224a2p192a2p96m1_fp_montsqr__0
// @sat64-recipe: nist-global256-full-pairs-a3-0-all-split
// @note: Full-width symmetric 128-bit tiles (pairs-a3-0-all-split), P-256 Montgomery reduction.
// @sat64-frame: 0

// ABI: x0 = out, x1 = a. Each buffer holds 4 little-endian words.
// Coefficients are canonical modulo 2^256-2^224+2^192+2^96-1.
// R is 2^256. Buffers may have identical starts or be disjoint.

.text
.p2align 4
.global fe2p256m2p224a2p192a2p96m1_montsqr
.type fe2p256m2p224a2p192a2p96m1_montsqr, %function
fe2p256m2p224a2p192a2p96m1_montsqr:

// Fused product and reduction. Partial products are unsigned.
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    // Accumulate one copy of each off-diagonal product.
    mul x<cross1>, x<a0>, x<a1>
    umulh x<cross2>, x<a0>, x<a1>
    mul x<cross_low>, x<a0>, x<a2>
    umulh x<cross_high>, x<a0>, x<a2>
    adds x<cross2>, x<cross2>, x<cross_low>
    adc x<cross3>, x<cross_high>, xzr
    mul x<cross_low>, x<a0>, x<a3>
    umulh x<cross_high>, x<a0>, x<a3>
    adds x<cross3>, x<cross3>, x<cross_low>
    adc x<cross4>, x<cross_high>, xzr
    mul x<cross_low>, x<a1>, x<a2>
    umulh x<cross_high>, x<a1>, x<a2>
    adds x<cross3>, x<cross3>, x<cross_low>
    adcs x<cross4>, x<cross4>, x<cross_high>
    adc x<cross5>, xzr, xzr
    mul x<cross_low>, x<a1>, x<a3>
    umulh x<cross_high>, x<a1>, x<a3>
    adds x<cross4>, x<cross4>, x<cross_low>
    adc x<cross5>, x<cross5>, x<cross_high>
    mul x<cross_low>, x<a2>, x<a3>
    umulh x<cross_high>, x<a2>, x<a3>
    adds x<cross5>, x<cross5>, x<cross_low>
    adc x<cross6>, x<cross_high>, xzr
    // Double the cross terms, then add the four diagonal squares.
    lsl x<product1>, x<cross1>, #1
    extr x<product2>, x<cross2>, x<cross1>, #63
    extr x<product3>, x<cross3>, x<cross2>, #63
    extr x<product4>, x<cross4>, x<cross3>, #63
    extr x<product5>, x<cross5>, x<cross4>, #63
    extr x<product6>, x<cross6>, x<cross5>, #63
    lsr x<product7>, x<cross6>, #63
    // Widen a0*a0 and a1*a1 in parallel.
    ldr q<raw0>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<raw1>, [x1, #16] // @slothy:reads=[field_buffers]
    uzp1 v<lower>.4s, v<raw0>.4s, v<raw1>.4s
    uzp2 v<upper>.4s, v<raw0>.4s, v<raw1>.4s
    umull v<pair0lo>.2d, v<lower>.2s, v<lower>.2s
    umull v<pair0hi>.2d, v<upper>.2s, v<upper>.2s
    ushr v<middle>.2d, v<pair0lo>.2d, #33
    umlal v<middle>.2d, v<lower>.2s, v<upper>.2s
    usra v<pair0hi>.2d, v<middle>.2d, #31
    sli v<pair0lo>.2d, v<middle>.2d, #33
    umov x<product0>, v<pair0lo>.d[0]
    umov x<square_high>, v<pair0hi>.d[0]
    adds x<product1>, x<product1>, x<square_high>
    umov x<square_low>, v<pair0lo>.d[1]
    umov x<square_high>, v<pair0hi>.d[1]
    adcs x<product2>, x<product2>, x<square_low>
    adcs x<product3>, x<product3>, x<square_high>
    // Widen a2*a2 and a3*a3 in parallel.
    umull2 v<pair1lo>.2d, v<lower>.4s, v<lower>.4s
    umull2 v<pair1hi>.2d, v<upper>.4s, v<upper>.4s
    ushr v<middle>.2d, v<pair1lo>.2d, #33
    umlal2 v<middle>.2d, v<lower>.4s, v<upper>.4s
    usra v<pair1hi>.2d, v<middle>.2d, #31
    sli v<pair1lo>.2d, v<middle>.2d, #33
    umov x<square_low>, v<pair1lo>.d[0]
    umov x<square_high>, v<pair1hi>.d[0]
    adcs x<product4>, x<product4>, x<square_low>
    adcs x<product5>, x<product5>, x<square_high>
    umov x<square_low>, v<pair1lo>.d[1]
    umov x<square_high>, v<pair1hi>.d[1]
    adcs x<product6>, x<product6>, x<square_low>
    adc x<product7>, x<product7>, x<square_high>
    // q = L*(1+2^96+2^193-2^224) modulo R.
    lsl x<lowShift>, x<product0>, #32
    extr x<shift1>, x<product1>, x<product0>, #32
    extr x<middle>, x<product2>, x<product1>, #32
    add x<middle>, x<middle>, x<product0>
    adds x<head>, x<product3>, x<product0>
    cset x<above>, cs
    adds x<product1>, x<product1>, x<lowShift>
    adcs x<product2>, x<product2>, x<shift1>
    adcs x<head>, x<head>, x<middle>
    adc x<above>, x<above>, xzr
    subs x<product3>, x<head>, x<lowShift>
    // L+qp divided by R is q-(q>>32)+(q>>64)+(q>>160)+the signed adjustment.
    extr x<lead>, x<product1>, x<product0>, #32
    extr x<tail>, x<product3>, x<product2>, #32
    lsr x<last>, x<product3>, #32
    sbcs x<correction0>, x<product0>, x<lead>
    sbcs x<correction1>, x<product1>, x<middle>
    sbcs x<correction2>, x<product2>, x<tail>
    sbc x<correction3>, x<product3>, x<last>
    adds x<tail>, x<tail>, x<above>
    adc x<last>, x<last>, xzr
    adds x<sum0>, x<product1>, x<tail>
    adcs x<sum1>, x<product2>, x<last>
    adcs x<sum2>, x<product3>, xzr
    adc x<sum3>, xzr, xzr
    adds x<correction0>, x<correction0>, x<sum0>
    adcs x<correction1>, x<correction1>, x<sum1>
    adcs x<correction2>, x<correction2>, x<sum2>
    adc x<correction3>, x<correction3>, x<sum3>
    adds x<product4>, x<product4>, x<correction0>
    adcs x<product5>, x<product5>, x<correction1>
    adcs x<product6>, x<product6>, x<correction2>
    adcs x<product7>, x<product7>, x<correction3>
    cset x<carry>, cs
    // Include the carry above R when testing the subtraction.
    mov x<mod0>, #0xffffffffffffffff
    mov x<mod1>, #0xffffffff
    mov x<mod2>, #0xffffffff00000001
    subs x<diff0>, x<product4>, x<mod0>
    sbcs x<diff1>, x<product5>, x<mod1>
    sbcs x<diff2>, x<product6>, xzr
    sbcs x<diff3>, x<product7>, x<mod2>
    sbcs x<borrow>, x<carry>, xzr
    csel x<product4>, x<diff0>, x<product4>, cs
    csel x<product5>, x<diff1>, x<product5>, cs
    csel x<product6>, x<diff2>, x<product6>, cs
    csel x<product7>, x<diff3>, x<product7>, cs
    stp x<product4>, x<product5>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #16] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ret
.size fe2p256m2p224a2p192a2p96m1_montsqr, .-fe2p256m2p224a2p192a2p96m1_montsqr
.section .note.GNU-stack,"",%progbits
