// @id: gf_fp2_4x_27t2p500m1_xp2a1_modmul__7
// @tags: fp2, batch, radix30, packed-common, fmov-pack
// @parent: gf_fp2_4x_27t2p500m1_xp2a1_modmul__5
// @note: Fold the shared product into eight high-half words and use the released registers to retain b1.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe27t2p500m1_xp2a1_mul4
.type fe27t2p500m1_xp2a1_mul4, %function
fe27t2p500m1_xp2a1_mul4:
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
    movi v<pack_zero>.16b, #0
    movz x<q_digit>, #0xffff
    movk x<q_digit>, #0x1af, lsl #16
    movi v<q_last>.16b, #0
    ins v<q_last>.s[0], w<q_digit>
    ldp q<raw0>, q<raw1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x1, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v5.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v6.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v7.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v8.16b, v<digits>.16b, v<radix_mask>.16b
    ext v9.16b, v<raw3>.16b, v<pack_zero>.16b, #12
    ldp q<raw0>, q<raw1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v16.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v17.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v18.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v19.16b, v<digits>.16b, v<radix_mask>.16b
    ext v24.16b, v<raw3>.16b, v<pack_zero>.16b, #12
    ldp q<raw0>, q<raw1>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x2, #96] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v20.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v21.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v22.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v23.16b, v<digits>.16b, v<radix_mask>.16b
    ext v29.16b, v<raw3>.16b, v<pack_zero>.16b, #12
    sub v<diff>.4s, v16.4s, v20.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<b_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<b_carry0>.16b, #12
    add v16.4s, v<diff>.4s, v<incoming>.4s
    sub v<diff>.4s, v17.4s, v21.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<b_carry1>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<b_carry0>.16b, v<b_carry1>.16b, #12
    add v17.4s, v<diff>.4s, v<incoming>.4s
    sub v<diff>.4s, v18.4s, v22.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<b_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<b_carry1>.16b, v<b_carry0>.16b, #12
    add v18.4s, v<diff>.4s, v<incoming>.4s
    sub v<diff>.4s, v19.4s, v23.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<b_carry1>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<b_carry0>.16b, v<b_carry1>.16b, #12
    add v19.4s, v<diff>.4s, v<incoming>.4s
    sub v<diff>.4s, v24.4s, v29.4s
    add v<diff>.4s, v<diff>.4s, v<q_last>.4s
    ushr v<b_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<b_carry1>.16b, v<b_carry0>.16b, #12
    add v24.4s, v<diff>.4s, v<incoming>.4s
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v5.16b, #12
    ext v<neon_shift0>.16b, v5.16b, v6.16b, #4
    ext v<neon_shift1>.16b, v6.16b, v7.16b, #4
    ext v<neon_shift2>.16b, v7.16b, v8.16b, #4
    ext v<neon_shift3>.16b, v8.16b, v9.16b, #4
    mov x<neon_carry>, #0

    // Widened convolution columns 0 and 1.
    umull v<neon_sum0>.2d, v5.2s, v16.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v16.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Widened convolution columns 2 and 3.
    umull2 v<neon_sum0>.2d, v5.4s, v16.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v16.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v16.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v16.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Widened convolution columns 4 and 5.
    umull v<neon_sum0>.2d, v6.2s, v16.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v16.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v16.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v16.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v17.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Widened convolution columns 6 and 7.
    umull2 v<neon_sum0>.2d, v6.4s, v16.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v16.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v16.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v16.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v17.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Widened convolution columns 8 and 9.
    umull v<neon_sum0>.2d, v7.2s, v16.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v16.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v16.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v16.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v18.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Widened convolution columns 10 and 11.
    umull2 v<neon_sum0>.2d, v7.4s, v16.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v16.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v16.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v16.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v18.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Widened convolution columns 12 and 13.
    umull v<neon_sum0>.2d, v8.2s, v16.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v16.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v16.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v16.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v19.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Widened convolution columns 14 and 15.
    umull2 v<neon_sum0>.2d, v8.4s, v16.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v16.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v16.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v16.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v19.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v19.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Widened convolution columns 16 and 17.
    umull v<neon_sum0>.2d, v9.2s, v16.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v16.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v16.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v16.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v19.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v19.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Widened convolution columns 18 and 19.
    umull v<neon_sum0>.2d, v9.2s, v16.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v16.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v17.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v17.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v19.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v19.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Widened convolution columns 20 and 21.
    umull v<neon_sum0>.2d, v9.2s, v17.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v17.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v17.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v17.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v19.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v19.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #24
    lsr x<product10>, x<neon_chunk>, #40

    // Widened convolution columns 22 and 23.
    umull v<neon_sum0>.2d, v9.2s, v17.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v17.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v18.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v18.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v19.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v19.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #20
    lsr x<product11>, x<neon_chunk>, #44

    // Widened convolution columns 24 and 25.
    umull v<neon_sum0>.2d, v9.2s, v18.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v18.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v18.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v18.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v19.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v19.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #16
    lsr x<product12>, x<neon_chunk>, #48

    // Widened convolution columns 26 and 27.
    umull v<neon_sum0>.2d, v9.2s, v18.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v18.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v19.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v19.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v19.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v19.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #12
    lsr x<product13>, x<neon_chunk>, #52

    // Widened convolution columns 28 and 29.
    umull v<neon_sum0>.2d, v9.2s, v19.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v19.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v19.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v19.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    lsr x<product14>, x<neon_chunk>, #56

    // Widened convolution columns 30 and 31.
    umull v<neon_sum0>.2d, v9.2s, v19.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v19.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #4

    // Widened convolution columns 32 and 33.
    umull v<neon_sum0>.2d, v9.2s, v24.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    mov x<product15>, x<neon_even>
    extr x<upper0>, x<product8>, x<product7>, #52
    extr x<upper1>, x<product9>, x<product8>, #52
    extr x<upper2>, x<product10>, x<product9>, #52
    extr x<upper3>, x<product11>, x<product10>, #52
    extr x<upper4>, x<product12>, x<product11>, #52
    extr x<upper5>, x<product13>, x<product12>, #52
    extr x<upper6>, x<product14>, x<product13>, #52
    extr x<upper7>, x<product15>, x<product14>, #52
    and x<product7>, x<product7>, #0xfffffffffffff
    mov x<factor>, #27
    umulh x<upper_mul0>, x<product0>, x<factor>
    mul x<product0>, x<product0>, x<factor>
    umulh x<upper_mul1>, x<product1>, x<factor>
    mul x<product1>, x<product1>, x<factor>
    adds x<product1>, x<product1>, x<upper_mul0>
    umulh x<upper_mul0>, x<product2>, x<factor>
    mul x<product2>, x<product2>, x<factor>
    adcs x<product2>, x<product2>, x<upper_mul1>
    umulh x<upper_mul1>, x<product3>, x<factor>
    mul x<product3>, x<product3>, x<factor>
    adcs x<product3>, x<product3>, x<upper_mul0>
    umulh x<upper_mul0>, x<product4>, x<factor>
    mul x<product4>, x<product4>, x<factor>
    adcs x<product4>, x<product4>, x<upper_mul1>
    umulh x<upper_mul1>, x<product5>, x<factor>
    mul x<product5>, x<product5>, x<factor>
    adcs x<product5>, x<product5>, x<upper_mul0>
    umulh x<upper_mul0>, x<product6>, x<factor>
    mul x<product6>, x<product6>, x<factor>
    adcs x<product6>, x<product6>, x<upper_mul1>
    mul x<product7>, x<product7>, x<factor>
    adc x<product7>, x<product7>, x<upper_mul0>
    adds x<product0>, x<product0>, x<upper0>
    adcs x<product1>, x<product1>, x<upper1>
    adcs x<product2>, x<product2>, x<upper2>
    adcs x<product3>, x<product3>, x<upper3>
    adcs x<product4>, x<product4>, x<upper4>
    adcs x<product5>, x<product5>, x<upper5>
    adcs x<product6>, x<product6>, x<upper6>
    adc x<product7>, x<product7>, x<upper7>
    fmov d16, x<product0>
    ins v16.d[1], x<product1>
    fmov d17, x<product2>
    ins v17.d[1], x<product3>
    fmov d18, x<product4>
    ins v18.d[1], x<product5>
    fmov d19, x<product6>
    ins v19.d[1], x<product7>
slothy_zone0_end:

slothy_zone1_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #2
    movi v<pack_zero>.16b, #0
    movz x<q_digit>, #0xffff
    movk x<q_digit>, #0x1af, lsl #16
    movi v<q_last>.16b, #0
    ins v<q_last>.s[0], w<q_digit>
    ldp q<raw0>, q<raw1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v24.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v25.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v26.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v27.16b, v<digits>.16b, v<radix_mask>.16b
    ext v28.16b, v<raw3>.16b, v<pack_zero>.16b, #12
    sub v<diff>.4s, v24.4s, v5.4s
    add v<sum>.4s, v24.4s, v5.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<diff_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<diff_carry0>.16b, #12
    add v24.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry0>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<pack_zero>.16b, v<sum_carry0>.16b, #12
    add v5.4s, v<sum>.4s, v<incoming>.4s
    sub v<diff>.4s, v25.4s, v6.4s
    add v<sum>.4s, v25.4s, v6.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<diff_carry1>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<diff_carry0>.16b, v<diff_carry1>.16b, #12
    add v25.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry1>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<sum_carry0>.16b, v<sum_carry1>.16b, #12
    add v6.4s, v<sum>.4s, v<incoming>.4s
    sub v<diff>.4s, v26.4s, v7.4s
    add v<sum>.4s, v26.4s, v7.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<diff_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<diff_carry1>.16b, v<diff_carry0>.16b, #12
    add v26.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry0>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<sum_carry1>.16b, v<sum_carry0>.16b, #12
    add v7.4s, v<sum>.4s, v<incoming>.4s
    sub v<diff>.4s, v27.4s, v8.4s
    add v<sum>.4s, v27.4s, v8.4s
    add v<diff>.4s, v<diff>.4s, v<radix_mask>.4s
    ushr v<diff_carry1>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<diff_carry0>.16b, v<diff_carry1>.16b, #12
    add v27.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry1>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<sum_carry0>.16b, v<sum_carry1>.16b, #12
    add v8.4s, v<sum>.4s, v<incoming>.4s
    sub v<diff>.4s, v28.4s, v9.4s
    add v<sum>.4s, v28.4s, v9.4s
    add v<diff>.4s, v<diff>.4s, v<q_last>.4s
    ushr v<diff_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<diff_carry1>.16b, v<diff_carry0>.16b, #12
    add v28.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry0>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<radix_mask>.16b
    ext v<incoming>.16b, v<sum_carry1>.16b, v<sum_carry0>.16b, #12
    add v9.4s, v<sum>.4s, v<incoming>.4s
    ldp q<raw0>, q<raw1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp q<raw2>, q<raw3>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<upper>.16b, v<raw0>.16b, v<raw0>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<raw0>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right0>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw0>.16b, v<raw1>.16b, #15
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw1>.16b, v<raw2>.16b, #14
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<aligned>.16b, v<raw2>.16b, v<raw3>.16b, #13
    ext v<upper>.16b, v<aligned>.16b, v<aligned>.16b, #7
    ushr v<upper>.2d, v<upper>.2d, #4
    zip1 v<pairs>.2d, v<aligned>.2d, v<upper>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<neon_right3>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<neon_right4>.16b, v<raw3>.16b, v<pack_zero>.16b, #12
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v24.16b, #12
    ext v<neon_shift0>.16b, v24.16b, v25.16b, #4
    ext v<neon_shift1>.16b, v25.16b, v26.16b, #4
    ext v<neon_shift2>.16b, v26.16b, v27.16b, #4
    ext v<neon_shift3>.16b, v27.16b, v28.16b, #4
    mov x<neon_carry>, #0

    // Widened convolution columns 0 and 1.
    umull v<neon_sum0>.2d, v24.2s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right0>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Widened convolution columns 2 and 3.
    umull2 v<neon_sum0>.2d, v24.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right0>.s[2]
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

    // Widened convolution columns 4 and 5.
    umull v<neon_sum0>.2d, v25.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right1>.s[0]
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

    // Widened convolution columns 6 and 7.
    umull2 v<neon_sum0>.2d, v25.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right1>.s[2]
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

    // Widened convolution columns 8 and 9.
    umull v<neon_sum0>.2d, v26.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right2>.s[0]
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

    // Widened convolution columns 10 and 11.
    umull2 v<neon_sum0>.2d, v26.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right2>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Widened convolution columns 12 and 13.
    umull v<neon_sum0>.2d, v27.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Widened convolution columns 14 and 15.
    umull2 v<neon_sum0>.2d, v27.4s, v<neon_right0>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[1]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v<neon_right3>.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Widened convolution columns 16 and 17.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right0>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[1]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right0>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right0>.s[3]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v24.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Widened convolution columns 18 and 19.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right0>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right0>.s[3]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right1>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[1]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v24.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Widened convolution columns 20 and 21.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right1>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[1]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right1>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right1>.s[3]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v25.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #24
    lsr x<product10>, x<neon_chunk>, #40

    // Widened convolution columns 22 and 23.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right1>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right1>.s[3]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right2>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[1]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v25.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #20
    lsr x<product11>, x<neon_chunk>, #44

    // Widened convolution columns 24 and 25.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right2>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[1]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right2>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right2>.s[3]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v26.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #16
    lsr x<product12>, x<neon_chunk>, #48

    // Widened convolution columns 26 and 27.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right2>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right2>.s[3]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right3>.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[1]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v26.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #12
    lsr x<product13>, x<neon_chunk>, #52

    // Widened convolution columns 28 and 29.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right3>.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[1]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right3>.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v<neon_right3>.s[3]
    umlal v<neon_sum0>.2d, v27.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    lsr x<product14>, x<neon_chunk>, #56

    // Widened convolution columns 30 and 31.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right3>.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v<neon_right3>.s[3]
    umlal2 v<neon_sum0>.2d, v27.4s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #4

    // Widened convolution columns 32 and 33.
    umull v<neon_sum0>.2d, v28.2s, v<neon_right4>.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    mov x<product15>, x<neon_even>
    extr x<upper0>, x<product8>, x<product7>, #52
    extr x<upper1>, x<product9>, x<product8>, #52
    extr x<upper2>, x<product10>, x<product9>, #52
    extr x<upper3>, x<product11>, x<product10>, #52
    extr x<upper4>, x<product12>, x<product11>, #52
    extr x<upper5>, x<product13>, x<product12>, #52
    extr x<upper6>, x<product14>, x<product13>, #52
    extr x<upper7>, x<product15>, x<product14>, #52
    umov x<cached0>, v16.d[0]
    adds x<upper0>, x<cached0>, x<upper0>
    umov x<cached0>, v16.d[1]
    adcs x<upper1>, x<cached0>, x<upper1>
    umov x<cached0>, v17.d[0]
    adcs x<upper2>, x<cached0>, x<upper2>
    umov x<cached0>, v17.d[1]
    adcs x<upper3>, x<cached0>, x<upper3>
    umov x<cached0>, v18.d[0]
    adcs x<upper4>, x<cached0>, x<upper4>
    umov x<cached0>, v18.d[1]
    adcs x<upper5>, x<cached0>, x<upper5>
    umov x<cached0>, v19.d[0]
    adcs x<upper6>, x<cached0>, x<upper6>
    umov x<cached0>, v19.d[1]
    adc x<upper7>, x<cached0>, x<upper7>
    movz x<recip>, #0xb426
    movk x<recip>, #0xd097, lsl #16
    movk x<recip>, #0x425e, lsl #32
    movk x<recip>, #0x97b, lsl #48
    mov x<divisor>, #27
    ubfx x<high9>, x<upper7>, #38, #26
    extr x<high8>, x<upper7>, x<upper6>, #48
    and x<high8>, x<high8>, #0x3fffffffffffff
    extr x<high7>, x<upper6>, x<upper5>, #58
    and x<high7>, x<high7>, #0x3fffffffffffff
    ubfx x<high6>, x<upper5>, #4, #54
    extr x<high5>, x<upper5>, x<upper4>, #14
    and x<high5>, x<high5>, #0x3fffffffffffff
    extr x<high4>, x<upper4>, x<upper3>, #24
    and x<high4>, x<high4>, #0x3fffffffffffff
    extr x<high3>, x<upper3>, x<upper2>, #34
    and x<high3>, x<high3>, #0x3fffffffffffff
    extr x<high2>, x<upper2>, x<upper1>, #44
    and x<high2>, x<high2>, #0x3fffffffffffff
    extr x<high1>, x<upper1>, x<upper0>, #54
    and x<high1>, x<high1>, #0x3fffffffffffff
    ubfx x<high0>, x<upper0>, #0, #54
    movz x<radix_quot>, #0x25ed
    movk x<radix_quot>, #0x97b4, lsl #16
    movk x<radix_quot>, #0x5ed0, lsl #32
    movk x<radix_quot>, #0x2, lsl #48
    add x<high8>, x<high8>, x<high9>
    add x<high7>, x<high7>, x<high8>
    add x<high6>, x<high6>, x<high7>
    add x<high5>, x<high5>, x<high6>
    add x<high4>, x<high4>, x<high5>
    add x<high3>, x<high3>, x<high4>
    add x<high2>, x<high2>, x<high3>
    add x<high1>, x<high1>, x<high2>
    add x<high0>, x<high0>, x<high1>
    umulh x<floor>, x<high0>, x<recip>
    msub x<remainder>, x<floor>, x<divisor>, x<high0>
    madd x<digit>, x<radix_quot>, x<high1>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    mov x<quot0>, x<digit>
    umulh x<floor>, x<high1>, x<recip>
    madd x<digit>, x<radix_quot>, x<high2>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot0>, x<quot0>, x<digit>, lsl #54
    lsr x<quot1>, x<digit>, #10
    umulh x<floor>, x<high2>, x<recip>
    madd x<digit>, x<radix_quot>, x<high3>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot1>, x<quot1>, x<digit>, lsl #44
    lsr x<quot2>, x<digit>, #20
    umulh x<floor>, x<high3>, x<recip>
    madd x<digit>, x<radix_quot>, x<high4>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot2>, x<quot2>, x<digit>, lsl #34
    lsr x<quot3>, x<digit>, #30
    umulh x<floor>, x<high4>, x<recip>
    madd x<digit>, x<radix_quot>, x<high5>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot3>, x<quot3>, x<digit>, lsl #24
    lsr x<quot4>, x<digit>, #40
    umulh x<floor>, x<high5>, x<recip>
    madd x<digit>, x<radix_quot>, x<high6>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot4>, x<quot4>, x<digit>, lsl #14
    lsr x<quot5>, x<digit>, #50
    umulh x<floor>, x<high6>, x<recip>
    madd x<digit>, x<radix_quot>, x<high7>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot5>, x<quot5>, x<digit>, lsl #4
    umulh x<floor>, x<high7>, x<recip>
    madd x<digit>, x<radix_quot>, x<high8>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot5>, x<quot5>, x<digit>, lsl #58
    lsr x<quot6>, x<digit>, #6
    umulh x<floor>, x<high8>, x<recip>
    madd x<digit>, x<radix_quot>, x<high9>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot6>, x<quot6>, x<digit>, lsl #48
    lsr x<quot7>, x<digit>, #16
    umulh x<floor>, x<high9>, x<recip>
    orr x<quot7>, x<quot7>, x<floor>, lsl #38
    and x<product7>, x<product7>, #0xfffffffffffff
    orr x<product7>, x<product7>, x<remainder>, lsl #52
    adds x<product0>, x<product0>, x<quot0>
    adcs x<product1>, x<product1>, x<quot1>
    adcs x<product2>, x<product2>, x<quot2>
    adcs x<product3>, x<product3>, x<quot3>
    adcs x<product4>, x<product4>, x<quot4>
    adcs x<product5>, x<product5>, x<quot5>
    adcs x<product6>, x<product6>, x<quot6>
    adc x<product7>, x<product7>, x<quot7>
    lsr x<h>, x<product7>, #52
    add x<nine>, x<h>, x<h>, lsl #3
    add x<estimate>, x<h>, x<nine>, lsl #1
    lsr x<k>, x<estimate>, #9
    mov x<scale>, #0x1b0000000000000
    msub x<product7>, x<k>, x<scale>, x<product7>
    add x<k>, x<k>, #1
    adds x<product0>, x<product0>, x<k>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    cmp x<product7>, x<scale>
    csel x<adjust>, x<scale>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    sub x<product7>, x<product7>, x<adjust>
    fmov d24, x<product0>
    ins v24.d[1], x<product1>
    fmov d25, x<product2>
    ins v25.d[1], x<product3>
    fmov d26, x<product4>
    ins v26.d[1], x<product5>
    fmov d27, x<product6>
    ins v27.d[1], x<product7>
slothy_zone1_end:

slothy_zone2_begin:
    movi v<neon_zero>.16b, #0
    ext v<neon_first>.16b, v<neon_zero>.16b, v5.16b, #12
    ext v<neon_shift0>.16b, v5.16b, v6.16b, #4
    ext v<neon_shift1>.16b, v6.16b, v7.16b, #4
    ext v<neon_shift2>.16b, v7.16b, v8.16b, #4
    ext v<neon_shift3>.16b, v8.16b, v9.16b, #4
    mov x<neon_carry>, #0

    // Widened convolution columns 0 and 1.
    umull v<neon_sum0>.2d, v5.2s, v20.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v20.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    mov x<product0>, x<neon_chunk>

    // Widened convolution columns 2 and 3.
    umull2 v<neon_sum0>.2d, v5.4s, v20.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v20.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v20.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v20.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product0>, x<product0>, x<neon_chunk>, lsl #60
    lsr x<product1>, x<neon_chunk>, #4

    // Widened convolution columns 4 and 5.
    umull v<neon_sum0>.2d, v6.2s, v20.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v20.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v20.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v20.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v21.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v21.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product1>, x<product1>, x<neon_chunk>, lsl #56
    lsr x<product2>, x<neon_chunk>, #8

    // Widened convolution columns 6 and 7.
    umull2 v<neon_sum0>.2d, v6.4s, v20.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v20.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v20.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v20.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v21.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v21.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v21.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v21.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product2>, x<product2>, x<neon_chunk>, lsl #52
    lsr x<product3>, x<neon_chunk>, #12

    // Widened convolution columns 8 and 9.
    umull v<neon_sum0>.2d, v7.2s, v20.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v20.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v20.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v20.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v21.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v21.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v21.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v21.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v22.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v22.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product3>, x<product3>, x<neon_chunk>, lsl #48
    lsr x<product4>, x<neon_chunk>, #16

    // Widened convolution columns 10 and 11.
    umull2 v<neon_sum0>.2d, v7.4s, v20.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v20.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v20.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v20.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v21.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v21.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v21.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v21.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v22.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v22.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v22.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v22.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product4>, x<product4>, x<neon_chunk>, lsl #44
    lsr x<product5>, x<neon_chunk>, #20

    // Widened convolution columns 12 and 13.
    umull v<neon_sum0>.2d, v8.2s, v20.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v20.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v20.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v20.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v21.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v21.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v21.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v21.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v22.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v22.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v22.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v22.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v23.s[0]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v23.s[1]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product5>, x<product5>, x<neon_chunk>, lsl #40
    lsr x<product6>, x<neon_chunk>, #24

    // Widened convolution columns 14 and 15.
    umull2 v<neon_sum0>.2d, v8.4s, v20.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v20.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v20.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v20.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v21.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v21.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v21.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v21.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v22.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v22.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v22.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v22.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v23.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v23.s[1]
    umlal v<neon_sum0>.2d, v5.2s, v23.s[2]
    umlal v<neon_sum0>.2d, v<neon_first>.2s, v23.s[3]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product6>, x<product6>, x<neon_chunk>, lsl #36
    lsr x<product7>, x<neon_chunk>, #28

    // Widened convolution columns 16 and 17.
    umull v<neon_sum0>.2d, v9.2s, v20.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v20.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v20.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v20.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v21.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v21.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v21.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v21.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v22.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v22.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v22.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v22.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v23.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v23.s[1]
    umlal2 v<neon_sum0>.2d, v5.4s, v23.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift0>.2s, v23.s[3]
    umlal v<neon_sum0>.2d, v5.2s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product7>, x<product7>, x<neon_chunk>, lsl #32
    lsr x<product8>, x<neon_chunk>, #32

    // Widened convolution columns 18 and 19.
    umull v<neon_sum0>.2d, v9.2s, v20.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v20.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v21.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v21.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v21.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v21.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v22.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v22.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v22.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v22.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v23.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v23.s[1]
    umlal v<neon_sum0>.2d, v6.2s, v23.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift0>.4s, v23.s[3]
    umlal2 v<neon_sum0>.2d, v5.4s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product8>, x<product8>, x<neon_chunk>, lsl #28
    lsr x<product9>, x<neon_chunk>, #36

    // Widened convolution columns 20 and 21.
    umull v<neon_sum0>.2d, v9.2s, v21.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v21.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v21.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v21.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v22.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v22.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v22.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v22.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v23.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v23.s[1]
    umlal2 v<neon_sum0>.2d, v6.4s, v23.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift1>.2s, v23.s[3]
    umlal v<neon_sum0>.2d, v6.2s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product9>, x<product9>, x<neon_chunk>, lsl #24
    lsr x<product10>, x<neon_chunk>, #40

    // Widened convolution columns 22 and 23.
    umull v<neon_sum0>.2d, v9.2s, v21.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v21.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v22.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v22.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v22.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v22.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v23.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v23.s[1]
    umlal v<neon_sum0>.2d, v7.2s, v23.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift1>.4s, v23.s[3]
    umlal2 v<neon_sum0>.2d, v6.4s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product10>, x<product10>, x<neon_chunk>, lsl #20
    lsr x<product11>, x<neon_chunk>, #44

    // Widened convolution columns 24 and 25.
    umull v<neon_sum0>.2d, v9.2s, v22.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v22.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v22.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v22.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v23.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v23.s[1]
    umlal2 v<neon_sum0>.2d, v7.4s, v23.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift2>.2s, v23.s[3]
    umlal v<neon_sum0>.2d, v7.2s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product11>, x<product11>, x<neon_chunk>, lsl #16
    lsr x<product12>, x<neon_chunk>, #48

    // Widened convolution columns 26 and 27.
    umull v<neon_sum0>.2d, v9.2s, v22.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v22.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v23.s[0]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v23.s[1]
    umlal v<neon_sum0>.2d, v8.2s, v23.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift2>.4s, v23.s[3]
    umlal2 v<neon_sum0>.2d, v7.4s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product12>, x<product12>, x<neon_chunk>, lsl #12
    lsr x<product13>, x<neon_chunk>, #52

    // Widened convolution columns 28 and 29.
    umull v<neon_sum0>.2d, v9.2s, v23.s[0]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v23.s[1]
    umlal2 v<neon_sum0>.2d, v8.4s, v23.s[2]
    umlal v<neon_sum0>.2d, v<neon_shift3>.2s, v23.s[3]
    umlal v<neon_sum0>.2d, v8.2s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product13>, x<product13>, x<neon_chunk>, lsl #8
    lsr x<product14>, x<neon_chunk>, #56

    // Widened convolution columns 30 and 31.
    umull v<neon_sum0>.2d, v9.2s, v23.s[2]
    umlal2 v<neon_sum0>.2d, v<neon_shift3>.4s, v23.s[3]
    umlal2 v<neon_sum0>.2d, v8.4s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    umov x<neon_odd>, v<neon_sum0>.d[1]
    add x<neon_odd>, x<neon_odd>, x<neon_even>, lsr #30
    and x<neon_chunk>, x<neon_even>, #0x3fffffff
    bfi x<neon_chunk>, x<neon_odd>, #30, #30
    lsr x<neon_carry>, x<neon_odd>, #30
    orr x<product14>, x<product14>, x<neon_chunk>, lsl #4

    // Widened convolution columns 32 and 33.
    umull v<neon_sum0>.2d, v9.2s, v29.s[0]
    umov x<neon_even>, v<neon_sum0>.d[0]
    add x<neon_even>, x<neon_even>, x<neon_carry>
    mov x<product15>, x<neon_even>
    extr x<upper0>, x<product8>, x<product7>, #52
    extr x<upper1>, x<product9>, x<product8>, #52
    extr x<upper2>, x<product10>, x<product9>, #52
    extr x<upper3>, x<product11>, x<product10>, #52
    extr x<upper4>, x<product12>, x<product11>, #52
    extr x<upper5>, x<product13>, x<product12>, #52
    extr x<upper6>, x<product14>, x<product13>, #52
    extr x<upper7>, x<product15>, x<product14>, #52
    umov x<cached0>, v16.d[0]
    adds x<upper0>, x<cached0>, x<upper0>
    umov x<cached0>, v16.d[1]
    adcs x<upper1>, x<cached0>, x<upper1>
    umov x<cached0>, v17.d[0]
    adcs x<upper2>, x<cached0>, x<upper2>
    umov x<cached0>, v17.d[1]
    adcs x<upper3>, x<cached0>, x<upper3>
    umov x<cached0>, v18.d[0]
    adcs x<upper4>, x<cached0>, x<upper4>
    umov x<cached0>, v18.d[1]
    adcs x<upper5>, x<cached0>, x<upper5>
    umov x<cached0>, v19.d[0]
    adcs x<upper6>, x<cached0>, x<upper6>
    umov x<cached0>, v19.d[1]
    adc x<upper7>, x<cached0>, x<upper7>
    movz x<recip>, #0xb426
    movk x<recip>, #0xd097, lsl #16
    movk x<recip>, #0x425e, lsl #32
    movk x<recip>, #0x97b, lsl #48
    mov x<divisor>, #27
    ubfx x<high9>, x<upper7>, #38, #26
    extr x<high8>, x<upper7>, x<upper6>, #48
    and x<high8>, x<high8>, #0x3fffffffffffff
    extr x<high7>, x<upper6>, x<upper5>, #58
    and x<high7>, x<high7>, #0x3fffffffffffff
    ubfx x<high6>, x<upper5>, #4, #54
    extr x<high5>, x<upper5>, x<upper4>, #14
    and x<high5>, x<high5>, #0x3fffffffffffff
    extr x<high4>, x<upper4>, x<upper3>, #24
    and x<high4>, x<high4>, #0x3fffffffffffff
    extr x<high3>, x<upper3>, x<upper2>, #34
    and x<high3>, x<high3>, #0x3fffffffffffff
    extr x<high2>, x<upper2>, x<upper1>, #44
    and x<high2>, x<high2>, #0x3fffffffffffff
    extr x<high1>, x<upper1>, x<upper0>, #54
    and x<high1>, x<high1>, #0x3fffffffffffff
    ubfx x<high0>, x<upper0>, #0, #54
    movz x<radix_quot>, #0x25ed
    movk x<radix_quot>, #0x97b4, lsl #16
    movk x<radix_quot>, #0x5ed0, lsl #32
    movk x<radix_quot>, #0x2, lsl #48
    add x<high8>, x<high8>, x<high9>
    add x<high7>, x<high7>, x<high8>
    add x<high6>, x<high6>, x<high7>
    add x<high5>, x<high5>, x<high6>
    add x<high4>, x<high4>, x<high5>
    add x<high3>, x<high3>, x<high4>
    add x<high2>, x<high2>, x<high3>
    add x<high1>, x<high1>, x<high2>
    add x<high0>, x<high0>, x<high1>
    umulh x<floor>, x<high0>, x<recip>
    msub x<remainder>, x<floor>, x<divisor>, x<high0>
    madd x<digit>, x<radix_quot>, x<high1>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    mov x<quot0>, x<digit>
    umulh x<floor>, x<high1>, x<recip>
    madd x<digit>, x<radix_quot>, x<high2>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot0>, x<quot0>, x<digit>, lsl #54
    lsr x<quot1>, x<digit>, #10
    umulh x<floor>, x<high2>, x<recip>
    madd x<digit>, x<radix_quot>, x<high3>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot1>, x<quot1>, x<digit>, lsl #44
    lsr x<quot2>, x<digit>, #20
    umulh x<floor>, x<high3>, x<recip>
    madd x<digit>, x<radix_quot>, x<high4>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot2>, x<quot2>, x<digit>, lsl #34
    lsr x<quot3>, x<digit>, #30
    umulh x<floor>, x<high4>, x<recip>
    madd x<digit>, x<radix_quot>, x<high5>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot3>, x<quot3>, x<digit>, lsl #24
    lsr x<quot4>, x<digit>, #40
    umulh x<floor>, x<high5>, x<recip>
    madd x<digit>, x<radix_quot>, x<high6>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot4>, x<quot4>, x<digit>, lsl #14
    lsr x<quot5>, x<digit>, #50
    umulh x<floor>, x<high6>, x<recip>
    madd x<digit>, x<radix_quot>, x<high7>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot5>, x<quot5>, x<digit>, lsl #4
    umulh x<floor>, x<high7>, x<recip>
    madd x<digit>, x<radix_quot>, x<high8>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot5>, x<quot5>, x<digit>, lsl #58
    lsr x<quot6>, x<digit>, #6
    umulh x<floor>, x<high8>, x<recip>
    madd x<digit>, x<radix_quot>, x<high9>, x<floor>
    and x<digit>, x<digit>, #0x3fffffffffffff
    orr x<quot6>, x<quot6>, x<digit>, lsl #48
    lsr x<quot7>, x<digit>, #16
    umulh x<floor>, x<high9>, x<recip>
    orr x<quot7>, x<quot7>, x<floor>, lsl #38
    and x<product7>, x<product7>, #0xfffffffffffff
    orr x<product7>, x<product7>, x<remainder>, lsl #52
    adds x<product0>, x<product0>, x<quot0>
    adcs x<product1>, x<product1>, x<quot1>
    adcs x<product2>, x<product2>, x<quot2>
    adcs x<product3>, x<product3>, x<quot3>
    adcs x<product4>, x<product4>, x<quot4>
    adcs x<product5>, x<product5>, x<quot5>
    adcs x<product6>, x<product6>, x<quot6>
    adc x<product7>, x<product7>, x<quot7>
    lsr x<h>, x<product7>, #52
    add x<nine>, x<h>, x<h>, lsl #3
    add x<estimate>, x<h>, x<nine>, lsl #1
    lsr x<k>, x<estimate>, #9
    mov x<scale>, #0x1b0000000000000
    msub x<product7>, x<k>, x<scale>, x<product7>
    add x<k>, x<k>, #1
    adds x<product0>, x<product0>, x<k>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adcs x<product5>, x<product5>, xzr
    adcs x<product6>, x<product6>, xzr
    adc x<product7>, x<product7>, xzr
    cmp x<product7>, x<scale>
    csel x<adjust>, x<scale>, xzr, cs
    sbcs x<product0>, x<product0>, xzr
    sbcs x<product1>, x<product1>, xzr
    sbcs x<product2>, x<product2>, xzr
    sbcs x<product3>, x<product3>, xzr
    sbcs x<product4>, x<product4>, xzr
    sbcs x<product5>, x<product5>, xzr
    sbcs x<product6>, x<product6>, xzr
    sbc x<product7>, x<product7>, xzr
    sub x<product7>, x<product7>, x<adjust>
    str q24, [x0, #0] // @slothy:writes=[field_buffers]
    str q25, [x0, #16] // @slothy:writes=[field_buffers]
    str q26, [x0, #32] // @slothy:writes=[field_buffers]
    str q27, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product0>, x<product1>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #80] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #96] // @slothy:writes=[field_buffers]
    stp x<product6>, x<product7>, [x0, #112] // @slothy:writes=[field_buffers]
slothy_zone2_end:
    add x0, x0, #128
    add x1, x1, #128
    add x2, x2, #128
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
.size fe27t2p500m1_xp2a1_mul4, .-fe27t2p500m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
