// @id: gf_fp2_4x_3t2p324m1_xp2a1_modmul__10
// @tags: fp2, batch, canonical, neon, fmov-pack, redundant-radix30
// @parent: gf_fp2_4x_3t2p324m1_xp2a1_modmul__7
// @note: Prepare both widened Gauss factors in NEON with one redundant carry per radix-30 digit.

// x0 = out, x1 = a, x2 = b. Operands and results are canonical.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_mul4
.type fe3t2p324m1_xp2a1_mul4, %function
fe3t2p324m1_xp2a1_mul4:
    stp x19, x20, [sp, #-160]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp x27, x28, [sp, #64]
    stp d8, d9, [sp, #80]
    stp d10, d11, [sp, #96]
    stp d12, d13, [sp, #112]
    stp d14, d15, [sp, #128]
    str x30, [sp, #144]
    mov x30, #4
.Lfp2_mul4_loop:
slothy_zone0_begin:
    movi v30.16b, #255
    ushr v30.4s, v30.4s, #2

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
    and v<a0>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a1>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<a2>.16b, v<digits>.16b, v30.16b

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
    and v<u0>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<u1>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<u2>.16b, v<digits>.16b, v30.16b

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
    and v<b0>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b1>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<b2>.16b, v<digits>.16b, v30.16b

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
    and v<v0>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block1>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v1>.16b, v<digits>.16b, v30.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #4
    zip1 v<digit_pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd_digits>.2d, v<digit_pairs>.2d, #30
    trn1 v<digits>.4s, v<digit_pairs>.4s, v<odd_digits>.4s
    and v<v2>.16b, v<digits>.16b, v30.16b
    movi v<zero>.16b, #0
    mov x<top_digit>, #50331648
    sub x<top_digit>, x<top_digit>, #1
    orr v<modulus_top>.16b, v30.16b, v30.16b
    ins v<modulus_top>.s[2], w<top_digit>
    sub v<diff>.4s, v30.4s, v<u0>.4s
    add v<diff>.4s, v<diff>.4s, v<a0>.4s
    add v<sum>.4s, v<a0>.4s, v<u0>.4s
    ushr v<diff_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v30.16b
    ext v<incoming>.16b, v<zero>.16b, v<diff_carry0>.16b, #12
    add v<diff>.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry0>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v30.16b
    ext v<incoming>.16b, v<zero>.16b, v<sum_carry0>.16b, #12
    add v<sum>.4s, v<sum>.4s, v<incoming>.4s
    zip1 v<ga0>.4s, v<diff>.4s, v<sum>.4s
    zip1 v<gb0>.4s, v<b0>.4s, v<v0>.4s
    zip2 v<ga1>.4s, v<diff>.4s, v<sum>.4s
    zip2 v<gb1>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v30.4s, v<u1>.4s
    add v<diff>.4s, v<diff>.4s, v<a1>.4s
    add v<sum>.4s, v<a1>.4s, v<u1>.4s
    ushr v<diff_carry1>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v30.16b
    ext v<incoming>.16b, v<diff_carry0>.16b, v<diff_carry1>.16b, #12
    add v<diff>.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry1>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v30.16b
    ext v<incoming>.16b, v<sum_carry0>.16b, v<sum_carry1>.16b, #12
    add v<sum>.4s, v<sum>.4s, v<incoming>.4s
    zip1 v<ga2>.4s, v<diff>.4s, v<sum>.4s
    zip1 v<gb2>.4s, v<b1>.4s, v<v1>.4s
    zip2 v<ga3>.4s, v<diff>.4s, v<sum>.4s
    zip2 v<gb3>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v<modulus_top>.4s, v<u2>.4s
    add v<diff>.4s, v<diff>.4s, v<a2>.4s
    add v<sum>.4s, v<a2>.4s, v<u2>.4s
    ushr v<diff_carry2>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v30.16b
    ext v<incoming>.16b, v<diff_carry1>.16b, v<diff_carry2>.16b, #12
    add v<diff>.4s, v<diff>.4s, v<incoming>.4s
    ushr v<sum_carry2>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v30.16b
    ext v<incoming>.16b, v<sum_carry1>.16b, v<sum_carry2>.16b, #12
    add v<sum>.4s, v<sum>.4s, v<incoming>.4s
    zip1 v<ga4>.4s, v<diff>.4s, v<sum>.4s
    zip1 v<gb4>.4s, v<b2>.4s, v<v2>.4s
    zip2 v<ga5>.4s, v<diff>.4s, v<sum>.4s
    zip2 v<gb5>.4s, v<b2>.4s, v<v2>.4s
    ldp x<ai0>, x<ai1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<ai2>, x<ai3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<ai4>, x<ai5>, [x1, #80] // @slothy:reads=[field_buffers]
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
    umull v<column>.2d, v<ga0>.2s, v<gb0>.2s
    ushr v<signed_carry>.2d, v<column>.2d, #30
    orr v20.16b, v<column>.16b, v<column>.16b
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v20.2d, v<column>.2d, #30
    umull v<column>.2d, v<ga1>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb1>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v20.2d, v<column>.2d, #60
    ushr v21.2d, v<column>.2d, #4
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v21.2d, v<column>.2d, #26
    umull v<column>.2d, v<ga2>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb2>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v21.2d, v<column>.2d, #56
    ushr v22.2d, v<column>.2d, #8
    subs x<da0>, x<ai0>, x<ai3>
    sbcs x<da1>, x<ai1>, x<ai4>
    sbcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cc
    subs x<db0>, x<bd0>, x<bd3>
    sbcs x<db1>, x<bd1>, x<bd4>
    sbcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cc
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    adds x<correction>, x<masked_a>, x<masked_b>
    fmov d17, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v17.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x<correction>, x<masked_a>, x<masked_b>
    dup v18.2d, x<correction>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v22.2d, v<column>.2d, #22
    umull v<column>.2d, v<ga3>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb3>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v22.2d, v<column>.2d, #52
    ushr v23.2d, v<column>.2d, #12
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v23.2d, v<column>.2d, #18
    umull v<column>.2d, v<ga4>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb4>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v23.2d, v<column>.2d, #48
    ushr v24.2d, v<column>.2d, #16

    // Product row 0, shifted by 0 bits.
    mul x<product0>, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x<product1>, x<ai0>, x<bd1>
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<bd2>
    umulh x<row_high2>, x<ai0>, x<bd2>
    adds x<product1>, x<product1>, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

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
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>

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
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adc x<product5>, x<product5>, x<row_high2>
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga0>.2s, v<swapped>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v24.2d, v<column>.2d, #14
    umull v<column>.2d, v<ga5>.2s, v<gb0>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga0>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga0>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v24.2d, v<column>.2d, #44
    ushr v25.2d, v<column>.2d, #20
    ext v<swapped>.16b, v<gb0>.16b, v<gb0>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga1>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga0>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v25.2d, v<column>.2d, #10
    umull v<column>.2d, v<ga5>.2s, v<gb1>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga1>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v25.2d, v<column>.2d, #40
    ushr v26.2d, v<column>.2d, #24

    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<row_high0>, x<ai3>, x<bd3>
    mul x<product7>, x<ai3>, x<bd4>
    umulh x<row_high1>, x<ai3>, x<bd4>
    mul x<product8>, x<ai3>, x<bd5>
    umulh x<row_high2>, x<ai3>, x<bd5>
    adds x<product7>, x<product7>, x<row_high0>
    adcs x<product8>, x<product8>, x<row_high1>
    adc x<product9>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai4>, x<bd3>
    umulh x<row_high0>, x<ai4>, x<bd3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd4>
    umulh x<row_high1>, x<ai4>, x<bd4>
    adcs x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd5>
    umulh x<row_high2>, x<ai4>, x<bd5>
    adcs x<product9>, x<product9>, x<row_low>
    adc x<product10>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    adcs x<product9>, x<product9>, x<row_high1>
    adc x<product10>, x<product10>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<ai5>, x<bd3>
    umulh x<row_high0>, x<ai5>, x<bd3>
    adds x<product8>, x<product8>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd4>
    umulh x<row_high1>, x<ai5>, x<bd4>
    adcs x<product9>, x<product9>, x<row_low>
    mul x<row_low>, x<ai5>, x<bd5>
    adcs x<product10>, x<product10>, x<row_low>
    adds x<product9>, x<product9>, x<row_high0>
    adc x<product10>, x<product10>, x<row_high1>
    ext v<swapped>.16b, v<gb1>.16b, v<gb1>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga2>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga1>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v26.2d, v<column>.2d, #6
    umull v<column>.2d, v<ga5>.2s, v<gb2>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga2>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v26.2d, v<column>.2d, #36
    ushr v27.2d, v<column>.2d, #28
    ext v<swapped>.16b, v<gb2>.16b, v<gb2>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga3>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga2>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #2
    umull v<column>.2d, v<ga5>.2s, v<gb3>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga3>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #32

    // Product row 0, shifted by 0 bits.
    mul x<middle0>, x<da0>, x<db0>
    umulh x<row_high0>, x<da0>, x<db0>
    mul x<middle1>, x<da0>, x<db1>
    umulh x<row_high1>, x<da0>, x<db1>
    mul x<middle2>, x<da0>, x<db2>
    umulh x<row_high2>, x<da0>, x<db2>
    adds x<middle1>, x<middle1>, x<row_high0>
    adcs x<middle2>, x<middle2>, x<row_high1>
    adc x<middle3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<da1>, x<db0>
    umulh x<row_high0>, x<da1>, x<db0>
    adds x<middle1>, x<middle1>, x<row_low>
    mul x<row_low>, x<da1>, x<db1>
    umulh x<row_high1>, x<da1>, x<db1>
    adcs x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da1>, x<db2>
    umulh x<row_high2>, x<da1>, x<db2>
    adcs x<middle3>, x<middle3>, x<row_low>
    adc x<middle4>, xzr, xzr
    adds x<middle2>, x<middle2>, x<row_high0>
    adcs x<middle3>, x<middle3>, x<row_high1>
    adc x<middle4>, x<middle4>, x<row_high2>

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<da2>, x<db0>
    umulh x<row_high0>, x<da2>, x<db0>
    adds x<middle2>, x<middle2>, x<row_low>
    mul x<row_low>, x<da2>, x<db1>
    umulh x<row_high1>, x<da2>, x<db1>
    adcs x<middle3>, x<middle3>, x<row_low>
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    ext v<swapped>.16b, v<gb3>.16b, v<gb3>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    umlal v<column>.2d, v<ga4>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga3>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v27.2d, v<column>.2d, #62
    ushr v28.2d, v<column>.2d, #2
    umull v<column>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<column>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<column>.2d, v<ga4>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v28.2d, v<column>.2d, #28
    ext v<swapped>.16b, v<gb4>.16b, v<gb4>.16b, #8
    umull v<column>.2d, v<ga5>.2s, v<swapped>.2s
    ext v<swapped>.16b, v<gb5>.16b, v<gb5>.16b, #8
    umlal2 v<column>.2d, v<ga4>.4s, v<swapped>.4s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    ushr v<signed_carry>.2d, v<column>.2d, #30
    sli v28.2d, v<column>.2d, #58
    ushr v29.2d, v<column>.2d, #6
    umull v<column>.2d, v<ga5>.2s, v<gb5>.2s
    add v<column>.2d, v<column>.2d, v<signed_carry>.2d
    sli v29.2d, v<column>.2d, #24
    ushr v30.2d, v<column>.2d, #40
    subs x<middle0>, x<product0>, x<middle0>
    sbcs x<middle1>, x<product1>, x<middle1>
    sbcs x<middle2>, x<product2>, x<middle2>
    sbcs x<middle3>, x<product3>, x<middle3>
    sbcs x<middle4>, x<product4>, x<middle4>
    sbc x<middle5>, x<product5>, x<middle5>
    adds x<middle0>, x<middle0>, x<product6>
    adcs x<middle1>, x<middle1>, x<product7>
    adcs x<middle2>, x<middle2>, x<product8>
    adcs x<middle3>, x<middle3>, x<product9>
    adcs x<middle4>, x<middle4>, x<product10>
    adc x<middle5>, x<middle5>, xzr
    umov x<correction>, v17.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v17.d[1]
    adcs x<middle4>, x<middle4>, x<correction>
    umov x<correction>, v18.d[0]
    adc x<middle5>, x<middle5>, x<correction>
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    umov x<part>, v20.d[0]
    adds x<r_product0>, x<product0>, x<part>
    fmov d<r_low0>, x<r_product0>
    umov x<part>, v21.d[0]
    adcs x<r_product1>, x<product1>, x<part>
    ins v<r_low0>.d[1], x<r_product1>
    umov x<part>, v22.d[0]
    adcs x<r_product2>, x<product2>, x<part>
    fmov d<r_low1>, x<r_product2>
    umov x<part>, v23.d[0]
    adcs x<r_product3>, x<product3>, x<part>
    ins v<r_low1>.d[1], x<r_product3>
    umov x<part>, v24.d[0]
    adcs x<r_product4>, x<product4>, x<part>
    dup v<r_low2>.2d, x<r_product4>
    umov x<part>, v25.d[0]
    adcs x<r_product5>, x<product5>, x<part>
    umov x<part>, v26.d[0]
    adcs x<r_product6>, x<product6>, x<part>
    umov x<part>, v27.d[0]
    adcs x<r_product7>, x<product7>, x<part>
    umov x<part>, v28.d[0]
    adcs x<r_product8>, x<product8>, x<part>
    umov x<part>, v29.d[0]
    adcs x<r_product9>, x<product9>, x<part>
    umov x<part>, v30.d[0]
    adc x<r_product10>, x<product10>, x<part>
    umov x<part>, v20.d[1]
    adds x<i_product0>, x<product0>, x<part>
    fmov d<i_low0>, x<i_product0>
    umov x<part>, v21.d[1]
    adcs x<i_product1>, x<product1>, x<part>
    ins v<i_low0>.d[1], x<i_product1>
    umov x<part>, v22.d[1]
    adcs x<i_product2>, x<product2>, x<part>
    fmov d<i_low1>, x<i_product2>
    umov x<part>, v23.d[1]
    adcs x<i_product3>, x<product3>, x<part>
    ins v<i_low1>.d[1], x<i_product3>
    umov x<part>, v24.d[1]
    adcs x<i_product4>, x<product4>, x<part>
    dup v<i_low2>.2d, x<i_product4>
    umov x<part>, v25.d[1]
    adcs x<i_product5>, x<product5>, x<part>
    umov x<part>, v26.d[1]
    adcs x<i_product6>, x<product6>, x<part>
    umov x<part>, v27.d[1]
    adcs x<i_product7>, x<product7>, x<part>
    umov x<part>, v28.d[1]
    adcs x<i_product8>, x<product8>, x<part>
    umov x<part>, v29.d[1]
    adcs x<i_product9>, x<product9>, x<part>
    umov x<part>, v30.d[1]
    adc x<i_product10>, x<product10>, x<part>
    mov x<third_floor>, #0x5555555555555555
    add x<third_up>, x<third_floor>, #1
    and x<low_nibble>, x<r_product5>, #15
    ins v<r_low2>.d[1], x<low_nibble>
    lsr x<r_suffix0>, x<r_product5>, #4
    and x<r_suffix1>, x<r_product6>, #0xfffffffffffffff
    extr x<r_suffix2>, x<r_product7>, x<r_product6>, #60
    and x<r_suffix2>, x<r_suffix2>, #0xfffffffffffffff
    extr x<r_suffix3>, x<r_product8>, x<r_product7>, #56
    and x<r_suffix3>, x<r_suffix3>, #0xfffffffffffffff
    extr x<r_suffix4>, x<r_product9>, x<r_product8>, #52
    and x<r_suffix4>, x<r_suffix4>, #0xfffffffffffffff
    extr x<r_suffix5>, x<r_product10>, x<r_product9>, #48
    and x<low_nibble>, x<i_product5>, #15
    ins v<i_low2>.d[1], x<low_nibble>
    lsr x<i_suffix0>, x<i_product5>, #4
    and x<i_suffix1>, x<i_product6>, #0xfffffffffffffff
    extr x<i_suffix2>, x<i_product7>, x<i_product6>, #60
    and x<i_suffix2>, x<i_suffix2>, #0xfffffffffffffff
    extr x<i_suffix3>, x<i_product8>, x<i_product7>, #56
    and x<i_suffix3>, x<i_suffix3>, #0xfffffffffffffff
    extr x<i_suffix4>, x<i_product9>, x<i_product8>, #52
    and x<i_suffix4>, x<i_suffix4>, #0xfffffffffffffff
    extr x<i_suffix5>, x<i_product10>, x<i_product9>, #48
    add x<r_suffix4>, x<r_suffix4>, x<r_suffix5>
    add x<i_suffix4>, x<i_suffix4>, x<i_suffix5>
    add x<r_suffix3>, x<r_suffix3>, x<r_suffix4>
    add x<i_suffix3>, x<i_suffix3>, x<i_suffix4>
    add x<r_suffix2>, x<r_suffix2>, x<r_suffix3>
    add x<i_suffix2>, x<i_suffix2>, x<i_suffix3>
    add x<r_suffix1>, x<r_suffix1>, x<r_suffix2>
    add x<i_suffix1>, x<i_suffix1>, x<i_suffix2>
    add x<r_suffix0>, x<r_suffix0>, x<r_suffix1>
    add x<i_suffix0>, x<i_suffix0>, x<i_suffix1>
    umulh x<r_digit0>, x<r_suffix0>, x<third_up>
    add x<triple>, x<r_digit0>, x<r_digit0>, lsl #1
    sub x<r_remainder>, x<r_suffix0>, x<triple>
    madd x<r_digit0>, x<r_suffix1>, x<third_floor>, x<r_digit0>
    umulh x<i_digit0>, x<i_suffix0>, x<third_up>
    add x<triple>, x<i_digit0>, x<i_digit0>, lsl #1
    sub x<i_remainder>, x<i_suffix0>, x<triple>
    madd x<i_digit0>, x<i_suffix1>, x<third_floor>, x<i_digit0>
    umulh x<r_digit1>, x<r_suffix1>, x<third_up>
    madd x<r_digit1>, x<r_suffix2>, x<third_floor>, x<r_digit1>
    umulh x<i_digit1>, x<i_suffix1>, x<third_up>
    madd x<i_digit1>, x<i_suffix2>, x<third_floor>, x<i_digit1>
    umulh x<r_digit2>, x<r_suffix2>, x<third_up>
    madd x<r_digit2>, x<r_suffix3>, x<third_floor>, x<r_digit2>
    umulh x<i_digit2>, x<i_suffix2>, x<third_up>
    madd x<i_digit2>, x<i_suffix3>, x<third_floor>, x<i_digit2>
    umulh x<r_digit3>, x<r_suffix3>, x<third_up>
    madd x<r_digit3>, x<r_suffix4>, x<third_floor>, x<r_digit3>
    umulh x<i_digit3>, x<i_suffix3>, x<third_up>
    madd x<i_digit3>, x<i_suffix4>, x<third_floor>, x<i_digit3>
    umulh x<r_digit4>, x<r_suffix4>, x<third_up>
    madd x<r_digit4>, x<r_suffix5>, x<third_floor>, x<r_digit4>
    umulh x<i_digit4>, x<i_suffix4>, x<third_up>
    madd x<i_digit4>, x<i_suffix5>, x<third_floor>, x<i_digit4>
    umulh x<r_digit5>, x<r_suffix5>, x<third_up>
    umulh x<i_digit5>, x<i_suffix5>, x<third_up>
    bfi x<r_digit0>, x<r_digit1>, #60, #4
    umov x<product0>, v<r_low0>.d[0]
    lsr x<r_digit1>, x<r_digit1>, #4
    bfi x<r_digit1>, x<r_digit2>, #56, #8
    umov x<product1>, v<r_low0>.d[1]
    lsr x<r_digit2>, x<r_digit2>, #8
    bfi x<r_digit2>, x<r_digit3>, #52, #12
    umov x<product2>, v<r_low1>.d[0]
    lsr x<r_digit3>, x<r_digit3>, #12
    bfi x<r_digit3>, x<r_digit4>, #48, #16
    umov x<product3>, v<r_low1>.d[1]
    lsr x<r_digit4>, x<r_digit4>, #16
    bfi x<r_digit4>, x<r_digit5>, #44, #20
    umov x<product4>, v<r_low2>.d[0]
    lsr x<r_digit5>, x<r_digit5>, #20
    umov x<product5>, v<r_low2>.d[1]
    add x<product5>, x<product5>, x<r_remainder>, lsl #4
    adds x<product0>, x<product0>, x<r_digit0>
    adcs x<product1>, x<product1>, x<r_digit1>
    adcs x<product2>, x<product2>, x<r_digit2>
    adcs x<product3>, x<product3>, x<r_digit3>
    adcs x<product4>, x<product4>, x<r_digit4>
    adc x<product5>, x<product5>, x<r_digit5>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #32] // @slothy:writes=[field_buffers]
    bfi x<i_digit0>, x<i_digit1>, #60, #4
    umov x<product0>, v<i_low0>.d[0]
    lsr x<i_digit1>, x<i_digit1>, #4
    bfi x<i_digit1>, x<i_digit2>, #56, #8
    umov x<product1>, v<i_low0>.d[1]
    lsr x<i_digit2>, x<i_digit2>, #8
    bfi x<i_digit2>, x<i_digit3>, #52, #12
    umov x<product2>, v<i_low1>.d[0]
    lsr x<i_digit3>, x<i_digit3>, #12
    bfi x<i_digit3>, x<i_digit4>, #48, #16
    umov x<product3>, v<i_low1>.d[1]
    lsr x<i_digit4>, x<i_digit4>, #16
    bfi x<i_digit4>, x<i_digit5>, #44, #20
    umov x<product4>, v<i_low2>.d[0]
    lsr x<i_digit5>, x<i_digit5>, #20
    umov x<product5>, v<i_low2>.d[1]
    add x<product5>, x<product5>, x<i_remainder>, lsl #4
    adds x<product0>, x<product0>, x<i_digit0>
    adcs x<product1>, x<product1>, x<i_digit1>
    adcs x<product2>, x<product2>, x<i_digit2>
    adcs x<product3>, x<product3>, x<i_digit3>
    adcs x<product4>, x<product4>, x<i_digit4>
    adc x<product5>, x<product5>, x<i_digit5>
    mov x<magic48>, #171
    mul x<top_div48>, x<product5>, x<magic48>
    lsr x<top_div48>, x<top_div48>, #13
    add x<triple_top>, x<top_div48>, x<top_div48>, lsl #1
    sub x<product5>, x<product5>, x<triple_top>, lsl #4

    // P = L + r*2^324 <= p, and Q is a single word.
    // P+Q >= p exactly when P[1..5] = p[1..5] and Q >= UINT64_MAX-P[0].
    mov x<all_ones>, #0xffffffffffffffff
    mov x<modulus_top_plus_one>, #48
    and x<upper_pair_lo>, x<product1>, x<product2>
    and x<upper_pair_hi>, x<product3>, x<product4>
    and x<upper_ones>, x<upper_pair_lo>, x<upper_pair_hi>
    eor x<threshold>, x<product0>, x<all_ones>
    cmp x<product5>, #47
    ccmp x<upper_ones>, x<all_ones>, #0, eq
    ccmp x<top_div48>, x<threshold>, #0, eq
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    adcs x<product0>, x<product0>, x<top_div48>
    adcs x<product1>, x<product1>, xzr
    adcs x<product2>, x<product2>, xzr
    adcs x<product3>, x<product3>, xzr
    adcs x<product4>, x<product4>, xzr
    adc x<product5>, x<product5>, xzr
    sub x<product5>, x<product5>, x<top_correction>
    stp x<product0>, x<product1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<product2>, x<product3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<product4>, x<product5>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:
    add x0, x0, #96
    add x1, x1, #96
    add x2, x2, #96
    subs x30, x30, #1
    b.ne .Lfp2_mul4_loop
    ldr x30, [sp, #144]

    ldp d14, d15, [sp, #128]
    ldp d12, d13, [sp, #112]
    ldp d10, d11, [sp, #96]
    ldp d8, d9, [sp, #80]
    ldp x27, x28, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #160
    ret
.size fe3t2p324m1_xp2a1_mul4, .-fe3t2p324m1_xp2a1_mul4
.section .note.GNU-stack,"",%progbits
