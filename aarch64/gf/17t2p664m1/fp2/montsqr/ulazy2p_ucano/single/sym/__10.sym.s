// @id: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__10
// @tags: fp2, montgomery, square, ulazy2p-ucano, neon, native, split320-recursive, striped-half-products
// @parent: gf_fp2_17t2p664m1_xp2a1_montsqr_ulazy2p_ucano__9
// @note: Accumulate bounded native columns independently before joining each incoming carry.

// x0 = out, x1 = a. Inputs are in [0,2p), outputs are in [0,p), and R = 2^704.
.text
.p2align 6
.global fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.type fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, %function
fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano:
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
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    adds x<native0>, x<block_a0>, x<block_b0>
    adcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    adcs x<native2>, x<block_a0>, x<block_b0>
    adcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    adcs x<native4>, x<block_a0>, x<block_b0>
    adcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[field_buffers]
    adcs x<native6>, x<block_a0>, x<block_b0>
    adcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[field_buffers]
    adcs x<native8>, x<block_a0>, x<block_b0>
    adcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[field_buffers]
    adc x<native10>, x<block_a0>, x<block_b0>
    mvni v<digit_mask>.4s, #192, lsl #24
    dup v<slices>.2d, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga0>.4s, v<slices>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga1>.4s, v<slices>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga2>.4s, v<slices>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga3>.4s, v<slices>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga4>.4s, v<slices>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<ga5>.4s, v<slices>.4s, v<odd>.4s
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    adds x<left_sum0>, x<native0>, x<native5>
    adcs x<left_sum1>, x<native1>, x<native6>
    adcs x<left_sum2>, x<native2>, x<native7>
    adcs x<left_sum3>, x<native3>, x<native8>
    adcs x<left_sum4>, x<native4>, x<native9>
    adc x<left_sum5>, xzr, x<native10>
    ldp x<block_a0>, x<block_a1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #88] // @slothy:reads=[field_buffers]
    subs x<native0>, x<block_a0>, x<block_b0>
    sbcs x<native1>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #104] // @slothy:reads=[field_buffers]
    sbcs x<native2>, x<block_a0>, x<block_b0>
    sbcs x<native3>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #120] // @slothy:reads=[field_buffers]
    sbcs x<native4>, x<block_a0>, x<block_b0>
    sbcs x<native5>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #136] // @slothy:reads=[field_buffers]
    sbcs x<native6>, x<block_a0>, x<block_b0>
    sbcs x<native7>, x<block_a1>, x<block_b1>
    ldp x<block_a0>, x<block_a1>, [x1, #64] // @slothy:reads=[field_buffers]
    ldp x<block_b0>, x<block_b1>, [x1, #152] // @slothy:reads=[field_buffers]
    sbcs x<native8>, x<block_a0>, x<block_b0>
    sbcs x<native9>, x<block_a1>, x<block_b1>
    ldr x<block_a0>, [x1, #80] // @slothy:reads=[field_buffers]
    ldr x<block_b0>, [x1, #168] // @slothy:reads=[field_buffers]
    sbc x<native10>, x<block_a0>, x<block_b0>
    subs x<native0>, x<native0>, #2
    sbcs x<native1>, x<native1>, xzr
    sbcs x<native2>, x<native2>, xzr
    sbcs x<native3>, x<native3>, xzr
    sbcs x<native4>, x<native4>, xzr
    sbcs x<native5>, x<native5>, xzr
    sbcs x<native6>, x<native6>, xzr
    sbcs x<native7>, x<native7>, xzr
    sbcs x<native8>, x<native8>, xzr
    sbcs x<native9>, x<native9>, xzr
    sbc x<native10>, x<native10>, xzr
    mov x<k>, #0x22000000
    add x<native10>, x<native10>, x<k>
    mvni v<digit_mask>.4s, #192, lsl #24
    dup v<slices>.2d, x<native0>
    ins v<slices>.d[1], x<native5>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb0>.4s, v<slices>.4s, v<odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native1>, x<native0>, #60
    extr x<window_high>, x<native6>, x<native5>, #60
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb1>.4s, v<slices>.4s, v<odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native2>, x<native1>, #56
    extr x<window_high>, x<native7>, x<native6>, #56
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb2>.4s, v<slices>.4s, v<odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native3>, x<native2>, #52
    extr x<window_high>, x<native8>, x<native7>, #52
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb3>.4s, v<slices>.4s, v<odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    extr x<window_low>, x<native4>, x<native3>, #48
    extr x<window_high>, x<native9>, x<native8>, #48
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb4>.4s, v<slices>.4s, v<odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ubfx x<window_low>, x<native4>, #44, #20
    extr x<window_high>, x<native10>, x<native9>, #44
    dup v<slices>.2d, x<window_low>
    ins v<slices>.d[1], x<window_high>
    ushr v<odd>.2d, v<slices>.2d, #30
    uzp1 v<gb5>.4s, v<slices>.4s, v<odd>.4s
    and v<gb5>.16b, v<gb5>.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v<gb0>.2d, v<gb1>.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v<gb2>.2d, v<gb3>.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v<gb4>.2d, v<gb5>.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v<gb0>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Native middle column 0.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<comba_middle0>, x<left_sum0>, x<right_sum0>
    // Native middle column 1.
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<comba_middle1>, x<left_sum0>, x<right_sum1>
    mul x<comba_term>, x<left_sum1>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum0>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb1>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adds x<product1>, x<product1>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    adds x<product1>, x<product1>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, xzr
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 2.
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<comba_middle0>, x<left_sum0>, x<right_sum2>
    mul x<comba_term>, x<left_sum1>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum1>
    adds x<product2>, x<product2>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb2>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product2>, x<product2>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    // Native middle column 3.
    mul x<product3>, x<left_sum0>, x<right_sum3>
    umulh x<comba_middle1>, x<left_sum0>, x<right_sum3>
    mul x<comba_term>, x<left_sum1>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum2>
    adds x<product3>, x<product3>, x<comba_term>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb3>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum1>
    adds x<product3>, x<product3>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum0>
    adds x<product3>, x<product3>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    adds x<product3>, x<product3>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 4.
    mul x<product4>, x<left_sum0>, x<right_sum4>
    umulh x<comba_middle0>, x<left_sum0>, x<right_sum4>
    mul x<comba_term>, x<left_sum1>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum3>
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb4>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum1>
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum0>
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product4>, x<product4>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Native middle column 5.
    mul x<product5>, x<left_sum0>, x<right_sum5>
    umulh x<comba_middle1>, x<left_sum0>, x<right_sum5>
    mul x<comba_term>, x<left_sum1>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum4>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum3>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum2>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum1>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum0>
    adds x<product5>, x<product5>, x<comba_term>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb1>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    adds x<product5>, x<product5>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 6.
    mul x<product6>, x<left_sum1>, x<right_sum5>
    umulh x<comba_middle0>, x<left_sum1>, x<right_sum5>
    mul x<comba_term>, x<left_sum2>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum4>
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum3>
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum2>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb2>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum1>
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product6>, x<product6>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    // Native middle column 7.
    mul x<product7>, x<left_sum2>, x<right_sum5>
    umulh x<comba_middle1>, x<left_sum2>, x<right_sum5>
    mul x<comba_term>, x<left_sum3>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum4>
    adds x<product7>, x<product7>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum3>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb3>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<comba_upper>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum2>
    adds x<product7>, x<product7>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    adds x<product7>, x<product7>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 8.
    mul x<product8>, x<left_sum3>, x<right_sum5>
    umulh x<comba_middle0>, x<left_sum3>, x<right_sum5>
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb4>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    mul x<comba_term>, x<left_sum4>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum4>
    adds x<product8>, x<product8>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum3>
    adds x<product8>, x<product8>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product8>, x<product8>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    // Native middle column 9.
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb5>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    mul x<product9>, x<left_sum4>, x<right_sum5>
    umulh x<comba_middle1>, x<left_sum4>, x<right_sum5>
    mul x<comba_term>, x<left_sum5>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum4>
    adds x<product9>, x<product9>, x<comba_term>
    adc x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adds x<product9>, x<product9>, x<comba_middle0>
    adc x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    // Native middle column 10.
    mul x<product10>, x<left_sum5>, x<right_sum5>
    adds x<product10>, x<product10>, x<comba_middle1>
    umov x<lower_block0>, v<small_word0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<small_word2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<small_word4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v6.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v6.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v7.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v8.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v9.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v10.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    umov x<lower_block2>, v<small_word2>.d[0]
    umov x<lower_block3>, v<small_word3>.d[0]
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v6.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v7.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v8.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v9.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, xzr, xzr
    mov x<seam_factor>, #0x11000000
    mul x<fold0>, x<lower_block0>, x<seam_factor>
    umulh x<seam_high0>, x<lower_block0>, x<seam_factor>
    mul x<seam_low>, x<lower_block1>, x<seam_factor>
    umulh x<seam_high1>, x<lower_block1>, x<seam_factor>
    adds x<fold1>, x<seam_low>, x<seam_high0>
    mul x<seam_low>, x<lower_block2>, x<seam_factor>
    umulh x<seam_high2>, x<lower_block2>, x<seam_factor>
    adcs x<fold2>, x<seam_low>, x<seam_high1>
    mul x<seam_low>, x<lower_block3>, x<seam_factor>
    umulh x<seam_high3>, x<lower_block3>, x<seam_factor>
    adcs x<fold3>, x<seam_low>, x<seam_high2>
    mul x<seam_low>, x<lower_block4>, x<seam_factor>
    umulh x<seam_high4>, x<lower_block4>, x<seam_factor>
    adcs x<fold4>, x<seam_low>, x<seam_high3>
    mul x<seam_low>, x<lower_block5>, x<seam_factor>
    umulh x<seam_high5>, x<lower_block5>, x<seam_factor>
    adcs x<fold5>, x<seam_low>, x<seam_high4>
    mul x<seam_low>, x<lower_block6>, x<seam_factor>
    umulh x<seam_high6>, x<lower_block6>, x<seam_factor>
    adcs x<fold6>, x<seam_low>, x<seam_high5>
    mul x<seam_low>, x<lower_block7>, x<seam_factor>
    umulh x<seam_high7>, x<lower_block7>, x<seam_factor>
    adcs x<fold7>, x<seam_low>, x<seam_high6>
    mul x<seam_low>, x<lower_block8>, x<seam_factor>
    umulh x<seam_high8>, x<lower_block8>, x<seam_factor>
    adcs x<fold8>, x<seam_low>, x<seam_high7>
    mul x<seam_low>, x<lower_block9>, x<seam_factor>
    umulh x<seam_high9>, x<lower_block9>, x<seam_factor>
    adcs x<fold9>, x<seam_low>, x<seam_high8>
    mul x<seam_low>, x<lower_block10>, x<seam_factor>
    adc x<fold10>, x<seam_low>, x<seam_high9>
    adds x<fold0>, x<fold0>, x<upper_block0>
    adcs x<fold1>, x<fold1>, x<upper_block1>
    adcs x<fold2>, x<fold2>, x<upper_block2>
    adcs x<fold3>, x<fold3>, x<upper_block3>
    adcs x<fold4>, x<fold4>, x<upper_block4>
    adcs x<fold5>, x<fold5>, x<upper_block5>
    adcs x<fold6>, x<fold6>, x<upper_block6>
    adcs x<fold7>, x<fold7>, x<upper_block7>
    adcs x<fold8>, x<fold8>, x<upper_block8>
    adcs x<fold9>, x<fold9>, x<upper_block9>
    adc x<fold10>, x<fold10>, x<upper_block10>
    mov x<modulus_top_plus_one>, #0x11000000
    and x<bottom>, x<fold0>, #0xffffffffff
    add x<bottom>, x<bottom>, x<bottom>, lsl #4
    lsr x<top>, x<fold0>, #40
    add x<top>, x<top>, x<top>, lsl #4
    add x<top>, x<top>, x<bottom>, lsr #40
    lsl x<injection>, x<bottom>, #24
    adds x<fold10>, x<fold10>, x<injection>
    adc x<top>, x<top>, xzr
    and x<all_ones>, x<fold1>, x<fold2>
    and x<all_ones>, x<all_ones>, x<fold3>
    and x<all_ones>, x<all_ones>, x<fold4>
    and x<all_ones>, x<all_ones>, x<fold5>
    and x<all_ones>, x<all_ones>, x<fold6>
    and x<all_ones>, x<all_ones>, x<fold7>
    and x<all_ones>, x<all_ones>, x<fold8>
    and x<all_ones>, x<all_ones>, x<fold9>
    and x<all_ones>, x<all_ones>, x<fold10>
    adds x<check_low>, x<all_ones>, #1
    adc x<check_top>, x<top>, xzr
    cmp x<check_top>, x<modulus_top_plus_one>
    csel x<top_remove>, x<modulus_top_plus_one>, xzr, cs
    adcs x<fold1>, x<fold1>, xzr
    adcs x<fold2>, x<fold2>, xzr
    adcs x<fold3>, x<fold3>, xzr
    adcs x<fold4>, x<fold4>, xzr
    adcs x<fold5>, x<fold5>, xzr
    adcs x<fold6>, x<fold6>, xzr
    adcs x<fold7>, x<fold7>, xzr
    adcs x<fold8>, x<fold8>, xzr
    adcs x<fold9>, x<fold9>, xzr
    adcs x<fold10>, x<fold10>, xzr
    adc x<top>, x<top>, xzr
    sub x<top>, x<top>, x<top_remove>
    fmov d0, x<fold1>
    ins v0.d[1], x<fold2>
    fmov d1, x<fold3>
    ins v1.d[1], x<fold4>
    fmov d2, x<fold5>
    ins v2.d[1], x<fold6>
    fmov d3, x<fold7>
    ins v3.d[1], x<fold8>
    fmov d4, x<fold9>
    ins v4.d[1], x<fold10>
    dup v5.2d, x<top>
slothy_zone0_end:

slothy_zone1_begin:
    ldp x<native0>, x<native1>, [x1, #0] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #16] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #32] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #48] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #64] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #80] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    ldr q<low_slice>, [x1, #0] // @slothy:reads=[field_buffers]
    ldr q<high_slice>, [x1, #40] // @slothy:reads=[field_buffers]
    zip1 v<first>.2d, v<low_slice>.2d, v<high_slice>.2d
    zip2 v<upper>.2d, v<low_slice>.2d, v<high_slice>.2d
    ushr v<second>.2d, v<first>.2d, #60
    sli v<second>.2d, v<upper>.2d, #4
    ushr v<odd>.2d, v<first>.2d, #30
    uzp1 v<ga0>.4s, v<first>.4s, v<odd>.4s
    and v<ga0>.16b, v<ga0>.16b, v<digit_mask>.16b
    ushr v<odd>.2d, v<second>.2d, #30
    uzp1 v<ga1>.4s, v<second>.4s, v<odd>.4s
    and v<ga1>.16b, v<ga1>.16b, v<digit_mask>.16b
    ldr q<low_slice>, [x1, #15] // @slothy:reads=[field_buffers]
    ldr q<high_slice>, [x1, #55] // @slothy:reads=[field_buffers]
    zip1 v<first>.2d, v<low_slice>.2d, v<high_slice>.2d
    zip2 v<upper>.2d, v<low_slice>.2d, v<high_slice>.2d
    ushr v<second>.2d, v<first>.2d, #60
    sli v<second>.2d, v<upper>.2d, #4
    ushr v<odd>.2d, v<first>.2d, #30
    uzp1 v<ga2>.4s, v<first>.4s, v<odd>.4s
    and v<ga2>.16b, v<ga2>.16b, v<digit_mask>.16b
    ushr v<odd>.2d, v<second>.2d, #30
    uzp1 v<ga3>.4s, v<second>.4s, v<odd>.4s
    and v<ga3>.16b, v<ga3>.16b, v<digit_mask>.16b
    ldr q<low_slice>, [x1, #30] // @slothy:reads=[field_buffers]
    ldr q<high_slice>, [x1, #70] // @slothy:reads=[field_buffers]
    zip1 v<first>.2d, v<low_slice>.2d, v<high_slice>.2d
    zip2 v<upper>.2d, v<low_slice>.2d, v<high_slice>.2d
    ushr v<second>.2d, v<first>.2d, #60
    sli v<second>.2d, v<upper>.2d, #4
    ushr v<odd>.2d, v<first>.2d, #30
    uzp1 v<ga4>.4s, v<first>.4s, v<odd>.4s
    and v<ga4>.16b, v<ga4>.16b, v<digit_mask>.16b
    ushr v<odd>.2d, v<second>.2d, #30
    uzp1 v<ga5>.4s, v<second>.4s, v<odd>.4s
    mov x<low20>, #0xfffff
    ins v<digit_mask>.s[0], w<low20>
    ins v<digit_mask>.s[2], wzr
    and v<ga5>.16b, v<ga5>.16b, v<digit_mask>.16b
    adds x<left_sum0>, x<native0>, x<native5>
    adcs x<left_sum1>, x<native1>, x<native6>
    adcs x<left_sum2>, x<native2>, x<native7>
    adcs x<left_sum3>, x<native3>, x<native8>
    adcs x<left_sum4>, x<native4>, x<native9>
    adc x<left_sum5>, xzr, x<native10>
    ldp x<native0>, x<native1>, [x1, #88] // @slothy:reads=[field_buffers]
    ldp x<native2>, x<native3>, [x1, #104] // @slothy:reads=[field_buffers]
    ldp x<native4>, x<native5>, [x1, #120] // @slothy:reads=[field_buffers]
    ldp x<native6>, x<native7>, [x1, #136] // @slothy:reads=[field_buffers]
    ldp x<native8>, x<native9>, [x1, #152] // @slothy:reads=[field_buffers]
    ldr x<native10>, [x1, #168] // @slothy:reads=[field_buffers]
    mvni v<digit_mask>.4s, #192, lsl #24
    ldr q<low_slice>, [x1, #88] // @slothy:reads=[field_buffers]
    ldr q<high_slice>, [x1, #128] // @slothy:reads=[field_buffers]
    zip1 v<first>.2d, v<low_slice>.2d, v<high_slice>.2d
    zip2 v<upper>.2d, v<low_slice>.2d, v<high_slice>.2d
    ushr v<second>.2d, v<first>.2d, #60
    sli v<second>.2d, v<upper>.2d, #4
    ushr v<odd>.2d, v<first>.2d, #30
    uzp1 v<gb0>.4s, v<first>.4s, v<odd>.4s
    and v<gb0>.16b, v<gb0>.16b, v<digit_mask>.16b
    ushr v<odd>.2d, v<second>.2d, #30
    uzp1 v<gb1>.4s, v<second>.4s, v<odd>.4s
    and v<gb1>.16b, v<gb1>.16b, v<digit_mask>.16b
    ldr q<low_slice>, [x1, #103] // @slothy:reads=[field_buffers]
    ldr q<high_slice>, [x1, #143] // @slothy:reads=[field_buffers]
    zip1 v<first>.2d, v<low_slice>.2d, v<high_slice>.2d
    zip2 v<upper>.2d, v<low_slice>.2d, v<high_slice>.2d
    ushr v<second>.2d, v<first>.2d, #60
    sli v<second>.2d, v<upper>.2d, #4
    ushr v<odd>.2d, v<first>.2d, #30
    uzp1 v<gb2>.4s, v<first>.4s, v<odd>.4s
    and v<gb2>.16b, v<gb2>.16b, v<digit_mask>.16b
    ushr v<odd>.2d, v<second>.2d, #30
    uzp1 v<gb3>.4s, v<second>.4s, v<odd>.4s
    and v<gb3>.16b, v<gb3>.16b, v<digit_mask>.16b
    ldr q<low_slice>, [x1, #118] // @slothy:reads=[field_buffers]
    ldr q<high_slice>, [x1, #158] // @slothy:reads=[field_buffers]
    zip1 v<first>.2d, v<low_slice>.2d, v<high_slice>.2d
    zip2 v<upper>.2d, v<low_slice>.2d, v<high_slice>.2d
    ushr v<second>.2d, v<first>.2d, #60
    sli v<second>.2d, v<upper>.2d, #4
    ushr v<odd>.2d, v<first>.2d, #30
    uzp1 v<gb4>.4s, v<first>.4s, v<odd>.4s
    and v<gb4>.16b, v<gb4>.16b, v<digit_mask>.16b
    ushr v<odd>.2d, v<second>.2d, #30
    uzp1 v<gb5>.4s, v<second>.4s, v<odd>.4s
    mov x<low20>, #0xfffff
    ins v<digit_mask>.s[0], w<low20>
    ins v<digit_mask>.s[2], wzr
    and v<gb5>.16b, v<gb5>.16b, v<digit_mask>.16b
    adds x<right_sum0>, x<native0>, x<native5>
    adcs x<right_sum1>, x<native1>, x<native6>
    adcs x<right_sum2>, x<native2>, x<native7>
    adcs x<right_sum3>, x<native3>, x<native8>
    adcs x<right_sum4>, x<native4>, x<native9>
    adc x<right_sum5>, xzr, x<native10>
    str q0, [x0, #0] // @slothy:writes=[field_buffers]
    str q1, [x0, #16] // @slothy:writes=[field_buffers]
    str q2, [x0, #32] // @slothy:writes=[field_buffers]
    str q3, [x0, #48] // @slothy:writes=[field_buffers]
    str q4, [x0, #64] // @slothy:writes=[field_buffers]
    umov x<last_real>, v5.d[0]
    str x<last_real>, [x0, #80] // @slothy:writes=[field_buffers]
    addp v6.2d, v<ga0>.2d, v<ga1>.2d
    addp v7.2d, v<gb0>.2d, v<gb1>.2d
    addp v8.2d, v<ga2>.2d, v<ga3>.2d
    addp v9.2d, v<gb2>.2d, v<gb3>.2d
    addp v10.2d, v<ga4>.2d, v<ga5>.2d
    addp v11.2d, v<gb4>.2d, v<gb5>.2d
    umull v<pair_sum_product>.2d, v6.2s, v7.2s
    umull v<even_product>.2d, v<ga0>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga0>.4s, v<gb0>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    orr v<small_word0>.16b, v<even_product>.16b, v<even_product>.16b
    sli v<small_word0>.2d, v<pair_sum_product>.2d, #30
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    // Native middle column 0.
    mul x<product0>, x<left_sum0>, x<right_sum0>
    umulh x<comba_middle0>, x<left_sum0>, x<right_sum0>
    // Native middle column 1.
    mul x<product1>, x<left_sum0>, x<right_sum1>
    umulh x<comba_middle1>, x<left_sum0>, x<right_sum1>
    mul x<comba_term>, x<left_sum1>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum0>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga1>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga1>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb1>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word0>.2d, v<even_product>.2d, #60
    ushr v<small_word1>.2d, v<even_product>.2d, #4
    sli v<small_word1>.2d, v<pair_sum_product>.2d, #26
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adds x<product1>, x<product1>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    adds x<product1>, x<product1>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, xzr
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 2.
    mul x<product2>, x<left_sum0>, x<right_sum2>
    umulh x<comba_middle0>, x<left_sum0>, x<right_sum2>
    mul x<comba_term>, x<left_sum1>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum1>
    adds x<product2>, x<product2>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    umull v<pair_sum_product>.2d, v8.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v7.4s
    umlal v<pair_sum_product>.2d, v6.2s, v9.2s
    umull v<even_product>.2d, v<ga2>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga2>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb2>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word1>.2d, v<even_product>.2d, #56
    ushr v<small_word2>.2d, v<even_product>.2d, #8
    sli v<small_word2>.2d, v<pair_sum_product>.2d, #22
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum0>
    adds x<product2>, x<product2>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product2>, x<product2>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    // Native middle column 3.
    mul x<product3>, x<left_sum0>, x<right_sum3>
    umulh x<comba_middle1>, x<left_sum0>, x<right_sum3>
    mul x<comba_term>, x<left_sum1>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum2>
    adds x<product3>, x<product3>, x<comba_term>
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga3>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga3>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb3>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word2>.2d, v<even_product>.2d, #52
    ushr v<small_word3>.2d, v<even_product>.2d, #12
    sli v<small_word3>.2d, v<pair_sum_product>.2d, #18
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum1>
    adds x<product3>, x<product3>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum0>
    adds x<product3>, x<product3>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    adds x<product3>, x<product3>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 4.
    mul x<product4>, x<left_sum0>, x<right_sum4>
    umulh x<comba_middle0>, x<left_sum0>, x<right_sum4>
    mul x<comba_term>, x<left_sum1>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum3>
    umull v<pair_sum_product>.2d, v10.2s, v7.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v7.4s
    umlal v<pair_sum_product>.2d, v8.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v9.4s
    umlal v<pair_sum_product>.2d, v6.2s, v11.2s
    umull v<even_product>.2d, v<ga4>.2s, v<gb0>.2s
    umull2 v<odd_product0>.2d, v<ga4>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb1>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga0>.4s, v<gb4>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word3>.2d, v<even_product>.2d, #48
    ushr v<small_word4>.2d, v<even_product>.2d, #16
    sli v<small_word4>.2d, v<pair_sum_product>.2d, #14
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum2>
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum1>
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum0>
    adds x<product4>, x<product4>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product4>, x<product4>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    ext v<swapped>.16b, v7.16b, v7.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v6.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v6.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb0>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb0>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb1>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb2>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga1>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga0>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga0>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word4>.2d, v<even_product>.2d, #44
    ushr v<small_word5>.2d, v<even_product>.2d, #20
    sli v<small_word5>.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    // Native middle column 5.
    mul x<product5>, x<left_sum0>, x<right_sum5>
    umulh x<comba_middle1>, x<left_sum0>, x<right_sum5>
    mul x<comba_term>, x<left_sum1>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum1>, x<right_sum4>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    mul x<comba_term>, x<left_sum2>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum3>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum2>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum1>
    adds x<product5>, x<product5>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum0>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum0>
    adds x<product5>, x<product5>, x<comba_term>
    umull2 v<pair_sum_product>.2d, v10.4s, v7.4s
    umlal v<pair_sum_product>.2d, v10.2s, v9.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v9.4s
    umlal v<pair_sum_product>.2d, v8.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v6.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb1>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb1>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb2>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb3>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga2>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga1>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga1>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v<small_word5>.2d, v<even_product>.2d, #40
    ushr v6.2d, v<even_product>.2d, #24
    sli v6.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    adds x<product5>, x<product5>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 6.
    mul x<product6>, x<left_sum1>, x<right_sum5>
    umulh x<comba_middle0>, x<left_sum1>, x<right_sum5>
    mul x<comba_term>, x<left_sum2>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum2>, x<right_sum4>
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum3>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum3>
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum2>
    ext v<swapped>.16b, v9.16b, v9.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umlal2 v<pair_sum_product>.2d, v8.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v8.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb2>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb2>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb3>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb4>.2s
    umlal2 v<odd_product1>.2d, v<ga3>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga2>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga2>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v6.2d, v<even_product>.2d, #36
    ushr v7.2d, v<even_product>.2d, #28
    sli v7.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum1>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum1>
    adds x<product6>, x<product6>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product6>, x<product6>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    // Native middle column 7.
    mul x<product7>, x<left_sum2>, x<right_sum5>
    umulh x<comba_middle1>, x<left_sum2>, x<right_sum5>
    mul x<comba_term>, x<left_sum3>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum3>, x<right_sum4>
    adds x<product7>, x<product7>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, xzr, xzr
    mul x<comba_term>, x<left_sum4>, x<right_sum3>
    umull2 v<pair_sum_product>.2d, v10.4s, v9.4s
    umlal v<pair_sum_product>.2d, v10.2s, v11.2s
    umlal2 v<pair_sum_product>.2d, v8.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb3>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb3>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb4>.2s
    umlal2 v<odd_product0>.2d, v<ga4>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga3>.2s, v<gb5>.2s
    umlal2 v<odd_product0>.2d, v<ga3>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v7.2d, v<even_product>.2d, #32
    sli v7.2d, v<pair_sum_product>.2d, #62
    ushr v8.2d, v<pair_sum_product>.2d, #2
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    umulh x<comba_upper>, x<left_sum4>, x<right_sum3>
    adds x<product7>, x<product7>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum2>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum2>
    adds x<product7>, x<product7>, x<comba_term>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adc x<comba_high1>, x<comba_high1>, xzr
    adds x<product7>, x<product7>, x<comba_middle0>
    adcs x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    adc x<comba_high1>, x<comba_high1>, xzr
    // Native middle column 8.
    mul x<product8>, x<left_sum3>, x<right_sum5>
    umulh x<comba_middle0>, x<left_sum3>, x<right_sum5>
    ext v<swapped>.16b, v11.16b, v11.16b, #8
    umull2 v<pair_sum_product>.2d, v10.4s, v<swapped>.4s
    umlal v<pair_sum_product>.2d, v10.2s, v<swapped>.2s
    umull v<even_product>.2d, v<ga5>.2s, v<gb4>.2s
    umull2 v<odd_product1>.2d, v<ga5>.4s, v<gb4>.4s
    umlal v<even_product>.2d, v<ga4>.2s, v<gb5>.2s
    umlal2 v<odd_product1>.2d, v<ga4>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product1>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product0>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v8.2d, v<even_product>.2d, #28
    sli v8.2d, v<pair_sum_product>.2d, #58
    ushr v9.2d, v<pair_sum_product>.2d, #6
    usra v<odd_product1>.2d, v<pair_sum_product>.2d, #30
    mul x<comba_term>, x<left_sum4>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum4>, x<right_sum4>
    adds x<product8>, x<product8>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, xzr, xzr
    mul x<comba_term>, x<left_sum5>, x<right_sum3>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum3>
    adds x<product8>, x<product8>, x<comba_term>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_upper>
    adc x<comba_high0>, x<comba_high0>, xzr
    adds x<product8>, x<product8>, x<comba_middle1>
    adcs x<comba_middle0>, x<comba_middle0>, x<comba_high1>
    adc x<comba_high0>, x<comba_high0>, xzr
    // Native middle column 9.
    umull2 v<pair_sum_product>.2d, v10.4s, v11.4s
    umull v<even_product>.2d, v<ga5>.2s, v<gb5>.2s
    umull2 v<odd_product0>.2d, v<ga5>.4s, v<gb5>.4s
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<even_product>.2d
    sub v<pair_sum_product>.2d, v<pair_sum_product>.2d, v<odd_product0>.2d
    add v<even_product>.2d, v<even_product>.2d, v<odd_product1>.2d
    usra v<pair_sum_product>.2d, v<even_product>.2d, #30
    sli v9.2d, v<even_product>.2d, #24
    sli v9.2d, v<pair_sum_product>.2d, #54
    ushr v10.2d, v<pair_sum_product>.2d, #10
    usra v<odd_product0>.2d, v<pair_sum_product>.2d, #30
    sli v10.2d, v<odd_product0>.2d, #20
    mul x<product9>, x<left_sum4>, x<right_sum5>
    umulh x<comba_middle1>, x<left_sum4>, x<right_sum5>
    mul x<comba_term>, x<left_sum5>, x<right_sum4>
    umulh x<comba_upper>, x<left_sum5>, x<right_sum4>
    adds x<product9>, x<product9>, x<comba_term>
    adc x<comba_middle1>, x<comba_middle1>, x<comba_upper>
    adds x<product9>, x<product9>, x<comba_middle0>
    adc x<comba_middle1>, x<comba_middle1>, x<comba_high0>
    // Native middle column 10.
    mul x<product10>, x<left_sum5>, x<right_sum5>
    adds x<product10>, x<product10>, x<comba_middle1>
    umov x<lower_block0>, v<small_word0>.d[0]
    subs x<product0>, x<product0>, x<lower_block0>
    umov x<lower_block1>, v<small_word1>.d[0]
    sbcs x<product1>, x<product1>, x<lower_block1>
    umov x<diagonal>, v<small_word2>.d[0]
    sbcs x<product2>, x<product2>, x<diagonal>
    umov x<diagonal>, v<small_word3>.d[0]
    sbcs x<product3>, x<product3>, x<diagonal>
    umov x<diagonal>, v<small_word4>.d[0]
    sbcs x<product4>, x<product4>, x<diagonal>
    umov x<diagonal>, v<small_word5>.d[0]
    sbcs x<product5>, x<product5>, x<diagonal>
    umov x<diagonal>, v6.d[0]
    sbcs x<product6>, x<product6>, x<diagonal>
    umov x<diagonal>, v7.d[0]
    sbcs x<product7>, x<product7>, x<diagonal>
    umov x<diagonal>, v8.d[0]
    sbcs x<product8>, x<product8>, x<diagonal>
    umov x<diagonal>, v9.d[0]
    sbcs x<product9>, x<product9>, x<diagonal>
    sbc x<product10>, x<product10>, xzr
    umov x<upper_block0>, v<small_word0>.d[1]
    subs x<product0>, x<product0>, x<upper_block0>
    umov x<upper_block1>, v<small_word1>.d[1]
    sbcs x<product1>, x<product1>, x<upper_block1>
    umov x<upper_block2>, v<small_word2>.d[1]
    sbcs x<product2>, x<product2>, x<upper_block2>
    umov x<upper_block3>, v<small_word3>.d[1]
    sbcs x<product3>, x<product3>, x<upper_block3>
    umov x<upper_block4>, v<small_word4>.d[1]
    sbcs x<product4>, x<product4>, x<upper_block4>
    umov x<upper_block5>, v<small_word5>.d[1]
    sbcs x<product5>, x<product5>, x<upper_block5>
    umov x<upper_block6>, v6.d[1]
    sbcs x<product6>, x<product6>, x<upper_block6>
    umov x<upper_block7>, v7.d[1]
    sbcs x<product7>, x<product7>, x<upper_block7>
    umov x<upper_block8>, v8.d[1]
    sbcs x<product8>, x<product8>, x<upper_block8>
    umov x<upper_block9>, v9.d[1]
    sbcs x<product9>, x<product9>, x<upper_block9>
    umov x<upper_block10>, v10.d[1]
    sbc x<product10>, x<product10>, x<upper_block10>
    adds x<upper_block0>, x<upper_block0>, x<product5>
    adcs x<upper_block1>, x<upper_block1>, x<product6>
    adcs x<upper_block2>, x<upper_block2>, x<product7>
    adcs x<upper_block3>, x<upper_block3>, x<product8>
    adcs x<upper_block4>, x<upper_block4>, x<product9>
    adcs x<upper_block5>, x<upper_block5>, x<product10>
    adcs x<upper_block6>, x<upper_block6>, xzr
    adcs x<upper_block7>, x<upper_block7>, xzr
    adcs x<upper_block8>, x<upper_block8>, xzr
    adcs x<upper_block9>, x<upper_block9>, xzr
    adc x<upper_block10>, x<upper_block10>, xzr
    umov x<lower_block2>, v<small_word2>.d[0]
    umov x<lower_block3>, v<small_word3>.d[0]
    umov x<lower_block4>, v<small_word4>.d[0]
    umov x<lower_block5>, v<small_word5>.d[0]
    adds x<lower_block5>, x<lower_block5>, x<product0>
    umov x<lower_block6>, v6.d[0]
    adcs x<lower_block6>, x<lower_block6>, x<product1>
    umov x<lower_block7>, v7.d[0]
    adcs x<lower_block7>, x<lower_block7>, x<product2>
    umov x<lower_block8>, v8.d[0]
    adcs x<lower_block8>, x<lower_block8>, x<product3>
    umov x<lower_block9>, v9.d[0]
    adcs x<lower_block9>, x<lower_block9>, x<product4>
    adc x<lower_block10>, xzr, xzr
    mov x<seam_factor>, #0x11000000
    mul x<fold0>, x<lower_block0>, x<seam_factor>
    umulh x<seam_high0>, x<lower_block0>, x<seam_factor>
    mul x<seam_low>, x<lower_block1>, x<seam_factor>
    umulh x<seam_high1>, x<lower_block1>, x<seam_factor>
    adds x<fold1>, x<seam_low>, x<seam_high0>
    mul x<seam_low>, x<lower_block2>, x<seam_factor>
    umulh x<seam_high2>, x<lower_block2>, x<seam_factor>
    adcs x<fold2>, x<seam_low>, x<seam_high1>
    mul x<seam_low>, x<lower_block3>, x<seam_factor>
    umulh x<seam_high3>, x<lower_block3>, x<seam_factor>
    adcs x<fold3>, x<seam_low>, x<seam_high2>
    mul x<seam_low>, x<lower_block4>, x<seam_factor>
    umulh x<seam_high4>, x<lower_block4>, x<seam_factor>
    adcs x<fold4>, x<seam_low>, x<seam_high3>
    mul x<seam_low>, x<lower_block5>, x<seam_factor>
    umulh x<seam_high5>, x<lower_block5>, x<seam_factor>
    adcs x<fold5>, x<seam_low>, x<seam_high4>
    mul x<seam_low>, x<lower_block6>, x<seam_factor>
    umulh x<seam_high6>, x<lower_block6>, x<seam_factor>
    adcs x<fold6>, x<seam_low>, x<seam_high5>
    mul x<seam_low>, x<lower_block7>, x<seam_factor>
    umulh x<seam_high7>, x<lower_block7>, x<seam_factor>
    adcs x<fold7>, x<seam_low>, x<seam_high6>
    mul x<seam_low>, x<lower_block8>, x<seam_factor>
    umulh x<seam_high8>, x<lower_block8>, x<seam_factor>
    adcs x<fold8>, x<seam_low>, x<seam_high7>
    mul x<seam_low>, x<lower_block9>, x<seam_factor>
    umulh x<seam_high9>, x<lower_block9>, x<seam_factor>
    adcs x<fold9>, x<seam_low>, x<seam_high8>
    mul x<seam_low>, x<lower_block10>, x<seam_factor>
    adc x<fold10>, x<seam_low>, x<seam_high9>
    adds x<fold0>, x<fold0>, x<upper_block0>
    adcs x<fold1>, x<fold1>, x<upper_block1>
    adcs x<fold2>, x<fold2>, x<upper_block2>
    adcs x<fold3>, x<fold3>, x<upper_block3>
    adcs x<fold4>, x<fold4>, x<upper_block4>
    adcs x<fold5>, x<fold5>, x<upper_block5>
    adcs x<fold6>, x<fold6>, x<upper_block6>
    adcs x<fold7>, x<fold7>, x<upper_block7>
    adcs x<fold8>, x<fold8>, x<upper_block8>
    adcs x<fold9>, x<fold9>, x<upper_block9>
    adc x<fold10>, x<fold10>, x<upper_block10>
    mov x<modulus_top_plus_one>, #0x11000000
    and x<remainder>, x<fold0>, #0x7fffffffffffffff
    mov x<prime_factor>, #17
    mul x<inject_low>, x<remainder>, x<prime_factor>
    umulh x<inject_high>, x<remainder>, x<prime_factor>
    extr x<quotient0>, x<fold1>, x<fold0>, #63
    extr x<quotient1>, x<fold2>, x<fold1>, #63
    extr x<quotient2>, x<fold3>, x<fold2>, #63
    extr x<quotient3>, x<fold4>, x<fold3>, #63
    extr x<quotient4>, x<fold5>, x<fold4>, #63
    extr x<quotient5>, x<fold6>, x<fold5>, #63
    extr x<quotient6>, x<fold7>, x<fold6>, #63
    extr x<quotient7>, x<fold8>, x<fold7>, #63
    extr x<quotient8>, x<fold9>, x<fold8>, #63
    extr x<quotient9>, x<fold10>, x<fold9>, #63
    lsr x<quotient10>, x<fold10>, #63
    lsl x<inject0>, x<inject_low>, #25
    extr x<inject1>, x<inject_high>, x<inject_low>, #39
    cmp x<inject_low>, x<inject_low>
    adcs x<result0>, x<quotient0>, xzr
    adcs x<result1>, x<quotient1>, xzr
    adcs x<result2>, x<quotient2>, xzr
    adcs x<result3>, x<quotient3>, xzr
    adcs x<result4>, x<quotient4>, xzr
    adcs x<result5>, x<quotient5>, xzr
    adcs x<result6>, x<quotient6>, xzr
    adcs x<result7>, x<quotient7>, xzr
    adcs x<result8>, x<quotient8>, xzr
    adcs x<result9>, x<quotient9>, x<inject0>
    adc x<result10>, x<quotient10>, x<inject1>

    // If S >= 285212672*2^640, subtract 285212672*2^640. Otherwise restore X = S-1.
    cmp x<result10>, x<modulus_top_plus_one>
    csel x<top_correction>, x<modulus_top_plus_one>, xzr, cs
    sbcs x<result0>, x<result0>, xzr
    sbcs x<result1>, x<result1>, xzr
    sbcs x<result2>, x<result2>, xzr
    sbcs x<result3>, x<result3>, xzr
    sbcs x<result4>, x<result4>, xzr
    sbcs x<result5>, x<result5>, xzr
    sbcs x<result6>, x<result6>, xzr
    sbcs x<result7>, x<result7>, xzr
    sbcs x<result8>, x<result8>, xzr
    sbcs x<result9>, x<result9>, xzr
    sbc x<result10>, x<result10>, xzr
    sub x<result10>, x<result10>, x<top_correction>
    stp x<result0>, x<result1>, [x0, #88] // @slothy:writes=[field_buffers]
    stp x<result2>, x<result3>, [x0, #104] // @slothy:writes=[field_buffers]
    stp x<result4>, x<result5>, [x0, #120] // @slothy:writes=[field_buffers]
    stp x<result6>, x<result7>, [x0, #136] // @slothy:writes=[field_buffers]
    stp x<result8>, x<result9>, [x0, #152] // @slothy:writes=[field_buffers]
    str x<result10>, [x0, #168] // @slothy:writes=[field_buffers]
slothy_zone1_end:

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
.size fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano, .-fe17t2p664m1_xp2a1_montsqr_ulazy2p_ucano
.section .note.GNU-stack,"",%progbits
