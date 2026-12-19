// @id: gf_fp2_4x_3t2p324m1_xp2a1_modmul__1
// @tags: fp2, batch, canonical, neon, cached-wide
// @parent: gf_fp2_4x_3t2p324m1_xp2a1_modmul__0
// @note: Use cached radix-30 diagonals and reduce two wide coefficients per batch slot.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul4
.type fe3t2p324m1_xp2a1_mul4, %function
fe3t2p324m1_xp2a1_mul4:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    mov x25, #4
.Lfp2_mul4_loop:
slothy_zone0_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v14.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v15.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v16.16b, v<digits>.16b, v<radix_mask>.16b

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v17.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v18.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v19.16b, v<digits>.16b, v<radix_mask>.16b
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v14.16b, #12
    ext v<neon_shift0>.16b, v14.16b, v15.16b, #4
    ext v<neon_shift1>.16b, v15.16b, v16.16b, #4
    ext v<neon_shift2>.16b, v16.16b, v<neon_zero>.16b, #4
    mov x<neon_carry>, #0

    // Exact coefficients of radix-2^30 at columns 0 and 1.
    umull v<neon_sum0>.2d, v14.2s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v17.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Exact coefficients of radix-2^30 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v14.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v14.2s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v17.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Exact coefficients of radix-2^30 at columns 4 and 5.
    umull v<neon_sum0>.2d, v15.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v14.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v14.2s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v18.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Exact coefficients of radix-2^30 at columns 6 and 7.
    umull2 v<neon_sum0>.2d, v15.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v15.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v14.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v14.2s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v18.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Exact coefficients of radix-2^30 at columns 8 and 9.
    umull v<neon_sum0>.2d, v16.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v15.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v15.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v14.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v14.2s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v19.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Exact coefficients of radix-2^30 at columns 10 and 11.
    umull2 v<neon_sum0>.2d, v16.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v16.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v15.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v15.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v14.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v14.2s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Exact coefficients of radix-2^30 at columns 12 and 13.
    umull2 v<neon_sum0>.2d, v16.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v16.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v15.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v15.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v14.4s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Exact coefficients of radix-2^30 at columns 14 and 15.
    umull2 v<neon_sum0>.2d, v16.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v16.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v15.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v15.2s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Exact coefficients of radix-2^30 at columns 16 and 17.
    umull2 v<neon_sum0>.2d, v16.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v16.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v15.4s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Exact coefficients of radix-2^30 at columns 18 and 19.
    umull2 v<neon_sum0>.2d, v16.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v16.2s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Exact coefficients of radix-2^30 at columns 20 and 21.
    umull2 v<neon_sum0>.2d, v16.4s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #24
    lsr x<product10>, x<neon_even>, #40
    fmov d20, x<product0>
    ins v20.d[1], x<product1>
    fmov d21, x<product2>
    ins v21.d[1], x<product3>
    fmov d22, x<product4>
    ins v22.d[1], x<product5>
    fmov d23, x<product6>
    ins v23.d[1], x<product7>
    fmov d24, x<product8>
    ins v24.d[1], x<product9>
    dup v25.2d, x<product10>
slothy_zone0_end:

slothy_zone1_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_left2>.16b, v<digits>.16b, v<radix_mask>.16b

    // A 120-bit block contains four radix-2^30 digits.
    ldp q<unpack0>, q<unpack1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #15
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #14
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<radix_mask>.16b
    movi v<sum_zero>.16b, #0
    add v<digit_sum>.4s, v14.4s, v<neon_left0>.4s
    ushr v<left_carry0>.4s, v<digit_sum>.4s, #30
    and v<digit_sum>.16b, v<digit_sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<sum_zero>.16b, v<left_carry0>.16b, #12
    add v14.4s, v<digit_sum>.4s, v<incoming>.4s
    add v<digit_sum>.4s, v15.4s, v<neon_left1>.4s
    ushr v<left_carry1>.4s, v<digit_sum>.4s, #30
    and v<digit_sum>.16b, v<digit_sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<left_carry0>.16b, v<left_carry1>.16b, #12
    add v15.4s, v<digit_sum>.4s, v<incoming>.4s
    add v<digit_sum>.4s, v16.4s, v<neon_left2>.4s
    ushr v<left_carry2>.4s, v<digit_sum>.4s, #30
    and v<digit_sum>.16b, v<digit_sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<left_carry1>.16b, v<left_carry2>.16b, #12
    add v16.4s, v<digit_sum>.4s, v<incoming>.4s
    add v<digit_sum>.4s, v17.4s, v<neon_right0>.4s
    ushr v<right_carry0>.4s, v<digit_sum>.4s, #30
    and v<digit_sum>.16b, v<digit_sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<sum_zero>.16b, v<right_carry0>.16b, #12
    add v17.4s, v<digit_sum>.4s, v<incoming>.4s
    add v<digit_sum>.4s, v18.4s, v<neon_right1>.4s
    ushr v<right_carry1>.4s, v<digit_sum>.4s, #30
    and v<digit_sum>.16b, v<digit_sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<right_carry0>.16b, v<right_carry1>.16b, #12
    add v18.4s, v<digit_sum>.4s, v<incoming>.4s
    add v<digit_sum>.4s, v19.4s, v<neon_right2>.4s
    ushr v<right_carry2>.4s, v<digit_sum>.4s, #30
    and v<digit_sum>.16b, v<digit_sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<right_carry1>.16b, v<right_carry2>.16b, #12
    add v19.4s, v<digit_sum>.4s, v<incoming>.4s
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v<neon_left0>.16b, #12
    ext v<neon_shift0>.16b, v<neon_left0>.16b, v<neon_left1>.16b, #4
    ext v<neon_shift1>.16b, v<neon_left1>.16b, v<neon_left2>.16b, #4
    ext v<neon_shift2>.16b, v<neon_left2>.16b, v<neon_zero>.16b, #4
    mov x<neon_carry>, #0

    // Exact coefficients of radix-2^30 at columns 0 and 1.
    umull v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Exact coefficients of radix-2^30 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Exact coefficients of radix-2^30 at columns 4 and 5.
    umull v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Exact coefficients of radix-2^30 at columns 6 and 7.
    umull2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right1>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Exact coefficients of radix-2^30 at columns 8 and 9.
    umull v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Exact coefficients of radix-2^30 at columns 10 and 11.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left0>.2s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Exact coefficients of radix-2^30 at columns 12 and 13.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left0>.4s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Exact coefficients of radix-2^30 at columns 14 and 15.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left1>.2s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Exact coefficients of radix-2^30 at columns 16 and 17.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v<neon_left1>.4s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Exact coefficients of radix-2^30 at columns 18 and 19.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v<neon_left2>.2s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Exact coefficients of radix-2^30 at columns 20 and 21.
    umull2 v<neon_sum0>.2d, v<neon_left2>.4s, v<neon_right2>.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #24
    lsr x<product10>, x<neon_even>, #40
    // Cache the exact integer sum for subtraction from the third product.
    umov x<cached0>, v20.d[0]
    adds x<sum_word>, x<cached0>, x<product0>
    fmov d26, x<sum_word>
    umov x<cached0>, v20.d[1]
    adcs x<sum_word>, x<cached0>, x<product1>
    ins v26.d[1], x<sum_word>
    umov x<cached0>, v21.d[0]
    adcs x<sum_word>, x<cached0>, x<product2>
    fmov d27, x<sum_word>
    umov x<cached0>, v21.d[1]
    adcs x<sum_word>, x<cached0>, x<product3>
    ins v27.d[1], x<sum_word>
    umov x<cached0>, v22.d[0]
    adcs x<sum_word>, x<cached0>, x<product4>
    fmov d28, x<sum_word>
    umov x<cached0>, v22.d[1]
    adcs x<sum_word>, x<cached0>, x<product5>
    ins v28.d[1], x<sum_word>
    umov x<cached0>, v23.d[0]
    adcs x<sum_word>, x<cached0>, x<product6>
    fmov d29, x<sum_word>
    umov x<cached0>, v23.d[1]
    adcs x<sum_word>, x<cached0>, x<product7>
    ins v29.d[1], x<sum_word>
    umov x<cached0>, v24.d[0]
    adcs x<sum_word>, x<cached0>, x<product8>
    fmov d30, x<sum_word>
    umov x<cached0>, v24.d[1]
    adcs x<sum_word>, x<cached0>, x<product9>
    ins v30.d[1], x<sum_word>
    umov x<cached0>, v25.d[0]
    adc x<sum_word>, x<cached0>, x<product10>
    dup v31.2d, x<sum_word>
    umov x<cached0>, v20.d[0]
    subs x<product0>, x<cached0>, x<product0>
    umov x<cached0>, v20.d[1]
    sbcs x<product1>, x<cached0>, x<product1>
    umov x<cached0>, v21.d[0]
    sbcs x<product2>, x<cached0>, x<product2>
    umov x<cached0>, v21.d[1]
    sbcs x<product3>, x<cached0>, x<product3>
    umov x<cached0>, v22.d[0]
    sbcs x<product4>, x<cached0>, x<product4>
    umov x<cached0>, v22.d[1]
    sbcs x<product5>, x<cached0>, x<product5>
    umov x<cached0>, v23.d[0]
    sbcs x<product6>, x<cached0>, x<product6>
    umov x<cached0>, v23.d[1]
    sbcs x<product7>, x<cached0>, x<product7>
    umov x<cached0>, v24.d[0]
    sbcs x<product8>, x<cached0>, x<product8>
    umov x<cached0>, v24.d[1]
    sbcs x<product9>, x<cached0>, x<product9>
    umov x<cached0>, v25.d[0]
    sbc x<product10>, x<cached0>, x<product10>
    // Add p(p+1) = 2304*2^640 - 48*2^320 to the signed real dividend.
    subs x<product5>, x<product5>, #48
    sbcs x<product6>, x<product6>, xzr
    sbcs x<product7>, x<product7>, xzr
    sbcs x<product8>, x<product8>, xzr
    sbcs x<product9>, x<product9>, xzr
    sbc x<product10>, x<product10>, xzr
    add x<product10>, x<product10>, #2304

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    fmov d20, x<product0>
    ins v20.d[1], x<product1>
    fmov d21, x<product2>
    ins v21.d[1], x<product3>
    fmov d22, x<product4>
    ins v22.d[1], x<product5>
slothy_zone1_end:

slothy_zone2_begin:
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v14.16b, #12
    ext v<neon_shift0>.16b, v14.16b, v15.16b, #4
    ext v<neon_shift1>.16b, v15.16b, v16.16b, #4
    ext v<neon_shift2>.16b, v16.16b, v<neon_zero>.16b, #4
    mov x<neon_carry>, #0

    // Exact coefficients of radix-2^30 at columns 0 and 1.
    umull v<neon_sum0>.2d, v14.2s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v17.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Exact coefficients of radix-2^30 at columns 2 and 3.
    umull2 v<neon_sum0>.2d, v14.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v14.2s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v17.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Exact coefficients of radix-2^30 at columns 4 and 5.
    umull v<neon_sum0>.2d, v15.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v14.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v14.2s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v18.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Exact coefficients of radix-2^30 at columns 6 and 7.
    umull2 v<neon_sum0>.2d, v15.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v15.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v14.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v14.2s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v18.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Exact coefficients of radix-2^30 at columns 8 and 9.
    umull v<neon_sum0>.2d, v16.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v15.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v15.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v14.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v14.2s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v19.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Exact coefficients of radix-2^30 at columns 10 and 11.
    umull2 v<neon_sum0>.2d, v16.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v16.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v15.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v15.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v14.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v14.2s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Exact coefficients of radix-2^30 at columns 12 and 13.
    umull2 v<neon_sum0>.2d, v16.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v16.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v15.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v15.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v14.4s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Exact coefficients of radix-2^30 at columns 14 and 15.
    umull2 v<neon_sum0>.2d, v16.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v16.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v15.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v15.2s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Exact coefficients of radix-2^30 at columns 16 and 17.
    umull2 v<neon_sum0>.2d, v16.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v16.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v15.4s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Exact coefficients of radix-2^30 at columns 18 and 19.
    umull2 v<neon_sum0>.2d, v16.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v16.2s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Exact coefficients of radix-2^30 at columns 20 and 21.
    umull2 v<neon_sum0>.2d, v16.4s, v19.s[2]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    orr x<product9>, x<product9>, x<neon_even>, lsl #24
    lsr x<product10>, x<neon_even>, #40
    // The cross term equals a0*b1 + a1*b0, a nonnegative integer below 2p^2.
    umov x<cached0>, v26.d[0]
    subs x<product0>, x<product0>, x<cached0>
    umov x<cached0>, v26.d[1]
    sbcs x<product1>, x<product1>, x<cached0>
    umov x<cached0>, v27.d[0]
    sbcs x<product2>, x<product2>, x<cached0>
    umov x<cached0>, v27.d[1]
    sbcs x<product3>, x<product3>, x<cached0>
    umov x<cached0>, v28.d[0]
    sbcs x<product4>, x<product4>, x<cached0>
    umov x<cached0>, v28.d[1]
    sbcs x<product5>, x<product5>, x<cached0>
    umov x<cached0>, v29.d[0]
    sbcs x<product6>, x<product6>, x<cached0>
    umov x<cached0>, v29.d[1]
    sbcs x<product7>, x<product7>, x<cached0>
    umov x<cached0>, v30.d[0]
    sbcs x<product8>, x<product8>, x<cached0>
    umov x<cached0>, v30.d[1]
    sbcs x<product9>, x<product9>, x<cached0>
    umov x<cached0>, v31.d[0]
    sbc x<product10>, x<product10>, x<cached0>

    // Split at bit 320 using p = 48*2^320-1.

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<product10>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<product10>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<product9>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product9>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<product9>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<product8>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product8>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<product8>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<product7>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product7>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<product7>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<product6>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product6>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<product6>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<product5>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<product5>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<product5>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>

    // A division by 3 followed by a four-bit shift gives the quotient by 48.
    and x<quotient_low4>, x<quotient0>, #0xf
    add x<quotient_triple>, x<quotient_low4>, x<quotient_low4>, lsl #1
    add x<product5>, x<quotient_triple>, x<remainder>
    extr x<quotient480>, x<quotient1>, x<quotient0>, #4
    extr x<quotient481>, x<quotient2>, x<quotient1>, #4
    extr x<quotient482>, x<quotient3>, x<quotient2>, #4
    extr x<quotient483>, x<quotient4>, x<quotient3>, #4
    extr x<quotient484>, x<quotient5>, x<quotient4>, #4
    lsr x<quotient485>, x<quotient5>, #4
    adds x<product0>, x<product0>, x<quotient480>
    adcs x<product1>, x<product1>, x<quotient481>
    adcs x<product2>, x<product2>, x<quotient482>
    adcs x<product3>, x<product3>, x<quotient483>
    adcs x<product4>, x<product4>, x<quotient484>
    adc x<product5>, x<product5>, x<quotient485>

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs

    // X <= 2p-1. Subtract p = 48*2^320-1 once when X >= p.
    adds x<reduced0>, x<product0>, #1
    adcs x<reduced1>, x<product1>, xzr
    adcs x<reduced2>, x<product2>, xzr
    adcs x<reduced3>, x<product3>, xzr
    adcs x<reduced4>, x<product4>, xzr
    adc x<reduced5>, x<product5>, xzr
    subs x<reduced5>, x<reduced5>, #48
    csel x<product0>, x<reduced0>, x<product0>, cs
    csel x<product1>, x<reduced1>, x<product1>, cs
    csel x<product2>, x<reduced2>, x<product2>, cs
    csel x<product3>, x<reduced3>, x<product3>, cs
    csel x<product4>, x<reduced4>, x<product4>, cs
    csel x<product5>, x<reduced5>, x<product5>, cs
    str q20, [x0, #0] // @slothy:writes=[field_buffers]
    str q21, [x0, #16] // @slothy:writes=[field_buffers]
    str q22, [x0, #32] // @slothy:writes=[field_buffers]
    stp x<product0>, x<product1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    add x0, x0, #96
    add x1, x1, #96
    add x2, x2, #96
    subs x25, x25, #1
    b.ne .Lfp2_mul4_loop

    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #144
    ret
.size fe3t2p324m1_xp2a1_mul4, .-fe3t2p324m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
