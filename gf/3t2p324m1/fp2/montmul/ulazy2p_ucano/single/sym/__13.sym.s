// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__13
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, weak30
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__9
// @note: Normalize three nonnegative Gauss factors weakly and convolve eleven radix-30 digits.

// x0 = out, x1 = a, x2 = b. Each buffer holds one Fp2 element. Each coefficient uses six 64-bit words. Inputs are below 2p, outputs are canonical, and R = 2^384.
.text
.p2align 6
.global fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.type fe3t2p324m1_xp2a1_montmul_ulazy_ucano, %function
fe3t2p324m1_xp2a1_montmul_ulazy_ucano:
    stp x19, x20, [sp, #-128]!
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x25, x26, [sp, #48]
    stp d8, d9, [sp, #64]
    stp d10, d11, [sp, #80]
    stp d12, d13, [sp, #96]
    stp d14, d15, [sp, #112]
slothy_zone0_begin:
    movz x<index>, #256
    movk x<index>, #770, lsl #16
    movk x<index>, #1284, lsl #32
    movk x<index>, #1798, lsl #48
    fmov d<bank31>, x<index>
    movz x<index>, #2055
    movk x<index>, #2569, lsl #16
    movk x<index>, #3083, lsl #32
    movk x<index>, #3597, lsl #48
    ins v<bank31>.d[1], x<index>
    movi v<bank12>.16b, #0
    mov x<lane_shift>, #0xfffffffffffffffc
    ins v<bank12>.d[1], x<lane_shift>
    movi v<bank13>.16b, #255
    ushr v<bank13>.4s, v<bank13>.4s, #2
    mov x<top_digit>, #50331648
    sub x<top_digit>, x<top_digit>, #1
    orr v<bank10>.16b, v<bank13>.16b, v<bank13>.16b
    ins v<bank10>.s[2], w<top_digit>
    shl v<triple_low>.4s, v<bank13>.4s, #1
    add v<triple_low>.4s, v<triple_low>.4s, v<bank13>.4s
    shl v<triple_top>.4s, v<bank10>.4s, #1
    add v<triple_top>.4s, v<triple_top>.4s, v<bank10>.4s
    movi v<zero>.16b, #0
    ldp q<block0>, q<block16>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank20>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank21>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank22>.16b, v<digits>.16b, v<bank13>.16b
    ldp q<block0>, q<block16>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank23>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank24>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<bank25>.16b, v<digits>.16b, v<bank13>.16b
    ldp q<block0>, q<block16>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b0>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b1>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b2>.16b, v<digits>.16b, v<bank13>.16b
    ldp q<block0>, q<block16>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #15
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #14
    tbl v<pairs>.16b, {v<block0>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v0>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block1>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v1>.16b, v<digits>.16b, v<bank13>.16b
    tbl v<pairs>.16b, {v<block2>.16b}, v<bank31>.16b
    ushl v<pairs>.2d, v<pairs>.2d, v<bank12>.2d
    ushr v<odd>.2d, v<pairs>.2d, #30
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v2>.16b, v<digits>.16b, v<bank13>.16b
    sub v<neg>.4s, v<triple_low>.4s, v<bank23>.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v<triple_low>.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    ushr v<neg_carry0>.4s, v<neg>.4s, #30
    and v<neg>.16b, v<neg>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<zero>.16b, v<neg_carry0>.16b, #12
    add v<neg>.4s, v<neg>.4s, v<incoming>.4s
    ushr v<sum_carry0>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<zero>.16b, v<sum_carry0>.16b, #12
    add v<sum>.4s, v<sum>.4s, v<incoming>.4s
    ushr v<diff_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<zero>.16b, v<diff_carry0>.16b, #12
    add v<diff>.4s, v<diff>.4s, v<incoming>.4s
    zip1 v<bank26>.4s, v<neg>.4s, v<bank20>.4s
    zip1 v<bank27>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank14>.16b, v<bank27>.16b, v<bank27>.16b, #8
    zip2 v<ga1>.4s, v<neg>.4s, v<bank20>.4s
    zip2 v<bank28>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank15>.16b, v<bank28>.16b, v<bank28>.16b, #8
    sub v<neg>.4s, v<triple_low>.4s, v<bank24>.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v<triple_low>.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    ushr v<neg_carry1>.4s, v<neg>.4s, #30
    and v<neg>.16b, v<neg>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<neg_carry0>.16b, v<neg_carry1>.16b, #12
    add v<neg>.4s, v<neg>.4s, v<incoming>.4s
    ushr v<sum_carry1>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<sum_carry0>.16b, v<sum_carry1>.16b, #12
    add v<sum>.4s, v<sum>.4s, v<incoming>.4s
    ushr v<diff_carry1>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<diff_carry0>.16b, v<diff_carry1>.16b, #12
    add v<diff>.4s, v<diff>.4s, v<incoming>.4s
    zip1 v<ga2>.4s, v<neg>.4s, v<bank21>.4s
    zip1 v<bank29>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank16>.16b, v<bank29>.16b, v<bank29>.16b, #8
    zip2 v<ga3>.4s, v<neg>.4s, v<bank21>.4s
    zip2 v<bank30>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank17>.16b, v<bank30>.16b, v<bank30>.16b, #8
    sub v<neg>.4s, v<triple_top>.4s, v<bank25>.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v<triple_top>.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    ushr v<neg_carry0>.4s, v<neg>.4s, #30
    and v<neg>.16b, v<neg>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<neg_carry1>.16b, v<neg_carry0>.16b, #12
    add v<neg>.4s, v<neg>.4s, v<incoming>.4s
    ushr v<sum_carry0>.4s, v<sum>.4s, #30
    and v<sum>.16b, v<sum>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<sum_carry1>.16b, v<sum_carry0>.16b, #12
    add v<sum>.4s, v<sum>.4s, v<incoming>.4s
    ushr v<diff_carry0>.4s, v<diff>.4s, #30
    and v<diff>.16b, v<diff>.16b, v<bank13>.16b
    ext v<incoming>.16b, v<diff_carry1>.16b, v<diff_carry0>.16b, #12
    add v<diff>.4s, v<diff>.4s, v<incoming>.4s
    zip1 v<ga4>.4s, v<neg>.4s, v<bank22>.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank18>.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<neg>.4s, v<bank22>.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<bank19>.16b, v<gb5>.16b, v<gb5>.16b, #8
    ldp x<scalar_real0>, x<scalar_real1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<scalar_real2>, x<scalar_real3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<scalar_real4>, x<scalar_real5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag0>, x<scalar_imag1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag2>, x<scalar_imag3>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<scalar_imag4>, x<scalar_imag5>, [x1, #80] // @slothy:reads=[field_buffers]
    adds x<ai0>, x<scalar_real0>, x<scalar_imag0>
    adcs x<ai1>, x<scalar_real1>, x<scalar_imag1>
    adcs x<ai2>, x<scalar_real2>, x<scalar_imag2>
    adcs x<ai3>, x<scalar_real3>, x<scalar_imag3>
    adcs x<ai4>, x<scalar_real4>, x<scalar_imag4>
    adc x<ai5>, x<scalar_real5>, x<scalar_imag5>
    ldp x<bd0>, x<bd1>, [x2, #0] // @slothy:reads=[field_buffers]
    ldp x<bd2>, x<bd3>, [x2, #16] // @slothy:reads=[field_buffers]
    ldp x<bd4>, x<bd5>, [x2, #32] // @slothy:reads=[field_buffers]
    umull v<bank31>.2d, v<bank26>.2s, v<bank27>.2s
    orr v<bank20>.16b, v<bank31>.16b, v<bank31>.16b
    adds x<da0>, x<ai0>, x<ai3>
    umull2 v<acc1>.2d, v<bank26>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank14>.2s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank20>.2d, v<acc1>.2d, #30
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    umull v<bank31>.2d, v<ga1>.2s, v<bank27>.2s
    umlal2 v<bank31>.2d, v<bank26>.4s, v<bank27>.4s
    umlal v<bank31>.2d, v<bank26>.2s, v<bank28>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank20>.2d, v<bank31>.2d, #60
    ushr v<bank21>.2d, v<bank31>.2d, #4
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    umull2 v<acc1>.2d, v<ga1>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank15>.2s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank21>.2d, v<acc1>.2d, #26
    cmp x0, x0
    adcs x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank12>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    umull v<bank31>.2d, v<ga2>.2s, v<bank27>.2s
    umlal2 v<bank31>.2d, v<ga1>.4s, v<bank27>.4s
    umlal v<bank31>.2d, v<ga1>.2s, v<bank28>.2s
    umlal2 v<bank31>.2d, v<bank26>.4s, v<bank28>.4s
    umlal v<bank31>.2d, v<bank26>.2s, v<bank29>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank21>.2d, v<bank31>.2d, #56
    ushr v<bank22>.2d, v<bank31>.2d, #8
    adcs x<correction>, x<masked_a>, x<masked_b>
    ins v<bank12>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x<correction>, x<masked_a>, x<masked_b>
    dup v<bank13>.2d, x<correction>

    umull2 v<acc1>.2d, v<ga2>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank16>.2s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank22>.2d, v<acc1>.2d, #22
    // Product row 0, shifted by 0 bits.
    mul x1, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x2, x<ai0>, x<bd1>
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<bd2>
    umulh x<row_high2>, x<ai0>, x<bd2>
    umull v<bank31>.2d, v<ga3>.2s, v<bank27>.2s
    umlal2 v<bank31>.2d, v<ga2>.4s, v<bank27>.4s
    umlal v<bank31>.2d, v<ga2>.2s, v<bank28>.2s
    umlal2 v<bank31>.2d, v<ga1>.4s, v<bank28>.4s
    umlal v<bank31>.2d, v<ga1>.2s, v<bank29>.2s
    umlal2 v<bank31>.2d, v<bank26>.4s, v<bank29>.4s
    umlal v<bank31>.2d, v<bank26>.2s, v<bank30>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank22>.2d, v<bank31>.2d, #52
    ushr v<bank23>.2d, v<bank31>.2d, #12
    adds x2, x2, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai1>, x<bd0>
    umulh x<row_high0>, x<ai1>, x<bd0>
    adds x2, x2, x<row_low>
    mul x<row_low>, x<ai1>, x<bd1>
    umull2 v<acc1>.2d, v<ga3>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank17>.2s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank23>.2d, v<acc1>.2d, #18
    umulh x<row_high1>, x<ai1>, x<bd1>
    adcs x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<ai1>, x<bd2>
    umulh x<row_high2>, x<ai1>, x<bd2>
    adcs x<product3>, x<product3>, x<row_low>
    adc x<product4>, xzr, xzr
    adds x<product2>, x<product2>, x<row_high0>
    adcs x<product3>, x<product3>, x<row_high1>
    adc x<product4>, x<product4>, x<row_high2>
    umull v<bank31>.2d, v<ga4>.2s, v<bank27>.2s
    umlal2 v<bank31>.2d, v<ga3>.4s, v<bank27>.4s
    umlal v<bank31>.2d, v<ga3>.2s, v<bank28>.2s
    umlal2 v<bank31>.2d, v<ga2>.4s, v<bank28>.4s
    umlal v<bank31>.2d, v<ga2>.2s, v<bank29>.2s
    umlal2 v<bank31>.2d, v<ga1>.4s, v<bank29>.4s
    umlal v<bank31>.2d, v<ga1>.2s, v<bank30>.2s
    umlal2 v<bank31>.2d, v<bank26>.4s, v<bank30>.4s
    umlal v<bank31>.2d, v<bank26>.2s, v<gb4>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank23>.2d, v<bank31>.2d, #48
    ushr v<bank24>.2d, v<bank31>.2d, #16

    // Product row 2, shifted by 128 bits.
    mul x<row_low>, x<ai2>, x<bd0>
    umulh x<row_high0>, x<ai2>, x<bd0>
    adds x<product2>, x<product2>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd1>
    umulh x<row_high1>, x<ai2>, x<bd1>
    adcs x<product3>, x<product3>, x<row_low>
    mul x<row_low>, x<ai2>, x<bd2>
    umulh x<row_high2>, x<ai2>, x<bd2>
    umull2 v<acc1>.2d, v<ga4>.4s, v<bank14>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<bank26>.2s, v<bank18>.2s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank24>.2d, v<acc1>.2d, #14
    adcs x<product4>, x<product4>, x<row_low>
    adc x<product5>, xzr, xzr
    adds x<product3>, x<product3>, x<row_high0>
    adcs x<product4>, x<product4>, x<row_high1>
    adc x<product5>, x<product5>, x<row_high2>

    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<row_high0>, x<ai3>, x<bd3>
    mul x<product7>, x<ai3>, x<bd4>
    umulh x<row_high1>, x<ai3>, x<bd4>
    umull v<bank31>.2d, v<ga5>.2s, v<bank27>.2s
    umlal2 v<bank31>.2d, v<ga4>.4s, v<bank27>.4s
    umlal v<bank31>.2d, v<ga4>.2s, v<bank28>.2s
    umlal2 v<bank31>.2d, v<ga3>.4s, v<bank28>.4s
    umlal v<bank31>.2d, v<ga3>.2s, v<bank29>.2s
    umlal2 v<bank31>.2d, v<ga2>.4s, v<bank29>.4s
    umlal v<bank31>.2d, v<ga2>.2s, v<bank30>.2s
    umlal2 v<bank31>.2d, v<ga1>.4s, v<bank30>.4s
    umlal v<bank31>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<bank31>.2d, v<bank26>.4s, v<gb4>.4s
    umlal v<bank31>.2d, v<bank26>.2s, v<gb5>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank24>.2d, v<bank31>.2d, #44
    ushr v<bank25>.2d, v<bank31>.2d, #20
    adds x<product7>, x<product7>, x<row_high0>
    adc x<product8>, x<row_high1>, xzr

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai4>, x<bd3>
    umulh x<row_high0>, x<ai4>, x<bd3>
    adds x<product7>, x<product7>, x<row_low>
    mul x<row_low>, x<ai4>, x<bd4>
    umulh x<row_high1>, x<ai4>, x<bd4>
    adcs x<product8>, x<product8>, x<row_low>
    adc x<product9>, xzr, xzr
    adds x<product8>, x<product8>, x<row_high0>
    umull v<acc1>.2d, v<ga5>.2s, v<bank14>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank15>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga1>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<bank26>.4s, v<bank19>.4s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank25>.2d, v<acc1>.2d, #10
    adc x<product9>, x<product9>, x<row_high1>
    mul x<fringe0>, x<ai3>, x<bd5>
    umulh x<small0>, x<ai3>, x<bd5>
    mul x<fringe1>, x<ai4>, x<bd5>
    umulh x<upper>, x<ai4>, x<bd5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, xzr
    mul x<fringe0>, x<bd3>, x<ai5>
    umulh x<small1>, x<bd3>, x<ai5>
    umull v<bank31>.2d, v<ga5>.2s, v<bank28>.2s
    umlal2 v<bank31>.2d, v<ga4>.4s, v<bank28>.4s
    umlal v<bank31>.2d, v<ga4>.2s, v<bank29>.2s
    umlal2 v<bank31>.2d, v<ga3>.4s, v<bank29>.4s
    umlal v<bank31>.2d, v<ga3>.2s, v<bank30>.2s
    umlal2 v<bank31>.2d, v<ga2>.4s, v<bank30>.4s
    umlal v<bank31>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<bank31>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<bank31>.2d, v<ga1>.2s, v<gb5>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank25>.2d, v<bank31>.2d, #40
    ushr v<bank26>.2d, v<bank31>.2d, #24
    mul x<fringe1>, x<bd4>, x<ai5>
    umulh x<upper>, x<bd4>, x<ai5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
    add x<small>, x<small0>, x<small1>
    adds x<product9>, x<product9>, x<small>
    adc x<product10>, x<product10>, xzr

    // Product row 0, shifted by 0 bits.
    umull v<acc1>.2d, v<ga5>.2s, v<bank15>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank16>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga2>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga1>.4s, v<bank19>.4s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank26>.2d, v<acc1>.2d, #6
    mul x<middle0>, x<da0>, x<db0>
    umulh x<row_high0>, x<da0>, x<db0>
    mul x<middle1>, x<da0>, x<db1>
    umulh x<row_high1>, x<da0>, x<db1>
    mul x<middle2>, x<da0>, x<db2>
    umulh x<row_high2>, x<da0>, x<db2>
    adds x<middle1>, x<middle1>, x<row_high0>
    adcs x<middle2>, x<middle2>, x<row_high1>
    adc x<middle3>, x<row_high2>, xzr
    umull v<bank31>.2d, v<ga5>.2s, v<bank29>.2s
    umlal2 v<bank31>.2d, v<ga4>.4s, v<bank29>.4s
    umlal v<bank31>.2d, v<ga4>.2s, v<bank30>.2s
    umlal2 v<bank31>.2d, v<ga3>.4s, v<bank30>.4s
    umlal v<bank31>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<bank31>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<bank31>.2d, v<ga2>.2s, v<gb5>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank26>.2d, v<bank31>.2d, #36
    ushr v<bank27>.2d, v<bank31>.2d, #28
    movi v<bank15>.4s, #48
    movi v<bank14>.2d, #0xffffffff
    uzp1 v<even>.4s, v<bank20>.4s, v<bank21>.4s
    uzp2 v<odd>.4s, v<bank20>.4s, v<bank21>.4s
    and v<bank20>.16b, v<bank25>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank25>.2d, #32
    umlal v<bank20>.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<carry0>.2d, v<bank20>.2d, #32
    sli v<bank20>.2d, v<carry0>.2d, #32
    and v<bank21>.16b, v<bank26>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<bank26>.2d, #32
    umlal2 v<bank21>.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v<bank21>.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v<bank21>.2d, #32
    sli v<bank21>.2d, v<carry1>.2d, #32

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
    umull v<acc1>.2d, v<ga5>.2s, v<bank16>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank17>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga3>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga2>.4s, v<bank19>.4s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank27>.2d, v<acc1>.2d, #2
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    umull v<bank31>.2d, v<ga5>.2s, v<bank30>.2s
    umlal2 v<bank31>.2d, v<ga4>.4s, v<bank30>.4s
    umlal v<bank31>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<bank31>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<bank31>.2d, v<ga3>.2s, v<gb5>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank27>.2d, v<bank31>.2d, #32
    subs x<middle0>, x<middle0>, x1
    sbcs x<middle1>, x<middle1>, x2
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    umull v<acc1>.2d, v<ga5>.2s, v<bank17>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank18>.4s
    umlal v<acc1>.2d, v<ga4>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga3>.4s, v<bank19>.4s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank27>.2d, v<acc1>.2d, #62
    ushr v<bank28>.2d, v<acc1>.2d, #2
    uzp1 v<even>.4s, v<bank22>.4s, v<bank23>.4s
    uzp2 v<odd>.4s, v<bank22>.4s, v<bank23>.4s
    and v<bank22>.16b, v<bank27>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank27>.2d, #32
    umlal v<bank22>.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<bank22>.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v<bank22>.2d, #32
    sli v<bank22>.2d, v<carry0>.2d, #32
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v<bank12>.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v<bank12>.d[1]
    adcs x<middle4>, x<middle4>, x<correction>
    umov x<correction>, v<bank13>.d[0]
    adc x<middle5>, x<middle5>, x<correction>
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    umull v<bank31>.2d, v<ga5>.2s, v<gb4>.2s
    umlal2 v<bank31>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<bank31>.2d, v<ga4>.2s, v<gb5>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank28>.2d, v<bank31>.2d, #28
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    umull v<acc1>.2d, v<ga5>.2s, v<bank18>.2s
    umlal2 v<acc1>.2d, v<ga4>.4s, v<bank19>.4s
    usra v<acc1>.2d, v<bank31>.2d, #30
    sli v<bank28>.2d, v<acc1>.2d, #58
    ushr v<bank29>.2d, v<acc1>.2d, #6
    and v<bank23>.16b, v<bank28>.16b, v<bank14>.16b
    ushr v<carry1>.2d, v<bank28>.2d, #32
    umlal2 v<bank23>.2d, v<even>.4s, v<bank15>.4s
    umlal2 v<carry1>.2d, v<odd>.4s, v<bank15>.4s
    usra v<bank23>.2d, v<carry0>.2d, #32
    usra v<carry1>.2d, v<bank23>.2d, #32
    sli v<bank23>.2d, v<carry1>.2d, #32
    adc x<product10>, x<product10>, xzr
    mov x<modulus_top_plus_one>, #48
    mul x<fold_part>, x1, x<modulus_top_plus_one>
    adds x<product5>, x<product5>, x<fold_part>
    mul x<fold_part>, x2, x<modulus_top_plus_one>
    adcs x<product6>, x<product6>, x<fold_part>
    mul x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    mul x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umull v<bank31>.2d, v<ga5>.2s, v<gb5>.2s
    usra v<bank31>.2d, v<acc1>.2d, #30
    sli v<bank29>.2d, v<bank31>.2d, #24
    ushr v<bank30>.2d, v<bank31>.2d, #40
    uzp1 v<even>.4s, v<bank24>.4s, v<bank24>.4s
    uzp2 v<odd>.4s, v<bank24>.4s, v<bank24>.4s
    and v<bank24>.16b, v<bank29>.16b, v<bank14>.16b
    ushr v<carry0>.2d, v<bank29>.2d, #32
    umlal v<bank24>.2d, v<even>.2s, v<bank15>.2s
    umlal v<carry0>.2d, v<odd>.2s, v<bank15>.2s
    usra v<bank24>.2d, v<carry1>.2d, #32
    usra v<carry0>.2d, v<bank24>.2d, #32
    sli v<bank24>.2d, v<carry0>.2d, #32
    usra v<bank30>.2d, v<carry0>.2d, #32
    mul x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    adc x<product10>, x<product10>, xzr
    umulh x<fold_part>, x1, x<modulus_top_plus_one>
    adds x<product6>, x<product6>, x<fold_part>
    umulh x<fold_part>, x2, x<modulus_top_plus_one>
    adcs x<product7>, x<product7>, x<fold_part>
    umulh x<fold_part>, x<product2>, x<modulus_top_plus_one>
    adcs x<product8>, x<product8>, x<fold_part>
    umulh x<fold_part>, x<product3>, x<modulus_top_plus_one>
    adcs x<product9>, x<product9>, x<fold_part>
    umulh x<fold_part>, x<product4>, x<modulus_top_plus_one>
    adc x<product10>, x<product10>, x<fold_part>
    umov x<term>, v<bank20>.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<bank21>.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<bank22>.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<bank23>.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<bank24>.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<bank30>.d[0]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<term>, v<bank20>.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<bank21>.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<bank22>.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<bank23>.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<bank24>.d[1]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<bank30>.d[1]
    adc x<total5>, x<product10>, x<term>
    mul x<fold_part>, x<total0>, x<modulus_top_plus_one>
    umulh x<fold_top>, x<total0>, x<modulus_top_plus_one>
    adds x<total5>, x<total5>, x<fold_part>
    adc x<fold_top>, x<fold_top>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<fold_top>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<total1>, x<total1>, xzr
    sbcs x<total2>, x<total2>, xzr
    sbcs x<total3>, x<total3>, xzr
    sbcs x<total4>, x<total4>, xzr
    sbcs x<total5>, x<total5>, xzr
    sbc x<fold_top>, x<fold_top>, xzr
    sub x<fold_top>, x<fold_top>, x<top_correction>
    stp x<total1>, x<total2>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<total3>, x<total4>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<total5>, x<fold_top>, [x0, #80] // @slothy:writes=[field_buffers]
slothy_zone0_end:

    ldp d14, d15, [sp, #112]
    ldp d12, d13, [sp, #96]
    ldp d10, d11, [sp, #80]
    ldp d8, d9, [sp, #64]
    ldp x25, x26, [sp, #48]
    ldp x23, x24, [sp, #32]
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #128
    ret
.size fe3t2p324m1_xp2a1_montmul_ulazy_ucano, .-fe3t2p324m1_xp2a1_montmul_ulazy_ucano
.section .note.GNU-stack,"",%progbits
