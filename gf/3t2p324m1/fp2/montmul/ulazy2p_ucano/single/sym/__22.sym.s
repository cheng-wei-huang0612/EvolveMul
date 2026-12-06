// @id: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__22
// @tags: fp2, montgomery, neon, lazy-input, canonical-output, fmov-pack, fold27
// @parent: gf_fp2_3t2p324m1_xp2a1_montmul_ulazy_ucano__9
// @note: Fold raw signed radix-27 columns at bit 324 before propagating their carries, then divide once by 2^60.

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
    movi v<mask>.16b, #255
    ushr v<mask>.4s, v<mask>.4s, #5
    mov x<edge>, #0x3fffffff
    orr v<edge_mask>.16b, v<mask>.16b, v<mask>.16b
    ins v<edge_mask>.s[3], w<edge>
    ldp q<block0>, q<block16>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #13
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #11
    ext v<high_pair>.16b, v<block0>.16b, v<block0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block0>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a0>.16b, v<digits>.16b, v<mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a1>.16b, v<digits>.16b, v<mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<a2>.16b, v<digits>.16b, v<edge_mask>.16b
    ldp q<block0>, q<block16>, [x1, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x1, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #13
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #11
    ext v<high_pair>.16b, v<block0>.16b, v<block0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block0>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<u0>.16b, v<digits>.16b, v<mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<u1>.16b, v<digits>.16b, v<mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<u2>.16b, v<digits>.16b, v<edge_mask>.16b
    ldp q<block0>, q<block16>, [x2, #0] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #32] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #13
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #11
    ext v<high_pair>.16b, v<block0>.16b, v<block0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block0>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b0>.16b, v<digits>.16b, v<mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b1>.16b, v<digits>.16b, v<mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<b2>.16b, v<digits>.16b, v<edge_mask>.16b
    ldp q<block0>, q<block16>, [x2, #48] // @slothy:reads=[field_buffers]
    ldr q<block32>, [x2, #80] // @slothy:reads=[field_buffers]
    ext v<block1>.16b, v<block0>.16b, v<block16>.16b, #13
    ext v<block2>.16b, v<block16>.16b, v<block32>.16b, #11
    ext v<high_pair>.16b, v<block0>.16b, v<block0>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block0>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v0>.16b, v<digits>.16b, v<mask>.16b
    ushr v<low_pair>.2d, v<block1>.2d, #4
    ext v<high_pair>.16b, v<block1>.16b, v<block1>.16b, #7
    ushr v<high_pair>.2d, v<high_pair>.2d, #2
    zip1 v<pairs>.2d, v<low_pair>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v1>.16b, v<digits>.16b, v<mask>.16b
    ext v<high_pair>.16b, v<block2>.16b, v<block2>.16b, #6
    ushr v<high_pair>.2d, v<high_pair>.2d, #6
    zip1 v<pairs>.2d, v<block2>.2d, v<high_pair>.2d
    ushr v<odd>.2d, v<pairs>.2d, #27
    trn1 v<digits>.4s, v<pairs>.4s, v<odd>.4s
    and v<v2>.16b, v<digits>.16b, v<edge_mask>.16b
    shl v<lift>.4s, v<mask>.4s, #1
    mov x<edge>, #0x30000000
    sub x<edge>, x<edge>, #2
    orr v<lift_top>.16b, v<lift>.16b, v<lift>.16b
    ins v<lift_top>.s[3], w<edge>
    sub v<left>.4s, v<lift>.4s, v<u0>.4s
    add v<sum>.4s, v<b0>.4s, v<v0>.4s
    sub v<diff>.4s, v<lift>.4s, v<b0>.4s
    add v<diff>.4s, v<diff>.4s, v<v0>.4s
    zip1 v<ga0>.4s, v<left>.4s, v<a0>.4s
    zip1 v<gb0>.4s, v<sum>.4s, v<diff>.4s
    ext v<gs0>.16b, v<gb0>.16b, v<gb0>.16b, #8
    zip2 v<ga1>.4s, v<left>.4s, v<a0>.4s
    zip2 v<gb1>.4s, v<sum>.4s, v<diff>.4s
    ext v<gs1>.16b, v<gb1>.16b, v<gb1>.16b, #8
    sub v<left>.4s, v<lift>.4s, v<u1>.4s
    add v<sum>.4s, v<b1>.4s, v<v1>.4s
    sub v<diff>.4s, v<lift>.4s, v<b1>.4s
    add v<diff>.4s, v<diff>.4s, v<v1>.4s
    zip1 v<ga2>.4s, v<left>.4s, v<a1>.4s
    zip1 v<gb2>.4s, v<sum>.4s, v<diff>.4s
    ext v<gs2>.16b, v<gb2>.16b, v<gb2>.16b, #8
    zip2 v<ga3>.4s, v<left>.4s, v<a1>.4s
    zip2 v<gb3>.4s, v<sum>.4s, v<diff>.4s
    ext v<gs3>.16b, v<gb3>.16b, v<gb3>.16b, #8
    sub v<left>.4s, v<lift_top>.4s, v<u2>.4s
    add v<sum>.4s, v<b2>.4s, v<v2>.4s
    sub v<diff>.4s, v<lift_top>.4s, v<b2>.4s
    add v<diff>.4s, v<diff>.4s, v<v2>.4s
    zip1 v<ga4>.4s, v<left>.4s, v<a2>.4s
    zip1 v<gb4>.4s, v<sum>.4s, v<diff>.4s
    ext v<gs4>.16b, v<gb4>.16b, v<gb4>.16b, #8
    zip2 v<ga5>.4s, v<left>.4s, v<a2>.4s
    zip2 v<gb5>.4s, v<sum>.4s, v<diff>.4s
    ext v<gs5>.16b, v<gb5>.16b, v<gb5>.16b, #8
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
    smull v<raw_low>.2d, v<ga0>.2s, v<gb0>.2s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gb0>.4s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gb1>.2s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gb1>.4s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gb2>.2s
    smlal2 v<raw_high>.2d, v<ga3>.4s, v<gb2>.4s
    smlal v<raw_high>.2d, v<ga3>.2s, v<gb3>.2s
    smlal2 v<raw_high>.2d, v<ga2>.4s, v<gb3>.4s
    smlal v<raw_high>.2d, v<ga2>.2s, v<gb4>.2s
    smlal2 v<raw_high>.2d, v<ga1>.4s, v<gb4>.4s
    smlal v<raw_high>.2d, v<ga1>.2s, v<gb5>.2s
    smlal2 v<raw_high>.2d, v<ga0>.4s, v<gb5>.4s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined0>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined0>.2d, v<joined0>.2d, v<raw_high>.2d
    orr v<fold_word0>.16b, v<joined0>.16b, v<joined0>.16b
    adds x<da0>, x<ai0>, x<ai3>
    adcs x<da1>, x<ai1>, x<ai4>
    adcs x<da2>, x<ai2>, x<ai5>
    csetm x<borrow_a>, cs
    adds x<db0>, x<bd0>, x<bd3>
    adcs x<db1>, x<bd1>, x<bd4>
    adcs x<db2>, x<bd2>, x<bd5>
    csetm x<borrow_b>, cs
    and x<masked_a>, x<db0>, x<borrow_a>
    and x<masked_b>, x<da0>, x<borrow_b>
    adds x<correction>, x<masked_a>, x<masked_b>
    fmov d<bank17>, x<correction>
    and x<masked_a>, x<db1>, x<borrow_a>
    and x<masked_b>, x<da1>, x<borrow_b>
    adcs x<correction>, x<masked_a>, x<masked_b>
    smull2 v<raw_low>.2d, v<ga0>.4s, v<gs0>.4s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gs1>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gs0>.2s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gs1>.2s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gs2>.4s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gs2>.2s
    smlal2 v<raw_high>.2d, v<ga3>.4s, v<gs3>.4s
    smlal v<raw_high>.2d, v<ga3>.2s, v<gs3>.2s
    smlal2 v<raw_high>.2d, v<ga2>.4s, v<gs4>.4s
    smlal v<raw_high>.2d, v<ga2>.2s, v<gs4>.2s
    smlal2 v<raw_high>.2d, v<ga1>.4s, v<gs5>.4s
    smlal v<raw_high>.2d, v<ga1>.2s, v<gs5>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined1>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined1>.2d, v<joined1>.2d, v<raw_high>.2d
    ssra v<joined1>.2d, v<joined0>.2d, #27
    sli v<fold_word0>.2d, v<joined1>.2d, #27
    ins v<bank17>.d[1], x<correction>
    and x<masked_a>, x<db2>, x<borrow_a>
    and x<masked_b>, x<da2>, x<borrow_b>
    adc x<correction>, x<masked_a>, x<masked_b>
    dup v<bank18>.2d, x<correction>

    // Product row 0, shifted by 0 bits.
    mul x1, x<ai0>, x<bd0>
    umulh x<row_high0>, x<ai0>, x<bd0>
    mul x2, x<ai0>, x<bd1>
    umulh x<row_high1>, x<ai0>, x<bd1>
    mul x<product2>, x<ai0>, x<bd2>
    umulh x<row_high2>, x<ai0>, x<bd2>
    adds x2, x2, x<row_high0>
    adcs x<product2>, x<product2>, x<row_high1>
    adc x<product3>, x<row_high2>, xzr
    smull v<raw_low>.2d, v<ga1>.2s, v<gb0>.2s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gb1>.4s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gb0>.4s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gb2>.2s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gb1>.2s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gb2>.4s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gb3>.2s
    smlal2 v<raw_high>.2d, v<ga3>.4s, v<gb3>.4s
    smlal v<raw_high>.2d, v<ga3>.2s, v<gb4>.2s
    smlal2 v<raw_high>.2d, v<ga2>.4s, v<gb4>.4s
    smlal v<raw_high>.2d, v<ga2>.2s, v<gb5>.2s
    smlal2 v<raw_high>.2d, v<ga1>.4s, v<gb5>.4s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined0>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined0>.2d, v<joined0>.2d, v<raw_high>.2d
    ssra v<joined0>.2d, v<joined1>.2d, #27
    sli v<fold_word0>.2d, v<joined0>.2d, #54
    ushr v<fold_word1>.2d, v<joined0>.2d, #10

    // Product row 1, shifted by 64 bits.
    mul x<row_low>, x<ai1>, x<bd0>
    umulh x<row_high0>, x<ai1>, x<bd0>
    adds x2, x2, x<row_low>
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
    smull2 v<raw_low>.2d, v<ga1>.4s, v<gs0>.4s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gs2>.4s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gs0>.2s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gs2>.2s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gs1>.4s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gs3>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gs1>.2s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gs3>.2s
    smlal2 v<raw_high>.2d, v<ga3>.4s, v<gs4>.4s
    smlal v<raw_high>.2d, v<ga3>.2s, v<gs4>.2s
    smlal2 v<raw_high>.2d, v<ga2>.4s, v<gs5>.4s
    smlal v<raw_high>.2d, v<ga2>.2s, v<gs5>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined1>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined1>.2d, v<joined1>.2d, v<raw_high>.2d
    ssra v<joined1>.2d, v<joined0>.2d, #27
    sli v<fold_word1>.2d, v<joined1>.2d, #17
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

    // Product row 0, shifted by 0 bits.
    mul x<product6>, x<ai3>, x<bd3>
    umulh x<row_high0>, x<ai3>, x<bd3>
    smull v<raw_low>.2d, v<ga2>.2s, v<gb0>.2s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gb2>.4s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gb0>.4s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gb3>.2s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gb1>.2s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gb3>.4s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gb1>.4s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gb4>.2s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gb2>.2s
    smlal2 v<raw_high>.2d, v<ga3>.4s, v<gb4>.4s
    smlal v<raw_high>.2d, v<ga3>.2s, v<gb5>.2s
    smlal2 v<raw_high>.2d, v<ga2>.4s, v<gb5>.4s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined0>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined0>.2d, v<joined0>.2d, v<raw_high>.2d
    ssra v<joined0>.2d, v<joined1>.2d, #27
    sli v<fold_word1>.2d, v<joined0>.2d, #44
    ushr v<fold_word2>.2d, v<joined0>.2d, #20
    mul x<product7>, x<ai3>, x<bd4>
    umulh x<row_high1>, x<ai3>, x<bd4>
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
    adc x<product9>, x<product9>, x<row_high1>
    mul x<fringe0>, x<ai3>, x<bd5>
    umulh x<small0>, x<ai3>, x<bd5>
    smull2 v<raw_low>.2d, v<ga2>.4s, v<gs0>.4s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gs3>.4s
    smlal v<raw_low>.2d, v<ga2>.2s, v<gs0>.2s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gs3>.2s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gs1>.4s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gs4>.4s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gs1>.2s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gs4>.2s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gs2>.4s
    smlal2 v<raw_high>.2d, v<ga3>.4s, v<gs5>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gs2>.2s
    smlal v<raw_high>.2d, v<ga3>.2s, v<gs5>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined1>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined1>.2d, v<joined1>.2d, v<raw_high>.2d
    ssra v<joined1>.2d, v<joined0>.2d, #27
    sli v<fold_word2>.2d, v<joined1>.2d, #7
    mul x<fringe1>, x<ai4>, x<bd5>
    umulh x<upper>, x<ai4>, x<bd5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, xzr
    mul x<fringe0>, x<bd3>, x<ai5>
    umulh x<small1>, x<bd3>, x<ai5>
    mul x<fringe1>, x<bd4>, x<ai5>
    umulh x<upper>, x<bd4>, x<ai5>
    adds x<product8>, x<product8>, x<fringe0>
    adcs x<product9>, x<product9>, x<fringe1>
    adc x<product10>, x<upper>, x<product10>
    madd x<product10>, x<ai5>, x<bd5>, x<product10>
    add x<small>, x<small0>, x<small1>
    adds x<product9>, x<product9>, x<small>
    adc x<product10>, x<product10>, xzr

    smull v<raw_low>.2d, v<ga3>.2s, v<gb0>.2s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gb3>.4s
    smlal2 v<raw_low>.2d, v<ga2>.4s, v<gb0>.4s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gb4>.2s
    smlal v<raw_low>.2d, v<ga2>.2s, v<gb1>.2s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gb4>.4s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gb1>.4s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gb5>.2s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gb2>.2s
    smlal2 v<raw_high>.2d, v<ga3>.4s, v<gb5>.4s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gb2>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gb3>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined0>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined0>.2d, v<joined0>.2d, v<raw_high>.2d
    ssra v<joined0>.2d, v<joined1>.2d, #27
    sli v<fold_word2>.2d, v<joined0>.2d, #34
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
    smull2 v<raw_low>.2d, v<ga3>.4s, v<gs0>.4s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gs4>.4s
    smlal v<raw_low>.2d, v<ga3>.2s, v<gs0>.2s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gs4>.2s
    smlal2 v<raw_low>.2d, v<ga2>.4s, v<gs1>.4s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gs5>.4s
    smlal v<raw_low>.2d, v<ga2>.2s, v<gs1>.2s
    smlal v<raw_high>.2d, v<ga4>.2s, v<gs5>.2s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gs2>.4s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gs2>.2s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gs3>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gs3>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined1>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined1>.2d, v<joined1>.2d, v<raw_high>.2d
    ssra v<joined1>.2d, v<joined0>.2d, #27
    sli v<fold_word2>.2d, v<joined1>.2d, #61
    ushr v<fold_word3>.2d, v<joined1>.2d, #3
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
    smull v<raw_low>.2d, v<ga4>.2s, v<gb0>.2s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gb4>.4s
    smlal2 v<raw_low>.2d, v<ga3>.4s, v<gb0>.4s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gb5>.2s
    smlal v<raw_low>.2d, v<ga3>.2s, v<gb1>.2s
    smlal2 v<raw_high>.2d, v<ga4>.4s, v<gb5>.4s
    smlal2 v<raw_low>.2d, v<ga2>.4s, v<gb1>.4s
    smlal v<raw_low>.2d, v<ga2>.2s, v<gb2>.2s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gb2>.4s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gb3>.2s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gb3>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gb4>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined0>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined0>.2d, v<joined0>.2d, v<raw_high>.2d
    ssra v<joined0>.2d, v<joined1>.2d, #27
    sli v<fold_word3>.2d, v<joined0>.2d, #24
    mul x<row_low>, x<da2>, x<db2>
    umulh x<row_high2>, x<da2>, x<db2>
    adcs x<middle4>, x<middle4>, x<row_low>
    adc x<middle5>, xzr, xzr
    adds x<middle3>, x<middle3>, x<row_high0>
    adcs x<middle4>, x<middle4>, x<row_high1>
    adc x<middle5>, x<middle5>, x<row_high2>
    subs x<middle0>, x<middle0>, x1
    sbcs x<middle1>, x<middle1>, x2
    sbcs x<middle2>, x<middle2>, x<product2>
    sbcs x<middle3>, x<middle3>, x<product3>
    sbcs x<middle4>, x<middle4>, x<product4>
    sbc x<middle5>, x<middle5>, x<product5>
    subs x<middle0>, x<middle0>, x<product6>
    sbcs x<middle1>, x<middle1>, x<product7>
    sbcs x<middle2>, x<middle2>, x<product8>
    sbcs x<middle3>, x<middle3>, x<product9>
    smull2 v<raw_low>.2d, v<ga4>.4s, v<gs0>.4s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gs5>.4s
    smlal v<raw_low>.2d, v<ga4>.2s, v<gs0>.2s
    smlal v<raw_high>.2d, v<ga5>.2s, v<gs5>.2s
    smlal2 v<raw_low>.2d, v<ga3>.4s, v<gs1>.4s
    smlal v<raw_low>.2d, v<ga3>.2s, v<gs1>.2s
    smlal2 v<raw_low>.2d, v<ga2>.4s, v<gs2>.4s
    smlal v<raw_low>.2d, v<ga2>.2s, v<gs2>.2s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gs3>.4s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gs3>.2s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gs4>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gs4>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined1>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined1>.2d, v<joined1>.2d, v<raw_high>.2d
    ssra v<joined1>.2d, v<joined0>.2d, #27
    sli v<fold_word3>.2d, v<joined1>.2d, #51
    ushr v<fold_word4>.2d, v<joined1>.2d, #13
    sbcs x<middle4>, x<middle4>, x<product10>
    sbc x<middle5>, x<middle5>, xzr
    umov x<correction>, v<bank17>.d[0]
    adds x<middle3>, x<middle3>, x<correction>
    umov x<correction>, v<bank17>.d[1]
    adcs x<middle4>, x<middle4>, x<correction>
    umov x<correction>, v<bank18>.d[0]
    adc x<middle5>, x<middle5>, x<correction>
    adds x<product3>, x<product3>, x<middle0>
    adcs x<product4>, x<product4>, x<middle1>
    adcs x<product5>, x<product5>, x<middle2>
    adcs x<product6>, x<product6>, x<middle3>
    adcs x<product7>, x<product7>, x<middle4>
    adcs x<product8>, x<product8>, x<middle5>
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, xzr
    and x<low_nibble>, x<product5>, #15
    smull v<raw_low>.2d, v<ga5>.2s, v<gb0>.2s
    smull2 v<raw_high>.2d, v<ga5>.4s, v<gb5>.4s
    smlal2 v<raw_low>.2d, v<ga4>.4s, v<gb0>.4s
    smlal v<raw_low>.2d, v<ga4>.2s, v<gb1>.2s
    smlal2 v<raw_low>.2d, v<ga3>.4s, v<gb1>.4s
    smlal v<raw_low>.2d, v<ga3>.2s, v<gb2>.2s
    smlal2 v<raw_low>.2d, v<ga2>.4s, v<gb2>.4s
    smlal v<raw_low>.2d, v<ga2>.2s, v<gb3>.2s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gb3>.4s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gb4>.2s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gb4>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gb5>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined0>.2d, v<raw_low>.2d, v<twice_raw>.2d
    add v<joined0>.2d, v<joined0>.2d, v<raw_high>.2d
    ssra v<joined0>.2d, v<joined1>.2d, #27
    sli v<fold_word4>.2d, v<joined0>.2d, #14
    extr x<product5>, x<product6>, x<product5>, #4
    extr x<product6>, x<product7>, x<product6>, #4
    extr x<product7>, x<product8>, x<product7>, #4
    extr x<product8>, x<product9>, x<product8>, #4
    extr x<product9>, x<product10>, x<product9>, #4
    lsr x<product10>, x<product10>, #4
    adds x<product5>, x<product5>, x1
    adcs x<product6>, x<product6>, x2
    adcs x<product7>, x<product7>, x<product2>
    adcs x<product8>, x<product8>, x<product3>
    adcs x<product9>, x<product9>, x<product4>
    adc x<product10>, x<product10>, x<low_nibble>
    lsl x<twice>, x1, #1
    adds x<product5>, x<product5>, x<twice>
    extr x<twice>, x2, x1, #63
    adcs x<product6>, x<product6>, x<twice>
    smull2 v<raw_low>.2d, v<ga5>.4s, v<gs0>.4s
    smlal v<raw_low>.2d, v<ga5>.2s, v<gs0>.2s
    smlal2 v<raw_low>.2d, v<ga4>.4s, v<gs1>.4s
    smlal v<raw_low>.2d, v<ga4>.2s, v<gs1>.2s
    smlal2 v<raw_low>.2d, v<ga3>.4s, v<gs2>.4s
    smlal v<raw_low>.2d, v<ga3>.2s, v<gs2>.2s
    smlal2 v<raw_low>.2d, v<ga2>.4s, v<gs3>.4s
    smlal v<raw_low>.2d, v<ga2>.2s, v<gs3>.2s
    smlal2 v<raw_low>.2d, v<ga1>.4s, v<gs4>.4s
    smlal v<raw_low>.2d, v<ga1>.2s, v<gs4>.2s
    smlal2 v<raw_low>.2d, v<ga0>.4s, v<gs5>.4s
    smlal v<raw_low>.2d, v<ga0>.2s, v<gs5>.2s
    shl v<twice_raw>.2d, v<raw_low>.2d, #1
    add v<joined1>.2d, v<raw_low>.2d, v<twice_raw>.2d
    ssra v<joined1>.2d, v<joined0>.2d, #27
    sli v<fold_word4>.2d, v<joined1>.2d, #41
    sshr v<fold_word5>.2d, v<joined1>.2d, #23
    extr x<twice>, x<product2>, x2, #63
    adcs x<product7>, x<product7>, x<twice>
    extr x<twice>, x<product3>, x<product2>, #63
    adcs x<product8>, x<product8>, x<twice>
    extr x<twice>, x<product4>, x<product3>, #63
    adcs x<product9>, x<product9>, x<twice>
    extr x<twice>, x<low_nibble>, x<product4>, #63
    adc x<product10>, x<product10>, x<twice>
    mov x<bias_low>, #0xffffffffffffffc
    mov x<bias_top>, #192
    adds x<product5>, x<product5>, x<bias_low>
    adcs x<product6>, x<product6>, xzr
    adcs x<product7>, x<product7>, xzr
    adcs x<product8>, x<product8>, xzr
    adcs x<product9>, x<product9>, xzr
    adc x<product10>, x<product10>, x<bias_top>
    mov x<modulus_top_plus_one>, #48
    umov x<term>, v<fold_word0>.d[0]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<fold_word1>.d[0]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<fold_word2>.d[0]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<fold_word3>.d[0]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<fold_word4>.d[0]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<fold_word5>.d[0]
    adc x<total5>, x<product10>, x<term>
    and x<r60>, x<total0>, #0xfffffffffffffff
    add x<triple>, x<r60>, x<r60>, lsl #1
    extr x<quotient0>, x<total1>, x<total0>, #60
    extr x<quotient1>, x<total2>, x<total1>, #60
    extr x<quotient2>, x<total3>, x<total2>, #60
    extr x<quotient3>, x<total4>, x<total3>, #60
    extr x<quotient4>, x<total5>, x<total4>, #60
    lsr x<quotient5>, x<triple>, #56
    lsl x<rotation>, x<triple>, #8
    adds x<quotient4>, x<quotient4>, x<rotation>
    adc x<quotient5>, x<quotient5>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<quotient5>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<quotient0>, x<quotient0>, xzr
    sbcs x<quotient1>, x<quotient1>, xzr
    sbcs x<quotient2>, x<quotient2>, xzr
    sbcs x<quotient3>, x<quotient3>, xzr
    sbcs x<quotient4>, x<quotient4>, xzr
    sbc x<quotient5>, x<quotient5>, xzr
    sub x<quotient5>, x<quotient5>, x<top_correction>
    stp x<quotient0>, x<quotient1>, [x0, #0] // @slothy:writes=[field_buffers]
    stp x<quotient2>, x<quotient3>, [x0, #16] // @slothy:writes=[field_buffers]
    stp x<quotient4>, x<quotient5>, [x0, #32] // @slothy:writes=[field_buffers]
    umov x<term>, v<fold_word0>.d[1]
    adds x<total0>, x<product5>, x<term>
    umov x<term>, v<fold_word1>.d[1]
    adcs x<total1>, x<product6>, x<term>
    umov x<term>, v<fold_word2>.d[1]
    adcs x<total2>, x<product7>, x<term>
    umov x<term>, v<fold_word3>.d[1]
    adcs x<total3>, x<product8>, x<term>
    umov x<term>, v<fold_word4>.d[1]
    adcs x<total4>, x<product9>, x<term>
    umov x<term>, v<fold_word5>.d[1]
    adc x<total5>, x<product10>, x<term>
    and x<r60>, x<total0>, #0xfffffffffffffff
    add x<triple>, x<r60>, x<r60>, lsl #1
    extr x<quotient0>, x<total1>, x<total0>, #60
    extr x<quotient1>, x<total2>, x<total1>, #60
    extr x<quotient2>, x<total3>, x<total2>, #60
    extr x<quotient3>, x<total4>, x<total3>, #60
    extr x<quotient4>, x<total5>, x<total4>, #60
    lsr x<quotient5>, x<triple>, #56
    lsl x<rotation>, x<triple>, #8
    adds x<quotient4>, x<quotient4>, x<rotation>
    adc x<quotient5>, x<quotient5>, xzr

    // If S >= 48*2^320, subtract 48*2^320. Otherwise restore X = S-1.
    cmp x<quotient5>, #48
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<quotient0>, x<quotient0>, xzr
    sbcs x<quotient1>, x<quotient1>, xzr
    sbcs x<quotient2>, x<quotient2>, xzr
    sbcs x<quotient3>, x<quotient3>, xzr
    sbcs x<quotient4>, x<quotient4>, xzr
    sbc x<quotient5>, x<quotient5>, xzr
    sub x<quotient5>, x<quotient5>, x<top_correction>
    stp x<quotient0>, x<quotient1>, [x0, #48] // @slothy:writes=[field_buffers]
    stp x<quotient2>, x<quotient3>, [x0, #64] // @slothy:writes=[field_buffers]
    stp x<quotient4>, x<quotient5>, [x0, #80] // @slothy:writes=[field_buffers]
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
