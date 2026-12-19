// @id: gf_fp2_3t2p324m1_xp2a1_modmul__10
// @tags: fp2, karatsuba, neon, canonical, fmov-pack, mixed-wrapped
// @parent: gf_fp2_3t2p324m1_xp2a1_modmul__9
// @note: Wrap unsigned radix-27 Gauss columns at bit 324 and fold the shared scalar product into the same six-word scale.

// p = 3 * 2^324 - 1. Each coefficient is six canonical little-endian uint64_t limbs.
// x0 = out, x1 = a, x2 = b. The constant coefficient comes first.
// The memory tag orders the input loads before the output stores for in-place calls.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul
.type fe3t2p324m1_xp2a1_mul, %function
fe3t2p324m1_xp2a1_mul:
    stp x19, x20, [sp, #-144]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
slothy_zone0_begin:
    movi v<radix_mask>.16b, #255
    ushr v<radix_mask>.4s, v<radix_mask>.4s, #5
    movi v<pack_zero>.16b, #0

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<a3>.2d, v<last_digit>.2d, #4

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<u0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<u1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<u2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<u3>.2d, v<last_digit>.2d, #4

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<b3>.2d, v<last_digit>.2d, #4

    // Unpack four 27-bit digits from each vector block.
    ldp q<unpack0>, q<unpack1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<unpack2>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<unpack0>.16b, v<unpack1>.16b, #13
    ext v<block2>.16b, v<unpack1>.16b, v<unpack2>.16b, #11
    ext v<high_pair>.16b, v<unpack0>.16b, v<unpack0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<unpack0>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v0>.16b, v<digits>.16b, v<radix_mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<digit_pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v1>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #27
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v2>.16b, v<digits>.16b, v<radix_mask>.16b
    ext v<last_digit>.16b, v<unpack2>.16b, v<pack_zero>.16b, #8
    ushr v<v3>.2d, v<last_digit>.2d, #4
    sub v<ad>.4s, v<a0>.4s, v<u0>.4s
    add v<as>.4s, v<a0>.4s, v<u0>.4s
    add v<ad>.4s, v<ad>.4s, v<radix_mask>.4s
    zip1 v<ga0>.4s, v<ad>.4s, v<as>.4s
    zip1 v<gb0>.4s, v<b0>.4s, v<v0>.4s
    zip2 v<ga1>.4s, v<ad>.4s, v<as>.4s
    zip2 v<gb1>.4s, v<b0>.4s, v<v0>.4s
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    sub v<ad>.4s, v<a1>.4s, v<u1>.4s
    add v<as>.4s, v<a1>.4s, v<u1>.4s
    add v<ad>.4s, v<ad>.4s, v<radix_mask>.4s
    zip1 v<ga2>.4s, v<ad>.4s, v<as>.4s
    zip1 v<gb2>.4s, v<b1>.4s, v<v1>.4s
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    zip2 v<ga3>.4s, v<ad>.4s, v<as>.4s
    zip2 v<gb3>.4s, v<b1>.4s, v<v1>.4s
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    sub v<ad>.4s, v<a2>.4s, v<u2>.4s
    add v<as>.4s, v<a2>.4s, v<u2>.4s
    add v<ad>.4s, v<ad>.4s, v<radix_mask>.4s
    zip1 v<ga4>.4s, v<ad>.4s, v<as>.4s
    zip1 v<gb4>.4s, v<b2>.4s, v<v2>.4s
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<ad>.4s, v<as>.4s
    zip2 v<gb5>.4s, v<b2>.4s, v<v2>.4s
    sub v<ad>.4s, v<a3>.4s, v<u3>.4s
    add v<as>.4s, v<a3>.4s, v<u3>.4s
    movi v<modulus_digit>.4s, #2
    add v<ad>.4s, v<ad>.4s, v<modulus_digit>.4s
    zip1 v<ga6>.4s, v<ad>.4s, v<as>.4s
    zip1 v<gb6>.4s, v<b3>.4s, v<v3>.4s
    ldp x<br0>, x<br1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<br2>, x<br3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<br4>, x<br5>, [x2, #32] // @slothy:reads=[field_buffers]
    ldp x<bi0>, x<bi1>, [x2, #48] // @slothy:reads=[field_buffers]
    ldp x<bi2>, x<bi3>, [x2, #64] // @slothy:reads=[field_buffers]
    ldp x<bi4>, x<bi5>, [x2, #80] // @slothy:reads=[field_buffers]
    cmp x<br5>, #48
    sbcs x<bd0>, x<br0>, x<bi0>
    sbcs x<bd1>, x<br1>, x<bi1>
    sbcs x<bd2>, x<br2>, x<bi2>
    sbcs x<bd3>, x<br3>, x<bi3>
    sbcs x<bd4>, x<br4>, x<bi4>
    sbc x<bd5>, x<br5>, x<bi5>
    add x<bd5>, x<bd5>, #48
    ldp x<ai0>, x<ai1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<ai2>, x<ai3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<ai4>, x<ai5>, [x1, #80] // @slothy:reads=[field_buffers]
    umull v<low>.2d, v<ga0>.2s, v<gb0>.2s
    umull v<wrapped0>.2d, v<ga6>.2s, v<gb0>.2s
    umlal2 v<wrapped0>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<wrapped0>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<wrapped0>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<wrapped0>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<wrapped0>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<wrapped0>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<wrapped0>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<wrapped0>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<wrapped0>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<wrapped0>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<wrapped0>.2d, v<ga0>.4s, v<gb5>.4s
    umlal v<wrapped0>.2d, v<ga0>.2s, v<gb6>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    orr v20.16b, v<wrapped0>.16b, v<wrapped0>.16b
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<low>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<low>.2d, v<ga0>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull v<wrapped1>.2d, v<ga6>.2s, v<swapped>.2s
    umlal2 v<wrapped1>.2d, v<ga5>.4s, v<gs1>.4s
    umlal v<wrapped1>.2d, v<ga5>.2s, v<gs1>.2s
    umlal2 v<wrapped1>.2d, v<ga4>.4s, v<gs2>.4s
    umlal v<wrapped1>.2d, v<ga4>.2s, v<gs2>.2s
    umlal2 v<wrapped1>.2d, v<ga3>.4s, v<gs3>.4s
    umlal v<wrapped1>.2d, v<ga3>.2s, v<gs3>.2s
    umlal2 v<wrapped1>.2d, v<ga2>.4s, v<gs4>.4s
    umlal v<wrapped1>.2d, v<ga2>.2s, v<gs4>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<wrapped1>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb6>.16b, v<gb6>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga0>.4s, v<swapped>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #27
    sli v20.2d, v<wrapped1>.2d, #27
    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x<product1>, x<ai0>, x<bd1>
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<bd2>
    umulh x<row_high2>, x<ai0>, x<bd2>
    mul x<product3>, x<ai0>, x<bd3>
    umulh x<row_high3>, x<ai0>, x<bd3>
    mul x<product4>, x<ai0>, x<bd4>
    umulh x<row_high4>, x<ai0>, x<bd4>
    mul x<product5>, x<ai0>, x<bd5>
    umulh x<row_high5>, x<ai0>, x<bd5>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adcs x<product3>, x<product3>, x<row_high2>
    adcs x<product4>, x<product4>, x<row_high3>
    adcs x<product5>, x<product5>, x<row_high4>
    adc x<product6>, x<row_high5>, xzr
    umull v<low>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gb1>.2s
    umull v<wrapped0>.2d, v<ga6>.2s, v<gb1>.2s
    umlal2 v<wrapped0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<wrapped0>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<wrapped0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<wrapped0>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<wrapped0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<wrapped0>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<wrapped0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<wrapped0>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<wrapped0>.2d, v<ga1>.4s, v<gb5>.4s
    umlal v<wrapped0>.2d, v<ga1>.2s, v<gb6>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #27
    sli v20.2d, v<wrapped0>.2d, #54
    ushr v21.2d, v<wrapped0>.2d, #10
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<low>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<low>.2d, v<ga1>.2s, v<swapped>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gs1>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gs1>.2s
    umull v<wrapped1>.2d, v<ga6>.2s, v<gs1>.2s
    umlal2 v<wrapped1>.2d, v<ga5>.4s, v<gs2>.4s
    umlal v<wrapped1>.2d, v<ga5>.2s, v<gs2>.2s
    umlal2 v<wrapped1>.2d, v<ga4>.4s, v<gs3>.4s
    umlal v<wrapped1>.2d, v<ga4>.2s, v<gs3>.2s
    umlal2 v<wrapped1>.2d, v<ga3>.4s, v<gs4>.4s
    umlal v<wrapped1>.2d, v<ga3>.2s, v<gs4>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<wrapped1>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb6>.16b, v<gb6>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga1>.4s, v<swapped>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #27
    sli v21.2d, v<wrapped1>.2d, #17
    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai1>, x<bd0>
    umulh x<row_high0>, x<ai1>, x<bd0>
    adds x<product1>, x<product1>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd1>
    umulh x<row_high1>, x<ai1>, x<bd1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd2>
    umulh x<row_high2>, x<ai1>, x<bd2>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd3>
    umulh x<row_high3>, x<ai1>, x<bd3>
    adcs x<product4>, x<product4>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd4>
    umulh x<row_high4>, x<ai1>, x<bd4>
    adcs x<product5>, x<product5>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd5>
    umulh x<row_high5>, x<ai1>, x<bd5>
    adcs x<product6>, x<product6>, x<row_low>
    adc x<product7>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adcs x<product4>, x<product4>, x<row_high2>
    adcs x<product5>, x<product5>, x<row_high3>
    adcs x<product6>, x<product6>, x<row_high4>
    adc x<product7>, x<product7>, x<row_high5>
    umull v<low>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gb2>.2s
    umull v<wrapped0>.2d, v<ga6>.2s, v<gb2>.2s
    umlal2 v<wrapped0>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<wrapped0>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<wrapped0>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<wrapped0>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<wrapped0>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<wrapped0>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<wrapped0>.2d, v<ga2>.4s, v<gb5>.4s
    umlal v<wrapped0>.2d, v<ga2>.2s, v<gb6>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #27
    sli v21.2d, v<wrapped0>.2d, #44
    ushr v22.2d, v<wrapped0>.2d, #20
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<low>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<low>.2d, v<ga2>.2s, v<swapped>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gs1>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gs1>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gs2>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gs2>.2s
    umull v<wrapped1>.2d, v<ga6>.2s, v<gs2>.2s
    umlal2 v<wrapped1>.2d, v<ga5>.4s, v<gs3>.4s
    umlal v<wrapped1>.2d, v<ga5>.2s, v<gs3>.2s
    umlal2 v<wrapped1>.2d, v<ga4>.4s, v<gs4>.4s
    umlal v<wrapped1>.2d, v<ga4>.2s, v<gs4>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<wrapped1>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb6>.16b, v<gb6>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga2>.4s, v<swapped>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #27
    sli v22.2d, v<wrapped1>.2d, #7
    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<ai2>, x<bd0>
    umulh x<row_high0>, x<ai2>, x<bd0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd1>
    umulh x<row_high1>, x<ai2>, x<bd1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd2>
    umulh x<row_high2>, x<ai2>, x<bd2>
    adcs x<product4>, x<product4>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd3>
    umulh x<row_high3>, x<ai2>, x<bd3>
    adcs x<product5>, x<product5>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd4>
    umulh x<row_high4>, x<ai2>, x<bd4>
    adcs x<product6>, x<product6>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd5>
    umulh x<row_high5>, x<ai2>, x<bd5>
    adcs x<product7>, x<product7>, x<row_low>
    adc x<product8>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adcs x<product5>, x<product5>, x<row_high2>
    adcs x<product6>, x<product6>, x<row_high3>
    adcs x<product7>, x<product7>, x<row_high4>
    adc x<product8>, x<product8>, x<row_high5>
    umull v<low>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<low>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<low>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gb3>.2s
    umull v<wrapped0>.2d, v<ga6>.2s, v<gb3>.2s
    umlal2 v<wrapped0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<wrapped0>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<wrapped0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<wrapped0>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<wrapped0>.2d, v<ga3>.4s, v<gb5>.4s
    umlal v<wrapped0>.2d, v<ga3>.2s, v<gb6>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #27
    sli v22.2d, v<wrapped0>.2d, #34
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<low>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<low>.2d, v<ga3>.2s, v<swapped>.2s
    umlal2 v<low>.2d, v<ga2>.4s, v<gs1>.4s
    umlal v<low>.2d, v<ga2>.2s, v<gs1>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gs2>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gs2>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gs3>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gs3>.2s
    umull v<wrapped1>.2d, v<ga6>.2s, v<gs3>.2s
    umlal2 v<wrapped1>.2d, v<ga5>.4s, v<gs4>.4s
    umlal v<wrapped1>.2d, v<ga5>.2s, v<gs4>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<wrapped1>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb6>.16b, v<gb6>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga3>.4s, v<swapped>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #27
    sli v22.2d, v<wrapped1>.2d, #61
    ushr v23.2d, v<wrapped1>.2d, #3
    // Product row 3, shifted by 192 bits.
    mul x<row_low>, x<ai3>, x<bd0>
    umulh x<row_high0>, x<ai3>, x<bd0>
    adds x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<ai3>, x<bd1>
    umulh x<row_high1>, x<ai3>, x<bd1>
    adcs x<product4>, x<product4>, x<row_low>
    mul x<row_low>, x<ai3>, x<bd2>
    umulh x<row_high2>, x<ai3>, x<bd2>
    adcs x<product5>, x<product5>, x<row_low>
    mul x<row_low>, x<ai3>, x<bd3>
    umulh x<row_high3>, x<ai3>, x<bd3>
    adcs x<product6>, x<product6>, x<row_low>
    mul x<row_low>, x<ai3>, x<bd4>
    umulh x<row_high4>, x<ai3>, x<bd4>
    adcs x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<ai3>, x<bd5>
    umulh x<row_high5>, x<ai3>, x<bd5>
    adcs x<product8>, x<product8>, x<row_low>
    adc x<product9>, xzr, xzr
    adds x<product4>, x<product4>, x<row_high0>
    adcs x<product5>, x<product5>, x<row_high1>
    adcs x<product6>, x<product6>, x<row_high2>
    adcs x<product7>, x<product7>, x<row_high3>
    adcs x<product8>, x<product8>, x<row_high4>
    adc x<product9>, x<product9>, x<row_high5>
    umull v<low>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<low>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<low>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<low>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<low>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gb4>.2s
    umull v<wrapped0>.2d, v<ga6>.2s, v<gb4>.2s
    umlal2 v<wrapped0>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<wrapped0>.2d, v<ga5>.2s, v<gb5>.2s
    umlal2 v<wrapped0>.2d, v<ga4>.4s, v<gb5>.4s
    umlal v<wrapped0>.2d, v<ga4>.2s, v<gb6>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #27
    sli v23.2d, v<wrapped0>.2d, #24
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<low>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<low>.2d, v<ga4>.2s, v<swapped>.2s
    umlal2 v<low>.2d, v<ga3>.4s, v<gs1>.4s
    umlal v<low>.2d, v<ga3>.2s, v<gs1>.2s
    umlal2 v<low>.2d, v<ga2>.4s, v<gs2>.4s
    umlal v<low>.2d, v<ga2>.2s, v<gs2>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gs3>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gs3>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gs4>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gs4>.2s
    umull v<wrapped1>.2d, v<ga6>.2s, v<gs4>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<wrapped1>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb6>.16b, v<gb6>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga4>.4s, v<swapped>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #27
    sli v23.2d, v<wrapped1>.2d, #51
    ushr v24.2d, v<wrapped1>.2d, #13
    // Product row 4, shifted by 256 bits.
    mul x<row_low>, x<ai4>, x<bd0>
    umulh x<row_high0>, x<ai4>, x<bd0>
    adds x<product4>, x<product4>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd1>
    umulh x<row_high1>, x<ai4>, x<bd1>
    adcs x<product5>, x<product5>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd2>
    umulh x<row_high2>, x<ai4>, x<bd2>
    adcs x<product6>, x<product6>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd3>
    umulh x<row_high3>, x<ai4>, x<bd3>
    adcs x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd4>
    umulh x<row_high4>, x<ai4>, x<bd4>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd5>
    umulh x<row_high5>, x<ai4>, x<bd5>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product5>, x<product5>, x<row_high0>
    adcs x<product6>, x<product6>, x<row_high1>
    adcs x<product7>, x<product7>, x<row_high2>
    adcs x<product8>, x<product8>, x<row_high3>
    adcs x<product9>, x<product9>, x<row_high4>
    adc x<product10>, x<product10>, x<row_high5>
    umull v<low>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<low>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<low>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<low>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<low>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<low>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<low>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<low>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<low>.2d, v<ga0>.2s, v<gb5>.2s
    umull v<wrapped0>.2d, v<ga6>.2s, v<gb5>.2s
    umlal2 v<wrapped0>.2d, v<ga5>.4s, v<gb5>.4s
    umlal v<wrapped0>.2d, v<ga5>.2s, v<gb6>.2s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped0>.2d, v<wrapped0>.2d, v<triple>.2d
    usra v<wrapped0>.2d, v<wrapped1>.2d, #27
    sli v24.2d, v<wrapped0>.2d, #14
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<low>.2d, v<ga5>.4s, v<swapped>.4s
    umlal v<low>.2d, v<ga5>.2s, v<swapped>.2s
    umlal2 v<low>.2d, v<ga4>.4s, v<gs1>.4s
    umlal v<low>.2d, v<ga4>.2s, v<gs1>.2s
    umlal2 v<low>.2d, v<ga3>.4s, v<gs2>.4s
    umlal v<low>.2d, v<ga3>.2s, v<gs2>.2s
    umlal2 v<low>.2d, v<ga2>.4s, v<gs3>.4s
    umlal v<low>.2d, v<ga2>.2s, v<gs3>.2s
    umlal2 v<low>.2d, v<ga1>.4s, v<gs4>.4s
    umlal v<low>.2d, v<ga1>.2s, v<gs4>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<low>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<low>.2d, v<ga0>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umull v<wrapped1>.2d, v<ga6>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb6>.16b, v<gb6>.16b, #8
    umlal2 v<wrapped1>.2d, v<ga5>.4s, v<swapped>.4s
    shl v<triple>.2d, v<low>.2d, #1
    add v<triple>.2d, v<triple>.2d, v<low>.2d
    add v<wrapped1>.2d, v<wrapped1>.2d, v<triple>.2d
    usra v<wrapped1>.2d, v<wrapped0>.2d, #27
    sli v24.2d, v<wrapped1>.2d, #41
    ushr v25.2d, v<wrapped1>.2d, #23
    umull v<wrapped0>.2d, v<ga6>.2s, v<gb6>.2s
    usra v<wrapped0>.2d, v<wrapped1>.2d, #27
    sli v25.2d, v<wrapped0>.2d, #4
    // Product row 5, shifted by 320 bits.
    mul x<row_low>, x<ai5>, x<bd0>
    umulh x<row_high0>, x<ai5>, x<bd0>
    adds x<product5>, x<product5>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd1>
    umulh x<row_high1>, x<ai5>, x<bd1>
    adcs x<product6>, x<product6>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd2>
    umulh x<row_high2>, x<ai5>, x<bd2>
    adcs x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd3>
    umulh x<row_high3>, x<ai5>, x<bd3>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd4>
    umulh x<row_high4>, x<ai5>, x<bd4>
    adcs x<product9>, x<product9>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd5>
    adcs x<product10>, x<product10>, x<row_low>
    adds x<product6>, x<product6>, x<row_high0>
    adcs x<product7>, x<product7>, x<row_high1>
    adcs x<product8>, x<product8>, x<row_high2>
    adcs x<product9>, x<product9>, x<row_high3>
    adc x<product10>, x<product10>, x<row_high4>
    extr x<upper0>, x<product6>, x<product5>, #4
    extr x<upper1>, x<product7>, x<product6>, #4
    extr x<upper2>, x<product8>, x<product7>, #4
    extr x<upper3>, x<product9>, x<product8>, #4
    extr x<upper4>, x<product10>, x<product9>, #4
    lsr x<upper5>, x<product10>, #4
    and x<product5>, x<product5>, #0xf
    lsl x<twice0>, x<product0>, #1
    extr x<twice1>, x<product1>, x<product0>, #63
    extr x<twice2>, x<product2>, x<product1>, #63
    extr x<twice3>, x<product3>, x<product2>, #63
    extr x<twice4>, x<product4>, x<product3>, #63
    extr x<twice5>, x<product5>, x<product4>, #63
    adds x<product0>, x<product0>, x<twice0>
    adcs x<product1>, x<product1>, x<twice1>
    adcs x<product2>, x<product2>, x<twice2>
    adcs x<product3>, x<product3>, x<twice3>
    adcs x<product4>, x<product4>, x<twice4>
    adc x<product5>, x<product5>, x<twice5>
    adds x<product0>, x<product0>, x<upper0>
    adcs x<product1>, x<product1>, x<upper1>
    adcs x<product2>, x<product2>, x<upper2>
    adcs x<product3>, x<product3>, x<upper3>
    adcs x<product4>, x<product4>, x<upper4>
    adc x<product5>, x<product5>, x<upper5>
    fmov d14, x<product0>
    ins v14.d[1], x<product1>
    fmov d15, x<product2>
    ins v15.d[1], x<product3>
    fmov d16, x<product4>
    ins v16.d[1], x<product5>
slothy_zone0_end:

slothy_zone1_begin:
    umov x<folded0>, v20.d[0]
    umov x<folded1>, v21.d[0]
    umov x<folded2>, v22.d[0]
    umov x<folded3>, v23.d[0]
    umov x<folded4>, v24.d[0]
    umov x<folded5>, v25.d[0]
    umov x<cached0>, v14.d[0]
    adds x<folded0>, x<cached0>, x<folded0>
    umov x<cached0>, v14.d[1]
    adcs x<folded1>, x<cached0>, x<folded1>
    umov x<cached0>, v15.d[0]
    adcs x<folded2>, x<cached0>, x<folded2>
    umov x<cached0>, v15.d[1]
    adcs x<folded3>, x<cached0>, x<folded3>
    umov x<cached0>, v16.d[0]
    adcs x<folded4>, x<cached0>, x<folded4>
    umov x<cached0>, v16.d[1]
    adc x<folded5>, x<cached0>, x<folded5>

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<folded5>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<folded5>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<folded4>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded4>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<folded4>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<folded3>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded3>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<folded3>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<folded2>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded2>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<folded2>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<folded1>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded1>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<folded1>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<folded0>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded0>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<folded0>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>
    add x<quotient5>, x<quotient5>, x<remainder>, lsl #4
    umulh x<short_q>, x<quotient5>, x<reciprocal3>
    lsr x<short_q>, x<short_q>, #5
    add x<short_triple>, x<short_q>, x<short_q>, lsl #1
    sub x<quotient5>, x<quotient5>, x<short_triple>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<quotient1>, x<quotient2>
    and x<upper_pair_hi>, x<quotient3>, x<quotient4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<quotient0>, x<all_ones>
    cmp x<quotient5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<short_q>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<quotient0>, x<quotient0>, x<short_q>
    adcs x<quotient1>, x<quotient1>, xzr
    adcs x<quotient2>, x<quotient2>, xzr
    adcs x<quotient3>, x<quotient3>, xzr
    adcs x<quotient4>, x<quotient4>, xzr
    adc x<quotient5>, x<quotient5>, xzr
    sub x<quotient5>, x<quotient5>, x<top_correction>
    stp x<quotient0>, x<quotient1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<quotient2>, x<quotient3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<quotient4>, x<quotient5>, [x0, #32] // @slothy:writes=[field_buffers]
slothy_zone1_end:

slothy_zone2_begin:
    umov x<folded0>, v20.d[1]
    umov x<folded1>, v21.d[1]
    umov x<folded2>, v22.d[1]
    umov x<folded3>, v23.d[1]
    umov x<folded4>, v24.d[1]
    umov x<folded5>, v25.d[1]
    umov x<cached0>, v14.d[0]
    adds x<folded0>, x<cached0>, x<folded0>
    umov x<cached0>, v14.d[1]
    adcs x<folded1>, x<cached0>, x<folded1>
    umov x<cached0>, v15.d[0]
    adcs x<folded2>, x<cached0>, x<folded2>
    umov x<cached0>, v15.d[1]
    adcs x<folded3>, x<cached0>, x<folded3>
    umov x<cached0>, v16.d[0]
    adcs x<folded4>, x<cached0>, x<folded4>
    umov x<cached0>, v16.d[1]
    adc x<folded5>, x<cached0>, x<folded5>

    // Sum the independent word residues because 2^64 is 1 modulo 3.
    // Two bits per table entry give the exact remainder of each suffix.
    // Each quotient word is (h_i - suffix_remainder) * inverse(3) modulo 2^64.
    mov x<reciprocal3>, #0xaaaaaaaaaaaaaaaa
    add x<reciprocal3>, x<reciprocal3>, #1
    movz x<residue_table>, #0x4924
    movk x<residue_table>, #0x92, lsl #16
    umulh x<quotient5>, x<folded5>, x<reciprocal3>
    lsr x<quotient5>, x<quotient5>, #1
    add x<triple>, x<quotient5>, x<quotient5>, lsl #1
    sub x<word_residue>, x<folded5>, x<triple>
    lsl x<residue_index>, x<word_residue>, #1
    umulh x<word_third>, x<folded4>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded4>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient4>, x<folded4>, x<remainder>
    mul x<quotient4>, x<quotient4>, x<reciprocal3>
    umulh x<word_third>, x<folded3>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded3>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient3>, x<folded3>, x<remainder>
    mul x<quotient3>, x<quotient3>, x<reciprocal3>
    umulh x<word_third>, x<folded2>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded2>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient2>, x<folded2>, x<remainder>
    mul x<quotient2>, x<quotient2>, x<reciprocal3>
    umulh x<word_third>, x<folded1>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded1>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient1>, x<folded1>, x<remainder>
    mul x<quotient1>, x<quotient1>, x<reciprocal3>
    umulh x<word_third>, x<folded0>, x<reciprocal3>
    lsr x<word_third>, x<word_third>, #1
    add x<triple>, x<word_third>, x<word_third>, lsl #1
    sub x<word_residue>, x<folded0>, x<triple>
    add x<residue_index>, x<residue_index>, x<word_residue>, lsl #1
    lsr x<remainder>, x<residue_table>, x<residue_index>
    and x<remainder>, x<remainder>, #3
    sub x<quotient0>, x<folded0>, x<remainder>
    mul x<quotient0>, x<quotient0>, x<reciprocal3>
    add x<quotient5>, x<quotient5>, x<remainder>, lsl #4
    umulh x<short_q>, x<quotient5>, x<reciprocal3>
    lsr x<short_q>, x<short_q>, #5
    add x<short_triple>, x<short_q>, x<short_q>, lsl #1
    sub x<quotient5>, x<quotient5>, x<short_triple>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<quotient1>, x<quotient2>
    and x<upper_pair_hi>, x<quotient3>, x<quotient4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<quotient0>, x<all_ones>
    cmp x<quotient5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<short_q>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<quotient0>, x<quotient0>, x<short_q>
    adcs x<quotient1>, x<quotient1>, xzr
    adcs x<quotient2>, x<quotient2>, xzr
    adcs x<quotient3>, x<quotient3>, xzr
    adcs x<quotient4>, x<quotient4>, xzr
    adc x<quotient5>, x<quotient5>, xzr
    sub x<quotient5>, x<quotient5>, x<top_correction>
    stp x<quotient0>, x<quotient1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<quotient2>, x<quotient3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<quotient4>, x<quotient5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone2_end:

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
.size fe3t2p324m1_xp2a1_mul, .-fe3t2p324m1_xp2a1_mul
.section .note.GNU-stack,"",%progbits
