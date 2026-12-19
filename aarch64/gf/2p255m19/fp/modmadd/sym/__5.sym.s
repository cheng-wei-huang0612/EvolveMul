// @id: gf_fp_2p255m19modmadd__5
// @tags: scalar, neon, radix64, canonical, karatsuba-neon-scale, fmov-pack
// @parent: gf_fp_2p255m19modmadd__2
// @note: Compute the 38-times-high-half scaling with two-lane NEON products.

// Field arguments and result are canonical in [0, 2^255-19).
// The word multiplier, when present, accepts all uint64_t values.
// The shared memory tag orders input loads before stores for in-place calls.
.text
.p2align 6
.global fe25519_madd
.type fe25519_madd, %function
fe25519_madd:
    stp x19, x20, [sp, #-64]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
slothy_zone0_begin:
    ldp x<a0>, x<a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<a2>, x<a3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<b0>, x<b1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<b2>, x<b3>, [x2, #16] // @slothy:reads=[field_buffers]

    // Compute |a_high - a_low|; sign is 0 or -1, selected without branches.
    subs x<adiff0>, x<a2>, x<a0>
    sbcs x<adiff1>, x<a3>, x<a1>
    csetm x<asign>, cc
    eor x<adiff0>, x<adiff0>, x<asign>
    eor x<adiff1>, x<adiff1>, x<asign>
    and x<abit>, x<asign>, #1
    adds x<adiff0>, x<adiff0>, x<abit>
    adc x<adiff1>, x<adiff1>, xzr

    // Compute |b_high - b_low|; sign is 0 or -1, selected without branches.
    subs x<bdiff0>, x<b2>, x<b0>
    sbcs x<bdiff1>, x<b3>, x<b1>
    csetm x<bsign>, cc
    eor x<bdiff0>, x<bdiff0>, x<bsign>
    eor x<bdiff1>, x<bdiff1>, x<bsign>
    and x<bbit>, x<bsign>, #1
    adds x<bdiff0>, x<bdiff0>, x<bbit>
    adc x<bdiff1>, x<bdiff1>, xzr

    // cross = p_low + p_high - (a_high-a_low)*(b_high-b_low).
    // Equal difference signs require subtracting the absolute product.
    eon x<negative>, x<asign>, x<bsign>

    // low: a second Karatsuba level uses three 64x64 products.
    mul x<product0>, x<a0>, x<b0>
    umulh x<product1>, x<a0>, x<b0>
    mul x<product2>, x<a1>, x<b1>
    umulh x<product3>, x<a1>, x<b1>
    subs x<lowda>, x<a1>, x<a0>
    csetm x<lowsa>, cc
    cneg x<lowda>, x<lowda>, cc
    subs x<lowdb>, x<b1>, x<b0>
    csetm x<lowsb>, cc
    cneg x<lowdb>, x<lowdb>, cc
    eon x<lowneg>, x<lowsa>, x<lowsb>
    mul x<lowz0>, x<lowda>, x<lowdb>
    umulh x<lowz1>, x<lowda>, x<lowdb>
    eor x<lowz0>, x<lowz0>, x<lowneg>
    eor x<lowz1>, x<lowz1>, x<lowneg>
    // CMP of the 0/-1 mask supplies the conditional negation carry.
    // Fuse it with the first diagonal addition, retaining signed extension.
    cmp x<lowneg>, #1
    adcs x<lowz0>, x<lowz0>, x<product0>
    adcs x<lowz1>, x<lowz1>, x<product1>
    adc x<lowz2>, x<lowneg>, xzr
    adds x<lowz0>, x<lowz0>, x<product2>
    adcs x<lowz1>, x<lowz1>, x<product3>
    adc x<lowz2>, x<lowz2>, xzr
    adds x<product1>, x<product1>, x<lowz0>
    adcs x<product2>, x<product2>, x<lowz1>
    adc x<product3>, x<product3>, x<lowz2>

    // high: a second Karatsuba level uses three 64x64 products.
    mul x<product4>, x<a2>, x<b2>
    umulh x<product5>, x<a2>, x<b2>
    mul x<product6>, x<a3>, x<b3>
    umulh x<product7>, x<a3>, x<b3>
    subs x<highda>, x<a3>, x<a2>
    csetm x<highsa>, cc
    cneg x<highda>, x<highda>, cc
    subs x<highdb>, x<b3>, x<b2>
    csetm x<highsb>, cc
    cneg x<highdb>, x<highdb>, cc
    eon x<highneg>, x<highsa>, x<highsb>
    mul x<highz0>, x<highda>, x<highdb>
    umulh x<highz1>, x<highda>, x<highdb>
    eor x<highz0>, x<highz0>, x<highneg>
    eor x<highz1>, x<highz1>, x<highneg>
    // CMP of the 0/-1 mask supplies the conditional negation carry.
    // Fuse it with the first diagonal addition, retaining signed extension.
    cmp x<highneg>, #1
    adcs x<highz0>, x<highz0>, x<product4>
    adcs x<highz1>, x<highz1>, x<product5>
    adc x<highz2>, x<highneg>, xzr
    adds x<highz0>, x<highz0>, x<product6>
    adcs x<highz1>, x<highz1>, x<product7>
    adc x<highz2>, x<highz2>, xzr
    adds x<product5>, x<product5>, x<highz0>
    adcs x<product6>, x<product6>, x<highz1>
    adc x<product7>, x<product7>, x<highz2>

    // cross: a second Karatsuba level uses three 64x64 products.
    mul x<cross0>, x<adiff0>, x<bdiff0>
    umulh x<cross1>, x<adiff0>, x<bdiff0>
    mul x<cross2>, x<adiff1>, x<bdiff1>
    umulh x<cross3>, x<adiff1>, x<bdiff1>
    subs x<crossda>, x<adiff1>, x<adiff0>
    csetm x<crosssa>, cc
    cneg x<crossda>, x<crossda>, cc
    subs x<crossdb>, x<bdiff1>, x<bdiff0>
    csetm x<crosssb>, cc
    cneg x<crossdb>, x<crossdb>, cc
    eon x<crossneg>, x<crosssa>, x<crosssb>
    mul x<crossz0>, x<crossda>, x<crossdb>
    umulh x<crossz1>, x<crossda>, x<crossdb>
    eor x<crossz0>, x<crossz0>, x<crossneg>
    eor x<crossz1>, x<crossz1>, x<crossneg>
    // CMP of the 0/-1 mask supplies the conditional negation carry.
    // Fuse it with the first diagonal addition, retaining signed extension.
    cmp x<crossneg>, #1
    adcs x<crossz0>, x<crossz0>, x<cross0>
    adcs x<crossz1>, x<crossz1>, x<cross1>
    adc x<crossz2>, x<crossneg>, xzr
    adds x<crossz0>, x<crossz0>, x<cross2>
    adcs x<crossz1>, x<crossz1>, x<cross3>
    adc x<crossz2>, x<crossz2>, xzr
    adds x<cross1>, x<cross1>, x<crossz0>
    adcs x<cross2>, x<cross2>, x<crossz1>
    adc x<cross3>, x<cross3>, x<crossz2>

    // Form the signed five-limb difference product, including negative-zero carry.
    eor x<cross0>, x<cross0>, x<negative>
    eor x<cross1>, x<cross1>, x<negative>
    eor x<cross2>, x<cross2>, x<negative>
    eor x<cross3>, x<cross3>, x<negative>
    // Merge the outer conditional negation carry into P_low.
    cmp x<negative>, #1
    adcs x<cross0>, x<cross0>, x<product0>
    adcs x<cross1>, x<cross1>, x<product1>
    adcs x<cross2>, x<cross2>, x<product2>
    adcs x<cross3>, x<cross3>, x<product3>
    adc x<cross4>, x<negative>, xzr

    // Add p_high to obtain the nonnegative middle cross term.
    adds x<cross0>, x<cross0>, x<product4>
    adcs x<cross1>, x<cross1>, x<product5>
    adcs x<cross2>, x<cross2>, x<product6>
    adcs x<cross3>, x<cross3>, x<product7>
    adc x<cross4>, x<cross4>, xzr

    // Assemble p_low + (cross << 128) + (p_high << 256).
    adds x<product2>, x<product2>, x<cross0>
    adcs x<product3>, x<product3>, x<cross1>
    adcs x<product4>, x<product4>, x<cross2>
    adcs x<product5>, x<product5>, x<cross3>
    adcs x<product6>, x<product6>, x<cross4>
    adc x<product7>, x<product7>, xzr
    ldp x<addend0>, x<addend1>, [x3, #0] // @slothy:reads=[field_buffers]
    ldp x<addend2>, x<addend3>, [x3, #16] // @slothy:reads=[field_buffers]

    // X = L + 38*H + C. Estimate its quotient from the upper 32 bits of each input.
    // Adding one makes q either floor(X/2^255) or one larger.
    // With 32-bit truncation the residue X-q*p is in [-p,p).
    lsr x<top_low>, x<product3>, #32
    lsr x<top_high>, x<product7>, #32
    add x<top_times19>, x<top_high>, x<top_high>, lsl #3
    add x<top_times19>, x<top_high>, x<top_times19>, lsl #1
    add x<top_sum>, x<top_low>, x<top_times19>, lsl #1
    add x<top_sum>, x<top_sum>, x<addend3>, lsr #32
    lsr x<q>, x<top_sum>, #31
    add x<q>, x<q>, #1
    add x<q_times19>, x<q>, x<q>, lsl #3
    add x<q_times19>, x<q>, x<q_times19>, lsl #1

    // Add C once, with its low-256-bit carry chain.
    adds x<product0>, x<product0>, x<addend0>
    adcs x<product1>, x<product1>, x<addend1>
    adcs x<product2>, x<product2>, x<addend2>
    adc x<product3>, x<product3>, x<addend3>

    // Scale the eight 32-bit halves in NEON, then merge the two halves of each word.
    fmov d<scale_left>, x<product4>
    ins v<scale_left>.d[1], x<product5>
    fmov d<scale_right>, x<product6>
    ins v<scale_right>.d[1], x<product7>
    uzp1 v<scale_even>.4s, v<scale_left>.4s, v<scale_right>.4s
    uzp2 v<scale_odd>.4s, v<scale_left>.4s, v<scale_right>.4s
    movi v<scale38>.4s, #38
    movi v<low32>.2d, #0x00000000ffffffff
    umull v<scaled_even>.2d, v<scale_even>.2s, v<scale38>.2s
    umull v<scaled_odd>.2d, v<scale_odd>.2s, v<scale38>.2s
    usra v<scaled_odd>.2d, v<scaled_even>.2d, #32
    and v<scaled_even>.16b, v<scaled_even>.16b, v<low32>.16b
    shl v<merged_low>.2d, v<scaled_odd>.2d, #32
    orr v<merged_low>.16b, v<merged_low>.16b, v<scaled_even>.16b
    ushr v<merged_high>.2d, v<scaled_odd>.2d, #32
    umov x<scaled_low0>, v<merged_low>.d[0]
    umov x<scaled_high0>, v<merged_high>.d[0]
    umov x<scaled_low1>, v<merged_low>.d[1]
    umov x<scaled_high1>, v<merged_high>.d[1]
    umull2 v<scaled_even>.2d, v<scale_even>.4s, v<scale38>.4s
    umull2 v<scaled_odd>.2d, v<scale_odd>.4s, v<scale38>.4s
    usra v<scaled_odd>.2d, v<scaled_even>.2d, #32
    and v<scaled_even>.16b, v<scaled_even>.16b, v<low32>.16b
    shl v<merged_low>.2d, v<scaled_odd>.2d, #32
    orr v<merged_low>.16b, v<merged_low>.16b, v<scaled_even>.16b
    ushr v<merged_high>.2d, v<scaled_odd>.2d, #32
    umov x<scaled_low2>, v<merged_low>.d[0]
    umov x<scaled_high2>, v<merged_high>.d[0]
    umov x<scaled_low3>, v<merged_low>.d[1]
    adds x<product0>, x<product0>, x<scaled_low0>
    adcs x<product1>, x<product1>, x<scaled_low1>
    adcs x<product2>, x<product2>, x<scaled_low2>
    adc x<product3>, x<product3>, x<scaled_low3>
    adds x<product0>, x<product0>, x<q_times19>
    adcs x<product1>, x<product1>, x<scaled_high0>
    adcs x<product2>, x<product2>, x<scaled_high1>
    adc x<product3>, x<product3>, x<scaled_high2>

    // Subtract q*2^255 modulo 2^256 by toggling the top bit for odd q.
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
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #64
    ret
.size fe25519_madd, .-fe25519_madd
.section .note.GNU-stack,"",%progbits
